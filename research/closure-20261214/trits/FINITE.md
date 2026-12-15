# Testing with one trit and an unweighted block of parity bits

**PROPOSED written theorem, source-qualified.** Here the test
uses a finite parity table and a linear statistic of the last
third of its columns. There is no first-arrival test in the
statistic, no spectral cutoff and no infinite mark. Its growth
would detect even one ordinary failure, including an escaping
component whose odd frequency does not converge. The test is
exponentially large. We do not prove the cancellation which
would be needed for exclusion.

This uses [BRIDGE](BRIDGE.md), [ENERGY](ENERGY.md) and
their inputs. Compare [NOMINAL][N] and [RIGID][R] for earlier
finite trit tests over full initial intervals. We use
translated blocks with a relative width shrinking exponentially
and take the **actual parity count on the rational input**.
The block length supplies exactly $2d$ fair shortcut bits,
while the test observes the next d bits.

## 1. Statement

For $n\ge1$ put $d=n^3$, $b_d=2^{-2d}\binom{2d}d$,
$\chi(m)=3\mathbf1_{3\mid m}-1$. For an integer
$2^n\le a<2^{n+1}$ and $0\le v<2^{2d}$ set
$$
       m=3a\,2^{2d}+v,\qquad x_0=m/3^d,\qquad
       e_j=x_j\bmod 2,\qquad x_{j+1}=(3^{e_j}x_j+e_j)/2.
$$
Use the parity at two. In particular one may instead use
the ordinary nonnegative representative of $m3^{-d}$
modulo $2^{3d}$ to read these $3d$ bits. Define
$$
 \boxed{\displaystyle
 U_n(a)=\frac{1}{d\binom{2d}d}
        \sum_{v=0}^{2^{2d}-1}\chi(m)\sum_{j=2d}^{3d-1}e_j .}     \tag{1}
$$
Use uniform a on the octave. Then
$$
 \boxed{\begin{aligned}
   &\text{all positive integers reach one}\quad\Longleftrightarrow\quad
          \liminf_{n\to\infty}\frac{\mathbb E_a U_n(a)^2}{\sqrt n}=0,\\
   &\text{if there is a failure,}\quad
                \mathbb E_a U_n(a)^2\asymp_F \sqrt n .
 \end{aligned}}                                                   \tag{2}
$$
We use F in subscripts for dependence on the actual ordinary
component distribution. These conclusions hold also on
any fixed dyadic subinterval of the octave, with a common
positive lower limit bound in the second case.

In fact, if there is any failure, then for almost every
$1\le x<2$, $a_n=\lfloor2^n x\rfloor$, and some $c>0$,
$$
       U_n(a_n)>c n^{1/4}\text{ infinitely often},\qquad
       U_n(a_n)<-c n^{1/4}\text{ infinitely often}.               \tag{3}
$$
In particular an $o(n^{1/4})$ bound on a positive measure
set of these paths would suffice.

The same results hold for the alternative finite test
obtained by substituting for $d^{-1}\sum e_j$ the average
of the indicators $S^{d+h}(o(m/3^d))=1$ over
$d\le h<2d$. Here o denotes removal of twos and S is the
odd map. Our primary test (1) uses only the indicated bits.

## 2. The labels approximated by the finite tests

An ordinary component consists of positive integers whose
paths meet, possibly at different times. Write $p_C$ for
the natural densities of these countably many components.
They sum to one. For clarity, on the failing set this follows
by the disjoint strict record decomposition
[RECORD_CONES (5)][E] and its validity on unions of failing
components. The remaining component contains one. Each
nonempty component has positive density by the positivity
argument in [RIGID][R]. In the case of universal convergence
there is just one component.

Choose an odd anchor $y_C$ in each component, using 1 on
the standard component. Let
$$
                 g_d(y)=Q_d(y)/d
$$
on odd integers for (1), and use the averaged hitting
mark of [BRIDGE (2)](BRIDGE.md) for the alternative test.
Here $Q_j$ counts the odd bits through j steps.
From any sequence of n tending to infinity take a subsequence
along which $g_d(y_C)\to f_C$ simultaneously for all C.
This gives a bounded invariant label $F(y)=f_{C(y)}$ with
values in $[0,1]$. For the count test
$$
      f_{C(1)}=1/2,\qquad f_C\ge22/35\quad(C\ne C(1)).           \tag{4}
$$
Indeed every failure stays above 200 and has
$22t-35Q_t(y)\to-\infty$ by [RECORD_CONES §1][E]. For
the alternative test F is the success indicator itself.
The variance $V_F=\operatorname{Var}_{(p_C)}(f_C)$ is
zero under universal convergence. In the other case
$$
            V_F\ge p_{C(1)}(1-p_{C(1)})(22/35-1/2)^2>0           \tag{5}
$$
uniformly over all subsequences and both tests.

We use two elementary approximation facts. First, on every
sequence of ordinary octaves of bit length $k\to\infty$ with
$k=O(n)$, along this subsequence,
$$
                  \mathbb E |g_d(o(y))-F(y)|=o(1).               \tag{6}
$$
On failures restrict to a finite set of record roots with
arbitrarily small omitted density. Reaching the selected
root takes $O(1+k)$ steps by the strict slope bound and
the bounded relative correction of RECORD_CONES. From
each such root meeting its component anchor takes some fixed
pair of times. Shifting a bounded sequence by an initial
segment of length L changes its first-d average by at most
$2L/d$, which proves (6) there. On successful starts use
the ordinary odd-step estimate in [SURVIVORS §4](SURVIVORS.md).
Almost all successful starts have $O(k)$ odd steps to one.
Their shortcut time is also $O(k)$ by the bound of two per
odd multiplier and halving otherwise. Thus on this part the
count approaches $1/2$ and the averaged hitting test approaches
one. The initial removal of powers of two costs at most $k+1$
positions in the count.

Second, put $K(y)=g_d(o(y))-F(y)$ on ordinary integers.
For integer $y\ge1$ and $t\ge0$ we have
$$
             |K(T^t y)-K(y)|\ll (1+t+\log_2 y)/d .               \tag{7}
$$
For the hitting average this costs at most $t/d$ by
shifting the odd budget. For the count test compare to
the full shortcut averages on both inputs. Initial
removals cost at most their binary log sizes, and
$\log_2 T^t y\le t+\log_2 y$.

## 3. The comparison needed at a rare disagreement

We show that the two tests, along the chosen subsequence,
satisfy
$$
    \boxed{\displaystyle
          \|U_n(a_n)-S_n^F(x)\|_{L^2([1,2))}=o(n^{1/4}) .}         \tag{8}
$$
Here $S_n^F$ is the slope of $Q(x)=xP_F(\log_2(3x))$ on
the physical dyadic cell as in [ENERGY](ENERGY.md). The
ordinary mean approximation (6) alone has no rate. Replacing
marks directly at each of the n physical scales would not
justify (8). We give the extra argument.

In the following take $0\le k\le n$ and a uniform integer a
in $[2^k,2^{k+1})$. Use the argument types and costs L of
[ENERGY §2](ENERGY.md). On the second type $X=2^l ca+v$
use $K(X)$. On the first type $X=(ca+b)/3^q$ set
$$
         K[X]=K(S^q(o(X))).
$$
Use brackets also for the second type. For each argument,
$$
   \mathbb E |K[X]-K(a)|\ll
               L/\sqrt{1+k}+(1+k+L)/d,                           \tag{9}
$$
and for a fixed argument the left side is
$o(1/\sqrt k)$ as $k\to\infty$ on this subsequence.

For (9) repeat the proof of [ENERGY (5)](ENERGY.md).
Convert the second type by l steps. For the first type
wait for the q-th odd departure before comparing integer
arms, paying for a miss by $k/2$ as in that proof.
At the actual clearance the mark on the odd part of
the integer state is exactly the grid mark. Through the
available times every relevant integer has log size
$O(1+k+L)$. Thus on counted fusion (7) costs
$O((1+k+L)/d)$, proving (9).

To improve this for a fixed argument, stop at
$m=\lfloor k/2\rfloor$ fresh bits. Nonclearance by $k/4$
costs exponentially little. Nonfusion at m costs
$O(1/\sqrt k)$ by the same estimate on the fair tape.
It suffices to prove that on every retained unjoined prefix,
the means of the absolute K values at m are $o(1)$.
For either arm the state there is
$$
          Y=3^g w+b',\qquad 0\le g\le m+O(1),\quad
          0\le b'\ll 3^g ,
$$
where w is the unread uniform octave of bit length $k-m$.
The intercept bound follows directly from the affine
expansion, dividing the additive part by the full power of
three and summing the resulting geometric bound. Constants
may depend on the fixed argument. For the second type
the l initial steps have already been taken.

Apply [PR 230, PAIR (1)][P] at a sufficiently large fixed
multiple of k steps. This compares the joint grade and
endpoint in total variation with those on the full ordinary
interval of length $3^g2^{k-m}$ at the corresponding location.
Indeed the spacing is a fixed power of the cofactor length
or smaller, supported on the prime three. The chosen time
is beyond the threshold uniformly. By (7) we may read K
at the endpoint at cost $O(k/d)$ and then return to the
starting value on the full interval at the same cost.
This interval lies in a bounded number of ordinary
octaves of comparable size, so (6) gives the assertion.
All errors tend to zero uniformly by taking sequences.
Multiplying by the probability of nonfusion proves the
fixed-argument improvement, since $k/d=o(1/\sqrt k)$.



## 4. A finite martingale with a bounded endpoint correction

Use $H_K$ of BRIDGE. For uniform $x\in[1,2)$ define
$$
 Y_n(x)=\frac12\sum_{j\le n}
       [H_K(2^j x)-H_K(3\cdot2^j x)]+K(2a_n+1).
$$
The negative tail converges uniformly by the modulus at
positive integers used in WAVELETS. By [BRIDGE (3)–(4)](BRIDGE.md)
it suffices for (8) to show
$$
         \|\mathbb E(Y_n\mid a_n)\|_2=o(n^{1/4}).                  \tag{10}
$$
Indeed the cell average changes the index j to $-i=j-n$
in (3), with $2^n x=a_n+t$. The last summand costs at
most one.

Expose $a_k$, $0\le k\le n$. The martingale increments
from k to $k+1$ are a fresh sign times Haar coefficients.
Fix a cell at k and write $a=a_k$, $x=2^{-k}(a+t)$,
$0\le t<1$. Use the Haar test $\psi$ of ENERGY. Write
$l=j-k$. The part $l\le0$ of the Haar coefficient is
the low series in [ENERGY §3](ENERGY.md) with mark $K[X]$,
by the exact nominal regrouping in BRIDGE. The rest is
$$
      \sum_{l=1}^{n-k} V_l^K(a)+B_{n-k+1}^K(a)
                  = B_1^K(a)+\sum_{l=1}^{n-k} R_l^K(a),           \tag{11}
$$
with the linear functionals of ENERGY §3 **before centering**.
Indeed the values of $2a_n+1$ on the subcells are
$2^{n-k+1}a+2i+1$ for $0\le i<2^{n-k}$. Testing this
bounded correction against the Haar function is exactly
the endpoint $B_{n-k+1}^K$. This identity avoids having to
sum a separate bound for an arbitrary last endpoint at every
scale.

For $1\le l\le n-k$ we have
$$
           |R_l^K|\ll_A(1+l)^{-A}+O((1+n)/d).                    \tag{12}
$$
Here are the changes from [ENERGY (7)](ENERGY.md).
The smoothing by f only uses boundedness, and K is exactly
invariant under doubling by definition. In the proof of
[WAVELETS (7)](WAVELETS.md) taking one shortcut step
costs $O((1+n)/d)$ by (7) here, since all unsmoothed
integers have log size $O(1+n)$. For the trit estimate
apply [SLIDING (2)][S] through $\lfloor l/2\rfloor$ steps
on intervals of length at least $2^{l/2}$. The hitting
average and F are exactly readable from the grade and
terminal point there. For the count test drop the initial
odd-part operation at cost $O((1+n)/d)$ and read the
full d-bit count from the same pair. Partial summation
as in WAVELETS gives (12). This reasoning also works
for the mass-one interval test $\mathbf1_{[0,1)}$. Thus
the mean of $Y_n$ is bounded by using (11) with that test
at $k=0$, since $\sum_{l\le n}(1+n)/d=O(1)$ and the
low term is bounded by [ZYGMUND (2)](ZYGMUND.md).

Center the rows of the Haar coefficient by subtracting
$K(a)$ from every mark. The resulting error is
$O_A((1+n-k)^{-A})$ for any A. Indeed the coefficient of
the constant mark is zero in the infinite series by its
zero profile. The omitted tail of the residual series on the
constant mark satisfies (7) of ENERGY.

We check the squared summability needed here. Each centered
row at index l (or q for the low part) has expected absolute
value
$$
                        \ll (1+l)/\sqrt{1+k}
$$
by (9) and the absolute weight and cost bounds in ENERGY §3,
since $k\le n$, $d=n^3$. For a fixed row this improves to
$o(1/\sqrt k)$ as $k\to\infty$, first taking finitely many
arguments in (9) and then using the tails of the weighted
costs. The low rows have rapidly decreasing supremum and
the high rows have (12), also after centering. Consequently
each fixed row has $L^2$ norm $o(k^{-1/4})$. On the tail
beyond an arbitrary cutoff L the sum of these norms is at
most
$$
             O_A((1+L)^{-A}(1+k)^{-1/4})+O(n(1+n)/d).
$$
For the high rows this follows by removing a bounded part
of modulus at most $C(1+n)/d$ from each row. What remains
has modulus at most the original absolute value and a
rapidly decreasing supremum. Multiply that supremum by
the expected absolute value to bound its second moment.

It follows that the sum over $0\le k<n$ of the squared
increment norms is $o(\sqrt n)$. To see this first use
the fixed rows through L, then let L increase. The
$O(n(1+n)/d)$ errors contribute $O(1/n)$ in squared sum,
and the centering errors contribute $O(1)$. Martingale
orthogonality and the bounded initial mean prove (10).

## 5. Reading the variance and the two signs

For a bounded invariant real mark F constant on each
component, the argument of [ENERGY](ENERGY.md) gives
$$
    n^{-1/2}\mathbb E_J (S_n^F)^2\to 2\beta V_F,\qquad
           \limsup_n n^{-1}\mathbb E_J(S_n^F)^4\ll1               \tag{13}
$$
for $|F|\le1$ and any fixed dyadic $J\subset[1,2)$,
with the same positive $\beta$ whenever any failure exists.
For detail, for a finite-valued mark the expectation of
the squared difference at a pair in [ENERGY (6)](ENERGY.md)
has the same limit with $p(1-p)$ replaced by $V_F$.
Apply [CUTS (3)][C] with the finite colors, or expand
pair products by polarization using binary indicators of
individual colors and unions of two colors. This also
handles subintervals and denominator clearing as there.
Quantizing the range to mesh $\epsilon$ gives an error
$O(\epsilon)$ times the probability of nonfusion for
a fixed pair, hence a scaled error $O_{\rm pair}(\epsilon)$
by the proof of (5) there. All the remaining estimates
of ENERGY use only boundedness, invariance and this pair
comparison. This proves (13) with an absolute fourth-moment
bound. If F is constant the profile is zero.

By (8) and (13), on the chosen subsequence
$$
               n^{-1/2}\mathbb E_J U_n(a_n)^2\to 2\beta V_F
$$
in case of a failure, with zero limit in case of universal
convergence. Equations (4) and (5) give (2) by subsequence
selection. For (3) the last argument of [ENERGY §5](ENERGY.md)
gives a common positive lower probability for either sign of
$S_n^F$ exceeding magnitude $2c n^{1/4}$ on J, for a sufficiently
small c chosen by (5) and the uniform fourth-moment bound.
The transfer (8) loses a vanishing probability at the lower
threshold $c n^{1/4}$, on each fixed J. Thus even along the
chosen subsequence the two infinite-occurrence events have
positive probability bounded below on every J, hence full
measure by dyadic differentiation. This proves (3).

[N]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/NOMINAL.md
[R]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/RIGID.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[S]: https://github.com/GettysburgResearch/collatz/blob/4aa2f2c275852dd43417bb4ea2a76965d7a806ca/research/coordinates-20261212/backward/SLIDING.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
