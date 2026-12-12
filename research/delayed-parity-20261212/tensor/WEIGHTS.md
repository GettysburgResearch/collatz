# Product weights and orthogonal error

**PROPOSED variants of [ENTROPY](ENTROPY.md), using the same
external inputs.** The following two observations came from
review of the entropy argument. They permit biased product
sampling and a direct Frobenius cosine estimate. Use the
notation of ENTROPY and binary logs throughout.

## 1. Arbitrary local weights

At each point i of S choose nonnegative weights $p_i(a)$
on its symbols. Put $p(u)=\prod_i p_i(u_i)$, and suppose
the sum of p on the support of Y is positive. Define
$$
  \|T\|_p^2=\sum_u p(u)|T_u|^2,\qquad
      \mu(u)=\frac{p(u)\mathbf1_{\{Y_u\ne0\}}}
                        {\sum_{v:Y_v\ne0}p(v)} .
$$
One can use the entropy function of $\mu$ in ENTROPY (1)
and the weighted norm in its $\epsilon$. This includes the
simultaneous errors with the original grids.

Indeed first take positive integer weights and replace
every symbol a at i by $p_i(a)$ clones. Entries in all
four tensors on the cloned tuples are unchanged. These are
local maps with local left inverses, so all spectral values
are unchanged. Norms become exactly the weighted norms.
The uniform support, on forgetting the clones, has law
$\mu$. On any subset J its entropy increases from that
of $\mu$ by
$$
                   \sum_{i\in J}\mathbb E_\mu\log p_i(u_i).
$$
These terms cancel from the mutual information.
Apply ENTROPY to the clones. Scaling individual weight
lists and taking limits proves the variant as stated,
by continuity and the strict inequality $\theta>0$.

With no grid the target may therefore have arbitrary
nonzero magnitudes that factor over the points on its
support. Divide out those positive local factors, choose
their squares as weights, and apply the unit phase
version. The resulting law on the original tensor is
proportional to squared magnitudes, and the ordinary
Frobenius norm applies. The same cloning proof in
[LATTICE (2)](LATTICE.md) gives its exact lower bound
for arbitrary local weights and any nonzero coefficients.

## 2. Orthogonal decomposition over the complex numbers

Suppose there is only norm error. Take $\|Y\|_p,\|X\|_p>0$
and weighted cosine
$$
             \gamma=\frac{|\langle X,Y\rangle_p|}
                                 {\|X\|_p\|Y\|_p}>0 .
$$
Use uniform support with unit weights if none are specified.
Write w for the mutual information integral on the law
in §1 and $\Delta=\Delta(S)$. We propose
$$
 \boxed{\displaystyle
  \gamma^2(w-\mathcal P(X))
       \ \le\ (1-\gamma^2)(\mathcal P(Y)-w)
                  +\Delta\mathsf h(\gamma^2,1-\gamma^2).}           \tag{1}
$$
The right side may instead use
$\max(0,\mathcal P(L)-w)$ in place of $\mathcal P(Y)-w$
with L the orthogonal residual of Y after projection to
the line of X. The first version avoids charging separately
for this residual. As in §1 it suffices to prove the
result without weights and with unit phases. The cases
of weights and factored amplitudes follow by the same
reductions. Here $\mathcal P(Y)\ge w$ by LATTICE (2).

Write Y as $Z+L$ where Z is that projection and
$\langle Z,L\rangle_F=0$. Then
$\|Z\|_F^2=\gamma^2\|Y\|_F^2,\ \|L\|_F^2=(1-\gamma^2)\|Y\|_F^2$.
If L vanishes, (1) follows directly. Otherwise follow
ENTROPY §§2–5, choosing the common probes to test
$Z\otimes B$ and $Y\otimes B$, also $L\otimes B$ for
the residual version. The support words, auxiliary
indices, local checks and color lists are unchanged.

Use all $n_*$ tile positions and expand $Y=Z+L$.
Discard the terms with fewer than $\delta n_*$ copies
of Z, for fixed $0<\delta<\gamma^2$. To estimate the
expected squared norm of this discarded sum on a
prescribed color list, first average the edge signs.
This leaves squared magnitudes on individual internal
assignments, including **all** the summands on that same
assignment together. We may now remove the color
constraints for an upper bound by nonnegativity.
Averaging over edge permutations leaves the product
count in ENTROPY (10), with inner products instead of
squared norms for pairs of terms. Two different placements
of L give a factor $\langle Z,L\rangle_F$ or its conjugate,
hence zero. The squared norm bound is exactly the ideal
expected count times the binomial probability
$$
                     \Pr\{\mathrm{Bin}(n_*,\gamma^2)<\delta n_*\}.
$$
This is exponentially small relative to that count.
Consequently the simultaneous choice of error bound,
colors and good assignments in ENTROPY §5 goes through.

For the version with L in the bound we already have a sum
over placements with at least $\delta n_*$ copies of Z.
For (1), in the retained terms expand $L=Y-Z$. Collect
equal placements. Each term still has at least
$\delta n_*$ copies of Z, and the new scalar coefficient
for any such placement depends only on the total count
of Z by permutation symmetry. The spectral cost of
these scalars is zero. Now apply ENTROPY §6 with two
categories. For proportion $r\ge\delta$ of Z we need
$$
 r(w-\mathcal P(X))>
       (1-r)(\mathcal P(Y)-w)+\Delta\mathsf h(r,1-r)
$$
to obtain the contradiction. The right side divided by r
is nonincreasing in r. If (1) fails, take $\delta$ close
enough to $\gamma^2$ and the probe tolerance sufficiently
small. This proves (1) and the residual version.

When $\mathcal P(Y)=w$ this gives the explicit bound
$$
      \gamma^2\le \mathrm e\,
               2^{-(w-\mathcal P(X))/\Delta}\qquad(\Delta>0),
$$
by $\mathsf h(r,1-r)\le r\log(\mathrm e/r)$. The hypothesis
holds for the finite abelian codes of [CODES](CODES.md)
by the preprint's exact cut formula. For the parity tests
of [PLACEMENT](PLACEMENT.md) there can be additive error
in the spectral value, and §4 of that note uses translation
instead.


## 3. A relative entropy cost for general coefficients

Here allow any complex coefficients on the support of Y.
Keep the product weights in §1. Let $\nu$ instead assign
probabilities proportional to $p(u)|Y_u|^2$, and write
$D=D_{\rm KL}(\mu\Vert\nu)$ in bits. For any
$0<\delta<\gamma^2$ with
$$
 D_{\rm KL}\big((\delta,1-\delta)\Vert
                   (\gamma^2,1-\gamma^2)\big)>D,                  \tag{2}
$$
inequality (1) holds with **every** occurrence of
$\gamma^2$ in that inequality replaced by $\delta$.
As before w uses $\mu$. The endpoint $\gamma=1$ follows
from the exact bound or by continuity. This variant only
concerns complex norm error.

After cloning it suffices to work with unit weights.
Normalize Y to have mean squared magnitude one on its
support. In the planting of ENTROPY §4 the expected log
squared magnitude of each individual tile entry is $-D$.
Under planting these entries are independent and the
logarithms are bounded for fixed Y. Add a condition for a
good assignment that its ideal coefficient before signs has
magnitude at least $2^{-(D+\epsilon)n_*/2}$. Its probability
tends to one by the law of large numbers. The count and
uniqueness argument is unaffected, and the normalizing
assumption gives the same ideal expected squared norm as
the expected assignment count.

In the discarded sum of §2, the lower binomial tail is at
most $2^{-(D+3\epsilon)n_*}$ for sufficiently small fixed
$\epsilon>0$ by (2). Therefore the simultaneous selection
in ENTROPY §5 can require maximum error at most
$2^{-(D+2\epsilon)n_*/2}$ on every color list. The exceptional
probability is still exponentially small since $N=o(n_*)$,
and good assignments still have their own coefficients by
uniqueness.

Finally in [FLUX §3](FLUX.md) cancel each decoded good
coefficient at one outer pole by its inverse. This enlarges
the error bound by at most $2^{(D+\epsilon)n_*/2}$ besides
the usual $2^{O(N)}$ amplification. The exact support
preparation in FLUX §2 can supply arbitrary complex
coefficients with no effect on the approximate branch.
The resulting error remains $2^{-\omega(N)}$. This proves
the variant. When $D=0$ we may pass to the limit
$\delta\uparrow\gamma^2$, recovering (1).
