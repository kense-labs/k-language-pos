namespace language_pos_core;

import std;

inline fn classify_token(s: const u8[:], start: i64, end: i64) -> i64 {
    let len = end - start;
    var all_dig = true;
    for i in start..end {
        if s[i] < 48 || s[i] > 57 { all_dig = false; break; }
    }
    if all_dig { return 1; } // NUM
    let e1 = end - 1; let e2 = end - 2; let e3 = end - 3;
    if len >= 2 && e2 >= 0 && e1 < s.len && s[e2] == 108 && s[e1] == 121 { return 2; } // ADV (-ly)
    if len >= 3 && e3 >= 0 && e1 < s.len && s[e3] == 105 && s[e2] == 110 && s[e1] == 103 { return 3; } // VERB (-ing)
    return 4; // NOUN/OTHER
}
