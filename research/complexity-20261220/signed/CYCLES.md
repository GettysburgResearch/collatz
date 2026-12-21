# A single middle count in a short interval detects cycles

**PROPOSED.** For the ordinary shortcut $T(2a)=a$, $T(2a+1)=3a+2$, write $Q_j(x)$ for the odd departures before time j. For each integer $m\ge1$ put
$$
   L_m=(4/3)^m,\qquad
   I_m=[2.1L_m,2.3L_m)\cap\mathbb Z,\qquad
   B_m=\{x\in I_m: Q_{2m}(x)=m\}.
$$
All interval tests can be made by integer comparisons. Count only primitive positive cycles and use their shortcut periods. The cycle of 1 has period two. Let $\mathcal Y$ consist of all the **states** on all other cycles, so that $|\mathcal Y|$ is the sum of their periods, possibly infinite.

## 1. The test and its strength

* For every m, each member of $B_m$ is **already on a nontrivial cycle at date $2m$**. This direction is a finite implication checked in [TwoCounts.lean](../lean/TwoCounts.lean) as `middle_period` with the explicit hypothesis `Loss17` from [Balance, first row](../residue/BALANCE.md). The bound itself is a written proof with a finite replay.
* For **each** $y\in\mathcal Y$ the following lower bound holds with the **same** absolute constant $c>0$:
$$
   \liminf_{m\to\infty}\frac{\sqrt m}{L_m}
             \#\{x\in B_m:T^{2m}x=y\}\ \ge c .                    \tag{1}
$$
  The threshold m can depend on y. There is also a finite upper bound for the limsup depending on its cycle. The lower direction uses the written inverse-row estimates of [Renewal §7](../flip_audit/RENEWAL.md) with the local argument in §3. The upper uses [Clock averaging](AVERAGE.md) with Renewal (14). No cycle search bound or conjecture about the existence of a speed on escapes is needed.

Thus $b_m=\sqrt m\,|B_m|/L_m$ has three alternatives under those inputs.

| Other positive cycles | Behavior of the one bin |
|---|---|
| None | $B_m$ is empty for **every** m |
| Nonempty and finite in number | $c|\mathcal Y|\le\liminf b_m\le\limsup b_m<\infty$ |
| Infinitely many | $b_m\to\infty$ |

Indeed sum (1) over any finite set of y and use disjoint terminal states. In particular, proving only **boundedness on a subsequence** would prove there are finitely many positive cycles. Proving a little-o estimate on a subsequence would exclude every other cycle. The required scale $L_m/\sqrt m$ is the order of a fair binomial atom multiplied by the interval length. The constant c is not evaluated here. The bin vanishes identically on escaping trajectories, even if they have basins of positive density.

## 2. Why an accepted launch must have repeated

For $x\in B_m$ the linear part $\lambda=x3^m/2^{2m}$ is in $[2.1,2.3)$. The actual terminal state is at least $\lambda$, so the path has avoided 1 and 2. If all inputs to the first $2m$ steps are distinct, Balance gives
$$
                   2<T^{2m}x\le 1.7\lambda<4 .
$$
The integer 3 is impossible. An odd step lands in class 2 modulo 3, and a halving preserves divisibility by 3, so a multiple of 3 can occur only if there have been no odd steps. Therefore two inputs have repeated, proving the finite assertion. This proof works in the larger region $2<\lambda\le2.3$ even outside the chosen interval.

## 3. An incoming row at a specified time and count

Let v be a positive unit modulo 3. Run the row of Renewal §7, keeping paths of length t ending at v for which **every nonempty suffix** of length s and count a has $11s-20a>0$. Write $A_{t,j}(v)$ for $3^j2^{-t}$ times the number of such positive starts of count j. Include the empty row with $A_{0,0}=1$ and use zeros outside the count range. The estimates we need are
$$
 \begin{aligned}
 A_{t,j}(v)&=A(v)\,2^{-t}\binom tj+O(1/t),\qquad A(v)\ge c_0>0,\\
   2^t3^{-j}(v-10)&\le x\le 2^t3^{-j}v .                          \tag{2}
 \end{aligned}
$$
The constants are uniform in v, and the first estimate is for $t\ge1$. The second follows by summing the additive correction backwards using the suffix bound, since $\frac12\sum_{s\ge0}(3^{11/20}/2)^s<10$.

For detail on the local refinement, write
$$
   E_{t+1,j}=A_{t+1,j}-\tfrac12(A_{t,j}+A_{t,j-1}).
$$
Here and below suppress v. Then $\sum_j|E_{t+1,j}|\ll_B(1+t)^{-B}$ for any fixed B. Indeed prepending an even predecessor gives the first term exactly. At grade $j-1$ prepend the odd predecessor on inputs $x\equiv2\bmod3$ with score $11t-20(j-1)>9$. Its weight is multiplied by $3/2$. Deletion at low scores and the centered class discrepancy are bounded **grade by grade** in the inverse-row argument of Renewal §7. To recall why, low positive scores at most $t/1000$ force a biased prefix of length $\lfloor t/100\rfloor$, with exponentially small weighted cost on the enclosing interval. Larger scores make the record comparisons through $\lfloor t/22000\rfloor$ automatic. The later ones are tests of the count and state there and admit Renewal (14) on blocks, with exponentially small weighted remainder. This proves the stated sum-norm estimate by summing over grades.

Write $K_t(j)=2^{-t}\binom tj$ and take $E_0$ the unit mass at zero. Unrolling gives $A_t=\sum_{i=0}^t K_{t-i}*E_i$ as grade arrays. For $i\le t/2$ and $0\le a\le i$,
$$
          \sup_j |K_{t-i}(j-a)-K_t(j)|\ll i/t .
$$
Indeed neighboring binomial probabilities differ by $O(1/t)$ for the indicated lengths, e.g. by Fourier inversion integrating $2|\sin(u/2)||\cos(u/2)|^{t-i}$ on $[-\pi,\pi]$, and $K_t$ is an average of the shifts in this display. Sum against the errors, using rapid decay for $i>t/2$. This proves (2) with $A(v)=\sum_{i\ge0}\sum_j E_{i,j}$, the total limiting row of Renewal §7. The uniform positive lower bound is the separate unit-class argument there. We have not inferred positivity from the normal approximation.

## 4. Going backward from one terminal phase

Fix y on a nontrivial cycle and trace the cycle backward forever. List the odd predecessors encountered in that order as $z_i$, starting at index 0. Let $\ell_i$ be the number of steps from that occurrence of $z_i$ forward to y, and replace $z_i$ by
$$
                   v_i=2Tz_i=3z_i+1 .
$$
This **even** input takes the next step to the same cycle vertex. It is outside the cycle by uniqueness of the predecessor within the cycle. No occurrence of an external input $v_i$ is possible after reaching any $v_j$ and advancing at least one step. Although the list repeats, its specified suffix lengths are strictly increasing.

Put $a_i=Q_{\ell_i}(v_i)$ and $b_i=3^{a_i}2^{-\ell_i}v_i$. Then
$$
            T^{\ell_i}v_i=y,\qquad b_0=y,\qquad
                       b_{i+1}=b_i(1-1/v_i).                    \tag{3}
$$
The first replaced suffix uses only even steps. Passing to the previous odd predecessor restores the odd correction at $z_i$, giving the factor $3z_i/(3z_i+1)$. Equivalently $b_i$ is y divided by the correction product over the i most recent odd edges on the cycle.

The $v_i$ are periodic, so $b_i$ decreases to zero. Every nontrivial cycle avoids the integers through 4096 by the [small replay](../response/check_counts.py), so $v_i>12000$. Define the finite set
$$
                   J_y=\{i:2.15\le b_i\le2.25\}.
$$
At the first crossing below or onto $2.25$ the value exceeds $2.25(1-1/12000)>2.24$. At the first exit below $2.15$ it is smaller than $2.15$. Telescoping the decrements $b_i/v_i$ therefore gives
$$
                   \sum_{i\in J_y}\frac1{v_i}\ \ge\ \frac1{30}. \tag{4}
$$
This is why a very small correction per lap does not suppress the lower bound. Smaller decrements give more usable occurrences. No comparison of the whole lap correction with the interval width is needed.

For each of these finitely many i use (2) with
$$
               t=2m-\ell_i,\qquad j=m-a_i,\qquad v=v_i .
$$
For all sufficiently large m, $t\sim2m$ and $j-t/2=\ell_i/2-a_i$ is fixed. Thus $A_{t,j}(v_i)\gg 1/\sqrt m$ with an absolute coefficient. Since $2^t3^{-j}=L_m b_i/v_i$, all these starts have
$$
                b_i(1-10/v_i)\le x/L_m\le b_i
$$
and are in $I_m$. The appended suffix supplies the exact remaining count and reaches y at time $2m$. Their number for this i is at least a constant times $L_m/(v_i\sqrt m)$. Different i give disjoint starts, since the same trajectory cannot be at two of the external states at the two different specified times, even if the states have the same name. Sum (4) to prove (1).

## 5. Why finitely many cycles give a bounded answer

For a fixed y on a cycle of period P with q odd departures put $\theta=P-\gamma q>0$. The joint time and count estimate in [Clock averaging §3](AVERAGE.md) gives
$$
                 \Pr(Q_{2m}(X)=m,\ T^{2m}X=y)
                        \ll (1+1/\theta)/\sqrt m,\quad X\sim I_m.
$$
Constants can be adjusted for the interval endpoints. Sum this over the finite set of possible y and use §2. An upper bound independent of the cycle is not needed for the trichotomy.

For comparison, just the positivity of the incoming rows also gives $p_C\gg\theta$ for a nontrivial cycle C. Indeed for each odd state z of C the visit set of $3z+1$ has density $\gg1/(3z+1)$ by Renewal (13). The sets are disjoint, and
$\theta=\sum_{z\ {\rm odd\ in}\ C}\log_2(1+1/(3z))\asymp\sum_z 1/(3z+1)$
with the same odd-state indexing. The cycle contribution $p_C/c_C$ to the right derivative at zero of the shortfall distribution, up to the normal density factor, is therefore $\gg P$ since $c_C=\theta/(\mu P)$. That derivative first takes an infinite-octave limit. It would not by itself give (1) on a **single exact count**.

[Finite replay](check_cycles.py) tests the inverse-row recurrence, suffix arithmetic, disjoint incoming branches and interval test. The hypothetical nontrivial cycle in §4 is an assumption in an implication. No such numerical example is claimed.
