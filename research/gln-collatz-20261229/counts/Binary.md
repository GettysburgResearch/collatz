# A test on a single binary period using only the number of ones

**Explore · PROPOSED.** One failure forces a positive bias in a
finite parity permutation. This implication uses elementary
inequalities, the finite checks in §4, and no equidistribution
hypothesis. The converse in §5 uses a progression estimate.
No endpoint, survival filter or intermediate word constraint
is used to form a row.

Compare [PR 253, Origins][origins] for records into a specified
terminal, [Pressure][pressure] for a signed trit at exponent $3/2$,
[PR 237, Trit][trit] for a central ternary grid and
[Average](../geometry/Average.md) for a smoothed clock.
[Records](Records.md) treats the other clock.

## 1. Finite test

Let $T(2u)=u, T(2u+1)=3u+2$ on the positive integers.
Write $Q_t(x)$ for the number of odd departures in t steps. Form
$$
 d_t(k)=\sum_{\substack{1\le x\le2^t\\ Q_t(x)=k}}
             \frac{3\mathbf1_{x\equiv2\bmod3}-1}{x},
 \qquad D_t=\sum_{k\ge 63t/100}[d_t(k)]_+ .                    \tag{7}
$$
Here $[b]_+=\max(b,0)$. Each row corresponds to exactly
$\binom tk$ binary words, each represented once. Indeed
if two integers first differ at bit i, their shortcut paths are
congruent in parity up to that date and then differ by an odd
integer, from the affine formula.

If any positive integer fails to reach 1, let M be the least.
We prove
$$
       \boxed{\displaystyle\liminf_{N\to\infty}
          \frac1N\sum_{t=0}^{N-1} D_t > \frac1{250M}.}          \tag{8}
$$
This includes both an escape and a cycle. In particular **a
subsequence of Cesàro means tending to zero would suffice**.
The missing estimate is precisely that upper. Under full
convergence $D_t\to0$ by §5.

## 2. Heat flow with an exact signed source

Set $m_t(k)=\sum_{x\le2^t, Q_t(x)=k}1/x$ on positive integers.
Pad by zero outside $0\le k\le t$. Let P send a unit mass
at k to half there and half at $k+1$. Then
$$
       m_{t+1}(k)=(P m_t)(k)+\tfrac12 d_t(k-1)
                       + f_{t+1}(k)+b_{t+1}(k),                 \tag{9}
$$
where the nonnegative remainders are
$$
\begin{aligned}
 f_{t+1}(k)&=\sum_{\substack{x\le2^{t+1},\ x\ {\rm odd}\\
                               Q_{t+1}(x)=k}}
                    (1/x-1/(x+1/3)),\\
 b_{t+1}(k)&=\sum_{\substack{2^t<y\le3\cdot2^t,\ y\equiv2\ (3)\\
                                    Q_t(y)=k-1}} 3/(2y).
\end{aligned}
$$
The even branch contributes exactly $m_t(k)/2$.
For the odd branch write $y=Tx$. The corrected weight
$1/(x+1/3)=3/(2y)$ is supported in residue 2. Splitting at
$2^t$ proves (9), including the upper endpoint since the last
possible y is $3\cdot2^t-1$.

Call position k at date i high when $k\ge .63 i$.
For the d term in (9) use the high test on its input $(t,k-1)$.
For each low term of d, f and b injected at date i, its position
is at most $.63 i+1$. Their absolute mass per date is $O(i+1)$.
Every target at date j in §3 is at least $\beta j$ for fixed
$\beta>.63$. From a low position a particle needs at least
$.63(j-i)+(\beta-.63)j-1$ gains in $j-i$ fair tosses.
Its probability is exponentially small in j by weighting by
$(4/3)^{\#\text{gains}}$ and §3. Summing over all $i\le j$
and then j costs a bounded amount. The initial mass has the
same bound.

The high part of b has summable mass. It uses two complete parity
periods with each weight at most $3/2^{t+1}$, and requires
at least $.63(t+1)-1$ odd inputs. The same exponential estimate
applies. For the high part of f, a fixed successful x eventually
has $Q_i(x)/i\to1/2$. By domination by $1/(3x^2)$ and §4,
$$
 \limsup_{i\to\infty}\|f_i^{\rm high}\|_1
    \le\sum_{x\ {\rm odd\ failure}}1/(3x^2)<.016/M.             \tag{10}
$$

## 3. Target dates and the cost of one source

Put $q_t=Q_t(M)$. All states are at least M. Multiplying
the gains gives $2^t\le(3+1/M)^{q_t}$. Since $M>2^{34}$
by §4, take $\beta=1/\log_2(3+2^{-34})>.63$.
With $a=4/7$, take the strict upper records of $q_t-at$,
starting with the initial value zero. Each increase of the
record is at most $1-a$. Hence by date N there are at least
$N(.63-a)/(1-a)$ positive record dates. At every such date
after $2^t\ge M$ we have $m_t(q_t)\ge1/M$.

One particle injected at any date and position contributes
less than $15/2$ in total expected visits to these specified
space-time points. Condition on its first hit. For a
later hit with j additional gains the elapsed time h satisfies
$j>ah$, and **there is at most one such future record for
each j**. Thus $h\le h_j=\lfloor(7j-1)/4\rfloor$, and
$\binom hj 2^{-h}$ is nondecreasing up to this bound by
the ratio of successive terms. Including the first hit costs at most
$$
          1+\sum_{j\ge1}2^{-h_j}\binom{h_j}j <15/2 .             \tag{11}
$$
The script sums through 1,000 and bounds the rest by the tail
of $.991^j$. With $z=4/3$, $((1+z)/2)^7<.991^7 z^4$,
so the binomial mass is at most $.991^{h_j}\le.991^j$.

Iterate (9), sum over these records and apply (10) and (11).
Discard negative high d terms. The bounded total from low
positions and the summable boundary contribute $o(N)$.
Dividing by N gives
$$
  \frac{.63-a}{(1-a)M}
     \le \frac{15}2\left(\frac{.016}M+
                \frac12\liminf_N\frac1N\sum_{t<N}D_t\right).
$$
This yields $1/(225M)$ as a lower bound for the means in the
limit inferior, proving (8).

## 4. The finite arithmetic

Run from this directory, with a C++17 compiler and Python 3.10+.

```sh
c++ -O3 -std=c++17 floor.cpp -o /tmp/collatz-gln-floor
/tmp/collatz-gln-floor
python3 -B check_binary.py
```

[floor.cpp](floor.cpp) proves a strict drop for every start
$2\le x\le 2^{34}$. Evens drop immediately. Put $B=2^{18}$.
For $x=Bq+r$ the first 18 steps use only r for the parity
word. Each prefix of length h therefore has exact form
$T^h(B+r)+(q-1)2^{18-h}3^{Q_h(r)}$. For $q\ge1$ a drop
at $q=1$ whose slope in q is at most B settles the entire
residue. The program retains 7,495 odd residues. It checks
491,184,825 larger starts in them individually as well as
the small odd starts below B. Blocks use the exact 18-step
affine rule with overflow checks and a guarded single-step
fallback. The largest number of blocks needed was 31. This
proves the stated floor by strong induction.

[check_binary.py](check_binary.py) verifies (11) and (10).
For the latter adapt [Average §1](../geometry/Average.md).
For an odd start, let $h=\min_{0\le j\le31}3^{Q_j}/2^j$.
On a failure the gain correction through 31 steps is at most
$C=1.0001$ by the floor, so $x\ge M/(Ch)$. For each parity
word with initial one, x runs through one residue modulo $2^{31}$.
The first possible term and an integral for the rest give
$$
   M\sum_{\text{failures in this word}}1/(3x^2)
        \le \tfrac13\left( (Ch)^2/2^{34}+Ch/2^{31}\right).
$$
The script counts words by the pair $(Q_j,h_j')$, where
$h_j'$ denotes the running minimum of the gain. Summing the
right hand sides gives less than .016.

## 5. The converse and a spectral reformulation

This section uses the written sum-norm progression estimate
[PR 237, local Progressions (1)][progressions], restricted to
modulus 3 and the odd count $Q_t$. For each A it gives
$$
 \sup_t\sum_k \left|\sum_{x>X,\ Q_t(x)=k}^{x\le2^t}
         \frac{3\mathbf1_{x\equiv2\bmod3}-1}{x}\right|
                           \ll_A(\log X)^{-A}.                   \tag{12}
$$
Indeed on any subinterval of $[U,2U)$ of length at least
$U^{1/2}$ the unweighted vector sum is
$O_A(U(\log U)^{-A-2})$ by that estimate, using the elementary
count of members of the progression. On shorter intervals use
the trivial bound. Use partial summation for $1/x$ and sum over
octaves. This fixes the convention for the last incomplete
octave too.

If all inputs succeed, below any fixed X eventually no term of
(7) is high. Applying (12) and then increasing X gives $D_t\to0$.
Thus, with this input, (7) tends to zero exactly under convergence.

The same argument shows that the vectors $d_t$ have uniformly
bounded 1-norms and, up to arbitrarily small 1-norm error,
are supported on at most a fixed number of coordinates, though
these coordinates can move. Consequently, under failure,
$$
 \liminf_N\frac1N\sum_{t<N}\sum_{k\ge .63 t}|d_t(k)|^2>0 .        \tag{13}
$$
Indeed truncate the launches at a fixed X making (12) smaller
than $1/(500M)$. On the at most X rows touched by those launches,
(8) leaves a positive mean of the 1-norm even for the original
d vector. Apply Cauchy–Schwarz twice. No numerical X is asserted.

For a complex number z of modulus one put
$$
           A_t(z)=\sum_{k=0}^t d_t(k)z^{k-\lfloor t/2\rfloor}.
$$
**Full Collatz is equivalent to convergence of $A_t(z)$ along
each parity of t for almost every z on the circle.** In that
case the convergence is uniform in z along each parity. Indeed
each fixed successful launch stabilizes in each parity and
(12) controls the tail. Conversely, almost everywhere convergence
implies convergence in square mean by uniform boundedness.
The Fourier coefficients of convergent sequences in square
mean have uniformly small squared tails. All the rows in (13)
have frequency at least $.13t$, giving a contradiction.

This turns the missing upper into ordinary boundary convergence
of explicit trigonometric polynomials. Weak convergence or control
of any fixed list of coefficients cannot replace this step.

[origins]: https://github.com/GettysburgResearch/collatz/blob/770dc7a3deeadf5bb3620dec50860d8a7e45462f/research/hankel-disagreement-20261221/ORIGINS.md
[pressure]: https://github.com/GettysburgResearch/collatz/blob/770dc7a3deeadf5bb3620dec50860d8a7e45462f/research/hankel-disagreement-20261221/PRESSURE.md
[trit]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TRIT.md
[progressions]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
