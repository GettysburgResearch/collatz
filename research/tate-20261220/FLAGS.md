# Passing the separate-input estimates through degeneration

**PROPOSED.** We refine [POSTERIOR](POSTERIOR.md). Work over an algebraically closed field, in particular $\overline{\mathbb F}_2$. We use the elementary algebraic geometry fact that the projection of a closed incidence condition with an auxiliary projective variety is closed. This applies to subspaces and flags via Grassmannians. No arithmetic or exchange hypothesis is used.

For a local tuple write $L$ for its number of available templates, $b$ for maximum template dimension, $m$ for memory dimension, $s$ for the maximum number of distinct templates used **at one input**, and $\eta$ for the common-kernel error fraction. These may vary by cell. The approximation order is as in [MASKS](MASKS.md), simultaneous conjugation of a sum of templates with perturbation, followed by Zariski closure. Treat the identity as an extra fixed letter. In particular do not perturb it. We have two useful regimes.

1. With $\eta=0$, the statements below incur no perturbation cost, with **arbitrary** degeneration.
2. With $\eta>0$ and degeneration after perturbation, one can use a cost $\xi=\min(1,s b^2\eta)$ at this cell. Without degeneration one can instead keep [POSTERIOR §1](POSTERIOR.md) with cost $\eta$, or put the perturbation on the *final* tuple after exact degeneration and pay $\eta$ for rank or rank-distance estimates by the triangle inequality. Stable rank itself need not be continuous in rank distance.

## 1. A large simultaneous flag

In the first two regimes (closure taken last), the actual tuple on each symbol has an invariant subspace of codimension at most $m\xi$ with an invariant flag of at most $b$ layers. Each quotient is a direct sum of tuples from a fixed list of at most $Lb$ simple constituents. Here simple means no common proper nonzero invariant subspace. The subspace and multiplicities can depend on the symbol. If templates are already semisimple, only one layer is needed in the subspace. For a bound in terms of **distinct** simple types one can use their actual count instead of $Lb$.

Proof before closure. In a summand of the form $K^e\otimes K^{t}$ consisting of $t$ copies of a template of dimension $e$, choose a subspace $W\le K^t$ so that $K^e\otimes W$ lies in the common kernel. Each of the $e$ basis vectors in the first factor imposes at most $m\eta$ linear equations. This loses at most $e^2 m\eta$ dimensions. Sum over the distinct templates present. The remaining spaces are invariant under the whole perturbed tuple. Choose once and for all a composition series of each template and take their layerwise sums, padding by zero layers.

To pass to closure, fix a choice of flag dimensions and simple multiplicities (finitely many possibilities for each fixed problem). Invariance is closed. On each graded piece, require the tuple to be in the orbit of its prescribed direct sum of simple tuples. This orbit is closed, as detailed below. In local frames on the flag variety these are closed conditions. Project away the flag by projectivity and take the finite union. This proves the assertion even if conjugations diverge.

Here is a justification of the orbit assertion valid also in positive characteristic. On a finite list of pairwise inequivalent simple modules the algebra of words with scalar coefficients, including the empty word, maps onto the product of their full matrix algebras. Indeed on each module take a basis and form one vector of all these basis elements in the direct sum of corresponding copies. The word algebra generates the whole sum from this vector. Otherwise the quotient by the generated submodule has a simple quotient, giving a nonzero map to a simple module annihilating the vector. A nonzero restriction to a summand is an isomorphism. Maps from inequivalent summands vanish, and after identification all other restrictions are scalar by the eigenvalue argument for a commuting endomorphism. This contradicts the linear independence of that basis. Arbitrary images of all bases thus occur simultaneously.

At an orbit limit all word relations still hold, so this product of full matrix algebras acts on the limit. The diagonal matrix units split its space into summands, and the off-diagonal units identify those within a factor. Their multiplicities cannot change, since each diagonal unit is an idempotent with fixed characteristic polynomial (use the multiplicity of the root one, even in positive characteristic). This gives the same tuple up to conjugation.

## 2. What is preserved by the flag

For $d$ cells use subscripts $i$ and set
$$
          \Xi=\sum_i\xi_i,\qquad H=1+\sum_i (b_i-1).
$$
Take the product of the good subspaces with the arbitrary workspace. It has relative dimension at least $1-\Xi$. Filter by the **sum** of layer indices, giving at most $H$ layers, since a strictly decreasing step at one cell decreases the total. On the diagonal we see the separate choices of simple tuples and the fixed workspace matrices. Sample a simple type at each cell by its share of the **original** dimension. Use an extra null symbol for missing mass. These samples are independent given the inputs. Thus the alphabet size is at most $L_i b_i+1$, with the extra one unnecessary at zero cost.

Let $\bar R$ be the expected normalized rank on these sampled blocks, scoring zero for any null choice, at a fixed input. For a test $T$ in [POSTERIOR §1](POSTERIOR.md),
$$
 \bar R\le\rho(T),\qquad
 1-\bar R\le \Xi+\min\{1-\sigma(T),\ H(1-\rho(T))\}.              \tag{1}
$$
The first bound is triangular rank subadditivity on the diagonal in the direction $\operatorname{rank} T\ge\sum\operatorname{rank} T_{jj}$. For the stable bound use the splitting of characteristic polynomials and $\sigma\le\rho$. For the rank bound, nullity on **each** graded piece is at most the full nullity. Indeed on an invariant subspace $V_j$, rank is at most $\dim V_{j-1}$ plus the rank on the quotient, so its nullity dominates the quotient nullity. Sum over at most H layers. If upper triangular extensions are absent, take $H=1$. The first bound applies to $T-I\otimes D$ too, for any fixed workspace operator D, since this operator also preserves the filtration.

## 3. Consequence for the original profile

If the charged average ranks are at most $1-g(z)+\epsilon$ and the mean corank and mean stable corank at zero are $f,f_s$, [POSTERIOR (4)](POSTERIOR.md) becomes, for $1\le j\le k$,
$$
 (1-L'/3^j)_+(G_j-\epsilon)_+
 \le\left(\sqrt{\Xi+\min(f_s,Hf)}+
                       \sqrt{2\ln L'/(d-2)}\right)^2,\qquad
 L'=\max_i(L_i b_i+1).
$$
Apply that proof to the block scores (1). In particular exact degeneration, perfect rank at zero, $d\asymp k^2$, negligible $\Xi$ and a limiting gap at level $k$ require almost $3^k$ **simple types** for vanishing error, measured by the maximum cell count including its null type. It is enough to have near-identity in mean rank distance at zero, by the stable bound. Arbitrary matrix approximation has a further obstruction in [DIAGONAL](DIAGONAL.md).

**Boundary.** A subexponential list of subexponential templates can have $s b^2$ much larger than any polynomial. A polynomially small perturbation before closure can therefore make this estimate vacuous. [MASKS](MASKS.md) treats that part of the model under the external exchange input, without this quantitative rate curve.
