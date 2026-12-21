namespace frontend_media_core;

inline fn valid_range(min_w: i64, max_w: i64) -> bool {
    return min_w >= 0 && max_w >= min_w;
}
