namespace agent_conversation_core;

import std;

inline fn sum_tail(lens: const i64[:], start: i64) -> i64 {
    let st = if start >= 0 { start } else { 0 };
    var s: i64 = 0;
    for i in st..lens.len { s += lens[i]; }
    return s;
}
