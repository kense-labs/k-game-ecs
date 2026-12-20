namespace game_ecs_core;

import std;

fn find_free_slot(alive: const i64[:], cap: i64) -> i64 {
    for i in 0..cap {
        if alive[i] == 0 { return i; }
    }
    return -1;
}
