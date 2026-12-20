import std;
import agent_conversation from "..";

fn main() {
    let msgs = [40, 30, 20, 15];
    // sys=20, max=60 -> rem=40 -> keeps [20, 15]=35 (total 55), drops 2
    let r = agent_conversation::trim_history(msgs[..], 20, 60);
    assert(r.ok && r.kept_msgs == 2 && r.dropped_msgs == 2 && r.total_tokens == 55);

    let bad = agent_conversation::trim_history(msgs[..], 70, 60);
    assert(!bad.ok && bad.rc == 1);
    assert(agent_conversation::conversation_diagnostic(bad.rc) == "system prompt exceeds max_tokens budget");

    let bad_m = [10, 0];
    let b2 = agent_conversation::trim_history(bad_m[..], 10, 60);
    assert(!b2.ok && b2.rc == 2);
    assert(agent_conversation::conversation_diagnostic(0) == "ok");
    assert(agent_conversation::conversation_diagnostic(2) == "non-positive message token count");
    print("E2E OK");
}
