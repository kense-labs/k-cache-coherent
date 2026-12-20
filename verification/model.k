import std;
import cache_coherent from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lver in 1..4 {
        for mver in 0..5 {
            for k in -1..2 {
                if k == -1 && lver > 1 { continue; }
                var n = cache_coherent::CoherentNode { .. };
                if k >= 0 { n.live[k] = true; n.ver[k] = lver; }
                let exp = k >= 0 && mver > 0;
                let wapp = exp && mver >= lver;
                let r = cache_coherent::apply_invalidation(n, k, mver);
                let post = if exp {
                    r.rc == 0 && r.applied == wapp && n.live[k] == (!wapp) && r.new_ver == (if wapp { mver } else { lver })
                } else {
                    r.rc > 0 && !r.applied
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
