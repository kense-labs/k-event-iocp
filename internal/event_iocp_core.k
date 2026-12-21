namespace event_iocp_core;

import std;

inline fn next_idx(idx: i64, cap: i64) -> i64 {
    return (idx + 1) % cap;
}
