import std;
import event_iocp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for closed in 0..2 {
        for n in 0..5 {
            for rep in 0..2 {
                var p = event_iocp::IocpPort { cap: 4, .. };
                for k in 0..n { let _ = event_iocp::post_completion(p, k + 10, (k + 1) * 64); }
                p.closed = closed == 1;
                let exp = closed == 0 && n > 0;
                let r = event_iocp::next_completion(p);
                let post = if exp {
                    r.rc == 0 && r.key == 10 && r.transferred == 64 && p.len == n - 1
                } else {
                    r.rc == 1 && p.len == n
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
