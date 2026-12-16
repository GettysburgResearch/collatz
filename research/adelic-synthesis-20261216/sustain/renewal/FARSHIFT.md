# A comparison on a shifted line down to large fixed grade gaps

**PROPOSED, conditional on [High pass](../dual/HIGHPASS.md), [Weighted](../dual/WEIGHTED.md), [Exact packets](EXACTPACKETS.md), [Prefix](PREFIX.md) and their stated inputs.** This version keeps a factor of the inverse square root of the ambient rank even in the errors of a short expansion. It is used with a variable number of steps in [Deterministic](DETERMINISTIC.md). The two starts may differ by a large additive displacement. At large grade separation the size of that displacement is immaterial, as long as the two physical shells stay comparable.

## 1. Statement

Use $\alpha=\log_2 3$, $d=2-\alpha$, and let $R\to\infty$, $X\ge B2^R$, $B\ge1$. On a fixed-factor interval $I=[c_1X,c_2X)$ of real x put
$$
                x_1=x,\qquad x_2=\lambda x+D,\qquad
                \lambda=3^m 2^{-\nu}\in[1/8,8].
$$
Assume $x_2$ stays between fixed positive multiples of X on I. The shift D is real and $m,\nu$ are integers. Take real $|f_i|\le1$ invariant under the shortcut at positive integers above B, and $g_i(y)=f_i(\lfloor y\rfloor)$. Use independent ideal [Prefix §1](PREFIX.md) clocks $(Q_i,\tau_i)$ stopped at levels $L_i$ with $|L_i-dn|\le2$, with gains $G_i=3^{Q_i}2^{-\tau_i}$. Write $\mathbb E_I$ for normalized integration.

For any fixed $C>0$ take m sufficiently large, $m\le C\sqrt R$, $n=\lfloor m/200\rfloor$. We claim
$$
       \boxed{\quad
       \left|\mathbb E_I g_1(x_1)g_2(x_2)-
        \mathbb E_I\mathbb E\,g_1(G_1x_1)g_2(G_2x_2)\right|
                              \ll_C R^{-1/2}m^{-1/8}.\quad}                    \tag{1}
$$
The constants may depend on the fixed shell comparisons. Negative m can be treated by interchanging the variables, with the transformed shell remaining a fixed-factor interval. Section 5 gives a complementary reduction at $|m|\le200n$.

## 2. The weighted pair bound

Use the starts, shifts, weights and separate torus mean of [Weighted §1](../dual/WEIGHTED.md), evaluated now at $x_1,x_2$. Thus each coordinate has a pair of starts at
$$
        \lfloor 3^{q_i}2^{-t_i}x_i\rfloor+c_{i,j}(x_i),
             \qquad 0\le q_i\le2n,\quad 0\le t_i\le3n,
              \quad 3^{q_i}2^{-t_i}\le1,
$$
with shifts of absolute value at most $2^{n^\rho}$ for $\rho=1/16$. Retain the periods, piece counts, weight variation assumptions and deadline $l=\lfloor R/4\rfloor$ of that note. Let $E_i$ indicate survival in the corresponding pair without merger in count and value by l. For every fixed $\epsilon>0$ and $A>0$, the needed version of Weighted (1) is
$$
       \mathbb E_I W(x_1,x_2)E_1(x_1)E_2(x_2)
         \ll_{C,\epsilon,A}
             \frac{m^{-1+\rho+\epsilon}}{\sqrt R}\langle W\rangle
                             +\frac{m^{-A}}{\sqrt R}.                          \tag{2}
$$
We detail the changes, especially the additive displacement and the rank factor in the remainder.

By nonnegativity it suffices to use the complete period $2^{\nu+t_2+l}$ at cost of a bounded factor. The additive D only translates the grid in Weighted §2, so through the shortened deadlines n the weighted bound is
$$
                    O(n^{\rho-1}\langle W\rangle+2^{-n}).
$$
Indeed fixing the first coordinate on its enlarged period still gives the same translated grid on the second with spacing $2^{t_1+n-\nu}$. The variation argument and conditional pair bound there are unchanged.

Register time as in Weighted §3. First run pair one for $h=\nu+t_2-t_1$ steps, then use common dates u for both groups. The initial grades are $q_1$ plus the counts in h steps for the first group and $m+q_2$ for the second. Their expected separation is at least $c m$ for an absolute $c>0$. All parities on each arm individually have fair binomial laws, by the odd slope in the unused quotient after the appropriate low digits are fixed. In tracking the additive corrections, subtract in group i its own initial real center $3^{q_i}2^{-t_i}x_i$ multiplied by the gain of the steps actually taken on that arm. Thus at registration the absolute corrections are at most $\exp(O(m))$, independently of D. Their updates have the half-moment contraction of [Multiplicity (2)](MULTIPLICITY.md). These bounds control the relative intercepts **within** each group. Across the two groups the intercepts can be large. The stopped mixed-clock estimate [Two groups (3)](../dual/TWOGROUP.md) imposes no restriction on such intercepts.

Use
$$
            t_0=\lceil m\log^2 m\rceil,\qquad
             b=\lfloor m^2/\log^4 m\rfloor .
$$
For large m, $h+b\le l/2$ by $m\le C\sqrt R$. Through b, group separation is at least $c m/2$, the internal log-intercepts are $O(m)$, and the gaps at $t_0$ are $O(\sqrt{t_0}\log m)$, except on sets of probability $O_P(m^{-P})$ for arbitrarily large fixed P. This follows by the binomial tails and the correction estimate exactly as in Multiplicity §3. The two shortened tests and W are known by $t_0$.

Iterate [Two groups (4)](../dual/TWOGROUP.md) from $t_0$ through b as in Multiplicity (7). The proof there applies since $m/\sqrt b\to\infty$, the grades are $O(m^2)$, and the within-group log-intercepts are $o(t_0)$. The cross-contact stop has negligible conditional probability at each fixed-ratio stage by separation. No cross-intercept bound is used to estimate survival. The resulting weighted cost through b is
$$
      O_{\epsilon,P}(m^{-2+\rho+\epsilon/2}\langle W\rangle +m^{-P}).
$$
In fact the initial stage weight is at most a fixed log power and the iteration gives $O_\delta((b/t_0)^{-1+\delta})$ with arbitrarily small $\delta>0$. At b the first internal gap is $O(m)$ and its log-intercept is $O(m)$ with the same exceptional costs. Apply just **one** conditional pair estimate through the remaining time, at cost $O(m/\sqrt R)$. On all exceptional histories through b the deterministic gap and internal log-intercept bounds are $O(m^2)$, so one can still charge $O(m^2/\sqrt R)$ there. All discarded histories are measurable by b. Increasing P proves (2).

## 3. Short-clock errors with the ambient rank retained

For this section it suffices that n is large and $n\le C\sqrt R$. In each coordinate put
$$
   a=\lfloor0.9 n\rfloor,\quad b'=\lceil1.1 n\rceil,\quad
   t_{i,q}=\lceil L_i+\alpha q\rceil,\qquad
   G_{i,q}=3^q 2^{-t_{i,q}},\quad Z_{i,q}(y)=g_i(G_{i,q}y).
$$
Write $Z_i$ for the mean over the ideal stopped count clipped to $[a,b']$. Put
$$
               J=2^{dn},\qquad U=J 2^{n^{1/32}},
                     \qquad P_i=K_U Z_i,
$$
where $K_r$ is the symmetric interval average of radius r. In this section a negligible integrated error means $O_A(n^{-A}/\sqrt R)$ for every fixed A on any of the comparable shells in use.

**Ideal tails.** For every two successive q the ratio of the gains is $3/2^j$ for $j=1$ or 2. Their physical arguments are comparable at rank at least $R-O(n)$ above B, even for q beyond the clipped range. The bounded-offset comparison in [High pass §3](../dual/HIGHPASS.md) gives integrated difference $O(1/\sqrt R)$ between successive terms. Indeed there are equal labels at $2^{j-1}z,(3z+1)/2$ for odd z, and the two floors can be within four of such a pair. The pair estimate controls each bounded change. Consequently clipping the ideal mean costs a negligible integrated error by telescoping and [Prefix (4)](PREFIX.md). The same holds when omitting differences from $Z_{i,n}$ in the ideal tails $|q-n|>\sqrt n\log n$.

**The coarse comparison.** For $r\in[U/8,8U]$ one has
$$
                      K_r(g_i-Z_i)\quad\text{negligible in integrated norm}.    \tag{3}
$$
Use the interval equation [Exact packets (6)](EXACTPACKETS.md) at each date until the first crossing of $L_i$. The log width before crossing is at least $n^{1/32}-O(1)$, and the log distance above B after division by the width is at least $R-O(n)$. At a given gain change the variable of integration by that gain, so the integrated estimate is on the corresponding rescaled shell. The expected number of steps is $O(n)$ by the binomial tail. The sum of errors is negligible by taking the exponent in Exact packets large. Truncate the iteration first if needed and pass to the limit by bounded convergence, then use ideal clipping. Also for $|z|\le8J$ the integrated norm of $P_i(\cdot+z)-P_i$ is negligible. In each $Z_{i,q}$ subtract its value at the center from both averages. The changed ends have relative length $O(J/U)$ and each fixed displacement in the physical argument is $O(2^{n^{1/32}})$. The integrated pair cost per displacement is $O((1+n^{1/64})/\sqrt R)$. This proves the assertion by integration over those ends.

**Actual tails.** Fix $|z|\le8J$ and a binary event E in variable y, measurable from its fractional part and the first $t_{i,b'}$ low digits. Let $q(y)$ be any choice in $[a,b']$ made from this same information. On a fixed-factor shell the integrated error of replacing $g_i(y)$ by $Z_{i,q(y)}(y+z)$, restricted to E, is at most
$$
                      O(n/\sqrt R)\Pr_{\rm per}(E),                            \tag{4}
$$
where the probability uses one complete binary period with uniform fractional part. To see this, set $t=t_{i,b'}$. Compare after t genuine steps on the first integer and $t-t_{i,q}$ steps from the scaled floor on the other. In the common unused quotient the slopes are powers of three, with grades $O(n)$ and constant terms of magnitude $\exp(O(n))$. Both starts and all compared paths stay above B, also for a further $\lfloor R/4\rfloor$ steps. The conditional affine pair bound costs $O(n/\sqrt R)$. The estimate on one period with these extra digits passes to the shell by nonnegativity. This proves (4) without a factor for the number of possible choices.

The actual clipped count is known by date $t_{i,b'}$ as in Prefix §1. Failure to stop in the central range $|q-n|\le\sqrt n\log n$ has probability smaller than every power of $1/n$. The same holds for a genuine stopped offset exceeding $2^{n^{1/32}}$ on the clipped range, by Prefix (12). All these events are measurable by that date. Thus the integrated replacement error on them is negligible by (4). When bounding the actual scaled value minus $P_i$ on these events, first subtract $Z_{i,n}$ at the shifted argument. The difference between the actual choice and this fixed choice is negligible on the exceptional events by two uses of (4). The fixed choice minus $P_i$ is covered by the ordinary majorant on the whole shell.

## 4. Completing the large-gap comparison

Use the proof of High pass §§2–4 with (2) in place of its weighted input. We specify the costs to make clear which power savings can be summed at small n.

* Subtract $P_i$ from both $g_i$ and $Z_i$ in the two products. Each extra integral moves a convolution onto $g_j-Z_j$ at radius in $[U/8,8U]$. By (3) the error is negligible. Translating the endpoints costs $O(U/X)$, also negligible. The shift D only translates the arguments and does not change these radii.
* Average over $|z|\le J$, $z_1=z$, $z_2=\lambda z$. In the centered product use the replacements $Z_{i,Q_i^*(x_i)}(x_i+z_i)-P_i(x_i+z_i)$ from High pass §3. By §3 above the tails and the shifts of $P_i$ cost negligible integrated errors individually. On the remaining histories the error for $g_i$ has a majorant by pair tests with total weight mean bounded, as in High pass §3. The absolute size of a new factor has a majorant by the telescoped adjacent differences and one averaged displacement there, with total coefficients $O(\sqrt n\log n)$. The shifts in those tests are at most $2^{n^{1/16}}$. The word weights, periods and variations meet Weighted §1 exactly as in High pass. In multiplying estimates one may use the original bounded factors against any integrated negligible terms. More explicitly, truncate each absolute error or absolute factor above by its uniform constant bound, so that a sum of a nonnegative majorant and an integrated negligible term may be truncated separately for this purpose. Equation (2) bounds the cost of the replacements by
$$
             O\left(R^{-1/2}m^{-1+\rho+\epsilon}\sqrt n\log n\right)
$$
  plus negligible terms.
* Move the common translation back to x. The displacement D is unchanged. The prefix summation by parts of High pass §4 has precisely the same masks
$$
       \frac1{2J}\int_{-J}^J S_{1,q}(x-z) S_{2,r}(y-\lambda z)\,dz
$$
  evaluated at $y=\lambda x+D$. Their normalized product-torus absolute means sum to $O(n^{3/4})$ by High pass (4), independent of D. Single smoothed mask means sum to $O(1)$ by Prefix (3). The weighted estimate (2) therefore costs
$$
                   O\left(R^{-1/2}m^{-1+\rho+\epsilon} n^{3/4}\right)
$$
  plus the preceding bound and negligible terms. In these applications the remainder of (2) is used only a polynomial number of times, or under normalized averages. The fixed choice terms and differences of ideal averages needed in the single-mask majorant use the ideal tail control of §3.

Since $\rho=1/16$, taking $\epsilon=1/32$ gives (1). In particular there is no error independent of R incurred at a large fixed n.

## 5. A reduction for bounded gaps

Suppose $n=H$ is a fixed sufficiently large integer and $|m|\le200H$. Without (2) the coarse comparison alone gives a useful weaker reduction. Up to $O_A(H^{-A}/\sqrt R)$, the left side of (1) is bounded above by the sum of
$$
 \begin{split}
     &\mathbb E_I\big|(g_1-K_U g_1)(x_1)\,(g_2-K_U g_2)(x_2)\big|,\\
     &\mathbb E_I\big|(Z_1-P_1)(x_1)\,(Z_2-P_2)(x_2)\big|.
 \end{split}                                                                   \tag{5}
$$
Indeed subtract the same $P_i$ from both products and replace it by $K_Ug_i$ in the first using (3). The constants in the displayed error are uniform for large H and large enough R depending on H. The first line in (5) is bounded by a fixed multiple of the supremum, over integer offsets of size $O_H(1)$ in each input, of the probability of **both** internal nonmergers through any fixed sufficiently small positive fraction of R. Use bounded differences from the center and the two possible integer offsets of each translated floor. The second line has the same description after additionally rescaling each argument by one of the gains $G_{i,q_i}$ with a clipped count. Indeed $Z_i-P_i$ is the ideal mean of those same differences on the scaled inputs. Both claims use only deadlines that leave the integer paths above B. This is the setting of the small-gap argument in [Deterministic](DETERMINISTIC.md).
