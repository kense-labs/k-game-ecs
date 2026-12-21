namespace game_ecs_core;

import std;

inline fn find_free_slot(alive: const i64[:], cap: i64) -> i64 {
    let lim = if cap < alive.len { cap } else { alive.len };
    for i in 0..lim {
        if alive[i] == 0 { return i; }
    }
    return -1;
}
