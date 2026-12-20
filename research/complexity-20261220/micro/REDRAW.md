# The distribution of the rare uncertain binary prefixes

**PROPOSED, source-qualified.** This gives the first nonzero term at the small-hidden-block endpoint of [Bands](../landing/BANDS.md). We use [Moving §§2–4,6](MOVING.md), including the two-color comparison, and the one-row count limit of [PR 230, Flow][flow]. It requires no averaged sparse-toggle geometry. The [mask extension](MASKS.md) uses that extra input.

## 1. Result

Use $T(2v)=v,\ T(2v+1)=3v+2$, $Q_t$ the number of odd departures before t, $\gamma=\log_2 3,\ \mu=1-\gamma/2$. Let f be a fixed Boolean mark invariant above a fixed cutoff with natural mean p, and put $V=p(1-p)$. We may also use as the observed table $F_n$ a test for reaching one fixed positive site by date $5n$, taking f to be the corresponding eventual hit. Otherwise $F_n=f$. Thus a nontrivial finite example is the visit to 5, with $V>0$ under [Renewal §7](../flip_audit/RENEWAL.md) since visits to 5 and 85 are disjoint.

Draw X uniformly on the integers in $[2^n,2^{n+1})$, reveal all except its b lowest bits, and put
$$
   b\longrightarrow\infty,\qquad b=o(n),\qquad
   P_n=\mathbb E[F_n(X)\mid\lfloor X/2^b\rfloor],\qquad
   e_n=\sqrt{b/n}.
$$
For every continuous g on $[0,1]$, with $\Phi$ the standard normal distribution function,
$$
 \boxed{\displaystyle
  \frac{\mathbb E[P_n(1-P_n)g(P_n)]}{e_n}
   \longrightarrow
    \frac{2V}{\sqrt\pi}\int_{\mathbb R}
          \Phi(z)(1-\Phi(z))g(\Phi(z))\,dz.}                      \tag{1}
$$
In particular the optimal squared prediction error given the shown bits is $(2V/\pi+o(1))e_n$. The best Boolean prediction error is $(2\sqrt2 V/\pi+o(1))e_n$. The first follows from $\int\Phi(1-\Phi)=1/\sqrt\pi$ by the mean positive difference of two standard normals. For the second take $g(q)=1/\max(q,1-q)$ and use $\int\min(\Phi,1-\Phi)=\sqrt{2/\pi}$.

On any compact interval strictly inside $(0,1)$ the measures $e_n^{-1}\mathcal L(P_n)$ converge against continuous compactly supported tests to the image of $2V\,dz/\sqrt\pi$ by $\Phi$. Thus for $0<\alpha<\beta<1$,
$$
   \Pr(\alpha<P_n<\beta)
      = e_n\left(\frac{2V}{\sqrt\pi}
            [\Phi^{-1}(\beta)-\Phi^{-1}(\alpha)]+o(1)\right).     \tag{2}
$$
The endpoints have zero mass in this limiting measure. A weak limit equal to a Bernoulli law alone would give no rate here.

## 2. Initial ordered gaps

Use a fixed number l of independent redraws of the b low bits on one common high word. Write $t=\lfloor(1-\kappa)b/\mu\rfloor$ for fixed $0<\kappa<1/2$, so $b<t<n$ for large n. Sort by $Q_t$, breaking ties by index. Under this ordering write $G_i$ for the count at rank i and $F_i$ for the corresponding mark.

Conditional on the common high word, the launches are independent and uniform on a single translated interval of length $2^b$. By [Flow, assertion 1][flow] with multiplier 1 the centered counts divided by $\sqrt t/2$ converge to independent standard normals, uniformly over these translations by the sequence criterion. Their unconditional marginals are exactly binomial, so moments converge. For $i<j$, with $Z_{(i)}$ the order statistics of l independent standard normals,
$$
  \mathbb E(G_j-G_i)/\sqrt b
       \longrightarrow \frac{\sqrt{1-\kappa}}{2\sqrt\mu}
                            \mathbb E(Z_{(j)}-Z_{(i)}).          \tag{3}
$$

Consider a fair tape extension and the selected pair of ranks after t steps. Write $A_{ij}$ for its limiting expected absolute count gap on this extension. It is finite by [Tail §1][tail]. At any fixed affine chart with current gap h and normalized displacement R, the remaining expected increase is bounded by
$$
                         C(1+\sqrt{\log(2+R)}) .
$$
Indeed combine the exact survival limit [Tail (1)][tail] with the last bound of [Ties (1)][tie] at that chart. The constant is absolute, so the inequality for the resulting harmonic function holds pointwise on all charts.

At t the normalized displacement is at most $2^b3^{G_i}2^{-t}$ plus the sum of two absolute additive intercepts. This follows by subtracting the states after normalizing the higher grade by $3^{G_j-G_i}$. The intercepts have bounded square-root means by the affine recurrence on each tape marginal, allowing a fixed factor l for selection. Also $\mathbb E|G_i-t/2|=O_l(\sqrt b)$. Hence $\mathbb E\log(2+R)=O_l(1+\kappa b+\sqrt b)$ and
$$
  0\le A_{ij}-\mathbb E(G_j-G_i)
             \le C_l(1+\sqrt{\kappa b}+b^{1/4}).                  \tag{4}
$$
In particular the coefficient for two independent redraws in Moving §6 satisfies
$$
                 A_{\rm redraw}/\sqrt b\to 1/\sqrt{\pi\mu}.
$$
For two draws the absolute gap is unchanged by the sorting, so send $\kappa$ down to zero in (3)–(4). Consequently simultaneous nonfusion at the critical date has probability $(2/\pi+o(1))e_n$ by Moving (2).

## 3. Two selected colors

For the pair of ranks $i<j$ we have
$$
    \Pr(F_i=1,F_j=0)
       =2\sqrt{\mu/\pi}\,V A_{ij}/\sqrt n+o(e_n)                  \tag{5}
$$
at each fixed $\kappa$, and the same formula with labels exchanged. Here are the details for applying Moving under the order-statistic selection.

* The ordering is determined by the prefix through t and the low redraws. From t onward the common unread word is fresh, with the same two affine charts as in Moving. Every marginal deviation estimate for a selected arm, including a maximal tail before the fresh cut, holds at cost at most l by a union over the original arms. By (3)–(4), $A_{ij}\asymp_l\sqrt b$ for fixed small $\kappa$ and sufficiently large b. Use the cut $s=\lfloor\sqrt{bn}\rfloor$ in Moving §2. Then $t=o(s)$ and $s\log(2+\sqrt{n/b})=o(n)$. At s the residual relative to the first draw on each arm has bounded square-root mean by the deterministic initial bound $2^b$ and marginal contraction. Thus the remaining absolute-gap increase is $O_l(1)=o(A_{ij})$ and the early-tie error after s is $O_l(1/\sqrt n)=o(e_n)$ for ties bounded away from the end of the tape observation. This suffices in place of the absolute little-oh in Moving (5). The same entrance and moment arguments apply, as do the prescribed-prefix comparison and the integration at $m=\lfloor n/100\rfloor$. One can take any selected draw as the common real reference from m because the pairwise raw displacements are at most $2^b$.
* The mark f can be included in the finite coloring at the representative in Moving §3. All actual states through the joining date there stay above the fixed cutoff with probability tending to one in the prescribed-prefix comparison. Indeed the nominal linear part is at least $2^{N'-1}$ up to the crossing, and the further steps before joining number at most $N'/3+O(\sqrt n)$ with $N'=\lfloor\kappa' n\rfloor$ for the independent terminal cut $\kappa'$ there. Up to m use the worst halving bound. At m keep the original names of the two arms when sorting by their new grades. The conditional product law on the distinct part in Moving §3 is independent of this permutation of the labels. The two probabilities for opposite specified colors are both V.
* On fusion by $j_*=\lfloor n/\mu\rfloor-\lfloor n^{2/3}\rfloor$ the two colors coincide except for an earlier visit to the fixed cutoff. Such a visit by $j_*$ costs $O_B(n^{-B})$ for every fixed B, by [Uniform (1)](../response/UNIFORM.md). Indeed $T^u X\ge 3^{Q_u(X)}2^{-u}X$ forces a centered fluctuation of order at least $n^{2/3}$, and we can take an arbitrarily high moment. On the surviving fraction of order $e_n$, a finite true hit after $5n$ costs $o(e_n)$. The representative reaches one of a fixed finite list of floor endpoints by date $n/\mu+O_{\Pr}(\sqrt n)$ in the comparison of Moving §3. On that list every finite remaining first hit has a bounded delay. Remove the exceptional mass as in that argument. This justifies the finite table in (5).

Thus (3)–(5) give the following estimate as first n grows at fixed $\kappa$ and then $\kappa$ decreases,
$$
 e_n^{-1}\Pr(F_i=1,F_j=0)
          \ \longrightarrow\
             \frac V{\sqrt\pi}\mathbb E(Z_{(j)}-Z_{(i)}).          \tag{6}
$$
The iterated statement means the limsup of the absolute error goes to zero. The ranks depend on the first cutoff $\kappa$.

## 4. One change of color

For any three ranks $i<j<k$ the sum of the first two adjacent disagreement indicators minus the outer disagreement indicator equals twice the indicator of the pattern $010$ or $101$. By (6) its expectation is $o(e_n)$ in the iterated sense, since the expected spacings add. A finite union bound shows that at this scale the sorted color string has at most one change, except for negligible mass.

Take $l=r+s$, $r,s\ge1$. The probability of exactly r successes equals $\binom{l}{r}\mathbb E[P_n^r(1-P_n)^s]$ by conditional independence of the redraws. Up to the preceding error it is the probability of a $10$ transition at rank r plus that of a $01$ transition at rank s. The expected spacings at those two cuts coincide by symmetry. Integrating the event that precisely r of l independent normals lie below z gives
$$
 \mathbb E(Z_{(r+1)}-Z_{(r)})
           =\binom{l}{r}\int_{\mathbb R}\Phi(z)^r(1-\Phi(z))^s\,dz .
$$
Use (6) and divide by the binomial coefficient. The left side involving $P_n$ is independent of $\kappa$, so these are ordinary limits. Taking $s=1$ gives all polynomial tests of the weighted measures in (1). Their total masses converge as well, so uniform polynomial approximation proves (1).

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[tail]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/TAIL.md
[tie]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/TIES.md
