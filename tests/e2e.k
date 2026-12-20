import std;
import science_symbolic from "..";

fn main() {
    let r = science_symbolic::simplify(0, 2, 3, -2, 5);
    assert(r.ok && r.is_const && r.coeff == 0 && r.constant == 8);
    var rm = r;
    assert(science_symbolic::eval_sym(rm, 99) == 8);

    let nl = science_symbolic::simplify(2, 1, 0, 1, 0);
    assert(!nl.ok && nl.rc == 2);
    assert(science_symbolic::symbolic_diagnostic(nl.rc) == "non-linear product unsupported in linear ring");

    let d = science_symbolic::simplify(3, 7, 4, 0, 0);
    assert(d.ok && d.is_const && d.constant == 7);

    let bad_op = science_symbolic::simplify(9, 1, 0, 0, 0);
    assert(!bad_op.ok && bad_op.rc == 1);
    assert(science_symbolic::symbolic_diagnostic(0) == "ok");
    assert(science_symbolic::symbolic_diagnostic(1) == "invalid symbolic operator");
    let sub = science_symbolic::simplify(1, 5, 3, 2, 1);
    assert(sub.ok && !sub.is_const && sub.coeff == 3 && sub.constant == 2);
    let mul = science_symbolic::simplify(2, 0, 3, 2, 4);
    assert(mul.ok && !mul.is_const && mul.coeff == 6 && mul.constant == 12);
    print("E2E OK");
}
