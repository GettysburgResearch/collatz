# Exact order and coefficient for an ordinary integer and its neighbor

**PROPOSED, source-qualified.** This builds on [PR 251, Octave][oct], which adapted [Window](WINDOW.md) and [Ties](TIES.md) to ordinary integers and obtained a positive liminf criterion, with a bounded-gap conclusion for each fixed bit. We obtain a limit for **every fixed bit**, and identify the constants for both the finite first-visit and the free-clock meeting tests. The input theorems are research claims. No vanishing bound for the failure label has been proved.

**Parallel work.** [PR 251, Local Law](https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/LOCAL_LAW.md) also derives the fixed-bit and fixed-translation coefficients and the adjacent free-meeting limit, adapting the signed comparison from this branch to the ordinary block reference. The arguments share inputs and do not constitute independent verification. Here the comparison acts on states and grades at a common time, including smoothed tests for the deadline. It also yields the distribution of the difference in first-hit odd counts.

## 1. The limits

Use $T(2u)=u,\ T(2u+1)=3u+2$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Draw X uniformly on the integers $[2^n,2^{n+1})$. For each fixed positive target b use the same deadline $d_n$ on both arms, with
$$
            (d_n-n/\mu)/\sqrt n\longrightarrow+\infty .
$$
For example take $5n$. Count visits at date zero. Let $g_n$ be the indicator of reaching b by this deadline, $p_b$ the natural density of ever reaching it, and $w_C$ the natural densities of the ordinary components under eventual meeting. Write $\mathcal M_n(X,Y)$ for **no** meeting at independent dates between 0 and $d_n$ inclusive. Put $\lambda=2\sqrt{\mu/\pi}$.

Choose **one** of the following comparisons.

| Y | Binary factor A |
|---|---|
| $X+D$ for a fixed nonzero integer D, without wrap | $H(0,D)$ |
| X with bit a toggled, for a fixed $a\ge0$ numbered from zero | $A_a$ defined below |

Using the harmonic function H of [Tail](TAIL.md), the answers are
$$
\begin{split}
 \lim_n\sqrt n\,\Pr(g_n(X)\ne g_n(Y))&=\lambda A\,2p_b(1-p_b),\\
 \lim_n\sqrt n\,\Pr(\mathcal M_n(X,Y))&=\lambda A\left(1-\sum_C w_C^2\right).
                                                               \tag{1}
\end{split}
$$
They also hold at infinite deadline. The finite-deadline and true disagreement indicators differ with probability $o(n^{-1/2})$. The same assertion holds for the two meeting indicators. In the first line we may also use a fixed finite-valued mark invariant above a fixed cutoff, with bracket $1-\sum p_i^2$ for its ordinary probabilities. In that case evaluate the mark itself.

The factor $A_a$ is computed by taking a uniform prefix $u\in[0,2^a)$ of a binary source. Start at $u+2^{a+1}V$ and $u+2^a+2^{a+1}V$ and read $a+1$ shortcuts. Write the resulting pair in increasing grade order as $x,3x+D_u$. The slopes differ by exactly three since the first a bits give the same parity word and the next bit gives opposite parities. In particular $D_u$ is an integer independent of V. Then
$$
                  A_a=2^{-a}\sum_{u<2^a} H(1,D_u)\ \ge 1 .
$$
At $a=0$ the states are $V,3V+2$, so $A_0=H(1,2)$. Equivalently it is the limiting expected absolute odd-count difference for the fair tape with the specified toggle. Also $H(0,D)\ge1$ for $D\ne0$ since the first unequal parity is at date $v_2(D)$, and at an odd lower input $2v+1$ the ordered states after one step are $v+1,3(v+1)-1$. Conditioning an adjacent pair on the parity of its lower input therefore gives
$$
                 H(0,1)=\tfrac12(H(1,2)+H(1,-1)).
$$
We use the average formula, without assuming its two summands coincide.

Consequently under the inputs, **one subsequence at any one fixed bit** with $o(1/\sqrt n)$ disagreement for b equal to one suffices for full Collatz. If there is failure, each fixed bit has a strictly positive limiting coefficient. For $b=5$ the coefficient is positive even under full convergence, since visits to 5 and 85 are disjoint and each has positive density. When $0<p_b<1$, ratios of the leading effects of any two fixed bits are independent of b.

## 2. A clock law with no failure assumption

On a hit at an odd b let $q_b$ count odd departures strictly before the first visit. On the event of **two hits with different counts**, use
$$
                         v=|q_b(X)-q_b(Y)|/\sqrt n .
$$
Weakly as finite measures on $[0,\infty)$,
$$
 \sqrt n\,\mathcal L(v\,;\ \text{both hit, counts different})
       \Longrightarrow
          \lambda A\, p_b^2\,2\mu^3 v e^{-\mu^3 v^2}\,dv.          \tag{2}
$$
One can require hits by the deadline as well. The coefficient for $b=1$ is positive whether or not the conjecture is true. Thus mismatched counts on successful trajectories alone give an obstruction to replacing free meetings by equality of these first-hit clocks.

## 3. Inputs and the common observation

Use the following proposed sources together with their written dependencies.

* [PR 248, Renewal §§3,6,7][ren] gives a tight bounded floor in the iterated limit, natural means, positive densities for ternary-unit targets at least three, the late-hit estimate and a translated-block comparison retaining the **exact** odd count. The latter is the arithmetic input of [the proof](OCTAVES.md).
* [PR 230, Coalescence][co] gives the ordinary macroscopic angular law, including exact equality of the shifted counts on hits. This includes its monotone-map and angular mixing inputs. For the early coupling we use [Octave §3][oct] and [Ties](TIES.md).

Here are details for applying those statements. The means of component indicators and their finite unions exist by Renewal (2). Their sum is one since finitely many components contain all points up to a fixed floor K, and the limsup fraction of the octave never descending to that floor tends to zero as K increases by Renewal §3. Every component contains a positive ternary unit at least three. For the component of 1 use 5, and for other components take an odd departure. Thus all have positive mass by Renewal §7. This gives $0<p_1<1$ if there is any exception. The hit and floor estimates apply also to a log-uniform octave by bounded density ratio.

Let U be $2^{n+v}$ with uniform $0\le v<1$, and let
$$
        X_i=\lfloor 2^{n+\{v+\gamma i\}}\rfloor,\qquad
                l_i=\lfloor v+\gamma i\rfloor,\qquad i\ge0 .
$$
Start arm i at common date $l_i$ with grade i. At common date $N=\lfloor n/2\rfloor$, record its **state and grade**
$$
             Z_i=(T^{N-l_i}X_i,\ i+Q_{N-l_i}(X_i)).
$$
All comparisons here use $i=O(\sqrt n)$, so no fixed small target or cutoff could have been reached yet. Coalescence says that at $i=0,r$, $r/\sqrt n\to c>0$, the limiting probability of distinct Brownian positions is
$$
                            P(c)=\operatorname{erf}(\mu^{3/2}c).
$$
Marks are independent draws on this part and shared on the rest. On two hits to b the difference of the **shifted** counts divided by $\sqrt n$, second minus first, is the Brownian difference started at c, absorbed at zero, with variance parameter $1/(2\mu^3)$ at time one. The distinct-count indicator is covered by the exact equality conclusion. These statements concern the eventual marks, evaluated from the records. They do not infer landing independence from early nonfusion.

## 4. Tests on the recorded states

Use a symmetric test $\Psi_n$ of two records, bounded by one, zero on identical records, with grades used only through their difference. The [comparison lemma](OCTAVES.md) applies to the tests below. If the limiting expectation on the macro pair is $L(c)$, it gives
$$
       \lim_n\sqrt n\,\mathbb E\Psi_n(Z_X,Z_Y)
                   =\frac A\mu\lim_{c\downarrow0}\frac{L(c)}c,     \tag{3}
$$
where $Z_X,Z_Y$ start together at zero grade and date. The factor $1/\mu$ arises because an angular step has mean aligned grade increment $\mu$. In particular $P'(0)/\mu=\lambda$.

* For different eventual labels $L(c)=P(c)(1-\sum_i p_i^2)$. Countably many component colors follow by finite truncation in the **macro** law, using the total component mass above.
* For (2) use a bounded continuous test of the absolute gap times the joint hit and distinct-count indicators. Add the recorded grade to the remaining count. Off zero the limiting gap density, including both hits, is
$$
   p_b^2\sqrt{\mu^3/\pi}
       \left(e^{-\mu^3(v-c)^2}-e^{-\mu^3(v+c)^2}\right),\quad v>0.
$$
Differentiate at zero in (3) by Gaussian domination. The first-hit statements are unchanged by advancing either record a bounded or $O(\sqrt n)$ number of steps and adding its newly spent odd count to its grade, since the path is still above b.

### Finite deadlines

Choose an integer $w_n$ with $\sqrt n\ll w_n=o(d_n-n/\mu)$, where here the first comparison means $\sqrt n/w_n\to0$. On recorded states use a **common** independent budget uniform over the integers $[d_n-N-w_n,d_n-N]$, averaging over it inside the test.

For visits take the absolute difference between the eventual and budgeted **disagreement indicators**, or between the eventual and budgeted **joint-hit distinct-count indicators**. Both vanish on identical records, and their expectations at every macro separation go to zero by Renewal (1), since the available total own time is at least $d_n-O(\sqrt n)-w_n$. Under a common advance of t steps the smoothed test changes by at most $2t/(w_n+1)$, since each finite hit deadline moves by t. To control the precise unsmoothed deadline for disagreements we also use the indicator of any change of the disagreement **at any budget** between the sampled budget and infinity. For two hits the mismatching budgets form the integer interval between the two first-hit times, excluding its upper endpoint. For one hit the budgets at which the observed disagreement differs from the eventual answer form an initial interval. The supremum of the error over the remaining budgets is therefore a single threshold in the sampled budget, zero if the times coincide. It has the same stability and vanishing macro limit. This averaged upper bound dominates the actual error for each pair. The joint-hit distinct-count error is already monotone. The same reasoning transfers (2) against bounded tests.

For meetings use the averaged indicator of **no** meeting by that budget, with independent dates on the recorded states. Advancing both records by t can never destroy a meeting at a given budget, by advancing both meeting points by t. A meeting from the advanced states was available from the originals by that budget plus t. Thus smoothing changes this test by at most $t/(w_n+1)$ under common advance. Its macro limit equals that for different components. Indeed outside an arbitrarily small event both starts visit $[1,K]$ for K sufficiently large, by the floor estimate. For fixed K both visits occur in time with arbitrarily large fixed slack except with vanishing probability by the finitely many late-hit estimates. They are after the observation date. There is a finite maximum further meeting budget among the same-component pairs in $[1,K]$. This proves the macro claim without requiring each component to have one common attracting point. At equal launch dates the exact no-meeting indicator lies between component disagreement and this averaged upper bound. Their scaled limits agree, proving (1) and the error assertion.

[co]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[ren]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/flip_audit/RENEWAL.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/ec2fe24dcfd3870ef579f813bc02d95d527fbae0/research/inverse-circuits-20261220/OCTAVE.md
