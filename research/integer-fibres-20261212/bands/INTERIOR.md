# Binary words at every interior position on paths of polynomial height

**PROPOSED written theorem.** Let $T(2v)=v$, $T(2v+1)=3v+2$.
Read ordinary binary numerals from high to low and number positions
from zero at the right. Fix a nonempty word $W$, $B>0$,
$0<\eta\le 1/4$ and $0<\sigma\le 1$.

There are constants $C,c>0$ and $N_0$ depending only on these data.
For $N\ge N_0$ let $x_i=T^i x_0$, $0\le i<N$, be **distinct positive
integers**, all at most $N^B$. For **every** integer $A$ with
$$
 A\ge\eta\log_2 N,\qquad
     \#\{i:x_i\ge 2^A N^\eta\}\ge\sigma N ,                       \tag{1}
$$
at least $cN$ odd states contain $W$ entirely in $[A,A+C]$.
They may be required to satisfy $x_i\ge 2^A N^{\eta/4}$.

In particular the bound is uniform for
$\eta\log_2 N\le A\le (1-2\eta)\log_2 N$, by distinctness
with $\sigma=1/2$ for large N. In this last version no estimate
for a linear form in logarithms is needed.

The proof combines the circle test and rounded high parts of
[BAND_CODE §2](BAND_CODE.md) with the three-place argument
of [Shifted bands](https://github.com/GettysburgResearch/collatz/blob/340b1e0a636c82dc8d0db9bf4370b99844e1f7f5/research/pointwise-20261212/sums/SHIFTED_BANDS.md).
Here the local reading becomes inexpensive because the uncertainty
in a terminal *real* remainder is transported backwards according
to the actual change of height. This permits arbitrarily many
oscillations of the path. We give the needed specialization of the
three-place argument in §4.

## 1. A scale with many favorable intervals

Write $L=\log_2 N$, $\gamma=\log_2 3$, with all logs binary.
If the assertion fails, pass to a sequence with widths tending to
infinity, $N\to\infty$, $A/L\to a\ge\eta$, and $o(N)$ qualifying
hits. Here $a\le B-\eta$ by (1).

Choose $0<\lambda<\min(1/8,\eta/2)$ so small that
$B_0\lambda<\eta/8$, where $B_0$ is a constant in
$\|q\gamma\|\ge c_0 q^{-B_0}$ for integers $q\ge1$.
This is the classical [Baker–Wüstholz bound, as used in CASCADE §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/CASCADE.md).
For the narrower position range in the introduction omit this
last condition on $\lambda$. Fix
$$
              0<\epsilon<\lambda/(100(B+3)).
$$

Sample a uniform date $I$ and interpolate
$f_N(j/L)=L^{-1}\log x_{I+j}$ linearly, extending constantly
outside the available path. The resulting functions take values
in $[0,B]$ and are 1-Lipschitz, since the multiplier at each
positive state lies in $[1/2,2]$. Take a weak limit of their laws
in the topology of uniform convergence on compact intervals,
using compactness. The limit law of f is stationary under real
translations. Indeed for a fixed translation approximate it by
a grid translation, using the Lipschitz bound, and moving the
sample date by $O(L)$ changes its law by $o(1)$ in total variation.

By distinctness $f(0)\ge1$ almost surely, hence almost surely
$f(t)\ge1$ for every real t by stationarity and continuity.
By (1), $f(0)\ge a+\eta$ with probability at least $\sigma$.
Set $\theta=a+\eta/2$ and let m be the essential infimum of $f(0)$
conditional on $f(0)>\theta$. If $m>\theta$, then almost surely
no value of f belongs to $(\theta,m)$, by the same argument with
rational times. Thus on $f(0)>\theta$ the whole path satisfies
$f(t)\ge m$ in this case.

There is positive probability of
$$
             \theta<f(0)<m+\eta/32,\qquad f'(0)\ge0 .
$$
In fact $f'(0)$ exists almost surely by a.e. differentiability
of Lipschitz functions, integration and stationarity. Take a
continuous nonnegative weight $w$ positive on the displayed
open interval of heights and zero outside it. For a primitive
of w, the expected change over any time is zero. Differentiating
at zero by bounded convergence gives
$\mathbb E[w(f(0))f'(0)]=0$. This proves the claim.

Consequently for some fixed $0<s<\eta/32$ there is positive
probability of the same height condition and
$$
              \max_{0\le u\le s} f(u)-f(s)<\epsilon s/4 .
$$
Indeed on the preceding event this difference is $o(s)$.
Choose $h\in[m,m+\eta/16]$ so that imposing
$|f(0)-h|<\epsilon s/4$ still has positive probability.
At these samples $f(t)>h-a+\eta/4$ for every t. If $m=\theta$
this follows from $f(t)\ge1$, and otherwise it follows from the
gap argument.

Set $J=\lceil(B+1)/s\rceil$. Some fixed J distinct nonnegative
integer multiples of s have positive probability of satisfying
these strict height and drawdown conditions simultaneously.
Indeed among the first K multiples the expected count is K
times a positive constant by stationarity. Take K sufficiently
large and then choose one list of J multiples. Translate the
first to zero and write the resulting multiples as $j_i s$,
$0=j_1<\cdots<j_J$. We may still require the strict lower
height bound above on $[0,(j_J+1)s]$. It holds with a uniform
margin there from the preceding bounds.

Return to the original paths and put
$n=\lfloor sL\rfloor$, $t_i=j_i n$. For a positive proportion
of starts, using local indices from each start, we have
$$
\begin{split}
 |\log x_{t_i}-h L| &<\epsilon s L,\\
 \max_{t_i\le u\le t_i+n}\log(x_u/x_{t_i+n}) &<\epsilon s L,\\
 \min_{0\le u\le t_J+n}\log x_u &>(h-a+\eta/4)L .
\end{split}                                                       \tag{2}
$$
This follows by the open-set lower bound for weak convergence
and the Lipschitz estimate for rounding the times. Discard
the $O(L)$ boundary starts where the full observations and
an extra $o(L)$ steps would be unavailable.

## 2. Masks and the real remainder

Use the construction in [BAND_CODE §2](BAND_CODE.md) with
the $o(N)$ qualifying hits. It gives a mask with $o(N)$ changes
and $o(N)$ marked odd dates, fixed positive integer D,
$b=A+o(L)$ and
$$
       M=2^b,\qquad D x_t=M V_t+r_t,\qquad -M/2\le r_t<M/2 .
$$
On the intervals $[t_i,t_i+n)$, each unmarked step obeys
$2V_{t+1}=3^{e_t}V_t$, $e_t=x_t\bmod 2$.
Indeed the circle test only looks ahead $R+1=o(L)$ steps.
At all these dates the height exceeds $2^A N^{\eta/4}$, by
(2), $h\ge a+\eta/2$, $s<\eta/32$ and the Lipschitz estimate.
Hence an ordinary hit found there is a qualifying hit. No
equation is used outside the indicated intervals.

Discarding $o(N)$ starts, the total number of mask changes and
marked odd dates in the J intervals is $o(L)$ uniformly, by
averaging. Freeze the masks, each run's odd count and the
odd counts $q_i$ between the start and $t_i$. This has
$2^{o(L)}$ possible records. For the run counts use
$r\log(1+Jn/r)=o(L)$ bits for $r=o(L)$ runs. The masks
themselves use the binomial bound on their changes.

## 3. A small number of readings

Work first on one selected interval, renumbered $[0,n)$.
On a run $[u,v)$ of length $l=v-u$ and odd count q put
$$
  k=2^l V_v-3^q V_u,\qquad
          2^l r_v+M k=3^q r_u+D C,\quad 0\le C<2^l3^q .           \tag{3}
$$
The bound follows from the ordinary affine formula
$2^l x_v=3^q x_u+C$. An unmarked run has $k=0$.

First partition the centered terminal remainders $r_n$ into
intervals of length $M N^{-2\epsilon s}$. There are at most
$1+N^{2\epsilon s}$ such cells. Within a cell determine the
run integers k from right to left, allowing separate records
for each possible choice.

Compare two paths for which the later k's agree. Put $p$ equal
to the odd count from v to n. Concatenation of (3) on this suffix
cancels its aggregate k, so
$$
 |\Delta r_v|\le 2^{n-v}3^{-p}M N^{-2\epsilon s}+D 2^{n-v}.
$$
For the run under consideration,
$$
  \frac{|\Delta k|}{3^q}
   \le 1+\frac{2^{n-u}}{3^{p+q}} N^{-2\epsilon s}
                  +2D 2^n/M .                                    \tag{4}
$$
The multiplier $2^{n-u}/3^{p+q}$ is at most
$x_u/x_n+2^n/x_n$, by the affine formula from u to n.
It is $\le N^{\epsilon s}+o(1)$ by (2) and the height of
the terminal state. Also $2^n/M=o(1)$ since $s<a$.
Thus (4) gives at most $1+4\cdot 3^q$ choices on any marked
run, even though a run may be much longer than its odd count.

There are only $o(L)$ marked runs and only $o(L)$ marked odd
steps. Therefore after the terminal cell, all k's together take
only $o(L)$ bits. The list of k's determines $V_0\bmod2^n$
since the coefficient on $V_0$ after concatenation is odd.
Doing this on all J intervals leaves a set of at least
$$
                           N^{1-2J\epsilon s-o(1)}                \tag{5}
$$
starts with all the frozen data and all readings
$V_{t_i}\bmod 2^n$ common.

## 4. Why separated readings suffice

We prove that any two initial integers in this set differ by at most
$N^{a+\eta/8}$ for all sufficiently large N. Use $\Delta$ for
the difference between their paths and suppose otherwise on a
subsequence. By the common readings
$$
           D\Delta x_{t_i}=2^{b+n}v_i+\Delta r_{t_i},
               \qquad v_i\in\mathbb Z.
$$
Put $Q=q_J$ and form the integer coordinates
$$
                  z_i=2^{t_i+b+n}3^{Q-q_i}v_i.
$$
They have size $2^{O(L)}$. We have
$$
   |t_i-\gamma q_i|\le 2\epsilon s L+o(L),\qquad
   z_i=3^Q D\Delta x_0+O\left(3^Q N^{a+2\epsilon s+o(1)}\right).
                                                                    \tag{6}
$$
To see this, for each path let $q(u)$ count all odd
departures before u.
Then
$$
 2^u3^{-q(u)}x_u=x_0+
           \frac13\sum_{j<u:e_j=1} 2^j3^{-q(j)} .
$$
The left side also equals $x_0\prod_{j<u:e_j=1}(1+1/(3x_j))$.
By the floor in (2) the product is $1+o(1)$ uniformly.
Hence $2^j3^{-q(j)}\le N^{a-\eta/4+\epsilon s+o(1)}$ for
all required j. For $j=t_i$ use both height bounds at the
readings to get the first assertion in (6). Subtracting the
two identities and using $|\Delta r_{t_i}|\le M$ gives the second.

All $z_i$ are nonzero eventually by the assumed large difference.
Use the [rational Subspace Theorem, Evertse–Ferretti §1.1](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2)
with places $\infty,2,3$. For fixed rational bases of linear
forms at these places, integer vectors of norm $\le 2^{O(L)}$
on which the product of all the absolute values is
$\le 2^{-cL}$, fixed $c>0$, lie in finitely many proper
rational subspaces. In dimension one use the product formula.

Pass to a rational subspace of smallest dimension d containing
infinitely many of our vectors. Use a coordinate basis on that
space so all inputs are still integers. None of the J coordinate
forms vanishes on the space. Let E be the greedy basis of
coordinates taken from left to right, F the greedy basis from
right to left. We have
$$
          \sum_{i\in F}t_i-\sum_{i\in E}t_i\ge (J-d)n.             \tag{7}
$$
In fact across a cut just before i, the excess number of F
indices over E indices on the right equals the rank of the
suffix plus the rank of the preceding prefix minus d. It is
nonnegative. If $i\notin E$, the nonzero i-th form belongs to
both spans, making the excess at least one. Sum over the cuts
with weights $t_i-t_{i-1}\ge n$.

At 2 use F, at 3 use E. At infinity keep one coordinate of E
and subtract it from all other members of E. These are fixed
bases. We have
$|z_i|_2\le2^{-t_i-b-n}$ and $|z_i|_3\le3^{-Q+q_i}$.
Use (6) on the real differences, and the bound
$O(3^Q N^B)$ on the retained coordinate. By (6)–(7) the
logarithm of the three-place product divided by L is at most
$$
 \begin{aligned}
 &B+(d-1)(a+2\epsilon s)-d(a+s)
          +L^{-1}\left(\gamma\sum_{i\in E}q_i-\sum_{i\in F}t_i\right)+o(1)\\
 &\hspace{12mm}\le B-a-Js+4J\epsilon s+o(1)<-1/2 .
 \end{aligned}
$$
This contradicts minimality of d by the Subspace Theorem.
The diameter assertion follows.

## 5. Final count

For $A\le(1-2\eta)L$ the diameter assertion already contradicts
(5) by distinctness, since $2J\epsilon s<\lambda/2<\eta/4$.
For general A each pair of starts in (5) has log ratio
$O(N^{-\eta/4})$ by (2), $h\ge a+\eta/2$ and the diameter
assertion.

Divide the original dates into consecutive blocks of
$\lfloor N^\lambda\rfloor$ dates. Discard those meeting
$x_t<N^{1/2}$, which together have $O(N^{1/2+\lambda})$
dates by distinctness. For any two distinct retained starts
in the same block, at distance l with q intervening odd steps,
the product formula for the path gives
$$
             |q\gamma-l|=O(N^{-\eta/4}+N^{\lambda-1/2}).
$$
This is impossible for $q=0$, and for $q>0$ it contradicts
$\|q\gamma\|\ge c_0 N^{-B_0\lambda}$. Thus (5) contains at
most $O(N^{1-\lambda}+N^{1/2+\lambda})$ starts, again impossible.

The theorem concerns a fixed bounded *range* of possible positions
for each occurrence. It does not identify a frequency at one
prescribed bit, or imply descent of a general positive orbit.

## Verification boundary

[Interior.lean](Interior.lean) proves the finite real inequality
$|\Delta k|\le 3\cdot 3^q$ behind (4). Its T is the inverse
relative width of a terminal cell. The hypotheses hold once
$T=N^{2\epsilon s}$ dominates the displayed multiplier and
$2D2^n\le M$. The divisibility used to recover a reading is
also checked in [BandCode.lean](BandCode.lean). With Lean and
Mathlib 4.36.0 run `lean -DwarningAsError=true Interior.lean`.
The command `python -OB check_interior.py` checks the spread
and reconstruction on 48,128 paths and (7) on all 117,649 lists
of six nonzero forms in dimension three over the binary field.
The compactness, selection, circle test, rank argument, use of
the Subspace Theorem and final asymptotic counts are written
mathematics.
