# What produces a large value, and at which depth?

**PROPOSED.** This strengthens the [tail estimate](GREEN.md). The products along different first branches are highly dependent. A fixed initial segment can be replaced by an initial segment of length proportional to the logarithm of the threshold, with an error in **total variation**. We give a Gaussian law for the depth and a prediction result on the original positive integers. These use the two preceding notes and elementary probability.

## 1. Claims

Use the notation of [Green](GREEN.md). Take either Haar y or a uniformly chosen odd integer $Y\le y<2Y$ with $u\le Y^{1/25}$. Condition on $G(y)>u$ as $u\to\infty$. Given y, sample an incoming word W with probabilities
$$
     \Pr(W=w\mid y)=r_w\mathbf1_{C_w}(y)/G(y).
$$
The empty word is allowed. At an ordinary endpoint this is a random **actual path**, read backward. Let D be its number of odd steps. Put
$$
     t=\log u,\qquad a=t/m,\qquad b=\sqrt{v t/m^3},\qquad
     v=\operatorname{Var}_{p_g}(\log r_g)=\tfrac49(\log4)^2.
$$

1. $(D-a)/b$ tends to the standard normal law. For two independent samples given the same y, $(D_1-D_2)/b\to0$ in probability. The fluctuations at this scale come from the choice of the endpoint.
2. For $k=\lfloor a-L(t)b\rfloor\ge1$, with **any** $L(t)\to\infty$, the first k letters of W have total variation distance $o(1)$ from independent gaps $p_g=3/4^g$. Report a missing symbol if the path is short. These letters can also be recovered, with error $o(1)$, from just the first $k+\ell$ trits of y for **any** $\ell\to\infty$. There is no time bound for the decoder.
3. In the ordinary case the joint law of the sampled word and the lowest $\lfloor c\log_2 Y\rfloor$ bits of the endpoint differs by $o(1)$ in total variation from the word law times the uniform law on odd low words, for any
$$
                    0<c<1-\frac{\log3}{25m}.
$$
Hence the shortcut parities at dates 1 through $\lfloor c\log_2 Y\rfloor-1$ are asymptotically independent fair bits, jointly independent of the sampled word. The argument allows an arbitrary history before reaching y, including arrivals after cycles. It proves no statement about the future of an individually specified y.

## 2. First locate the depth up to a linear error

Work first under Haar. For $0<\delta<1/3$, with $R_k$ as in [Green §3](GREEN.md), there is an absolute-in-k bound
$$
    \mathbb E_\sigma \lambda_W^{-\delta}\le C_\delta,\qquad
    \lambda_w=p_w/\sigma(C_w),                                    \tag{1}
$$
where here W denotes the first k independent gaps under the coding law $\sigma$. Indeed, for a known residue and $j=\lfloor D_k\rfloor$ in the notation of Green §3, the conditional clock probabilities, indexed by excess over the minimum, are at most $4^{-i}$ at i. Their $(1-\delta)$ powers have bounded sum. For the posterior probabilities $q_j$ of j given the residue, Hölder gives
$$
 \sum_j q_j^{1-\delta}\le
    \left(\sum_j q_j (1+j)^{1/2}\right)^{1-\delta}
    \left(\sum_j (1+j)^{-(1-\delta)/(2\delta)}\right)^\delta .
$$
Average with Jensen and the uniform fractional moment from Green to obtain (1).

Write $S_k'=\log r_W$ for the independent walk. We have $h_k(R_k)=r_W/\lambda_W$. By changing measure on trits, then Cauchy–Schwarz and (1), for small $\epsilon>0$,
$$
    \mathbb E_P h_k^{1+\epsilon}
       =\mathbb E_\sigma e^{\epsilon S_k'}\lambda_W^{-\epsilon}
       \le C_\epsilon\exp\{k(m\epsilon+O(\epsilon^2))\}.            \tag{2}
$$
For each fixed $\eta>0$ let $B_\eta$ sum $h_k$ over $|k-a|>\eta a$. Then for each fixed $\alpha>0$
$$
                   uP(B_\eta>\alpha u)\longrightarrow0.           \tag{3}
$$
For early k use (2) and Minkowski, summing a geometric bound up to $(1-\eta)a$ and choosing $\epsilon$ sufficiently small. For late k use [Green (3)](GREEN.md) with $p=1-\epsilon$, where $\log b_p=-m\epsilon+O(\epsilon^2)$. Both estimates give exponential decay in t. In particular at $G>u$ the fraction of G outside this depth window tends to zero in probability.

## 3. Disjoint large contributions for a long prefix

For a prefix w of length k the weight of all its extensions, including w, is $X_w=r_w\mathbf1_{C_w}G(F_w^{-1}y)$. There is a deterministic decoder $J_{k,\ell}$ of the k letters from $k+\ell$ trits with error under $\sigma$ tending to zero **uniformly in k** as $\ell\to\infty$. To see this write $E_j=H(W_j\mid R_j)$ for the entropy of the first j letters given j trits. The chain rule and undoing the first k letters give exactly
$$
          H(W_k\mid R_{k+\ell})= E_{k+\ell}-E_\ell .
$$
Hence $E_j$ is nondecreasing and bounded by Green §3. Use a maximum posterior decoder, whose error is bounded by the entropy in natural units.

Consider an arbitrary list $\mathcal A$ of length-k words, varying with t, such that $\min_{w\in\mathcal A}u/r_w\to\infty$ (use an infimum for an infinite list). For fixed $z\ge1$ we have
$$
 \sum_{w\in\mathcal A}uP(X_w>zu)
                   =\frac{\sum_{w\in\mathcal A}p_w}{mz}+o(1).    \tag{4}
$$
This follows from $P(X_w>zu)=3^{-k}P(G>zu/r_w)$. Moreover the same formula holds if each event is intersected with $\{J_{k,\ell}=w\}$, up to an error tending to zero as $\ell\to\infty$ **after** t. Indeed the set of suffix addresses causing a decoding error for w depends on only $\ell$ trits. If its $\sigma$-probability is $e_w$, [Green §5](GREEN.md) gives total lost mass
$$
                  (mz)^{-1}\sum_{w\in\mathcal A}p_w e_w+o(1).
$$
Uniformity over w at fixed $\ell$ follows from the finite number of possible suffix sets. The resulting events are pairwise disjoint. Extra trits can always be ignored. More explicitly one chooses an effective lookahead length growing sufficiently slowly by a diagonal choice, no larger than the supplied diverging lookahead.

## 4. The fluctuation law

Take $k=\lfloor a-Mb\rfloor$ with M a fixed large positive number. Keep the list
$$
             \mathcal A=\{w:\ \delta\sqrt t\le t-S_k'(w)
                                                  \le H\sqrt t\}
$$
where $0<\delta<H$. Its mass under the independent law tends, by the central limit theorem, to
$$
       P\{\delta\le\sqrt{v/m}\,(M-N)\le H\},\qquad N\sim N(0,1).
$$
We can make the omitted mass arbitrarily small by first choosing M large and then H large and $\delta$ small. By (4) at $z=1$, conditioned on $G>u$ the decoded events exhaust the probability up to this small loss and the decoder error. On these events $X_w/G$ is close to one in probability in the same successive limits. Here are details of this last assertion. Discard $G>Au$ at conditional cost tending to $1/A$. If $X_w>u$ but $G-X_w>\epsilon u$ in the remaining range, some point z of a fixed grid from 1 to A of mesh less than $\epsilon$ satisfies $X_w\le zu<G$. At that z the excess probability is bounded by the difference of the full tail and the disjoint decoded sum in (4). For fixed A and grid this difference can be made arbitrarily small as a fraction of $P(G>u)$. Sending A up proves the assertion.

Given a selected prefix w, the rest of the sampled path has the G law at the suffix address. By (3) at threshold $u/r_w$, its length is
$$
                    (t-S_k'(w))/m+o_{\Pr}(\sqrt t).               \tag{5}
$$
Indeed for fixed H the linear-window tolerance in (3) can be chosen arbitrarily small relative to $1/H$. The error bound holds after summing over the list, since we may drop the decoder restriction for an upper bound on bad events, and all thresholds are at least $e^{\delta\sqrt t}$. Thus, up to arbitrarily small probability,
$$
       \frac{D-a}{b}=-\frac{S_k'(w)-km}{mb}+o_{\Pr}(1).
$$
The selected prefix law is within arbitrarily small total variation distance of its independent law by (4) and the mass comparison just proved. The expression on the right converges under the independent law to a standard normal. This proves claim 1, including the difference statement by using the same decoded prefix for both draws. All these comparisons can first be made with fixed error tolerances, then M, H, $\delta$ and the finite lookahead chosen accordingly, and finally t sufficiently large.

For claim 2 use the stated shorter prefix length directly in (4). Keep $S_k'\le t-\sqrt t$, which loses $o(1)$ by Chebyshev since $t-km\gg L(t)\sqrt t$. The same grid proof gives weight fraction $1-o_{\Pr}(1)$ on the decoded branch. This establishes both assertions for this length, even if it stays bounded.

## 5. Ordinary endpoints and future bits

Fix c as in claim 3. Choose $\lambda$ strictly between $(\log3)/(25m)$ and $1-c$, and below $.99$. Truncate at depth $d_0=\lfloor\lambda\log_3 Y\rfloor$. The truncation from $\lfloor .99\log_3 Y\rfloor$ to infinity costs $o(1/u)$ in probability at every fixed tolerance times u by [Ordinary §2](ORDINARY.md). Between $d_0$ and that latter depth use relative counting of ternary cylinders and the Haar bound (3) above for the late tail, since $d_0>(1+\eta)a$ for a fixed $\eta>0$ eventually. The same late bound applies directly in Haar space.

The probability of changing the event $G>u$ by this truncation is $o(1/u)$, by comparing thresholds $(1\pm\epsilon)u$ and sending $\epsilon$ down to zero in the tail laws. On the retained event the removed fraction of G tends to zero in probability. Thus the joint law with one or two sampled paths changes by $o(1)$ in total variation after conditioning. For the decoder use at most $d_0-k$ lookahead trits, a diverging allowance for the lengths in claims 1 and 2.

The truncated path experiment uses only $d_0$ trits and extra sampling randomness. Every pair of a trit class and an odd low-bit class of the prescribed length has its predicted number of representatives among the odd integers in the interval with uniform relative error $O(Y^{c+\lambda-1})$, by the Chinese remainder theorem. Consequently conditioning on the truncated event, even at probability of order $1/u$, preserves this comparison. This proves the three claims by transfer. The parity conclusion uses binary lifting with the first bit prescribed.
