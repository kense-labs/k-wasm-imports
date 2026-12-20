import std;
import wasm_imports from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let t = wasm_imports::ImportTable { .. };
    let syms = [10, 20, 30];
    for mid in 0..3 {
        for si in 0..3 {
            for k in 0..4 {
                let sym = syms[si];
                let exp = mid == 1 && ((sym == 10 && k == 1) || (sym == 20 && k == 2));
                let want_t = if sym == 10 { 100 } else { 200 };
                let r = wasm_imports::resolve_import(t, mid, sym, k);
                let post = if exp { r.rc == 0 && r.target_id == want_t } else { r.rc > 0 && r.target_id == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
