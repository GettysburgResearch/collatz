# Joint atoms up to the inner spectral edge

**PROPOSED written results.** This continues [FIBERS](FIBERS.md) on the binary and ternary product $Z=\mathbb Z_2\times\mathbb Z_3$. Let $t>1$ and write $\kappa=\log_3 2$. For a forward or inverse word $W$ of length $l$ with $q$ odd bits put
$$
                    M_d(W)=3^{q-dl}.
$$
Let $L_{t,d}$ be the inverse shortcut operator of FIBERS with weights $3^{-dt}$ at the even inverse and $3^{(1-d)t}$ at the odd inverse. These are the original weights divided by $r^p$ when $t=ps$ and $r=(3^d/2)^s$. Consider probabilities satisfying $L_{t,d}^*\mu=\mu$. An atom at $(x,z)$ means a **joint** atom, with $x$ the binary site and $z$ the trit site.

Use $\theta=\theta_*$ and $t_*$ from [INNER](../coordinator/INNER.md). Thus $H_2(\theta)=\theta\log_2 3$ with $\theta\in(1/2,1)$, and $t_*=1+\log_3(\theta/(1-\theta))$. Put
$$
             d_0(t)=
             \begin{cases}
                t^{-1}\log_3(1+3^{t-1})&1<t\le t_*,\\
                \theta&t\ge t_* .
             \end{cases}
$$
The identification of $d=d_0(t)$ with the inner spectral radius uses the research inputs of INNER. The following existence statements use only the upper estimate in [EDGE §2](../coordinator/EDGE.md) and elementary estimates. The generic nonexistence assertion in §2 uses a different stated research input.

## 1. Above and at the boundary

Fix any rational binary site $x$ whose signed rational shortcut trajectory escapes or enters a negative cycle. Then for Haar-almost every $z$ an atomic probability exists with an atom at $(x,z)$ in either of the following ranges.
$$
               d_0(t)<d\le\kappa,\qquad
                \text{or}\qquad d=d_0(t),\quad t>t_* .            \tag{1}
$$
In particular, when $p=2,s=1$, the entire interval of positive spectral parameters $3^\theta/2\le r\le1$ admits individual high-site peaks at the prescribed binary point $-1$ and Haar-generic trits. The approximation in [FIBERS §4](FIBERS.md) applies with the edge ratios divided by $r$.

To prove this, choose $1<v<t$ with $vd>\kappa$ such that the trit sum
$$
             G_{t,d}(z)=\sum_{W\ {\rm legal\ into}\ z}M_d(W)^t
$$
has finite $v/t$ moment. For $d>d_0(t)$ choose $v$ slightly below $\min(t,t_*)$. Then $3^{vd}>1+3^{v-1}$ by continuity, using $3^{\theta t_*}=1+3^{t_*-1}$, which follows from the entropy equation. The fractional moment bound is the geometric series with ratio $3^{-vd}(1+3^{v-1})$ as in FIBERS (2). At $d=\theta$ and $t>t_*$ take $v$ slightly below $t_*$. Again $vd>\kappa$ since $3^{\theta t_*}>2$. Finiteness follows from the weak $t_*/t$ bound of EDGE. This uses the elementary upper bound only.

On the cut family of FIBERS §3 write $c_d=M_d(W)/M_d(E_j)$, with $E_j$ the first $j$ forward bits at the base. Since $q\le Q_j$ on that family,
$$
          c_d=c_\kappa^{d/\kappa}
                           3^{-(1-d/\kappa)(Q_j-q)}
                         \le c_\kappa^{d/\kappa}.                   \tag{2}
$$
The deterministic signed-path argument there gives $\sum c_\kappa^w<\infty$ on the family for **every** $w>1$. Hence $\sum c_d^v<\infty$ by taking $w=vd/\kappa$. Each cut endpoint is Haar as before, so the $v/t$ moment argument proves finite total atomic mass.

For each fixed $t$ in (1), the same full-measure set can be used throughout the displayed range of $d$ when $t>t_*$. In fact for ancestors of total inverse length $l$ at spine date $j$ the full-tree weight $c_d^t$ has logarithm affine in $d$. Finiteness at both endpoints implies finiteness throughout by Hölder. When $1<t\le t_*$ use a countable family approaching $d_0(t)$ from above.

## 2. The other regime has no such generic peaks on its boundary

**Source-qualified assertion.** For $1<t<t_*$ at $d=d_0(t)$, Haar-almost every trit $z$ admits **no joint atom at any binary site**, simultaneously over all probability solutions.

We use the subcritical absolute continuity theorem and martingale convergence in [PR 237, TILTED (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md), with its inputs. Put $P=3^{t-1}/(1+3^{t-1})$, strictly between $1/2$ and $\theta$. The normalized weights are $1-P,3P$. Keep in $G_{t,d}$ the inverse words stopped at the $k$-th odd step, for each $k\ge1$. Their sum at fixed $k$ equals
$$
                              3^k\mu_P(z+3^k\mathbb Z_3),
$$
where $\mu_P$ is the address law of independent geometric gaps of parameter $P$. Indeed the weight of a stopped word is $3^k$ times its gap probability, and inversion tests precisely that address cylinder. By the cited input these densities converge almost everywhere to a probability density $D_P$ on the units. It is strictly positive almost everywhere there. To see this, the first raw bit in the address law gives $D_P(y)\ge(1-P)D_P(2y)$ almost everywhere. The zero set on units is therefore invariant under doubling modulo null sets. Doubling is ergodic there since it cyclically permutes the unit classes at every finite trit depth. Thus $G_{t,d}=\infty$ almost everywhere on units.

Remove also the null sets obtained by pulling the exceptional unit sites back through all finite forward affine words, and remove the countably many trit coordinates of periodic product points and all their finite affine preimages. If a joint atom existed at a remaining trit site, it would propagate along its forward orbit by the positive single-site equation. A binary sequence of all zeros is impossible because the multiplier $3^{-dt}<1$ would force unbounded masses. At the first odd step its trit image is a unit. The forward path cannot be periodic or become periodic by the excluded sets. Its entire incoming tree has distinct vertices, since a repeated vertex at different depths would yield a cycle at the root. The mass there is the root mass times $G_{t,d}$, a contradiction.

We do not decide the generic trit question at $t=t_*$ or exclude exceptional trit atoms by this argument.

## 3. The remaining rational sites at any parameter in (1)

Suppose the rational binary orbit enters a positive nonzero cycle with odd fraction $P_c$. We can take $x$ on the cycle by forward propagation for necessary conditions. Let $\mathcal C$ be its signed rational basin in the fixed lattice $D^{-1}\mathbb Z$, with $D$ the reduced denominator of the cycle, prime to six. For $w\in\mathcal C$ let $l(w)$ be time to first cycle entry and $q(w)$ the intervening odd count, both zero on the cycle. Define
$$
                      J(v)=\sum_{w\in\mathcal C}
                                  3^{v(q(w)-P_c l(w))}.
$$

* If $P_c<d$ there is no joint atom over $x$, by the cycle product bound on the binary marginal. This includes the standard cycle in (1).
* If $P_c=d$ the only possible trit for a cycle site $x$ is $z=x$, and an atom there exists exactly when $J(t)<\infty$. Indeed otherwise successive full laps give distinct atoms of equal mass. The full-lap trit map has unique periodic point $x$ by strict three-adic contraction. At the aligned point the entire incoming tree is precisely the lattice basin, because the odd inverse test is exactly the condition of remaining in the lattice. The periodic weights are consistent and give total mass comparable to $J(t)$.
* If $P_c>d$ an atom at any trit site requires $J(td/P_c)<\infty$. In particular every member of this basin then enters the cycle within $O(\log(2+|w|))$ steps. In the opposite direction, finiteness of $J(vd/P_c)$ for one of the moment choices $v$ of §1 suffices for atoms at almost every trit.

Here is the last assertion. The aligned trit is impossible at $P_c>d$ by the cycle product in the full single-site equation. Otherwise the spine has no repetitions. Repeat the cuts in FIBERS §3. At a fixed date $j>0$ the side vertices up to the cut are among lattice points first reaching that cycle phase. For each fixed $w$ only dates with $Q_j\ge q(w)$ and the correct phase can occur. The normalized weight at such a date is
$$
                3^{q(w)-d l(w)}\,3^{-Q_j+dj}.
$$
Since $Q_j=P_c j+O(1)$, summing the $v$-th powers over the possible dates gives at most a constant times $3^{(vd/P_c)(q(w)-P_c l(w))}$ by geometric summation. This proves the sufficient direction by the same cut argument. For necessity use the first positive date of that phase with $Q_j\ge q(w)$, which has $j=q(w)/P_c+O(1)$. The inverse word of $w$ is legal there by the trit test through $q(w)\le Q_j$, whether or not some initial even steps of its forward word would fall beyond the cut. This gives distinct full-tree vertices for distinct $w$. Their $t$-th powers give the required lower bound. Finally the signed-path estimate in FIBERS gives $3^{q(w)-\kappa l(w)}\asymp1/|w|$ away from the cycle. Since $P_c<\kappa$, boundedness even of individual terms of $J(td/P_c)$ forces the logarithmic time bound.

The criterion does not produce a positive nonstandard cycle. It separates the generic trit behavior of an escape from the additional ordinary first-arrival restriction that would be required at such a cycle.
