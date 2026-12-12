# Two-step clock obstruction at the full denominator

**PROPOSED, elementary.** Consider one signed primitive odd rational
cycle for the map that replaces \(x\) by the odd part of \(m x+1\),
where \(m\ge3\) is odd. The states \(x_i=n_i/q\) have distinct odd
signed numerators, a common positive denominator prime to \(2m\) and
are in lowest terms. Write
\[
 2^{a_i}x_{i+1}=m x_i+1,\qquad
 E_i=\sum_{j<i}a_j,\qquad A=E_p,\qquad
 g=\gcd(A,p),\quad B=A/g,\quad P=p/g .
\]
Here \(p\) is the least odd period and the sequence continues
periodically, with \(E_{i+p}=E_i+A\). Define
\[
 \rho=A/p,\qquad H_i=E_i-i\rho,\qquad
 D=\max_i H_i-\min_i H_i,\qquad
 h=\operatorname{ord}_q(m^P2^{-B})
\]
with \(h=1\) at \(q=1\). Then \(h\mid g\).

For the Collatz multiplier \(m=3\) we get
\[
       \boxed{\quad h<g\ \Longrightarrow\
                       D\ge \min(2\rho,\rho+2).\quad}                   \tag{1}
\]
In particular, positive cycles with \(D\le 2\log_2 3=3.169925\ldots\)
have full order \(h=g\), since \(\rho>\log_2 3\). For integers this
forces \(\gcd(A,p)=1\). When \(h<g\) and \(D<4\), there are at least
\(g/h-1\) distinct cycle values \(x\) with
\[
          8x+1\ \longrightarrow\ 6x+1\ \longrightarrow\ 9x+2         \tag{2}
\]
on the same cycle. Their positions satisfy
\[
       i(8x+1)\equiv i(x)\pmod{hP},\qquad
       H_{i(x)}-H_{i(9x+2)}=2\rho .                                  \tag{3}
\]
The \(9x+2\) are also distinct. In particular if the cycle is positive
and \(s\) is its minimum then at least \(g/h-1\) visits reach \(9s+2\).

The comparison point is the span \(<3\) order criterion for \(m=3\)
in [aiXiv 2612.00005v1, Theorem 1.1 and §2.1](https://aixiv.online/html/2612.00005v1).
The [earlier residue-fiber theorem](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/RESIDUE_FIBER_INVERSIONS.md)
works instead with actual state ratios. Here \(D\) is the range of
the cumulative clock discrepancy. We prove (1) directly below.
Neither bound controls cycles of arbitrary span and coprime clock.

## 1. Witnesses for each ordered cut

By the recurrence,
\(2^{E_i}n_i\equiv m^i n_0\bmod q\), so
\((m^P2^{-B})^g=1\bmod q\) by closing and cancelling \(n_0\).
This gives \(h\mid g\). Put \(G=g/h\). At row \(r\), a time modulo
\(hP\), use the \(G\) labels
\[
        2^{w_i}x_i,\qquad
        i=r+jhP,\qquad w_i=E_i-jhB,\qquad 0\le j<G.
\]
At row \(hP\) the list is the initial list multiplied by \(2^{hB}\)
and cyclically shifted by one. The labels are distinct by oddness and
simplicity. At each row their numerators \(2^{w_i} n_i\) all agree
modulo \(q\), using dyadic units and the definition of \(h\).
The successor of a label \(z=2^w x\) is \(N(z)=m z+2^w\).

Sort each row increasingly. As in [the rank-cut proof](HIGH.md),
every cut \(j\), \(1\le j<G\), has some row where a label at or
below rank \(j\) has strictly larger successor than a label above it.
Otherwise the bottom \(j\) would be invariant after the cyclic shift.
Let \(z_x=2^b x\) be that lower label and \(z_y=2^c y\) the label of
rank exactly \(j+1\). Even if the upper label used in the inversion
has higher rank than \(j+1\), positivity of the additive correction
gives
\[
                 0<m(z_y-z_x)<2^b .
\]
The difference divided by \(2^{\min(b,c)}\) is a positive integer,
by the common numerator residue at this row. Therefore \(d=b-c>0\),
and we have
\[
      y=2^d x+v,\quad v>0\text{ an odd integer},\quad m v+1<2^d ,
      \qquad H_{i(x)}-H_{i(y)}=d .                                   \tag{4}
\]
Oddness follows by multiplying by the odd denominator, and equality
\(m v+1=2^d\) would give a tie of successor labels. Each selected
\(y\) occupies a different rank and hence is distinct. No sign of
the state was needed in this ranking argument.

For \(m=3,\ D<4\), the only possibility in (4) is \(d=3,v=1\).
The two valuations from \(y\) are exactly \(2,1\) by oddness of \(x\).
This proves (2) and (3) with \(x=(y-1)/8\).

## 2. A small congruence test for all spans

Take any witness (4), and let \(e,f\) be the first and second
division exponents from \(y\). Since \(0<m v+1<2^d\), we have
\(e=\nu_2(m v+1)<d\). Set
\[
        t=d-e,\qquad u=(m v+1)/2^e .
\]
Thus \(0<u<2^t\) and the first successor is \(m 2^t x+u\).
At one and two steps the discrepancy differences from \(H_{i(x)}\)
are \(t+\rho\) and \(t-f+2\rho\), respectively. In particular
\(D\ge\max(e+t,t+\rho)\). If \(f\le t\), this gives \(D\ge2\rho\).
Otherwise \(2^{t+1}\) divides \(m^2 2^t x+m u+1\) in the rationals
with odd denominator. Since \(m^2 x\) is odd, the **only** remaining
possibility is
\[
   e,t\ge1,\qquad 0<u<2^t,\qquad
   \nu_2(m u+1)=t,\qquad 2^e u\equiv1\pmod m .                        \tag{5}
\]
If \(t<\nu_2(m+1)\), reduction of \(m u+1\) modulo \(2^t\)
forces \(u=1\), contradicting its exact valuation. This proves
\[
         h<g\quad\Longrightarrow\quad
         D\ge\min(2\rho,\rho+\nu_2(m+1)) .
\]
Taking \(m=3\) gives (1).

More generally let \(L(m)\) be the minimum of \(\max(e+t,2t)\)
over (5). Then
\[
              h<g\quad\Longrightarrow\quad
                         D\ge\min(2\rho,L(m)).                         \tag{6}
\]
Indeed \(D<2\rho\) in the exceptional case forces \(t<\rho\), so
\(D\ge\max(e+t,2t)\). The minimum can be found by a finite search.
One candidate is \(u=1,\ t=\nu_2(m+1),\ e=\operatorname{ord}_m(2)\).
For each \(t\) with \(2t\) below the
current bound there is just one candidate \(u\), the representative
of \(-1/m\bmod 2^t\). This is a local certificate. We assert no
existence of a cycle saturating it.

## 3. The two neighbors of powers of two

For \(m=2^k-1,\ k\ge2\), the result above gives \(D\ge2\rho\)
when \(h<g\) and \(\rho\le k\). This covers all ordinary signed
integer cycles there, since \(\rho\) is the average of
\(\log_2(m+1/x_i)\).

For \(m=2^k+1,\ k\ge2\), one has \(L(m)=2k+1\). The order
of \(2\bmod m\) is \(2k\) since \(2^k=-1\bmod m\) and no smaller
positive power than \(2^k\) is \(1\) or \(-1\bmod m\). Taking
\(u=1,t=1,e=2k\) gives the claimed upper bound. If \(t\le k\),
condition (5) requires \(u=2^t-1\). At \(t=k\) its valuation is
\(2k\), too large. For \(2\le t<k\), the odd integer \(2^t-1\)
is neither \(2^r\) nor \(m-2^r\) with \(0\le r<k\), so is outside
the subgroup generated by two. For \(t=1\), \(u=1\) requires
\(e\ge2k\). All \(t>k\) already give a larger \(2t\).

Thus again every ordinary signed integer cycle with \(h<g\) has
\(D\ge 2\rho\). For \(k\ge3\) we used
\(\rho\le \log_2(2^k+2)<k+1/2\). At \(k=2\), negative states or
positive states at least \(3\) give \(\rho\le\log_2(5+1/3)<5/2\).
The remaining odd cycle through \(1\) is \(1,3\) with \(g=1\).


## 4. Kernel scope and controls

[Span.lean](Span.lean) proves the second-step valuation test at signed
integer numerators, the lower bound from \(2^k\mid m+1\), and the
implication of a finite congruence certificate for (6). Its \(D\)
is the span multiplied by \(p\). It assumes the first successor has
the indicated form and takes the discrepancy inequalities from the
two successive dates as hypotheses. The ordering, the extraction
of (4) and the power-of-two neighbor arguments are written proofs.
The abstract rank crossing on natural labels is also kernel-checked
in [HighVisits.lean](HighVisits.lean). For signed rational labels one
uses the direct sorting proof in §1.

Run `lean -DwarningAsError=true Span.lean` with Lean 4.36.0 and the
imported Mathlib modules. The printed dependencies of
`ReturnSpan.span` and `ReturnSpan.certified` are `propext`,
`Classical.choice`, `Quot.sound`. The closed finite certificates
for \(m=3,5,7,9,11\) use thresholds \(4,5,6,7,9\), respectively.

Run `python -B test_span.py` for exact congruence checks at odd
\(3\le m\le23\), eight signed rational cycles with \(h<g,D<4\)
at \(m=3\), and controls for [the sharpness family](SHARP.md).
For example the positive cycle through \(797/295\) has
\(p=12,A=20,g=4,h=2,D=10/3=2\rho\).
