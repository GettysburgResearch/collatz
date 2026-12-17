# How much of one prefix can agree with small rational trajectories?

**D1, PROPOSED written theorem.** Use the positive odd orbit
$2^{a_i}x_{i+1}=3x_i+1$, $A_n=\sum_{i<n}a_i$, $x_0=X$.
All logarithms are binary. Set $\gamma=\log 3$,
$\kappa=1-1/\gamma=0.369070\ldots$. No conjecture about Collatz
is assumed. The quantitative assertion uses the precise rational
effective Subspace Theorem input in §2. The one-interval bound
is elementary. Neither assertion is formalized here.

## 1. Sparse agreements, with arbitrary gaps

Fix $0<\delta<1$. For N large let
$$
 M=\left\lfloor\frac{\log\log N}{10\log\log\log N}\right\rfloor,
 \qquad H=N^{1-\delta},\qquad \log(X+2)\le H .
$$
Take at most M disjoint intervals of odd departures
$[u_j,v_j)\subseteq[0,N)$. They may be separated by arbitrary gaps.
Write $d_j=v_j-u_j$, $B_j=A_{v_j}-A_{u_j}$. For each interval
allow its own signed rational trajectory $p_i/q$,
with q positive odd and $p_i$ odd integers, such that

* $2^{a_i}p_{i+1}=3p_i+q$ for $u_j\le i<v_j$,
* $\max(q,|p_{u_j}|,|p_{v_j}|)\le 2^H$,
* $v_2(3p_{v_j}+q)\ne a_{v_j}$, putting $v_2(0)=+\infty$.

The last condition marks the **first disagreement** after the
matched interval. It is needed even when $v_j=N$. In particular
it excludes matching the trajectory with itself. The rational
trajectory only has to satisfy the stated finite rules. There is
no condition on intermediate heights.

For all sufficiently large N depending only on $\delta$,
$$
 \boxed{\quad
   \sum_j\big(B_j+(\gamma-1)d_j\big)
         \le (\gamma-1)N+\frac{N}{(\log N)^{1/10}} .
       \quad}                                                     \tag{1}
$$
Consequently $\sum_j d_j\le(\kappa+o(1))N$. In (1) one may
replace N on the right of the main term by the last selected
endpoint, retaining the same error. At a single interval, (1)
is just an endpoint divisibility estimate. It is the sum over
unrelated agreements that uses simultaneous approximation.

For example, the rational point $-1$ repeats under $a=1$. Thus
any M runs of ones ending at mismatches cover at most
$(\kappa+o(1))N$ dates. Even **arbitrary** disjoint subintervals
of runs of ones have this bound. For that last statement include
one interval per touched run, extend to its right end and clip at
N if necessary. At the single clipped end the binary order used
below is at least as large as required, and the difference from
$-1$ is nonzero. The proof works unchanged.

Here is a local consequence on a fixed launch. Every large
$[\lfloor N/2\rfloor,N)$ contains at least M departures with
$a_i>1$. Otherwise at most M runs of ones there would cover
$N/2-O(M)$ dates. The resulting lower bound by summing shells,
$\gg(\log N)\log\log N/\log\log\log N$, is weaker as a cumulative
count than [Weaver's Theorem 9][W]. That work treats a whole
description by periodic templates and already gives
$\gg\log N\log\log N$ for non-one steps on an escaping launch.
The point of (1) is a **local** estimate on selected intervals.
Uncovered departures cost nothing, the controls need not be
periodic, and the number of permitted agreements grows at every
sufficiently large scale. Compare also [High pieces][P] and the
separate [dictionary proof][S] for factor complexity.

## 2. Arithmetic input

Use $S=\{\infty,2,3\}$, $|p|_p=p^{-1}$, and let $h(Y)$ be the
binary log of the maximum coordinate in absolute value after
scaling a rational vector to primitive integers. For $r\ge2$,
take at most $2r$ rational linear forms and select a basis at
each place in S. Let $H_L$ be the largest $h(1,L)$ for a
coefficient row L. The input is that if $Y\ne0$ is integral
outside S, $b\ge1$ integral and
$$
 P=\prod_{w\in S}\prod_{i=1}^r|L_{wi}(Y)|_w\le 2^{-h(Y)/b},
 \qquad h(Y)>{\cal B}(6+H_L),
$$
where
$$
 {\cal B}=2^{(16(3r+1))^{3r+70}2^7 b^6(\lfloor\log(2b)\rfloor+1)^7},
$$
there is a nonzero integer row e with
$$
                eY=0,\qquad \log\|e\|_\infty
                    \le 4^r(r+1)^2(2+H_L).
$$
This is exactly the specialization of [EffectiveSubspace][E]
given in [Simplex §1][S]. The normalized product in that input
is at most $P2^{-rh(Y)}$ by integrality outside S. We treat the
statement as an external hypothesis and have not checked the
external proof project.

## 3. An integer vector from separated intervals

Let $s_i=2^{A_i}3^{-i}$ and $Z_i=s_i x_i$.
Then $Z_{i+1}-Z_i=s_i/3$, $s_i/s_{i+1}\le3/2$, and
$x_i+1\le (3/2)^i(X+1)$. In terms of the prefix offset
$C_i=2^{A_i}x_i-3^iX$, $Z_i=X+C_i/3^i$.

For each agreement use its unreduced denominator $q_j$ and put
$$
 Y_j=s_{u_j}(q_jx_{u_j}-p_{u_j})
      =s_{v_j}(q_jx_{v_j}-p_{v_j}).
$$
The two expressions are identical by subtraction of the
recurrences. Every coordinate is integral outside three, and
$$
    |Y_j|_3\le3^{u_j},\qquad
    A_{v_j}+1\le v_2(Y_j)\le A_{v_j+1}.                          \tag{2}
$$
Indeed $3(q_jx_{v_j}-p_{v_j})$ is the difference of
$q_j(3x_{v_j}+1)$ and $3p_{v_j}+q_j$, with distinct two-orders,
the first exactly $a_{v_j}$. Thus $Y_j\ne0$.

Order the selected intervals from left to right, and put
$g_j=u_j-v_{j-1}$ for $j>1$. At two and three take coordinate
forms. At infinity take the first coordinate and the rows
$q_{j-1}Y_j-q_jY_{j-1}$ for $j>1$. This is an invertible
triangular system. For $Q=2^H$,
$$
 \begin{aligned}
 |Y_1| &\le Q(X+1)(3/2)^{u_1}s_{u_1},\\
 |q_{j-1}Y_j-q_jY_{j-1}|
     &\le Q^2\left(s_{u_j}+s_{v_{j-1}}+
                      \tfrac13\sum_{v_{j-1}\le i<u_j}s_i\right)
       \le 2Q^2(3/2)^{g_j}s_{u_j}.
 \end{aligned}
$$
The last inequality uses the geometric majorant
$s_i\le(3/2)^{u_j-i}s_{u_j}$.
Combining with (2), for r retained intervals,
$$
 \log P\le \log(X+1)+r(2H+1)
     +(\gamma-1)v_r
       -\sum_{j=1}^r \big(B_j+(\gamma-1)d_j\big).                \tag{3}
$$
Use $\log0=-\infty$. This estimate charges no prime factors of
any intermediate state or offset.

## 4. Deleting small intervals and applying the input

For a single interval the product formula gives $P\ge1$, since
$Y_1$ is nonzero and integral outside S. For the general proof
**discard intervals of small clock**, those with
$B_j\le N^{1-\delta/2}$. Their total charge is at most
$\gamma M N^{1-\delta/2}=o(N/(\log N)^{1/10})$.
To control separation one must also address a possible large
first exponent of a surviving interval when $u_j=v_{j-1}$.
In that case (2) by itself only gives separation at least
$B_j-a_{u_j}+1$.

In fact the agreement hypothesis bounds the first exponent even
without an intermediate height bound. Since $p_{u_j+1}$ is a
nonzero integer, $2^{a_{u_j}}\le 3|p_{u_j}|+q_j\le 4Q$.
It follows that successive retained two-orders differ by at least
$N^{1-\delta/2}-H-2$. This also covers the clipped final run
of ones, where only the lower bound at the last coordinate is
used.

If (1) fails, (3) on the retained intervals now gives
$\log P\le-N/(2(\log N)^{1/10})$. At least two intervals
remain by the product formula. The log height satisfies
$$
      \tfrac12 N^{1-\delta/2}\le h(Y)\le 6N
$$
for large N. The lower bound follows from the difference of
two-orders of two coordinates. For the upper bound multiply by
$3^N$ and use $A_N\le 2N+\log X$ (iterate $3x+1\le4x$),
$|Y_j|\le Qs_{u_j}(x_{u_j}+1)$ and $x_{u_j}+1\le(3/2)^N(X+1)$.

Apply §2 with $b=\lceil 12(\log N)^{1/10}\rceil$.
Since $r\le M$ and $H_L\le H$,
$$
  \log\log {\cal B}
   \le (3/10+6/10+o(1))\log\log N,
  \qquad {\cal B}=N^{o(1)}.
$$
Both size conditions hold. The resulting relation has log
coefficient bound $N^{1-\delta+o(1)}$, strictly below the
separation in two-orders. In any nonzero relation the first
nonzero term therefore has strictly smallest two-order.
Its sum cannot vanish. This proves (1).

For fixed r, fixed choices of denominators and $H=o(N)$,
the corresponding $o(N)$ remainder also follows from the
classical finite-place Subspace Theorem. In a violating sequence
discard intervals of clock $o(N)$ after taking limits of $B_j/N$.
The remaining two-orders are separated by positive multiples of N.
A fixed proper rational subspace on a subsequence is then impossible
by the same least-order argument. This version uses neither the
effective bound nor its growing dimension.

## 5. Limit and next question

On an escaping trajectory there are many ones, since distinct
positive states imply
$\sum_{i<N}\log(1+1/(3x_i))=O(\log(2N))$
and hence $A_N\le\gamma N+O_X(\log(2N))$. This only gives
a lower bound on the total length of **all** one-runs.
Their number can far exceed M. It supplies no contradiction
with (1). A low-cost arithmetic description of a large enough
fraction of the clock on every putative escape is open.
In particular (3) controls translated states. It does not force
a multiplicative relation among the original $C_i$.

[Finite checks](check_shadows.py) verify the local inequalities
and the treatment of signed endpoints. They do not test the
external input or the asymptotic conclusion.

[E]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean
[S]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/words/SIMPLEX.md
[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/HIGH_PIECES.md
[W]: https://rstation.ai/problems/collatz/papers/15/v2
