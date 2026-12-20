import std;
import language_pos from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mxs = [0, 1, 4, 32, 33];
    for mi in 0..5 {
        let mx = mxs[mi];
        for ti in 0..2 {
            let txt = if ti == 0 { "123 quickly" } else { "running cat" };
            let res = language_pos::tag_words(txt, mx);
            let expected = mx >= 1 && mx <= 32;
            let exp_c: i64 = if mx == 1 { 1 } else { 2 };
            let post = if expected {
                res.rc == 0 && res.count == exp_c && (ti == 0 && res.tags[0] == 1 || ti == 1 && res.tags[0] == 3)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
