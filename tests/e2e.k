import std;
import language_pos from "..";

fn main() {
    let r = language_pos::tag_words("42 quickly running dog", 16);
    assert(r.ok && r.count == 4 && r.tags[0] == 1 && r.tags[1] == 2 && r.tags[2] == 3 && r.tags[3] == 4);

    let bad = language_pos::tag_words("hello", 0);
    assert(!bad.ok && bad.rc == 1);
    assert(language_pos::pos_diagnostic(bad.rc) == "max_tokens must be in 1..32");
    print("E2E OK");
}
