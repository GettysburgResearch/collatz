# A deterministic converse and a long run of witnesses

**PROPOSED.** This argument removes the analytic assumptions from the **existence** part of [Cycles](CYCLES.md). As there, use $T(2v)=v$, $T(2v+1)=3v+2$, the count $Q_t$ of odd departures and
$$
   B_m=\{x\in\mathbb N:2.1(4/3)^m\le x<2.3(4/3)^m,\quad Q_{2m}(x)=m\}.
$$
The finite soundness implication uses [Balance, first row](../residue/BALANCE.md), with a reduction checked in [Lean](../lean/TwoCounts.lean). The construction below uses only the small verification through 4096 for the existence and run length. It uses Balance as well for the optional restriction on the odd part. It does not use any distribution of inverse rows.

## 1. An interval of consecutive indices

Suppose a nontrivial positive cycle has minimum M and maximum Y. Then **more than $M/10$ consecutive integers m** have a witness $x_m\in B_m$ ending at Y. Each $x_m$ is a cycle vertex multiplied by a power of two. In particular
$$
 \exists m\ge1:\ B_m\ne\varnothing
    \quad\Longleftrightarrow\quad
 \text{there is a nontrivial positive cycle}.
$$

Start at Y and go backward on the cycle. Write $z_m$ for the m-th odd predecessor encountered, numbering from 1. Let $t_m$ be its forward distance back to Y along this walk, counting all the laps taken. Then $Q_{t_m}(z_m)=m$. Put
$$
       b_0=Y,\qquad
       b_m=3^m2^{-t_m}z_m
           =b_{m-1}\frac{3z_m}{3z_m+1} .
$$
This follows by multiplying the exact corrections over the suffix, as in [Cycles §4](CYCLES.md), with the actual odd predecessor included here. The $b_m$ decrease to zero since the $z_m$ are periodic. Let J consist of the indices m with $2.15\le b_m\le 2.25$. Entry is above $2.24$ since $M>4096$. The decrement from any $b_m$ in this interval is at most $2.25/(3M+1)$, so
$$
            |J|>(2.24-2.15)(3M+1)/2.25 > M/10 .
$$

For $m\in J$ we have $m\ge3M\log(Y/2.25)$ by summing $\log(1+1/(3z_i))\le1/(3M)$, using natural logs. In particular $(4/3)^m>Y$. Hence
$$
                  2^{2m-t_m}=b_m(4/3)^m/z_m>1 .
$$
The padding exponent is nonnegative, and $x_m=2^{2m-t_m}z_m$ has $x_m/(4/3)^m=b_m$. Its first $2m-t_m$ departures are even and its next $t_m$ steps end at Y with exactly m odds. This proves the assertion. It is a construction from a single hypothetical cycle, with no inference from growing finite pieces to an infinite trajectory.

## 2. Only polynomially many candidate launches per index

There is a witness as above with **odd part at most $20m/\log m$**. This additional sparsity assertion uses the first row of Balance. Let q be the number of odd steps on the cycle. Its natural log correction $\theta$ satisfies
$$
             q/(3Y+1)\le\theta
               =\sum_{i=1}^q\log(1+1/(3z_i))\le\log(1.7)<.54 .
$$
Write $m_0=\min J$. Through $m_0$ there are at most $m_0/q+1$ full or partial laps, hence
$$
           m_0\ge q\left(\frac{\log(Y/2.25)}{\theta}-1\right).
$$
The steps from entry to the last index in J have total log loss at most $\log(2.25/2.15)<.05$. Any q consecutive steps cost exactly $\theta$. Thus $|J|\le 1+q(1+.05/\theta)$. In particular
$$
       \frac{|J|}{m_0}
        \le\frac{2\theta+.05}{\log(Y/2.25)-\theta}
        \le \frac{1.4}{\log Y} .
$$
Use $Y>4096$ for the last inequality. The next value after the last retained index is below $2.15$, so the last retained value is below $2.15(1+1/(3M))<2.16$. The first retained one exceeds $2.24$. Thus
$$
              \sum_{m\in J}\frac1{3z_m+1}
                  \ \ge\ \frac{2.24-2.16}{2.25}>\frac1{30},
$$
by using just the drops after the first retained value. Some $m\in J$ has $z_m\le10|J|$. And $m\le(3Y+1)\log(Y/2.15)$ by the lower bound on each individual log correction. For $Y>4096$ this implies $\log m\le1.4\log Y$, since $(3+1/Y)\log Y<Y^{.4}$ at 4096 and the ratio to $Y^{.4}$ decreases thereafter. Consequently
$$
               z_m\le14m/\log Y\le20m/\log m .
$$
For each tested m there is at most one allowable padding exponent for each odd part since $2.3/2.1<2$. This reduces an **existential search over all indices** to a sparse subset. It gives no upper bound on the necessary m. A direct search for cycles also has an unbounded horizon.
