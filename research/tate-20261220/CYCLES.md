# Near periods, short parity windows and distributed tests

**PROPOSED.** Consider a primitive positive integer cycle of length $N$ for the shortcut $T(2a)=a,\ T(2a+1)=3a+2$. Write $x_i$ for its distinct states and $w_i=x_i\bmod 2$ for the departure bits, with indices modulo $N$. Logs are binary. Our finite bounds are elementary. The polynomial minimum bound used in one application is from [PR #247, Lags (5)][lag]. The two tests below have different observables.

[PR #247, Synchrony (2)][sync] gives a positive parity mismatch fraction at *all* shifts of sufficiently large order if a positive fraction of the states are at most a fixed multiple of the minimum. For the distributed obstruction we need only a large set of shifts with pairwise separation. We can allow a polynomial height cutoff in place of a fixed multiple, or drop the mass condition if a height flag is read too.

## 1. Counting near periods

Let $H\ge1$ be an integer. Let $L$ be the set of indices whose states are in a chosen interval of length strictly less than $2^H$, $\alpha=|L|/N>0$. Write
$$
 D(h)=\frac1N\#\{i:w_i\ne w_{i+h}\},\qquad
 d(i,j)=\frac1H\sum_{0\le t<H}\mathbf1_{w_{i+t}\ne w_{j+t}}.
$$
The length-$H$ words at indices of $L$ are distinct. Indeed a common word gives $2^H\mid 3^b(x_i-x_j)$ where $b$ is its number of ones. This works across the end of the period and even for $H>N$.

For $0\le r\le1/2$, put $V_H(r)=\sum_{j\le rH}\binom Hj\le 2^{H h_2(r)}$ with binary entropy $h_2$. Then
$$
       \boxed{\quad \#\{h:D(h)\le\alpha r/2\}\le
                         2 V_H(r)/\alpha .\quad}                  \tag{1}
$$
In fact $\sum_i d(i,i+h)=N D(h)$. For each indicated shift at least $|L|/2$ indices have $i+h\in L$ and $d(i,i+h)\le r$. If $r=0$ use all of them. For each fixed $i$, the number of possible partners $i+h$ is at most $V_H(r)$ by distinctness. Count pairs.

There is a second bound with **no** loss in $\alpha$. Define
$$
 D_L(h)=\frac1{|L|}\sum_{i\in L}
     \begin{cases}d(i,i+h)&i+h\in L,\\1&i+h\notin L.\end{cases}
$$
Then
$$
           \boxed{\quad\#\{h:D_L(h)\le r/2\}\le 2 V_H(r).\quad}   \tag{2}
$$
Count the same pairs, now with **both** indices in $L$. At least half the starts in $L$ have cost at most $r$ and those partners belong to $L$. This cost is symmetric in $h,-h$ since the number leaving equals the number entering and the inner comparison is symmetric. It can be tested by sampling a uniform date in $L$ and a uniform offset in $[0,H)$, reading one membership flag and one bit at the shifted location. If $L$ is tiny the flag may do most of the work. This statement does not establish (1) without the $\alpha$ factor.

## 2. Amplification with nearly a full alphabet

Use either loss $D_*$ and let $B_\delta=\{h:D_*(h)\le\delta\}$. Comparing the indicated observations gives a diagonal $0,1$ matrix with rank fraction $1-D_*(h)$, identity at shift zero. Tensoring $l$ independent comparisons changes the rank to $(1-D_*(h))^l$. Greedily take labels in $\mathbb Z/N$, deleting the translate of $B_\delta$ after each choice. This gives at least $N/|B_\delta|$ labels with every nonzero difference costing more than $\delta$. Discard one label if needed to make the size odd.

Suppose $H\le C\log N+O(1)$ with fixed $C$. For **each fixed** $0<\epsilon<1$, choose $r>0$ with $C h_2(r)<\epsilon/2$. There are at least $N^{1-\epsilon}$ labels for large N with a uniform positive gap

* for ordinary parity if $\alpha$ is bounded below, by (1),
* for the flagged observation at any $\alpha>0$, by (2).

For example a positive fraction of the states may be anywhere below $N^{100}$, with no restriction on the rest, in the first case. In the second take the interval $[1,N^{61}]$ and $H=\lceil61\log N\rceil+1$. For large primitive cycles the interval is nonempty by [Lags (5)][lag], since the odd period is at most $N$ and the minimum is at an odd state. The polynomial minimum bound alone also follows by comparing the total logarithmic correction $O(N/\min x_i)$ with the two-logarithm lower bound used there.

Consequently [MASKS](MASKS.md) applies with $k=\lceil\log N\rceil$ on any such sequence of cycles. A test using the allowed separate cells with mean stable rank at zero tending to one and mean rank at nonzero differences at most $1-D_*(h)+o(1)$ would contradict the exchange input there. This does not require a large divisor of N of any specified type.

There is a sharp direct-sum version. Suppose the hypotheses of [POSTERIOR §1](POSTERIOR.md) with $d\asymp k^2$, summed error $o(1)$, and rank loss $o(1)$ at zero hold. If average rank is at most $1-D_*(h)+o(1)$ for all h, its maximum list size $L_0$ satisfies
$$
                   \log L_0\ \ge\ (1-o(1))\log N.                \tag{3}
$$
Indeed if $L_0\le N^{1-\epsilon}$, take $r$ as above. The posterior difference of that note has point masses at most $L_0/N$ (two independent posterior samples, use the expected maximum atom). Thus it misses $B_\delta$ with probability tending to one. The expected loss at this difference tends to zero by the Hellinger estimate there, a contradiction. A full list of N scalar symbols suffices. Both (3) and the argument with MASKS allow arbitrary auxiliary space.

## 3. A second consequence for the parity process

If $\alpha\ge\alpha_0>0$ and $H\le C\log N+O(1)$, every subsequential local limit of these cyclic parity processes with a uniform origin has entropy rate at least $\alpha_0/C$ bits per step. The $H$-block entropy is at least $\alpha\log|L|$ by conditioning on membership in $L$ and using injectivity there. For each fixed $b$, stationarity and subadditivity give an upper bound $\lceil H/b\rceil$ times the $b$-block entropy. Pass to the limit and then take the infimum over $b$. This concerns an asymptotic sequence, even though each single periodic process has entropy rate zero.

**Open step.** Neither the rank compression nor the positive density of states in a polynomial interval is proved here. A rank test that already reads the total shift is global. Passing from the sparse flagged test to unweighted parity alone would require new control of the high states. The entropy statement does not exclude a positive-entropy local limit.

[sync]: https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/diophantine/SYNCHRONY.md
[lag]: https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/diophantine/LAGS.md
