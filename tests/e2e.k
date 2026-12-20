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

    var ld_bad = nn_loader::LoaderState { total: 0, batch_size: 2, cursor: 0, drop_last: false };
    let b_cfg = nn_loader::next_batch(ld_bad);
    assert(!b_cfg.ok && b_cfg.rc == 1);
    assert(nn_loader::loader_diagnostic(0) == "ok");
    assert(nn_loader::loader_diagnostic(1) == "invalid loader configuration");
    var ld_drop = nn_loader::LoaderState { total: 5, batch_size: 2, cursor: 4, drop_last: true };
    let b_drop = nn_loader::next_batch(ld_drop);
    assert(!b_drop.ok && b_drop.rc == 2);
    print("E2E OK");
}
