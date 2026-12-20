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
    // diagnostic coverage
    assert(transfer_conflict::conflict_diagnostic(0) == "ok");
    assert(transfer_conflict::conflict_diagnostic(1) == "invalid_conflict_strategy_or_mtime");
    assert(transfer_conflict::conflict_diagnostic(2) == "manual_resolution_required");
    assert(transfer_conflict::conflict_diagnostic(3) == "mtime_tie_cannot_pick_winner");
    assert(transfer_conflict::conflict_diagnostic(99) == "unknown_conflict_error");
    assert(transfer_conflict::conflict_diagnostic(-1) == "unknown_conflict_error");
    // edge coverage
    let r_loc = transfer_conflict::resolve_conflict(1, 1, 2, 100, 200);
    assert(r_loc.ok && r_loc.winner == 1 && !r_loc.renamed_copy);
    let r_rem = transfer_conflict::resolve_conflict(2, 1, 2, 100, 200);
    assert(r_rem.ok && r_rem.winner == 2 && !r_rem.renamed_copy);
    print("E2E OK");
}
