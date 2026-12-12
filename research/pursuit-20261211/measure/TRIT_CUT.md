# An exact tail formula at the ordinary diagonal

**Proposed written theorem, with finite arithmetic in
[TritCut.lean](TritCut.lean).** Let x be a positive integer, let W
be its **actual** infinite shortcut parity word, and retain W
unchanged throughout. Take a ternary integer z. Compare all
finite prefixes w of W against all words v such that
\[
                  F_w(z)\in F_v(\mathbb Z_3).
\]
Write \(A(W,z)\) for the supremum of their gains \(M_v/M_w\),
as in [All clocks](ALL_CLOCKS.md) and
[PR 231, Integer eigenfunction](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/INTEGER_EIGEN.md).
This is an exact identity on the ordinary diagonal and its trit
neighborhoods. The word law is a single specified input. Compare
[PR 231, Eigenfunction trace §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/EIGEN_TRACE.md)
for convergence in measure on a different space with a random word.

If x is eventually periodic then \(A(W,z)=\infty\) at every z.
Indeed the gain of the empty rival is unbounded. Suppose instead
that x escapes. Write \(\mathcal C\) for its component, H for its
corrected height and \(g\) for the grade with \(g(x)=0\).
Use the notation of [All clocks §2](ALL_CLOCKS.md). For \(N\ge0\) put
\[
     L=\frac{H(x)}{\min_{y\in\mathcal C}H(y)},\qquad
     R_N=H(x)^2\!\!\sum_{\substack{y\in\mathcal C\ {\rm odd}\\g(y)=-N}}
                      H(y)^{-2}.
\]
For Haar h in \(\mathbb Z_3\), set \(A_N=A(W,x+3^N h)\). Then
\[
 \begin{split}
 A(W,x)&=L,\\
 \Pr(A_N>t)&\le R_N/t^2 \qquad(t\ge L),\\
 \lim_{t\to\infty} t^2\Pr(A_N>t)&=c_D R_N \qquad(N\text{ fixed}),\\
 \sum_{N\ge0}R_N&\le H(x)^2\sum_{y\in\mathcal C\ {\rm odd}}y^{-2}
                           <\infty .                                \tag{1}
 \end{split}
\]
The same positive constant from [Maximum tail](MAX_TAIL.md)
works at every N and x. Thus the weighted size of the negative
grades has an interpretation in terms of large gains at actual
integer inputs. The third line concerns a second limit after N is
fixed. No uniform relative error in N is claimed.

In particular, using a single Haar h for every N,
\[
                  A_N=L\qquad\text{eventually almost surely}.       \tag{2}
\]
Also \(A_N\to L\) in \(L^p\) for \(1\le p<2\), whereas the second
moment is infinite at every fixed N. In fact \(R_N>0\). There is
an odd ternary unit in grade zero or a later grade on the forward
path. Every such unit has an odd unit parent, by taking a solution
of \(2^a y\equiv1\pmod3\) and varying a by two to avoid
\(2^a y\equiv1\pmod9\). Repeating produces all earlier grades.

## 1. Where to cut the inverse path

Let \(w=W_{<n}\) have q ones and \(q+N>0\). These n suffice,
since appending a common tail never changes the gain of a witness.
Put \(b=T^n x\). If a competitor has at most \(q+N\) ones,
its legality is independent of h, since
\[
        F_w(x+3^N h)= b+3^{q+N}2^{-n}h .
\]
At the integer center every such competitor v starts at an
actual positive integer y, by [positive landing](AllClocks.lean).
It has gain \(H(x)/H(y)\) since the two trajectories meet at b.
Every member of the component meets the trajectory from x.
This gives \(A(W,x)=L\), attained by a single comparison.

For more ones, cut the competitor \(v=f u\) so that u consists
of the last \(q+N\) ones with their following zeros. It starts
with one. The legality of u at the perturbed terminal is the
same as at b. Its preimage at b is a positive odd integer y of
grade \(-N\). If \(m=|u|\), then
\[
 F_u^{-1}F_w(x+3^N h)=y+2^{m-n}h,\qquad
 \lambda_y=M_u/M_w=3^N 2^{n-m}=H(x)/H(y).                           \tag{3}
\]
The exponent \(m-n\) is determined by y. Conversely, every odd y
in that grade is available at a sufficiently late date in (3).
Indeed follow the paths to a common value and extend until
\(q+N>0\). At that date the inverse u from b to y has exactly
the required number of odd steps and begins with one. The same
u with the common forward extension appended still works at
every later date. Distinct words u at a fixed n give distinct
odd y, since the ordinary path from y is determined and cannot
visit b twice in an escaping component.

The remaining inverse f in (3) is unrestricted. Write
\(D(z)=\sup_{v:\ z\in F_v\mathbb Z_3} M_v\) as in Maximum tail.
It follows that, exactly for \(t\ge L\),
\[
       \{A_N>t\}=\bigcup_{\substack{g(y)=-N\\ y\ {\rm odd}}}
                \{\lambda_y D(y+2^{m-n} h)>t\}.                      \tag{4}
\]
All the affine changes of h in this display are Haar-preserving.
The first crossing bound \(m_{\rm Haar}(D>t)\le t^{-2}\) at
\(t\ge1\) proves the upper bound in (1), without independence.

## 2. Recovering the exact leading term

A coincidence between the events in (4) could a priori lower the
leading coefficient. Keep n fixed and consider only the rivals
at that one terminal. Under h it is uniform on
\(b+3^{q+N}\mathbb Z_3\). By [Maximum tail (1)](MAX_TAIL.md),
\[
 \lim_{t\to\infty}t^2
 \Pr\{D(F_w(x+3^N h))>t M_w\}
        =c_D\, M_w^{-2}3^{q+N}
                       \sigma_2(b+3^{q+N}\mathbb Z_3).             \tag{5}
\]
For clarity, \(\sigma_2\) assigns the depth-k trit cylinder
the sum over its k-gap addresses of \(\prod_i 3/4^{a_i}\).
With \(k=q+N\), these are just the u in §1, in reverse gap
order, with \(m=\sum a_i\). Each address contributes
\[
             M_w^{-2}3^{q+N}\,3^{q+N}4^{-m}=\lambda_y^2
\]
to the right side after removing \(c_D\). The sums increase to
\(R_N\) as n increases by (3). Taking each n separately gives
a lower limit at least \(c_D R_N\) for the full event.
Conversely the union bound in (4), the scalar limit in Maximum
tail and the summable majorant \(\lambda_y^2\) give an upper
limit at most \(c_D R_N\). This proves the third line of (1).

The last line follows from \(H(y)\ge y\) and disjoint grades.
For sufficiently large N the fixed maximizing comparison at the
integer x still works, so \(A_N\ge L\) for every h. Apply the
first Borel–Cantelli lemma at \(t=L\) to obtain (2). Integrating
the tail bound on \(t\ge L\) proves convergence in \(L^p\) up to
but excluding two. The scalar lower limit gives the divergence
at two. In particular, even at a maximizing ordinary input with
\(L=1\), a true escape would give eventual absence of strict gains
for almost every shared trit perturbation.

## 3. A single fixed tier captures all larger gains

There is also a uniform statement simultaneously on all grades.
Give the component any fixed origin. For a new base x and any
integer grade \(i\le g(x)\), take \(N=g(x)-i\). Then (1) gives
\[
 c_D\sum_{\substack{g(y)=i\\ y\ {\rm odd}}}
                 H(y)^{-2}
 \ \le\
 \sup_{s\ge1/\min H} s^2\Pr\{A_N>sH(x)\}
 \ \le\ \sum_{\substack{g(y)=i\\ y\ {\rm odd}}} H(y)^{-2}.          \tag{6}
\]
The middle quantity in fact depends only on i. In (4) divide by
\(H(x)\). Changing x multiplies every \(2^{m-n}\) by the same
power of two at this grade, absorbed by Haar h. Thus one may
test every i by moving x sufficiently far down the path.
The two bounding sequences are summable over the entire integer
line.

## Formal and open parts

[TritCut.lean](TritCut.lean) uses chronological lists and integer
representatives of trits. Its `factor` proves the finite equivalence
with a positive intermediate y and the legality congruence for f.
The companion statements check the effect of a common extension,
uniqueness of the trit class for a further prefix, and invariance
of shorter comparisons. The arithmetic extends to the ternary
integers by reduction at the required finite depth.

The analytic limits and the infinite orbit deductions are written
mathematics. The proof does not assume the probabilistic input
of the parallel trace paper. The inverse tail estimates leave
open whether a positive-integer pair with finite gain exists.
An eventually periodic orbit, including a hypothetical second
cycle, always gives infinite gain for the empty-rival reason.
