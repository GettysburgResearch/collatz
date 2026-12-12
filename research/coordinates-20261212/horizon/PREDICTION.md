# How far ahead the parity tape can be revealed

**PROPOSED strengthening of [RAJCHMAN](RAJCHMAN.md).**
Use a two-sided stationary ergodic bit process of entropy
rate \(h>0\), with odd frequency \(p\) such that
\(d=p\log3-\log2>0\). Write D for the real correction in
that note, and \(e(x)=\exp(2\pi i x)\). For every fixed
\(\epsilon>0\) we claim
\[
 \boxed{\displaystyle
      \mathbb E\left|\mathbb E(e(tD)\mid E_i:i<m)\right|
                  \longrightarrow0
 \quad\text{as }|t|\to\infty,\qquad
       0\le m\le (1-\epsilon)\frac{\log|t|}{d}.}                \tag{1}
\]
The conditioning includes the whole past and the first
m bits from the future. The convergence is uniform over
the indicated integers m. Conversely, if
\(m\ge(1+\epsilon)\log|t|/d\), the left side tends to
one. Thus the threshold is sharp away from its central
window.

## 1. A delayed use of the local entropy bound

In the setting of [RECURRENT_SCALE](RECURRENT_SCALE.md)
let \(d_*=\mathbb E s_0>0\), using there the notation
\(S_j,\delta_\omega(v),\mathcal A_j\). Suppose the full
conditional entropy dimension hypothesis of that note
holds. If \(0\le m\le(1-\epsilon)v/d_*\), then
\[
                \mathbb E\delta_{\sigma^m\omega}(v-S_m)
                                     \longrightarrow0.         \tag{2}
\]
Indeed in the argument of (5) there, the starting scale
may be random if known at the initial conditioning. Use
the initial cut m with scale \(v-S_m\), known in
\(\mathcal A_m\), and condition on a later cut \(m+j\).
The translation is still integrated uniformly. We get
\[
   \mathbb E\delta_{\sigma^m\omega}(v-S_m)
       \le\mathbb E\delta_{\sigma^{m+j}\omega}(v-S_{m+j})
        =\mathbb E\delta_\omega(v+S_{-(m+j)}).
\]
Average over \(1\le j\le J=\lfloor\epsilon v/(4d_*)\rfloor\).
Except on a set of probability \(o(1)\), these scales
all lie in \([\epsilon v/2,2v]\), by the simultaneous
ergodic theorem estimate
\(\max_{0\le i\le C v}|S_{-i}+i d_*|=o(v)\) for fixed C.
For the retained scales the bounded overlap after deleting
a small fraction in expectation works exactly as in
RECURRENT_SCALE §4. Uniform continuity and the integrated
entropy deficit bound of that note prove (2).

By the final Fourier argument there, applying (2) also
at any fixed number of successive binary refinements
gives
\[
            \mathbb E\left|\mathbb E(e(tD_0)\mid\mathcal A_m)\right|
                               \longrightarrow0                 \tag{3}
\]
for the real variable of that lemma at \(v=\log|t|\).
Indeed at the cut m the affine prefix is known and
the absolute frequency on \(D_m\) is exactly
\(\exp(v-S_m)\).

## 2. Undoing the signed sum

Use the block length L and each ergodic component
\(\eta\) of the L-step shift as in RAJCHMAN §6.
Write \(w_i\) for the blocks and \(\mathcal F\) for
the whole count factor. Take the joined process of
s copies independent conditional on \(\mathcal F\)
with s as in RAJCHMAN §7. Its signed real sum has
full conditional entropy dimension on almost every
ergodic component of the joining, with mean log
contraction \(d_*=Ld\).

Use (3) on these components. Conditioning on all the
count data and the joint block histories before a
cut l, but dropping the ergodic component, can only
decrease the mean absolute conditional expectation.
This gives, for \(0\le l\le(1-\epsilon/2)\log|t|/(Ld)\),
\[
 \mathbb E\left|\mathbb E\left(
       e\left(t\sum_{\nu=1}^s(-1)^{\nu-1}D^{(\nu)}\right)
     \ \middle|\ \mathcal F,(w_j^{(\nu)})_{j<l,\,1\le\nu\le s}
                            \right)\right|\longrightarrow0 .
\]
Here bounded convergence allows integration over
components along any sequence of admissible frequencies
and cuts. Conditional independence makes the left side
exactly
\[
  \mathbb E_\eta\left[
     \mathbb E_\eta\left(
        \left|\mathbb E_\eta(e(tD)\mid
                    \mathcal F,(w_j)_{j<l})\right|
                                 \ \middle|\ \mathcal F\right)^s
                 \right].
\]
Thus the corresponding single-copy mean absolute
conditional expectation tends to zero by Jensen.
Take \(l=\lceil m/L\rceil\), then drop the extra
future bits, count factor and component label of
the L-step shift. This proves (1).

For the converse, the known first m bits leave only
the remainder \(2^m3^{-Q_m}D_m\). After multiplication
by t its absolute value tends to zero in probability,
by the ergodic theorem and tightness of the stationary
\(D_m\). The phase is therefore within \(o(1)\) in
\(L^1\) of a unit phase determined by the first m
bits. This proves the asserted limit one.

## 3. A test at a moving binary scale

For example, in the ordinary-trajectory setting of
RAJCHMAN §1, let \(a\to\infty\) be a positive integer
and take \(m\le(1-\epsilon)\log a/(p\log3)\). Then
\[
   \lim_{a\to\infty}\limsup_{N\to\infty}
     \left|\frac1N\sum_{i<N} f_{i,a}
                   e\left(\frac{a\,\xi(x_i)}{2^m}\right)\right|=0 ,
\]
uniformly over all functions bounded by one of the next
m parity bits used as \(f_{i,a}\). Indeed the integer
state modulo \(2^m\) is also known from those bits. At
each fixed a pass to the date limit by CORRECTION §6.
The condition on m implies
\(m d\le (1-\epsilon)\log(a/2^m)\) and \(a/2^m\to\infty\).
Apply (1) with \(t=a/2^m\). The same conclusion with
any fixed nonzero integer Fourier index follows by
adjusting t. This gives weak uniformity on the circle
of length \(2^m\) rescaled to length one. It does not
assert a bound in total variation for all the individual
integer parts at that modulus.
