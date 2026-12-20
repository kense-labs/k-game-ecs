namespace game_ecs;

import std;
import .internal.game_ecs_core;

struct EcsWorld {
    capacity:     i64    = 4,
    alive:        i64[8] = [0; 8],
    gens:         i64[8] = [1; 8],
    active_count: i64    = 0,
}

struct SpawnResult {
    ok:   bool = false,
    rc:   i64  = 0,
    slot: i64  = -1,
    gen:  i64  = 0,
}

fn ecs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_world_capacity"; }
    if rc == 2 { return "entity_pool_full"; }
    return "unknown_error";
}

fn spawn_entity(world: EcsWorld&) -> SpawnResult {
    if world.capacity <= 0 || world.capacity > 8 {
        return SpawnResult { ok: false, rc: 1, .. };
    }
    let slot = game_ecs_core::find_free_slot(world.alive[..], world.capacity);
    if slot < 0 {
        return SpawnResult { ok: false, rc: 2, .. };
    }
    world.alive[slot] = 1;
    world.active_count += 1;
    return SpawnResult { ok: true, rc: 0, slot: slot, gen: world.gens[slot] };
}

fn despawn_entity(world: EcsWorld&, slot: i64, gen: i64) -> bool {
    if slot < 0 || slot >= world.capacity || world.alive[slot] == 0 || world.gens[slot] != gen {
        return false;
    }
    world.alive[slot] = 0;
    world.gens[slot] += 1;
    world.active_count -= 1;
    return true;
}

fn is_alive(world: EcsWorld&, slot: i64, gen: i64) -> bool {
    return slot >= 0 && slot < world.capacity && world.alive[slot] == 1 && world.gens[slot] == gen;
}
