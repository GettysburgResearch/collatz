# Arithmetic progressions, digit blocks and the remaining lines

**Proposed written results.** We use the short progressions of
[grid G26](../grid/SHORT_PERIODS.md) to handle the linear factors
in that theorem. Along a path above s, even an interval of
residues can be tested with a power saving. One consequence is
a simultaneous bound on long binary and ternary blocks matching
small-denominator rationals.

Write \(2^{a_i}X_{i+1}=3X_i+1\) on positive odd states.
Fix \(C>1,\epsilon>0\). Throughout take paths of N dates with
\[
                     N\ge s^\epsilon,\qquad X_i\ge s .
\]
They may have repeated states and there is no upper bound outside
the dates tested. Take \(s\to\infty\). Our only Diophantine input
for §§1–3 is the classical finite type of \(\gamma=\log_2 3\),
as in G26. No Subspace Theorem or December 11 preprint is needed
in these sections. Section 4 uses WEDGE and its further inputs.

## 1. A uniform bound for intervals of residues

Fix \(0<\kappa<1\). For any real \(B\ge s^\kappa\) and u,
\[
 \boxed{\displaystyle
 \#\{i:X_i\le Cs,\ \operatorname{dist}(X_i,u+B\mathbb Z)
                           \le\min(B,s)s^{-\kappa}\}
                   \ll N s^{-\xi} }                                \tag{1}
\]
for some \(\xi>0\) depending only on \(\epsilon,\kappa,C\).
The same uniformity holds for the implied constant. The parameters
B,u can be chosen after seeing the path.

Here is the proof, specializing the divided-difference method of
G26 §4. Take \(\nu>2\) fixed with
\(\|j\gamma\|\gg j^{1-\nu}\) for positive integers j, using
distance to the nearest integer. Choose
\[
            0<a<\min(\epsilon,\kappa/8,1/(2\nu)).
\]
It suffices to bound the count on any interval of T dates with
\(s^a\le T\le3s^a\), replacing N by T. Partition into such
intervals, absorbing the last incomplete piece. Number an interval
from zero. For \(t_i=\log_2(X_i/s)\) the product of the steps gives
\[
                   t_i=t_0+i\gamma+\text{integer}+O(T/s).          \tag{2}
\]
Choose an integer \(1\le q\le s^{a/(8\nu)}\) by Dirichlet
approximation so \(\lambda=q\gamma-\operatorname{nint}(q\gamma)\)
has magnitude \(O(s^{-a/(8\nu)})\), using the nearest integer.
Put \(\ell=-\log_s|\lambda|\). By finite type, for large s,
\[
                         a/(16\nu)\le\ell\le a/8 .
\]

Let \(W=s/B\), \(w=\max(0,\log_s W)\), so \(0\le w\le1-\kappa\).
Choose the smallest integer \(r\ge2\) with \(r\ell>w+a/4\).
Then r is bounded in terms of the fixed parameters, and
\[
                w+a/4<r\ell\le w+a/2
                             <\min(1-a,w+\kappa)-a .              \tag{3}
\]
Choose a fixed \(\eta>0\) with \(\eta<\ell\) and
\(\eta r(r+1)/2<a/8\) for all these choices. Divide each
progression \(i=j+qk\), \(0\le j<q\), into pieces of at most
\(\lfloor s^\eta\rfloor\) consecutive k. At hits in one piece,
\[
                      t_i=v+\lambda k+O(T/s)
\]
for one of \(O_C(1)\) choices of v. Indeed the possible v in
(2) differ by integers, \(0\le t_i\le\log_2 C\), and
\(\lambda k\) varies by \(o(1)\) on a piece.

Fix such a v. At a hit there is an integer m with
\[
      f(k)= W2^{v+\lambda k}-u/B,\qquad
      |m-f(k)|\ll W\big(s^{-w-\kappa}+s^{a-1}\big).
\]
Here \(\min(1,W)=W s^{-w}\). Throughout the range between
these hits,
\[
                       |f^{(r)}|\asymp W s^{-r\ell}.
\]
This follows by differentiation, since \(v+\lambda k\)
stays in a bounded interval. The constants are uniform
because r is bounded. At \(r+1\) distinct hit arguments k
the r-th divided difference of f is \(f^{(r)}(z)/r!\) at
an intermediate z. Replacing the values by m changes this
by \(o(Ws^{-r\ell})\) by (3) and integrality of the distinct
nodes. Indeed the coefficients of a divided difference are
reciprocals of products of nonzero integer differences.

Consequently the determinant on columns \(1,k,\ldots,k^{r-1},m\)
would be a nonzero integer. But it is the divided difference
times the Vandermonde product, giving magnitude
\[
          O(W s^{-r\ell+\eta r(r+1)/2})=o(1)
\]
by (3). Hence each piece has boundedly many hits. There are
\(O(q+T s^{-\eta})\) pieces, proving (1).

## 2. All long blocks of digits at once

Fix a base \(b\ge2\) and \(0<\delta<1\). In the unpadded
expansion of \(X_i\) consider every block of l digits with
\(l\ge\delta\log_b X_i\), retaining any zeros at the start
of the block. Let w be its integer value. For some
\(\eta,\xi>0\) depending on \(b,\delta,C,\epsilon\), at most
\(O(Ns^{-\xi})\) tested dates \(X_i\le Cs\) have **any** block
of this kind with
\[
           |w/b^l-A/D|\le b^{-l},\qquad
        0\le A\le D,\quad 1\le D\le X_i^\eta
                 \quad(A,D\text{ integers}).                     \tag{4}
\]
Indeed if the digits occupy positions \(F-l,\ldots,F-1\), put
\(B=b^F\). Then \(s^\delta\le B\le bCs\) and (4) gives
\[
          \operatorname{dist}(X_i, BA/D+B\mathbb Z)
                          \le 2B b^{-l}
                          \le \min(B,s)s^{-\delta/2}
\]
for large s. Apply (1) with \(\kappa=\delta/2\) and sum
over \(O(\log s)\) choices of F and \(O((Cs)^{2\eta})\)
rational candidates, choosing \(\eta\) sufficiently small.
This also works for any fixed finite set of bases, including
2 and 3 simultaneously. It excludes in particular all periods
of length at most \(\eta\log_b X_i\) within such a block off
the exceptional dates, by the denominator \(b^r-1\) for a
repeated period of length r.

This is the rational-block test in
[grid G24](../grid/RATIONAL_BLOCKS.md) in a fixed height range
over a long path bounded below by s. G24 itself applies to
changing heights under different hypotheses. On **any primitive
cycle** of minimum s, (1) and (4) apply with \(N=p\), its
odd period, since multiplying the steps gives
\(\|p\gamma\|\ll p/s\) and hence \(p\gg s^{1/\nu}\).
Thus even without an upper spread assumption, only a
power-saving fraction of the entire lap can have one of
these blocks while in the test range.

## 3. Which lines can be frequent?

Take two paths as above, X and Y. Let \(H(A/B)=\max(|A|,|B|)\)
for a reduced rational number, with \(H(0)=1\).
For each fixed \(0<\kappa<1\) and degree bound d, some
\(\xi>0\) gives the following statement for every nonzero
complex polynomial F of degree at most d.

Among dates with \(X_i,Y_i\in[s,Cs]\) satisfying \(F(X_i,Y_i)=0\),
all but \(O(Ns^{-\xi})\) lie on its line factors of the form
\[
          Y=qX+u,\qquad q,u\in\mathbb Q,\quad q>0,\quad
                       H(q),H(u)\le s^\kappa.                     \tag{5}
\]
F may be chosen after seeing the paths. The implied constant
and \(\xi\) depend only on \(d,C,\kappa,\epsilon\).

Apply [G26](../grid/SHORT_PERIODS.md) to the product of
nonlinear factors. For the at most d lines take intervals
as in §1 with the additional choice \(a<\kappa/(8\nu)\).
No state repeats within one interval since a repeat at
distance j requires \(\|j\gamma\|\ll j/s\) as for the cycle.
Each vertical or horizontal line has at most one hit there.
Two hits on a different line already force rational slope
and intercept. Interchange columns if necessary so in the
chosen orientation \(Y=qX+u\) with \(|q|\le1\).

If the reduced denominator B of q is at least \(s^{\kappa/4}\),
then all hitting X are in one residue class modulo B, by
subtracting any two hits. Apply (1) with \(\kappa/4\) to
the whole path, covering this case. Otherwise partition the
hits in each time interval into boundedly many bins of width
\(1/3\) for \(\log_2(Y_i/X_i)\). If no bin in any interval
has two hits, we have the required power saving already.

Take two such hits in one bin at distance \(j\le3s^a\).
The total clocks between them coincide by subtracting the
log versions of the step products and using the bin width.
Writing primes for the second pair,
\[
              X'=\rho X+O_C(j),\qquad Y'=\rho Y+O_C(j),
                   \qquad \rho=3^j2^{-n}\asymp_C 1
\]
where n is the common clock. Indeed the product corrections
are \(1+O(j/s)\) and the endpoints are in the test range.
Thus \(|1-\rho|\,|u|\ll_C j\). Finite type gives
\(|1-\rho|\gg_C j^{1-\nu}\), so \(|u|\ll_C j^\nu
\ll_C s^{\kappa/8}\). The hit then forces \(q>0\) bounded
away from zero. The intercept has denominator dividing B,
so both heights are at most \(s^\kappa\), even after undoing
a possible interchange of columns. Indeed in the latter
case the coefficients become \(1/q,-u/q\) with heights
at most \(H(q),H(u)H(q)\), respectively. This proves (5).

## 4. A power saving off short resonant shifts

Take a primitive cycle of minimum s and odd period p.
Write \(P=\sum a_i,\ g=\gcd(P,p)\), and
\(M=\#\{i:x_i\ge4s\}\). Use the common deletion of
[NONCONCENTRATION §1](NONCONCENTRATION.md), costing
\(O(M+s^{1/3-0.0001})\) dates. This uses WEDGE and its
classical Subspace Theorem input. For a fixed degree bound d,
some \(0<\kappa<1/4,\ \xi>0\) work as follows.

For each h and any nonzero complex polynomial F of degree
at most d, all but \(O_d(p s^{-\xi})\) hits
\(F(x_i,x_{i+h})=0\) with both dates still present lie on
factors (5) with \(q=2^m3^j,\ m,j\in\mathbb Z\).
Indeed use §3 with \(C=4,\ \epsilon=1/(2\nu)\), choosing
\(\kappa\) at most the WEDGE exponent used for the deletion.
The remaining dates admit no pair with \(|Y-qX|\le s^\kappa\)
for a positive rational q of height at most \(s^\kappa\)
outside this group.

Assume further \(p\le s^{0.39}\), as follows eventually under
\(M=o(p)\) by [GROUPED](GROUPED.md). For any hit on such
a factor the phase calculation in NONCONCENTRATION §3 gives
\[
           \|(h-j)P/p\|\ll s^{\kappa-1}+(p+|j|)/s=o(1/p),
                 \qquad |j|\le\kappa\log_3 s.
\]
Hence \(h-j\) is divisible by \(p/g\). Thus whenever
\[
                    \operatorname{dist}(h,(p/g)\mathbb Z)
                                   >\kappa\log_3 s ,
\]
the count of **all** hits, before deletion, is
\[
                  O_d(M+s^{1/3-0.0001}+p s^{-\xi}).              \tag{6}
\]
This gives a power saving apart from the M term under the
numerical period lower bound \(p\ge s^{1/3-o(1)}\) discussed
in NONCONCENTRATION. It is a bound for each h, with uniform
constants.

If \(g=1\) then every remaining hit on the exceptional lines
must follow the actual short branch. For \(j\ge0\) we have
\(h\equiv j\bmod p\). At a hit the actual j-step formula
gives \(Y/X=3^j2^{-n}(1+O(j/s))\) for its clock n. Since
\(Y=qX+u\) and \(|u|\le s^\kappa\), we get
\(2^{m+n}=1+o(1)\), forcing \(m=-n\). The intercept then
agrees with the actual j-step intercept. For negative j reverse
the orientation, with slope \(1/q\) and intercept \(-u/q\)
of size \(O(s^\kappa)\) since \(q\gg1\) at a hit. This
exception is necessary since
the graph of a single short branch can carry many hits.

## 5. Larger states and leading digits

The progression bound (1) is uniform in the location of the
test interval. Keep s as the lower bound for the **whole path**.
For every $U\ge s$ and $B\ge U s^{-1+\kappa}$,
$$
 \#\{i:U\le X_i\le CU,
            \operatorname{dist}(X_i,u+B\mathbb Z)
                         \le\min(B,U)s^{-\kappa}\}
                         \ll N s^{-\xi}.                           \tag{7}
$$
Indeed use $t_i=\log_2(X_i/U)$ and $W=U/B$ in §1.
Formula (2) has the identical error, controlled by the floor s.
We still have $w=\max(0,\log_s W)\le 1-\kappa$. After dividing
the radius by B we get $W s^{-w-\kappa}$, as before. These
are the only size estimates used in (3) and the determinant
argument. The implied constant and exponent are independent of U.

In particular (1) holds with the test $X_i\le s^{1+\kappa/2}$
and a possibly smaller exponent. Partition into octaves starting
at s. Each lower endpoint U has $U s^{-1+\kappa/2}\le s^\kappa$.
Use (7) with parameter $\kappa/2$ and absorb $O(\log s)$ octaves.

There is also a digit consequence for all $X_i\le s^K$ for any
fixed $K\ge1$. Test blocks of length $l\ge\delta\log_b s$ within
the **leading** $\lfloor\log_b s\rfloor$ digits. For some
$\eta,\xi>0$ only $O(Ns^{-\xi})$ dates have any such block
satisfying (4). Indeed on an octave $[U,2U)$ the full length
$L=\lfloor\log_b X_i\rfloor+1$ gives
$$
       b^{F-l}\ge b^{L-\lfloor\log_b s\rfloor}\ge U/s,\qquad
                   U s^{-1+\delta}\le B=b^F\le 2bU.
$$
Thus $2B b^{-l}\le\min(B,U)s^{-\delta/2}$ for large s.
Use (7) at $\kappa=\delta/2$ and sum over the octaves, F and
$O(s^{2K\eta})$ candidate rationals as in §2. This proof leaves
uncontrolled the low digits far below the leading window.
