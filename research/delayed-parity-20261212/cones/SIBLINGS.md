# Refining the trit address above a positive integer

**PROPOSED written theorem.** The largest positive increment on a
fine ternary grid, with a specified coarse address, measures the
largest *single* inverse slope at that address. The comparison
below is uniform in both depths and has a rapidly decreasing additive
error in the extra depth. A specific refinement measures a weighted
sum over a dyadic family of ordinary precursors. Section 7 proves unconditional
decay on a fixed neighboring block when the extra depth grows
faster than every power of the log of the coarse depth. The
critical logarithmic depth and boundedness of ordinary orbits
remain open.

Use the odd map \(Sx=(3x+1)/2^{g(x)}\) with
\(g(x)=v_2(3x+1)\), and \(n_j(x)=\sum_{i<j}g(S^i x)\).
Until §5 the ordinary positive x and y are odd. Write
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

Sections 5–6 use just the positive block \(3^j+y\),
\(1\le y\le3^j\). They give a sharp leading exponent in a
count of large entries if an ordinary orbit escapes. In particular
an upper polynomial degree independent of the threshold would
rule out escape.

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
\(-1\). For odd integers \(|z|\le e^{l/10}\), \(z\ne-1\), one has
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

## 5. One prescribed neighboring block

There is no need to search through the lifts s if one allows
all positive y and varies the coarse depth over a short window.
For \(J,l\ge1\) and any prescribed ternary unit s put
\[
 B_{J,l}(s)=
    \max_{\substack{J\le j<J+2\cdot3^l\\1\le y\le3^j}}
       \left(\frac23\right)^l
                  \frac{[\Delta_{j+l}(y+3^j s)]_+}{y}.
\]
From here on, **even y are included**. The unit s may
depend arbitrarily on \(J,l\), but is the same for all entries
in a window. Put
\[
       M=\sup_{x>0\ {\rm odd}}\frac{U_\infty(x)}x .
\]
Uniformly over those choices, as \(J,l\to\infty\) independently,
\[
    \boxed{\qquad
          M/2-o(1)\le B_{J,l}(s)\le C M+o(1).
          \qquad}                                                \tag{10}
\]
In particular choose \(s=1,\ J=3^l\). An equivalent condition
for boundedness of every positive trajectory is
\[
  \boxed{\quad
  \limsup_{j\to\infty} j^{-\log_3(3/2)}
       \max_{1\le y\le3^j}
       \frac{[\Delta_{j+\lfloor\log_3 j\rfloor}(3^j+y)]_+}{y}
              =0 .
  \quad}                                                         \tag{11}
\]
Indeed the windows \([3^l,3^{l+1})\) are exactly the intervals
where the extra depth is l, and the normalizations are comparable.
A vanishing lower limit even just for the block maxima (10)
would suffice. This test on the positive block immediately above
\(3^j\) uses addresses quite far from the original small y in the
ordinary order.

### Ending partway through the last gap

For \(y=2^b z\) with z positive odd, consider the outer words of
j odd departures ending at this actual state. Their positive odd
precursors are
\[
         S^j x=z,\qquad g(S^{j-1}x)>b .
\]
Their elapsed times are \(n=n_j(x)-b\). In fact at the last odd
site the inverse word now uses only the initial \(g-b\) updates
of its usual gap g. These are exactly the legal words of the
trit recursion at y, since each inverse step gives an odd input.
Each x still supplies at most one word. The slope divided by y
is still \(U_j(x)/x\), as halving steps have no product loss.

The bounds (2), (3) hold with these conventions and this set
of precursors. In §2 the terminal trit address in the spacing
argument can always use an odd representative. In (8) use the
new n. In the large-octave estimate of §3 the shortcut pair at
\(t\le j\) determines the final gap test as well. If it has seen
fewer than j odd departures, simulate through the last gap. If it
has seen j, then \(t=j\) and the last step was odd, so the current
state is the very first output in the final gap. Its trailing
halvings determine all admitted final cutoffs. The large-i
condition \(n\ge i\) from the affine lower bound is unchanged.
All other estimates involve only legal words, their elapsed times,
the odd sources and \(A_n/y\le1/x\), so apply as written.
The maximum of \(D_j(y)/y\) over this enlarged range still tends
to M by the same \(1/x\) argument as for (4). This proves the
upper bound of (10).

### Selecting a raw date

If \(M>0\) it is attained at some fixed odd \(x_0\), since the
quotients are at most \(1/x\). Necessarily \(x_0+1\) is a ternary
unit. Otherwise \(x'=(2x_0-1)/3\) is a positive odd integer with
\(S x'=x_0\), and
\[
                    U_\infty(x')/x'=(3/2)M
\]
contradicts maximality.

Let \(\tau\) be the first raw time with \(Q_\tau(x_0)=J\).
It exists since there are infinitely many odd departures.
The powers of 2 run through every unit modulo \(3^{l+1}\)
in \(2\cdot3^l\) consecutive exponents. Indeed
\(v_3(4^{3^i}-1)=i+1\) by binomial expansion, and 2 has order two
modulo three. Thus we may choose
\[
      \tau\le t<\tau+2\cdot3^l,\qquad
              2^t s\equiv-(x_0+1)\pmod{3^{l+1}} .
\]
Take \(j=Q_t(x_0)\) and \(y=T^t x_0\). Then
\(J\le j<J+2\cdot3^l\). Also \(y\le3^j\) for all sufficiently
large J, uniformly in l, since
\(y=3^j2^{-t}x_0/U_j(x_0)\) and \(U_j(x_0)\ge U_\infty(x_0)>0\).

At this y, j the precursor \(x_0\) has minimal elapsed time t.
Otherwise an alternative precursor with time \(t'<t\) would
have survival quotient
\[
          U_\infty(x')/x'=2^{t-t'} U_\infty(x_0)/x_0>M ,
\]
by attaching the common future from y. Consequently s is exactly
the lift required in (3) and \(D_j(y)/y=U_j(x_0)/x_0\ge M\).
This proves (10). The open step is the upper bound in (11),
which requires a saving at the displayed scale.

## 6. How many large entries can occur in that block?

Take \(0<\epsilon<1/2\). For a fixed ternary unit s count pairs
\[
 N_l(\epsilon;s)=
   \#\left\{(j,y):
     \begin{array}{l}
     3^l\le j<3^{l+1},\quad 1\le y\le3^j,\\[1mm]
     (2/3)^l\Delta_{j+l}(y+3^j s)\ge\epsilon y
     \end{array}\right\}.
\]
In particular \(s=1\) suffices. The estimates are uniform over s,
which may change from block to block.

There is an absolute \(C\ge1\) with
\[
           N_l(\epsilon;s)\ll_\epsilon
                    (1+l)^{\lfloor\log_2(C/\epsilon)\rfloor}.      \tag{12}
\]
If \(M>0\), for every fixed nonnegative integer R,
\[
                 N_l(2^{-R-2}M;s)\gg_R l^R                       \tag{13}
\]
for sufficiently large l, with the onset allowed to depend on
the escaping orbit. In particular, in the case of escape the
two expressions
\[
 \lim_{\epsilon\downarrow0}
 \left(\limsup_{l\to\infty}\ \text{or}\ \liminf_{l\to\infty}\right)
       \frac{\log(1+N_l(\epsilon;s))}
                     {(\log l)\log_2(1/\epsilon)}
\]
are both **one**. This follows by taking
\(R=\lfloor\log_2(M/(4\epsilon))\rfloor\) for the lower estimate.
If all orbits are bounded they are both zero by (10).
In particular, a bound in (12) with **any fixed exponent independent
of the threshold**, allowing the multiplicative constant to depend
arbitrarily on the threshold, would exclude escape. No such uniform
exponent is proved here.

### Upper bound

Use (8) with the partial final gap of §5. For a counted pair
discard the large-source tail as in §3 with \(B=1\), at cost
\(o(1)\) as l grows. We may further restrict to
\(A_n/y\ge\eta=c\epsilon\), where c is a sufficiently small
absolute constant. Indeed the cost of the smaller slopes is
\(O(\eta)+o(1)\) by (9), starting the geometric tail at the first
such n. In particular \(x\le1/\eta\) for the retained outer words.

For an upper estimate replace \(b_l\) by \(\tfrac32 f_{l+1}\).
Use (6) to discard inner words with more than \(R_0\) extra
halvings, for a sufficiently large \(R_0=R_0(\epsilon)\).
The cost is bounded by \(O(e^{-c'R_0}\sum_{x\le1/\eta}1/x)\).
Thus, for all sufficiently large l, the retained sum
\[
              \sum_{u,v}\frac{A_n}y\,2^{-r(u)}
                           \ \gg\ \epsilon                       \tag{14}
\]
has an absolute lower constant. Here the full word uv is legal
at \(y+3^j s\), v has j gaps of total duration n and corresponds
to x, and u has \(l+1\) gaps with \(r(u)\le R_0\) extra halvings.

Take a positive integer H with
\[
                              3^H>2^{R_0+2}/\eta .
\]
Partition the first \((2R_0+1)H\) chronological positions of u
into successive H-blocks. At most \(R_0\) blocks in each word
have any extra halving. Averaging with the positive weights of
(14) gives one **common block** with all gaps equal to one in
words accounting for at least half the sum. Keep just those words,
so (14) still holds. Let b be the last position of this block.

Put \(k=l+1-b\) and write \(u=u_0 w\), with \(|u_0|=b\).
Let \(d=k+r(w)+n\) be the total duration of the suffix wv.
The real dyadics \(F_{wv}(-1)\) agree **exactly** across
all words of (14). To see this, they are first congruent modulo
\(3^{k+j+H}\) to \(y+3^j s\), since the H ones fix \(-1\)
and contract by \(3^{-H}\) in the ternary metric.
Also \(|F_w(-1)|\le(3/2)^k\), using that the real iterates
stay at least \(-1\) and a positive input increases by a factor
at most \(3/2\) after adding one to both sides. As \(v\) also
takes a positive input to y, its intercept is at most y and
\(A_n\le y\). Thus
\[
 |F_{wv}(-1)|\le 2y(3/2)^k,\qquad
                  2^d\le2^{k+R_0}3^j/(\eta y).
\]
After multiplying by \(2^{\max d}\) the differences are integers
of magnitude at most \(2^{R_0+2}3^{k+j}/\eta<3^{k+j+H}\).
This proves equality.

For each d there is at most one such suffix. Its slope is fixed
by d and \(k+j\), so its intercept is fixed by the equality
just proved. Different chronological binary words with the same
length and grade have distinct intercepts. In the numerator
\(\sum_{i:e_i=1}2^i3^{\#\{\text{later ones}\}}\), indexing
from zero, the first different bit gives an odd difference after
dividing by its power of two. The preceding terms agree because
the total grade and earlier bits agree. This applies to gap words
by writing g as one followed by \(g-1\) zeros.

At a fixed suffix the sum of \(2^{-r(u_0)}\) over its allowed
prefixes is at most an absolute constant by (6), applied at the
inverse image of the full address under wv. The remaining weight
in (14) is
\[
                      \frac{A_n}y\,2^{-r(w)}
                         =\frac{3^j}y\,2^{k-d}.
\]
It sums geometrically over distinct d. Consequently some suffix
has \(A_n 2^{-r(w)}/y\gg\epsilon\) with an absolute constant.
In particular \(r(w)\le\lfloor\log_2(C/\epsilon)\rfloor\).

To count pairs in the block, now choose x, b and w. There are
\(O_\epsilon(1)\) choices for x and b. At each possible excess r
the number of w is \(\binom{k+r-1}{r}\). For a successful choice,
\[
                         x+2^n s\in F_w(\mathbb Z_3).
\]
This requires one residue of \(2^n\) modulo \(3^k\) since s is
a unit. Hence n lies in at most one class modulo
\(2\cdot3^{k-1}\). There are \(O_\epsilon(1)\) possible n:
indeed \(2^n\le3^j/\eta,\ j<3^{l+1}\), and \(k=l+1-O_\epsilon(1)\).
Each n gives just \(j=Q_n(x)\) and \(y=T^n x\).
Summing the counts proves (12).

### A lower bound on small dyadics

For large l set \(a=\lfloor l/400\rfloor\),
\(b=\lfloor l/100\rfloor\). Uniformly for real dyadics z with
\(2^a z\in\mathbb Z,\ |z|\le e^{l/400}\),
\[
                         b_l(z)\ge-O(e^{-c l}).                  \tag{15}
\]
Here \(b_l\) is evaluated on z as a ternary integer.
Expose the outer b gaps of the signed test by its exact
recursion. Each legal word with r extras has coefficient \(2^{-r}\)
multiplying \(b_{l-b}\) at the inverse argument. The terms with
\(r>b\) cost \(O(e^{-c l})\) by (6). For the others the inverse
argument is an odd integer. Indeed \(2^{b+r}z\) is even, the
intercept numerator is odd from the first bit, and division by
\(3^b\) is integral by legality. Its magnitude is at most
\(2^{2b}|z|+2^b\le e^{(l-b)/10}\). Use (7) at all these integers
except \(-1\), where the test is at least \(1/2\).
The coefficients sum to \(O(1)\) by (6), proving (15).
Moreover if one particular outer word with \(r\le b\) reaches z
from \(-1\), the lower bound improves to
\(2^{-r-1}-O(e^{-c l})\).

### Producing many entries

Use \(x_0\) from §5 and \(J=3^l\). Set \(m=\lfloor l/800\rfloor\).
In m chronological gaps choose R positions among the first \(m-1\)
to have gap two, the others gap one. For each word w put
\(z=F_w(-1)\). Its denominator divides \(2^{m+R}\), its magnitude
is at most \((3/2)^m\), and \(z\equiv-1\bmod3\) by the last gap.
The values are distinct modulo \(3^{l+1}\) for large l by fixed
time and grade injectivity above and the size bound after clearing
the denominator. The word may be padded on the left by \(b-m\)
gaps equal to one which fix \(-1\). Hence
\[
                            b_l(z)\ge2^{-R-1}-O(e^{-c l}).         \tag{16}
\]

In the interval of raw dates used in §5 choose t with
\[
                      2^t s\equiv z-x_0\pmod{3^{l+1}},
\]
possible since \(z-x_0\) is a unit. The choices give distinct
dates, hence distinct pairs \((j,y)\) because the orbit escapes.
As before \(x_0\) is a shortest precursor at \((j,y)\).
For an alternative with duration \(t+d,\ 0\le d\le l/1000\),
the inner argument in (8) is represented by the dyadic
\[
                             x+2^d(z-x_0).
\]
It satisfies the hypotheses of (15) for large l since
\(x\le 2^d/M\), \(m+R\le a\), and \(|z|\le(3/2)^m\).
Their total possible negative contribution is
\(O_M((1+l)e^{-c l})\) by summing \(1/x\). Longer durations
cost \(o(1)\) by §3 and (9). The term from \(x_0\)
alone contributes at least \(M\,2^{-R-1}-o(1)\) by (16).
All \(\binom{m-1}{R}\) choices therefore qualify for (13).
This proves the lower bound.

## 7. Unconditional decay at greater depth

For the **positive neighboring block** \(s=1\) the scaled increments
do tend to zero if the extra precision grows faster than every
fixed power of the logarithm of the coarse depth. This conclusion
does not assume anything about boundedness of the orbits. It uses
the LP input of (2) and an external theorem on 3-adic logarithms.
Write
\[
       Z_{j,l}=\max_{1\le y\le3^j}
                  \frac{(2/3)^l|\Delta_{j+l}(3^j+y)|}{y}.
\]
For every fixed \(0<\theta<\log2\), uniformly for \(j,l\ge1\),
\[
 \boxed{\quad Z_{j,l}\ll_\theta
    \exp\!\left(-\theta
       \frac{\log(2+l)}{\log\log(10+j+\log(2+l))}\right).\quad}     \tag{17}
\]
For instance any \(l=\lfloor j^\delta\rfloor\) with fixed
\(\delta>0\) gives decay. The right side at \(l=\lfloor\log_3 j\rfloor\)
is only of constant order. That is precisely the scale involved
in (11). For a fixed threshold one also has the following restriction
with an absolute C:
\[
 Z_{j,l}\ge\epsilon\quad\Longrightarrow\quad
       l\ll_\epsilon
            (\log(3+j))^{1+\lfloor\log_2(C/\epsilon)\rfloor}
                 \qquad(0<\epsilon<1/2).                         \tag{18}
\]

### A sparse inverse word at variable threshold

Here are details of the uniformity needed from §6. For some absolute
\(\delta_0>0\), if \(l^{-\delta_0}\le\epsilon<1/2\) and
\(Z_{j,l}\ge\epsilon\), then for all sufficiently large l there
are
\[
 \begin{gathered}
 1\le x\le C/\epsilon,\qquad 1\le n\ll j+\log(1/\epsilon)+1,\\
 x+2^n\equiv F_w(-1)\pmod{3^k},\qquad
 k=|w|\ge l/2,\qquad r(w)\le\lfloor\log_2(C/\epsilon)\rfloor .
 \end{gathered}                                                  \tag{19}
\]
For a positive increment repeat the upper argument of §6 up to
the choice of w. For a negative increment use \(-b_l\le f_l\)
in place of \(b_l\le\tfrac32 f_{l+1}\), so that the inner length
is l. No counting in j or n is needed. The congruence in (19)
is just \(x+2^n\in F_w(\mathbb Z_3)\). The bound for n follows
from \(3^j2^{-n}/y\gg\epsilon\).

Use \(B=2\) in §3 and (9), so the discarded errors are negligible
uniformly if \(\delta_0<1\). Take \(\eta=c\epsilon\) as before.
In (14) one may take \(R_0=\lceil C_1\log(2/\epsilon)\rceil\)
with an absolute \(C_1\), by (6). With
\(H\ll 1+R_0+\log(1/\eta)\), the averaging argument gives
\(b\le(2R_0+1)H\ll (1+\log(1/\epsilon))^2\).
This gives \(k\ge l/2\) for large l. The remaining geometric
summation has an absolute constant. This proves (19). In fact
we can take **any fixed** \(\delta_0>0\) when the onset is
allowed to depend on it, by using \(B>\delta_0+1\).

### Bounding the positions of the extra halvings

For rational \(\beta\ne0\) let \(h(\beta)\) be the log of the
larger of the absolute numerator and denominator in reduced form.
We use
[Kunrui Yu, *p-adic logarithmic forms and group varieties II*,
Theorem 1, pp. 337–339](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf).
In the needed case,
\[
 v_3(2^n-\beta)\ll (1+h(\beta))\log(3+n)
    \quad\text{if }v_3(\beta)=0,\ 2^n\ne\beta,\ n\ge1.             \tag{20}
\]
Indeed take the rational field, prime 3, bases \(2,\beta^{-1}\),
exponents \(n,1\), and exponent bound \(\max(3,n)\). The
hypotheses (1.2) and (1.9) there hold since \(3\equiv3\bmod4\)
and both bases are units. Formula (1.5) there gives the displayed
height dependence. No multiplicative independence assumption
is required by that theorem.

List the positions with extra halvings in w by their distances
\(0\le d_1<\cdots<d_m<k\) from the output end, so the final gap
has distance zero. Let their extras be \(e_i\ge1\), and
\(E_i=\sum_{h\le i}e_h\). By (19),
\[
              m\le E_m\le\lfloor\log_2(C/\epsilon)\rfloor,
\]
using zero if the list is empty. Since
\(F_{1+e}(z)+1=(3/2)2^{-e}(z+1)+1-2^{-e}\), we have
\[
             F_w(-1)+1
                =\sum_{i=1}^m\frac{(2^{e_i}-1)3^{d_i}}
                                       {2^{d_i+E_i}} .
\]
Write \(\beta_i\) for the partial sum through i minus \(x+1\),
with \(\beta_0=-(x+1)\). Put \(d_0=0,\ d_{m+1}=k\).
The congruence gives
\[
                          v_3(2^n-\beta_i)\ge d_{i+1}
                                     \qquad(0\le i\le m).         \tag{21}
\]
Every i with a positive right side has \(v_3(\beta_i)=0\).
Also \(2^n\ne\beta_i\) in every case. This follows from the sign
for \(i=0\). For \(i>0\) the last numerator is odd and its binary
denominator strictly larger than all earlier ones. The partial
sum therefore has exact denominator \(2^{d_i+E_i}>1\).

Let \(L=1+\log(1/\epsilon)\).
The partial sum before subtraction is at most \((3/2)^{d_i}\),
by telescoping the coefficients \(2^{-E_{h-1}}-2^{-E_h}\)
with \(E_0=0\). Thus \(h(\beta_i)\ll d_i+L\).
By (20)–(21),
\[
 d_{i+1}+L\ll(d_i+L)\log(3+n),
 \qquad
       l/2\le k\le L\,[C_3\log(3+j+L)]^{m+1} .                    \tag{22}
\]
This proves (18), since fixed \(\epsilon\) and bounded l can
be absorbed into its constant.

For (17) we can assume \(Z_{j,l}\ge l^{-\delta_0}\), taking
\(\epsilon=\min(1/4,Z_{j,l})\) for large l. In this case (22)
gives
\[
 \log l\le O(1+\log\log(2+l))+
 \left(\frac{\log(1/\epsilon)}{\log2}+O(1)\right)
 \bigl(\log\log(10+j+\log(2+l))+O(1)\bigr).
\]
Both logarithms \(\log l\) and
\(\log\log(10+j+\log(2+l))\) tend to infinity as l grows,
uniformly in j. Rearranging gives (17) for any
\(\theta<\log2\), using (2) in its absolute upper-bound form
when the right side of (17) stays bounded away from zero.
For \(Z_{j,l}<l^{-\delta_0}\) it holds directly for large l,
and the remaining bounded l are covered by (2).

### Limitation at the logarithmic depth

The sparse congruence in isolation admits large families on exactly
the critical time scale. For example fix \(x=3\), which reaches 1.
For each of the words in the lower-bound construction of §6 there
is an \(n\in[3^l,3^{l+1})\) solving
\[
                             x+2^n\equiv F_w(-1)\pmod{3^{l+1}} .
\]
Use the unit \(F_w(-1)-3\) and the complete period in this interval.
There are \(\gg_R l^R\) distinct choices of n. Padding the words
with leading unit gaps makes their lengths at least l.
The extra information lost in (19) includes the large ordinary
slope \(A_n/y=U_j(x)/x\) at that time. This slope decays on the
standard orbit. A bound using only those modular congruences
cannot exploit that distinction.

## 8. A count when the threshold also tends to zero

The upper estimate can cover **all deeper probes at once**.
For a fixed ternary unit s in the window, write
\[
 N_l^*(\epsilon;s)=
 \#\left\{(j,y):
     \begin{array}{l}
     3^l\le j<3^{l+1},\quad 1\le y\le3^j,\\[1mm]
     (2/3)^p|\Delta_{j+p}(y+3^j s)|\ge\epsilon y
                                    \text{ for some }p\ge l
     \end{array}\right\}.
\]
Each pair is counted once. In particular \(N_l\le N_l^*\).

For any fixed \(a>0\), uniformly for \(l^{-a}\le\epsilon<1/2\)
and all sufficiently large l depending on a, we have
\[
       N_l^*(\epsilon;s)\ll \binom{l+E}{E},
       \qquad E=\lfloor\log_2(C/\epsilon)\rfloor                 \tag{23}
\]
with absolute constants. If \(M>0\), for sufficiently large l
depending also on M, put \(R=\lfloor\log_2(M/(4\epsilon))\rfloor\).
Whenever \(R\ge0\),
\[
               N_l(\epsilon;s)\ge (1-o(1))\binom{l}{R}.          \tag{24}
\]
The proof of (24) below allows extra halvings almost to the full
depth l in the lower-bound construction.

In particular let \(\epsilon_l\downarrow0\) with
\(\epsilon_l\ge l^{-a}\) and put \(r_l=\log_2(1/\epsilon_l)\).
Take s any ternary unit, possibly varying with l. Then
\[
 \log(1+N_l^*(\epsilon_l;s))
 \le r_l\log(l/r_l)+O_a(\log l),
 \qquad
 \limsup_{l\to\infty}
     \frac{\log(1+N_l^*(\epsilon_l;s))}
          {(\log l)r_l}\le1 .
\]
**On escape**, even \(N_l\) attains the first bound up to
\(O_{a,M}(\log l)\) and the second limit exists and equals one.
This follows from the binomial bounds since the integer parameters
differ from \(r_l\) by \(O_M(1)\) and are \(O_a(\log l)\).
In particular on escape
\[
       \log(1+N_l(l^{-a};s))
           =\frac{a}{\log2}\big((\log l)^2-\log l\log\log l\big)
                  +O_{a,M}(\log l).                              \tag{25}
\]
A strict saving in either coefficient along even one subsequence
for any a and s would therefore suffice for boundedness.
No rate of decay of \(U_j(x)\) on varying bounded orbits is
assumed. The converse at these moving thresholds is not asserted.

### Paying for the prefix in the upper estimate

Run the upper argument of §6 at a witnessing depth \(p\ge l\),
using the negative version of §7 if necessary. With
\(L=1+\log(1/\epsilon)\) take \(B>a+1\) in §3 and (9), so the
errors are \(o(\epsilon)\) uniformly in p. We can use
\(R_0=O(L),\ H=O(L),\ b=O(L^2)\) as in §7.
After the common block restriction in (14) the inner length is
\(p+1\) or p, and \(k=|w|\) is that length minus b.

Index the retained suffixes wv by
\[
                e=d-k-n_0=r(w)+n-n_0\ge0,
\]
where \(n_0\) is the shortest duration at this j,y. There is
at most one suffix for each e. Put \(r=r(w)\le e\) and let
\(\rho\) be the minimum excess of any prefix \(u_0\) retained
with the suffix. By (6) at the inverse trit address the contribution
of this suffix with all its prefixes in (14) is at most
\[
          C_0\,2^{-e}\min(1,2^{e-r}/x)\exp(-c_0\rho).
\]
Indeed \(A_n2^{-r}/y\le2^{-e}\) by \(A_{n_0}/y\le1\), and
\(A_n/y\le1/x\). The constants are absolute.

For a suitable absolute \(C_1\) there must thus be some suffix
with
\[
                 e\le E,\qquad
                 \rho+\log x\le C_1(E-r).                        \tag{26}
\]
In fact the total at \(e>E\) is \(O(2^{-E})\). If (26) fails at
each \(e\le E\), then at each such e the weight is at most
\[
       C_0\,2^{-e}2^{e-r}
         \exp(-\min(1,c_0)C_1(E-r))
                       \le C_0\,2^{-e}4^{-(E-e)}
\]
for sufficiently large \(C_1\). This too sums to \(O(2^{-E})\),
contradicting (14) when C in (23) is large enough.

Choose the minimizing prefix, and retain the **last l gaps**
of \(u_0 w\), denoted by h. Then
\[
                    x+2^n s\in F_h(\mathbb Z_3).
\]
Thus x and h specify n modulo \(2\cdot3^{l-1}\), with only
\(O(1)\) possible n since \(n\ll3^l+L\). Each n and x determine
j,y. This uses no enumeration of p.

To count x,h, let \(q=E-r\). There are \(\exp(O(q))\)
possible x by (26). The part of h from w can be encoded by
a multiset of at most \(E-q\) extra positions among l sites,
in at most \(\binom{l+E-q}{E-q}\) ways. Its other extra
positions come from the retained prefix, necessarily among
the first \(O(L^2)\) sites of h. There are at most \(C_1q\)
of these extras, so at most \(\exp(O(q\log(2+L)))\) choices.
The two multisets together determine h without specifying
the cut. Dividing the resulting count by \(\binom{l+E}{E}\)
leaves the sum over \(0\le q\le E\) of terms bounded by
\[
                   (E/l)^q\exp(O(q\log(2+L))).
\]
This sum is bounded by an absolute constant since \(L=O_a(\log l)\).
This proves (23).

### Extending the lower construction almost to the full depth

Assume \(M>0,\ R\ge0\). As in §6 it suffices to force a contribution
from \(x_0\) and prevent cancellation. Set \(D=\lceil C_2 L\rceil\)
and \(R_0=\lceil C_3 L\rceil\) for sufficiently large absolute
constants. In (8) with \(p=l\), at any date t selected as in §6,
the part with \(n=t+d,\ d>D\) costs at most \(\epsilon/8\)
by §3 and (9). Here \(x_0\) is shortest. For \(0\le d\le D\),
\[
                   x\le 2^d/M,\qquad
                   \sum_{\rm retained\ x} 1/x\ll L
\]
since \(M\ge4\epsilon\). Thus losses of order \(e^{-cR_0}\)
per inner test, weighted by \(A_n/y\le1/x\), cost at most
\(\epsilon/8\) if \(C_3\) is sufficiently large, with c from (6).

Take \(H=\lceil C_4 L\rceil\), \(B_0=(R_0+1)H\),
\(m=l-B_0-R-1\), with \(C_4\) a sufficiently large absolute
constant. Select any R positions among the first \(m-1\)
of m gaps, and use the dates t from §6 with \(z=F_w(-1)\)
for these words w. The distinctness modulo \(3^{l+1}\) still
holds, since the numerator of a difference after multiplying
by \(2^{m+R}\) has magnitude \(\le2^{R+1}3^m<3^{l+1}\).
The last gap is one as required.

For \(0\le d\le D\) the inner test in (8) is \(b_l(z')\) at
\[
          z'=x+2^d(z-x_0),\qquad
          2^{m+R}z'\in\mathbb Z,\qquad
          |z'|\le C\,2^D M^{-1}(3/2)^m .
\]
Expand the inverse recursion for \(b_l(z')\), stopping each branch
upon first reaching **exactly** \(-1\) or upon using l gaps.
The stopped terms at \(-1\) are nonnegative and contribute at
least \(2^{-r'-1}\) individually if their excess is \(r'\),
by \(b_i(-1)\ge1/2\) for every remaining depth \(i\ge0\).
For \(x=x_0,\ d=0\) one such branch exists with \(r'\le R\),
by following w backwards.

Every unstopped full word with excess at most \(R_0\) would
have H consecutive gaps one among its first \(B_0\) chronological
positions. Take its suffix v after this block, of length
\(k\ge l-B_0\). Then \(z'\equiv F_v(-1)\pmod{3^{k+H}}\).
After multiplying by \(2^{k+r(v)}\) the difference is an integer,
since \(k\ge m+R\). Its magnitude is
\[
                     \ll 2^{R_0+D} M^{-1}3^k<3^{k+H},
\]
by the bound on \(z'\), \(|F_v(-1)|\le(3/2)^k\) and the choice
of \(C_4\). Thus the difference vanishes, so this branch would
have stopped. The remaining unstopped terms cost \(O(e^{-cR_0})\)
by (6) and boundedness of \(b_0\). This proves the requisite
control of negative contributions, including branches which
never reached \(-1\).

The entry is therefore at least \(M\,2^{-R-1}-\epsilon/4\),
which exceeds \(\epsilon\). We obtain
\(\binom{m-1}{R}=(1-o(1))\binom lR\) distinct pairs,
uniformly since \(l-m=O_a((\log l)^2)\) and
\(R=O_a(\log l)\). This proves (24).

[Finite controls](check_siblings.py) compare the trit refinement
formula by exact periodic sums, the dyadic shifts, the partial
last gaps, sparse negative-address words and partial numerator
congruences in (21). They do not check uniformity, analytic inputs
or asymptotic estimates.
