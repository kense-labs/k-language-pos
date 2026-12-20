namespace language_pos_core;

import std;

fn classify_token(s: const u8[:], start: i64, end: i64) -> i64 {
    let len = end - start;
    var all_dig = true;
    for i in start..end {
        if s[i] < 48 || s[i] > 57 { all_dig = false; break; }
    }
    if all_dig { return 1; } // NUM
    if len >= 2 && s[end - 2] == 108 && s[end - 1] == 121 { return 2; } // ADV (-ly)
    if len >= 3 && s[end - 3] == 105 && s[end - 2] == 110 && s[end - 1] == 103 { return 3; } // VERB (-ing)
    return 4; // NOUN/OTHER
}
