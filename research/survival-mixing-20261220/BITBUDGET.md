# How many fresh bits are left after the input runs out?

**21 December 2026 · PROPOSED, SOURCE-QUALIFIED.** This uses [Corridors](CORRIDORS.md), [Killed](KILLED.md), and their inputs. The comparison here is in **total variation on the entire new bit string**. The previously revealed information is the odd count and optionally a one-sided survival event. Revealing the full parity history through the bit length already specifies the integer, so that stronger conditional assertion would be false.

## 1. A sharp budget at an ordinary date

Let $X$ be uniform on $[2^n,2^{n+1})$, with $T$ the positive shortcut, $\gamma=\log_2 3,\ \rho=1-\gamma/2$, and $b_i=2Q_i-i$. Fix $1/2<\beta<1$ and any date
$$
            n\le v\le n/\rho-n^\beta .
$$
Use either the original law or that law **conditioned on $b_i\le0$ for all $i\le v$**. This barrier concerns the centered count, distinct from strict growth of the integer. Write $j=Q_v$ and
$$
            H_v=n-v+\gamma j=n-\rho v+(\gamma/2)b_v .
$$
The next $d$ departure bits form a word $W_d$ starting at $T^v X$, in bijection with its bottom $d$ binary digits. In the reference law keep the actual $j$ and draw $d$ independent fair bits. For $d=d(j)$ this is a law on the disjoint union of the allowed rows. Write $\delta_n$ for the total variation from this law, with the count included. This is the mean conditional distance given the count.

For any nonnegative integer slack $g$ take $d=(\lfloor H_v\rfloor-g)_+$. Under **either** input law
$$
   \boxed{\displaystyle
   \delta_n\ll_A (1+g)^{-A}+n^{-A}\quad\text{for every fixed }A,
       \qquad \delta_n\to0\ \Longleftrightarrow\ g\to\infty .}    \tag{1}
$$
Thus the count-dependent length can approach the predicted remaining bit length to within any diverging number of bits. The expectation is over the observed count, with no assertion at exceptional fixed counts.

There is a second, nonadaptive statement. Take deterministic integer $d$ with $(d-n+\rho v)/\sqrt v\to x$ finite. Then
$$
 \boxed{\displaystyle
 \lim\delta_n=
 \begin{cases}
     \Phi(2x/\gamma)&\text{ordinary},\\
     \exp(-2x^2/\gamma^2)&\text{survival},\ x<0,\\
     1&\text{survival},\ x\ge0 .
 \end{cases}}                                                    \tag{2}
$$
The **same** limits hold when the count is omitted from the comparison. For example at $v=n$ the center is $(\log_2 3)n/2$ new bits. The two limits there are $1/2$ and 1. Taking any fixed smaller positive fraction gives error smaller than every inverse power under either law. In contrast taking any fixed larger fraction gives total variation tending to one.

## 2. What is needed from the incoming rows

Use the last strict score record $w$ through date $v$, $s=v-w$, with grade $a$ at the record and state $y=T^w X$. Always use score $11i-20Q_i$. Except at probability $O_A(n^{-A})$ we may take
$$
    s\le M=\lceil\log^2(2+n)\rceil,\qquad
    |b_w|\le \rho n^\beta/(2\gamma),\qquad y>2 .
$$
Indeed this is Corridors §3, and conditioning costs only $O(\sqrt n)$ by the fair reflection formula and Corridors (1). The cut tests use no later history. Write
$$
    D=2^{n-w+\gamma a},\qquad D\ge2^{3\rho n^\beta/4}.
$$
The count and any subsequent bits have weights computed by summing $V_{w,a}(y)/D$ on $D\le y<2D$ as in Corridors (5), using the ordinary record row or the killed row with $k=1+w-2a>0$. The bounded endpoint errors summed over all cuts and grades are negligible. The next $s$ parities must satisfy the nonpositive suffix score, and the barrier if used.

We record a summable refinement of the periodic approximation in Corridors. Let $p_w=1$ in the ordinary case, $p_w=(1+w)^{-1/2}$ in the survival case. For $1\le m\le w/2$ one can choose rows $W_{w,a}$ of period $3^m$ such that
$$
 \sum_a\sup_y |V_{w,a}(y)|\ll p_w,\qquad
 \sum_a\sup_y|V_{w,a}(y)-W_{w,a}(y)|\ll_A p_w m^{-A}.              \tag{3}
$$
The supremum is over integer $y>2$. In the ordinary case expand the recurrence in Corridors (4) with unit factors as a convolution in grade by the fair binomial. For the killed case use Killed §3 with $F_i$ in place of $E_i$, and sum over $k$ instead of $a$. Keep errors at dates $i\le m$ for $W$. For each $i$ the unrestricted grade error has at most $i+1$ entries, each $O_B((1+i)^{-B})$. In the killed expansion the error at each intermediate distance $r$ has at most $2i+1$ possible final distances with the same bound. The half-line kernel from one at time $w-i$ has sum $O((1+w-i)^{-1/2})$ by reflection, uniformly $O(p_w)$ for $i\le w/2$. Terms with $i>w/2$ cost any inverse power of $w$. Summation proves (3), including the first bound by summing from zero.

After prescription of the record, the fair proportion of $s$-letter suffixes passing the score test is $O(e^{-c s})$ by the final count alone. On the actual interval $[D,2D)$ the parity bijection gives this same upper bound up to a factor two since $2^s\ll D$. Thus (3) bounds the cost of all cuts $s>S$ through $M$ by $O(p_v e^{-c S})$. It also bounds the error on replacing all rows by their short trit versions by $O_A(p_v m^{-A})$, even if we retain every subsequent bit. Indeed these absolute errors are integrated only on the allowed $s$-letter suffixes. The normalization in the survival case is comparable to $p_v$.

## 3. A coupling on each retained cut

It suffices to prove the upper bound when $g$ is large and $g\le n^{1/4}$, since projecting each word to a shorter prefix is contractive. Larger $g$ can use $n^{1/4}$ rounded down with an increased exponent. Take $m=S=\lfloor g/10\rfloor$. On a retained cut fix the entire allowed suffix of length $s$, with count $a'$. Its binary residue class for $y$ is fixed. Then $j=a+a'$ and
$$
 H_v=\log_2 D-s+\gamma a',\qquad
                3^m 2^{s+d}/D\le 2^{-g+\gamma(m+s)} .
$$
Here $H_v>g$ for large $n$. On a full period $3^m2^{s+d}$ the trit row is independent of the binary residue by coprimality, and the $d$ further parity bits are exactly uniform after the prescribed $s$ bits. On the incomplete end of the interval the sum-norm error for this suffix relative to using the full-period average is at most
$$
        C \sup_y|W_{w,a}(y)|\,2^{-s} 3^m2^{s+d}/D .
$$
Indeed the end holds at most $3^m2^d$ launches of that suffix, and the expected count at the period mean satisfies the same bound. The estimates use absolute values and allow signed approximants. Sum over suffixes, cuts and grades using (3) and the exponential score bound. This gives $O(p_v 2^{-g/2})$. On the ideal signed rows the output is exactly the product of their count marginal with the respective uniform words. Replacing that marginal by the true one costs at most the same aggregate approximation error by contraction. Normalizing proves the upper bound in (1). The same proof works on any chosen count rows with $d(j)\le H_v-g$, with sum errors before renormalizing those rows.

## 4. Why the budget is sharp

By Corridors applied at each final count, the count law here agrees in sum norm to every inverse power with the fair law, using the same conditioning if present. Thus $b_v/\sqrt v$ converges to the standard normal in the unconditioned case, and to minus a Rayleigh variable with density $r e^{-r^2/2}$ for $r>0$ in the conditioned case. The latter follows directly from the reflected kernel in Killed §3 divided by the survival probability. Also $\{\gamma j\}$ becomes uniform on the circle under either law. Indeed on each central compact range the local probabilities are continuous profile weights on the mesh $1/\sqrt v$ up to $o(1/\sqrt v)$ uniformly, by Stirling and reflection. Truncate the tails and use irrational rotation, approximating the weights by step functions.

We will use the approximation
$$
              T^v X/2^{H_v}=X/2^n+o_{\Pr}(1)                     \tag{4}
$$
under both laws. At the cut the additive error in $y$ is bounded absolutely by Flux §2. The $s$ subsequent steps cost at most $2^{O(M)}$ in additive error. On the retained cuts $2^{H_v}$ exceeds that by a factor tending to infinity. In addition, $X/2^n$ is asymptotically uniform on $[1,2]$ independently of the count, in mean conditional distribution-function distance. To check this last assertion, restrict (5) of Corridors to any fixed subinterval of the octave. The $y$ interval is restricted in the same proportion, with the same $O(1)$ endpoint errors. Period averaging gives the same factor times the full main term with the same negligible errors. This applies with each prescribed count as an additional terminal test, and sums over only $v+1$ counts. A finite grid then gives the assertion, including after conditioning.

For (1), pass to a subsequence where $g$ is a fixed integer if it does not diverge. Decode the sampled word back to the fractional residue $[T^v X]_{2^d}/2^d$. Under the reference distribution it is uniform on the dyadic grid. Given $j$, put $\theta=2^{H_v-d}=2^{g+\{\gamma j\}}$ on typical rows. By (4) and the preceding independence, the mean conditional expectation of the character $\exp(2\pi i T^v X/2^d)$ differs in mean absolute error by $o(1)$ from
$$
                       \int_1^2 \exp(2\pi i\theta z)\,dz .
$$
Its modulus is $|\sin(\pi\theta)|/(\pi\theta)$ and has strictly positive average over the limiting fractional part. Since the reference character mean is zero for $d>0$, total variation stays bounded below. This uses the count in the test.

For (2), on rows with $H_v\ge d+v^{1/4}$ use §3. Rows with $H_v\le d-v^{1/4}$ give a matching lower bound even without knowing $j$. By (4) the decoded fraction is below $3\cdot 2^{-v^{1/4}}$ there except on negligible probability, an event of vanishing reference probability. The remaining rows have vanishing probability by continuity of the two count limits. Hence the limit is the probability that the limiting $b_v/\sqrt v$ is less than $2x/\gamma$, as asserted. Diverging offsets on this scale follow by monotonicity.

The result explains a distinction relevant to [Gate](GATE.md). A long block regenerated after date $v$ consumes the remaining physical bit length at rate one per observation. The predicted arrival at small integers is about $H_v/\rho$ steps away. Iterating this comparison with a fixed previously revealed full history would exceed the available entropy.

## 5. Through the nominal arrival date, including possible escapes

There is a stronger ordinary conclusion in the critical window. Write $L_n=n/\rho$. Suppose $v=L_n+O(\sqrt n)$, $d=d(n)$ is deterministic and $2^d/\sqrt n\to\infty$. Then, with or without the count,
$$
    \boxed{\displaystyle
    \delta_n=\Phi\left(\frac{2(d-n+\rho v)}{\gamma\sqrt v}\right)+o(1).}  \tag{5}
$$
In particular at $v=\lfloor L_n\rfloor$, even for a block of only $\lceil\log_2 n\rceil$ bits the limit is **one half**. This conclusion allows escaping orbits of arbitrary speed. Here we need the ordinary input law, without a barrier.

To prove it split at $J$, the last strict score record above 2. If $J<v$, then up to arbitrarily small probability $T^v X$ belongs to a deterministic list of $O_\epsilon(\sqrt n)$ states. Indeed the terminal belongs to a fixed finite set and $|J-L_n|=O_\epsilon(\sqrt n)$ by [Octaves (1)][lateoct] and the summable terminal bound. Use that many steps of **each** forward path from this list. The actual integers could be huge. Their next words still form a set of vanishing reference probability.

Put $g=\lfloor n^{1/4}\rfloor$. For any real $b\ge g$, the ordinary mass of $J\ge v,\ H_v\ge b$ equals
$$
     \Pr_{\rm fair}(n-\rho v+(\gamma/2)S_v\ge b)+o(1)             \tag{6}
$$
uniformly in $b$, where $S$ is the fair walk. Moreover for $b\ge d+g$ the actual subprobability of the count and next word there is within $o(1)$ in sum norm of its count marginal times fair words. To check these assertions use the same last record $w$ through $v$, dropping $s>M$ on $J\ge v$ by the long-gap argument of Corridors. When $s\le M$ and $H_v\ge b$ we have $\log_2 D\ge b-\gamma M$. Any extra paths counted on dropping $J\ge v$ have $w=J$, a terminal of size at least $2^{b-\gamma M}$ by the lower affine bound. The terminal tail makes this negligible. Now average at the cut using $m=\lfloor n^{1/8}\rfloor$ in (3). For (6) the binary period needed is $2^s$. For the word assertion it is $2^{s+d}$ and $3^m2^{s+d}/D\le2^{-g+\gamma(m+s)}$. The period means give the fair prefix with the same count restriction and a fresh word. Summing the negligible errors as in §3 proves both claims, since the fair suffix score also excludes $s>M$ except on negligible mass.

Octaves (1) summed over terminals gives
$$
    \Pr(J\ge v)=1-\Phi\left(2(\rho v-n)/(\gamma\sqrt v)\right)+o(1).
$$
Comparing with (6) at $g$ shows the part with $J\ge v,\ H_v<g$ is negligible. Above $g$ an interval of width $2g$ in $H_v$ has negligible mass by (6). In particular the region between $d-g$ and $d+g$ on $J\ge v$ is negligible. On the lower part $H_v<d-g$ with $J\ge v$ and $s\le M$, the bounded additive error at $w$ gives $T^v X\le 2^{H_v+1}+2^{O(M)}$. When $H_v\ge g$ this makes the decoded fraction at most $3\cdot2^{-g}$ for large $n$. The low part is empty there if $d<2g$. Use the union of this small-residue test with the list for $J<v$ for a lower bound. Both tests ignore the count. On the complementary high part we have the fresh-word comparison above. The two bounds agree, giving (5) by the binomial normal approximation.

[lateoct]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/OCTAVES.md
