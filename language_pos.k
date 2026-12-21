namespace language_pos;

import std;
import .internal.language_pos_core;

struct PosResult {
    ok:    bool    = false,
    rc:    i64     = 0,
    count: i64     = 0,
    tags:  i64[32] = [0; 32], // 1=NUM, 2=ADV, 3=VERB, 4=NOUN
}

inline fn pos_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "max_tokens must be in 1..32";
}

inline fn tag_words(text: const u8[:], max_tokens: i64) -> PosResult {
    if max_tokens < 1 || max_tokens > 32 {
        return PosResult { ok: false, rc: 1, .. };
    }
    var out = PosResult { ok: true, rc: 0, .. };
    var i: i64 = 0;
    while i < text.len && out.count < max_tokens {
        while i < text.len && text[i] == 32 { i += 1; }
        let start = i;
        while i < text.len && text[i] != 32 { i += 1; }
        if i > start {
            out.tags[out.count & 31] = language_pos_core::classify_token(text, start, i);
            out.count += 1;
        }
    }
    return out;
}
