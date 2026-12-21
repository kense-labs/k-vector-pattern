namespace vector_pattern_core;

import std;

inline fn wrap_coord(v: i64, span: i64, mode: i64) -> i64 {
    if mode == 2 {
        if v < 0 { return 0; }
        if v >= span { return span - 1; }
        return v;
    }
    var m = v % span;
    if m < 0 { m += span; }
    if mode == 0 {
        return m;
    }
    var q = v / span;
    if v < 0 && (v % span) != 0 { q -= 1; }
    if (abs(q) % 2) == 1 {
        return span - 1 - m;
    }
    return m;
}
