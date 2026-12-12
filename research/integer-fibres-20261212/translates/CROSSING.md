# A first trit coefficient at the rational landing transition

**Proposed written theorem and Lean-checked finite identities.** Use
the odd map $Sx=(3x+1)/2^{v_2(3x+1)}$ for a positive rational x
with odd numerator and denominator. Write $o(m)$ for the odd part
of m. Given real-valued f with $|f|\le1$ on positive odd integers put
$$
 f_d(m)= f\left(S^d\left(o(m)/3^d\right)\right),\qquad m\ge1 .
$$
Every argument on the right is an odd integer after the indicated
d steps. If $f(Sx)=f(x)$ on odd integers, then
$$
                f_d(3m)= f_{d-1}(m) \qquad(d\ge1).                \tag{1}
$$

Suppose f has an odd natural mean p. Put
$\alpha=\log_2 3$, $\lambda=2-\alpha$ and let $\phi,\Phi$ be
the standard Gaussian density and distribution function. At fixed
$s\in\mathbb R$ put
$$
 X=2^{\lambda k+s\sqrt{2k}},\qquad
 A_d(X)=\int_0^1 \frac{2}{3^d X2^u}
      \sum_{\substack{m\le 3^d X2^u\\m\ {\rm odd}}} f_d(m)\,du .
$$
Thus the input numerator has size $4^k 2^{s\sqrt{2k}+O(1)}$ at
depth k. We claim
$$
 \begin{split}
 A_k(X)&=p\Phi(s)+\pi(f)(1-\Phi(s))+o(1),\\
 \sqrt{2k}\left(A_{k-1}(X)-A_k(X)\right)
     &=\lambda\phi(s)\left(p-\pi(f)\right)+o(1).                  \tag{2}
 \end{split}
$$
Here $\pi(f)=2\sum_{y>0\ {\rm odd}}g(y)f(y)$ for a stationary
real density g specified below. Both depths in the second line
use the **same** X. By (1) the difference for invariant f is
precisely the same average as $A_k$, with multiplier
$3\mathbf1_{3\mid m}-1$. It is a real Fourier coefficient
up to the factor two. The derivative scale in (2) requires
more than an unspecified error in the transition profile.

We give the dependency split.

* The finite identities are elementary. The probabilistic
  estimates use the pair estimate in
  [PR 231, PAIR](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md),
  which has a written proof there. Through (13) we need no
  regularity of the stationary real law and obtain formulas
  with a bounded sequence $b_d$ in place of a limiting constant.
* For (2) it suffices to assume a common limiting landing law
  $\pi$ on every fixed bounded positive interval. For example,
  this is a proposed consequence of the pressure input in
  [PR 233, REAL_TRACE](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/backward/REAL_TRACE.md).
  Section 6 gives another deduction assuming only the conclusions
  on the real density in
  [DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
  Both upstream arguments and their dependencies remain written
  inputs here.
* For a nonempty invariant set of large minimum m we compare
  $\pi(f)\ll m^{-1-\delta}$ with $p\gg m^{-1}$ in §7. For this
  comparison we use DENSITY and the strict-column input (S)
  linked there. This gives a necessary nonzero coefficient for
  such a set. We do not have an opposing little-oh bound.

## 1. Exact counts up to the first crossing

Denote by $B_d(R,w)$ the normalized average over **all** positive
numerators in a physical interval $(R,R+w]$,
$$
 B_d(R,w)=\frac1{3^d w}\sum_{3^d R<m\le3^d(R+w)} f_d(m).
$$
Use $C(R,w)=\frac2w\sum_{R<y\le R+w,\ y\ {\rm odd}}f(y)$.
The corresponding odd-only version of $B_d$, multiplied by
two, is $2B_d(R,w)-B_d(R/2,w/2)$.

Let $G_i$ be iid with $\Pr(G_i=g)=2^{-g}$, $g=1,2,\ldots$. Write
$$
 S_j'=\sum_{i=1}^j G_i,\qquad a_j=3^j2^{-S_j'},\qquad
 R_j=\tfrac13\sum_{i=1}^j a_i,\qquad M_j=\max_{1\le i\le j}a_i .
$$
Here $S_j'$ is a gap sum, and S without the prime denotes the
odd map. Empty maxima and empty sums are zero. These gaps
are in reverse chronological order for a prefix ending at j.
In particular the affine image of a physical interval
$(0,Y]$ under that prefix is $(R_j,R_j+a_jY]$.

The use of iid weights is exact *with normalized lattice sums
at the end*. Indeed, fix j gaps in chronological order and
start at depth $d+j$. The successive numerator relations are
$m+3^{d+j-1}=2^{g_1}m'$ and the analogous ones at decreasing
depths. Every odd final numerator in the image interval gives
exactly one positive odd start in the original interval by
reversing the affine maps. All intermediate states are positive
on that interval. Oddness at every level ensures the valuations
are exact. Replacing the starting normalization by the final one
costs the factor $a_j/3^j=2^{-S_j'}$. Thus an adaptive stop on
gap words is allowed, with an odd lattice average at the stopped
interval. There are no omissions at the boundaries using
left-open, right-closed intervals.

At each chronological step let the width multiply by
$3/2^g$. Stop at the first width strictly below one, or after
all d steps if no such crossing occurs. At a crossing fix the
preceding prefix and let h be the smallest possible crossing
gap. The possible gaps $h+r$ have $r\ge0$. At gap h write the
image interval as $(R,R+w]$, where $1/2\le w<1$. Increasing
the gap by r scales that interval by $2^{-r}$. At remaining
depth l the average of the resulting odd lattice averages
with weights $2^{-r-1}$ is exactly $B_l(R,w)$, by the unique
factorization of each positive numerator into its odd part
and a power of two. Consequently we may retain only the
minimal crossing gap h, use the full lattice there, and
multiply the iid weight by two.

Put $L=\log_2 X$ and $n_j(t)=\lceil L+j\alpha-t\rceil$.
For any d, with $X\ge1$, this gives
$$
 \begin{split}
 A_d(X)&=H_d+2\sum_{j=1}^d J_j(B_{d-j}),\\
 H_d&=\int_0^\infty \mathbb E\left[
      \mathbf1_{S_d'=n_d(t),\ M_d\le2^t}\ C(R_d,2^t)\right]dt,\\
 J_j(F)&=\int_{-1}^0 \mathbb E\left[
      \mathbf1_{S_j'=n_j(t),\ M_j\le2^t}\ F(R_j,2^t)\right]dt .
                                                                    \tag{3}
 \end{split}
$$
In fact $t=\log_2(a_j X2^u)$ ranges over a unit interval
as u varies. Its membership in that interval gives exactly
$S_j'=n_j(t)$ up to endpoints of measure zero. Earlier widths
are $2^t/a_i$, $1\le i\le j$, which explains the reversed
maximum. At a crossing the restriction $-1\le t<0$ enforces
the minimal gap. These calculations also justify absolute
summation by applying the positive formula with $f=1$.

[Crossing.lean](Crossing.lean) verifies the integer affine
word formula in both directions, the single congruence for
prefix membership, the interval criterion in numerator units
and uniqueness of the word and terminal given the start
and length. In the file a list entry g denotes gap $g+1$.
Use Lean 4.36.0 with Mathlib and
`lean -DwarningAsError=true Crossing.lean`. The stopping,
integration and asymptotic estimates are written arguments.

## 2. Adjacent depths via counted fusion

For $R\ge0$, $1/2\le w\le1$, define
$D_d=B_{d-1}-B_d$ for $d\ge1$. We will use
$$
 |D_d(R,w)|\ll (1+R^{1/4})
                 \sqrt{\frac{\log(2+d)}{1+d}} .                  \tag{4}
$$
Here and below no invariance of f is needed except when
identifying the trit coefficient. We give details since the
time shift in a comparison of two depths matters.

First compare two intervals at depth d, with widths in
$[1/4,4]$ and endpoints in $[0,U]$, $U\ge1$. Cut both into
tiles of length $3^{-l}$ with endpoints on that grid, where
$l=\lceil 3\log_3 d\rceil$ for large d. The uncovered ends
and normalizations cost $O(3^{-l})$. On each tile there are
exactly $3^{d-l}$ consecutive numerators. Couple two tiles
by translating x to $x+c$ with $3^l c$ integral and
$|c|\le U$. The first $t=\lfloor d/2\rfloor$ binary bits of x,
using the inverse of $3^d$ modulo $2^t$, are within
$O(2^t/3^{d-l})$ in total variation of fair bits.

On Haar binary x, run both shortcut maps, with steps $x/2$
or $(3x+1)/2$ according to the parity. Conditional on the
first j binary bits of x, the next bit of either path is fair
and the updated state of either path is fresh Haar. This
follows from its odd affine slope after removing the first
j bits. Write the path with higher count of odd steps as
$Y=3^i Z+c'$ with i the count difference, and let
$U'=|c'|/3^i$. Just as in PAIR (3), the new scaled offset is
at most $3^e U'/2+1/2$, with e the parity of Z. This bound
also follows directly from the two affine maps if the order
changes, and is valid for rational offsets. Thus at any
deterministic date $\mathbb E (U')^{1/4}\ll1+U^{1/4}$ by
strict concavity of the power. After $4l$ steps both counts
are at least l except with probability $O(e^{-c_0 l})$, for
some $c_0>0$. One can increase the constant 4 here, keeping
the number of steps $O(l)$, to make this exception $O(d^{-2})$.
The expected absolute count gap is $O(\sqrt l)$ by the two
binomial variances.

When both counts reach l the affine offset at that date is
an integer. Indeed substituting the original translate into
the two affine words shows its denominator divides a power
of two. The two shortcut states and the integral factor
$3^i$ give a denominator dividing a power of three, as is
also seen by taking any rational start with those bits.
Conditional on the bits used so far, PAIR (1) now bounds the
probability of no counted fusion by time t by
$O((1+\sqrt l+U^{1/4})/\sqrt d)$ after averaging. Equal states
with equal counts yield equal terminal odd states, since t is
less than d. Initial and trailing halvings simply take odd
parts. This proves the interval comparison. The same proof
works with any two fixed widths bounded away from zero.

Next compare $B_d(R,w)$ directly to $B_{d-1}(3R,3w)$.
The numerator is identical in the two sums, so the initial
relation is $Y=3Z$. PAIR applies from the start with gap one
and zero offset. At fusion Z has taken one more odd step
than Y, exactly compensating for the extra step needed from
depth d. The cost is $O(1/\sqrt d)$ by the same finite-bit
comparison. Comparing intervals at depth $d-1$ proves (4),
absorbing the bounded d cases into the constant.

## 3. Local estimates and the part with final width at least one

Write $p_j(n)=\Pr(S_j'=n)$. We use
$$
 p_j(n)=\frac1{\sqrt{2j}}
    \phi\left(\frac{n-2j}{\sqrt{2j}}\right)+O(1/j)
                       \quad(j\ge1),                             \tag{5}
$$
uniformly in integer n. To see this use Fourier inversion of
$(e^{iv}/(2-e^{iv}))^j$ on $[-\pi,\pi]$. After centering,
the logarithm near zero is $-v^2+O(|v|^3)$, so the integrated
difference from the Gaussian transform is
$O(\int j |v|^3 e^{-c j v^2}dv)=O(1/j)$ near zero.
Away from zero the error is exponentially small.

For $0<\theta<1$, $\chi=\mathbb E a_1^\theta<1$ by
strict concavity and $\mathbb E a_1=1$. In particular
$R_\infty=\lim R_j$ and $M_\infty=\sup_i a_i$ have finite
$\theta$-moments. The law of $R_\infty$ has no atoms. A
positive atom of maximum mass would require the same mass
at every inverse image $(2^g R-1)/3$ of its location R by
the distributional equation. There are infinitely many such
points. The maximum $M_\infty$ is attained almost surely
and takes values in a countable set.

For $0\le l<j$ and some $\chi_1<1$ we have
$$
 \mathbb E\left[\mathbf1_{S_j'=n}
      \sum_{i=l+1}^j a_i^\theta\right]
      \ll\sum_{i=l+1}^j\frac{\chi^i}{\sqrt{1+j-i}}
      \ll\frac{\chi_1^l}{\sqrt j}.                               \tag{6}
$$
Condition on the first i gaps and use (5), splitting the sum
at $j/2$. We will also use the unconditioned version with
bound $O(\chi^l)$.

Set
$$
 h(w)=C(0,w),\qquad
 \bar H_j=\int_0^\infty h(2^t) p_j(n_j(t))\,dt,\qquad
 \gamma_d=\frac1{\sqrt{2k}}
      \phi\left(s+\frac{\lambda d}{\sqrt{2k}}\right)
                    \quad(d\ge0).
$$
Throughout the next estimates $L=\lambda k+s\sqrt{2k}$.
For $j=k$ and $j=k-1$,
$$
    H_j-\bar H_j=\gamma_0 C_f+o(k^{-1/2}),                         \tag{7}
$$
with the same finite $C_f$ in the two cases. Indeed at
$w=2^t\ge1$ the absolute difference inside the expectation
without the gap event is bounded by a constant times
$(1+R_j^\theta+M_j^\theta)/w^\theta$, by counting the
points in the symmetric difference of the two intervals.
Thus (5) and (6) give an integrable majorant after multiplying
by $\sqrt k$. At each fixed t the law of any finite initial
gap string conditional on $S_j'=n_j(t)$ tends to its original
law by (5) and independence of the remaining gaps. Estimate
(6) extends this weak convergence to the pair $(R_j,M_j)$
with limit $(R_\infty,M_\infty)$, by truncation. At almost
every t, $M_\infty\ne 2^t$ almost surely, and the endpoints
of $(R_\infty,R_\infty+2^t]$ miss the odd lattice almost
surely. Thus the conditional difference converges at almost
every t. Integrating gives (7), by (5) once more.

The limit $h(w)\to p$ now gives $H_k\to p\Phi(s)$ by
the central limit theorem. We also claim
$$
                  H_{k-1}-H_k=\lambda p\,\gamma_0+o(k^{-1/2}).
                                                                    \tag{8}
$$
For this comparison the kernel difference
$p_{k-1}(n_{k-1}(t))-p_k(n_k(t))$ is $O(1/k)$ pointwise
on each fixed bounded t interval, by (5), and has integrated
absolute value $O(k^{-1/2})$ over the half-line. For the latter
bound write $p_k$ as the convolution of $p_{k-1}$ with one
gap. The two arguments differ by one or two. The sum of
absolute neighboring differences of $p_{k-1}$ is twice its
maximum since the negative binomial row
$\binom{n-1}{k-2}2^{-n}$ for $n\ge k-1$ is unimodal.
A shift by g costs at most g times that bound. Each value
of $n_{k-1}(t)$ occupies length at most one, and one gap
has finite mean. Therefore replacing $h(2^t)$ by p in the
difference costs $o(k^{-1/2})$.

To integrate the kernel use $\psi(x)=\min(1,(1+x)_+)$.
The integral for row j is
$\mathbb E\psi(L+j\alpha-S_j')$. For a fixed final gap g
the difference for rows $k-1,k$ therefore averages
$\psi(z-n)-\psi(z+\alpha-g-n)$ over $n=S_{k-1}'$,
with $z=L+(k-1)\alpha$. Its unweighted sum over integral n
is $g-\alpha$, by integrating the indicators of unit intervals.
All summands have the same sign. On this fixed-length support
$p_{k-1}(n)=\gamma_0+o(k^{-1/2})$, and the sum after scaling
by $\sqrt k$ is dominated by $O(1+g)$. Averaging over g gives
$2-\alpha=\lambda$. Together with (7) this proves (8).

## 4. The crossing terms

For any bounded F on $R\ge0$, $1/2\le w\le1$, put
$$
 b(F)=\int_{-1}^0\mathbb E\left[
     \mathbf1_{M_\infty\le2^t}F(R_\infty,2^t)\right]dt,
      \qquad b_d=b(B_d),\qquad \rho=b(1).
$$
These $B_d$ are bounded by three. We prove the two estimates
$$
 \begin{split}
 \sum_{d=0}^{k-1}J_{k-d}(B_d)
      &=\sum_{d\ge0}\gamma_d b_d+o(1),\\
 -J_k(B_0)+\sum_{d=1}^{k-1} J_{k-d}(D_d)
      &=-\gamma_0 b_0+\sum_{d\ge1}\gamma_d(b_{d-1}-b_d)
          +o(k^{-1/2}).                                           \tag{9}
 \end{split}
$$

Terms with $d>\sqrt k\log k$ cost less than any inverse
power of k. For the actual probabilities use
$n_{k-d}(t)-2(k-d)=\lambda d+s\sqrt{2k}+O(1)$ and the
exponential moment of the geometric law. For example, on
$[-1,0]$ an exponential tilt of order $c d/k$ bounds the
upper-tail probability by $O(\exp(-c' d^2/k))$ for this
range, taking c sufficiently small by the quadratic bound
on the centered log moment generating function. The Gaussian
tail has the same property.

In the remaining range write $j=k-d$ and truncate $R_j,M_j$
to $R_l,M_l$ for $l=\lceil C\log k\rceil$, taking C large.
Truncate the infinite versions to the same l. The barrier
test at $2^t\ge1/2$ can change only when some later $a_i$
is at least $1/2$. By (6) this costs $O(k^{-10}/\sqrt k)$
per term on the left of (9), and the unconditioned estimate
gives the same cost including $\gamma_d$ on the right.
Shifting R by $\delta$ in $B_d$ changes it by at most
$$
                       O(\min(1,|\delta|)+3^{-d}).
$$
The first term is handled by (6) in the same way. For the
second term the total cost for $d>D$ is $O(3^{-D}/\sqrt k)$,
also for the differences $D_d$. For each of the finitely
many smaller d, the cost is $o(k^{-1/2})$. Indeed for each
fixed t, conditional on the indicated gap sum, $R_j,R_l$
converge jointly in law to $(R_\infty,R_\infty)$ by the
finite prefix argument of (7) and (6). Discontinuities of
$B_d(\cdot,2^t)$ form a countable set. Use non-atomicity
and bounded convergence of the expectations in t. On the
right the same argument uses ordinary convergence. Letting
D increase proves the required truncation estimates.

After truncation the conditional factor for the first l gaps
is just $p_{j-l}(n_j(t)-S_l')$. Uniformly on the remaining
range of d and $-1\le t\le0$,
$$
  \left|p_{j-l}(n_j(t)-S_l')-\gamma_d\right|
      \ll\frac{1+\log^2 k+S_l'}{k}.                              \tag{10}
$$
This follows from (5), bounded derivative of the Gaussian
density, and replacing $j-l$ by k in its scale parameter.
For example the scale change in the argument without the
shift from $S_l'$ is
$O((d+l)(1+\log k)/k)$ before multiplication by the
$O(k^{-1/2})$ prefactor.

The error in the first line of (9) is thus $o(1)$. In the
second line (4) multiplies this error by
$O((1+R_l^{1/4})\sqrt{\log(2+d)/(1+d)})$ for $d\ge1$.
By Cauchy and the bounded half-moment of $R_l$,
$\mathbb E[(1+R_l^{1/4})(1+S_l')]\ll1+l$. Hence the resulting
sum is $O(k^{-3/4}(1+\log k)^4)=o(k^{-1/2})$. The single
$d=0$ error in (10) also suffices. This proves (9).

## 5. Putting the two parts together

For normalization we have
$$
                           2\rho=\lambda.                          \tag{11}
$$
Indeed $Z=\log_2 M_\infty$ satisfies
$Z\stackrel d=\alpha-G_1+Z'_+$ with an independent copy
$Z'$. Positive and negative parts are integrable by the
fractional moment and the first gap. Taking expectations
gives $\mathbb E Z_-=\lambda$. For $t\ge0$ the same recursion
gives $\Pr(Z_->t+1)=\Pr(Z_->t)/2$ by the geometric tail.
Consequently $\mathbb E Z_-=2\mathbb E\min(1,Z_-)=2\rho$.

By (3), (7) and the first line of (9),
$$
        A_k(X)=p\Phi(s)+2\sum_{d\ge0}\gamma_d b_d+o(1).           \tag{12}
$$
For the difference of rows the crossing part in (3) is
exactly twice the second left side of (9). Summing its
right side by parts and using (8) yields
$$
 A_{k-1}(X)-A_k(X)
    =\lambda p\gamma_0+
        2\sum_{d\ge0}(\gamma_{d+1}-\gamma_d)b_d
         +o(k^{-1/2}).                                            \tag{13}
$$
No regularity of the stationary real law beyond non-atomicity
was used in (12) and (13). The bounded numbers $b_d$ use
only the indicated rational lattice and real random series.

## 6. Replacing the bounded sequence by one mean

Assume the normalized odd-only averages on every fixed
bounded interval tend to $\pi(f)$. Then the same holds for
$B_d$ by summing the dyadic decomposition over powers of
two, truncating the tail at valuation l with cost
$O(2^{-l}+3^{-d}/w)$. Therefore $b_d\to\rho\pi(f)$ by
dominated convergence. In (12),
$\sum_{d\ge0}\gamma_d\to(1-\Phi(s))/\lambda$ by Riemann
summation. In (13) the total variation of the Gaussian
sequence is $O(k^{-1/2})$ and each fixed difference is
$O(k^{-1})$. Thus replacing $b_d$ by its limit costs
$o(k^{-1/2})$ there. This proves (2) using (11).

For completeness, the compact interval limit follows from
the proposed density result DENSITY in the introduction
combined with §2. Assume the law of $R_\infty$ has a bounded
left-continuous density g on the line, zero at nonpositive
arguments, continuous off the nonnegative dyadics and
$g(y)\ll(1+y)^{-2}$ for $y>0$. Its fair-bit stationary
equation
$$
        g(v)=g(2v)+\tfrac13 g((2v-1)/3)
$$
holds everywhere by left continuity, since it holds almost
everywhere by the affine maps. Iterating at $v>0$ gives
$g(v)=\frac13\sum_{h\ge1} g((2^h v-1)/3)$ by decay.
At depth d the odd lattice mass
$$
       2\cdot3^{-d}\sum_{m>0\ {\rm odd}} g(m/3^d)
$$
is independent of d by this equation and the unique incoming
valuation of each positive odd numerator at depth $d+1$.
The same applies with weight $f_d(m)$, using the next-odd
map. The unweighted mass tends to one by Riemann summation
and the tail bound, so all these masses equal one. The
weighted sum is $\pi(f)$ from depth zero.

The interval comparison of §2 shows that, up to $o(1)$,
every fixed positive-width interval at depth d gives the
same normalized $B_d$ as $(0,1]$, hence the same normalized
odd-only average by $2B_d(R,w)-B_d(R/2,w/2)$. On a compact
interval approximate g above and below by step functions
with arbitrarily small integral difference. The sampled
difference has the same limit by Riemann summation. The
remaining tails are uniformly small by the quadratic decay.
It follows that $B_d(0,1)-\pi(f)\to0$. The bounds also work
uniformly over $|f|\le1$ here, giving total variation for
the compact interval assertion.

## 7. A necessary coefficient for a large component minimum

Let f be a nonzero indicator invariant under the odd integer
map. Extend to positive integers by odd part, so this is an
invariant indicator for the shortcut map T. Let m be its
minimum positive support point, necessarily odd. Assume
the odd mean p exists. Under the hypotheses on g in §6
there is an absolute $\delta>0$ such that
$$
                          \pi(f)\ll m^{-1-\delta}.                \tag{14}
$$
To see this put $r=\lfloor\log_2 m\rfloor$. For
$m\le y\le m^{1.02}$ in the support, $T^r y\ge m$. With
$q_r(y)$ the odd count, the elementary affine upper bound
$2^r T^r y\le 3^{q_r(y)}(y+2^r)$, also implied by
[Translate.lean](Translate.lean), forces $q_r(y)\ge0.60 r$
for large m since $0.98/\log_2 3>0.60$.
On every block of $2^r$ consecutive integers the parity
dictionary gives the binomial law, so the proportion there
passing this test is $O(e^{-c r})$. This dictionary follows
by peeling off the first parity and using the odd resulting
slope on the remaining bits. On each octave starting at
$Y\ge m$ there are $O(Y e^{-c r})$ such points by using
whole blocks to cover the octave. Weight by $O(Y^{-2})$,
sum the octaves, then use the unrestricted quadratic tail
past $m^{1.02}$. This proves (14).

For comparison, assume (S) from
[PR 233, DENOMINATORS §1](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/backward/DENOMINATORS.md).
Then for all sufficiently large m
$$
                                p\gg m^{-1}.                       \tag{15}
$$
Here is the uniformity argument. Take $y=Sm$, an odd
trit unit in $[m,2m]$ with $f(y)=1$. For reverse j-gap words
legal at y and strict in the notation of that note, (S)
gives $\sum a_j\ge c_0>0$ for all sufficiently large j.
A restriction $S'_j\le Cj$ for an absolute C preserves
at least half this bound, since the discarded unrestricted
sum is $3^j\Pr(S'_j>Cj)$ and geometric gaps have an
exponential moment. Every positive gap prefix of length i
has $22S'_i>35i$, so $a_i\le(3/2^{35/22})^i$ with base
strictly below one. Thus all $R_i$ are bounded by an
absolute constant. For large enough y every predecessor
$(y-R_i)/a_i$ is strictly greater than y. Legality gives
integer predecessors for every prefix by the ternary
congruences, and the reverse numerator rule makes them
odd with the indicated exact gaps.

These starts reach y for the first time after j odd steps,
so they are distinct within and across j. Each contributes
at least $a_j/y$ in reciprocal weight and is at most
$2^{Cj}y$. Summing through grade J gives harmonic mass
$\gg J/y$ up to $2^{CJ}y$. The odd mean p gives harmonic
mass $(p/2)\log Z+o(\log Z)$ through Z by partial summation.
Letting J increase proves (15).

Consequently (2) requires a **positive** trit coefficient
of size $\gg_s 1/(m\sqrt k)$ for each fixed such invariant
set of sufficiently large minimum, as k increases. For
example a vanishing coefficient at scale $o(1/\sqrt k)$
along any subsequence at $s=0$ would exclude that set under
the indicated hypotheses. This does not give an effective
minimum threshold. The estimate establishing such vanishing
is open, even though the leading average at fixed physical
width admits the compact interval limit above.
