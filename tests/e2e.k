import std;
import video_srt from "..";

fn main() {
    var c = video_srt::SrtCueSpec { cue_index: 1, sh: 0, sm: 0, ss: 1, sms: 0, eh: 0, em: 0, es: 3, ems: 500 };
    let r = video_srt::parse_cues(c);
    assert(r.ok && r.start_ms == 1000 && r.end_ms == 3500 && r.duration_ms == 2500);

    var zero = video_srt::SrtCueSpec { cue_index: 1, sh: 0, sm: 0, ss: 2, sms: 0, eh: 0, em: 0, es: 2, ems: 0 };
    let e = video_srt::parse_cues(zero);
    assert(!e.ok && e.rc == 3);
    assert(video_srt::srt_diagnostic(e.rc) == "cue_end_not_after_start");
    assert(video_srt::srt_diagnostic(0) == "ok");
    assert(video_srt::srt_diagnostic(1) == "invalid_cue_index");
    assert(video_srt::srt_diagnostic(2) == "invalid_srt_timestamp_field");
    assert(video_srt::srt_diagnostic(3) == "cue_end_not_after_start");
    assert(video_srt::srt_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_srt::SrtCueSpec { cue_index: 0, sh: 0, sm: 0, ss: 1, sms: 0, eh: 0, em: 0, es: 3, ems: 500 };
    let cov_r_1 = video_srt::parse_cues(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_bt = video_srt::SrtCueSpec { cue_index: 1, sh: 0, sm: 99, ss: 1, sms: 0, eh: 0, em: 0, es: 3, ems: 500 };
    let cov_e2 = video_srt::parse_cues(cov_bt);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
