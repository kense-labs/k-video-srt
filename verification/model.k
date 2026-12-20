import std;
import video_srt from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ess:  i64[3] = [1, 3, 60];
    let cids: i64[2] = [0, 1];
    for ei in 0..3 {
        for ci in 0..2 {
            let es = ess[ei];
            let cid = cids[ci];
            var c = video_srt::SrtCueSpec { cue_index: cid, sh: 0, sm: 0, ss: 1, sms: 0, eh: 0, em: 0, es: es, ems: 0 };
            let res = video_srt::parse_cues(c);
            let exp = (cid > 0) && (es > 1 && es < 60);
            let post = if exp {
                res.rc == 0 && res.duration_ms == (es - 1) * 1000
            } else {
                res.rc > 0 && res.duration_ms == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
