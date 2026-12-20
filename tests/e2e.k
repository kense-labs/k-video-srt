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
    print("E2E OK");
}
