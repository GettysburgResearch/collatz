# Refining the trit address above a positive integer

**PROPOSED written theorem.** The largest positive increment on a
fine ternary grid, with a specified coarse address, measures the
largest *single* inverse slope at that address. The comparison
below is uniform in both depths and has a rapidly decreasing additive
error in the extra depth. A specific refinement measures a weighted
sum over a dyadic family of ordinary precursors. The estimate does
not prove decay of the maximal slope on the ordinary integers.

Use the odd map \(Sx=(3x+1)/2^{g(x)}\) with
\(g(x)=v_2(3x+1)\), and \(n_j(x)=\sum_{i<j}g(S^i x)\).
All ordinary positive x and y in this note are odd. Write
\[
 W_0=1,\qquad
 W_{j+1}(z)=\sum_{\substack{g\ge1\\2^g z\equiv1\bmod3}}
         3\,2^{-g} W_j((2^g z-1)/3),\qquad
                        \Delta_j=W_{j+1}-W_j .
\]
These are the geometric-gap rows of
[INCREMENTS](../harmonic/INCREMENTS.md), defined for all
\(z\in\mathbb Z_3\). For \(j\ge1\) put
\[
 D_j(y)=\max_{S^j x=y}\frac{3^j}{2^{n_j(x)}},\qquad
 P_{j,l}(y)=\max_{s\bmod3^{l+1}}
           \left(\frac23\right)^l
                   \frac{\Delta_{j+l}(y+3^j s)}{y}.                \tag{1}
\]
The maximum over an empty set of precursors is zero. The second
maximum is nonnegative, since the increment averages to zero
over the indicated lifts. **The denominator is the coarse y.**
This is a depth-exact D, unlike the unrestricted maximal gain
in [MAXIMAL_GAIN](../grid/MAXIMAL_GAIN.md).

## 1. Results

Uniformly for \(1\le y\le3^j\), all \(j,l\ge1\) and every B,
there is an absolute C such that
\[
 \boxed{\quad
 \frac{D_j(y)}{2y}-O_B((1+l)^{-B})
    \le P_{j,l}(y)
    \le C\frac{D_j(y)}y+O_B((1+l)^{-B}).
 \quad}                                                          \tag{2}
\]
The only external analytic input for (2) is
[LP (1), the local comparison for odd moduli](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md),
with its dependencies.

For more detail, suppose that \(D_j(y)>0\). Take a shortest
precursor \(x_0\), i.e. a positive odd x in \(S^{-j}y\) with
\(n=n_j(x)\) minimal, say \(n_0\). Use
\[
 s_0=-(x_0+1)2^{-n_0}\bmod3^{l+1},\quad
 x_d=2^d(x_0+1)-1,\quad c_l=(2/3)^l\Delta_l(-1).
\]
Then \(1/2\le c_l\ll1\), and
\[
 \left(\frac23\right)^l \frac{\Delta_{j+l}(y+3^j s_0)}y
 = c_l\frac{D_j(y)}y
    \sum_{\substack{d\ge0\\ S^j x_d=y,\ n_j(x_d)=n_0+d}}2^{-d}
       +O_B((1+l)^{-B}).                                        \tag{3}
\]
The sum is between 1 and 2. Equal leading weights from distinct
precursors need not be separated. The test at \(-1\) uses the
known fixed point of the signed map and needs no assertion about
other signed orbits.

In particular for **any** integers \(l_j\to\infty\), however slowly,
\[
 \begin{split}
 \text{all positive orbits are bounded}\quad\Longleftrightarrow\quad
  \liminf_{j\to\infty}\max_{\substack{1\le y\le3^j\\y\ {\rm odd}}}
                                  P_{j,l_j}(y)=0 .                \tag{4}
 \end{split}
\]
Indeed \(3^j2^{-n_j(x)}/y=U_j(x)/x\) on \(S^j x=y\), where
\(U_j(x)=\prod_{i<j}3S^i x/(3S^i x+1)\). On bounded orbits
\(U_j(x)\to0\), while on any escaping orbit \(U_j(x)\) is
bounded below by a positive constant by
[RC §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
For every fixed x, \(S^j x\le3^j\) eventually since
\(S^j x+1\le(3/2)^j(x+1)\). The maximum of \(D_j(y)/y\)
consequently tends to \(\sup_x U_\infty(x)/x\), by first
discarding \(x>X\) at cost \(1/X\). This proves (4).
The formulation under (1) uses positive residue representatives.
The large refinement at \(s_0\) need not be close to y as a real
number.

## 2. Spacing with a bound on the extra halvings

Use chronological gap words w with affine map
\[
 F_g z=(3z+1)2^{-g},\qquad
 F_w z=A_w(z+V_w),\qquad A_w=3^b2^{-t}.
\]
Here \(b=|w|\) counts odd departures, t is the sum of the gaps,
and
\[
 V_w=\frac13\sum_{i=0}^{b-1}2^{g_1+\cdots+g_i}3^{-i}
       \le 2^{t-b}.
\]
A word is legal at z if \(z\in F_w(\mathbb Z_3)\).
At one z and fixed b,t the \(V_w\) are separated by at least one.
Indeed invert from a sufficiently large positive odd representative
of the same trits. All inverse sources are distinct positive odd
integers \(z_{\rm rep}/A_w-V_w\), by determinism of the gap word.
Legality implies integrality and positivity at every inverse step.
This is the finite spacing argument of
[TRIT_SPECTRUM §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TRIT_SPECTRUM.md).

Consider full words uv legal at one specified trit address z.
The inner word u has l gaps and elapsed time \(l+r\), \(r\ge0\).
The outer word v has j gaps and fixed elapsed time n. Retain only
outer words with \(V_v\le M\). If \(N_r\) counts these full words,
then, with absolute constants,
\[
                2^{-r}N_r\ll e^{-c r}+(2/3)^l M .                \tag{5}
\]
This includes an empty outer word with \(M=0\). Here is a proof.

Write \(m=\min(l,\lfloor r/64\rfloor)\).
If the first m gaps have at most \(r/2\) extra halvings
over the required one in each gap, the first m terms of \(V_u\)
sum to at most \(2^{r/2}\). The others sum to at most
\(2^r(2/3)^m\), or zero for \(m=l\).
Since \(V_{uv}=V_u+2^r(2/3)^l V_v\), spacing gives (5) for
this part, allowing the extra one for endpoints.

There are at most \(\binom{r+m}{m}\le 2^{r/4}\) possible
initial m gaps, using \(\binom{r+m}{m}\le(e(r+m)/m)^m\)
for \(m>0\). When these gaps consume more than \(r/2\) extras,
fix them and apply spacing just to the remaining word, which is
legal at z and has fixed total time. Its normalized intercept
is at most
\[
                       2^{r/2}\big(1+(2/3)^{l-m} M\big).
\]
Multiply the spacing bound by the number of initial words and
use \(2^{-r/4}(3/2)^m\le1\). This proves (5) for the remaining
part.

Define \(f_l=(2/3)^l W_l\) and
\(b_l=(2/3)^l\Delta_l=\tfrac32 f_{l+1}-f_l\).
For the empty outer word (5) gives
\[
 \sup_z f_l(z)\ll1,\qquad
 \sup_z\sum_{\substack{u\ {\rm legal\ at}\ z,\ |u|=l\\
                  \sum g_i-l>R}}2^{-(\sum g_i-l)}\ll e^{-cR}.
                                                                    \tag{6}
\]
In particular \(b_l\) is uniformly bounded. The term \(g=1\)
at \(-1\) in the recursion gives
\(f_{l+1}(-1)\ge f_l(-1)\ge1\), hence \(c_l\ge1/2\).

We will also need a bound at small signed odd integers other than
\(-1\). For \(|z|\le e^{l/10}\), \(z\ne-1\), one has
\[
                               |b_l(z)|\ll e^{-c'l}.              \tag{7}
\]
For \(f_l\) discard \(r>l\) using (6). For each remaining
word the actual signed integer source x has
\(|x|\le 2^{2l} |z|+2^l\). Distinct words have distinct x.
The identity \(A_w=|z|U_l(x)/|x|\) holds on either sign.
A negative path ending away from \(-1\) avoids it, so every
negative odd state has magnitude at least three. Thus
\(U_l(x)\le(9/8)^l\) on both signs. Summing reciprocal weights
gives \(O(l |z|(3/4)^l)\) after normalization, which is
exponentially small. The same estimate for \(f_{l+1}\) proves (7).

## 3. Uniform removal of large ordinary sources

By exposing the last j gaps first,
\[
 \left(\frac23\right)^l\frac{\Delta_{j+l}(y+3^j s)}y
   =\sum_{S^j x=y}\frac{U_j(x)}x\,b_l(x+2^{n_j(x)}s).             \tag{8}
\]
The inverse argument at the perturbed address is obtained by adding
\(2^{n_j(x)}s\) to the original x. All outer words are legal
at y exactly when legal at the perturbed address.
For fixed j,y this series converges absolutely by the positive
recursion for \(W_j(y)\).

For each B there is a sufficiently large \(C_B\) such that the
part of (8) with \(x>e^{C_B l}\) is \(O_B((1+l)^{-B})\),
**uniformly** in j, y and s for the ranges in (2).
This uses the signed nature of \(b_l\). We give details because
the test depends on the total duration of an ordinary inverse word.

Work on an octave \(2^i\le x<2^{i+1}\). If \(i>3j-6\),
then for \(S^j x=y\le3^j\) we need \(n_j(x)\ge i\), by the
affine lower bound for the output. Among the first i shortcut
steps there are thus at most j odd departures. Since
\(j<i/3+2\), a binomial tail on the complete binary period gives
an exponentially small reciprocal sum for large i. The restriction
to odd x only decreases the unrestricted sum.

Otherwise set \(t=\lfloor i/3\rfloor\le j\) and use the pair
\((Q_t(x),T^t x)\) for the shortcut T. It determines \(S^j x\),
the elapsed \(n_j(x)\), and the product \(U_j(x)\) up to
absolute error \(O(2^{t-i})\) for the product alone. In fact
continue from the given state to the specified odd depth, finishing
all trailing halvings to the next odd state. The lost product
through t is within \(2^{t-i}/3\) of one by \(T^a x\ge2^{-a}x\)
for \(a<t\).

Split odd inputs into their classes mod \(3^{l+1}\). Conditional
on any such class in an interval of length \(H\ge2^{i/2}\)
inside the octave, the law of this pair is within
\(O_B((1+i)^{-B-2})\) in total variation of its law on all odd
inputs there, for \(i\ge C'_B l\). Indeed applying the first
odd step \(x\mapsto(3x+1)/2\) turns the classes into prescribed
classes mod \(3^{l+2}\) on an interval of length comparable to H,
and the full odd set into a single class mod three.
Use LP twice at date \(t-1\), which exceeds the required quarter
binary logarithm for large i. The modulus is a sufficiently small
power of H by choosing \(C'_B\) large.

The class frequencies differ from equal weights in total variation
by \(O(3^{l+1}/H)\). At each fixed pair, averaging the bounded
test in (8) over equally weighted source trits now gives zero,
since the translation by \(2^{n_j(x)}s\) is fixed by the pair
and \(b_l\) has mean zero. There is no extra factor \(3^{l+1}\)
in the comparison of the conditional probabilities. Shorter
subintervals cost \(O(2^{i/2})\) in unweighted counts.
Partial summation for \(1/x\) gives \(O_B((1+i)^{-B-2})\) on
each full or partial octave. Summing gives the claimed tail.

## 4. Forcing the largest slope

Assume there is a legal outer word, and put
\(A_* = D_j(y)=3^j2^{-n_0}\). Let \(A_n=3^j2^{-n}\).
In the part \(x\le e^{C_B l}\) of (8) discard all terms
\(A_n/y<e^{-(C_B+1)l}\). This costs \(O(e^{-l})\) by (6).
There remain \(O_B(l)\) possible n since \(A_n/y=U_j(x)/x\le1\).
For these x the sum of \(A_n/y\) is \(O_B(l+1)\)
by the same inequality.

Replace \(|b_l|\) by \(\tfrac32 f_{l+1}+f_l\) for an upper bound.
In both f terms discard excesses \(r>l\) with cost \(O_B(e^{-c l})\)
by (6), decreasing c as needed. At each remaining n the outer
normalized intercept satisfies \(V_v\le y/A_n\).
Use (5) with \(M=y/A_n\) on the full words at \(y+3^j s\).
The resulting bound at n, summed over \(0\le r\le l\),
is
\[
                   \ll A_n/y+(l+1)(2/3)^l .
\]
Summing geometrically over n proves the upper bound in (2).
More precisely, **the part of the truncated sum at
\(n\ge n_0+R\)** has absolute sum
\[
                  O(2^{-R} A_*/y)+O_B(e^{-c l})                  \tag{9}
\]
for every \(R\ge0\). This absolute estimate concerns the
sources retained after §3. Cancellation in §3 is still required.

It remains to prove (3). If \(A_*/y<e^{-l/100}\), the preceding
upper bound in absolute value suffices. Otherwise
\(x_0\le y/A_*\le e^{l/100}\).
For \(n=n_0+d\) with \(0\le d\le l/100\), all precursors satisfy
\(x\le y/A_n\le 2^d e^{l/100}\). All are retained in the
truncations above. For the chosen \(s_0\) their inner trit argument
is represented by the **odd integer**
\[
                   x-2^d(x_0+1)
\]
of magnitude \(\le e^{l/10}\) for large l.
By (7), their total contribution apart from the argument \(-1\)
is exponentially small, using \(\sum_{x\le e^{C_B l}}1/x\ll_B l+1\).
At each d the argument equals \(-1\) precisely for \(x=x_d\),
contributing \(c_l\,2^{-d}A_*/y\) if present.
The remaining d are covered by (9) and a geometric tail for the
main term. This proves (3). Taking the maximum yields the lower
bound in (2), finishing the proof.
