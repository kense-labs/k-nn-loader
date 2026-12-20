import std;
import nn_loader from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cur in 0..6 {
        for dl in 0..2 {
            var ld = nn_loader::LoaderState { total: 5, batch_size: 2, cursor: cur, drop_last: dl == 1 };
            let res = nn_loader::next_batch(ld);
            let rem = 5 - cur;
            let expected = rem > 0 && (dl == 0 || rem >= 2);
            let post = if expected {
                res.rc == 0 && res.start == cur && res.end == ld.cursor && res.size > 0 && res.end <= 5
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
