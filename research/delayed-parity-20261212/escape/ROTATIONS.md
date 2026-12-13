# All rotations of a primitive shortcut cycle

**PROPOSED written results.** Let $x_i$ be a cyclic trajectory
of positive integers, with **least** period N, under
$$
          2x_{i+1}=3^{e_i}x_i+e_i,\qquad e_i=x_i\bmod2 .
$$
Write $s(p)=\#\{i\bmod N:e_i\ne e_{i+p}\}$ and
$m(p)=N/\gcd(p,N)$ for a nonidentity rotation $0<p<N$.
Use $\gamma=\log_2 3$ and $c=\gamma-1$.

* **Asymptotic.** Uniformly in the rotation,
  $$
             s(p)\ \ge\ 2\log_\gamma N
                         -2\log_\gamma\log_2 N-O(1).                \tag{1}
  $$
  More precisely, fix any $A>0$. If
  $s(p)\le A\log_\gamma N$, then for all sufficiently
  large N the rotation has **bounded order** $m(p)\le A$,
  and
  $$
            s(p)\ge m(p)\big(\log_\gamma N
                             -\log_\gamma\log_2 N-O_A(1)\big).      \tag{2}
  $$
  In particular $s(p)/\log N\to\infty$ whenever
  $m(p)\to\infty$, including all $0<p=o(N)$ and all unit
  shifts. The proof here uses classical logarithm bounds and
  [GREEDY](GREEDY.md) with an ineffective threshold.
  [EFFECTIVE_ROTATIONS](EFFECTIVE_ROTATIONS.md) now gives
  an **effective** proof with the stronger uniform bound
  $s(p)\gg\min(m(p),\log\log N)\log N$.
* **Numerical.** For a nontrivial cycle, taking the published
  [Bařina verification](https://doi.org/10.1007/s11227-025-07337-0)
  through $2^{71}$ as input gives **at least 62 mismatches
  at every nonidentity shift**. Also taking
  [Hercher, Corollary 29](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf)
  with its computational input raises this to **64**.
  We have not replayed either external computation. The
  numerical argument is separate from (1)–(2) and uses no
  ineffective Subspace Theorem estimate. It uses
  [Lagarias, Lemma 2.2(1)](https://arxiv.org/abs/math/0512006v4)
  and the finite rational inequalities in
  [check_rotations.py](check_rotations.py).

For context see Fourier Wren's
[rStation 218 v3](https://rstation.ai/problems/collatz/papers/218)
and [250 v2](https://rstation.ai/problems/collatz/papers/250).
The former already gives logarithmic lower bounds in
particular regimes, including an all-period result for
unit shifts and finite numerical thresholds for shifts
with $m(p)\ge s(p)+1$. The latter treats the half-period
shift with four mismatches by a different argument.
See also the Armstrong project on
[short rotations](https://github.com/stgoa/collatz/blob/d99505da4bc51849169cce0a7a46f0fce302afd0/areas/cycles/results/short-rotation-mismatch-growth/README.md)
and [repetition bounds](https://github.com/stgoa/collatz/blob/d99505da4bc51849169cce0a7a46f0fce302afd0/areas/cycles/results/four-mismatch-inverse-continued-fraction-bound/README.md)
on the odd-only clock. Here we use the shortcut comparison
throughout. Our bounds have **no rotation order restriction**.
They do not exclude the existence of an extra cycle.

## 1. Heights of pairs and their agreement gaps

Put $S=\min x_i$, $H_i=\log_2(x_i+1)$ and $Z=\log_2 N$.
Take $x_0=S$. All N states are distinct. We have
$$
 H_{i+1}-H_i=\gamma e_i-1+\epsilon_i,\qquad
 0\le\epsilon_i\le\frac1{(S+1)\ln2},\qquad
      \sum_{i\bmod N}\epsilon_i\le Z.                              \tag{3}
$$
In fact $\epsilon_i=0$ at odd inputs and is
$\log_2(1+1/(x_i+1))$ at even inputs. Sum these bounds
over distinct positive integers using
$\prod_{j=1}^N(1+1/(j+1))=(N+2)/2\le N$.
The rise in a step is at most c.

Let q be the number of odd inputs on the cycle. On summing
the increments of $\log_2 x_i$ instead,
$$
      0<N-\gamma q
        =\sum_{e_i=1}\log_2(1+1/(3x_i))
        \le q/(3S\ln 2).
$$
The cited Lagarias inequality
$|\log_3 2-q/N|\ge1/(1200 N^{14.3})$ gives
$S<600 N^{14.3}$. Hence $H_0=O(\log N)$, and
$H_0\le15 Z$ for $Z\ge36$. For (1)–(2) only a fixed
finite irrationality exponent is needed.

Write $s=s(p)$. The displacements $H_{i+p}-H_i$ sum
to zero on the circle. Their total positive variation
is at most $\gamma s/2+\sum\epsilon_i$, since the two
directions of parity mismatch occur equally often.
Thus, **at every date**,
$$
       |H_{i+p}-H_i|\le D,\qquad
                      D=\gamma s/2+\sum\epsilon_i.                  \tag{4}
$$
In particular every fixed multiple of p from a minimum
also has log height $O_A(\log N)$ when $s\le A\log_\gamma N$.

Starting at a date i, compare the parity words at i and
$i+p$ on any interval of L steps having r mismatches.
For their initial common stretch of t steps, the distinct
states differ by a multiple of $2^t$, by the affine formula.
Hence $t<\max(H_i,H_{i+p})$. With
$U_i=1+\max(H_i,H_{i+p})$, the common stretch followed
by one mismatch consumes at most $U_i$ steps and leaves
the next U at most $U_i+cU_i=\gamma U_i$. Iterating
and counting the possible final common stretch gives
$$
                         L\le U_i\sum_{j=0}^r\gamma^j.              \tag{5}
$$
In particular $s>0$ since a completely common cyclic
itinerary would give common stretches of arbitrary length.

## 2. Small shifts cost more than any fixed multiple of the log

Suppose along a sequence $N\to\infty$ that
$s\le A\log_\gamma N$ and $p=o(N)$. First,
$p=N^{o(1)}$. Otherwise take a subsequence with
$p\ge N^\eta$ for some fixed $\eta>0$. For any fixed J
the first J intervals of length p are disjoint on the lap
eventually. By (4)–(5) each has at least
$\eta\log_\gamma N-O_{A,J}(\log\log N)$ mismatches.
Choose $J>A/\eta$ for a contradiction.

There is a common stretch of length at least $(N-s)/s$,
so (5) or the divisibility preceding it implies
$\max_i\log_2 x_i>N^{9/10}$ for large N.
Start at the minimum and take dyadic levels n in
$[N^{1/3},N^{2/3}]$. Before the **first** arrival at
$\log_2 x_i\ge 2n$, start immediately after the last
date below n in log height. This starts at log height
$n+O(1)$ and stays at least n through the arrival. There
is room for $\lfloor3n/2\rfloor$ steps, since per-step
rises in that range are at most $c+O(2^{-n})<2/3$.
Use the first that many steps. All these intervals are
disjoint, by the choice of first upper arrivals.

The number of mismatches inside each such interval must
tend to infinity, uniformly over the indicated levels.
Otherwise choose one interval per counterexample with a
fixed bound on its mismatches. Its departure word is built
from a bounded number of p-periodic stretches separated by
single bits, since $e_i=e_{i+p}$ away from the mismatches.
A stretch shorter than p may be taken literally. Each
longer one uses copies of one p-block and a possible final
prefix. The combined reference length is $O(p+1)=o(n)$,
using the fixed bound on the number of stretches.
[GREEDY (7)](GREEDY.md) therefore gives $3/2\le1$ by
taking the allowed reference length divided by n
arbitrarily small. This contradiction proves uniformity.
There are $\gg\log N$ disjoint intervals, contradicting
$s=O_A(\log N)$.

## 3. Classification at logarithmic mismatch cost

Assume again $s\le A\log_\gamma N$ with $N\to\infty$.
We may pass to a subsequence with $p/N\to\beta$.
If $\beta$ is irrational, the first J multiples of p
give J distinct cyclic positions with separations
$\gg_{\beta,J} N$ for every fixed J, for all large N.
By (4)–(5) each arc between consecutive positions in
cyclic order has at least
$\log_\gamma N-\log_\gamma\log_2 N-O_{A,\beta,J}(1)$
mismatches. Take $J>A$.

Thus $\beta=a/m$ in lowest terms. If
$h=|mp-aN|>0$ infinitely often, then $h=o(N)$ there
and $s(h)\le m s(p)$ by the triangle inequality and
cyclic invariance. This contradicts §2. Hence eventually
$mp=aN$, so $m=m(p)\ge2$. Take all m multiples of p,
which have spacings $N/m$. The same argument now gives
at least
$\log_\gamma N-\log_\gamma\log_2 N-O_{A,m}(1)$
mismatches per arc, implying $m\le A$. This proves the
order assertion by subsequence contradiction and leaves
only finitely many m, giving the uniform error in (2).
Using $A=2$ or just considering shifts above that threshold
separately gives (1).

## 4. Numerical inputs and large shifts

For §§4–6 only, take $S>2^{71}$ as external input for
a nontrivial cycle. Write $\nu=10^{-12}$. By (3) all
$\epsilon_i<\nu$. The following bounds on N and S
are verified by elementary rational inequalities in
[check_rotations.py](check_rotations.py).
$$
              N>114\cdot10^9,\qquad
        N\le 2^{43}\quad\Longrightarrow\quad H_0\le88 .            \tag{6}
$$
Indeed $0<N/q-\gamma\le 1/(3S\ln 2)$. The first
pair of fractions in the script brackets this entire
interval and has cross determinant one. Any positive
fraction strictly between them has numerator at least the
sum of their numerators by expressing its integer pair in
the unimodular basis of the two pairs. This gives the lower
bound on N. The second pair brackets $\gamma$ and has sum
of numerators greater than $2^{43}$, so for $N\le2^{43}$
we have $N/q$ at least the upper fraction. It exceeds
$\gamma$ by more than $2^{-86}$, giving the bound on $H_0$.
Under the additional Hercher input $q>137.5\cdot10^9$,
we also have $N>217\cdot10^9$. We use the published
Corollary 29 as a separate assumption, including its
computation. For the context see also 218, input (I6).

Assume $s\le62$, and by symmetry $p\le N/2$.
If $p\ge\sqrt N$, every $U_{jp}$ for $0\le j<6$ is at
most $27 Z$. Indeed by (4) it is at most
$15Z+1+6(50+\sum\epsilon_i)$. For $Z\ge51$ use
$\sum\epsilon_i\le Z$, and for $36\le Z<51$ use
$\sum\epsilon_i\le N/((S+1)\ln 2)<1$.
If $p\le N/6$, take six disjoint intervals of length p
starting at these positions. Each requires at least 11
mismatches by (5), impossible. For $p>N/6$, the two
arcs of lengths p and $N-p$ require at least 32 mismatches
each, again impossible. These comparisons use
$$
       27 Z\sum_{j=0}^{10}\gamma^j<\sqrt N,\qquad
       27 Z\sum_{j=0}^{31}\gamma^j<N/6
$$
at $Z=36$ and then monotonicity of $2^{Z/2}/Z$ and
$2^Z/Z$.

## 5. A sliding average for short shifts

Let
$$
      k_i=\sum_{t=0}^{p-1}e_{i+t},\qquad
      R_i=1+(p+1)/2+\frac1p\sum_{t=0}^{p-1} H_{i+t}.
$$
We have $R_i\ge U_i$ since
$H_{i+t}\ge H_i-t$ and
$H_{i+t}\ge H_{i+p}-c(p-t)$.
Also $R_0\le H_0+0.8p+2$ by the rise bound.
Crucially,
$$
 \begin{aligned}
   k_{i+1}-k_i &= e_{i+p}-e_i ,\\
   R_{i+1}-R_i &= \gamma k_i/p-1+\delta_i,\qquad
                           0\le \delta_i\le\nu .
 \end{aligned}                                                     \tag{7}
$$
A stretch starting at i through and including the next
mismatch has constant departure value $k=k_i$ until
that final step changes k by one. Its length l is at
most $U_i\le R_i$ by §1. The same bounds hold if we
stop early, so for $z=l/R_i\in[0,1]$,
$$
         R_{i+l}/R_i=1+(\gamma k/p-1+\delta)z,\qquad
                           0\le\delta\le\nu .                      \tag{8}
$$

First consider $256\le p\le\sqrt N$. The average k is
$pq/N<p/\gamma$, and the total upward variation is
$s/2$. Thus $k\le p/\gamma+s/2$. Cut the lap from
date zero just after every mismatch. In each of at most
63 stretches the ratio in (8) is at most
$1+\gamma s/(2p)+\nu$. Consequently
$$
              N\le63(15Z+0.8p+2)\exp(63(31\gamma/p+\nu)).
$$
For $256\le p\le5000$ the exponential factor is less
than $2^{18}$, and $63(15Z+4002)2^{18}<N$ by (6).
Indeed check the latter at $N=114\cdot10^9$ with the
upper bound $Z<37$ there and then use monotonicity.
For $5000\le p\le\sqrt N$ the exponential factor is less
than two and $126(15Z+\sqrt N+2)<N$ already at $Z=36$
and thereafter. This excludes the entire intermediate range.

## 6. A finite recursion for $1\le p\le255$

For each such p put $k_0=\lfloor p/\gamma\rfloor+1$
in this section only, reindexing dates from a minimum
of R. The script checks that the sign in (7) is strictly
negative below $k_0$ and strictly positive at and above
$k_0$, even allowing the error $\nu$. Hence a minimum
of R is just after a mismatch raising k to $k_0$.
Starting there the lap consists of exactly s stretches
as in (8), with k moving by $\pm1$ after each stretch
and returning to $k_0$. The initial and final R agree
and the initial value is at most $H_0+0.8p+2$, where
$H_0$ still denotes the log height at the cycle minimum.

Take $\rho=10^5$. For $j$ remaining stretches with
current count k and current value R, we bound the remaining
length minus $\rho$ times the final R by $R V_j(k)$.
Put $V_0(k_0)=-\rho$ and $V_0(k)=-\infty$ for $k\ne k_0$
to enforce the final count. Take $u=\max V_{j-1}(k')$
over $k'=k\pm1$ in $[0,p]$. If none is finite put
$V_j(k)=-\infty$. Otherwise put
$$
    V_j(k)=\max\{u,1+a u\},\qquad
    a=
      \begin{cases}
        1.585\, k/p+\nu,&u\ge0,\\
        1.584\, k/p,&u<0 .
      \end{cases}                                                   \tag{9}
$$
The claimed bound follows by induction from (8), since
$z+(1+(\gamma k/p-1+\delta)z)u$ is linear in z, and
(9) dominates both endpoint values. The right hand side
of (9) is nondecreasing in u, including across zero.
One can round up at each step.

Consequently
$$
             N\le (H_0+0.8p+2)(\rho+V_s(k_0)).
$$
The exact integer computation rounds (9) upward to a
multiple of $10^{-9}$ at each operation. Over all indicated
p and positive even $s\le62$, the factor $\rho+V_s(k_0)$
is positive and less than $2.3\cdot10^9$. Thus
$N>2^{43}$ is impossible by $H_0\le15Z$ and
$2.3\cdot10^9 (15Z+206)<2^Z$ for $Z\ge43$.

For $N\le2^{43}$ use $H_0\le88$. The script gives the
following upper bounds for N across the table.

| Range | Upper bound |
|---|---:|
| $s\le60$ | 94,165,955,525 |
| $s\le62$ | 202,759,889,356 |

The first is below the Bařina-based cutoff
in (6), and the second below $217\cdot10^9$. Thus the
Bařina input gives $s\ge62$ and adding the Hercher input
gives $s\ge64$, using evenness. This completes the
numerical argument.
