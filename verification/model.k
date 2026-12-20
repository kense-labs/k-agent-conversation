import std;
import agent_conversation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let msgs = [10, 10, 10];
    let syss = [0, 10, 20, 25];
    for si in 0..4 {
        let sy = syss[si];
        for mx in 10..21 {
            if mx == 10 || mx == 20 {
                let res = agent_conversation::trim_history(msgs[..], sy, mx);
                let expected = sy <= mx;
                let post = if expected {
                    res.rc == 0 && res.total_tokens <= mx && (res.kept_msgs + res.dropped_msgs) == 3
                } else {
                    res.rc == 1
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
