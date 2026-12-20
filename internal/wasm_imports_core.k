namespace wasm_imports_core;

import std;

fn kind_valid(kind: i64) -> bool {
    return kind >= 1 && kind <= 4;
}
