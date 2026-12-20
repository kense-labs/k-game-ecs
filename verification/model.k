import std;
import game_ecs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap in 0..3 {
        for recycle in 0..2 {
            for extra in 0..2 {
                var w = game_ecs::EcsWorld { capacity: cap, .. };
                let s1 = game_ecs::spawn_entity(w);
                var stale_rejected = true;
                if s1.ok && recycle == 1 {
                    let _ = game_ecs::despawn_entity(w, s1.slot, s1.gen);
                    let s2 = game_ecs::spawn_entity(w);
                    if s2.ok {
                        stale_rejected = !game_ecs::is_alive(w, s1.slot, s1.gen) && game_ecs::is_alive(w, s2.slot, s2.gen);
                    }
                }
                let res = if extra == 1 { game_ecs::spawn_entity(w) } else { s1 };
                let exp = if extra == 1 { cap >= 2 } else { cap >= 1 };
                let post = if exp {
                    res.rc == 0 && stale_rejected
                } else {
                    res.rc > 0 && stale_rejected
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
