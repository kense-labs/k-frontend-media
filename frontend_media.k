namespace frontend_media;

import std;
import .internal.frontend_media_core;

struct MediaMatch {
    ok:      bool = false,
    rc:      i64  = 0,
    matches: bool = false,
}

inline fn media_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_media_query_bounds"; }
    return "unknown_error";
}

inline fn match_media(viewport_w: i64, min_w: i64, max_w: i64, require_dark: bool, is_dark: bool) -> MediaMatch {
    if viewport_w <= 0 || !frontend_media_core::valid_range(min_w, max_w) {
        return MediaMatch { ok: false, rc: 1, .. };
    }
    let w_ok = viewport_w >= min_w && viewport_w <= max_w;
    let d_ok = !require_dark || is_dark;
    return MediaMatch { ok: true, rc: 0, matches: w_ok && d_ok };
}
