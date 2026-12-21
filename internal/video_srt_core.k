namespace video_srt_core;

import std;

inline fn valid_hms(h: i64, m: i64, s: i64, ms: i64) -> bool {
    return h >= 0 && h < 100 && m >= 0 && m < 60 && s >= 0 && s < 60 && ms >= 0 && ms < 1000;
}

inline fn to_ms(h: i64, m: i64, s: i64, ms: i64) -> i64 {
    return ((h * 60 + m) * 60 + s) * 1000 + ms;
}
