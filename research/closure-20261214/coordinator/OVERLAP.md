# Two endpoint laws agree for a geometric time. A third bit separates the components.

**Proposed written result, using the research inputs below.** Independently condition two fair affine words at the **same positive integer**, one using the real endpoint and one using the ternary endpoint. Average over integers with weight the product of their endpoint densities. Their common prefix has the exact geometric law of two unconditioned tapes. This holds even after restricting the integer to any one component. However, compare just **one bit** to a third independent ternary-conditioned word as in §1. Its limiting mismatch probability is $1/8$ on the standard basin, below $1/600$ on every other cyclic component, and zero on every escaping component. The lower bound $1/8$ for the unrestricted limit remains **open**.

We use the conventions of [FIBRES](FIBRES.md) and [TRIT_FIBRES](TRIT_FIBRES.md), but do not require their information threshold theorems. The inputs are [PR 229, DENSITY (1)][d], [PR 231, TERNARY_TRACE (4), (5), (7), (11)–(13)][h] and simple-path packing in [PR 231, RECORD_CONES §1][r], with their stated dependencies.

[d]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[h]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[r]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

## 1. The experiment

Write $U=\{1,2,4,5,\dots\}$ for the positive integers prime to three, $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. Use the pointwise versions f of the real density and H of the ternary density from [DENSITY][d] and [TERNARY_TRACE][h]. Put
$$
                  W(y)=f(y)H(y),\qquad S=\sum_{y\in U}W(y).
$$
We show in §2 that $0<S<\infty$. Draw Y with probabilities $W(y)/S$. At Y draw **three** independent bit tapes $R,Z,Z'$ with the following cylinder probabilities. For $w=e_1\dots e_t$, write $q=\sum e_i$ and
$$
 F_{e_1}\circ\cdots\circ F_{e_t}(x)=B_w+A_w x,\quad
 F_e(x)=(3^e x+e)/2,\quad A_w=3^q/2^t,\quad x_w=(y-B_w)/A_w.
$$
For R use $r_y(w)=3^{-q}f(x_w)/f(y)$, with f extended by zero to nonpositive reals. For Z and its copy use $z_y(w)=A_w H(x_w)/H(y)$ when $x_w\in U$, zero otherwise. Legality at a positive ordinary y always gives a positive ordinary predecessor, and a multiple of three has zero H. The density equations give consistent probability laws.

Write $E_t$ for agreement of R and Z through bit t, including $E_0$ as the certain event. Then
$$
 \Pr(E_t)=2^{-t},\qquad
 b_t=\Pr(Z'_1\ne Z_1\mid E_t),\qquad
 b=\lim_{n\to\infty}\frac1n\sum_{t=1}^n b_t.                       \tag{1}
$$
The limit exists. If $p_F$ is the initial probability that Y fails to reach 1,
$$
        (1/8-1/600)\,p_F\ \le\ 1/8-b\ \le\ p_F/8 .                  \tag{2}
$$
In particular Collatz is equivalent to $b\ge1/8$. Every failure has a forward iterate in U, so $p_F$ detects individual components. It is a probability under W, different from natural density.

An alternate experiment compares **one fresh bit** against $Z_J$ at a uniformly random index $1\le J\le n$ after conditioning on $E_n$. This gives the mean of the first n values of $b_t$ exactly. Indeed after any number of agreements the unused tails of R and Z restart as in §3. For the third tape in this alternate experiment one must also restart its law at the common residual integer at the chosen index, as specified precisely in §3. An unconditioned third tape from the original target need not have this property.

## 2. Summability at the diagonal

By the last-minimum expansion [TERNARY_TRACE][h],
$$
 H(y)=\sum_{u\in U}\Lambda(u)
      \sum_{\substack{t\ge0:\ T^tu=y\\
               35 Q_i(u)\ge22i\ (0\le i\le t)}}3^{Q_t(u)}2^{-t},    \tag{3}
$$
where $Q_i$ counts odd departures, and $\Lambda$ is bounded above and below by positive constants on U. For fixed u put $y_t=T^t u$ and
$$
 c_t=3^{Q_t}2^{-t}u/y_t
     =\prod_{i<t,\ y_i\ \mathrm{odd}}\frac{3y_i}{3y_i+1}.
$$
Since $f(y_t)\ll y_t^{-2}$, the cost per term in S is $O(c_t/(u y_t))$. Even if we ignore the inequalities in (3),
$$
                     \sum_{t\ge0}c_t/y_t\le 8.                    \tag{4}
$$
In fact at odd $y_t$, $c_t/y_t\le4(c_t-c_{t+1})$. Charge each run of even sites to the following odd site at equal c and with sum of reciprocals smaller than its reciprocal. This also handles arbitrarily many laps of a cycle, independently of its height or period.

For $2^j\le u<2^{j+1}$ take $m=\lfloor j/2\rfloor$. The part of (4) through $t<m$ is $O(2^{-j/2})$ since $y_t\ge2^{-t}u$. A contribution to (3) at $t\ge m$ requires $Q_m\ge22m/35$. Its fraction among all u in this octave is $O(e^{-\delta j})$ for some $\delta>0$, by the binomial bound and the exact parity dictionary modulo $2^m$. Multiplying (4) by $1/u$ and summing proves absolute summability and a power saving for the tail in **u** of the double sum. We have made no rate claim here for the tail in y.

## 3. What is left after agreement?

Whenever $z_y(w)>0$, the common prefix w is the reverse parity record of a unique $x=x_w\in U$, with $T^t x=y$. Conversely each $x\in U$ provides one such pair $(y,w)$. Exactly
$$
                       W(y)r_y(w)z_y(w)=2^{-t}W(x).                \tag{5}
$$
Hence conditional on $E_t$, the residual integer X has law $W/S$, the original target is $T^t X$, and w is forced by X. Given X the two unused tails are independent with their original laws at X. This proves the first identity in (1) and remains true with W restricted to any union of full components. In particular the conditional probability of another agreement after any number of successful comparisons is exactly $1/2$.

For the random index version in §1, keep the two matching tapes through n. Choose J uniformly. Read the residual integer after $J-1$ common steps, sample one fresh trit-conditioned bit **at that integer**, and compare to bit J. The fresh law sees exactly the target of an agreement of length $t=n-J+1$ under (5), so the resulting mismatch probability is the claimed Cesàro average. Equivalently one may generate the third tape at the original target conditioned to have the first $J-1$ bits of the common word.

Define the single-edge probability
$$
         a(u)=z_{Tu}(u\bmod 2)
                =\frac{3^{u\bmod 2}}2\frac{H(u)}{H(Tu)}\in(0,1].
$$
Conditioning as in (5) gives the identity
$$
                b_t=\frac1S\sum_{x\in U}W(x)(1-a(T^{t-1}x)).       \tag{6}
$$
Its analysis needs no interchange of limits in unbounded entropies.

## 4. A deterministic tail or a cycle

For a simple infinite orbit from x, prefix probabilities telescope as
$$
            \prod_{i<t}a(T^ix)=\frac{3^{Q_t}}{2^t}
                     \frac{H(x)}{H(T^t x)}
                 =\frac{c_t H(x)}x\frac{T^t x}{H(T^t x)}.          \tag{7}
$$
Simple-path packing [RECORD_CONES][r] bounds $\sum_i1/T^ix$ and therefore gives an absolute positive lower bound on $c_t$. All endpoints are nonperiodic, so $H(y)\ll y$ by [TERNARY_TRACE][h]. The product is bounded below uniformly in t at this fixed x. Thus $\sum_{i\ge0}(1-a(T^i x))<\infty$. In fact, for every $\epsilon>0$ one may start sufficiently far along this path that **every** subsequent segment, read in reverse from its last integer, has probability over $1-\epsilon$ under the trit law there. This concerns moving targets. Independence of sparse observations at each fixed target does not give uniformity along such a sequence.

On a cycle of length l and multiplier $\Delta$ the product of the l probabilities is $\Delta$. Consequently the mean mismatch is bounded by
$$
       l^{-1}\sum(1-a)\le -l^{-1}\ln\Delta
          = l^{-1}\sum_{u\ \mathrm{odd\ in\ cycle}}\ln(1+1/(3u)).
$$
This is below $1/600$ on any nonstandard cycle by the direct check through 200. On $1\to2\to1$, $a(2)=1$ since 1 has only one predecessor, so $a(1)=3/4$ by the product formula. The mean mismatch is exactly $1/8$. Any preperiod is finite, and bounded convergence of the time averages in (6) gives (2).

The bound needed to conclude is now a **lower** bound on the fresh-bit mismatch under long agreement. Neither the exact agreement probability nor the fair separate tail laws give this. Both are consistent component by component with the three sharply different answers above.

[overlap_check.py](overlap_check.py) tests (4)–(6) with finite terminal weights and the small-orbit assertion. It does not test a limit.
