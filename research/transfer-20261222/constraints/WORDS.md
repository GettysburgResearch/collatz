# Prescribing an arbitrary word on almost every row

**PROPOSED, conditional on the proof in [ROWS](../ROWS.md).** All words below are fixed and nonempty. Read binary digits from most to least significant, counting overlapping copies. Let $N_W$ count copies of a word W entirely in the specified window. Leading zeroes are included when taking the low m bits as an m-digit string. Use only actual digits when taking the high m bits, possibly fewer than m.

For every $\epsilon>0$, in each of the following situations **all but $o(m)$ rows have $N_W\ge m^{1-\epsilon}$**, uniformly in the seed.

1. Take the low m bits of $3^q k$ for $0\le q<m$ with k any odd integer.
2. Take the high m bits of $3^q k$ for $0\le q<m$ with k any positive integer.
3. Take the high m bits of $x_q$ on an odd Collatz segment of length m with $x_q\ge 2^m$ throughout. Here $2^{e_q}x_{q+1}=3x_q+1$ and all states are positive odd integers. More generally a fixed lower bound $2^{c m}$ with any fixed $c>0$ suffices.

Finitely many words can be required simultaneously. Any m consecutive exponents work in the first two assertions by absorption in k. No estimate for a single designated exponent, equidistribution or positive limiting word frequency follows.

The issue is to keep the target row within a prescribed set of exceptional rows. A finite list of bounded shifts derived for **all** rows would only force success on some positive fraction. We give a stationary version of a topological rigidity argument so that *all shifts used land in the exceptional set*. Compare the circle method in [Triangles][Tr] and the related dense-orbit theorem for measures in [Hochman][H]. The argument below works with random closed sets and is self-contained apart from [ROWS](../ROWS.md) and basic probability and compactness facts.

## 1. A stationary closed-set lemma

Write $\mathbb T=\mathbb R/\mathbb Z$ with its usual distance. Let S preserve probability on a space of outcomes $\omega$. Let $L_\omega$ be random compact subsets of $\mathbb T$, possibly empty, with

$$
       2L_\omega\subset L_\omega,\qquad 3L_\omega\subset L_{S\omega}
$$

almost surely. Then almost surely $L_\omega$ is finite or the whole circle.

**Accumulation at zero.** First take any positive integer p. Let R preserve probability, and suppose compact sets $F_\omega$ satisfy $2^p F_\omega\subset F_\omega$ and $3^p F_\omega\subset F_{R\omega}$. If 0 is an accumulation point almost surely, then $F_\omega=\mathbb T$ almost surely.

Indeed let $P_\omega$ be the nonempty compact set of limiting phases
$$
    \frac1p\log_2\|z\|\pmod 1,\qquad
      z\in F_\omega\setminus\{0\},\quad z\longrightarrow 0,
$$
where $\|z\|$ denotes distance to zero. Then $P_{R\omega}\supset P_\omega+\gamma$ with $\gamma=\log_2 3$, since multiplication by $3^p$ scales small distances by exactly that factor.

For any closed set B of phases,
$$
        \Pr(P_\omega\subset B)\le |B|
$$
where the right side is normalized length. To see this take any phase $\theta\in P_\omega$ on a sample path where the inclusions hold throughout. Whenever $P_{R^j\omega}\subset B$, the orbit $\theta+j\gamma$ hits B. The upper asymptotic frequency of these hits is at most $|B|$ by irrational rotation and closedness. Integrate the limsup bound using reverse Fatou and stationarity. No measurable choice of phase is needed. The same bound holds for open B by exhaustion from within by closed sets and compactness of P.

For almost every phase $\theta\in[0,1)$ the sequence $2^{p(\theta+n)}\pmod 1$, $n\ge 0$, is dense. In fact $2^{p\theta}$ has an absolutely continuous distribution and almost every real has a dense orbit under multiplication by $2^p$ modulo one, as is seen by testing each finite binary word at disjoint blocks with starting positions divisible by p. The exceptional null set lies in open sets of arbitrarily small length. The preceding bound shows that almost surely $P_\omega$ contains some good phase. Along a subsequence of one sign the corresponding points of $F_\omega$ have representatives $\pm 2^{p(\theta+o(1)-k_i)}$ with integers $k_i\to\infty$. Multiply by $2^{p(k_i+n)}$ for each fixed $n\ge 0$ and take limits. Closedness gives an entire dense orbit in $F_\omega$ as claimed.

**General case.** Both events “infinite” and “whole circle” are forward invariant up to null sets since multiplication by three is finite-to-one and onto. Each is therefore invariant modulo null sets by stationarity. If the event of a proper infinite set has positive probability, condition on it. Work henceforth on this event with the resulting stationary probability.

Almost surely there are no rational accumulation points. Otherwise some fixed rational has positive probability of being an accumulation point. By multiplying by powers of two and three, and using local injectivity and stationarity, the same is true for a fixed rational y of denominator coprime to six. Take p such that both $2^p$ and $3^p$ fix y. The event that y is an accumulation point is forward invariant under $S^p$ and hence invariant modulo null sets. On conditioning on this event, apply accumulation at zero with $R=S^p$ and $F_\omega=L_\omega-y$. This contradicts properness.

Let $D_\omega$ be the set of accumulation points of $L_\omega$. It is nonempty, compact and contains no rationals almost surely. Its forward inclusions follow by local injectivity. Fix any $q\ge 2$ coprime to six and choose p with $2^p=3^p=1\bmod q$. Define
$$
          D_0=D,\qquad D_{i+1}=D_i\cap(D_i+1/q).
$$
All these sets have the forward inclusions for $2^p,3^p$ and $R=S^p$. Inductively, if $D_i$ is nonempty almost surely, it is infinite almost surely, since a finite forward $2^p$-invariant set consists of rationals. Thus $D_i-D_i$ has 0 as an accumulation point and by the first step equals the whole circle almost surely. In particular $D_{i+1}$ is nonempty almost surely. Taking $i$ up to $q-1$ shows D contains a translate of the full grid of mesh $1/q$ almost surely. Taking unbounded q forces the whole circle, a contradiction.

All random compact sets used here are measurable for the usual Borel structure on compact sets, adjoining the empty set. For clarity, hitting an open set by the derivative is detected by infinitely many distinct points of the original set in some closed arc with rational endpoints contained in that open set. Having at least n such points is detected by the union over integers r of the closed conditions with n points mutually at distance at least $1/r$. Finite intersections of random compact sets are measurable by testing hits on closed arcs and using compactness. Phase limits can be formed by taking compact images on closed annuli $1/(j+1)\le\|z\|\le1/j$, closing the union over $j\ge J$, then intersecting over J. These operations are measurable by the same criteria.

## 2. Circle tests restricted to the bad rows

Suppose that in one of the proposed assertions a positive proportion of rows are bad along a sequence $m\to\infty$ with possibly varying seeds. Let $\omega^{(m)}\in\{0,1\}^{\mathbb Z}$ have 1 on exactly those indices $q\in[0,m)$ with $N_W<m^{1-\epsilon}$ and 0 elsewhere. The empirical laws of $S^q\omega^{(m)}$ for uniform $0\le q<m$, with S the left shift, have a subsequential weak limit $\nu$ by compactness. It is stationary by telescoping, and $\nu(\omega_0=1)>0$.

Let I be the **open** dyadic interval with prefix $1W$, of length $2^{-1-|W|}$. For $\omega$ distributed according to $\nu$ set
$$
  L_\omega=\{z\in\mathbb T:
       2^u3^j z\notin I\text{ whenever }u,j\ge0
       \text{ are integers and }\omega_j=1\}.
$$
This family has closed graph, hence is measurable by compactness. It has both forward inclusions of §1. On $\omega_0=1$ it misses I, so is almost surely finite, consisting only of rationals by forward doubling. Thus on a positive measure subset with $\omega_0=1$ there is **one fixed** positive integer D clearing all its denominators, by countability.

On that subset $K_D=\{z:\|Dz\|\ge 1/4\}$ is disjoint from $L_\omega$. The open preimages of I for the allowed pairs $(u,j)$ cover $K_D$, and a finite list suffices by compactness. By countability again one such list $\Lambda$ works on a positive measure subset. The event that $\omega_0=1$ and $\omega_j=1$ for all j used in $\Lambda$ is a cylinder of positive measure. Thus for a positive proportion of q along the subsequence, q and **every** $q+j$ used in $\Lambda$ are bad rows in the sample. Furthermore some $\eta>0$ works uniformly so that for every $z\in K_D$ some $(u,j)\in\Lambda$ gives
$$
                \operatorname{dist}(2^u3^j z,\mathbb T\setminus I)\ge\eta .
                \tag{1}
$$
Indeed the maximum of the finitely many continuous distance functions is positive on the compact set $K_D$.

## 3. Obtaining changes at either end

At the low end use [ROWS](../ROWS.md) directly. In particular for fixed D the low m bits of $D3^q k$, k odd, have $\gg m^{1-\epsilon/2}$ changes on all but $o(m)$ rows. Remove the fixed power of two in D, apply the result to the odd multiplier, and lose at most a fixed number of changes at the upper boundary. We may and do assume $0<\epsilon<1$ by decreasing it if needed.

At the high end we need the following consequence of the **proof** of [ROWS](../ROWS.md). For any fixed $\tau>0$ the first $\lfloor\tau m\rfloor$ most significant bits of $3^q K$ have $\gg m^{1-\epsilon/2}$ changes on all but $o(m)$ rows, uniformly over positive integers K. Removing powers of two in K adds trailing zeroes back, so assume K odd. In the notation of [ROWS §1](../ROWS.md), use the other orientation $x=v$ and $x_0=-\log_3 K$. Every triangle born at b has
$$
       h=(j-1)/\gamma\le b+\log_3 K
$$
even at the change into upper zero padding, so $b-h\ge x_0$. Thus the root boxes are protected. The coverage statement there applies throughout $0<u<t+\log_3 K$ by exactly the same run argument, since the top padding change on row $\lfloor t\rfloor$ is at $\lfloor \gamma\lfloor t\rfloor+\log_2 K\rfloor+1$. The discrepancy of this position from $\gamma t+\log_2 K$ is bounded absolutely.

Use the time subdivision in [ROWS §8](../ROWS.md) with any small fixed $\xi>0$, $T\asymp_{\xi,\tau}m$, $T<\xi m/2$ and $\gamma T<\tau m/2$. The boxes $x_0<v<x_0+T$ are now in that extended board for $\xi m\le t\le m$. The boundaries counted by [ROWS §7](../ROWS.md) have depths at most $\gamma T+O(1)$ from the top, since $u=t-v$. The upper padding accounts for at most one change. Use any exponent strictly between $1-\epsilon/2$ and 1 and send the exceptional fractions to zero as in §8 there. This proves the consequence, with threshold $m^{1-\epsilon/2}$ for sufficiently large m at any fixed exceptional fraction.

## 4. From changes to copies

For assertions 1 and 2 apply §3 with the multiplier $Dk$, in assertion 2 taking $\tau=1/4$. A change at index i, between bits $i-1,i$ numbered up from zero, gives
$$
       z=\frac{3^q k}{2^{i+1}}\pmod 1\ \in K_D
$$
because the first two bits after the radix point of $Dz$ are 01 or 10. Consequently (1) puts $3^{q+j}k/2^{i+1-u}$ inside I for some listed pair. This gives a copy of W on row $q+j$, at the cut with radix point immediately above bit $i-u$, omitting the initial 1 of the prefix.

At the low end discard $O_{\Lambda,W}(1)$ indices nearest the bottom so the entire prefix fits. At the high end the index $i-u$ differs in depth from the original change by a bounded amount, since the logarithms of the two integers differ by $\gamma j-\log_2 D$. Discard a bounded number near the top and, if needed, near the bottom of the actual expansion. The resulting copies are wholly inside the claimed windows.

For assertion 3 let $k=x_0$, now denoting the initial odd state, and choose $\tau=\min(1,c)/4$. With $H_r=\sum_{a<r}e_a$ one has exactly
$$
      2^{H_r} x_r=3^r k\prod_{a<r}\left(1+\frac{1}{3x_a}\right)
            =3^r k(1+O(m2^{-cm})).
$$
Use the high-end changes of $D3^q k$ as before. For $r=q+j$ and $h=i+1-u$, the real quotient $3^r k/2^h$ is at most $O_{D,\Lambda}(2^{\tau m})$ by the depth bound. Thus $x_r/2^{h-H_r}$ differs from it by $O_{D,\Lambda}(m2^{-(c-\tau)m})<\eta$ for large m. Its residue remains in I. The shifted cut has depth at most $\tau m+O_{D,\Lambda}(1)$, and $h-H_r\ge(c-\tau)m-O_{D,\Lambda}(1)$, so the prefix fits after discarding boundedly many indices near the top.

In each case choose q from the positive proportion given by §2, also satisfying §3. Each fixed pair $(u,j)$ maps distinct changes to distinct cuts. Therefore the surviving changes are at most $|\Lambda|m^{1-\epsilon}$ in number by badness of the target rows. This contradicts their lower bound of order $m^{1-\epsilon/2}$. All three assertions follow.

The argument gives no effective onset. Applied to a hypothetical unbounded orbit that tends to infinity it constrains long high segments, but it gives no control of the valuation at the very bottom that selects the next odd state.

[Tr]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/TRIANGLES.md
[H]: https://arxiv.org/abs/2609.21481
