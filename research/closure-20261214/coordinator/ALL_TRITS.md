# A real interval controls every finite trit moment, even at infinite precision

**Proposed written theorem with research inputs.** At a positive integer x, condition the fair series R to a right interval of width $2^{-m}$. Read the entire accompanying ternary series Z. Its conditional density relative to probability Haar has every finite moment, with the sharp dependence on m given below. Nevertheless it is **essentially unbounded on every open subset of the units**, even with the real interval fixed. The proof gives an explicit nested family of large values. Thus unlimited trit precision causes no further logarithmic entropy loss after the resolution is comparable to m, but a pointwise upper bound faces a different issue.

Inputs are [FIBRES](FIBRES.md) including its indicated pressure inputs, the strict mass estimate of [PR 231, TERNARY_TRACE §1][t], and the compression argument of [PR 229, Symbolic63Singular §2][s]. Compare [PR 238, REAL_COUNTS §5][c] and [TRIT_MOMENTS][g]. Their finite-grid bound at an individual integer follows by splitting according to the time of the last observed one. To replace the grid depth by the real precision even on the infinite trit space, we cut instead at the last crossing of a **real scale**. The unrestricted trit density itself need not have a finite second moment.

[t]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[s]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Singular.md
[c]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REAL_COUNTS.md
[g]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/TRIT_MOMENTS.md

## 1. Statements

Use the word law and maps of [CROSSOVER](CROSSOVER.md) and [TRIT_FIBRES](TRIT_FIBRES.md). Write $\lambda$ for Haar probability on $\mathbb Z_3$, $h=2^{-m}$, $m\ge0$ real, x a positive integer, $I=(x,x+h)$. Put
$$
             G\,d\lambda=h^{-1}\Pr(R\in I,Z\in\cdot)
$$
and write $G_k$ for its conditional expectation on the first k trits. Take $G_\infty=G$. For every $1<p<\infty$ and $\delta>0$,
$$
 \boxed{\displaystyle
 \int G_k^p\,d\lambda\ \ll_{p,\delta}
       (1+x)^{-2+\delta}(1+\min(k,m))^{(p-1)/2}.}                  \tag{1}
$$
For each fixed x the bound is two-sided in the scale factor, with constants depending on x and p. In particular, with natural logarithms,
$$
 \begin{split}
 H(Z\bmod3^k\mid R\in I)
          &=k\ln3-\tfrac12\ln(1+\min(k,m))+O_x(1),\\
 D_{\rm KL}({\cal L}(Z\mid R\in I)\Vert\lambda)
          &=\tfrac12\ln(1+m)+O_x(1).                              \tag{2}
 \end{split}
$$
The first formula is for finite k. All finite Rényi orders above one give the same leading loss. The lower estimates are for the positive probability law at x, so normalization by $\int G\asymp(1+x)^{-2}$ is harmless there.

At infinite order there is a sharp contrast. For every nonempty open interval $J\subset(0,\infty)$ and every nonempty open subset U of $\mathbb Z_3^\times$, the density of $\Pr(R\in J,Z\in\cdot)$ has **infinite** essential supremum on U. This statement uses no growth hypothesis on any ordinary path.

## 2. A residual estimate right at zero real drift

Use $\gamma=\log_2 3$, $d_n=n-\gamma Q_n$, $A_n=2^{-d_n}$ and $B_n=F_{e_1}\cdots F_{e_n}(0)$. For $r\ge0$ let $J_r$ be the density on the trits of the subprobability with
$$
                d_n>0\text{ for all }n>0,\qquad R\ge r .
$$
We claim, for every finite $p\ge1$ and some $c_p>0$,
$$
                         \|J_r\|_p\ll_p e^{-c_p r}.                \tag{3}
$$

First the event $22n-35Q_n>0$ for all $n>0$ has trit density $\Lambda$ bounded above and bounded below on the units, zero off the units. Indeed integrate the finite strict cylinder densities in [TERNARY_TRACE (4)][t] over any fixed trit cell. The events decrease to the specified event, and the densities converge uniformly. On this strict event $R\le C_0$ absolutely by the geometric bound on all the multipliers.

For the event of (3), cut instead at the **last** minimum t of $22n-35Q_n$, including date zero. It is finite almost surely by the strong law. The suffix is strict in the preceding sense. Let $q=Q_t$. The prefix has $q\ge22t/35$, $A_t\le1$ and $0\le B_t\le t/2$ since all the preceding multipliers are at most one. Thus $r\le t/2+C_0$ for a contribution. At fixed $(t,q)$ and a fixed trit argument z, the legal intercepts have numerators distinct and congruent to $2^t z\bmod3^q$. They are spaced by at least $A_t$ as real numbers. Distinctness at fixed length and count follows from peeling off the least binary position. Each contributes a density at most $A_t\|\Lambda\|_\infty$ by change of trit variable, including its probability $2^{-t}$. The whole row is therefore $O(1+t)$ pointwise. Its integral is $O(e^{-c t})$ by the fair binomial upper tail. Interpolate, sum in q and t and use the lower bound on t. This proves (3), including the empty prefix. In particular one need not impose a fixed positive linear drift on the entire path.

## 3. Last crossing and trit spacing

Take the last $n\ge0$ with $d_n\le m$. This exists almost surely, $m-1<d_n\le m$, and the suffix has strictly positive drift at **every** positive prefix by the last-crossing rule. Split G into nonnegative rows $G^{(n,q)}$ for this n and count q. For fixed q there is at most one possible n. In such a row set $A=3^q/2^n\in[h,2h)$.

For a prefix w to contribute one needs $B_w<x+h$. Group prefixes by
$$
                j=\left\lfloor(x+h-B_w)/A\right\rfloor\ge0 .
$$
The remaining real test is an interval of length $h/A\in(1/2,1]$ with upper endpoint in $[j,j+1)$. Hence the remaining R must be at least $(j-1)_+$. The trit contribution of w, including the normalization, is bounded by
$$
             (A/h)\,\mathbf1_{\text{legal at }z}\,
                       J_{(j-1)_+}((z-B_w)/A).
$$
The individual legality cell has Haar mass $3^{-q}$ and maps to Haar under the displayed substitution. Within each j the cells are disjoint by the same spacing as in §2. Write $M_j$ for the sum of their Haar masses. Then
$$
         \|G^{(n,q)}\|_p\ll_p\sum_{j\ge0} e^{-c_p j}M_j^{1/p}.
$$
For $j\ge1$, under ordinary independent continuation of any such prefix, the interval test has probability $\gg(1+j)^{-2}$ by the real density lower bound. At $j=0$ the residual interval might meet the positive line only in a tiny piece. Use the enlarged test $I'=(x,x+3h)$ for **all** j instead. This guarantees positive length at least $1/2$ in the positive axis with argument at most $j+3$. Since $3^{-q}=2^{-n}/A\le2^{-n}/h$, it follows that
$$
       \|G^{(n,q)}\|_p^p
           \ll_p h^{-1}\Pr(R\in I',\, Q_n=q).                    \tag{4}
$$
In this estimate the unrestricted event on the right is counted once per visit to the drift strip, which requires an occupation bound.

## 4. Paying for all the visits

For every fixed B and $\delta>0$, under the unnormalized measure
$\mathcal M=h^{-1}\mathbf1_{\{R\in I'\}}d\Pr$,
$$
  \mathbb E_{\mathcal M}
     \sum_{\substack{n\ge0\\m-1<d_n\le m}}
          \left(1+\frac{|n-m/\mu|}{\sqrt{1+m}}\right)^B
             \ll_{B,\delta} (1+x)^{-2+\delta},
             \qquad \mu=1-\gamma/2.                              \tag{5}
$$
Here is a proof to account for repeated visits. This measure has mass $O((1+x)^{-2})$. Under its probability normalization couple to a fair reference tape as in FIBRES using the pair counts. For
$D=1+\gamma\sup_n|Q_n-Q_n^*|$ the integral under $\mathcal M$ of every fixed positive power of D is bounded absolutely (with a constant depending on the power), by the **weighted** tail TV estimate and the successive matching construction. If $3h>1$ the same moment assertion follows by bounding $\mathcal M\le3\,d\Pr$ and simply using the actual counts. In that case the expectations below for the reference tape are bounded using the same domination.

For the fair drift $d_n^*$ consider visits to $[m-r,m+r]$, $r\ge1$. Their number has every fixed moment bounded polynomially in $1+r$, uniformly in m. Starting anywhere inside, the sum of future visit probabilities is $O(1+r)$ by the binomial tail after $4r/\mu$ dates. Stop first at entrance, then sum over ordered visit dates using the Markov property to obtain the moment bounds. Also the largest value of $|n-m/\mu|/\sqrt{1+m}$ at these visits, zero if none, has moments bounded polynomially in $1+r$. Indeed for $L>C(1+r)$ an earlier visit by $L\sqrt{1+m}$ requires an upward deviation at least $\mu L\sqrt{1+m}/2$ before date $m/\mu$, with probability $O(e^{-c L^2})$ by the maximal Hoeffding bound. On the late side use the same maximal bound on successive intervals ending at $m/\mu+2^{j+1}L\sqrt{1+m}$ with required deviation $\gg 2^j L\sqrt{1+m}$. This costs $O(e^{-c L})$ summed over j. Rounding dates only changes the constants.

Use these bounds on the events $2^j\le 1+D<2^{j+1}$ with $r=2^{j+1}+1$. Cauchy–Schwarz and the arbitrary moment bound on D give a bounded integral of every fixed power of the sum in (5). The final decay in x follows by Hölder with the mass bound and an arbitrarily high moment. This proves (5).

Weighted Hölder in n now gives
$$
   \int G^p\,d\lambda
     \ll_p(1+m)^{(p-1)/2}
          \sum_{n,q:\ m-1<n-\gamma q\le m}
          \left(1+\frac{|n-m/\mu|}{\sqrt{1+m}}\right)^{2(p-1)}
                    \int(G^{(n,q)})^p\,d\lambda .
$$
Here there is also at most one q per n. Apply (4)–(5). Projection to any k trits is contractive. For the other bound in (1) use [REAL_COUNTS §5][c] at one x. At fixed length through the k-th one each trit row is $O(1)$ by spacing, so weighted Hölder gives the factor $(1+k)^{(p-1)/2}$ times the integrated clock moment, bounded by $O_{p,\delta}((1+x)^{-2+\delta})$ by their (2) and Hölder. This fixed-x calculation holds at every finite p. The restriction $p<2$ in their summed conclusion is needed there when adding the norms over x. Enlarge h to the next dyadic width if needed. For $k=0$ use the mass directly.

## 5. The lower bound in both depths

Let $r=\lfloor\min(k,m)/8\rfloor$ and consider large r. Under the law given $R\in I$, the first r trits have TV error smaller than any inverse power of m from their exact pointwise law at $R=x$. Indeed use the coupling through $N_-$ in [CROSSOVER](CROSSOVER.md), which supplies at least r ones with this accuracy by the pair-count comparison. By [Symbolic63Singular §2][s], at odd x under the exact law these r trits lie on a set of Haar mass $O(1/\sqrt r)$, except with probability $O_x(\log(2+r)/\sqrt r)$. For even x prepend $v_2(x)$ zeros in the exact law at the odd part of x. This prefix has fixed positive probability and leads to the law at x with a unit scaling of Z, so the same concentration holds.

Projection onto this event alone gives relative entropy at least $\tfrac12\ln r-O_x(1)$ by the binary entropy inequality. Relative entropy increases with precision and is bounded above by the order-p Rényi divergence, which is at most $\tfrac12\ln(1+\min(k,m))+O_{p,x}(1)$ by (1). This proves (2) and all matching lower estimates, including for bounded r by the positive mass.

## 6. Infinite essential supremum in every unit neighborhood

Choose $0<a<b$ with $[a,b]\subset J$ and begin with any unit trit cylinder of depth d inside U. Use the prefixes
$$
                       0^j 1^l 0^L .
$$
Their intercept is $B=2^{-j}((3/2)^l-1)$ and multiplier is $A=2^{-j-L}(3/2)^l$. Their trit image is the ball of $-2^{-j}$ at depth l. Choose arbitrarily large j in the fixed residue class modulo $2\cdot3^{d-1}$ making this center lie in the initial cylinder. This is possible since 2 generates the units. Among these j choose l so that $2^{-j}(3/2)^l$ lies in a fixed compact subinterval of $(a,b)$ with nonempty interior. This is possible with $l>d$ and arbitrarily large j by irrational rotation, since $\log_{3/2}2$ is irrational. For sufficiently large j the intercept lies strictly inside $(a,b)$ with a fixed margin. Choose L once so large that $[B,B+A C_0]\subset J$.

On the subcylinder of depth $l+1$ still centered at $-2^{-j}$, the residual trit $(z-B)/A$ is a unit, since at the center it is $-2^L$. Restrict the unused word to the strict event of §2. The resulting contribution to the density is at least $c A$, a fixed positive lower bound independent of the depth. Repeat inside this subcylinder with strictly increasing j. The bit cylinders are disjoint by the first one position. Their lower bounds add on each successive smaller trit cylinder, proving the claim. In particular no inference at a moving ordinary address follows just from bounded finite moments.

The construction gives large lower bounds on positive-measure sets. It makes no assertion of an infinite value at an individual positive integer.

[all_trits_check.py](all_trits_check.py) verifies sample disjoint rows and two nested cylinders using exact arithmetic.
