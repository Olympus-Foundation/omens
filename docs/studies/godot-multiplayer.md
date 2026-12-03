# Study — Godot 4 High-Level Multiplayer

**Subject:** Godot 4's built-in multiplayer stack (MultiplayerAPI, MultiplayerPeer family, MultiplayerSpawner, MultiplayerSynchronizer).
**Studied:** 2026-12-03
**Study author:** Claude (alchemisthomer agent), Stage 0 R&D
**Why we study it:** Constitution Article 8 commits Omens to multiplayer as a day-one shell primitive with pluggable backends (cloud / LAN / loopback / offgrid). Godot 4's built-ins are the first place to look before building anything custom. This study answers: what does the engine give us for free, what do we have to build on top, and what are the known footguns.

---

## TL;DR — findings that shape Article 8 implementation

1. **Godot 4's multiplayer stack is solid at the transport + replication layer** (ENet / WebSocket / WebRTC peers, @rpc annotations, MultiplayerSpawner, MultiplayerSynchronizer). This gets Omens most of the way for a *single-mode-session* — e.g., an ARPG co-op room, a chess game — once the mode scene tree is loaded.
2. **It is NOT a session manager.** Godot provides within-session transport; it does not provide presence, chat, stateless-cluster rehydration, or persistent lobby. Those live at the *shell* layer, above Godot's multiplayer.
3. **Omens's cosmos-logos sealing demands a custom peer OR application-level sealing.** Raw Godot packets are unsealed by default. The cleanest approach is a `CosmosLogosMultiplayerPeer` that wraps an underlying `ENetMultiplayerPeer` / `WebSocketMultiplayerPeer` and seals/unseals on `put_packet` / `get_packet`.
4. **Peer choice maps cleanly to Omens's pluggable backends.** ENet → CloudTransport, WebSocket → fallback / web, WebRTC → LAN + offgrid P2P, Loopback via `MultiplayerAPI.set_multiplayer_peer(null)` for same-process.
5. **HTML5 and iOS have constraints.** HTML5 cannot use ENet (no raw UDP in browsers) — only WebSocket + WebRTC. iOS is permissive on all three peers but has App Transport Security (ATS) rules, background-suspend state quirks, and VPN-aware routing to design around.

---

## 1. The architecture

### 1.1 MultiplayerAPI

The `MultiplayerAPI` is Godot's scene-tree-level networking manager. Every `Node` has a `.multiplayer` property pointing to its configured MultiplayerAPI. By default, all nodes in a scene tree share a single MultiplayerAPI instance.

**Why this matters for Omens:** you can assign *different* MultiplayerAPI instances to different `NodePath` roots. That means Omens can run an **in-process server + client** for loopback testing, or isolate mode-session multiplayer from shell-level multiplayer by subtree. The scoping is coarse (per-NodePath) but functional.

Key signals on MultiplayerAPI:

```
peer_connected(id: int)
peer_disconnected(id: int)
connected_to_server()
connection_failed()
server_disconnected()
```

Server ID is always `1`. Client IDs are assigned sequentially and are stable for the lifetime of the connection.

### 1.2 MultiplayerPeer (abstract)

`MultiplayerPeer` extends `PacketPeer`. It is the transport-layer abstraction below the MultiplayerAPI. The three concrete subclasses:

| Peer | Protocol | Reliability | Latency | Best use |
|---|---|---|---|---|
| **ENetMultiplayerPeer** | UDP (ENet-based) | Configurable per-packet | Low | General multiplayer, LAN, dedicated servers |
| **WebSocketMultiplayerPeer** | TCP + WebSocket frames | Reliable, ordered | Higher (ack overhead) | Web builds; restrictive networks; through-proxy traffic |
| **WebRTCMultiplayerPeer** | UDP/SCTP over DTLS | Configurable per-channel | Low; direct P2P after STUN/TURN | Peer-to-peer, LAN discovery, offgrid mesh |

All three implement the same interface — `MultiplayerPeer`. Swapping is one line:

```gdscript
var peer = ENetMultiplayerPeer.new()
peer.create_server(port, max_clients)
multiplayer.multiplayer_peer = peer
```

Replace with `WebSocketMultiplayerPeer` or `WebRTCMultiplayerPeer` and the rest of the game code is unchanged.

**Omens implication:** Constitution Article 8's "pluggable backend" requirement is a natural fit for Godot's peer abstraction. Omens writes `ITransport`, implements it once per backend, and all three use the same per-RPC and replication code paths.

## 2. The three peers in detail

### 2.1 ENetMultiplayerPeer — the default

- Wraps a modified ENet library with full IPv6 support.
- UDP; no delivery guarantee at the transport layer. Reliability is opt-in per packet via `TRANSFER_MODE_RELIABLE`.
- Lower latency than WebSocket (no ack-ordering, no Nagle buffering).
- **Not available in HTML5 builds** (browsers don't expose UDP).
- Server is the authority; clients connect with `create_client(address, port)`.

**Omens mapping:** This is **CloudTransport**'s natural choice when the Omens cluster is reachable. Players connect directly to a Zone-equivalent; the cluster can spin up ENet servers on demand for mode sessions.

Caveats:
- Public-internet ENet requires UDP port forwarding at the router. For a mobile-first game, this means the cluster runs the server; clients connect out through UDP (which most mobile carriers allow).
- iOS Low-Power / Background mode suspends the socket — reconnect-on-foreground is a requirement.

### 2.2 WebSocketMultiplayerPeer — the web + fallback

- TCP-based with WebSocket framing.
- Reliable, ordered by default (TCP guarantees).
- Higher latency than ENet because of Nagle and ack overhead.
- **Available in HTML5 builds.**
- Can traverse HTTP proxies and restrictive corporate firewalls.

**Omens mapping:** The WebSocket peer is the fallback when ENet is blocked (corporate networks, school networks) and the primary for any future web surface. It's also the natural choice for **chat and presence** (shell-level, low-rate, reliability matters) even when ENet is active for gameplay replication.

**Pattern observed in production:** many Godot 4 multiplayer games use *two peers* — ENet for gameplay state, WebSocket for lobby/chat/metadata. Omens can follow this split or route everything through WebSocket for simplicity.

### 2.3 WebRTCMultiplayerPeer — P2P + LAN

- Peer-to-peer. DTLS-over-SCTP; individually configurable per data channel.
- Low latency once the connection is established.
- Requires a **signaling server** for peer discovery and NAT traversal (STUN / TURN).
- **Available in HTML5 builds.**

**Omens mapping:** This is the right peer for:
- **LANTransport** — peers on the same LAN discover each other via mDNS; direct connection via WebRTC with local-only signaling. No cluster required.
- **OffgridTransport** — turtleshell-offgrid appliance mode. Peers on a mesh (Tailscale, local WiFi) connect P2P. The offgrid appliance may itself be the signaling server.
- **Future peer-to-peer play** when the Omens cluster is unreachable but friends are nearby.

The signaling server is a Godot-separate concern — a tiny WebSocket app that relays SDP offers/answers between peers. For Omens's offgrid mode, the appliance runs it; for cloud mode, Olympus-Grid runs it (or we skip WebRTC entirely for cloud and only use it for LAN).

## 3. RPCs — the @rpc annotation

```gdscript
@rpc("authority", "call_remote", "reliable", 0)
func set_player_name(name: String) -> void:
    display_name = name

@rpc("any_peer", "call_local", "unreliable_ordered", 1)
func report_position(pos: Vector3) -> void:
    if not multiplayer.is_server():
        return
    # Server-authoritative position validation here
    _apply_position(get_remote_sender_id(), pos)
```

The four parameters:

- **mode** — `"authority"` (default; only the node's multiplayer authority can invoke remotely) or `"any_peer"` (any connected peer can invoke).
- **sync** — `"call_remote"` (the function only runs on remote peers; sender does NOT run its own code) or `"call_local"` (the function runs on sender too — needed when a player-host is both a server and a participant).
- **transfer_mode** — `"reliable"` (TCP-like, resend-on-loss), `"unreliable"` (fire-and-forget), `"unreliable_ordered"` (preserved order but drops out-of-order packets rather than resending).
- **channel** — integer index. Different channels don't block each other, so chat on channel 0 doesn't stall if gameplay on channel 1 drops packets.

### Critical constraint — RPC signatures must match across all peers

Godot validates RPC signatures (name + `@rpc` annotation + NodePath + return type; **not** argument types) at connection time. A client script and a server script must declare the same `@rpc` set — *even for RPCs the client never calls and the server never calls back*. Deviation produces runtime errors.

**Omens implication:** mode bundles must ship with matching client+server RPC declarations. A user-authored mode that changes RPC signatures between versions breaks all connected clients. This means:
- Mode versioning must gate on RPC-signature changes.
- The shell should refuse to connect to a Zone running a different mode version than the client.
- User-authored modes get an extra safety gate: their RPC surface is validated against a schema at Guild review.

### get_remote_sender_id()

Inside an RPC body, `multiplayer.get_remote_sender_id()` returns the caller's peer ID. Essential for authorization — "did this request come from the player who owns this character?" Server-authoritative gameplay makes heavy use of this.

### RPCs cannot serialize Objects or Callables

RPC arguments are serialized as Variants, which excludes Godot `Object` instances and `Callable`. For complex payloads, serialize to Dictionary / JSON first. Omens's `Utf8JsonWriter` pattern (constitutional Article 20 §20.1.1) applies here too.

## 4. MultiplayerSpawner — node replication

`MultiplayerSpawner` is a Node you place in the scene tree. It replicates the *existence* of spawnable nodes from the authority to all peers.

```gdscript
# Setup (in editor or script):
# - Add a MultiplayerSpawner node to the scene.
# - Set `spawn_path` to a parent node that exists on every peer.
# - Add scenes to the `spawnable_scenes` list.

# To spawn (authority only):
var player = PlayerScene.instantiate()
spawn_path_node.add_child(player)
# Spawner observes the add_child on an authority-owned parent;
# auto-replicates the instantiation to all connected peers.
```

Key properties:

- **spawn_path** — the parent node under which spawned children are tracked. Must exist on every peer.
- **spawnable_scenes** — array of PackedScene paths that the spawner can replicate. A client refusing to spawn a scene not in its list is a security + version check.
- **spawn_function** — optional override for custom spawn logic (e.g., deserializing state from a payload).

**What it does NOT do:**
- Replicate state *inside* the spawned node (that's MultiplayerSynchronizer's job).
- Despawn automatically (you despawn via `queue_free()` on authority, which the spawner observes).

**Omens use case:** spawning a player-character into a mode scene. Authority (host or dedicated server) calls `add_child(player_scene.instantiate())`; spawner handles replication. Every client sees the player appear.

## 5. MultiplayerSynchronizer — property replication

Where `MultiplayerSpawner` copies *nodes*, `MultiplayerSynchronizer` copies *property values*.

```gdscript
# In the scene tree:
# - Add a MultiplayerSynchronizer node as a child of the target.
# - Set `replication_config` to a SceneReplicationConfig resource.
# - In the resource, add properties to sync (e.g., position, rotation, health).
# - Per property: mark sync-at-spawn (initial value) + sync-ongoing (continuous).

# The synchronizer, running on authority, broadcasts changes to all peers.
```

Key properties:

- **replication_config** — `SceneReplicationConfig` resource listing which properties to sync and how.
- **public_visibility** — if `false`, the synchronizer is hidden from peers unless added to a visibility filter (per-peer gating).
- **visibility_update_mode** — when visibility is re-evaluated.
- **delta_interval** — how often to send delta updates (0 = every frame; set to 0.1 for 10 Hz; etc.).
- **replication_interval** — how often to send full replication (for sync-at-spawn properties).

Per-property configuration:
- `spawn` — send the value at spawn time only (useful for init state).
- `sync` — send the value continuously (useful for position, health).
- `replication_mode` — ON_CHANGE (send when value changes) vs ALWAYS (every tick).

**Omens use case:** on a spawned player character, add a MultiplayerSynchronizer that syncs `position`, `rotation`, `health`, `animation_state`. The server (authority) mutates these; all clients receive updates at the configured interval.

**Footgun — authority mutations only.** A non-authority peer that writes to a synced property has no effect on other peers (the synchronizer only broadcasts from authority). Writing from a client silently diverges local state from the authoritative state. This is a classic "my character teleports back" bug for new Godot multiplayer developers.

## 6. Composition pattern — spawn + sync

A full player-character pattern:

```gdscript
# Server (authority):
func _on_peer_connected(peer_id: int):
    var player = player_scene.instantiate()
    player.name = str(peer_id)
    player.set_multiplayer_authority(peer_id)  # Let the player's owner drive their own input
    player_spawn_path.add_child(player, true)  # force_readable_name for RPC resolution

# In player.tscn:
# - CharacterBody3D
# - MultiplayerSynchronizer (syncs position from authority)
# - Input is read on the owning peer; movement is server-validated via @rpc("any_peer")

# On authority: input moves character; synchronizer broadcasts position.
# On all other peers: receive position; interpolate for smooth rendering.
```

For a purely authoritative server, the spawner and synchronizer live on the server-side scene tree; clients see nodes appear as the spawner broadcasts; they see positions update as the synchronizer broadcasts.

## 7. Platform constraints

### 7.1 HTML5 / web

- No ENetMultiplayerPeer (no raw UDP in browsers).
- Only WebSocketMultiplayerPeer and WebRTCMultiplayerPeer.
- WebRTC is the fast option; WebSocket is the simple option.

### 7.2 Android

- Requires the `INTERNET` permission in the export preset. Usually enabled by default.
- Network performance depends on carrier / WiFi.

### 7.3 iOS

- All three peers work in principle.
- **App Transport Security (ATS)** — WebSocket connections to non-HTTPS endpoints are blocked by default. ENet is lower-level and ATS doesn't apply, but Apple still prefers TLS-ish security postures; Omens's cosmos-logos sealing provides this.
- **Background suspend** — iOS suspends network sockets when the app is backgrounded. Omens needs reconnect-on-foreground logic for every peer type. State rehydration (Constitution Article 8 §8.5) covers this.
- **VPN-aware routing** — WebRTC may behave unexpectedly under corporate VPNs; test.

### 7.4 Offgrid / LAN

- mDNS (Bonjour) is Apple-native for service discovery.
- WebRTC with LAN-only signaling (a small Node.js or Go signaling app running on the offgrid appliance) is the right architecture.
- Direct ENet on a LAN works but requires manual IP entry; mDNS discovery solves the "find my friend's iPad on this network" problem.

## 8. What Godot doesn't give us (shell must provide)

The following are *above* Godot's multiplayer layer and are Omens shell-level concerns:

- **Presence.** "Reader X is in Library Y" — a cross-session, persistent fact. Godot's multiplayer scopes to a single session.
- **Chat.** Direct messages between Readers who aren't in the same mode session. Lives on Transport channels, routed by the cluster.
- **Session management.** Which Readers are in which modes, discovery, invite links. Shell + Olympus-Grid.
- **Stateless cluster rehydration.** Reconnect to a different cluster, pick up where we left off. Godot has no concept of this; the shell must architect Save + Mnemosyne sync so rehydration works.
- **Cosmos-logos sealing.** Godot's packets are unsealed. We wrap.
- **Authority arbitration across multiple sessions.** If a Reader is in two mode sessions at once (shell-level "multitasking"), Godot can't arbitrate between them.
- **Delta replication across mode changes.** If the Reader walks from Library → Mode A → Mode B → back to Library, state transitions are shell-mediated, not Godot-mediated.

## 9. Omens implementation sketch (for Article 8)

```
┌─────────────────────────────────────────────────────┐
│ Omens.Transport (shell service)                     │
│                                                     │
│  ITransport                                         │
│  ├─ send(channel, sealed_payload)                   │
│  ├─ on(channel, handler)                            │
│  ├─ broadcast(channel, sealed_payload)              │
│  ├─ presence(identity_sub, state)                   │
│  └─ connect(target, backend)                        │
│                                                     │
│  Implementations:                                    │
│  ├─ CloudTransport    → uses ENet or WebSocket      │
│  │                       via Olympus-Grid cluster    │
│  ├─ LANTransport      → uses WebRTC with mDNS       │
│  │                       discovery                   │
│  ├─ LoopbackTransport → uses in-process channel      │
│  └─ OffgridTransport  → uses WebRTC with            │
│                          Tailscale/LAN signaling     │
└─────────────────────────────────────────────────────┘
                    │
                    ▼
         Shell channels (always-on):
          - lobby/{identity_sub}
          - library/{identity_sub}
          - presence/global
          - canon/{book}/{chapter}
                    │
                    ▼
         Mode-session channels (per-mode):
          - mode/{mode_id}/{session_id}/state
          - mode/{mode_id}/{session_id}/input
          - mode/{mode_id}/{session_id}/chat

         Mode can ALSO use Godot's MultiplayerAPI
         directly within a mode session, wrapping its
         peer in a CosmosLogosMultiplayerPeer that
         seals/unseals on put_packet/get_packet.
```

### 9.1 CosmosLogosMultiplayerPeer sketch

```gdscript
class_name CosmosLogosMultiplayerPeer
extends MultiplayerPeer

var inner: MultiplayerPeer  # the real peer (ENet / WS / WebRTC)
var session_key: PackedByteArray  # distributed via cosmos-logos handshake

func put_packet(buffer: PackedByteArray) -> int:
    var sealed = SovereignEnvelope.seal(buffer, session_key)
    return inner.put_packet(sealed)

func get_packet() -> PackedByteArray:
    var sealed = inner.get_packet()
    return SovereignEnvelope.unseal(sealed, session_key)

# Delegate everything else to inner
func _init(backing_peer: MultiplayerPeer, key: PackedByteArray):
    inner = backing_peer
    session_key = key
```

This pattern lets every Omens mode use standard `MultiplayerSpawner` / `MultiplayerSynchronizer` on top of a sealed transport without the mode knowing.

### 9.2 Transport backend selection

```
Shell decides at session-start which backend to use:

if offgrid:
    LANTransport (WebRTC + mDNS)
elif lan_peers_discovered and prefer_lan:
    LANTransport (WebRTC + mDNS)
elif cluster_reachable:
    CloudTransport (ENet or WebSocket via cluster)
else:
    LoopbackTransport (single-device, no network)
```

Modes query the active transport via `IModeContext.Transport`. They don't know which backend is live.

## 10. Known production patterns / tutorials

The Godot community's collective production experience with multiplayer has distilled a few patterns:

- **Dedicated server + clients (never peer-host).** Peer-host is simpler for 2-player games but server cheating is impossible to prevent. For competitive modes, run a dedicated Zone process.
- **Two peers — one for lobby, one for gameplay.** WebSocket for persistent presence + chat; ENet for in-mode gameplay. Omens's channel model generalizes this.
- **Interpolation and client-side prediction.** Godot does not automatically interpolate synchronizer updates. Modes that need smooth motion must interpolate manually. Look at [generalistprogrammer.com/tutorials/godot-4-multiplayer-tutorial](https://generalistprogrammer.com/tutorials/godot-4-multiplayer-tutorial) and [bluerobotguru.com/how-to-use-multiplayersynchronizer-in-godot](https://bluerobotguru.com/how-to-use-multiplayersynchronizer-in-godot/) for reference patterns.
- **Authority per character.** `Node.set_multiplayer_authority(peer_id)` lets each character's owning peer drive their own input. The server still validates. This is the pattern The Mirror also uses.

## 11. Known footguns

1. **RPC signatures must match everywhere.** A mode shipped with mismatched RPC annotations breaks all peers. Enforce at mode validation.
2. **Spawner authority is coarse.** The whole spawner has one authority; per-node authority is a separate `set_multiplayer_authority` call after spawn.
3. **Synchronizer writes from non-authority are silent.** Clients mutating synced properties get no feedback; state silently diverges. Document in Omens mode authoring guide.
4. **HTML5 has no ENet.** If any Omens surface is HTML5, don't rely on ENet for that build.
5. **iOS background suspends sockets.** Reconnect logic mandatory.
6. **MultiplayerSpawner only replicates nodes ADDED to its spawn_path.** Nodes already there at scene load are not auto-replicated. Spawn them after `_ready`.
7. **`force_readable_name = true`** on `add_child` for spawned nodes that will be RPC targets. Without it, Godot renames conflicting siblings and RPCs can't resolve.
8. **Visibility filters are per-peer and expensive.** Use sparingly.
9. **Scene tree structure must match on all peers.** A client with a different scene tree can't receive RPCs. Omens's shell must ensure mode bundles are byte-identical across peers.

## 12. What Omens borrows / rejects

### Borrows

- **The peer abstraction.** `ITransport` wraps `MultiplayerPeer`; implementations swap at runtime.
- **@rpc annotation pattern.** For in-mode gameplay replication inside a mode session, Omens modes should use Godot's native RPC system wrapped in our sealing layer.
- **MultiplayerSpawner + MultiplayerSynchronizer composition** for mode-internal state replication.
- **Server-authoritative design.** Every competitive mode is server-authoritative; clients report inputs, server validates and broadcasts canonical state.

### Rejects or wraps

- **Unsealed packets.** Always wrap in `CosmosLogosMultiplayerPeer`.
- **Godot's multiplayer as session manager.** Build above it; use it only within a mode session.
- **One-MultiplayerAPI-for-everything.** Omens modes may need isolated MultiplayerAPI instances scoped to the mode's root NodePath so shell-level network traffic doesn't leak into mode traffic.
- **Peer-host for competitive modes.** Dedicated Zone process for all competitive modes.

## 13. Open questions

1. **ENet TLS.** Godot 4 ENet supports DTLS (encrypted UDP). Combined with cosmos-logos sealing, is DTLS redundant or defense-in-depth? Decide.
2. **WebRTC signaling server implementation.** Who hosts it for cloud mode — the cluster (via Hermes), a dedicated microservice, or do we skip WebRTC for cloud and only use it for LAN/offgrid?
3. **Interpolation layer.** Does Omens ship a generic interpolation helper that modes can opt into (shell-level), or does each mode implement its own? Shell-level is DRY; mode-level is flexible.
4. **Visibility scoping.** For large Reader counts in a single Library (public visitation), how do we scope visibility so a Reader isn't broadcast to thousands of unrelated clients? Public library visits may need separate transport tiers (gossip protocol, not full MultiplayerAPI).
5. **Cross-mode presence while in a mode.** If a Reader is deep in an ARPG mode, how does shell-level presence (e.g., a chat message from a friend) reach them without disrupting the mode? Separate MultiplayerAPI scopes, or shell-level event bus independent of multiplayer.
6. **State rehydration mid-session.** If a Reader's connection drops mid-mode and reconnects to a different cluster, what state do we preserve and what do we discard? Mode-level call in the manifest (`on_reconnect: "resume" | "restart" | "end"`).
7. **iOS background multiplayer.** If a Reader backgrounds Omens during a co-op mode, what happens to the session? The mode manifest should declare `background_policy: "pause_self" | "disconnect" | "keep_connected"`.

## 14. References

- [Godot 4 High-Level Multiplayer tutorial](https://docs.godotengine.org/en/stable/tutorials/networking/high_level_multiplayer.html)
- [MultiplayerAPI class reference](https://docs.godotengine.org/en/stable/classes/class_multiplayerapi.html)
- [MultiplayerPeer class reference](https://docs.godotengine.org/en/stable/classes/class_multiplayerpeer.html)
- [ENetMultiplayerPeer class reference](https://docs.godotengine.org/en/stable/classes/class_enetmultiplayerpeer.html)
- [WebSocketMultiplayerPeer class reference](https://docs.godotengine.org/en/stable/classes/class_websocketmultiplayerpeer.html)
- [WebRTCMultiplayerPeer class reference](https://docs.godotengine.org/en/stable/classes/class_webrtcmultiplayerpeer.html)
- [MultiplayerSpawner class reference](https://docs.godotengine.org/en/stable/classes/class_multiplayerspawner.html)
- [MultiplayerSynchronizer class reference](https://docs.godotengine.org/en/stable/classes/class_multiplayersynchronizer.html)
- [Meshiest's Godot 4 Multiplayer Overview gist](https://gist.github.com/Meshiest/1274c6e2e68960a409698cf75326d4f6)
- [Generalist Programmer Godot 4 multiplayer tutorial](https://generalistprogrammer.com/tutorials/godot-4-multiplayer-tutorial)
- [Blue Robot Guru — MultiplayerSynchronizer guide](https://bluerobotguru.com/how-to-use-multiplayersynchronizer-in-godot/)
- [BugNet — fixing Godot Spawner out-of-sync](https://bugnet.io/blog/fix-godot-multiplayer-spawner-replication-out-of-sync)

---

**Status:** first-pass study. Second pass may target: production-scale Godot multiplayer games (Cassette Beasts was single-player; who has shipped MP at scale?), and specific cosmos-logos-envelope wrap implementation.
