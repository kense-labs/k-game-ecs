import std;
import game_ecs from "..";

fn main() {
    var w = game_ecs::EcsWorld { capacity: 2, .. };
    let e1 = game_ecs::spawn_entity(w);
    assert(e1.ok && e1.slot == 0 && e1.gen == 1);
    assert(game_ecs::despawn_entity(w, e1.slot, e1.gen));
    let e2 = game_ecs::spawn_entity(w);
    assert(e2.ok && e2.slot == 0 && e2.gen == 2);
    assert(!game_ecs::is_alive(w, e1.slot, e1.gen));
    assert(game_ecs::is_alive(w, e2.slot, e2.gen));

    let e3 = game_ecs::spawn_entity(w);
    let full = game_ecs::spawn_entity(w);
    assert(e3.ok && !full.ok && full.rc == 2);
    assert(game_ecs::ecs_diagnostic(full.rc) == "entity_pool_full");
    assert(game_ecs::ecs_diagnostic(0) == "ok");
    assert(game_ecs::ecs_diagnostic(1) == "invalid_world_capacity");
    assert(game_ecs::ecs_diagnostic(2) == "entity_pool_full");
    assert(game_ecs::ecs_diagnostic(99) == "unknown_error");
    var cov_s_1 = game_ecs::EcsWorld { capacity: 0, .. };
    let cov_r_1 = game_ecs::spawn_entity(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    assert(!game_ecs::despawn_entity(w, 99, 1));
    print("E2E OK");
}
