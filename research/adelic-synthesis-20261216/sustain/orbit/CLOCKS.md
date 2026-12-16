# Separation of two sequences of cumulative inverse exponents

**Proposed consequence of [Wait §1](WAIT.md).** Fix an exponent
cap $E$. Consider two legal inverse histories from the same ternary
unit, without a probability law. Write $S_i^w,S_i^v$ for their
respective cumulative exponents after $i$ edges, $X_i^w,X_i^v$
for their states, and $\Delta_i=S_i^w-S_i^v$. Suppose they first
disagree on edge $j$, numbering edges from one, and have common
length $t\ge j$. Set
$$
         F_i=X_i^w-2^{\Delta_i}X_i^v,\qquad
         r=\#\{1\le i\le t:\Delta_i\ne0\}.
$$
Then $F_t$ is a nonzero dyadic rational and
$$
     \boxed{\quad
       1+t-j+v_3(F_t)
         \le C_E\exp\left(\frac{C_E r}{\log(r+2)}\right).
     \quad}                                                      \tag{1}
$$
In particular, with equal exponent totals and endpoints in the
same class modulo $3^k$, the cumulative exponent sequences differ
at $\gg_E\log M\log\log M$ positions for large $M=3+t-j+k$.
The labels themselves may be arbitrary subject to the cap, and
the source need not be rational.

## 1. Varying the homogeneous multiplier

In Wait (2) replace the bound on the number of dates with
$(e_i,u_i)\ne(4,0)$ by a bound $b$ on the number with $u_i\ne0$,
and allow all $1\le e_i\le E$. Then the same conclusion holds
with constants also depending on $E$. Here are the changes to
that proof.

* With $S_i$ the actual cumulative sum, use
  $\log|W_i|\le C(L_0+b)+i\log(3/2)$ since $S_i\ge i$.
  The denominator has log at most $S_i\log2+C(L_0+b)$.
  Thus $v_2(W_i)\ge-S_i-C(L_0+b)$, and both orders in Wait (3)
  are bounded above by $O_E(i+L_0+b)$.
* Take powers $R$ of $K=16(E+1)$ and sparse blocks $[R/K,R)$.
  Select $a\in[R/K,2R/K]$ with a subsequent empty interval of
  length $R/(2K(k+1))$ by the same gap count.
* In Wait (5) factor $3^s2^{-S_{t+1}}$ from a group on $[s,t]$.
  The remaining dyadic factor has height $O_E(d+b)$ by
  $0\le S_{t+1}-S_{i+1}\le E(t-i)$ for $s\le i\le t$.
  In the merge rule the left side of the width inequality
  becomes $S_{t_H+1}-S_{t_G+1}\ge t_H-t_G$. This still gives
  widths at most $C_E^k\Delta$. The initial binary gap holds by
  $S_{t_G+1}-S_a\ge t_G+1-a$ and the chosen empty interval.
* In the local bounds of Wait §1.2 replace $4t$ by $S_{t+1}$
  and $4a$ by $S_a$. Add $a\log(3/2)$ to the first real bound.
  The net contribution before the group errors is at most
  $-R\log3+(2R/K)(E\log2+\log(3/2))$.
  This leaves a fixed positive saving after the errors as before.
  The total variations stay $O_E(R)$ by monotonicity of $S_i$.
  The height lower bound and determinant use the separated binary
  orders exactly as in Wait. The change of geometric base keeps
  $\gg_E\log D'$ disjoint scales in the final summation.

This proves the asserted variant, including the bound on the final
ternary order.

## 2. The ordinary, unshifted difference

Use departure labels $e_i^w,e_i^v$ on the edges from date $i$ to
$i+1$. The recurrence is
$$
          3F_{i+1}=2^{e_i^w}F_i+2^{\Delta_{i+1}}-1,\qquad F_0=0.
$$
As in Wait §2, all values are dyadic by legality at three.
For $i\ge j$, vanishing would give
$C_i^w=2^{\Delta_i}C_i^v$ for the ordinary integer offsets.
Both are odd, so $\Delta_i=0$. Equal totals and equal offsets
recover identical words by binary decoding, which is impossible.
The nonzero corrections occur exactly at the $r$ disagreements.
Their heights are $O_E(r)$ since the discrepancy changes by at most
$E$ per edge and starts at zero. Apply §1 from date $j$, whose
nonzero launch has bounded height, to obtain (1).

For distinct positive odd integer sources $x,y$ prime to three
one can compare to any fixed offset $c\in\mathbb Z$. Set
$F_i=X_i^w-2^{\Delta_i-c}X_i^v$ and
$r_c=\#\{1\le i\le t:\Delta_i\ne c\}$. When at least one date
matches, $r_c<t$, we have
$$
    1+t+v_3(F_t)
       \le C_E(1+\log(x+y))
           \exp\left(\frac{C_E(r_c+1)}{\log(r_c+2)}\right).        \tag{2}
$$
One has $|c|\le E(r_c+1)$ by the first match.
All discrepancies from $c$ likewise have size $O_E(r_c+1)$.
The launch height is at most $\log(x+y)+O_E(r_c+1)$.
A zero at any date would force equal odd integer states and
hence equal sources by unique forward iteration. Thus §1 applies.
An arbitrary offset with no matching date need not satisfy a
ternary order bound. The length bound without $v_3(F_t)$ holds
for every offset trivially in that case.

[check_wait.py](check_wait.py) checks the shifted and unshifted
difference identities, forced padding and binary recovery on
finite integer samples. These checks do not address the
asymptotic estimate. A lower separation bound does not give
the upper description bound needed for descent.
