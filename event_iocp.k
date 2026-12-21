namespace event_iocp;

import std;
import .internal.event_iocp_core;

struct IocpPort {
    closed: bool   = false,
    cap:    i64    = 4,
    head:   i64    = 0,
    tail:   i64    = 0,
    len:    i64    = 0,
    keys:   i64[8] = [0; 8],
    bytes:  i64[8] = [0; 8],
}

struct CompletionPacket {
    ok:          bool = false,
    rc:          i64  = 0,
    key:         i64  = 0,
    transferred: i64  = 0,
}

inline fn iocp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "completion port closed or empty"; }
    return "completion port queue full or invalid packet";
}

inline fn post_completion(p: IocpPort&, key: i64, transferred: i64) -> i64 {
    if p.closed || key <= 0 || transferred < 0 || p.len >= p.cap { return 2; }
    p.keys[(p.tail) & 7] = key;
    p.bytes[(p.tail) & 7] = transferred;
    p.tail = event_iocp_core::next_idx(p.tail, p.cap);
    p.len += 1;
    return 0;
}

inline fn next_completion(p: IocpPort&) -> CompletionPacket {
    if p.closed || p.len <= 0 {
        return CompletionPacket { ok: false, rc: 1, .. };
    }
    let k = p.keys[(p.head) & 7];
    let b = p.bytes[(p.head) & 7];
    p.head = event_iocp_core::next_idx(p.head, p.cap);
    p.len -= 1;
    return CompletionPacket { ok: true, rc: 0, key: k, transferred: b };
}
