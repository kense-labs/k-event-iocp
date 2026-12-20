import std;
import event_iocp from "..";

fn main() {
    var p = event_iocp::IocpPort { cap: 4, .. };
    assert(event_iocp::post_completion(p, 11, 512) == 0);
    assert(event_iocp::post_completion(p, 22, 1024) == 0);
    let c1 = event_iocp::next_completion(p);
    assert(c1.ok && c1.key == 11 && c1.transferred == 512 && p.len == 1);

    p.closed = true;
    let c2 = event_iocp::next_completion(p);
    assert(!c2.ok && c2.rc == 1);
    assert(event_iocp::iocp_diagnostic(c2.rc) == "completion port closed or empty");
    assert(event_iocp::iocp_diagnostic(99) == "completion port queue full or invalid packet");
    print("E2E OK");
}
