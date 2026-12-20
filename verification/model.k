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
}
