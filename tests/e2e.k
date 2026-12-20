import std;
import math;
import stats_kde from "..";

fn main() {
    let xs = [0.0, 0.0, 0.0];
    let at0 = stats_kde::estimate_density(xs[..], 1.0, 0.0);
    let at3 = stats_kde::estimate_density(xs[..], 1.0, 3.0);
    assert(at0.ok && at3.ok && at0.density > at3.density && abs(at0.density - (1.0 / sqrt(2.0 * 3.14159265358979323846))) < 1.0e-11);

    let bad = stats_kde::estimate_density(xs[..], 0.0, 0.0);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_kde::kde_diagnostic(bad.rc) == "need non-empty samples and positive bandwidth");
    print("E2E OK");
}
