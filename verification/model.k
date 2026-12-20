import std;
import science_symbolic from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op in 0..5 {
        for a1 in 0..2 {
            for a2 in 0..2 {
                let b1: i64 = 3;
                let b2: i64 = 2;
                let res = science_symbolic::simplify(op, a1, b1, a2, b2);
                let exp = op >= 0 && op <= 3 && !(op == 2 && a1 != 0 && a2 != 0);
                var post = !exp && res.rc > 0;
                if exp {
                    var rm = res;
                    let v = science_symbolic::eval_sym(rm, 5);
                    let lhs = a1 * 5 + b1;
                    let rhs = a2 * 5 + b2;
                    let ev = if op == 0 { lhs + rhs } else if op == 1 { lhs - rhs } else if op == 2 { lhs * rhs } else { a1 };
                    post = res.rc == 0 && v == ev && res.is_const == (res.coeff == 0);
                }
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
