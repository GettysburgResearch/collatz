# A common state for prescribed tuples of ordinary launches

**PROPOSED, conditional on [Landing share](LANDINGSHARE.md), [Order](ORDER.md), [Additive](ADDITIVE.md) and their inputs.** No averaging of the prescribed displacements is needed in the conclusion below. The price is that we give bounds. [Dyadic shift](DYADICSHIFT.md) strengthens the lower bound on certain arithmetic families. The exact typical single-displacement result is in [Offsets](../dual/OFFSETS.md).

## 1. Statement

Use the shortcut map. Let $B,R\to\infty$, $X=B2^R$, $0<c_1<c_2$ fixed, and take a uniform integer x in $[c_1X,c_2X)$. Fix $k\ge2$ and $0<a<1$. Prescribe any k integer displacements with
$$
                   \max_i\log_2(2+|D_i|)\le (1-a)R+o(R).
$$
For the launches $x+D_i$, keep each path up to but excluding its first state at most B. Keep the full path if it never arrives. Write $\mathcal I_B$ for a common integer in **all k** lists. The dates are allowed to differ.

Use the standard normal distribution function F. Let Z be standard normal and independent of $(U,V)$ with joint survival
$$
           \Pr(U>u,V>v)=\operatorname{erfc}(c(u+v)),
             \qquad c=\sqrt{(1-a)/(4a)},\qquad u,v\ge0 .
$$
For
$$
                      L=F(Z+V)-F(Z-U)
$$
we have
$$
       \boxed{\qquad
         \liminf \Pr(\mathcal I_B)\ \ge          b_k(a):=\mathbb E\left(k-\frac{k-1}{L}\right)_+>0 .
                \qquad}                                                       \tag{1}
$$
The same bound holds for equality of the k first states at most B, requiring all to exist. In particular it holds uniformly over every set of k prescribed offsets of absolute value at most $2^{(1-a)R}$.

For example on an octave about X, with $B=X^\gamma$ and $|D_i|\le X^\beta$, this lower bound is strictly positive for each $0<\gamma<1$, $0<\beta<1-\gamma$ at $a=1-\beta/(1-\gamma)$. The k offsets can change with X and can include zero. The conclusion gives a positive proportion of base integers, allowing exceptional ones.

For clarity, $b_k$ is strictly increasing and continuous in $0<a<1$ with endpoint limits zero and one. Indeed couple $cU,cV$ with the same law at all a. Their joint density is positive on the whole positive quadrant by Landing share §1. As a increases, L increases strictly, and the test in (1) is strictly increasing on $L>1-1/k$, a set of positive probability at every a. The endpoint claims follow by bounded convergence. For $k=2$ the lower bound falls strictly below the average-offset answer $\mathbb E L=(2/\pi)\arcsin\sqrt a$, since $(2-1/L)_+<L$ for $0<L<1$.

## 2. A version with different height ratios

More generally take the k launches
$$
       \lfloor\lambda_i x\rfloor+D_i,\qquad
       \lambda_i=3^{M_i}2^{-\nu_i},\quad |\log_2\lambda_i|=O(1),\qquad
       (2M_i-\nu_i)/\sqrt R\to s_i,
$$
where $M_i,\nu_i$ are integers. Retain the same conditions on the displacements. Set $d=2-\log_2 3$, $\sigma=\sqrt{2(1-a)/d}$. For $1\le j\le k$ use the random vector
$$
          L_i^{(j)}=F(Z+V-(s_i-s_j)/\sigma)-F(Z-U-(s_i-s_j)/\sigma),
                           \qquad 1\le i\le k .
$$
For $z\in[0,1]^k$ put $S(z)=\sum_i z_i$. We obtain
$$
 \begin{split}
    \liminf \Pr(\mathcal I_B)&\ge
        \sum_{j=1}^k \mathbb E\frac{(S(L^{(j)})-k+1)_+}{S(L^{(j)})}>0,\\
    \limsup \Pr(\mathcal I_B)&\le
        \sum_{j=1}^k \mathbb E\frac{\min_i L_i^{(j)}}{S(L^{(j)})}.
 \end{split}                                                                   \tag{2}
$$
Each denominator is positive almost surely. The lower bound is positive since both U and V can be arbitrarily large simultaneously with $|Z|\le1$. It is bounded away from zero at fixed a and k when the $s_i$ lie in a fixed compact set. If all $s_i$ coincide the lower bound is (1). If some $s_i$ differ then the upper bound is strictly below one. In fact the entries of each vector cannot all coincide almost surely, by the strict unimodality of the normal density and the independent continuous Z.

When $a=1$ and $\max_i\log_2(2+|D_i|)=o(R)$, there is an exact answer even for these different ratios,
$$
        \Pr(\mathcal I_B)\ \longrightarrow                  \operatorname{erfc}\left(\sqrt{d/8}\,(\max_i s_i-\min_i s_i)\right).
                                                                                \tag{3}
$$
At $a=0$ a positive universal lower bound already fails for $k=2$ by the random-displacement calculation in Additive.

## 3. A common translation

We prove (2) first for equality of first-arrival symbols, including a common nonarrival symbol. Let $\Phi(t)$ be the unit coordinate vector for the first-arrival symbol of $\lfloor t\rfloor$, as in Additive. We may use real x uniform on the same shell. Replacing $\lfloor\lambda_i\lfloor x\rfloor\rfloor$ by $\lfloor\lambda_i x\rfloor$ costs $o(1)$ in probability, by the pair bound for a bounded set of integer displacements at deadline $\lfloor R/4\rfloor$ on a comparable shell. The end cells cost $O(1/X)$.

Put $H=2^{(1-a)R}$. Average the original equality indicator after translating x by z uniformly in $[0,H]$. This changes the integrated probability by $O(H/X)$ at the ends. For each x, the k translated symbols have marginal vectors
$$
       Q_i(x)=\frac1{\lambda_i H}
                   \int_0^{\lambda_i H}\Phi(\lambda_i x+D_i+w)\,dw .
$$
They all use the same z. At any symbol b the probability that all k equal b is bounded below by $(\sum_i Q_i(x)_b-k+1)_+$ by the union bound, and above by $\min_i Q_i(x)_b$. Sum these inequalities over b.

We evaluate the two resulting bounds. For either
$$
             W(z)=(S(z)-k+1)_+\qquad\text{or}\qquad W(z)=\min_i z_i,
$$
put $w(z)=W(z)/S(z)$ when $S(z)>0$ and zero otherwise. Write $q_b(x)=(Q_i(x)_b)_{i=1}^k$. Then
$$
       \mathbb E_x\sum_b W(q_b(x))
          =\sum_{j=1}^k\mathbb E_x\sum_b Q_j(x)_b w(q_b(x)).                   \tag{4}
$$
For every fixed j, if b is sampled from $Q_j(x)$, the vector $q_b(x)$ converges in law to $L^{(j)}$.

To check this last assertion directly, use [Landing share (4)](LANDINGSHARE.md) with the k widths $\lambda_i H$. Real lengths are allowed in that estimate since its proof uses interval integrals. Its common n satisfies $dn=(1-a)R+o(R)$, with retained log widths at least $R^{3/4}-O(\sqrt R\log R)$ up to a bounded change. Replace each $Q_i$ by
$$
              \mathbb E_v\Phi(2^{[u_i-v]_d}y),\qquad
       y=2^{-dn}x,\quad u_i=2M_i-\nu_i ,
$$
in integrated sum norm, where $v=V_n-2n$ is the centered sum of n positive geometric letters. In a monomial moment of $q_b$ averaged with weight $Q_j(x)_b$, use one independent clock per factor including the distinguished j. Telescoping costs $o(1)$ by the sum norm and the bound one on all factors. The resulting moment is the probability all finitely many symbols at these indices agree. By [Order (1)–(2)](ORDER.md), after truncating the indices to a large multiple of $\sqrt R$, only equality of the two outer indices matters up to $o(1)$. The central limit theorem gives the limit
$$
     \mathbb E\operatorname{erfc}\left(
         c\left(\max_l (Z_l+s_{i_l}/\sigma)-\min_l (Z_l+s_{i_l}/\sigma)\right)
                                    \right),
$$
where $i_l$ lists the factors with repetitions, the distinguished one included, and the $Z_l$ are independent standard normals. As in Landing share §3, center the random interval of radii U and V at the distinguished normal shifted by $s_j/\sigma$. The joint survival formula then gives precisely the moment of $L^{(j)}$. The truncation cost vanishes by tightness. This proves the asserted weak convergence by polynomial approximation. The bounded function w is continuous except possibly at the all-zero vector, which the limit avoids. Thus (4) converges to the corresponding right side of (2).

Nonarrival in each marginal has probability $o(1)$ by Additive §2. For the meeting event, a common state above B implies equality of symbols at B. Equal first states at most $2B$ imply a common state above B, since a shortcut loses at most a factor two. The two bounds just proved remain unchanged in the limit when B is replaced by $2B$ and R by $R-1$. This proves (2), hence also (1).

For (3) all displacements may be removed at cost $o(1)$ by the same pair bound, now with $\log_2(2+|D_i|)=o(R)$. Change each log ratio from $u_i-dM_i$ to $[u_i]_d$ using [Arcsine (4)](ARCSINE.md). The change is an integer multiple $dj$ with $|j|=O(\sqrt R)$, costing $o(1)$ in integrated symbol disagreement while the paths stay above the cutoff. Apply Order to the fixed list and its outer pair, and use the same comparison at $2B$. This proves (3).
