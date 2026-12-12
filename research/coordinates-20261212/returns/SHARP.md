# Primitive rational cycles attaining the two-step order threshold

**PROPOSED, elementary.** Keep the positive \(3x+1\) convention of
[SPAN](SPAN.md). Let \(B,P\) be coprime positive integers with
\[
             P\ge25,\qquad \gamma=\log_2 3 < \rho=B/P < 27/17 .
\]
There exist at least
\[
                  3^{(P-24)/5}                                      \tag{1}
\]
**different primitive positive rational cycles**, up to rotation, with
\[
       p=2P,\quad A=2B,\quad g=2,\quad h=1,\quad
       \boxed{D=2\rho},\qquad q\mid 2^B-3^P .
\]
Here \(D\) is the cumulative clock discrepancy span, \(q\) the actual
reduced denominator and \(h\) the order of \(3^P2^{-B}\bmod q\).
This attains the lower bound of SPAN with \(h<g\).

Along upper continued fraction convergents to \(\gamma\), all the
constructed cycles satisfy
\[
             D\longrightarrow2\gamma,\qquad
             \frac{\max_i x_i}{\min_i x_i}\longrightarrow9 .
\]
Thus both limiting constants in the span and physical width
obstructions are sharp for rational cycles. The examples allow
changing denominators. We give a specific remaining full-divisibility
test for an integer example in §4.

## 1. Two columns crossing in one reduced lap

Set
\[
      F_i=3+\lceil(i-2)\rho\rceil,\qquad b_i=F_{i+1}-F_i,\qquad
      \theta_i=\{(2-i)\rho\}.
\]
Then \(F_0=0,\ F_P=B\) and \(F_i-i\rho=3-2\rho+\theta_i\).
We use a sequence of triples \(s_i=(e_i,f_i,d_i)\), \(0\le i\le P\).
A legal transition from \(s_i\) to \(s_{i+1}\) over \(b_i\) has
\[
 \begin{split}
 a_i&=b_i+e_{i+1}-e_i\ge1,\\
 a_{P+i}&=b_i+f_{i+1}-f_i\ge1,\\
 2^{b_i}d_{i+1}&=3d_i+2^{f_i}-2^{e_i}.
 \end{split}                                                         \tag{2}
\]
The endpoints are \((3,0,1)\) and \((0,3,-1)\), with grades
\(e_i,f_i\in\{0,1,2\}\) at all interior dates. Require also
\(s_2=(2,0,-3)\).

The \(2P\) positive exponents in (2) sum to \(2B\). They give a
positive rational cycle by the standard affine fixed point formula
\[
         x_0=\frac{\sum_{i<2P}3^{2P-1-i}2^{E_i}}{2^{2B}-3^{2P}},
             \qquad E_i=\sum_{j<i}a_j .
\]
Indeed this is the fixed point of the composed affine map. Rotating
gives each \(x_i\) by the corresponding formula since the new fixed
point is unique. Its numerator and denominator are odd, so the
exponents are exact. The denominator is prime to 3 and stays the
same after reduction at each position.

Form \(U_i=2^{e_i}x_i\) and \(V_i=2^{f_i}x_{P+i}\). The endpoints
are crossed, \(U_P=V_0\) and \(V_P=U_0\). The difference
\(R_i=V_i-U_i-d_i\) satisfies
\[
         2^{b_i}R_{i+1}=3R_i,\qquad R_P=-R_0 .
\]
Hence \(R_i=0\) throughout. In particular
\[
                      x_P=8x_0+1 .                                  \tag{3}
\]
This exact order reversal is the purpose of the third coordinate
in (2).

The discrepancies are
\[
    H_i=\theta_i+e_i-2\rho,\qquad H_{P+i}=\theta_i+f_i-2\rho
                  \qquad (0\le i<P).
\]
The maximum is 0, attained only at date 0 since \(2\rho>3\).
The minimum is \(-2\rho\), attained at \(P+2\).
The unique maximum rules out any shorter period. Indeed a repeated
word of exponents repeats its discrepancy at the subperiod, and
a repeated state forces a repeated word. Thus \(g=2\).

Finally \(E_P=B-3\). Reducing the recurrence for \(P\) steps
modulo \(q\) at the numerators, (3) gives
\(3^P n_0\equiv 2^{B-3} n_P\equiv2^B n_0\bmod q\).
Thus \(q\mid 2^B-3^P\) and \(h=1\).

## 2. Templates with independent choices

The winding word \(b_0\ldots b_{P-1}\) starts with `2122121` and
ends with `22121212212122121`. Immediately after the prefix there
is a `22`. The statements follow by substitution in \(F_i\), using
periodicity at the right end. The relevant ceilings of \(j\rho\)
have \(|j|\le19\) and are constant across the open interval
\((19/12,27/17)\) containing our slopes. In fact
\(27\cdot12-19\cdot17=1\), so every interior fraction has denominator
at least 29. That \(19/12<\gamma<27/17\) follows by integer powers.

A length \(l\) subword has sum either \(\lfloor l\rho\rfloor\) or
\(\lceil l\rho\rceil\). This forbids `11` and `222`, hence
consecutive starts of `22` delimit an alternating continuation
of one double two. Their distance is odd. Distance three would
give `22122` with sum 9, exceeding \(\lceil5\rho\rceil=8\).
Distance at least nine would give `1212121` with sum 10, below
\(\lfloor7\rho\rfloor=11\). Thus the middle after removing prefix
and suffix is a concatenation of `22121` and `2212121`, since
the suffix itself begins with `22`.

Use the following names for triples in (2).

| Name | Triple | Name | Triple | Name | Triple |
|---|---|---|---|---|---|
| A | \((3,0,1)\) | F | \((2,2,-8)\) | K | \((0,1,-1)\) |
| B | \((2,0,-1)\) | G | \((1,2,-6)\) | L | \((0,3,-1)\) |
| C | \((2,0,-3)\) | H | \((1,1,-4)\) | M | \((1,1,-8)\) |
| D | \((2,1,-6)\) | I | \((0,1,-3)\) | N | \((0,0,-6)\) |
| E | \((1,0,-5)\) | J | \((1,2,-2)\) | O | \((0,2,-9)\) |

The following paths record only **destinations** for the respective
letters, reading left to right. Direct substitution verifies (2).

| Input winding | Start | Possible destination strings |
|---|---|---|
| `2122121` | A | `BCCCDEF` |
| `22121` | F | `GHDEF`, `DEMGF`, `DEFGF` |
| `2212121` | F | `GHGHDEF`, `GHDEMGF`, `GHDEFGF`, `DEMNOGF`, `DEMGFGF`, `DEFGFGF` |
| `22121212212122121` | F | `GHGHGHGHIHIHIJJKL` |

Each middle block returns to F. Its choices can be made independently.
The paths are distinguished by their grade sequences. Given the
exponent word at the unique maximum of \(H\), the windings and
starting grades recover all grades by (2), so no two choices give
rotations of the same cycle. If the two middle block counts are
\(r,s\), the total is \(3^r6^s\) with \(5r+7s=P-24\).
Since \(6^5>3^7\), this proves (1).

## 3. Limiting physical width

For any positive cycle here,
\[
  \log_2(x_i/x_0)
    =-H_i-i(\rho-\gamma)
       +\sum_{j<i}\log_2(1+1/(3x_j)).
\]
The correction sum over the full period is \(2P(\rho-\gamma)\).
Hence the error from \(-H_i\) is at most \(2P(\rho-\gamma)\) for
every \(i\). Upper convergents have \(0<\rho-\gamma<P^{-2}\)
and unbounded \(P\), so the logarithmic physical width differs
from \(2\rho\) by \(o(1)\). In particular the ratio tends to
\(2^{2\gamma}=9\), as asserted.

## 4. Full divisibility is still required

Let \(C=\sum_{i<P}3^{P-1-i}2^{E_i}\). The first half and (3)
give
\[
         x_0=\frac{C-2^{B-3}}{2^B-3^P}.
\]
Consequently an ordinary cycle from these templates requires and
is equivalent to \(2^B-3^P\mid C-2^{B-3}\). This is stronger than
the denominator order condition. Our construction supplies no such
divisibility. For a direct indication of the remaining scale, the
positive correction at date 0 is at most \(2P(\rho-\gamma)\).
The first-half formula permits growing denominators even as the
excess clock tends to zero.

## 5. Checks

[Sharp.lean](Sharp.lean) verifies the displayed paths, the two finite
choice lists and the implication of a supplied crossed pair of lifted
recurrences for the initial difference. Run
`lean -DwarningAsError=true Sharp.lean` with Lean 4.36.0 and
the imported Mathlib modules. The printed dependencies of
`ReturnSharp.charts` are `propext`, and those of `ReturnSharp.crossed`
are `propext`, `Classical.choice`, `Quot.sound`. The decomposition,
word construction, primitivity, counting and asymptotics are written
proofs.

Run `python -B test_span.py`. The test independently generates the
short and long middle paths, then constructs three full rational
cycles at each of the 159 eligible slopes with \(25\le P\le400\).
It checks primitivity, valuation sums, the actual reduced denominator
and order and the exact span of all 477 cycles.
