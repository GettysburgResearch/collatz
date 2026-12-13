# Uniform finite decoding at every strict ternary fibre

**PROPOSED written theorem.** There is one decoder for the entire
family of strict path laws, at **all** ternary unit addresses.
The decoder sees a finite cell of the point modulo diagonal
integers. Even the power of three multiplying the point may be
unknown. The proof gives a power of the ratio of requested to
available precision. For b growing slower than the precision,
the first b bits are recovered with probability tending to one.

This extends the high-merger and grade-order method of
[PR 226, REAL_BOUNDARY_DETERMINES_THE_RAY][R]. That theorem
concerns exact real observations at ordinary roots under the
natural precursor laws. See also [PR 233, CODING][C] for the
stationary almost sure result. We use [TAIL](TAIL.md), with
its dependencies, and the counted pair estimate of
[PR 231, PAIR (1)][P]. The analytic, probability
and infinite-path arguments are written. The finite order
implication is checked in [RayOrder.lean](RayOrder.lean).

## 1. The observation

Use the notation of [TAIL](TAIL.md), in particular the probability
$\mathbb P_y$ on strict legal paths $\omega$ at $y\in\mathbb Z_3^\times$
and real value $B=B(\omega)$. For integers $N\ge1$, $b,J\ge0$ and
$0\le j\le J$ observe
$$
 C_N(j,y,\omega)=
 \left\lfloor 2^N\left((3^j B-[3^j y]_{3^N})\bmod 3^N\right)
                                                \right\rfloor .  \tag{1}
$$
Take the representative in $[0,3^N)$ before flooring.
There are absolute $c,C>0$ and a deterministic map of this one
integer, depending only on N,b,J, estimating
$$
          (j,\lfloor B\rfloor,W_b)
$$
with the bound
$$
   \boxed{\displaystyle
      \sup_{y,j}\ \mathbb P_y\{\text{error}\}
          \le C\left(\frac{1+b+J^2}{N}\right)^c .}                \tag{2}
$$
Thus arbitrary mixtures over the roots and j are allowed too.
When $J<N$ we also obtain $[y]_{3^{N-j}}$ on success, since
$\lfloor B\rfloor$ and the cell give the residue.

Here is an exact version. There is a Borel set of pairs
$(y,\omega)$ whose section at **each** unit y is conull under
$\mathbb P_y$, such that
$$
             (j,y,\omega)\longmapsto
             3^j\pi(B(\omega),y),\qquad j\in\mathbb Z              \tag{3}
$$
is injective there. The quotient map $\pi$ is onto
$(\mathbb R\times\mathbb Z_3)/\mathbb Z$ with diagonal integers.
Multiplication by three is invertible on this quotient, since
the trit coordinate may be made divisible by three using an
integer translation unique modulo three. An exact version
including the unrestricted limiting measures of [PR 231][T]
is in §6.

## 2. Two tests of a binary block

We record the two consequences of the merger estimates that
will be used. These tests are variants of
[PR 226, SHARP_SIMULTANEOUS_COUNTED_FUSION][S] and
[PR 226's grade-tie argument][R]. The second test only needs
nonnegative initial grade shifts because we will test both
paths. We include the estimates to specify the uniformity.

For a large integer t put $h=\lfloor\delta t\rfloor$, with
a fixed $\delta>0$ small enough in TAIL (5) at $M=10$.
Let x be binary Haar. Use $T(z)=F_{z\bmod2}(z)$ and write $Q_u$
for the odd count on u forward steps. Test the family
$$
        3^g x+d,\qquad 0\le g\le G,\quad |d|\le H,                 \tag{4}
$$
with g,d integral. The effective count of a member at u is
$g+Q_u(3^g x+d)$. Merger means equal states and effective
counts, after which both remain equal. The native member is
x with count zero initially. Each of the following events is
determined by the first h binary digits of x, equivalently
its h parities. In a comparison at equal effective counts
the slopes against unused digits coincide, which explains
why no more digits are needed.

* The probability of failure of **complete merger** by h is
  $O_\delta((1+G+\log(2+H))/\sqrt t)$.
* For $G=\lceil t^{.56}\rceil$, $H=\lceil\exp(2t^{.56})\rceil$,
  except on a set of probability $O_\delta(t^{-1/4})$, every
  member tying the native effective count at **any** date in
  $[h/3,2h/3]$ merges with the native member by h.

Indeed at an exposed prefix of length u the members have
the symbolic state $3^a2^{-u}x+R$ with effective count a.
Keep one representative per distinct pair $(a,R)$, writing M
for the number and $U=\sum |R|^{1/2}$. At each fixed a the
offsets are separated by at least one, by evaluating at an
ordinary lift. Thus for any constant $A\ge1$,
$$
       M\le(2A+1)(G+u+1)+A^{-1/2}U.
$$
The next parity of each representative is individually fair
since its slope in the unused digits is odd. Offsets update
by $F_e$, hence the next conditional mean of U is at most
$\chi U+M$ with $\chi=(\sqrt{1/2}+\sqrt{3/2})/2<1$.
Take A large. Iterating shows
$$
        \mathbb E(M_u+U_u)\ll \kappa^u U_0+1+G+u
                  \qquad(0<\kappa<1).
$$
At $s=\lceil C\log(2+U_0)\rceil$ with C large, order the
representatives by effective count. Adjacent representatives
with gap r have states $z,3^r z+c$, where z is fresh binary
Haar given the prefix and $c=R'-3^r R$ is integral. Use
[PAIR (1)][P] with exponent $1/2$ and
$|c/3^r|^{1/2}\le |R|^{1/2}+|R'|^{1/2}$. The sum of the
adjacent gaps is at most $G+s$. At any $u\ge2s$ this gives
$$
    \mathbb E(M_u-1)\ll (1+G+\log(2+H))/\sqrt{u+1},
$$
because a merged adjacent pair removes one possible division
in the list. This proves the first test, using the trivial
bound when h is too short.

In the second test take $u=\lfloor h/4\rfloor$.
The expected remaining list size is $O_\delta(1+t^{.06})$.
Throughout $[u,h]$ all offsets have modulus at most $t^{14}$
except with probability $O_\delta(t^{-5})$, by the bound on
$\mathbb E U$ and summation. For each retained member stop
at its first tie with the native count in the central window.
If both current offsets are at most $t^{14}$ the conditional
failure probability for merger by h is
$O_\delta(t^{14/200-1/2})$ by PAIR with exponent $1/200$,
since the integer difference is at most $2t^{14}$. This is
a stopped-prefix estimate, imposing no condition on future
offsets. Sum over the list and include the exceptional cost.
This gives the second test.

## 3. A single path at many dates

Write $R_0=1+b+J^2$, $L=\lceil\sqrt{N R_0}\rceil$.
We may take $N/R_0$ larger than any fixed constant below.
Use the m dates
$$
            t_i=2^i L\le N/16,\qquad 0\le i<m.
$$
Then $m\asymp\log(N/R_0)$, $t_i-h_i>b$, and
$J/\sqrt L\le(R_0/N)^{1/4}$ where $h_i=\lfloor\delta t_i\rfloor$.

At any date t in use, the reversed final h letters of $W_t$
specify the first h chronological parities of the ordinary
state x obtained by inversion from a sufficiently large
ordinary lift Y of y. Thus they determine the two tests of §2
regardless of this lift. By TAIL (5) the probabilities may be
estimated with binary Haar at added cost $O(t^{-10})$.

Choose $\epsilon>0$ sufficiently small, fixed. At each $t=t_i$
use the first test with
$$
    G=\lceil\epsilon\sqrt t\rceil,\qquad
    H=\lceil\exp(2\epsilon\sqrt t)\rceil .
$$
Choose $\epsilon$ so the Haar failure probability is at most
$1/100$ for large t. By TAIL (5) at these doubled dates the
whole set of trials is within $O(L^{-10})$ in variation of
independent trials. Except with probability
$O(e^{-c_1m}+L^{-10})$, at most $m/8$ tests fail, by the
binomial tail.

Also impose the second test at a list of dates t whose central
windows
$$
          [t-2\lfloor\delta t\rfloor/3,
           t-\lfloor\delta t\rfloor/3]
$$
cover $[L,t_{m-1}]$. One can start at
$\lceil L/(1-\delta/2)\rceil$ and increase geometrically by
$1+\delta/20$, rounding up, until the last upper endpoint
exceeds $t_{m-1}$. There is overlap for L large, and the dates
are at most $N/8$. The total probability of failures here is
$O_\delta(L^{-1/4})$. Require as well the events (4) and (7)
of TAIL, so for $t\ge L$ we have
$$
            |q_t-t/2|\le t^{.55},\qquad 0\le V_t\le t^K .
$$

We need one more test on the single path. Put
$$
             S=\sum_{i<m} (q_{t_i}-t_i/2)/\sqrt{t_i}.
$$
For each fixed $a>0$,
$$
       \mathbb P_y\{|S|>am\}\ll_a e^{-c_a m}+L^{-3}.              \tag{5}
$$
Here is a proof. The contribution of the initial $q_L-L/2$
has coefficient at most $C/\sqrt L$. Its tail beyond $am/2$
after weighting is $O_a(e^{-c_a m^2}+L^{-3})$. To see the
bound, use TAIL (2) at row $L+\lceil\sqrt L\rceil$ and the
binomial convolution giving TAIL (1). Shifts up to $\sqrt L$
in the convolution move the centered count by $O(\sqrt L)$,
with bounded sum of absolute coefficients. The remaining
shifts have total absolute weight $O(L^{-4})$ by the moment
bound in [TERNARY_TRACE (3)][T]. The difference in centered
counts between prefix and row is at most $\lceil\sqrt L\rceil$.
This proves the asserted estimate by the fair binomial tail,
increasing constants for bounded m.

Split each $(t_{i-1},t_i]$, $1\le i<m$, into a fixed number
$D>2/\delta$ of consecutive intervals with endpoints
$\lfloor(1+d/D)t_{i-1}\rfloor$ for $0\le d\le D$.
For each fixed position d, the right endpoints at least double
from step to step, and each length fits TAIL (5). Thus in that
position all blocks together may be replaced by independent
fair bits at cost $O(L^{-10})$. Every centered bit from the
i-th step has coefficient $\sum_{k\ge i}1/\sqrt{t_k}\le C/\sqrt{t_i}$,
where the sum ends before m. The sum of squared coefficients
in one position is $O(m)$. Hoeffding's bound gives a tail
$O_{a,D}(e^{-c_{a,D}m})$ beyond $am/(2D)$. Sum over positions,
without requiring independence between them. This proves (5).

Call a path good if it passes all these tests, using
$|S|\le\epsilon m/8$ and the stated allowance of $m/8$ failures
for the first family. At every unit the omitted mass is at most
$C(R_0/N)^c$ for some absolute $c>0$.

## 4. Comparing two good paths

Suppose two good paths, with parameters $(j,y)$ and $(j',y')$,
give the same observation. Choose large positive lifts Y and
$Y'$ of the two trit coordinates through $N-j,N-j'$ trits,
respectively, so that
$$
        |3^j(Y-B)-3^{j'}(Y'-B')|<2^{-N}.                           \tag{6}
$$
Indeed multiples of $3^N$ can be adjusted separately in the
two scaled lifts. The two cell coordinates are then in the
same translated dyadic cell. All prefix legalities through
$N/8$ are preserved. Define
$$
 x_t=(Y-B_t)/A_t,\quad x'_t=(Y'-B'_t)/A'_t,\qquad
 D(t)=j+q_t-j'-q'_t.
$$
The two x's are ordinary states which advance inward under T.
From (6),
$$
          x'_t=3^{D(t)}(x_t-V_t)+V'_t+e_t,\qquad
                         |e_t|\le2^{t-N}.                         \tag{7}
$$
For a comparison at t choose the first path to make $D(t)\ge0$,
interchanging the two paths and using the analogous equation
when necessary. The second state is an **integer** member
of (4) with $g=D(t)$ and
$|d|\le(1+3^g)t^K+1$. At an inward date u, the second
effective count minus the first is exactly $D(t-u)$, by
subtraction of the two prefix counts.

If such a pair merges by h, the states at inverse depth
$t-h$ agree and $D(t-h)=0$. Propagating inward by determinism
gives $Y=Y'$, $j=j'$ and agreement of the first $t-h$ bits.
As the translated cells agree, $\lfloor B\rfloor=\lfloor B'\rfloor$
too, since every integer boundary is a boundary of the mesh
after undoing the common multiplication by $3^j$.

Suppose the requested answers disagree. At every date used
in the second test we have $g\le J+2t^{.55}\le t^{.56}$
and the offset fits its family for large L. A zero of D anywhere
on $[L,t_{m-1}]$ would therefore give a tie and force merger
above depth b. Thus D has one strict sign throughout, since
its increments have modulus at most one. At all but $m/4$
of the doubled dates both paths passed the first test.
There $|D(t_i)|>\epsilon\sqrt{t_i}$, since otherwise the
offset fits that smaller family as well. These facts imply
$$
      \left|\sum_{i<m}D(t_i)/\sqrt{t_i}\right|
                                     \ge 3\epsilon m/4 .
$$
The same sum has modulus at most $|S|+|S'|+CJ/\sqrt L$,
which is smaller for $N/R_0$ large. This contradiction proves
that each occupied cell has a unique answer among all good
paths. Assign that answer, and a default on empty cells. The
map is on a finite alphabet, with no efficiency claim.
The good-set probability proves (2).

In [RayOrder.lean](RayOrder.lean), the theorem
CorrectionSampling.RayOrder.force checks the finite implication
from high merger at ties, high merger at small weighted gaps
on selected dates, and a bound on the signed sum, to agreement
of the two labels and the ordinary states through depth b.
Use weights $1/\sqrt{t_i}$ and select the dates on which
both small-family tests pass. The finite inverse paths extend
to all later dates by doubling the outermost ordinary state
repeatedly, as allowed in the formal statement. This step
was checked with Lean and Mathlib 4.36.0.

## 5. Exact strict coding

Take $N=2^r$, $b=J=r$ in the good sets. By summability, at
every unit almost every path is eventually good under these
tests. The event is Borel and the same tests work for every
root. Equality in (3) implies equality of all the corresponding
cells after shifting both indices by a common integer to
make them nonnegative. For two eventually good paths the
finite result forces equal indices and equal prefixes of
every length. It also gives equality of all trits. This
proves (3).

## 6. Including the non-strict cylinders

The exact injectivity statement has a simultaneous conull
version for every y with $0<H(y)<\infty$ in [TERNARY_TRACE][T].
Use the representation there in (9), with path law
$$
       \sum_w A_w (\omega\mapsto w\omega)_* P_{y_w},
                   \qquad y_w=(y-B_w)/A_w,                       \tag{8}
$$
where w ranges over legal words ending at a weak minimum of
the score, including the empty word. Retain the following
properties of paths, independent of a chosen cut w.

First, the pointwise bounds of §3 hold eventually with $t^{.551}$
in place of $t^{.55}$ and $t^{K+1}$ in place of $t^K$.
Second, the good-set requirements of §3 on tests and S hold
eventually along $N=2^r$, $b=J=r$. These properties still
hold almost surely after **any fixed word** is prepended to
a strict path. To check the second assertion, the local
blocks in §3 now end at dates shifted down by the fixed
word length l. An unshifted right endpoint v becomes $v-l$,
so the doubling inequalities still hold. Use $\delta$
initially smaller than half the allowance in TAIL (5), so
the lengths still fit that estimate. The one-date Haar tests
are unchanged. For S the contribution of the fixed word
is $O(l/\sqrt L)$ and the same block decomposition applies,
beginning at $L-l$. All probability bounds remain summable
along the indicated sequence. The first assertion follows
from TAIL (4),(7) with the same shift. Thus the properties
give a Borel conull set for the countable mixture (8).

Two paths in this set obey the comparison in §4 for all
sufficiently large r. Their prefix intercepts may exceed
$C_0$, but their limits are finite and the lifts can be made
arbitrarily large. The new exponents still fit both families.
Hence (3) follows for the enlarged domain, simultaneously
at the indicated y. In particular this applies to every
ordinary positive unit. The power in (2) concerns the strict
measures. We have no uniform tail estimate for the initial
minimum in (8), and these decoding results do not exclude
an escaping orbit or a nonstandard cycle.

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[R]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/REAL_BOUNDARY_DETERMINES_THE_RAY.md
[S]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/SHARP_SIMULTANEOUS_COUNTED_FUSION.md
[C]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/CODING.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
