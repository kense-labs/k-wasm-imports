namespace wasm_imports;

import std;
import .internal.wasm_imports_core;

struct ImportTable {
    count:   i64    = 2,
    mod_ids: i64[8] = [1, 1, 0, 0, 0, 0, 0, 0],
    sym_ids: i64[8] = [10, 20, 0, 0, 0, 0, 0, 0],
    kinds:   i64[8] = [1, 2, 0, 0, 0, 0, 0, 0], // 1=func, 2=memory
    targets: i64[8] = [100, 200, 0, 0, 0, 0, 0, 0],
}

struct ResolvedImport {
    ok:        bool = false,
    rc:        i64  = 0,
    target_id: i64  = 0,
}

fn imports_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid import module, symbol, or kind"; }
    return "import not found or kind mismatch";
}

fn resolve_import(t: const ImportTable&, mod_id: i64, sym_id: i64, kind: i64) -> ResolvedImport {
    if mod_id <= 0 || sym_id <= 0 || !wasm_imports_core::kind_valid(kind) {
        return ResolvedImport { ok: false, rc: 1, target_id: 0 };
    }
    for i in 0..t.count {
        if t.mod_ids[i] == mod_id && t.sym_ids[i] == sym_id && t.kinds[i] == kind {
            return ResolvedImport { ok: true, rc: 0, target_id: t.targets[(i) & 7] };
        }
    }
    return ResolvedImport { ok: false, rc: 2, target_id: 0 };
}
