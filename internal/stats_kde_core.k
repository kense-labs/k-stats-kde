namespace stats_kde_core;

import std;
import math;

fn gaussian_kernel(u: f64) -> f64 {
    return exp(-0.5 * u * u) / sqrt(2.0 * 3.14159265358979323846);
}
