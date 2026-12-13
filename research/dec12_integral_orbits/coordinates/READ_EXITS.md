# More than boundedly many negative-cycle exits per logarithmic time

**Proposed written theorem, using the inputs below.** Write
$T(2v)=v$, $T(2v+1)=3v+2$. Let $x_0,\ldots,x_{N-1}$
be consecutive distinct positive shortcut states bounded by
$N^B$, for fixed $B\ge1$. Fix a nonempty binary word W and
$0<\eta<1$. Let $H_C(A)$ count odd departures at which W occurs
inside the ordinary printed digits at positions $[A,A+C]$.
Position zero is at the right, and the word reads high to low.
Use binary logs and $L=\log N$.

There are fixed $c_0>0$ and $C<\infty$, depending only on
$B,\eta,W$, with the following property. **For every** $K>0$,
for all sufficiently large N depending also on K, simultaneously
for all integers $0\le A\le (1-\eta)L$,
$$
 \boxed{\displaystyle
 H_C(A)\ \ge\ N\min\left(\frac{c_0}{1+A},
                        K\frac{\log^2(2+A)}{L}\right).}           \tag{1}
$$
Thus the constant in the second term can tend to infinity
arbitrarily slowly along a suitable choice of thresholds,
with **no change** to the first constant or the width.
For example this gives $H_C(A)L/(N\log^2(2+A))\to\infty$
uniformly over $A=o(L/\log^2 L)$ in the sequential sense.

This improves the bounded coefficient in [Height §5](../curves/HEIGHT.md).
The gain is ineffective. It does not give a positive proportion
at every moving position. The proof of the extra factor uses a
different issue from the number of crossings after an exit.
We show that the rate of **exits themselves**, per $\log N$
dates, must diverge for a fixed finite collection of negative
cycles in the missing-word regime.

## 1. Inputs and the order of quantifiers

For the preparatory estimates use the following proposed
written results of PR 234.

* [Resonance](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/bands/RESONANCE.md)
  gives the signed remainder and positive periodic mass.
* [Exit word](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/bands/EXIT_WORD.md)
  gives the displacement at an exit and the ensuing circle tests.
  We use the strengthened crossing count of Height.
* [One seed](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/intersection/ONE_SEED.md)
  and [Interior](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/bands/INTERIOR.md)
  handle bounded A and $A/L$ bounded below, as in Exit word.
* Our additional input is [Readings (5)](READINGS.md#3-examples-on-physical-paths),
  using the Subspace Theorem.

Suppose (1) fails. For each positive integer m take $c_0=1/m$
and $C=m$. There is a **fixed** $K_m\ge1$ admitting failures
at arbitrarily large N. Set
$$
           \lambda_m=1/(m(1+K_m)),\qquad n=\lfloor\lambda_m L\rfloor.
$$
Select one failure at each m so far out that $n\to\infty$,
$K_m/L\to0$ and
$$
                    \lambda_m(\log L)^2\to\infty .               \tag{2}
$$
Also require the first inequality of Readings (5), with error
at most $1/m$, on the length n parity blocks belonging to
the list of all words of period at most m. This list has
bounded size for fixed m. The theorem applies separately at
each fixed $\lambda_m$ and list bound, so no estimate uniform
in $\lambda$ is needed. Taking $N-1$ steps rather than N
does not affect this application. Equivalently, append the
actual next state, as all the departures remain distinct and
the height changes by at most a factor two.

We now have a sequence of unbounded widths with hit counts
$H=o(N/(1+A))$. The bounded-position and interior inputs,
applied on subsequences, give $A\to\infty$ and $A=o(L)$.

## 2. A fixed finite collection of cycles

Use Resonance §§1–3, with $R\to\infty$ slowly, $R=o(A)$,
and its fixed odd D. In its notation
$$
 b=A+2R-v_2(D_0)\sim A,\quad M=2^b,\quad
 D x_t=M V_t+r_t,\quad -M/2\le r_t<M/2 .
$$
Write $e_t=x_t\bmod2$, $\gamma=\log 3$, $c=\gamma-1$,
and use
$$
 \begin{split}
  2r_{t+1}&=3^{e_t}r_t+D e_t-M k_t,\\
  F(r)&=(3^{r\bmod2}r+D(r\bmod2))/2,\\
  \ell(r)&=\log\max(1,|r|),\\
  d_t&=\ell(r_{t+1})-\ell(r_t)+1-\gamma e_t .
 \end{split}
$$
The following are the needed consequences, after passing to
a subsequence.

1. There is a finite union of negative cycles of F on which
   at least $\theta N$ dates lie for some fixed $\theta>0$.
   For instance take any $0<\theta<\min(1,1/(cB))$ and apply
   the periodic mass proof in Resonance. We can decrease
   $\theta$ below this choice.
2. Each fixed integer outside cycles is visited on $o(N)$ dates
   by $r_t$, by the invariant finite-mass argument in Resonance §3.
3. On even steps $-d_t\le0$. The sum of $(-d_t)_+$ over odd
   crossings $k_t\ne0$ is $o(N)$ by Resonance §§1–2.
   On all other odd steps
   $-d_t=w(r_t)$, where
   $w(r)=\log(3\max(1,|r|)/(2\max(1,|F(r)|)))$ tends to
   zero as $|r|\to\infty$. It is nonpositive at positive r.

Enlarge the finite collection to $\mathcal P$ by including every
negative cycle meeting a fixed interval about zero outside which
$w(r)\le\theta/10$ for odd r. This is still a finite collection.
The three observations imply
$$
             \sum_{t:\ r_t\notin\mathcal P}(-d_t)_+
                                \le (\theta/10+o(1))N.           \tag{3}
$$
Indeed the finitely many remaining small negative states are
off cycles and the weight is bounded at each.

Let E count the exits from this enlarged collection. On it a
transition with $k_t\ne0$ jumps outside $\mathcal P$ for large
b, and a zero k follows its cycle. Every stay there lasts
$O_{B,D,\mathcal P}(L)$ dates. As in Exit word, on l consecutive
exact steps in the collection the positive integer $D x_t-r_t$
is divisible by $2^l$. Thus $E\gg N/L$.

By Exit word §§2–3 and Height §5 each exit with b further
dates forces $\gg_{D,\mathcal P,W}\log^2 b$ hits, counted
on disjoint half-length windows. The argument applies to the
enlarged collection since only finiteness and the positive drift
on each negative cycle are needed. There are at most b other
exits. Hence
$$
      \frac NL\ll E\ll \frac{H}{\log^2 b}+b
                              \ll K_m\frac NL+b .                \tag{4}
$$
All constants here are fixed on the subsequence. In particular
$nE/N\to0$ by the choice of $\lambda_m$. We also have $b=o(n)$.
Indeed the first two bounds of (4) give
$H\gg N\log^2 b/L$. Since $H=o(N/b)$,
$$
                          b\log^2 b=o(L).
$$
For $b\ge\sqrt L$ use (2) and $\log b\ge(\log L)/2$.
For smaller b use (2) directly.

## 3. Charging the ascent only on the unread blocks

Let j be a uniform complete n-block start, and let $P_j$ denote
the event that the parity word has period at most m. The chance
of a block touching both $\mathcal P$ and its complement is
$O(n(E+1)/N)=o(1)$, counting entrances as well as exits.
Blocks wholly in $\mathcal P$ have a fixed bounded period,
apart from boundary effects costing $o(1)$, so
$$
                           \Pr(P_j)\ge\theta-o(1).
$$
Use $D_j$ for the largest log multiplier over suffixes of
this block as in Readings. By our chosen threshold,
$$
                 \Pr(P_j)\le \mathbb E[1_{P_j^c}D_j/n]+1/m .       \tag{5}
$$
On every block $D_j\le cn$, so the mixed blocks cost $o(1)$.
On a block wholly outside $\mathcal P$, each suffix has log
multiplier at most
$$
                    b+\sum_{j\le t<j+n}(-d_t)_+
$$
by telescoping $\ell$. In the expectation only the terms
outside $\mathcal P$ are needed. Each is used by at most n
blocks. By (3) and $b=o(n)$ the right side of (5) is at most
$\theta/10+o(1)$. This is impossible, proving (1).

The same argument with any fixed bound on $E L/N$ and a small
fixed $\lambda$ proves that in the sequential regime of §2,
with $A\to\infty$, $A=o(L)$ and $H=o(N/(1+A))$, the enlarged
fixed collection satisfies $E L/N\to\infty$. No crossing
count is needed for that last assertion.
