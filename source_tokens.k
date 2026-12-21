namespace source_tokens;

import std;
import .internal.source_tokens_core;

// kind: 1=keyword, 2=ident, 3=number, 4=comment
struct TokenClass {
    ok:   bool = false,
    rc:   i64  = 0,
    kind: i64  = 0,
}

inline fn tokens_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_token"; }
    if rc == 2 { return "unrecognized_token_lexeme"; }
    return "unknown_error";
}

inline fn classify_tokens(tok: const u8[:]) -> TokenClass {
    if tok.len == 0 {
        return TokenClass { ok: false, rc: 1, kind: 0 };
    }
    if starts_with(tok, "//") {
        return TokenClass { ok: true, rc: 0, kind: 4 };
    }
    if source_tokens_core::is_keyword(tok) { return TokenClass { ok: true, rc: 0, kind: 1 }; }
    if source_tokens_core::is_ident(tok) { return TokenClass { ok: true, rc: 0, kind: 2 }; }
    if source_tokens_core::is_digits(tok) { return TokenClass { ok: true, rc: 0, kind: 3 }; }
    return TokenClass { ok: false, rc: 2, kind: 0 };
}
