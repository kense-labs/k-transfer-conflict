namespace transfer_conflict;
import std;
import .internal.transfer_conflict_core;

// Winner: 0=NONE, 1=LOCAL, 2=REMOTE, 3=BOTH
struct ConflictResolution {
    ok:           bool = false,
    rc:           i64  = 0,
    winner:       i64  = 0,
    renamed_copy: bool = false,
}

inline fn conflict_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_conflict_strategy_or_mtime"; }
    if rc == 2 { return "manual_resolution_required"; }
    if rc == 3 { return "mtime_tie_cannot_pick_winner"; }
    return "unknown_conflict_error";
}

inline fn resolve_conflict(
    strategy:     i64,
    local_hash:   u64,
    remote_hash:  u64,
    local_mtime:  i64,
    remote_mtime: i64,
) -> ConflictResolution {
    if !transfer_conflict_core::valid_strategy(strategy) || local_mtime < 0 || remote_mtime < 0 {
        return ConflictResolution { ok: false, rc: 1, .. };
    }
    if local_hash == remote_hash {
        return ConflictResolution { ok: true, rc: 0, winner: 1, renamed_copy: false };
    }
    if strategy == 0 {
        return ConflictResolution { ok: false, rc: 2, winner: 0, renamed_copy: false };
    }
    if strategy == 1 {
        return ConflictResolution { ok: true, rc: 0, winner: 1, renamed_copy: false };
    }
    if strategy == 2 {
        return ConflictResolution { ok: true, rc: 0, winner: 2, renamed_copy: false };
    }
    if strategy == 3 {
        if local_mtime == remote_mtime {
            return ConflictResolution { ok: false, rc: 3, winner: 0, renamed_copy: false };
        }
        return ConflictResolution {
            ok:           true,
            rc:           0,
            winner:       if local_mtime > remote_mtime { 1 } else { 2 },
            renamed_copy: false,
        };
    }
    return ConflictResolution { ok: true, rc: 0, winner: 3, renamed_copy: true };
}
