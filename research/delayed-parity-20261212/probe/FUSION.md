# From the first tie to actual fusion

**PROPOSED written theorem.** This gives the law of the rare
**unfused** paths at a single late date, including their precise
count gap and terminal digits. The leading coefficient is the
usual displacement capacity. For a translated pair it gives a
local version of the mean Hamming asymptotic, with relative error
uniform over changing offsets of subexponential size.

Use [Reflection](REFLECTION.md) with $h\ge0$ and ordinary signed
integer c. Write $D_t=J_t-I_t$, $U=|c|/3^h$ and
$$
 \sigma=\inf\{t:D_t=0,\ T^t X=T^t Y\},\qquad
 H_\pm=\lim_t\mathbb E(\pm D_t)_+,\qquad H=H_++H_- .
$$
A tie means equal counts alone. Fusion at $\sigma$ is absorbing.
Remove the trivial pair $(h,c)=(0,0)$. Put
$L=1+h^2+\log(2+U)$, $z=(L/n)^{1/4}$. Let $F_{n,b}$ be the
joint measure of $I_n,J_n$ and the next b parity digits of
each arm restricted to $\sigma>n$. This is a subprobability.
Let $K_n^+$ be the independent killed count measure from gap one,
starting at $(0,1)$, and $K_n^-$ its transpose. Explicitly,
$$
 K_n^+(i,j)=\frac{4(j-i)_+}{n+1}\pi_{n+1}(i)\pi_{n+1}(j).
$$
This follows by expanding the two binomials in the determinant.

For some absolute $\delta,\kappa>0$ and all $L\le c_0 n$ with
$c_0$ sufficiently small, $0\le b\le\kappa\log_2 n$,
$$
 \left\|F_{n,b}-(H_+K_n^+ + H_-K_n^-)\otimes U_b\right\|_1
       \ll \frac{H}{\sqrt n}
       \big[n^{-\delta}+z\sqrt{\log(2n)}\big].                     \tag{1}
$$
**Keeping just $D_n$ and the words in (1), the factor**
$\sqrt{\log(2n)}$ **can be dropped.** In particular if $L=o(n)$,
$$
 \begin{aligned}
   \Pr(\sigma>n)&=\frac{2H}{\sqrt{\pi n}}(1+O(n^{-\delta}+z)),\\
   \Pr(T^nX\not\equiv T^nY\bmod 2)
        &=\frac{H}{\sqrt{\pi n}}(1+O(n^{-\delta}+z)).
 \end{aligned}                                                     \tag{2}
$$
The probabilities of an unresolved tie, or of a fixed pattern of
subsequent bits off the product comparison, cost a power of the
available scale separation. No claim of relative accuracy on each
individual atom is intended. The second formula concerns **one
prescribed date**. Summing it for $h=0$ gives the corresponding
mean Hamming distance $(2/\sqrt\pi+o(1))H\sqrt n$ for
$\log(2+|c|)=o(n)$, using the short-horizon bound in §1 below.

For pure translations, relative survival and weak convergence of
the absolute gap already appear in
[Leen](https://doi.org/10.5281/zenodo.23268753) and
[PR 232, LAUNCHES (2)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/LAUNCHES.md).
Here the comparison resolves the **ordered** counts on the integer
lattice and the terminal words with a rate. The logarithmic loss
in (1) can also be removed for this full law using the stronger
arithmetic inputs in [Centering](../grid/ORIENTATION.md), G5.

For orientation, the displacement coefficient, survival and
launch calculations come from
[PR 230, CAPACITY](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CAPACITY.md)
and [PR 233, MOVING](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/MOVING.md).
See also [the finite-horizon comparison](../grid/DEFECT_CAPACITY.md).
We use the elementary estimates in
[PR 231, PAIR](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md)
and [RANGE (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md),
and prove the new estimate using the lattice comparison in
[Reflection](REFLECTION.md).

## 1. Weights of the two orientations

Orient the pair at every date by increasing grade and let $U_a$
be the new normalized absolute offset then. It has the form of U
for that pair. The oriented intercept is integral by the one-step
rule of PAIR. The power moment and return argument in PAIR gives,
for $0<\theta<1$,
$$
 \mathbb E U_a^\theta\ll_\theta 1+\chi_\theta^a U^\theta,\quad
 0<\chi_\theta<1.
$$
The expected number of future visits to zero gap before fusion
is $O_\theta(1+U_a^\theta)$ given the state at a, zero if already
fused. Indeed the first return from positive gap has this moment
bound on its offset by PAIR (4), and the finite-set trials in PAIR
§2 give the visit bound from a tie. These are claims about ordinary
integer **intercepts** between two binary states. One cannot use
the finite-set argument for arbitrary binary intercepts.

$D$ is a martingale. The expected absolute gap increases exactly
by the probability of a mismatch from zero. Thus $H$ is finite,
$H_+-H_-=h$, and $H\ge\max(1,h)$. If $h=0$ and $c\ne0$, the first
mismatch is forced at $v_2(c)$ since the two count-equal arms halve
the offset up to odd factors while matching.

For any $a\ge C L$ with a large absolute C, restarting PAIR (1)
at $\lfloor a/2\rfloor$ gives
$$
 \Pr(\sigma>a)\ll H/\sqrt a,\qquad
 0\le H-\mathbb E|D_a|\ll (H/\sqrt a)^{1/2}.                       \tag{3}
$$
Use the bounded offset moment at the restart, then the expected
future visit bound with $\theta=1/4$ at a and Cauchy–Schwarz
with $\theta=1/2$ for the last inequality.

At every date a,
$$
          \mathbb E D_a^2\le h^2+C H\sqrt a .                     \tag{4}
$$
The increase is the expected number of mismatches. In the
embedded simple walk, truncate each excursion at a jumps.
The first trip from h costs in expectation $O(h\sqrt a)$
by summing the first-passage tail $O(h/\sqrt j)$, from reflection
or the two-barrier estimate. Each new launch from zero costs
$O(\sqrt a)$, independently of the past through the decision to
launch, in the sense of conditional expectation as an upper bound.
The expected number of new launches by date a is at most $H-h$.
This proves (4), including the short-horizon bound used after (2).

## 2. Freezing the orientation

Take $t=\lceil\sqrt{nL}\rceil$, $m=n-t$ and
$r=\lceil n^{7/8}\rceil$. We can take $c_0$ small so that
$t\ge CL$ and $m\ge n/2$. At t discard fused prefixes. On the
rest, keep only paths avoiding every tie from t through n.
This last deletion costs
$$
                         O(n^{-\delta} H/\sqrt n)                  \tag{5}
$$
in probability, for some absolute $\delta>0$.

First consider a tie from t through $n-r$. By RANGE (5), the
conditional probability, given the prefix at t, of such a tie
with no fusion by n is at most
$C(1+\sqrt{\log(2+U_t)})/\sqrt r$. This applies also to a tie
at t. Outside an event of probability $O(n^{-4})$ we have
$U_t\le n^{10}$ by the half moment. By (3) the cost is at most
$O(n^{-4}+H\sqrt{\log n}/\sqrt{tr})$, sufficient for (5).

Otherwise, from a positive oriented gap $d=|D_t|$ at t take
the difference of the survival probabilities for $m-r$ and m
further steps. By Reflection (1) and $d\le h+t$, the two errors
are $O(n^{-\delta'}d/\sqrt n)$. In the independent law survival
at u is a sum over $2d$ consecutive cells of the centered
$\mathrm{Bin}(2u,1/2)$ distribution. The supremum over cells of
its one-step change is $O(u^{-3/2})$. Indeed the change is a
second difference divided by four, and the binomial may be split
into three comparable convolutions. Put a first difference on
each of two, costing $O(u^{-1/2})$ each in sum norm, and use
the central bound on the third in supremum norm. Thus the cost
of a late first tie is $O((n^{-\delta'}+r/n)d/\sqrt n)$.
Average using $\mathbb E d\le H$. This proves (5).

Conditional on the prefix at t we can now use Reflection (1)
for the **entire** count and word measure, ordering the two arms,
then returning them to their original orientation. The expected
sum-norm error is again $O(n^{-\delta'}H/\sqrt n)$, after reducing
the allowed word constant. All comparison words are fresh and
independent in the reference measure.

## 3. Reduction to unit gap

For the positive orientation let the two grades at t be $A,A+d$.
The independent comparison through m more steps is the restriction
to $i<j$ of
$$
 (S^A\otimes S^A)\big[\pi_m\otimes S^d\pi_m
                            -S^d\pi_m\otimes\pi_m\big],
$$
where S shifts by one. Replacing $S^d-1$ by $d(S-1)$ in the
bracket costs $O(d^2/n)$ in sum norm. Indeed telescope twice and
use $\|(S-1)^2\pi_m\|_1\ll 1/m$ by splitting the binomial into
two comparable parts. The same argument after an additional
first difference in either coordinate bounds the change of the
**unit** bracket under one shift of either coordinate by $O(1/n)$.
The full bracket at n is the bracket at m translated by two
independent $\mathrm{Bin}(t,1/2)$ shifts and averaged. Restriction
to $i<j$ contracts sum norm. Thus the cost of replacing the
translated unit kernel by $K_n^+$, with its multiplier d, is
$$
               O\big(d(\sqrt t+|A-t/2|)/n\big).
$$
If only the gap is recorded, common translation has no effect
even after the order restriction, so the $|A-t/2|$ term vanishes.
Transpose for the negative orientation.

By (4), $\mathbb E d^2\ll H\sqrt t$. The smaller grade is within
$O(\sqrt{t\log(2n)})$ of $t/2$ except on probability $O(n^{-5})$
by the two marginal binomial bounds and $h\le\sqrt t$.
This gives the $z$ terms of (1). The multipliers
$\mathbb E(\pm D_t)_+$ may be replaced by $H_\pm$ by (3) at
relative cost $O(t^{-1/4})$ on the scale $H/\sqrt n$,
since $H\ge1$ and the kernel masses are $O(n^{-1/2})$.
This proves (1) and its gap version. Each kernel has total mass
$2/\sqrt{\pi n}+O(n^{-3/2})$ by the central binomial estimate.
An independent pair of next bits differs with probability one
half, and fused pairs never disagree. This proves (2).

## 4. The transition scale without conditioning

There is also a simple consequence for unrestricted pairs at much
larger initial gaps. Suppose $0\le h\le n^C$ and
$u=\log(2+U)=o(n)$. Define a probability law as follows.

1. Give off-diagonal positions $(i,j)$ with $i<j$ mass
   $K_n(i,j)$ of Reflection at gap h and place independent
   uniform b-words there.
2. Complete the first marginal to the fair binomial $\pi_n$
   by adding mass at $(i,i)$ and place **identical** uniform
   b-words on that mass.

This is nonnegative by the independent killed interpretation.
For $h=0$ take the first part empty. The full, unconditioned
pair law of counts and words differs from this law in sum norm by
$$
                         O_C(n^{-\delta}+(u/n)^{1/3}).             \tag{6}
$$
Indeed (1) of Reflection gives the off-diagonal prescription on
survival to the first tie with power accuracy. The probability
of a first tie through n without fusion by n is bounded by
$O_C(n^{-\delta}+r/n+\sqrt{u/r})$ using RANGE (5) before $n-r$
and subtracting two survival estimates as in §2 afterwards.
For a uniform $O(r/n)$ for **all** h, use instead the sum norm
of the second difference of the centered binomial in that
argument, which is $O(1/n)$. Take $r=\lceil n(u/n)^{1/3}\rceil$.
Project all these tied paths onto the diagonal keeping the
first word. The first marginal of the original joint law is
exactly $\pi_n$ times the uniform word law. Subtracting the first
marginal on survival proves (6).

For example, fix ordinary offsets $1\le x,y\le2^d$ and an
integer d that may vary with n, with $d=o(n)$. Supply as z a
uniform integer in $[2^{n+b},2^{n+b+1})$ and use the two starts
$2^d z+x,2^d z+y$. Their counts after d steps differ by
$h=|Q_d(x)-Q_d(y)|$. Orient the difference by the lower count.
The normalized offset at that date is bounded by
$T^d x+T^d y\le 2\cdot 3^d$ (the bound also follows directly
from the shortcut step). Hence (6) gives
$$
 \Pr(\text{identical b-words starting at time }d+n)
     =1-(1-2^{-b})\operatorname{erf}(h/\sqrt n)
                   +O(n^{-\delta}+((1+d)/n)^{1/3}).
$$
We used the uniform normal approximation for the difference of
two independent binomials in the survival formula. This is a
finite-bit comparison at a prescribed time. The complementary
[first-landing comparison](../slopes/TRANSLATED.md) asks instead
about equality of actual integers at a floor.
