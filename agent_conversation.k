namespace agent_conversation;

import std;
import .internal.agent_conversation_core;

struct TrimResult {
    ok:           bool = false,
    rc:           i64  = 0,
    kept_msgs:    i64  = 0,
    dropped_msgs: i64  = 0,
    total_tokens: i64  = 0,
}

inline fn conversation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "system prompt exceeds max_tokens budget"; }
    return "non-positive message token count";
}

inline fn trim_history(msg_tokens: const i64[:], sys_tokens: i64, max_tokens: i64) -> TrimResult {
    if sys_tokens < 0 || max_tokens < 1 || sys_tokens > max_tokens {
        return TrimResult { ok: false, rc: 1, .. };
    }
    let n = msg_tokens.len;
    for i in 0..n {
        if msg_tokens[i] < 1 { return TrimResult { ok: false, rc: 2, .. }; }
    }
    var used = sys_tokens;
    var kept: i64 = 0;
    var i = n - 1;
    while i >= 0 {
        if used + msg_tokens[i] <= max_tokens {
            used += msg_tokens[i];
            kept += 1;
            i -= 1;
        } else {
            break;
        }
    }
    let _ = agent_conversation_core::sum_tail(msg_tokens, n - kept);
    return TrimResult { ok: true, rc: 0, kept_msgs: kept, dropped_msgs: n - kept, total_tokens: used };
}
