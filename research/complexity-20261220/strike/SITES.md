# The longest repeated block under the balanced congruence

**PROPOSED, under the inputs of [Bridge](../signed/BRIDGE.md).** Write $N=2m$. Use the length-N binary words in Bridge (1), with m ones, two final zeros and $D(w)\equiv 4^m\pmod{3^m}$. Here $D(w)=\sum_{r=1}^m 2^{i_r}3^{m-r}$ for ones at $0\le i_1<\cdots<i_m<N$. Give a word probability proportional to $(1-D(w)/2^N)^{-1}$. Write $L(w)$ for the largest length of two identical contiguous blocks at distinct starts, allowing overlaps. With base-two logarithms,
$$
                    \boxed{\displaystyle
              \frac{L(w)}{\log N}\longrightarrow 2
                     \quad\text{in probability}.}                 \tag{1}
$$
This is the same threshold as for independent fair bits. It holds for the **whole** selected word. It also holds under the uniform law on the selected words, since the weight is bounded above and below by absolute positive constants. Section 5 gives the sharper probability $\Pr(L(w)<L)=\exp(-N^2 2^{-L-2})+o(1)$ at $L=2\log N+O(1)$ for both laws. This gives no estimate for the total mass from below beyond the positivity already in Bridge. Tests based on long repeated blocks can thus miss a fixed deficit in that mass.

## 1. Rows and notation

Use $T(2u)=u$, $T(2u+1)=3u+2$, first hit $\tau$ of 1, $Q_t$ the number of odd departures before t and positions numbered from zero. Let
$$
      u_{t,j}(A)=\sum_{\tau(x)=t,\ Q_t(x)=j,\ A}1/x,\qquad
      u_{t,j}=u_{t,j}(\text{all}),\qquad R_{t,j}=2^t3^{-j}.
$$
Here A is any event on the t departure bits. By Bridge §§1–3 the desired weighted probability is $u_{N,m}(A)/u_{N,m}$, and we use the following four facts from there.

* $u_{N,m}\asymp N^{-1/2}$ since the basin of 1 has positive density under the written inputs.
* At every first arrival $R_{t,j}/K\le x\le R_{t,j}$ for some fixed K.
* On $I_t=[.4t,.6t]\cap\mathbb Z$, $g_t=\sum_{j\in I_t}u_{t,j}$ is bounded.
* The total mass of the incoming boundary terms
$$
               s_{t,j}=\frac12\sum_{r\in\{j-1,j\}\setminus I_{t-1}}u_{t-1,r}
            \qquad (j\in I_t)
$$
over $t>20$ is finite.

Our two steps are to observe a bounded number of early blocks while retaining a future test, and to transfer to all remaining positions by prefixing one bit at a time. The transfer needs no rate of decay for the tail of the last sum.

## 2. Conditional estimates at early positions

Fix $j\in I_t$, write $R=R_{t,j}$, and fix $d\in\{.005,.02\}$. Put $H=\lfloor dt\rfloor$. In at most four intervals in $[0,H)$ whose last end is at most $H-.001t$, prescribe k distinct departure bits, filling the intervals, with $k=O(\log t)$. Let P denote this prescription. For any test F of $(Q_H,T^H x)$ taking values in $[0,1]$ and supported on $(\tau,Q_t)=(t,j)$, we claim
$$
  \sum_{R/K\le x\le R}\frac{1_P F}{x}
       =(1+o(1))2^{-k}\sum_{R/K\le x\le R}\frac{F}{x}
                       +O_B(t^{-B})                               \tag{2}
$$
for every fixed B. All estimates are uniform including the positions, test and grade, with the bound on $k/\log t$ fixed. For example F can require $(\tau,Q_t)=(t,j)$ and any condition on the departure word from H onward. Indeed $\tau=t$ is equivalent to $T^{t-2}x=4$ for $t\ge2$.

First take x uniform on the integer interval $[0,V_0)$, with $R/(2K)\le V_0\le R+1$. We prove (2) with both sums replaced by expectations. This implies (2) by positive integration of the initial-segment sums, since F vanishes below $R/K$ and $1/x=1/R+\int_x^R s^{-2}\,ds$ on the required range. The total integrated absolute error is $O_B(t^{-B})$ because $V_0=O(R)$ and K is fixed.

### A comparison keeping the observed intervals

Take disjoint observed intervals by merging overlaps. In the gaps before, between and after them, in order, use exponents from
$$
                .00001,\quad .0001,\quad .001,\quad .01,\quad .1 .
$$
Use the first $r+1$ exponents when there are r intervals. For a gap assigned exponent $\alpha$ put $l=\lfloor t^\alpha\rfloor$. A gap of length at least l is split into blocks of lengths between l and $2l$. Call these refresh blocks. Shorter gaps and the observed intervals are direct blocks, omitting empty gaps. The last block is always a refresh block.

Use an input of the form $3^a U+b$ with $0\le b<3^a$ and U uniform on the integers $[0,V)$, initially $a=b=0$. In each block of length h use h new independent fair bits w, write $q=|w|_1$, keep q and in a direct block retain all its bits. Change parameters as follows.

* For a refresh block use [Renewal §2](../flip_audit/RENEWAL.md) with
$$
   a'=\lfloor h^{1/10}\rfloor,\quad
   b'=2^{-h}D(w)\bmod 3^{a'},\quad
   V'=\lfloor V3^{a+q-a'}/2^h\rfloor.
$$
Here the power of two uses the modular inverse. Keep only the count and the new input law. The error for their use in place of the actual count and endpoint is $O_C(h^{-C})$ in total variation for every fixed C. Noncentral refresh counts may be treated as errors. For each such block $a\le h^{1/5}$ for large t. Inside a long gap the preceding refresh gives this directly. At the start of a new gap, a previous shorter gap, a previous refresh, and any intervening direct observations together can contribute at most $O(t^{\alpha/10}+\log t)$ to a, by the factor ten between successive exponents.
* For a direct block take
$$
     a'=a+q,\quad V'=\lfloor V/2^h\rfloor,\quad
     b'=T^h(3^a u+b)\bmod 3^{a'},
$$
where $u\in[0,2^h)$ is the unique residue giving w. Its existence follows from the parity bijection and the odd multiplier. The true residue of U is within $O(2^h/V)$ of uniform in total variation. Given the residue u, write $U=u+2^h W$. The actual endpoint is $3^{a'}W+T^h(3^a u+b)$ with W uniform in an initial segment of length $V'+O(1)$. Reducing the last term modulo $3^{a'}$ shifts the segment by at most $2^{O(h)}$, by the affine formula and $D(w)\le3^h$. Replacing it by $[0,V')$ thus costs $O(2^{O(h)}/V)$, jointly with the retained bits.

The available V remains exponentially large. Indeed $\log V_0\ge(1-.6\log 3)t-O(1)$, every elapsed time is at most $.02t$, and $a=O(t^{.1}+\log t)$. In the updates the unfloored values telescope to
$$
                   V_0\,3^{Q_s-a}/2^s
$$
at each block end s, where $Q_s$ is now the sampled cumulative count. These ideal values are at least $2^{.025t}$ for large t, so the rounding changes them by a relative $O(t2^{-.025t})$ at most by induction. In particular $V\ge2^{h-1}$ as required. The errors sum to $O_B(t^{-B})$ since every refresh length is at least $\lfloor t^{.00001}\rfloor$. The comparison is valid by successive substitution from the first block onwards, testing the remaining actual path on the substituted endpoint. The model retains no early bits inside a refresh block.

Let $h_*$ be the last block length. After replacing the final V by the floor of its ideal value at an exponentially small additional cost, the conditional law of the endpoint depends only on $Q_H$ and the last block bits. Given these and specifically given $q_0=Q_{H-h_*}$, the preceding sampled bits are uniform with that count. Except at superpolynomially small probability, $|q_0-(H-h_*)/2|\le t^{.6}$. For such counts the chance of P is
$$
       2^{-k}\left(1+O(kt^{-.4}+k^2/t)\right)
$$
by sequential sampling without replacement. This applies before averaging against any nonnegative endpoint test. Returning to the true pair law both with and without P proves (2).

### A match starting early

Take $i<i'$ with $0\le i\le .002t$ and $i'+l\le t$, $l=O(\log t)$. The harmonic mass in the row of an equality of the two l-blocks is
$$
             (1+o(1))2^{-l}u_{t,j}+O_B(t^{-B}).                   \tag{3}
$$
For $i'\le.01t$ use (2) with $d=.02$, retaining both intervals. For fair bits the equality probability is $2^{-l}$ even in an overlap, since each successive bit of the second block is then prescribed by a strictly earlier one. For $i'>.01t$ use $d=.005$ and retain the first interval. For each possible first word include equality of the second interval to that word in F. Summing the estimates gives (3), since these future tests partition the row event. The sums of absolute errors in both uses cost at most a polynomial factor, absorbed by increasing B.

## 3. Keeping the terminal region

Fix $L=\lceil(2+\epsilon)\log N\rceil$, choose $c=.001$, and let $v_{t,j}$ be the harmonic mass within the row of a match of length L whose earlier start is at least $\lceil ct\rceil$. This is defined on all grades and is zero for $t\le L$. It is important to bound a **union** of matches in this definition, because the boundary inputs are only known to be summable.

Prefix one step to a path counted at date $t-1$. An inherited match then qualifies at date t, since $1+\lceil c(t-1)\rceil\ge\lceil ct\rceil$. For the inherited event the central recurrence of Bridge §3 still applies. In detail, the even predecessor contributes half the old mass. The odd predecessor uses grade $j-1$ and weight $3/(2y-1)$ on $y\equiv2\bmod3$, which can be replaced by $3/(2y)$ with exponentially small total error. All relevant y are in $[R'/K,R']$ with $R'=R_{t-1,j-1}$ and $\log R'\gg t$. The event on y, including grade and first arrival, is a test of the count and endpoint at $s=\lfloor c(t-1)/2\rfloor$, because the inherited test starts after that date. Apply [Renewal (14)](../flip_audit/RENEWAL.md) at s in intervals of length $2^s$. A final shorter piece costs $O(2^s)$ before weighting. Partial summation therefore allows replacement of $3\,1_{y\equiv2\bmod3}$ by 1 at error $O_B(t^{-B})$, uniformly over L.

A new match can have only one possible first start, $\lceil ct\rceil$, and at most t second starts. Use (3) with $l=\min(L,\lceil5\log t\rceil)$ to bound these from above. Consequently for $j\in I_t$, $t>L$ and large N,
$$
 v_{t,j}\le \tfrac12(v_{t-1,j}+v_{t-1,j-1})
       + C t(2^{-L}+t^{-5})u_{t,j} + C t^{-6}.                  \tag{4}
$$

Iterate inside the strip with the killed fair walk kernel G of [Heat §4](../signed/HEAT.md). Outside contributions are at most the original $s_{t,j}$. At the center $(N,m)$, multiply by $\sqrt N$. The normalized kernel $\sqrt N\, G_{t,j}(N,m)$ is bounded absolutely at incoming boundary sites by Heat §4, so these inputs cost at most $C\sum_{t>L,j}s_{t,j}=o(1)$. At arbitrary sites the normalized kernel is bounded by $C\sqrt{N/(N-t+1)}$ by the unrestricted binomial maximum. Since $g_t$ is bounded, the remaining terms in (4) cost at most
$$
 C\sum_{t=L+1}^N \sqrt{\frac N{N-t+1}}\left(t2^{-L}+t^{-4}\right)
                    =O(N^2 2^{-L}+L^{-3})=o(1).
$$
Here the weights are bounded through $N/2$ and their total is $O(N)$. Thus $v_{N,m}=o(u_{N,m})$. Earlier starts in $[0,\lceil cN\rceil)$ cost $o(u_{N,m})$ as well by (3) directly at N and a union bound over at most $N^2$ pairs. This proves the upper half of (1).

## 4. Producing a match

Now let $L=\lfloor(2-\epsilon)\log N\rfloor$ for $0<\epsilon<1$. Take disjoint consecutive blocks of length L in the first $\lfloor cN\rfloor$ positions and count matching unordered pairs. Under fair bits their indicators are pairwise independent even when pairs share one block, by conditioning on that block. Each probability is $2^{-L}$. Under the selected law, every individual probability and every two-pair intersection differs from its fair value by a relative $o(1)$ uniformly, by (2) for at most four intervals at $d=.005$. The absolute errors after summing over prescriptions and dividing by $u_{N,m}$ are negligible to any fixed inverse power. The mean is therefore of order $N^\epsilon/(\log N)^2$ and the variance is little-oh of the squared mean. Chebyshev's inequality proves existence with probability tending to one. This proves (1).


## 5. The probability at the exact threshold

Here is a sharpening of (1). For any integer $L=2\log N+O(1)$, under **either** the weighted or the uniform law on the selected words,
$$
              \boxed{\displaystyle
   \Pr(L(w)<L)=\exp(-N^2\,2^{-L-2})+o(1).}                        \tag{5}
$$
The extra factor $1/2$ compared with the expected number of matching pairs comes from counting a run at its first position only. Retaining L in (5) avoids a rounding ambiguity of constant size.

For the uniform law replace $1/x$ in $u_{t,j}$ by $1/R_{t,j}$. The normalization, bounded row sums and summable boundary inputs of §1 follow from comparison within factors K. The argument of (2) uses just the unweighted initial segment ending at R in this version. In (4) an even predecessor multiplies the normalized weight by $1/2$ and an odd one by $3/2$ on the prescribed class. Thus the same discrepancy bound applies and the argument through §3 holds with these weights.

### Arbitrarily many fixed intervals away from the end

Fix $0<\delta<1/2$ and $N'=\lfloor(1-\delta)N\rfloor$. Under the selected law, on **any fixed number** of intervals in $[0,N')$ of total length $O(\log N)$ the probability of any event on those bits agrees with the fair-bit probability up to a uniform relative $o(1)$, with zero events having zero probability.

Indeed repeat §2 with $t=N$, $j=m$, $H=\lfloor(1-\delta/2)N\rfloor$. Choose as many gap exponents as needed by ending the list at $.1$ and dividing by ten at each step backwards. The list is fixed before N tends to infinity. Now control the available V on the sampled paths with
$$
             \max_{s\le H}|Q_s-s/2|\le N^{.6}.
$$
These paths have ideal log sizes at least
$$
    (1-\tfrac12\log 3)(N-H)-O(N^{.6}+\log N),
$$
a positive multiple of N for large N. This uses $\log V_0=\log R+O(1)$ in the balanced row. Thus all the estimates apply. To justify the comparison on good paths, stop the model if the displayed count bound fails at a block end, counting this as error. The chance of stopping is superpolynomially small by the fair-bit tail bound. Before each stop the comparison at the next block is valid using the available input size. Even one arbitrary new count could change that log size by only $O(N^{.1}+\log N)$. Hence the accumulated comparison error remains smaller than every inverse power. For the final conditioning calculation one can use the unstopped fair bits, paying the stopping probability again. This proves (2) for the enlarged set of intervals. Divide by the central mass $\asymp N^{-1/2}$. Each prescribed pattern has fair probability at least an inverse power, so the absolute error is absorbed into the relative error. Summation proves the assertion for arbitrary events on the intervals.

### Matches meeting the remaining suffix

A match of length L with second block extending beyond $N'$ has its second start within the last $D=N-N'+L$ dates. In §3 impose this additional test on the second start at each t, using the same D throughout. Prefixing preserves the distance to the end, and the inherited event remains a test after the short initial gap. There are at most $\min(t,D)$ possible second starts per new first start, so the term $t2^{-L}$ in (4) becomes at most $D2^{-L}$. The normalized sum of these terms is $O(ND2^{-L})$. The same change applies to the direct estimate on starts below $\lceil cN\rceil$. The boundary and error terms still cost $o(1)$. Thus the chance of **any** match meeting this suffix is $O(\delta)+o(1)$, with the implied constant in $O(\delta)$ independent of $\delta$.

### Counting beginnings of runs

Work inside $[0,N')$. By the interval estimate the probability of a match with first start zero or start separation at most $L^2$ is $O(N(1+L^2)2^{-L})=o(1)$. Any other match can be extended backwards until its preceding bits differ or its first start is zero. Count pairs of starts $1\le i<j\le N'-L$ with $j-i>L^2$ such that
$$
          w_{i-1}\ne w_{j-1},
       \qquad w_{[i,i+L)}=w_{[j,j+L)} .
$$
Call this count Z. For each fixed $r\ge1$ its r-th falling factorial moment is
$$
       \mathbb E[Z(Z-1)\cdots(Z-r+1)]
                     =\left((N')^2 2^{-L-2}\right)^r+o(1).        \tag{6}
$$

To verify (6), sum over ordered r-tuples of distinct pairs. Each summand uses at most $2r$ intervals of length $L+1$, so we can calculate with fair bits by the uniform relative estimate above. When all these intervals are disjoint the number of tuples is $(1+o(1))((N')^2/2)^r$ and each probability is $2^{-r(L+1)}$.

For the other tuples, group the $2r$ starts into clusters by joining any two at distance at most L and taking connected components. With b clusters there are $O_r(N^b L^{2r-b})$ tuples, by choosing one start per cluster and placing the others within $2rL$ of their representatives. Draw a graph on the clusters with the r pairs as edges. No edge is a loop for large N because $L^2>2rL$. Distinct clusters use disjoint bits.

For a connected component of v clusters, its probability is at most $2^{-(v-1)L}$ by retaining a spanning tree, revealing the root, and requiring one specified length-L word in each successive child. For $v\ge3$ multiplication by $N^v$ still leaves a bound of order $N^{2-v}$. For $v=2$ with two or more edges we have the stronger bound $2^{-2L}$. Indeed take two pairs and let a and b be the signed displacements between their first starts and between their second starts, respectively. If $a=b$ with $|a|\le L$ the required preceding mismatch of the later pair contradicts the earlier equality. If $a=b$ and $|a|>L$ the equalities use disjoint bits. If $a\ne b$, the $2L$ bit equalities form a forest on the bit positions. Each of the two sets is a matching between the two clusters. A cycle would have to alternate, translating positions on one side by the same nonzero $a-b$ or $b-a$ every two edges. In a forest each edge costs a factor $1/2$. This proves the stronger bound.

The remaining component type, two clusters and one edge, contributes at most $2^{-L}$ against $N^2$. If **all** components have this type then all extended intervals are disjoint. Otherwise at least one negative power of N is saved, absorbing the fixed power of L. This proves (6).

By the finite inclusion-exclusion bounds for $\Pr(Z=0)$ and (6), this probability is $\exp(-(N')^2 2^{-L-2})+o(1)$. Indeed truncate at successive even and odd orders and then let the orders grow, using boundedness of the exponential parameter. The difference between the exponent here and in (5) is $O(\delta)$. The suffix estimate now gives (5) on sending $\delta$ to zero.

[Finite checks](check_surgery.py) include the inheritance and front rounding identities through length 11 with a faster moving front, plus 5,432 overlap checks for the two-pair argument. They do not test the estimates from Renewal, the summability in Bridge or any asymptotic conclusion.

