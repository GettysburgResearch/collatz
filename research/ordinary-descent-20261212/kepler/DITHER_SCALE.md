# Uniform dither at sparse real lifts

Technical part of [DITHER](DITHER.md). Use its notation
through (10), and write
\[
            d\Gamma_n=dm_n\,dU_X\,dU_Y\,ds/n,
                     \qquad 0\le s\le Kn .
\]
Here the offsets use Lebesgue probability. For \(W=X,Y\)
and \(h=e^{-s}\) define
\[
 R_s^W=U_W-\mathbb E(U_W\mid A,O_s(W)),\quad
 D_s^W=|R_s^W|^2,\quad
 \overline D_s^W=\int_0^1 D_s^W\,dU_W .
\]
In the last expression keep the actual path fixed. The
letter D with a phase superscript denotes squared residual,
distinct from the depth at a date. Integrals defining
expectations of residuals use the finite measure \(m_n\).
The following assertions concern **sample** errors. There
is no assumption of tightness for the corresponding
conditional variances.

* For each W the integral of \(D_{s+t}^W\) against
  \(\Gamma_n\) is bounded uniformly for
  \(-C_0\le t\le n/2\) for any fixed \(C_0\), when n is large.
  For fixed t, portions on sets of offsets of length
  \(o(1)\) for each path and s have integral \(o(1)\).
  Here the length bound is uniform and the sets may depend
  arbitrarily on the path and s.
* For either \(F=D^W\) or \(F=\overline D^W\), and any
  \(\eta>0\),
  \[
       \lim_{b\to\infty}\limsup_n\Gamma_n
       \left\{\frac1b\sum_{k<b}F_{s-k\beta}>\eta\right\}=0 .     \tag{11}
  \]
  The same offset is used throughout the sum.

## 1. A comparison for the uniform observation

For a signal Z observed as \(O_s=Z-e^{-s}U\) and conditioning
fields \(\mathcal A\) and \((\mathcal A,B')\), set
\[
 g(s)=\int|\mathbb E(U\mid O_s,\mathcal A,B')
                   -\mathbb E(U\mid O_s,\mathcal A)|^2 .
\]
Let \(I_s=I(B';O_s\mid\mathcal A)\). Then
\[
 g(s)\le C\sum_{k\ge1}2^{-k}(I_{s+k\log2}-I_s).
\]
To verify, expand U into its binary digits, use convexity
for the weighted sum and Pinsker for each digit, bounding
by the information of the first k digits. Those digits
with the observation are equivalent to the finer observation
with k independent fair bits. Thus on \([a,b]\) the integral
of \(g(s)\) is at most
\[
 C\sum_{k\ge1}2^{-k}
     \left(\int_b^{b+k\log2} I_v\,dv-
            \int_a^{a+k\log2} I_v\,dv\right).                  \tag{12}
\]
In particular on \([a,\infty)\) it is at most a fixed
multiple of
\[
 H(B'\mid\mathcal A,O_a)-H(B'\mid\mathcal A,Z)
        +\sup_{a\le v\le a+\log2}
           |H(B'\mid\mathcal A,O_v)-H(B'\mid\mathcal A,O_a)|.
\]
An equivalent simpler bound is a constant times
\(\sup_{v\ge a} [H(B'\mid\mathcal A,O_v)
                      -H(B'\mid\mathcal A,Z)]\).
Use these inequalities on finite measures where B' has
finite integrated entropy. No monotonicity at non-dyadic
ratios is required. From DITHER (8) and (12), in either
residual \(R_s^W\) we may condition also on P with squared
error \(o(1)\) against \(\Gamma_n\). The same holds with s
replaced by \(s+t\) for \(-C_0\le t\le n/2\). Indeed (8)
also applies at the bounded lower endpoint, and controls
the information span through precision \(Kn+n\). For the
terms with \(k\log2>n/2\), use the crude entropy bound
\(H(P)\le n\,m(B)\log(\#\text{alphabet})\).
These bounds are uniform by the proofs of (8), with its
lower-precision Y estimate extended to the required upper
precisions by the same depth code, or by reduction modulo
\(\log2\) and dyadic refinement.

Given P, Y and X differ by a known translation. Thus both
residuals, now with P given, are exactly those of the state
at date n given
\((g(d_0),a_{[0,n)})\). The conditioning is under m on its
subevent B, since these data determine B.

## 2. The one-letter residual gains under m

Shift the state origin back to date zero. Use the fields
\[
       \mathcal C_j=\sigma(g(d_{-j}),a_{[-j,0)}),\qquad
             \mathcal C_\infty=A_0 .
\]
They are sigma-finite since the age bins are finite.
We need no nesting in finite j. With signal \(Z=x_0\)
let \(r_j(s)=U-\mathbb E(U\mid O_s,\mathcal C_j)\).
These residuals belong to \(L^2(m\times dU)\) for fixed s
with squared norm at most \(e^{2s}\int x_0^2\), since
\(-e^s O_s\) estimates U. Let \(g_j(s)\) be the squared norm
of the change in that conditional mean upon also giving
\(a_0\). For all j, including infinity,
\[
 \sup_j\int_0^\infty g_j(s)\,ds<\infty,
 \qquad
 \lim_{a\to\infty}\limsup_{j\to\infty}
                         \int_a^\infty g_j(s)\,ds=0 .           \tag{13}
\]
We prove this without integrating an infinite one-letter
entropy.

First restrict to \(|O_s|>2h\), \(h=e^{-s}\).
For \(k=\lfloor-\log |O_s|\rfloor\), all possible signals
have \(-\log|Z|\) within 2 of k. The prior may therefore
be restricted to that finite-mass band without changing the
posterior. Index k starts at a bounded lower value.
Write \(m_k\) for the mass of this band and \(q_k\) for
the mass there of a nonzero letter. By §1 the integral in
s for this k is bounded by a constant times
\[
               q_k(1+\log(m_k/q_k)).
\]
The masses \(m_k\) are bounded. These bounds are summable
by (2) of DITHER and comparison with probabilities proportional
to \((2+|k|)^{-2}\). At any fixed band the tail in s tends
to zero as the lower precision and j tend to infinity. In
fact the finite-measure entropies with the observations tend
to those with exact signal and full past, by the finite
partition argument in the proof of (8). The fields
\(\mathcal C_j\) contain increasing lengths of the past
and are themselves contained in that past. Apply (12).
This proves (13) on this part.

On \(|O_s|\le2h\), all possible \(|Z|\) are at most
\(3h\). By the two-sample formula for variance and Jensen,
the contribution to \(g_j(s)\) is at most
\[
 2\int 1_{a_0\ne0,\ |O_s|\le2h}
       \left(\frac{|Z|^2}{h^2}
      +\mathbb E\left(\frac{|Z|^2}{h^2}
                                \mid O_s,\mathcal C_j\right)\right).
                                                                  \tag{14}
\]
Indeed in a pair with different letters at least one is
nonzero. For an actual sample of depth index
\(k=\lfloor-\log|Z|\rfloor\) the first term integrates in
s to a bounded constant over \(0\le s\le k+1+\log3\).
We bound the second.

For a fixed value of \(\mathcal C_j\) let \(\mu\) be the
conditional signal law and \(q\) the conditional probability
of this k with nonzero letter. Fix the actual offset U and
take an integer \(d\ge1\) with
\(e^{-d}\le\min(U,1-U)\), choosing the least such d.
The range \(s>k-d-3\) relevant to (14) has length
\(O(1+d)\). For \(0\le s\le k-d-3\), the observation
interval contains \([-he^{-d}/2,he^{-d}/2]\) and lies
inside \([-3h,3h]\). Set
\[
                 T(v)=\mu\{|Z|\le e^{-v}\}.
\]
The posterior second moment in (14) is bounded by a
constant times
\[
 \min\!\left(1,\,
   \sum_{l\ge0}e^{-2l}
     \frac{T(s-2+l)-T(s-1+l)}{T(s+d+1)}\right).
\]
Use half-open annuli with a consistent endpoint convention.
To justify the denominator, all radii \(e^{-s-d-1}\)
are within the observation interval. We may bound the last
display by
\[
    C\log\frac{T(s-2)}{T(s+d+1)}
      + C\sum_{l\ge d+3}e^{-2l}
                \frac{T(s-2+l)-T(s-1+l)}{T(s+d+1)} .           \tag{15}
\]
For \(l\ge d+3\), the second term is bounded using
\(T(s-2+l)\le T(s+d+1)\). To integrate it over s we can
telescope down to k, then treat the remaining annuli
separately. More explicitly, when \(s-1+l\le k\) the
ratio is at most
\(\log(T(s-2+l)/T(s-1+l))\); otherwise bound the ratio
by one on a range of s of length at most \(l+2\).
Thus the integral of (15) is
\[
             O((1+d)(1+\log(T(-2)/T(k)))).
\]
Here one must use **local** mass in the logarithm.
Specifically \(T(k)\ge q\) and
\[
       \log(T(-2)/T(k))
          \le\log(1+\mu\{|Z|>e^{-k}\}/q).
\]
The expectation of \(1+d\) is finite independently of Z
and the past. Multiply by q and integrate the pasts.
By concavity of the perspective of \(\log(1+t)\), the
cost for k is at most
\[
          C r_k\big(1+\log(1+C(1+k)/r_k)\big),
\]
where \(r_k=m(E,k\le-\log|Z|<k+1)\), since the region of
depth index below k has mass \(O(1+k)\).
These bounds are summable by (2) of DITHER. Fixed k cannot
contribute to (14) once s is large. This completes (13).

## 3. Moving scales

Let \(0\le u<\beta\). At the common date zero consider
\[
           r_j(u+k\beta)\circ T^{-k},
\]
keeping U fixed. Conditioning on the first a-letter of this
observation changes the displayed residual exactly to
\(r_{j+1}(u+(k-1)\beta)\circ T^{1-k}\).
This follows by multiplying the observation by \(\rho\),
adding \(a_{-k}/Q\), and keeping the same initial age bin.
For \(j=\infty\) use \(\infty+1=\infty\).
The corresponding fields increase when making these successive
refinements. The squared norm of the difference after any
number of refinements is the sum of the individual gains.
Indeed the changes of conditional mean are orthogonal, first
on finite pieces of the initial field and then by integration.
This uses only square integrability of the residuals and
sigma-finiteness of those fields.

For \(j=\infty\), integrate in u and apply (13). The
displayed residuals converge in \(L^2(dm\,dU\,du)\), as k
tends to infinity, to a bounded function \(r^*(\omega,U,u)\).
For fixed s, \(r_j(s)\to r_\infty(s)\) in \(L^2\) as
\(j\to\infty\). To see this compare predictions of the
square-integrable signal \(x_0\) at the same observation.
Functions of the observation and finite label pasts are
dense in the full past prediction space, allowing finite-age
cutoffs, and \(\mathcal C_j\) includes every fixed past
window eventually. The same applies after integration over
bounded ranges of s by domination.

Consequently for any fixed \(K'>0\), under m,
\[
 \frac1n\int_0^{K'n}\!\int
    |r_n(s)-r^*(T^k\omega,U,u)|^2\,dm\,dU\,ds\to0 ,
            \qquad s=u+k\beta .                               \tag{16}
\]
Indeed keep a fixed number J of final bands in the refinement
procedure, replacing the term at k by
\(r_{n+k-J}(u+J\beta)\circ T^{k-J}\) for \(k\ge J\).
The integrated squared cost, shifting back to the common
date and averaging over k, is bounded by
\[
    \frac1n\sum_{l=n}^{n+\lceil K'n/\beta\rceil}
                       \int_{J\beta}^{\infty}g_l(s)\,ds .
\]
Here each pair consisting of an index l and precision band
is used at most once. Now use (13), the fixed-band convergence
and the definition of \(r^*\), first sending n and then J
to infinity. The finitely many initial bands have vanishing
cost in the average. This proves (16).

Return to the original state origin. By §1 and (16),
\(D_s^W\) is approximated in \(L^1(d\Gamma_n)\) by
\[
                    |r^*(T^{n+k}\omega,U_W,u)|^2                \tag{17}
\]
for both W, by Cauchy–Schwarz, using \(K'>K+1\).
The same statement holds for shifted s over the ranges
claimed, interpreting a bounded initial negative interval
as a vanishing error. Formula (17) proves the bounded
integral assertion. Approximate \(|r^*|^2\) by a bounded
function on a set of finite measure in \((\omega,u)\),
uniformly bounded also in U, with arbitrary \(L^1\) error.
Then the integral on offset sets of small length tends to
zero, proving the assertion about such sets.

Finally the average in (11), outside the bounded initial
bands for fixed b, is approximated by the average of
\(|r^*|^2\) over b backward T-iterates, evaluated as in (17).
This approximation has vanishing integrated absolute error
for each fixed b. The corresponding mean converges to zero
in \(L^2(dm\,dU\,du)\) by the mean ergodic theorem on
each offset and u slice, since m is infinite and ergodic,
and \(|r^*|^2\) is bounded and integrable. The square of its
norm controls the integrated squared average over our shifted
bands up to a fixed factor by invariance. The same reasoning
applies to the means integrated in U by Jensen. This proves
(11).
