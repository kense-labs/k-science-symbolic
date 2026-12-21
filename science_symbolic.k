namespace science_symbolic;

import std;
import .internal.science_symbolic_core;

struct SymLinear {
    ok:       bool = false,
    rc:       i64  = 0,
    coeff:    i64  = 0,
    constant: i64  = 0,
    is_const: bool = false,
}

inline fn symbolic_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid symbolic operator"; }
    return "non-linear product unsupported in linear ring";
}

// Combines (a1*x + b1) <op> (a2*x + b2): op 0=ADD, 1=SUB, 2=MUL(at least one const), 3=DERIV
inline fn simplify(op: i64, a1: i64, b1: i64, a2: i64, b2: i64) -> SymLinear {
    if op < 0 || op > 3 {
        return SymLinear { ok: false, rc: 1, .. };
    }
    if op == 0 {
        let a = a1 + a2;
        let b = b1 + b2;
        return SymLinear { ok: true, rc: 0, coeff: a, constant: b, is_const: a == 0 };
    }
    if op == 1 {
        let a = a1 - a2;
        let b = b1 - b2;
        return SymLinear { ok: true, rc: 0, coeff: a, constant: b, is_const: a == 0 };
    }
    if op == 2 {
        if a1 != 0 && a2 != 0 {
            return SymLinear { ok: false, rc: 2, .. };
        }
        let a = a1 * b2 + a2 * b1;
        let b = b1 * b2;
        return SymLinear { ok: true, rc: 0, coeff: a, constant: b, is_const: a == 0 };
    }
    // op == 3: d/dx (a1*x + b1) = a1
    return SymLinear { ok: true, rc: 0, coeff: 0, constant: a1, is_const: true };
}

inline fn eval_sym(s: SymLinear&, x: i64) -> i64 {
    return science_symbolic_core::eval_linear(s.coeff, s.constant, x);
}
