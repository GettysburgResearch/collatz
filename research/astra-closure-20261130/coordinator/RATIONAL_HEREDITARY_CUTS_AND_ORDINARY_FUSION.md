# Independent reconstruction of the ordinary rational-boundary obstruction

**Priority correction after continuation checkpoint one.** This is an independent reconstruction of a previously proved repository theorem, with a smaller finite census. [PR182, full two-phase argument](https://github.com/GettysburgResearch/collatz/blob/4f226f3b278ffe4559110a6ca952ff4a7c56ceba/research/high-variance-closure-20261124/ordinary-arithmetic/PERIODIC_BOUNDARIES.md) already aligns independent grade calendars and obtains an ordinary affine merger. [The later whole-side rational-escape theorem and period-36 census](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md) are stronger than the same-phase hypothesis and period-twelve census here. The [previous PR226 reconstruction](../../astra-unbounded-20261130/explorer_c/RATIONAL_PERSISTENT_CUTS_FORCE_RATIONAL_ESCAPE.md) already recorded both priorities. Our mathematical deductions and exact replays remain valid; they are not a new theorem or an improved exclusion range.

**SOURCE-QUALIFIED written theorem.** Use the shortcut map on integers and on rationals of odd denominator. On a rational numerator with fixed positive odd denominator \(q\), the numerator map is
\[
 S_q(v)=\begin{cases}v/2,&v\text{ even},\\(3v+q)/2,&v\text{ odd}.\end{cases}
\]
The conclusion below uses the full binary-measure counted-fusion theorem for a fixed resonant affine pair. It is stronger than excluding a parity factor that merges on every signed lift. No assertion about every rational orbit is imported.

Let \(f\) be any trajectory-invariant binary mark on the positive integers. Suppose an actual adjacent boundary has hereditary cut \(x\), in the sense of [the refinement construction](../explorer_a/HEREDITARY_COMPONENT_BOUNDARIES.md). Write \(x=n+u\), with \(n\) an integer and \(0<u<1\). If \(u=a/q\) is reduced, \(q\) is odd, and **both rational trajectories**
\[
                 -u,\qquad 1-u
\]
are bounded and neither eventually equals zero, then this hereditary boundary is impossible. More generally, an eventually periodic cut is impossible if this hypothesis holds after any finite binary shift of its fractional part. It is enough to verify these two rational trajectories for one such phase.

The hypothesis is finite-certifiable whenever both trajectories enter nonzero cycles. It does not assert convergence for all positive rational inputs. The theorem does not exclude a zero auxiliary trajectory, an unbounded auxiliary rational trajectory, or an irrational cut. Thus it supplies ordinary-integer information beyond the universal forbidden language without proving Collatz.

## Exact rational representatives of the integer endpoints

First take an odd-denominator fractional part \(u=a/q\). Choose \(p\ge1\) with \(2^p a\equiv a\pmod q\). At every depth \(h\equiv0\pmod p\), the two neighboring positive integer endpoints are
\[
       A_h=2^h n+\lfloor2^h u\rfloor,
       \qquad B_h=A_h+1.
\]
Their marks are the original opposite left and right marks. The rational differences
\[
 A_h-(-u)=2^h(n+u),\qquad B_h-(1-u)=2^h(n+u)
\]
belong to \(2^h\mathbb Z_2\). The first \(h\) native parity bits agree with their respective rational pilots. If their pilot grades at this date are \(g_-(h),g_+(h)\), the exact affine word identity gives
\[
 T^h(A_h)=3^{g_-(h)}(n+u)+T^h(-u),\qquad
 T^h(B_h)=3^{g_+(h)}(n+u)+T^h(1-u).                 \tag{1}
\]
These are positive ordinary integers despite the rational expressions on the right. Their marks remain opposite. The two dates in (1) need not be kept equal in the next argument: each endpoint at every hereditary depth already has its prescribed mark.

## Freeze the pilots, then align their grade calendars

A bounded rational orbit with fixed denominator has a finite set of possible numerators and is eventually periodic. A nonzero cycle has a positive number of odd departures: an all-even cycle would be a nonzero periodic point of division by two, which is impossible.

Take a positive common multiple \(H\) of \(p\) and the two pilot cycle lengths. At all sufficiently large dates \(h=h_0+Hr\), both pilot states are fixed, say \(c_-,c_+\), and their grades are
\[
       g_-(h_0+Hr)=a_-+b_-r,
       \qquad g_+(h_0+Hr)=a_++b_+r,
\]
where \(b_-,b_+\) are positive integers. Put \(G=\operatorname{lcm}(b_-,b_+)\). In (1) use the left date \(h_0+H(G/b_-)j\) and the right date \(h_0+H(G/b_+)j\). This supplies two sequences of actual integers
\[
       X_j=3^{a_-+Gj}(n+u)+c_-,\qquad
       Y_j=3^{a_++Gj}(n+u)+c_+,                    \tag{2}
\]
with opposite marks for every nonnegative \(j\). Swap their roles if necessary so \(a_+\ge a_-\), and set \(d=a_+-a_-\). Then
\[
                   Y_j=3^dX_j+B,
          \qquad B=c_+-3^d c_-\in\mathbb Z.         \tag{3}
\]
The offset is an integer because the left side minus \(3^dX_j\) is an integer already at \(j=0\). This avoids any unjustified equality of the two original native grades.

## An ordinary geometric sequence meets a finite fusion cylinder

The imported scalar result states that for fixed \(d\ge0\), \(B\in\mathbb Z\), the binary inputs \(v\) for which \(v,3^dv+B\) eventually counted-fuse have full Haar measure. At each successful finite date the event is a union of binary cylinders and the actual affine outputs agree on every positive ordinary lift. It follows, for example, from the \(D=1,F(U)=U\) case of [PR226, polynomial fusion](../../astra-unbounded-20261130/explorer_b/POLYNOMIAL_FUSION.md), frozen at `659b2cd58306ef98ba78571a73402f7da55d4107`; that proof credits the oriented absorption bound in [PR146, `0410811710af2f7da71522ec67233528048adb9a`](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md).

Now \(X_j=A3^{Gj}+c_-\), with nonzero rational \(A=3^{a_-}(n+u)\) of odd denominator. The closure of the positive powers of \(3^G\) is an open subgroup of the binary units. Indeed the elementary order formula for powers of three modulo powers of two gives an order that doubles with each sufficiently large binary precision. Uniform sampling in longer intervals of \(j\) tends on each finite quotient to the uniform law on this subgroup. Multiplication by nonzero \(A\), followed by translation, carries its Haar law to an absolutely continuous law on an open subset of \(\mathbb Z_2\). Integrality of every \(X_j\) ensures its whole closure is in \(\mathbb Z_2\). Thus the full-measure fusion event has full measure for this geometric sequence's limiting binary law, and in particular contains a nonempty cylinder reached by some actual \(X_j\).

At that ordinary index, (3)'s two positive integers have a common forward state. Their invariant marks agree, contradicting their opposite marks in (2). This proves the theorem. For an eventually periodic fractional part, start below its finite nonperiodic prefix, where the new fractional part has odd denominator, and apply the same argument to that inherited boundary.

The proof distinguishes a fixed ordinary source from a merely binary source precisely at \(A\ne0\). For a hypothetical binary root \(n=-u\), that coefficient would vanish, leaving only the two disjoint pilot cycles; the rotation argument would have no open image. This explains why the same periodic word can survive every native factor exclusion and yet fail as an actual ordinary boundary tail.

## Finite census and a concrete infinite native survivor

The periodic word \(0111\,0111\ldots\) represents \(7/15\). For each doubling phase, its signed rational neighboring pilots enter disjoint physical cycles. Consequently no factor of this infinite word has an equal-state, equal-grade neighbor merger. It survives **all** the native forbidden-word tests, not just a chosen finite horizon. Nevertheless both pilots are bounded and nonzero, so the theorem excludes this word as the eventual tail of an actual integer boundary.

The accompanying [exact rational checker](check_rational_boundary_tails.py) exhausts primitive binary words of lengths at most twelve. A word is first rejected if any of its phases has a synchronized equal-grade rational merger; the word \(100\) is also an immediate universal exclusion. Every remaining phase in this finite run has a certified repeated pair of physical rational states. Each nonalternating survivor also has two nonzero bounded pilots and is excluded as an ordinary hereditary tail by the theorem above.

| Primitive period | Words surviving every native factor test | Excluded by the ordinary rational-pilot argument | Corner words left |
|---:|---:|---:|---:|
| 2 | 2 | 0 | 2 |
| 4 | 4 | 4 | 0 |
| 8 | 24 | 24 | 0 |
| 10 | 30 | 30 | 0 |
| 12 | 48 | 48 | 0 |

At primitive periods 3, 5, 6, 7, 9 and 11 there are no survivors. Constant binary tails were omitted from this table and are dyadic corners. Thus every actually hereditary eventually periodic tail of primitive period at most twelve would have to be dyadic or eventually alternating. The latter are ternary-dyadic corners; their distinct obstruction is treated by explorer A. The computation is a finite census plus explicit cycle certificates, not a claim that all periods have been classified.

There is a separate [finite native-language probe](probe_boundary_language.cpp), whose counts through depth 34 agree at depth 13 with the independent 313-state certificate and reach 217390 permitted words at depth 34. These counts only document the finite cover. They do not show its infinite dimension is zero or force actual cuts to be rational.

## Remaining route to full convergence

A positive nonconverger would create an adjacent opposite-mark boundary. Its cut must now evade both the finite native language and all applicable rational-pilot exclusions. A proof that every such cut has bounded periodic rational pilots would be sufficient only after resolving the genuine zero-pilot corner case; no argument for that premise is available here. More broadly, the ordinary geometric-seed mechanism needs an open binary distribution. For an arbitrary irrational cut, neither a finite pilot calendar nor such an open distribution has been established. These are explicit gaps, not an appeal to generic equidistribution for a specified real number.
