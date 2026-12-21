namespace stats_kde;

import std;
import math;
import .internal.stats_kde_core;

struct KdeResult {
    ok:      bool = false,
    rc:      i64  = 0,
    samples: i64  = 0,
    density: f64  = 0.0,
}

inline fn kde_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "need non-empty samples and positive bandwidth";
}

inline fn estimate_density(xs: const f64[:], bandwidth: f64, query: f64) -> KdeResult {
    let n = xs.len;
    if n < 1 || bandwidth <= 0.0 {
        return KdeResult { ok: false, rc: 1, .. };
    }
    var sum = 0.0;
    for i in 0..n {
        sum += stats_kde_core::gaussian_kernel((query - xs[i]) / bandwidth);
    }
    let dens = sum / ((n * 1.0) * bandwidth);
    return KdeResult { ok: true, rc: 0, samples: n, density: dens };
}
