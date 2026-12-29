# Bounded variation of reverse digit entropy and simultaneous unit products

**Proposed entropy theorem.** The reverse ternary coordinate is naturally ordered in the opposite direction to the forward binary coordinate. There is a useful extra regularity beyond entropy estimates with $o(N)$ error. Its individual digit entropy increments, even after conditioning on a whole forward gap word, have **bounded total variation independent of the horizon**. This turns interval information into nearly everywhere pointwise information at a single trit.

Use binary logarithms throughout. Write $\gamma=\log_2 3$, $\theta=H_2(1/\gamma)$. Let $y_i$, $0\le i<K$, be consecutive distinct positive odd states satisfying
$$
       2^{g_i}y_{i+1}=3y_i+1,\qquad
       2^{N-o(N)}\le y_i\le 2^{N+o(N)},\qquad
       \log K=(\delta+o(1))N,\quad \delta>0.                     \tag{1}
$$
Pad the last gap by 1 and read gap words cyclically, only for entropy calculations. A date $I$ is uniform. Write $F_L(i)=(g_i,\ldots,g_{i+L-1})$.

**Digit supply.** Fix $\alpha<\min(1,\delta/\theta)$. For every $L\ge0$ with $\gamma L\le\alpha N$, all but $o(N)$ indices $m\ge0$ with $\gamma(m+L)\le\alpha N$ satisfy
$$
     H\left(y_I\bmod3^{m+1}\ \middle|\ y_I\bmod3^m,F_L(I)\right)
                                 \ge c(\delta,\alpha)>0.         \tag{2}
$$
The exceptional count is uniform in $L$. The exceptional set itself need not be common to different $L$.

**Simultaneous products.** For $a,b\ge0$ integers with $a+\gamma b\le\alpha N$, independent uniform dates $I_j$, any fixed sufficiently large number $s$ of samples and arbitrary signs, one has
$$
 H\left(\prod_{j=1}^s y_{I_j}^{\sigma_j}\bmod 2^a3^b\ \middle|\
                      \sum_{j=1}^s\sigma_j L_{I_j}\right)
                           \ge a+\gamma b-\epsilon N-o_s(N).    \tag{3}
$$
Here $\epsilon>0$ is arbitrary, with the order allowed to depend on it. The $L_i$ in (3) are labels satisfying [Products (2)](Products.md) on the odd clock, unrelated to the length $L$ in (2). One can include date, cumulative gap count and real log bin as in [OddProducts](OddProducts.md). For the **ternary-only** case $a=0$ there is no additional assumption. For $a>0$ use the binary supply hypotheses of [OddProducts](OddProducts.md), in particular $\delta\ge0.389641$ suffices. A possible initial state divisible by three may be replaced by the unit 1 for this formula. All other states are units and the exception affects entropy by $o_s(1)$. The order in (3) is independent of the split.

## 1. A stationary identity

First take *any* stationary process of positive integer gaps with finite one-letter entropy. For $m\ge0$ define a formal residue $Z_m(i)$ modulo $3^m$ from the previous $m$ gaps. Start at any residue before those gaps and apply $z\mapsto(3z+1)2^{-g}$ in the ternary ring. The start drops out and the residues for increasing $m$ are compatible. In particular $Z_0$ has one value, and
$$
       Z_{m+1}(i+1)\equiv (3 Z_m(i)+1)2^{-g_i}\pmod{3^{m+1}}.
$$
Given $g_i$, this is injective in $Z_m(i)$. Put
$$
  r_m(L)=H(Z_{m+1}(i)\mid F_L(i))-H(Z_m(i)\mid F_L(i)).
$$
By the chain rule and stationarity,
$$
 \boxed{\displaystyle
 r_m(L)=H(g_{i+L}\mid Z_m(i),F_L(i))
              -H(g_i\mid Z_{m+1}(i+1),F_L(i+1)).}               \tag{4}
$$
Indeed $H(Z_{m+1}(i+1),F_L(i+1),g_i)=H(Z_m(i),F_{L+1}(i))$. Subtract the same entropy $H(Z_m(i),F_L(i))$ from the two sides and rearrange. The two terms on the right of (4) are nonincreasing in $m$ by compatibility of residues. Consequently
$$
                 \sum_{m\ge0}|r_{m+1}(L)-r_m(L)|\le 2H(g_i).    \tag{5}
$$
This equality of information costs, before the variation bound, is the useful local rank constraint. It applies in particular to cyclic sampling from the finite gap word. In that case $H(g_I)=O(1)$ by its bounded mean, and the formal residue equals the true state residue outside at most $m$ end dates.

## 2. Uniform interval supply from arithmetic

In (1) every internal gap word of length $l=O(N)$ has total
$G=\gamma l+o(N)$, uniformly, by telescoping the logs. The same holds for all its prefixes. Thus all but $O(l)$ cyclic start dates have this property. For a word with total $G$ and prefix totals $G_j$ including $G_0=0$, the affine formula is
$$
          2^G y_{i+l}=3^l y_i+C,\qquad
          C=\sum_{j=0}^{l-1}3^{l-1-j}2^{G_j}.
$$
Consequently $C\le3^l 2^{o(N)}$ on internal words, uniformly over $l=O(N)$. Given $G$ and $y_{i+l}\bmod3^l$ there are therefore at most $2^{o(N)}$ possible offsets. Given $G,C$ the input residue modulo $2^G$ is fixed. The parity word of length $G$ is then fixed, giving the gaps, including the last gap by the known total. There are only $O(N+1)$ choices of $G$. This proves that $Z_l(i+l)$ determines the preceding gap word to $o(N)$ bits, after sending the exceptional date directly on the negligible wraparound set.

Write $A_l=H(F_l(I))$. The preceding estimate remains an upper bound on conditional uncertainty after adjoining any information. The formal residue is itself a function of the preceding word. Thus
$$
      H(Z_m(I),F_L(I))=A_{m+L}+o(N)\qquad(m+L=O(N)),             \tag{6}
$$
uniformly. On the forward side, $A_R\ge \delta N-o(N)$ for some $R=N/\gamma+o(N)$. Choose $R$ large enough that the gap total on every internal word exceeds the entire state bit length. The word then recovers the state by the forward binary rule, and the exceptions cost $o(1)$ bits.

We have $A_l\le l(\gamma\theta+o(1))$ uniformly. In fact the mean gap is $\gamma+o(1)$ and a geometric law of success probability $1/\gamma$ gives this entropy bound by the nonnegative relative entropy inequality, using the product law on words. By stationarity the increments of $A_l$ are nonincreasing. The secant to $A_R$ gives
$$
                A_{l+1}-A_l\ge c_0>0
                   \qquad(0\le\gamma l\le \alpha N+O(1)).
$$
Combining with (6), for all intervals $[u,v)$ inside the range in (2),
$$
                    \sum_{m=u}^{v-1} r_m(L)\ge c_0(v-u)-o(N).
$$
This alone would permit a positive fraction of missing trits. By (5), however, only $O(1)$ maximal runs of values $r_m(L)<c_0/2$ can contain a value below $c_0/4$. Each interior such run costs a variation at least $c_0/4$, and there are at most two boundary runs. Each such run has length $o(N)$ by the interval estimate. This proves the asserted almost-everywhere lower bound for formal residues. Replacing them by the true residues changes these entropies by $o(1)$ uniformly using the cyclic exception flag. This is (2).

## 3. Joint increment products

In the group of units modulo $2^a3^b$ consider $D=y_{I+1}/y_I$. For this section use the true successor and discard or modify any single exception involving a factor of three at the initial date, which costs $o(1)$ bits at all stated precisions. On the ternary side
$$
                 D=(3+1/y_I)2^{-g_I}
$$
is an isometry of units onto its image for fixed gap, at every ternary precision. On the binary side $D\bmod2^a$ is determined by the forward gap word provided its total is at least $a+g_I$ and its first gap is given. Indeed $D=(3+1/y_I)2^{-g_I}$ may then be computed by the known low bits and exact division.

Choose a sufficiently small fixed $\xi>0$ and use $L=\lceil a/\gamma+\xi N\rceil$. Increase $\alpha$ slightly, still below both upper bounds, to cover the extra $\gamma\xi N+O(1)$. The uniform total estimate and $g_I=o(N)$ on internal words ensure that $F_L(I)$ supplies $D\bmod 2^a$ and $g_I$, up to the negligible endpoint exceptions. By (2), the next trit of $D$ given $F_L(I)$ and the lower trits of $D$ has conditional entropy at least a fixed positive constant outside $o(N)$ exceptional positions $m<b$.

Take $r$ independent copies and condition on these separate data for each. For $m\ge1$, the next trit of the product is a sum of the individual next trits with nonzero coefficients modulo three, plus a known carry. This follows by expanding the product modulo $3^{m+1}$. For a trit distribution of positive entropy bounded below on average, the expected magnitude of either nontrivial Fourier coefficient is at most $1-c_1$ for some $c_1>0$. For example on a fixed positive fraction of the conditioning data the entropy is bounded below by half its mean lower bound. Compactness of the trit simplex gives a strict uniform gap there, since a coefficient of modulus one requires a point mass. The two nontrivial coefficients have equal magnitude. Thus the expected magnitude for the resulting trit is at most $(1-c_1)^r$, by independence of the separate data even though the signs of the coefficients can depend on all those data. Finite Fourier inversion and continuity of entropy give entropy at least $\gamma-\eta$ on average for all large enough fixed $r$. Conditioning only on the product's binary residue and its preceding trits preserves the lower bound, up to the exception cost.

Summing in $m$ gives $\gamma b-\eta b-o(N)$ bits in addition to the binary entropy. For the latter, [OddProducts §4](OddProducts.md) gives $a-\eta N-o(N)$ bits for all sufficiently large fixed $r$, uniformly in $a$. For uniformity one can first use its binary estimate at $\lfloor\alpha N\rfloor$, then discard at most $\lfloor\alpha N\rfloor-a$ bits. When $a=0$ this step is empty. The Chinese remainder theorem and the entropy chain rule now give near-full entropy for the joint product of the $r$ ratios. Changing to cyclic successors costs $o(1)$ bits. Apply [Products §3](Products.md), with the joint residue as the reading and the error budgets chosen in terms of $\epsilon$. This proves (3).

## 4. Scope

The bounded-variation identity uses stationarity alone. Its application here needs interval supply at **all subintervals** of a macroscopic range, supplied by (6) under the height-strip assumption. No bound for arbitrary rapidly changing heights is inferred. The joint product result measures total precision up to $\alpha N$, with a large fixed number of factors. It leaves the degree and height mismatch discussed in Products.
