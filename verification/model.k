import std;
import collections_sparse from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for rem_a in 0..4 {
        var s = collections_sparse::SparseSet { .. };
        // Insert 0,1,2,3 then remove rem_a, leaving stale sparse[rem_a] < new len
        for x in 4 { let _ = collections_sparse::insert_id(s, x); }
        let _ = collections_sparse::remove_id(s, rem_a);
        for q in 0..6 {
            let want = q < 4 && q != rem_a;
            var has = false;
            let rc = collections_sparse::contains_id(s, q, has);
            let ok = rc == 0 && collections_sparse::valid_bijection(s) && s.len == 3;
            law(k, want, has, ok);
            k += 1;
        }
    }
    var a = collections_sparse::SparseSet { .. };
    var b = collections_sparse::SparseSet { .. };
    var inter = collections_sparse::SparseSet { .. };
    var uni = collections_sparse::SparseSet { .. };
    let _ = collections_sparse::insert_id(a, 1);
    let _ = collections_sparse::insert_id(a, 2);
    let _ = collections_sparse::insert_id(b, 2);
    let _ = collections_sparse::insert_id(b, 3);
    collections_sparse::intersect(a, b, inter);
    collections_sparse::union_into(a, b, uni);
    let ok_ops = collections_sparse::size(inter) == 1 && collections_sparse::at(inter, 0) == 2 && collections_sparse::size(uni) == 3 && collections_sparse::valid_bijection(uni);
    collections_sparse::clear(uni);
    law(k, true, ok_ops, collections_sparse::is_empty(uni));
}
