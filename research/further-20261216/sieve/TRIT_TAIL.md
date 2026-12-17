# Simultaneous high-density suffixes in a critical trit sample

**PROPOSED written theorem.** This strengthens the single
prime-square test of [Nine](NINE.md) using only its two main
inputs. We use the same shortcut, starting intervals $[N,4N)$
and dates $n$ of (2) there. The observations here are residues
of the one integer $T^nX$. There is no need to know an orbit
label or the time of its first arrival to form the test.

## 1. Nested sets

Set $\rho=5/8$. For each $k\ge2$ take all nonempty bit strings
$w$ that start with a one, contain exactly $k$ ones, and satisfy
$$
        \#\{\text{ones in the last }j\text{ bits of }w\}
                       \ \ge\ \rho j\qquad(1\le j\le |w|).
$$
For each such $w$, start at zero and for its successive bits $b$
apply the **formal** affine maps $z\mapsto(3^b z+b)/2$ modulo
$3^k$. Call the set of resulting residues $P_k$. The same residue
would arise from any initial state since the final affine slope
is zero modulo $3^k$.

These are nested in the sense that $P_{k+1}\bmod3^k\subseteq P_k$.
Indeed keep only the suffix starting at the $k$-th last one.
The final two bits must both be ones, so every element is
$8\bmod9$, and $P_2=\{8\bmod9\}$. Also
$$
      |P_k|\le\sum_{l=k}^{\lfloor k/\rho\rfloor}\binom{l-1}{k-1}
            =\binom{\lfloor8k/5\rfloor}{k}
            \le 3^k e^{-\beta k}                                \tag{1}
$$
for a fixed $\beta>0$. For example take
$\beta=\log3-(8/5)\log(8/5)+(3/5)\log(3/5)$, which is positive
by $3^5 5^5 3^3>8^8$. The binomial bound follows by testing
the appropriate term of the binomial distribution with parameter
$5/8$.

**Critical test.** For every integer sequence $k_N\to\infty$
with $k_N\le \sqrt{\log N}/1000$ for large $N$,
$$
 \boxed{\quad
  \text{all positive orbits reach one}
   \quad\Longleftrightarrow\quad
     \liminf_{N\to\infty}
          \Pr\{T^n X\bmod 3^{k_N}\in P_{k_N}\}=0 .
   \quad}                                                        \tag{2}
$$
In fact convergence gives a limit of zero for **any** $k_N\to\infty$.
If $y$ is the least failure, a fraction $\gg_\lambda 1/y$
of the starts satisfy **all** the tests for
$2\le k\le\sqrt{\log N}/1000$ simultaneously, once $N$ is
sufficiently large. Thus excluding escape and nontrivial cycles
requires only a qualitative estimate on one sequence of small
sets. We do not have this estimate.

## 2. Fair mass at the upper trit levels

Let $\pi_{3^k}$ be the stationary residue law of [Nine §1](NINE.md).
For any sets of at most $3^k e^{-\beta k}$ trits modulo $3^k$
their $\pi_{3^k}$-mass is $O_\beta(e^{-c_\beta k})$. Here is an
elementary argument to specify the strength needed.

Read the last $k$ ones in reverse order along the independent
fair bits and let $G_i$ count the distance to the next such one
in this reading, including that bit. Their probabilities are
$\Pr(G_i=g)=2^{-g}$ for $g\ge1$, independently. Put
$$
         S_i=G_1+\cdots+G_i,\qquad
         Z_k=\sum_{i=1}^k3^{i-1}2^{-S_i}.
$$
The residue $Z_k\bmod3^k$ has law $\pi_{3^k}$, since earlier
steps no longer affect the result. Its real value obeys
$\mathbb E\sqrt{Z_k}=O(1)$ uniformly. Indeed group by the first
gap, use $Z_k=2^{-G_1}(1+3 Z'_{k-1})$ and the subadditivity
of the square root. The multiplier on the previous moment is
$\sqrt3/(2^{3/2}-1)<1$.

Except at exponentially small cost we have
$Z_k\le e^{\beta k/2}$ and $7k/4\le S_k\le3k$, by Markov's
inequality and the exponential tails of sums of these independent
gaps (apply their moment generating function near zero). At fixed
$S_k=t$, different words have different numerators $2^t Z_k$.
To see this, the least differing binary position in the two sums
has odd coefficient on one side and zero on the other, after
canceling the common lower terms. In one residue the real values
are therefore separated by at least $3^k/2^t$. Each word has
mass $2^{-t}$. The truncated mass in any residue at this clock
is at most $2^{-t}+e^{\beta k/2}3^{-k}$. Sum over the indicated
clocks and the allowed residues. As $7\log2/4>\log3$ this gives
the stated exponential bound.

Under universal convergence apply [Nine §1](NINE.md) first at
any fixed level $k$, where $P_k$ excludes 1 and 2. The limiting
probability is $\alpha_\lambda\pi_{3^k}(P_k)$. By nesting,
the upper limit for any $k_N\to\infty$ is no larger than this
quantity. Send $k$ to infinity.

## 3. A common positive population under a failure

Use the target $v$ of [Nine §2](NINE.md), so $y\le v\le2y$ and
all future values are at least $y$. It suffices to check through
$100$ directly for the lower bound $y>100$. For example for
each $2\le x\le100$ the shortcut descends below $x$ within
$200$ steps. Thus
$$
           Q_s(v)\ge\frac{s\log2-\log2}{\log(3+1/y)}
                     \ge\frac{627}{1000}s-1.                    \tag{3}
$$
The numerical comparison here also follows by raising
$301/100$ to the power $627$ and comparing with $2^{1000}$.

Let $R=\lfloor\sqrt{\log N}\rfloor$. Count dates $1\le s\le R$
with $Q_s(v)-\rho s$ strictly greater than every previous value
including at zero. The running maximum rises only on these dates
and increases by at most $1-\rho=3/8$ each time. Hence there
are at least $(8/3)(2R/1000-1)$ such dates. Discard the first
$\lceil2\sqrt{\log N}/1000\rceil$ dates in chronological time.
We retain $\gg\sqrt{\log N}$ of the records. At each retained
date every suffix has odd density at least $\rho$ and there are
more than $\sqrt{\log N}/1000$ ones in the observed prefix.
Thus $T^s v$ passes all the stated tests.

For every one of these $s$, [Nine §2](NINE.md) supplies
$\gg_\lambda N/(y\sqrt{\log N})$ starts first reaching $v$
from above at time $n-s$, disjoint across all the selected $s$.
This proves the lower bound and hence (2). The same argument
works after the early prescriptions and date adjustment of
[Nine §3](NINE.md), since the comparison there retains the
entire actual terminal integer.

## 4. Why nesting matters

The lower bounds just obtained do not add over the successive
levels. The same physical starts supply the excess at all those
levels. At a single date an ordinary positive launch gives one
nested chain of terminal residues. Showing that this chain
typically leaves the small sets, even very slowly in the
precision, is the missing step of (2).

## 5. Finite checks

[Replay.lean](Replay.lean) checks the integer gain bound, the
numerical margin in (3), the count of strict records after discarding
an initial interval, the suffix implication and the forced residue
modulo nine. It also checks the accumulation of disjoint first
arrivals to provide starts marked by that residue, and the balance
of the six stationary weights. The limiting laws and analytical
inputs remain written arguments.

[trit_check.py](trit_check.py) tests the finite base through $100$,
the stationary transitions, the record inequalities and the nesting
of the enumerated sets through $k=12$. It also computes sample counts
of the events using actual shortcuts. Run it in this directory
with `python3 -B trit_check.py`. For instance at $N=65536$ it
finds $n_N=77$ and among $196608$ starts respectively
$35854,25211,18327,12798$ successes at levels $2,4,8,12$.
These fixed-level counts do not estimate a limiting excess.
