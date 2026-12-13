# Three-factor Collatz tables and planar tensors

**PROPOSED written theorem.** We use the planar tensor estimate
of [OpenAI, Arithmetic tensor geometry, Theorem 1.1][O] as stated,
in addition to the written inputs of [PRODUCTS](PRODUCTS.md).
The reduction below turns a table with little energy in the top
singular directions of every flattening into an approximate
diagonal. It allows modular errors of unbounded size. In particular
the reductions are local linear maps with controlled denominators.

## 1. Statement

Write $\log$ for binary logarithms here. Take three independent
inputs from intervals $[P_i,2P_i)$ as in PRODUCTS, each the full
integer or full prime set, $X=P_1P_2P_3$, $P_i\ge X^\Delta$.
Take M to be **any** of the three Boolean tests in PRODUCTS §1,
on the product of all three inputs. Write p for the corresponding
limiting mean and $V=p(1-p)$. For the finite test of reaching 1
within $\lceil8\ln X\rceil$ steps, $V>0$ if any positive input
fails to reach 1, by the dependencies in PRODUCTS.

Use uniform probability on the index sets, so that $\|\cdot\|_2$
is root mean square. Suppose
$$
       M=Z+G+L,\qquad Z\in2^{-b}\mathbb Z,\quad G\in2^q\mathbb Z
       \text{ entrywise},\qquad \|L\|_2\le\delta<\sqrt V             \tag{1}
$$
for fixed $\delta$, integers $q\to\infty$, $0\le b\le q/30$.
Place the three inputs at the vertices of a unit equilateral
triangle. Let P denote the supremum of the planar logarithmic
spectral functionals from [Theorem 1.1][O]. For some $c>0$, put
$r=\lfloor\min(c\log X,q/500)\rfloor$. For all sufficiently
large X,
$$
     \boxed{\quad P(Z)\ge0.38r.\quad}                              \tag{2}
$$
Consequently if Z is a sum of t local linear images of products
of pairwise wires, then
$$
      \max_{1\le i\le t}\sum_{j<k}\log d_{i,jk}
                      +\tfrac32\log t\ \ge\ 0.38r,                 \tag{3}
$$
where $d_{i,jk}$ is the dimension shared on edge jk in term i
(take 1 on absent edges). Indeed before the local maps, take a
direct sum with separate blocks at all sites and use additivity
before logarithms. This allows the edges used to vary between
terms. Comparing the three cut ranks separately can bound the
maximum capacity across each cut using three *different* terms.
We make no optimality claim about the constants in (3).

The obstacle to a proof of Collatz from this result is on the
upper-bound side. We have no construction of a cheap tensor
satisfying (1) with vanishing error for the late finite test.
For the central finite cutoff and $z$ fixed, the same lower
bound applies even under convergence of all starts.

## 2. A simultaneous witness

In each of the three singleton-versus-pair flattenings, use
singular values for probability spaces (Hilbert–Schmidt norm
equal to $\|\cdot\|_2$). With $A=M-p$, in each flattening
the top $X^{o(1)}$ modes have total squared energy $o(1)$.
Here is the extension of PRODUCTS needed for this claim.
Use $I=[1,8]$, $w(x)=X\Pr(u_1u_2u_3=x)$ and the analogous
signed b of PRODUCTS §2 (unrelated to the bit count above).
Take $A_{\rm freq}=12$ in the frequency range there.
In a single singular term, truncate the singleton function and
the pair function separately at $X^\alpha$, with $L^1$ cost
$O(X^{-\alpha})$ by independence. Their bounded product fits
the missing-coordinate tests of [ALL_PRODUCTS][A]. For example
a function of (2,3) omits 1 and a function of 1 omits 2.
The third test is 1. Use the three-variable version of hypothesis
3 there, degree one. In the small boxes of relative side
$X^{-2\kappa}$ the forbidden rational approximation now has
$\|q'\beta\|\le X^{-1+6\kappa+o(1)}$, $q'=X^{o(1)}$.
The same power saving survives both truncation and summation
over the subpower list as in PRODUCTS §2. Hypotheses 1 and 2
for w hold there for any fixed number of factors. The remaining
signed argument of PRODUCTS only uses these bounds, the fixed
support interval and the weighted second moment, unchanged by
conditional expectation. This proves the claim and $\mathbb EM\to p$.

Fix $\delta^2<w<V$. By subsequence contradiction there is $c>0$
such that for large X the sum over all three cuts of the energy
of the top $\lfloor X^c\rfloor$ modes is below $(V-w)/2$.
Use $R=2^r\le X^c$. Let $P_i$ now denote the orthogonal projection
on the singleton i onto the left singular functions of A with
singular value $>R^{-1/2}$. Each rank is at most R. Put
$$
            D=(1-P_1)(1-P_2)(1-P_3)A .
$$
The projections commute, so the squared loss is at most the sum
of the three removed energies and $\langle A,D\rangle=\|D\|_2^2$.
In each flattening, the other two factors act by contractions
on the opposite side. Thus
$$
  w\le\|D\|_2^2\le1,\qquad \max_i\|D_{(i)}\|_{\rm op}\le R^{-1/2},
  \qquad \|D\|_\infty\le(1+\sqrt R)^3 .                            \tag{4}
$$
For the last bound, at each point x the retained basis of the
range of $P_i$ satisfies $\sum_l|u_l(x)|^2\le
R\sum_l s_l^2|u_l(x)|^2\le R$ by the row norm bound on A.
Thus $P_i$ has sup-to-sup norm at most $\sqrt R$ by Bessel.

Take $B=M-L=Z+G$, so $\|B\|_2\le2$. Testing a constant by (4),
$$
  \rho=\langle B,D\rangle\ge w-\delta\sqrt w-O(R^{-1/2})\gg1 .
$$
Round $D/\rho$ entrywise to the nearest multiple of $1/R$,
obtaining E. Then
$$
 \mu=\langle B,E\rangle=1+O(1/R),\quad
 \|E\|_\infty\ll R^{3/2},\qquad
 \max_i\|E_{(i)}\|_{\rm op}\ll R^{-1/2}.                            \tag{5}
$$

## 3. Random local maps

Set $K=R^4$ and $d=\lfloor R^{1/3}\rfloor$. For every output
label $a\in[1,d]$ sample K independent copies of each input
$x_{ai},y_{ai},z_{ai}$ and K independent signs of each kind
$\epsilon_{ai},\eta_{ai}$. Everything is mutually independent,
including across labels. Write $[x]$ for evaluation at x.
Use these rows of three linear maps
$$
 \begin{split}
  U_a&=\sum_i\epsilon_{ai}[x_{ai}],\qquad
  V_a=\sum_j\eta_{aj}[y_{aj}],\\
  W_a&=K^{-3}\sum_{l,m,h}\epsilon_{al}\eta_{am}
                 E(x_{al},y_{am},z_{ah})[z_{ah}].
 \end{split}                                                       \tag{6}
$$
All indices inside the sums run from 1 to K. Write a prime for
application of these maps to a tensor. We claim
$$
         \mathbb E B'_{abc}=\mu\,1_{a=b=c},\qquad
         \operatorname{Var}(B'_{abc})\ll 1/R .                      \tag{7}
$$
The mean follows by sign matching. For the variance, the product
in a single expanded summand, apart from signs and $K^{-3}$, is
$$
       B(x_{ai},y_{bj},z_{ch}) E(x_{cl},y_{cm},z_{ch}).
$$
Take two copies. In the x slots, if $a\ne c$ the only sign match
is parallel, matching the two B slots together and the two E
slots together. If $a=c$, allow also the crossed pairing (B to E
of the other copy) and the trace pairing (B to E within each
copy). Each pairing has $K^2$ assignments. All four sign slots
identical are counted three times and cost a correction of
$2K$ assignments. The same rule holds in y, with $b,c$.
The z slots of the two copies have $K^2$ assignments.

To leading order use independent samples for each pair in each
coordinate and for the two z slots. This replaces the normalized
second moment by a sum over at most nine paired expectations,
each with coefficient one. Indeed by the counting above, all
corrections and accidental coincidences of distinct slots within
each label cost $O(1/K)$ of $K^6$ assignments. In every such
assignment either B individually sees the product law. By
Cauchy–Schwarz the error is at most
$O(\|B\|_2^2\|E\|_\infty^2/K)=O(1/R)$. These are coincidences
of *draw indices*, with no requirement to exclude equal values
of independent draws.

The double trace pairing occurs just for $a=b=c$ and contributes
$\mu^2$. Otherwise let S consist of z and any traced coordinates.
It is a nonempty proper subset. Integrate those variables within
each copy, obtaining twice the same kernel
$$
      C(u,v)=\mathbb E_s B(u,s)E(v,s)
$$
where u,v run over the complementary coordinates. Between copies
the remaining arguments are simply permuted by swaps in the
crossed coordinates. Thus the absolute contribution is at most
$\|C\|_2^2\le\|B\|_2^2\|E_{(S)}\|_{\rm op}^2\ll1/R$, by
Hilbert–Schmidt composition and (5) including transposes.
This proves (7). No fourth moment hypothesis on B is needed.

## 4. Bit cost

For the three-way diagonal $Y_{abc}=1_{a=b=c}$, (7) gives
$\mathbb E\|B'-Y\|_F^2/d=O(d^2/R)=o(1)$. Choose a realization
at least this good. U,V are integral and W has denominator
dividing $2^{13r}$. We have
$$
    Y=Z'+G'+(Y-B'),\qquad b'=b+13r,\quad q'=q-13r
$$
in the notation of [Theorem 1.1][O]. In particular $q'\ge1$,
$\beta=b'/(b'+q')\le1/30+13/500<0.06$, and
$\alpha=\log(1+3\|Y-B'\|_F/\sqrt d)=o(1)$.
The triangle has half-perimeter $3/2$, diameter one,
and Y has $d^3$ entries. Hence
$$
 P(Z)\ge P(Z')\ge
  \big(\tfrac32-\tfrac92(\alpha+\beta)\big)\log d
                -\tfrac32\log 3\ \ge\ 1.2\log d\ \ge\ 0.38r
$$
eventually. The maps can depend on the decomposition in (1).
Monotonicity is applied only after they are fixed.

[O]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex
[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/ALL_PRODUCTS.md
