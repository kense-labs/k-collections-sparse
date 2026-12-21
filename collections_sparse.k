namespace collections_sparse;
import std;
import .internal.collections_sparse_core;

struct SparseSet {
    len:    i64     = 0,
    sparse: i64[64] = [-1; 64],
    dense:  i64[64] = [0; 64],
}

inline fn sparse_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "id out of universe 0..63";
}

inline fn contains_id(s: SparseSet&, id: i64, found: bool&) -> i64 {
    found = false;
    if id < 0 || id >= 64 {
        return 1;
    }
    let idx = s.sparse[id & 63];
    found = idx >= 0 && idx < s.len && s.dense[idx] == id;
    return 0;
}

inline fn insert_id(s: SparseSet&, id: i64) -> i64 {
    var has = false;
    let rc = contains_id(s, id, has);
    if rc != 0 { return rc; }
    if has { return 0; }
    s.sparse[id & 63] = s.len;
    s.dense[s.len & 63] = id;
    s.len += 1;
    return 0;
}

inline fn remove_id(s: SparseSet&, id: i64) -> i64 {
    var has = false;
    let rc = contains_id(s, id, has);
    if rc != 0 { return rc; }
    if !has { return 0; }
    let idx = s.sparse[id & 63];
    let last_id = s.dense[(s.len - 1) & 63];
    s.dense[idx & 63] = last_id;
    s.sparse[last_id & 63] = idx;
    // Deliberately leave stale sparse[id] untouched (standard O(1) sparse set)
    s.len -= 1;
    return 0;
}

inline fn valid_bijection(s: SparseSet&) -> bool {
    return collections_sparse_core::bijection_holds(s.sparse, s.dense, s.len);
}

inline fn clear(s: SparseSet&) {
    s.len = 0;
}

inline fn is_empty(s: SparseSet&) -> bool {
    return s.len == 0;
}

inline fn size(s: SparseSet&) -> i64 {
    return s.len;
}

inline fn at(s: SparseSet&, idx: i64) -> i64 {
    if idx < 0 || idx >= s.len { return -1; }
    return s.dense[idx & 63];
}

inline fn intersect(a: SparseSet&, b: SparseSet&, out: SparseSet&) {
    out.len = 0;
    if a.len <= b.len {
        for i in a.len {
            let id = a.dense[i & 63];
            var has = false;
            let _ = contains_id(b, id, has);
            if has { let _ = insert_id(out, id); }
        }
    } else {
        for i in b.len {
            let id = b.dense[i & 63];
            var has = false;
            let _ = contains_id(a, id, has);
            if has { let _ = insert_id(out, id); }
        }
    }
}

inline fn union_into(a: SparseSet&, b: SparseSet&, out: SparseSet&) {
    out.len = 0;
    for i in a.len {
        let _ = insert_id(out, a.dense[i & 63]);
    }
    for i in b.len {
        let _ = insert_id(out, b.dense[i & 63]);
    }
}
