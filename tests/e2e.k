import std;
import wasm_imports from "..";

fn main() {
    let t = wasm_imports::ImportTable { .. };
    let r = wasm_imports::resolve_import(t, 1, 10, 1);
    assert(r.ok && r.target_id == 100);

    let wrong_k = wasm_imports::resolve_import(t, 1, 10, 2);
    assert(!wrong_k.ok && wrong_k.rc == 2);
    assert(wasm_imports::imports_diagnostic(wrong_k.rc) == "import not found or kind mismatch");

    let bad = wasm_imports::resolve_import(t, 0, 10, 1);
    assert(!bad.ok && bad.rc == 1);
    print("E2E OK");
}
