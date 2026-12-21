namespace collections_sparse;
import std;
import .internal.collections_sparse_core;

struct SparseSet {
    len:    i64     = 0,
    sparse: i64[64] = [-1; 64],
    dense:  i64[64] = [0; 64],
}

fn sparse_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "id out of universe 0..63";
}

fn contains_id(s: SparseSet&, id: i64, found: bool&) -> i64 {
    found = false;
    if id < 0 || id >= 64 {
        return 1;
    }
    let idx = s.sparse[(id) & 63];
    found = idx >= 0 && idx < s.len && s.dense[idx] == id;
    return 0;
}

fn insert_id(s: SparseSet&, id: i64) -> i64 {
    var has = false;
    let rc = contains_id(s, id, has);
    if rc != 0 { return rc; }
    if has { return 0; }
    s.sparse[id] = s.len;
    s.dense[(s.len) & 63] = id;
    s.len += 1;
    return 0;
}

fn remove_id(s: SparseSet&, id: i64) -> i64 {
    var has = false;
    let rc = contains_id(s, id, has);
    if rc != 0 { return rc; }
    if !has { return 0; }
    let idx = s.sparse[id];
    let last_id = s.dense[(s.len - 1) & 63];
    s.dense[(idx) & 63] = last_id;
    s.sparse[(last_id) & 63] = idx;
    // Deliberately leave stale sparse[id] untouched (standard O(1) sparse set)
    s.len -= 1;
    return 0;
}

fn valid_bijection(s: SparseSet&) -> bool {
    return collections_sparse_core::bijection_holds(s.sparse, s.dense, s.len);
}
