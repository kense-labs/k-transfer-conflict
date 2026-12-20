import std;
import transfer_conflict from "..";

fn main() {
    // 01: newest mtime picks remote, keep_both preserves both
    let r1 = transfer_conflict::resolve_conflict(3, 1, 2, 100, 200);
    assert(r1.ok && r1.winner == 2 && !r1.renamed_copy);
    let r2 = transfer_conflict::resolve_conflict(4, 1, 2, 100, 100);
    assert(r2.ok && r2.winner == 3 && r2.renamed_copy);

    // 02: diagnostics for fail strategy, mtime tie, bad strategy
    let e1 = transfer_conflict::resolve_conflict(0, 1, 2, 100, 200);
    assert(!e1.ok && e1.rc == 2 && transfer_conflict::conflict_diagnostic(e1.rc) == "manual_resolution_required");
    let e2 = transfer_conflict::resolve_conflict(3, 1, 2, 150, 150);
    assert(!e2.ok && e2.rc == 3 && transfer_conflict::conflict_diagnostic(e2.rc) == "mtime_tie_cannot_pick_winner");
    let e3 = transfer_conflict::resolve_conflict(9, 1, 2, 100, 200);
    assert(!e3.ok && e3.rc == 1 && transfer_conflict::conflict_diagnostic(e3.rc) == "invalid_conflict_strategy_or_mtime");

    // 03: identical hashes resolve cleanly even under fail strategy
    let r3 = transfer_conflict::resolve_conflict(0, 77, 77, 100, 100);
    assert(r3.ok && r3.winner == 1);
    print("E2E OK");
}
