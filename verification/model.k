import std;
import transfer_conflict from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mtimes = [100, 200];
    for strat in 5 {
        for li in 2 {
            for ri in 2 {
                let r = transfer_conflict::resolve_conflict(strat, 1, 2, mtimes[li], mtimes[ri]);
                let tie = mtimes[li] == mtimes[ri];
                let exp = (strat == 1) || (strat == 2) || (strat == 4) || (strat == 3 && !tie);
                let post = if exp {
                    r.rc == 0 && r.winner >= 1 && r.winner <= 3 && r.renamed_copy == (strat == 4)
                } else {
                    r.rc != 0 && r.winner == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
