namespace cache_coherent_core;

import std;

inline fn is_newer_or_equal(msg_ver: i64, local_ver: i64) -> bool {
    return msg_ver >= local_ver;
}
