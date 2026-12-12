# Infinite real-frequency components at nonconstant clocks

**Proposed written lemma.** On the two-sided limits considered
in [REAL_CONTEXT §3](REAL_CONTEXT.md), use an invariant
ergodic infinite measure m and normalize \(m(E)=1\),
\(E=\{a_0\ne0\}\). Assume there are infinitely many
visits to E in both directions and the return R satisfies
\(\int_E\log(1+R)<\infty\). Assume also that almost surely
\[
          R_n/n\longrightarrow r_*>0,\qquad
          \log M-r_*\log3>0,\qquad R_n=\sum_{i<n,\ i\ge0}r_i.
\]
Write \(P_i=3^{R_i}\), \(R_{i,j}=\sum_{i\le k<j}r_k\),
\(A_i=\mathcal E\vee\sigma(a_k:k<i)\), where
\(\mathcal E\) is the entire clock path. Then
\[
                        H_m(a_0\mid A_0,N_0)=0.                 \tag{1}
\]
Here \(Q_i=3^{r_i}\), \(N_i\in\mathbb Z_3\),
\(Q_iN_{i+1}=MN_i-a_i\),
\(Q_i x_{i+1}=Mx_i+a_i\), \(|x_i|\le1/2\).
No independence of the limiting clocks is assumed.
This is the moving-clock version of [ADIC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/ADIC.md)
under its easier, finite-log-return hypothesis.

## 1. The three information bounds

All quantities are integrated. As in [NOISE §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/NOISE.md)
and [CLOCKED §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md),
\[
 h=H(a_0\mid A_0)<\infty,\qquad H(a_0\mid d_0)<\infty,
 \quad d_0=\min\{k>0:a_{-k}\ne0\},
\]
by the hazard calculation. Half-integer representatives
are null, since after one such representative the phases have
odd denominator and never return to a tie, and the tower over
E is conservative.
Put \(c=H(a_0\mid A_0,N_0)\), \(W=a_{[0,n)}\).
For every fixed positive integer D,
\[
        I(W;a_{[n,n+Dn)}\mid A_0)=o(n)                            \tag{2}
\]
by NOISE (5), keeping the full clocks in all conditionings.
The integer coordinate is forced by the future series
\(N_0=\sum_{i\ge0}P_i M^{-i-1}a_i\), since \(R_n\to\infty\).
Let Z be its least residue modulo \(P_n\), and
\(\mathcal C=(A_0,Z)\). Then
\[
           H(W\mid A_0,N_0)=nc,\qquad H(W\mid\mathcal C)=nc+o(n).
\]
Indeed the first equality is affine invertibility at
fixed clocks and labels. In the second the successive
predictions use the integer coordinate at date i through
\(R_{i,n}\) trits. After shifting by i these depths
tend to infinity almost surely with \(n-i\), are known
in the conditioning and increase. Apply martingale convergence
on finite age slices and dominate the tails by the age
entropy.

Write
\[
 X=N_n,\quad Y=M^n(N_0-Z)/P_n=X+V,\quad
 V=\bigg(\sum_{i<n,\ i\ge0} P_i M^{n-1-i}a_i-M^nZ\bigg)/P_n .
\]
For a sufficiently large fixed integer C put \(m'=Cn\),
and use brackets for least residues at a specified number
of trits. We have
\[
 \begin{split}
 I(W;[X]_{m'}\mid\mathcal C)+
 I(W;[Y]_{m'}\mid\mathcal C)&=o(n),\\
                    H([V]_{m'}\mid\mathcal C)&\ge nc-o(n).    \tag{3}
 \end{split}
\]
For X use (2) with \(Dr_*>C\). On the event
\(R_{n,n+Dn}\ge Cn\), the indicated future labels
determine the needed trits. This event is clock-measurable.
On its complement give W. Its cost is
\[
       \sum_{i<n,\ i\ge0}
            \int 1_{R_{n,n+Dn}<Cn}\, f\circ T^i\,dm=o(n)
\]
where f is the integrable entropy of the letter given
\(A_0\). Indeed after shifting, the maximum of the bad
indicators for starts between 0 and n tends almost surely
to zero by the assumed convergence of the averages,
uniformly on those long subintervals. For Y use the
preceding entropy comparison. Z is a function of W at
fixed clocks.

Finally V is an ordinary integer of size at most
\(e^{O(n)}\) deterministically, so its residue determines
it. Given Z,V we know the integer sum
\(S=\sum_{0\le i<n} P_i M^{n-1-i}a_i\).
We claim \(H(W\mid A_0,S)=o(n)\).
In the prediction of letter i the previous letters and
S give the analogous sum on the suffix, by subtraction
and division. Put \(B_{i,n}=(n-i)\log M-R_{i,n}\log3\).
Then \(x_i\) lies in an interval of length
\(e^{-B_{i,n}}\), by solving the real equation through
the suffix. If two possible labels at i differ, their
real phases at \(i+1\) differ by an integer up to an
error \(O(e^{-B_{i,n}})\). In fact the Q-adic state
\(N_i\) is known modulo \(Q_i\) from the suffix sum
by reducing it there, hence the two labels differ by
a nonzero multiple of \(Q_i\). Thus, for large
\(B_{i,n}\), ambiguity requires the actual phase at
\(i+1\) to be within \(O(e^{-B_{i,n}})\) of a tie.
On bounded ages this event has mass tending to zero
with \(n-i\) by dominated convergence after shifting
to date i, since the limiting drift is positive and
ties are null. On the remaining ages use the tail of
the integrated age entropy. This proves the claim by
the chain rule and gives (3).

## 2. Impurity on the trit tower

Let \(U_j\) be the Gini impurity of the conditional law of
the j-th trit of \(N_0\) given \(A_0,[N_0]_j\), with trits
numbered from zero. Use the space
\[
       \mathcal D=\{(\omega,u):0\le u<r_0,\ u\in\mathbb Z\},
\]
with counting measure on the fibers and base m.
Advance one trit by moving u up one, then on reaching
the end move to the next positive-height date at u zero.
This is an infinite ergodic measure preserving tower.
Indeed on \(r_0>0\) induce by the next return, and then
use the tower of height \(r_0\). The positive-height set
is recurrent in both directions by conservativity and the
assumed frequencies. Its measure is infinite, since any
finite-measure set has vanishing time frequency, by the
infinite mean return tower over E (or the ergodic theorem
in infinite measure). Ergodicity of the return map follows
by saturation of invariant sets.

On this tower define
\[
        F_k(\omega,u)=U_{R_{-k,0}+u}(T^{-k}\omega) ,
\]
where the digit index uses the original clocks from
\(-k\) through \(-1\). For \(k\ge l\) the underlying
predicting fields are nested, the one starting at
\(-l\) being finer. Once the extra letters are given,
the earlier digit in question is a known permutation
of the current one by the unit powers of M. As in ADIC
§5, the integrals of \(F_k\) are nondecreasing in k,
and the integrated squared difference is at most four
times the difference of these integrals. They are bounded:
\[
             \sum_{k<n}\int_{\mathcal D} F_k
                 =\int\sum_{j<R_n} U_j\,dm
                 \le H(Z\mid A_0)\le n h .
\]
The equality changes the origin in each trit band.
The inequality uses impurity at most entropy. Thus
\(F_k\) converges in \(L^2\) to a fixed function.

Set \(G_n=\{R_{n,n+Dn}\ge(C+1)n\}\) with \(Dr_*>C+1\).
The two conclusions replacing ADIC (10) are
\[
\begin{split}
      \sum_{j<m'}\int_{G_n} U_j\circ T^n\,dm&=O(n),\\
 \lim_{l\to\infty}\limsup_n\frac1n\sum_{j<m'}
     m\left(G_n,\ \frac1l\sum_{i<l}U_{j+i}\circ T^n
                                                  >\eta\right)&=0 .
                                                               \tag{4}
\end{split}
\]
For the first bound sum all trit bands in the Dn dates
starting at n. For the second, consider the full-band
terms viewed on the trit tower after the corresponding
shift of origin. There the next i trits evaluate their
respective \(F_{k'}\) after i steps of the tower map,
with \(k'\ge k\), possibly much larger across zero-height
runs. To justify replacement by the limit function,
for each fixed i sum the squared errors at the trits
\(j+i\) instead of j, once each. On \(G_n\), for fixed l and large n,
all these trits lie within the Dn bands. Thus the sum
is bounded by all
Dn bands of the squared errors divided by n, tending
to zero by \(L^2\) convergence. The squared average
of the fixed limit function is bounded in integral,
after normalization by n, by D times its squared
\(L^2\) norm after averaging l tower shifts. This
tends to zero by the mean ergodic theorem in infinite
measure. This proves (4).

## 3. Convolution

Apply [ADIC §§6–7](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/ADIC.md) to (3) with base three,
on \(G_n\), using W in place of P.
Explicitly, condition at j on \(\mathcal C,[X]_j,[V]_j\).
The two refined X and Y block laws with W given are
translates by the V block and the known carry. The sums
of divergences to the two baseline predictions, from
\(\mathcal C\) and the respective lower digits, are
\(o(n)\) by (3) for every fixed block length. The
refined X impurity at j is \(U_j\circ T^n\).
The complementary clock event can be dropped in the
entropy lower bound, with loss \(o(n)\) by the integrable
f estimate in §1, since V is determined by W and clocks.

Thus (4) gives the integrated baseline minority bound
ADIC (12), and the rare-shift estimate there gives
its (14) on \(G_n\) if \(c>0\). For the final l trits
use the fact that the translation is determined by the
first \(Cn\) trits for **any sufficiently large C**.
Start the lower bound (3) with \((C-1)n\) trits while
retaining the estimates through \(Cn\), taking C one
larger if necessary. Then every selected index has at
least n subsequent trits available. No deletion estimate
is required.

The positive amount of shift ambiguity forces positive
average digit impurity on an entire l-block for each
fixed l, by exactly the compact finite group argument
of ADIC (15). This contradicts (4) for large l. It proves
(1).
