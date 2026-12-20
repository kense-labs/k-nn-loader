import std;
import nn_loader from "..";

fn main() {
    var ld = nn_loader::LoaderState { total: 5, batch_size: 2, cursor: 0, drop_last: false };
    let b1 = nn_loader::next_batch(ld);
    let b2 = nn_loader::next_batch(ld);
    let b3 = nn_loader::next_batch(ld);
    let b4 = nn_loader::next_batch(ld);
    assert(b1.ok && b1.size == 2 && b2.ok && b2.size == 2 && b3.ok && b3.size == 1 && !b4.ok && b4.rc == 2);
    assert(nn_loader::loader_diagnostic(b4.rc) == "epoch exhausted");

    var ld2 = nn_loader::LoaderState { total: 4, batch_size: 2, cursor: 2, drop_last: true };
    let exact = nn_loader::next_batch(ld2);
    assert(exact.ok && exact.size == 2);
    print("E2E OK");
}
