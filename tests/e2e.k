import std;
import source_tokens from "..";

fn main() {
    assert(source_tokens::classify_tokens("fn").kind == 1);
    assert(source_tokens::classify_tokens("my_var").kind == 2);
    assert(source_tokens::classify_tokens("42").kind == 3);
    assert(source_tokens::classify_tokens("// hi").kind == 4);

    let bad = source_tokens::classify_tokens("1abc");
    assert(!bad.ok && bad.rc == 2);
    assert(source_tokens::tokens_diagnostic(bad.rc) == "unrecognized_token_lexeme");
    assert(source_tokens::tokens_diagnostic(99) == "unknown_error");
    let e1 = source_tokens::classify_tokens("");
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
