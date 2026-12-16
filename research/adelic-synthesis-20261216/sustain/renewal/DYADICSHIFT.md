# An ordinary-source transfer for shifts sharing binary digits

**PROPOSED, conditional on the pair estimate and joint trit input of [Prefix](PREFIX.md), and on [Tuples](TUPLES.md) for the lower bound.** This is an ordinary-integer analogue of the initial shared-parity calculation in [Haar offset §5](HAAROFFSET.md). Here the endpoint on a fixed word is sampled in a ternary progression. We remove this restriction before continuing the comparison.

## 1. An identity up to a vanishing error

Keep $X=B2^R$, $B,R\to\infty$, the fixed-factor shell $[c_1X,c_2X)$, and k fixed as in Tuples. Write $C_B(X;\mathbf D)$ for the probability that the paths from $x+D_i$ for uniform integer x on that shell have a common integer before any of them first enters $[1,B]$. Equivalently one may use throughout the probability that their k first arrivals exist and are equal. Fix $0<a<1$. Assume
$$
       D_i=2^m h_i+e_i,\qquad
       m/R\to q\in(0,1-a],\qquad
       \log_2(2+|e_i|)=o(R),\qquad
       \log_2(2+|D_i|)\le(1-a)R+o(R)
$$
with all displayed offsets and m integral. Let $p\sim\operatorname{Bin}(m,1/2)$, $G_p=3^p2^{-m}$. We have
$$
    \boxed{\qquad C_B(X;\mathbf D)
           =\mathbb E_p C_B(G_pX;3^p\mathbf h)+o(1).\qquad}                  \tag{1}
$$
With $d=2-\log_2 3$ and $b_k$ of Tuples (1), this gives
$$
     \boxed{\qquad
          \liminf C_B(X;\mathbf D)\ge b_k\left(\frac a{1-dq/2}\right)
                            > b_k(a).\qquad}                                  \tag{2}
$$
For example take $m=\lfloor(1-a)R\rfloor$ and any fixed list of integers $h_i$, allowing zero. The bound applies to the tuple $x+2^m h_i$ even with additional perturbations of size $2^{o(R)}$. Section 4 includes shifts obtained by dividing the large common step by a power of three and rounding.

## 2. Removing the ternary restriction

Changing a launch by $e_i$ costs $o(1)$ in the probability in (1). Indeed apply [Two groups (2)](../dual/TWOGROUP.md) at gap zero to each pair through $\lfloor R/4\rfloor$ shortcuts on a fixed-factor shell. All these initial segments stay above B and the integer source contains many binary periods. For the meeting event we use the following elementary fact. Removing any initial segments strictly before the cutoff from the lists leaves the existence of a common integer unchanged, provided their new starts too are above B. In fact if there was a common state, the common tail from that state is followed by all paths. Any removals going beyond that state still leave a common state, by taking the latest of the new positions on this tail. This also covers infinite lists. Thus the early merger comparison suffices for both observables.

We can now take $e_i=0$. Through the first m steps all k parity words coincide with that for x. The tested states remain above B by $Tz\ge z/2$ and $R-m\gg R$. On a fixed word of m bits with p ones,
$$
             T^m x=G_p x+A,\qquad
             T^m(x+2^m h_i)=T^m x+3^p h_i ,
$$
where $A\ge0$ is the intrinsic affine correction. Write $F_p(y)$ for the indicator in (1) on the new launches $y+3^p h_i$. On the full progression for this word the endpoint y runs through a single class $A\bmod 3^p$, by [Prefix (7)](PREFIX.md). Replace the exact endpoint interval by
$$
                         I_p=[c_1G_p X,c_2G_p X).
$$
On each word the cost in number of endpoints is $O(1+A/3^p)=O(1)$, since $A/3^p\le\sum_{r=1}^m 2^{-r}\le1$ from the forward affine expansion. Summing over all words costs $O(2^m/X)=o(1)$ after normalization. All displaced arguments on $I_p$ remain positive and comparable to $G_pX$ since $|2^m h_i|=o(X)$.

Use the subprobability $\mu_p(z)=\Pr(p_m=p,\ A\equiv z\bmod 3^p)$ on a complete binary period and extend it periodically. Thus up to $o(1)$ the original probability is
$$
                 \sum_p \frac1{|I_p|}
                          \sum_{y\in I_p\cap\mathbb Z} 3^p\mu_p(y) F_p(y),
                                                                                \tag{3}
$$
where $|I_p|$ is the real length. Indeed $3^p/|I_p|=2^m/((c_2-c_1)X)$. There are $\asymp X/2^m$ complete periods in each interval. Dropping $|p-m/2|>m^{2/3}$ costs $o(1)$ by the binomial tail.

Let $l=\lfloor m^{1/4}\rfloor$. Replace $\mu_p$ for each remaining p by its average over lifts from modulo $3^l$. By [Prefix (9)](PREFIX.md) the sum of the absolute errors in (3) is
$$
                  \ll_A\sum_{|p-m/2|\le m^{2/3}}m^{-1/2}(1+l)^{-A}
                        =o(1)
$$
for sufficiently large A. This is where the joint trit and clock estimate is used. The remaining weight at each p is a mixture of uniform progression weights modulo $3^l$ with total mass $\Pr(p_m=p)$.

For each of those progression restrictions the average of $F_p$ differs by $o(1)$ from its uniform integer average on $I_p$, uniformly in the residue. To see this compare one residue with any other by a translation of size at most $3^l$. Its end cost is $O(3^l/|I_p|)$. The k pairs of translated launches have gap zero initially, and the binary digits of y through $\lfloor(R-m)/4\rfloor$ steps are uniform up to negligible error on each progression. Indeed 3 is odd and $|I_p|\gg B2^{R-m}$, while $\log_2(3^l)=o(R)$. All these segments stay above B and the failure bound is $O_k(\sqrt{(1+l)/(R-m)})=o(1)$. Thus every residue average is within $o(1)$ of every other. This proves (1) by summing (3).

## 3. The stronger lower bound and a failure of universality

The available rank at $G_p X$ is
$$
                r_p=R-m+(\log_2 3)p=(1-dq/2)R+o(R)
$$
uniformly on the central counts of §2. There $\log_2(2+|3^p h_i|)\le r_p-aR+o(R)$, since $q\le1-a$. By [Tuples (1)](TUPLES.md) at these ranks we obtain (2), using subsequences for uniformity over the central counts. Strict inequality follows from the strict increase of $b_k$.

A separate consequence of (1) is that **the typical formula cannot hold for every individual ordinary shift**. Take $k=2$, $h_1=0,h_2=1$, $e_1=e_2=0$, $m=\lfloor(1-a)R\rfloor$ and $a'=a/(1-d(1-a)/2)$. Put $P(z)=(2/\pi)\arcsin\sqrt z$ and $\delta=(P(a')-P(a))/3>0$. For all large R at least one of the following occurs.

* The probability for shift $2^m$ at X differs from $P(a)$ by at least $\delta$.
* For some $|p-m/2|\le m^{2/3}$, the probability for shift $3^p$ at $G_p X$ differs from $P(a')$ by at least $\delta$.

Otherwise (1) and the negligible binomial tails would contradict the definition of $\delta$. In the second case the shift satisfies $1-\log_2(3^p)/r_p\to a'$ uniformly on the indicated counts. Thus a uniform assertion of the [Offsets](../dual/OFFSETS.md) typical formula fails even on the union of the powers of two and of three. This argument does not determine which family fails that formula.

## 4. Rounding after division by a power of three

Bound (2) also holds if
$$
                 D_i=2^m3^{-l_i}h_i+e_i,
                \qquad l_i\in\mathbb Z_{\ge0},\qquad l_i=o(R),
$$
where $D_i,h_i$ are integers, the errors may now be real, and the size conditions in §1 remain unchanged. Put $l=\max_i l_i$ and $\lambda=(3/4)^l$. Changing x to a uniform real point in the same shell with floors on the integer launches costs only the source end cells. By [Arcsine (4)](ARCSINE.md) we may replace $\lfloor x+D_i\rfloor$ by $\lfloor\lambda(x+D_i)\rfloor$, with error $O_k(\sqrt{(1+l)/R})$ in the probability. The proof there gives actual pair mergers with the intervening states above B, as $l=o(R)$. These comparisons hold throughout a slightly enlarged fixed-factor interval covering every translated shell.

At the scaled source $X'=\lambda X$ we can therefore use integer shifts $2^{m-2l}3^{l-l_i}h_i$ with only $2^{o(R)}$ additional errors. Indeed the only other changes are $\lambda e_i$ and floor rounding. Remove them by the same pair bound as in §2, allowing both possible integer parts of each real displacement. The new available rank is $R-dl\sim R$ and $(m-2l)/(R-dl)\to q$. Applying (2) proves the extension.
