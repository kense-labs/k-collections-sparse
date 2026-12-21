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
    assert(!collections_sparse::is_empty(s) && collections_sparse::size(s) == 3 && collections_sparse::at(s, 0) >= 0 && collections_sparse::at(s, 9) == -1);

    // 04: set operations and O(1) clear
    var b = collections_sparse::SparseSet { .. };
    assert(collections_sparse::insert_id(b, 7) == 0 && collections_sparse::insert_id(b, 15) == 0);
    var inter = collections_sparse::SparseSet { .. };
    var uni = collections_sparse::SparseSet { .. };
    collections_sparse::intersect(s, b, inter);
    assert(collections_sparse::size(inter) == 1 && collections_sparse::contains_id(inter, 7, has) == 0 && has);
    collections_sparse::union_into(s, b, uni);
    assert(collections_sparse::size(uni) == 4 && collections_sparse::valid_bijection(uni));
    collections_sparse::clear(uni);
    assert(collections_sparse::is_empty(uni) && collections_sparse::size(uni) == 0);
    print("E2E OK");
}
