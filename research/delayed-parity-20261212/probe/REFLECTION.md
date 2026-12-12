# Two odd counts in total variation at a prescribed date

**PROPOSED written theorem.** The experiment uses one common binary
input. The answer is a comparison to two independent walks, in sum
norm on the integer lattice, with a relative error even for rare
survival. This allows arbitrary sets of the final two counts and
several *prescribed* terminal bits. Individual cell errors need not
be small relative to the mass of a single cell.

Take $T(x)=(3^e x+e)/2$, $e=x\bmod 2$, and $Q_t$ the count of odd
departures at dates $0,\ldots,t-1$. Fix $C\ge1$, let $1\le h\le n^C$
be an integer and take arbitrary $c\in\mathbb Z_2$. Set
$$
 X\sim\text{binary Haar},\quad Y=3^hX+c,\quad
 I_t=Q_t(X),\quad J_t=h+Q_t(Y),\quad
 \tau=\inf\{t:I_t=J_t\}.
$$
These use the same X. Write $M_n(i,j)=\Pr(\tau>n,I_n=i,J_n=j)$,
and $\pi_n(i)=2^{-n}\binom ni$, zero outside the range. Define the
independent killed comparison
$$
 K_n(i,j)=1_{i<j}\big[\pi_n(i)\pi_n(j-h)-\pi_n(j)\pi_n(i-h)\big].
$$
For $b\ge0$, augment $M_n$ by the least b bits of $T^nX,T^nY$
to give $M_{n,b}$. Let $U_b$ be the uniform probability on pairs
of b-bit words. One can equally use the next b parity words.

**Theorem.** For absolute $\delta,\kappa>0$, uniformly for
$0\le b\le\kappa\log_2 n$,
$$
 \boxed{\quad
 \|M_{n,b}-K_n\otimes U_b\|_1
        \ll_C n^{-\delta}\min(1,h/\sqrt n).
 \quad}                                                             \tag{1}
$$
Here $\|\cdot\|_1$ sums absolute masses, without a half.
By the reflection principle the total mass of K is
$\Pr(-h<S\le h)$ for S the difference of two independent binomials.
It is comparable to $\min(1,h/\sqrt n)$ by Stirling, so (1)
also gives total variation error $O_C(n^{-\delta})$ after
conditioning on survival. For $h>n$ there is no killing and the
comparison counts are exactly independent up to the shift.

The determinant in this estimate describes first **count equality**.
If the counts are allowed to meet and then separate, it need not
describe the subsequent states.

## Proof inputs and strategy

The arithmetic input is the contraction of
[PR 233, WIENER (11)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md),
with the counted-pair estimate of
[PR 231, PAIR](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md).
[Finite characters](DUAL.md) gives the version used here including
the derivation, for clarity about dependence on b.
[PR 233, RATES §1](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md)
uses the slope-averaged estimate to control a sum over dates.
[PR 231, CLOCK](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md)
gives a relative survival probability. Here we need a bound at
one date, resolved by the two counts. We obtain a nearly optimal
point-mass bound by repeatedly conditioning on successively shorter
final blocks. The resulting terminal sign bound appears as a
**mixed second difference** in the count recursion, and survives
odd reflection at the diagonal.

## 1. Concentration of the gap at a fixed time

After the first meeting, replace all further departures by
independent fair bits on both arms. Denote the resulting gap
by $D_t$ and use the actual one until the meeting. In particular
all surviving paths are unchanged. For every $\epsilon>0$,
$$
 \sup_z\Pr(D_n=z)\ll_{C,\epsilon} n^{-1/2+\epsilon}.                \tag{2}
$$
This statement is uniform in the initial chart. When restarting
at a prefix, the unused input relative to the first current state
is fresh Haar and the next affine slope is $3^{D_t}$ until the
meeting. Once switched, the process stays independent.

Here is the elementary weak approximation needed for (2).
On any block of $m\ge n^\eta$ steps, $\eta>0$ fixed, started from
any past through date $n-m$, the gap increment divided by
$\sqrt m$ tends uniformly in law to a centered normal of variance
$1/2$. To see this, until switching, a gap increment is either zero
or a fresh fair sign, with the mismatch indicator predictable.
The conditional variances after switching are $1/2$. For the
initial segment before a meeting the sum of variances differs
from half its length by $o_{\Pr}(m)$, uniformly. This follows
from [Joint words (1)](JOINT.md) with word length one and any fixed
positive minimum proportion of the block before hitting. If that
proportion is smaller than the chosen threshold, the difference
divided by m is bounded by the threshold. All finite valuations
are $O_C(\log n)=o(m)$ since the nonzero gaps have magnitude
at most $n^C+n$. The auxiliary binary continuation after a switch
can simply be ignored in applying the word result.

For the weak approximation, at frequency u write $\Delta_i$ for
a gap increment and $A_i$ for its predictable variance. The
conditional expectation of
$\exp(iu\Delta_i/\sqrt m+u^2 A_i/(2m))$ is
$1+O_u(m^{-3/2})$ by Taylor expansion. Telescope the product,
whose absolute value stays bounded. Replacing $\sum A_i/m$ by
$1/2$ costs $o(1)$ in expectation. This proves the claimed normal
limit, uniform by taking arbitrary sequences of starting histories.
The same bounded increments have two-sided tail at most
$2\exp(-z^2/2)$ on the $\sqrt m$ scale by Azuma.

For $0\le t\le n$ let $P(t,r)$ be the largest probability of
$D_t$ in an interval of radius r. For any large **fixed** $R$ and
$n^{\eta}\le r\le Rr\le\sqrt n$, set
$m=\lfloor R^2r^2\rfloor$. Conditional on the prefix at $t-m$,
$t\ge m$, the probability of a prescribed target interval of
radius r is $O(1/R)$ by the uniform normal limit once n is large.
Divide the possible starting gaps into intervals of length $Rr$
on either side of the target center. In the j-th such interval
counting from zero, we also have an upper bound
$2\exp(-c(j-1)_+^2)$. Summing the lesser bounds gives
$$
       P(t,r)\le C_0\frac{\sqrt{\log R}}{R}\,P(t-m,Rr).             \tag{3}
$$
The constant is absolute. Iterate from $r=n^\eta$, using each time
the new r, until the radius first exceeds $\sqrt n/(2R)$.
The sum of the block lengths is less than n by the geometric
series. Take $R$ large and $\eta$ small in terms of $\epsilon$.
The product in (3) gives (2), since the number of factors is
$(1/2-\eta)\log_R n+O(1)$. This step needs no quantitative rate
in the preceding central limit theorem.

## 2. The two terminal signs with both counts retained

Write $\xi(x)=(-1)^{x\bmod2}$. For t large, first work for a
pair with initial gap at most $t^A$ for a fixed A. We prove
$$
 \sum_{i,j}\left|\mathbb E\left[
  1_{\tau>t,I_t=i,J_t=j}\,\xi(T^tX)\xi(T^tY)\right]\right|
                 \ll_A t^{-\delta_0}.                              \tag{4}
$$
More generally the sum over **all nonconstant joint Fourier
coefficients** of the two final b-bit residues, taking absolute
values separately at every pair of counts, has the same bound
when $b\le\kappa_0\log_2 t$, for sufficiently small absolute
$\kappa_0>0$.

Condition at $t-L$ for $L=\lfloor(\log_2 t)/4\rfloor$.
On surviving prefixes, discard the restriction of survival over
the last L steps while keeping the prefix mask. The sum-norm
cost per frequency is at most the probability of reaching the
diagonal in those steps from a surviving prefix. This requires
$D_{t-L}\le L$ on that prefix and has probability
$O_{A,\epsilon}(L t^{-1/2+\epsilon})$ by (2).
We can use the original unswitched pair for the final L steps.

Coefficients with unequal conductor on the two arms vanish,
even with the original survival test. Indeed fixing all t input
bits leaves a fresh uniform tail at odd slopes on both arms,
and the counts and survival are then known. For two characters
of equal conductor $2^u$, $1\le u\le b$, put $k=D_{t-L}$.
By [Finite characters (1)](DUAL.md), the sum over the two
final counts of the absolute conditional correlations is bounded
by a function $B(3^k)$ independent of the intercept. It is at
most one and has average $O(\rho^{2L})$ over a complete period
of $3^k$ modulo $2^{L+u}$ with an absolute $\rho<1$.

The prefix gap lies within $t^{1/2+\epsilon}$ of its starting
value except with exponentially small probability by Azuma.
On this interval each mass is bounded by (2). The period
is at most $2^{L+u}\le t^{1/2}$ for $\kappa_0<1/4$.
Covering the interval by full periods therefore gives
$$
        \mathbb E[1_{\tau>t-L}B(3^k)]
                    \ll_{A,\epsilon}t^{2\epsilon}\rho^{2L}
                         +O(\exp(-c t^{2\epsilon})).
$$
Sum over at most $4^b$ frequencies, taking $\epsilon,\kappa_0$
small enough in terms of $\rho$. This proves (4) and its
strengthening. Fourier inversion with normalized counting
measure bounds the sum-norm difference from the product of
the actual count measure and $U_b$ by this same sum. No
uniformity in a translation chosen after the new bits are
supplied has been assumed.

## 3. Relative error, including gap one

Put $w_t=\min(1,h/\sqrt{1+t})$. We have
$\Pr(\tau>t)\ll w_t$ directly. For $1\le h<B$ stop the embedded
simple walk at 0 or B. It exits at B with probability $h/B$.
Before exit the expected number of visits at positive i is at
most $2\min(h,i)$. For instance from i an initial downward jump
followed by a hit of 0 before returning has probability $1/(2i)$,
and reaching i from below costs $h/i$. Each such visit lasts in
conditional mean at most $4+v_2(i)$ dates, since
$v_2(3^i-1)\le 2+v_2(i)$. The expected time to exit is
$O(h B)$ by summing the valuation tails. Taking
$B=\lceil\sqrt{1+t}\rceil$ and using Markov proves the assertion.
This is the elementary scalar estimate in PR 231, PAIR.

Let $R_t(i,j)$ denote the signed expectation in (4) and
$\|\cdot\|_1$ its sum norm. For $t\ge n^{1/4}$, condition first
at $\lfloor t/2\rfloor$. Only surviving prefixes matter.
On every such prefix, the remaining pair has gap at most $n^C+n$,
hence polynomial in the remaining time, and arbitrary binary
intercept. The previous counts translate the output indices.
Applying (4) and summing over surviving prefixes gives
$$
       \|R_t\|_1\ll_C w_t\,t^{-\delta_0}.                            \tag{5}
$$
The same applies to the aggregate of the nonconstant characters
at t with $\kappa_0$ reduced by half.

## 4. Reflection of the signed source

Extend $M_t$ and $R_t$ to antisymmetric arrays on the entire
integer lattice, writing a tilde for this extension. Let $E_1,E_2$
shift masses forward by one in their respective coordinates and put
$$
 A=(1+E_1)(1+E_2)/4,\quad B=(1-E_1)(1-E_2)/4.
$$
Then exactly
$$
               \widetilde M_{t+1}
                   =A\widetilde M_t+B\widetilde R_t .              \tag{6}
$$
Indeed each arm has a fair next parity given the common prefix.
The probabilities of the two equal-bit options are each
$(1+\xi(T^tX)\xi(T^tY))/4$ conditional on it, and of each
unequal option $(1-\xi(T^tX)\xi(T^tY))/4$. A jump cannot cross
the diagonal without visiting it. Both operators preserve
antisymmetry and the diagonal vanishes. Thus (6) agrees with
the killed update even at distance one.

The independent term $A^n\widetilde M_0$ gives the displayed
determinant on $i<j$. The convolution kernel of $A^u B$ is the
tensor product of two first differences of $\pi_u$ divided by
four. Its sum norm is at most $C/(u+1)$ by unimodality and the
central binomial bound. Consequently
$$
 \|M_n-K_n\|_1
       \le C\sum_{t<n}\frac{\|R_t\|_1}{n-t}.
$$
Dates $t<n^{1/4}$ contribute $O(n^{-3/4})$. For the other dates
use (5), $w_t\le w_n\sqrt{(1+n)/(1+t)}$, and take
$\delta_0<1/4$ if necessary. Splitting at $n/2$ bounds the
remaining sum by $O_C(w_n n^{-\delta_0}\log(2n))$.
The analogous terminal estimate in §3 combined with Fourier
inversion at time n proves (1) with a smaller exponent.

## 5. A single delayed experiment

Take delay $d=24m$ and randomize z over $[2^m,2^{m+1})$ as in
[Joint words §3](JOINT.md). Put $b=\lfloor\kappa'\log_2 m\rfloor$
for any sufficiently small fixed $\kappa'>0$. At **one prescribed
date** after $m-b$ further steps, observe the next b bits on both
arms. For $1\le x\le2^m$ with $T^dx>2$, even jointly with the
two counts on the $m-b$ steps the law differs from two independent
binomial counts and two independent uniform words by $O(m^{-\delta})$
in TV. This is (1) with $n=m-b$ and $h=Q_d(x)-12m>m$.
Only the first m bits of z are needed. In particular the probability
of identical words is at most $2^{-b}+O(m^{-\delta})$.

For a fixed successful offset, after the delay the two counts
differ by $O_x(1)$ and both original states belong to $\{1,2\}$.
The scalar counted fusion estimate gives probability $O_x(m^{-1/2})$
of failing to coalesce before the readout. The words are then
equal except for this error. Hence the single word comparison
has error tending to zero in **both** directions at every fixed
ordinary input. The constants on the successful side depend
on its actual stopping time. There is no universal deadline
for declaring success, and this statement is compatible with
the existence of an exceptional component.
