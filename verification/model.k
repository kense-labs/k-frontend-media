import std;
import frontend_media from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for vw_i in 0..4 {
        for mw_i in 0..3 {
            for rd in 0..2 {
                for dk in 0..2 {
                    let vw = if vw_i == 0 { 0 } else if vw_i == 1 { 400 } else if vw_i == 2 { 800 } else { 1400 };
                    let mx = if mw_i == 0 { 400 } else if mw_i == 1 { 1000 } else { 500 };
                    let mn = if mw_i == 2 { 600 } else { 600 };
                    let exp = vw > 0 && mx >= mn;
                    let r = frontend_media::match_media(vw, mn, mx, rd == 1, dk == 1);
                    let em = exp && vw >= mn && vw <= mx && (rd == 0 || dk == 1);
                    let post = if exp {
                        r.rc == 0 && r.matches == em
                    } else {
                        r.rc == 1 && !r.matches
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
