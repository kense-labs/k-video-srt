namespace video_srt;

import std;
import .internal.video_srt_core;

struct SrtCueSpec {
    cue_index: i64 = 1,
    sh:        i64 = 0,
    sm:        i64 = 0,
    ss:        i64 = 1,
    sms:       i64 = 0,
    eh:        i64 = 0,
    em:        i64 = 0,
    es:        i64 = 3,
    ems:       i64 = 500,
}

struct SrtCue {
    ok:          bool = false,
    rc:          i64  = 0,
    start_ms:    i64  = 0,
    end_ms:      i64  = 0,
    duration_ms: i64  = 0,
}

inline fn srt_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_cue_index"; }
    if rc == 2 { return "invalid_srt_timestamp_field"; }
    if rc == 3 { return "cue_end_not_after_start"; }
    return "unknown_error";
}

inline fn parse_cues(req: SrtCueSpec&) -> SrtCue {
    if req.cue_index <= 0 {
        return SrtCue { ok: false, rc: 1, .. };
    }
    if !video_srt_core::valid_hms(req.sh, req.sm, req.ss, req.sms) || !video_srt_core::valid_hms(req.eh, req.em, req.es, req.ems) {
        return SrtCue { ok: false, rc: 2, .. };
    }
    let start_ms = video_srt_core::to_ms(req.sh, req.sm, req.ss, req.sms);
    let end_ms = video_srt_core::to_ms(req.eh, req.em, req.es, req.ems);
    if end_ms <= start_ms {
        return SrtCue { ok: false, rc: 3, .. };
    }
    return SrtCue { ok: true, rc: 0, start_ms: start_ms, end_ms: end_ms, duration_ms: end_ms - start_ms };
}
