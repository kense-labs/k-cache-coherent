import std;
import cache_coherent from "..";

fn main() {
    var n = cache_coherent::CoherentNode { .. };
    n.live[1] = true; n.ver[1] = 5;

    let stale = cache_coherent::apply_invalidation(n, 1, 3);
    assert(stale.ok && !stale.applied && n.live[1] && n.ver[1] == 5);

    let eq = cache_coherent::apply_invalidation(n, 1, 5);
    assert(eq.ok && eq.applied && !n.live[1] && n.ver[1] == 5);

    let bad = cache_coherent::apply_invalidation(n, 1, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_coherent::coherent_diagnostic(bad.rc) == "invalid key slot or message version");
    print("E2E OK");
}
