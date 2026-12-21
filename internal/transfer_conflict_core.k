namespace transfer_conflict_core;
import std;

// Strategy: 0=FAIL, 1=KEEP_LOCAL, 2=KEEP_REMOTE, 3=NEWEST_MTIME, 4=KEEP_BOTH
inline fn valid_strategy(s: i64) -> bool { return s >= 0 && s <= 4; }
