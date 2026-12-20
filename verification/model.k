import std;
import source_tokens from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ti in 0..16 {
        let tok = if ti == 0 { "fn" }
            else if ti == 1 { "let" }
            else if ti == 2 { "struct" }
            else if ti == 3 { "return" }
            else if ti == 4 { "foo" }
            else if ti == 5 { "_x1" }
            else if ti == 6 { "Bar" }
            else if ti == 7 { "0" }
            else if ti == 8 { "12345" }
            else if ti == 9 { "//doc" }
            else if ti == 10 { "//" }
            else if ti == 11 { "" }
            else if ti == 12 { "9a" }
            else if ti == 13 { "a-b" }
            else if ti == 14 { "@" }
            else { "1.2" };
        let want_k = if ti <= 3 { 1 } else if ti <= 6 { 2 } else if ti <= 8 { 3 } else if ti <= 10 { 4 } else { 0 };
        let exp = want_k > 0;
        let r = source_tokens::classify_tokens(tok);
        let post = if exp { r.rc == 0 && r.kind == want_k } else { r.rc > 0 && r.kind == 0 };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
