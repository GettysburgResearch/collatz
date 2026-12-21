# Changing only the low bits of a typical fixed high word

**PROPOSED.** An ordinary-integer consequence of [Slabs §§2–4](SLABS.md) with its stated dependencies. This addresses editing the inputs, as distinct from learning a hidden part of a random input. The test list here is fixed before seeing the high word. We do not claim a short algorithm to decide an eventual miss.

## 1. A deterministic list of edits

Take $\sqrt N\ll k\ll N$ in the strict sense $k/\sqrt N\to\infty$, $k/N\to0$. Choose $W$ uniformly on the integers of $[2^{N-k},2^{N-k+1})$. Keep this high part fixed. Use just
$$
               x_a=2^k(W+1)-2^{k-a},\qquad 0\le a\le k.
$$
Of the $2^k$ possible completions, these $k+1$ put $a$ ones followed by $k-a$ zeros in the low word, written most significant bit first. Neighbors differ at a single bit. The endpoint formula in [Rows.lean](Rows.lean) is $T^k x_a=3^a(W+1)-1$, with exactly $a$ odd departures.

Fix a positive target $b$ prime to three, and write $p_b$ for its visit density. For any fixed interval $J\subset[0,1]$ of positive length, almost every high word has
$$
   \#\{a:a/k\in J,\ x_a\text{ visits } b\}
                              =(p_b |J|+o_{\Pr}(1))k.             \tag{1}
$$
In particular **any fixed finite list of such targets** can be reached from the same high word, choosing the edits separately. One may prescribe a different interval $J$ per target. These are ordinary visits to the specified integers themselves. None of the targets needs to be assumed successful. For example, with the same high word we can make one completion visit 5 and another visit 85, two events which exclude each other. At $k=o(\sqrt N)$ this simultaneous choice instead has probability tending to zero by the first part of Slabs.

There is also clock control. For all but $o_{\Pr}(k)$ members of the list that visit $b$, the time and grade at the first visit satisfy
$$
        \tau_b(x_a)= k+\frac{N-k+\gamma a}{\rho}+o(k),
       \qquad
        Q_{\tau_b(x_a)}(x_a)=a+\frac{N-k+\gamma a}{2\rho}+o(k).
                                                                    \tag{2}
$$
Here $\gamma=\log_2 3$ and $\rho=1-\gamma/2$. For any prescribed fraction $u$ from 0 to 1 we can achieve both errors $o_{\Pr}(k)$ with $a$ replaced by $uk$ on the right. For example the discrepancy in first arrival times between two attainable choices for the **same target** can be as large as $(\gamma/\rho-o_{\Pr}(1))k$.

Indeed (1) follows from Slabs (4) on the singleton list, with $p_b>0$ by [PR 248, Renewal §7][renew], also using the standard cycle for $b=1,2$. Formula (2) follows from uniform single-arm clock tightness [Separated §1][sep] on $3^aW+(3^a-1)$ and the absence of early visits. For instance discard the exceptional hits with either error larger than $\sqrt{k\sqrt N}=o(k)$. Their expected fraction vanishes, hence so does their fraction in probability. Apply (1) on fixed small intervals about the desired fractions, then let the widths decrease. This order of limits gives the stated error in probability. One can require any fixed finite list of these choices simultaneously. The same proof gives the entire clock range on **solid subintervals** of length $2^{\lfloor c k\rfloor}$ for any prescribed finite list of fractions strictly inside $(0,1)$, allowing $c>0$ to depend on their distance to the boundaries. Choose the merging prefix in Slabs §3 short enough that all requested fractions lie in the interior of the common grade range.

## 2. How many single-bit changes matter?

Let $f$ be Boolean of ordinary mean $p$, invariant above a fixed cutoff, and put
$$
           S(W)=\sum_{a=0}^{k-1}1_{\{f(x_{a+1})\ne f(x_a)\}} .
$$
If $V=p(1-p)>0$, then
$$
 \boxed{\displaystyle
     4V\sqrt{\rho/\pi}\ \le\
       \liminf \frac{\sqrt N}k\mathbb E S
       \le \limsup \frac{\sqrt N}k\mathbb E S<\infty .}            \tag{3}
$$
Moreover $S\to\infty$ in probability: split the list into any fixed number of successive groups and use (1) for the two colors in each group. The divergence in probability does not assert a matching lower rate with probability tending to one.

For the upper bound let $n=N-k$. The adjacent states at date $k$ have the form $Z,3Z+2$, where $Z=3^a(W+1)-1$ is uniform modulo $2^n$. By [Pair (P)][pair] they agree in state with adjusted grade by $\lfloor n/2\rfloor$ further steps except with probability $O(n^{-1/2})$. Their adjusted initial grade difference is exactly one. The elementary halving bound keeps the starts above the cutoff until this comparison. Sum over the $k$ pairs.

For the lower bound take $h=\lfloor z\sqrt n\rfloor$, $z>0$ fixed. By Slabs (2), uniformly over $0\le a\le k-h$,
$$
          \Pr(f(x_{a+h})\ne f(x_a))
                       \to 2V\operatorname{erf}(\sqrt\rho\,z).
$$
The number of disagreeing pairs at lag $h$ is at most $h S(W)$ by counting separating edges. Sum, divide, and then let $z\downarrow0$ to obtain (3). This sum does not assume independence of different changes.

For the mark of reaching 1, **any** failure would therefore require unboundedly many color changes on this short ordered path in almost every sufficiently wide block, with the mean growing at least on the displayed scale. If every start succeeds there are exactly zero changes. In particular a bounded subsequence in probability of the number of changes would suffice for Collatz. We have no such bound. The upper estimate in (3) alone cannot give it when $k/\sqrt N\to\infty$.

[pair]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/logspace_audit/PAIR.md
[sep]: SEPARATED.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md

## 3. Why random edits can give the opposite impression

This variant only requires Slabs (2). Allow any $k=o(N)$, put $n=N-k$, and before seeing $W$ choose **any** probability law $\pi_N$ on the $k$-bit completions $r$. Set
$$
      B_N(W)=\mathbb E_{r\sim\pi_N} f(2^kW+r),\qquad
      A=Q_k(r),\qquad A'=Q_k(r')
$$
where $r,r'$ are independent with the chosen law. Then uniformly over these laws
$$
   \mathbb E B_N=p+o(1),\qquad
   \boxed{\displaystyle
   \operatorname{Var} B_N
       =V\,\mathbb E\operatorname{erfc}
          \left(\sqrt{\rho/n}\,|A-A'|\right)+o(1).}                \tag{4}
$$
Indeed each completion is a lift with slope $3^A$ and bounded normalized offset. Apply Slabs (2) and its single means to every deterministic pair. The error tends uniformly to zero since any violating sequence has a subsequence with normalized grade difference converging in $[0,\infty]$. Average over the pair and use $\mathbb E[2B_N(1-B_N)]$ for the disagreement probability.

* Uniform edits among **all** $2^k$ completions give $A$ binomial with variance $k/4$ by the parity bijection. Thus $B_N$ converges in law to a Bernoulli variable with mean $p$, even for $\sqrt N\ll k=o(N)$. Indeed $\mathbb E B_N(1-B_N)\to0$. With high probability one label occupies a fraction tending to one in the block. Two independent random edits agree with probability tending to one.
* Uniform edits on **the displayed list** give $A$ uniform on $\{0,\ldots,k\}$. If $k/\sqrt N\to a<\infty$, the limiting variance is
$$
                   2V\int_0^1 (1-t)\operatorname{erfc}
                                  (\sqrt\rho\,a t)\,dt .
$$
This includes $a=0$ by direct substitution. If $k/\sqrt N\to\infty$ it tends to zero by dominated convergence or (1). In this regime two independent choices from the short list disagree with limiting probability $2V$.
* For $V>0$ the necessary and sufficient condition for $B_N\to p$ in mean square is $|A-A'|/\sqrt n\to\infty$ in probability, by strict positivity and decay of the kernel. Equivalently the largest mass of any interval of $\lceil\sqrt n\rceil$ consecutive grades tends to zero. An interval of fixed positive mass would catch both samples with at least its squared mass. Conversely cover any interval of radius $C\sqrt n$ by a bounded number of the indicated intervals, then condition on the first grade. In particular no predetermined distribution of edits can give mean-square concentration at a nontrivial $p$ with only $O(\sqrt N)$ editable bits.

These assertions allow repeated samples from a list and all choices of a representative word per grade. They do not permit the sampling law in (4) to depend on the retained high bits.

### Numerical comparison

[compare_edits.py](compare_edits.py) compares two independent uniform low words and two independent list choices on the same high word, recording disagreement over visiting 5. The seed is fixed. Each arm is followed until 5 or 1 with a cap checked by assertions. The counts below are finite diagnostics at $k=8\sqrt{N-k}$, so the critical formula in (4) applies to the list in the limit. They do not estimate a possible exceptional basin.

| Free high bits | Editable bits | Trials | Uniform pair disagrees | List pair disagrees |
|---:|---:|---:|---:|---:|
| 256 | 128 | 7000 | 545 | 662 |
| 1024 | 256 | 7000 | 400 | 623 |
| 4096 | 512 | 7000 | 263 | 636 |
