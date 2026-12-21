namespace cache_coherent;

import std;
import .internal.cache_coherent_core;

struct CoherentNode {
    live: bool[8] = [false; 8],
    ver:  i64[8]  = [0; 8],
}

struct InvalReply {
    ok:      bool = false,
    rc:      i64  = 0,
    applied: bool = false,
    new_ver: i64  = 0,
}

inline fn coherent_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid key slot or message version";
}

inline fn apply_invalidation(c: CoherentNode&, key: i64, msg_ver: i64) -> InvalReply {
    if key < 0 || key >= 8 || msg_ver <= 0 {
        return InvalReply { ok: false, rc: 1, applied: false, new_ver: 0 };
    }
    if msg_ver >= c.ver[key] {
        c.live[key] = false;
        c.ver[key] = msg_ver;
        return InvalReply { ok: true, rc: 0, applied: true, new_ver: msg_ver };
    }
    let _stale = !cache_coherent_core::is_newer_or_equal(msg_ver, c.ver[key]);
    return InvalReply { ok: true, rc: 0, applied: false, new_ver: c.ver[key] };
}
