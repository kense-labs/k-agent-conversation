namespace agent_conversation_core;

import std;

fn sum_tail(lens: const i64[:], start: i64) -> i64 {
    var s: i64 = 0;
    for i in start..lens.len { s += lens[i]; }
    return s;
}
