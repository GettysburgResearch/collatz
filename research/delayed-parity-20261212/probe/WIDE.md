# A common binary input with exponentially separated grades

**PROPOSED written extension** of [PR 233, RATES](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md).
We keep track of the initial precision at which a slope may be
indistinguishable from one. This permits much larger starting grades.
The error can be summed over geometrically increasing observation
times starting at a fixed multiple of the logarithm of the initial
spread.

Take a fixed number d of arms $3^{e_i}X+b_i$ on common binary
Haar X, with signed integer offsets and nonnegative integer grades.
Use the shortcut map $T(2x)=x,\ T(2x+1)=3x+2$. Each odd departure
adds one to the arm's grade. Let $\sigma$ be the first equality
of any two grades and $\tau$ the first equality of both grade and
state of any pair. Use
$$
 G=\max e_i-\min e_i,\qquad
 Z=\sum_{i<j}\sqrt{|3^{\min(e_i,e_j)}
                    (3^{-e_i}b_i-3^{-e_j}b_j)|},\qquad
 f=\frac{1+\log(2+G)}N .
$$
For an initial tie set $\sigma=0$. Use $N\ge1$.

**Coupling.** Center the grade changes by subtracting $t/2$,
start at zero, and extend from $\sigma$ onwards by independent
fair increments $\pm1/2$ in every coordinate, independent of the
old source. Call the resulting process M, linearly interpolated.
There are constants $\gamma>0,C$ depending only on d and a coupling
with independent Brownian motions B of variance rate $1/4$ such that
$$
 \Pr\left(\sup_{0\le t\le N}\|M(t)-B(t)\|>\sqrt N f^\gamma\right)
                                                    \le C f^\gamma. \tag{1}
$$
Let $\sigma_B$ be the first meeting of the Brownian arms started
at their respective initial grades. In this coupling
$$
  \Pr(\{\sigma>N\}\mathbin\triangle\{\sigma_B>N\})\le C f^\gamma.
                                                                    \tag{2}
$$
If $Z\le N^4$, one may also use $\tau$ instead of $\sigma$ in
(2), with smaller $\gamma$ if necessary. In that case on joint
survival the actual centered paths through N are within the
error of (1) except with probability $O_d(f^\gamma)$.
When $f$ is bounded below all statements follow by enlarging C.

## 1. Losing the first V dates only

For a pair let $D_t$ be its signed grade difference and
$R_t=(-1)^{T^t X_i+T^t X_j}$, the product of its parity signs,
where $X_i,X_j$ denote the starting arms. Let
$V=\lceil3+\log_2(2+G+N)\rceil$.
Then, for an absolute $\delta>0$ and every fixed A, except on
probability $O_A(N^{-A})$,
$$
        \max_{r\le N}\left|\sum_{t<r:D_t\ne0} R_t\right|
                                \ll_A V+N^{1-\delta}.              \tag{3}
$$
This estimate is useful for $V<N$. All finite valuations
$v_2(3^{D_t}-1)$ on the horizon are bounded by V. Start from
one arm as binary input and write the other in its affine chart.
By [Moving slopes §2](MOVING.md), after date V, no run of matches
at a **nonzero** gap takes more than $C_A\log N$ consecutive
dates except on probability $O_A(N^{-A})$. For this use of that
proof, the decoder needs only the valuation at the start of the
particular matching interval. Restricting to a nonzero gap there
removes the infinite valuation. Increase the constant in the
single-interval bound for arbitrary A. This works on restarting
from any prefix with the same global upper bound V.

For details on the remaining estimate, outside another such
exception the first N positions of the padded simple walk of
mismatch signs lie in an interval of length $O(N^{1/2+\epsilon})$
and visit each level at most $O(N^{1/2+\epsilon})$ times.
One may use the maximal and local-time bounds of RATES §1 or
[Residence (2)](RESIDENCE.md) with a modulus of order $\sqrt N$
for the latter. The walk may start arbitrarily far from zero.

Take $L=\lfloor(\log_2 N)/4\rfloor$. For $t\ge V+L$, multiply
the summand in (3) by $1_{D_{t-L}\ne0}$. The discarded dates
with $D_t\ne0$ and $D_{t-L}=0$ require a jump out of zero
within L dates and cost $O(L N^{1/2+\epsilon})$. For the retained
terms, the conditional expectation given the prefix at $t-L$
has magnitude at most
$1_{D_{t-L}\ne0} B(3^{D_{t-L}})$ by [Finite characters](DUAL.md)
with terminal precision one. The mask at t is a function of the
two additional counts. Each nonzero level after V contributes
at most $O_A(N^{1/2+\epsilon}\log N)$ dates. Summing B over
complete periods covering the visited interval bounds the total
conditional cost by
$$
 C_A N^{1/2+\epsilon}\log N
             (N^{1/2+\epsilon}+2^{L+1})\rho^{2L},
 \qquad 0<\rho<1 .
$$
Subtract the conditional expectations on time classes modulo
$L+1$. The bounded martingale differences cost
$O((L+1)N^{1/2+\epsilon})$ in maximal sum by Azuma and a union
bound, with the stated exception. Choose $\epsilon$ sufficiently
small. Adding back the initial $V+L$ dates proves (3).
In particular there is no multiplication of V by a local time.

## 2. Coarse time intervals

Here are the rate details of the coupling, following RATES §2.
Write $f_0=V/N+N^{-\delta}$, decreasing $\delta$ below $1/4$.
It suffices to take $f_0$ sufficiently small. It satisfies
$f_0\ll f^\delta$. Use blocks of length h comparable to
$N f_0^b$ with a small fixed $0<b<1/4$. The total number of
blocks is $O(f_0^{-b})$. In each block, conditional on the
starting prefix, the predictable covariance matrices $A_j$
of the extended increments satisfy
$$
         \left\|h^{-1}\sum_j A_j-I/4\right\|
                    \ll_d V/h+h^{-\delta}\ll_d f_0^{1/2}           \tag{4}
$$
except with probability $O_d(h^{-3})$. Indeed before the first
tie every pair has nonzero gap. Apply (3) with horizon h and the
same V up to the first tie, after which the covariances vanish.
The estimate applies also when already switched.

For clarity, (4) implies a coupling of the normalized block
endpoint with a normal of covariance $I/4$ within distance
$O_d(f_0^a)$ and with failure probability $O_d(f_0^a)$,
say $a=1/32$. Stop before a step would cause the cumulative
normalized covariance to exceed $(1/4+C_d f_0^{1/2})I$ in
positive semidefinite order. On (4) no stop is necessary.
Convolve a smooth test function at each step with a Gaussian
of covariance equal to the unused allowance. A one-step Taylor
expansion replacing the increment by a Gaussian of the same
conditional covariance has remainder
$O_d(h^{-3/2}\|\nabla^3 F\|_\infty)$. This is conditional on
the past because the allowance after the step is predictable.
The replacements telescope, including after a stop where both
increments are zero. Removal of the final Gaussian on (4), the
small change of initial Gaussian, and the exception give total
error at most
$$
 C_d(h^{-1/2}\|\nabla^3 F\|_\infty+
        f_0^{1/4}\|\nabla F\|_\infty+h^{-3}\|F\|_\infty).
$$
Use cubes of side $f_0^a$ with a common translate chosen by
averaging so wall strips of width $f_0^{2a}$ have total mass
$O_d(f_0^a)$ under the two laws. Smoothing an arbitrary union
of cubes at the strip scale costs derivatives $O_d(f_0^{-2ja})$
at order j. Since $h\gg f_0^{-1+b}$, the resulting total variation
error on cube indices is $O_d(f_0^a)$. Match common mass.

Take $b=a/4$. Couple successively, realizing the full block from
its conditional distribution and adding independent Brownian
bridges to the normal endpoints. The Brownian increment law on
each block is independent of the past. The union cost is
$O_d(f_0^{a-b})$, and the normalized sum of endpoint errors is
$O_d(f_0^{a-b/2})$. Within blocks both processes fluctuate by
$O_d(\sqrt h\log(1/f_0))$ except with total probability
$O_d(f_0^a)$ by the bounded martingale and Brownian maximal
bounds. Since $\sqrt{h/N}\ll f_0^{b/2}$ these estimates prove
(1) with a smaller exponent.

## 3. Survival

For any pair the Brownian minimum of the initially ordered gap
through N has density bounded by $C/\sqrt N$ from reflection.
On the good event in (1), a disagreement of the first-tie
survival indicators requires one minimum within
$2\sqrt N f^\gamma$ of zero, since the discrete path cannot
cross without a tie. This proves (2), with the initial-tie case
immediate.

For the last assertion take $r=\lceil N^{3/4}\rceil$. The
probability of a first grade equality in $(N-r,N]$ is
$O_d(f^\gamma+r/N)$ by applying (2) at both horizons and
subtracting, using the Brownian pair hitting formula and a union
bound. For a first tie through $N-r$ followed by no merger,
apply [PR 231, RANGE (5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
to each original pair at its own first tie. The cost is
$O_d(\sqrt{\log(2+N)/r})$ since every initial normalized offset
is at most $Z^2\le N^8$. These costs fit the result after reducing
$\gamma$. The margin beyond the first grade equality is used
only here.
