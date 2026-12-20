import std;
import collections_sparse from "..";

fn main() {
    var s = collections_sparse::SparseSet { .. };
    var has = false;
    // 01: insert, remove middle element (swap-with-last), re-insert
    assert(collections_sparse::insert_id(s, 3) == 0);
    assert(collections_sparse::insert_id(s, 7) == 0);
    assert(collections_sparse::insert_id(s, 11) == 0 && s.len == 3);
    assert(collections_sparse::remove_id(s, 3) == 0 && s.len == 2);
    assert(collections_sparse::contains_id(s, 3, has) == 0 && !has);
    assert(collections_sparse::contains_id(s, 11, has) == 0 && has);
    assert(collections_sparse::valid_bijection(s));

    // 02: out of universe diagnostic
    let rc_oob = collections_sparse::contains_id(s, 64, has);
    assert(rc_oob == 1 && !has && collections_sparse::sparse_diagnostic(rc_oob) == "id out of universe 0..63");

    // 03: re-insert previously removed id
    assert(collections_sparse::insert_id(s, 3) == 0 && collections_sparse::contains_id(s, 3, has) == 0 && has);
    print("E2E OK");
}
