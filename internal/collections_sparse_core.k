namespace collections_sparse_core;
import std;

inline fn bijection_holds(sparse: const i64[64]&, dense: const i64[64]&, n: i64) -> bool {
    if n < 0 || n > 64 { return false; }
    for i in n {
        let id = dense[i];
        if id < 0 || id >= 64 { return false; }
        if sparse[id] != i { return false; }
    }
    return true;
}
