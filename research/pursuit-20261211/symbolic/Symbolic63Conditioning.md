# The intermediate odd endpoint jointly with its elapsed time

**Proposed written theorem.** Take integers \(k\to\infty\) and
\(r\ge 3k/2\), and set \(m=r-k,\ D=3^m\). Start uniformly from
\(p\in[1,3^r]\cap\mathbb Z\). Divide out its initial powers of
two, then take k odd steps from
[Meshes, (2)](Symbolic63Meshes.md) at the assigned denominator
\(3^r\). Write u for the odd numerator at the remaining level m,
and A for the **total** number of halvings, including the initial
powers. In particular
\[
                           2^A u\equiv p\pmod D.                    \tag{1}
\]
The random variables A and u become asymptotically independent,
with quantitative bounds and an explicit main term.

Use independent gaps \(G_i\) of probabilities
\(\Pr(G_i=a)=2^{-a}\) for positive integers a, set
\(S_k=\sum_{i=1}^k G_i\), and let \(B=G_0-1\). Put
\[
 c_k(s)=\Pr(B+S_k=s),\qquad
 \pi_m(v)=\frac2D f(v/D)\quad(v\ge1\text{ odd}),
\]
with the [stationary real density](../arithmetic/DENSITY.md) f.
This is a probability on the odd labels by
[the mesh identity](../arithmetic/DIAGONAL.md). For the joint
law \(P_{k,r}(s,v)=\Pr(A=s,u=v)\) we obtain
\[
 \sum_{s,v}|P_{k,r}(s,v)-c_k(s)\pi_m(v)|
                     \ll_\epsilon k^{-1/2+\epsilon}                \tag{2}
\]
for every fixed \(\epsilon>0\). There is also an absolute C with
\[
 \sum_{s,v}\left(P_{k,r}(s,v)-Ck^{-1/2}\pi_m(v)\right)_+
                           \ll_N k^{-N}                           \tag{3}
\]
for every fixed N, where \(x_+=\max(x,0)\). The same conclusions
hold for the uniform **odd** initial law with \(B=0\).
The requirement \(r\ge 3k/2\) supplies a fixed margin for the
initial mesh to resolve the real transfer. No upper bound on r
is needed.

For example, (3) gives the required mass bound even on a different
set of endpoints for every possible central time s. Both estimates
allow projection of u modulo D. Under \(\pi_m\) this projection has
density against the uniform law
\[
 L_m(v)=2\!\sum_{j\ge0:\ v+jD\text{ odd}} f(v/D+j),
                       \qquad 1\le v\le D.                      \tag{4}
\]
One has \(L_m\asymp1\) uniformly since
\(f(x)\asymp(1+x)^{-2}\) at every \(x>0\).

## 1. A real estimate retaining the total

Let \(b_j(t)=\Pr(S_j=t)\).
For \(0\le a\le C_0\log_2 k\) take the input density
\(\rho_a(x)=2^a{\bf1}_{0<x\le2^{-a}}\), with \(C_0\) fixed.
Write \(g_t\) for the density of the real subprobability after
k independent geometric steps, restricted to \(S_k=t\). Use the
pointwise representatives given by the sum over affine words.
For every fixed \(0<\delta<1/4\) take \(j=\lfloor k^\delta\rfloor\).
If \(U\) has density \(\rho_a\), the real output has representation
\[
      R_k+3^k2^{-S_k}U,\qquad
                       R_i=\sum_{l=1}^i3^{l-1}2^{-S_l}.
\]
Thus the first j listed gaps act **last**. Let \(h_t\) be the
density from the experiment
\[
       R_j+3^j2^{-S_j}R',\qquad
                \text{weight } b_{k-j}(t-S_j),                   \tag{5}
\]
where \(R'\) is independent with density f. In particular
\[
                     h_t\le C k^{-1/2} f                           \tag{6}
\]
almost everywhere, by stationarity and
\(\sup_s b_{k-j}(s)\ll k^{-1/2}\), which follows from Stirling's
formula for \(b_n(s)=2^{-s}\binom{s-1}{n-1}\) at its mode.

We compare these densities after smoothing on a scale
\[
                  H^{-1}=2^{-k^{\delta/2}}.                        \tag{7}
\]
In this step one must control the error of smoothing the actual
output retaining its total, uniformly in a as above. Constants
may depend on \(\delta\) and \(C_0\).

### High frequencies with a prescribed total

The proof of [Meshes, (7)](Symbolic63Meshes.md) gives, for every
fixed \(\eta>0\),
\[
   \int_{2^l}^{2^{l+1}}|\widehat g_t(\xi)|^2\,d\xi
      \ll_{N,C_0,\eta} l^{-N},\qquad l\ge k^\eta,                 \tag{8}
\]
uniformly in t. Here are the changes needed. The bounds on the
input supremum and variation are polynomial in k. Thus in the
proof of (5)–(9) there all such losses are polynomial in l,
as are the losses from k. The upper-frequency case
\(l\ge (2-\log_2 3)k+l^{17/20}\) already estimates separately
every prescribed total. In the other case the first
\(q=\lfloor(l-l^{3/4})/2\rfloor\) gaps have their own total fixed
in each term of (8) there. The remainder now has a prescribed total
as well. Discarding words costs no more in the nonnegative density
bounds (5) there. On the good event of the common cut, fixing the
cut site \((i,d)\) fixes the sum d of the next \(2i\) gaps.
Consequently the remaining restriction is just one total for the
independent suffix. The prefix estimate
[Profile, (11)](Symbolic63Profile.md) is unchanged, and for that
suffix Parseval in (6) of Meshes applies to the subprobability by
the same domination by its positive full density. The estimates
for a late cut and its complement in that proof are unchanged,
since the number of available gaps is the same. This proves (8).

### Comparison after convolution

Fix a nonnegative Schwartz density K of compact Fourier support
in \([-1,1]\), for example a normalized square of the inverse
transform of a nonzero real even smooth function supported in
\([-1/2,1/2]\). Use \(K_H(x)=H K(Hx)\) with
\(H=2^{k^{\delta/2}}\). By (8),
\[
              \sum_t\|g_t-K_H*g_t\|_1\ll_N k^{-N},               \tag{9}
\]
allowing dependence on \(\delta,C_0\) throughout. Indeed restrict
to \(t\le 4k\), the other mass being exponentially small.
For \(|\xi|\le\sqrt H\) the Fourier multiplier of the difference
is \(O(H^{-1/2})\), and use \(|\widehat g_t|\le1\).
Above that range sum (8) with \(\eta=\delta/3\).
Plancherel and Cauchy on \([-k^M,k^M]\) now give any power for
every fixed M. Outside that interval sum the tails first over t.
They are \(O(k^{-M/2})\) by the bounded half moment of the full
real output and the moment bound on K. Here \(R_k\le R\) under
the usual coupling, \(U\le1\), and
\(\mathbb E(3^k2^{-S_k})=1\). Take M large.

By coupling all k gaps and taking \(R'\) independently of them,
\[
          \sum_t\|K_H*g_t-K_H*h_t\|_1\ll_N k^{-N}.               \tag{10}
\]
Indeed use the same label \(S_k\) in both experiments.
Conditioning the second on its first j gaps gives exactly (5).
The distance of the outputs is at most
\(3^j2^{-S_j}(V+R')\) with V the inner output from the last
\(k-j\) gaps, independent of the first j and of bounded half
moment. The translation cost in sum norm is at most
\(C\min(1,H\cdot\text{distance})\). Thus (10) follows from
\[
        \sqrt H\,\mathbb E(3^j2^{-S_j})^{1/2}
              =\sqrt H\left(\frac{\sqrt3}{2^{3/2}-1}\right)^j.
\]

Thus we have
\[
          \sum_t\|g_t-K_H*h_t\|_1\ll_N k^{-N},                    \tag{11}
\]
by (9)–(10). Also
\(\|K_H*f-f\|_1\ll_N k^{-N}\) by
[Octave, (6)](../arithmetic/OCTAVE.md), integrating the translation
estimate over the kernel. From (6) and (11) it follows that
\[
          \sum_t\int (g_t-C k^{-1/2} f)_+\ll_N k^{-N}.           \tag{12}
\]
Here again use \(t\le4k\) first, so that moving the kernel off f
costs only a polynomial loss.

For comparison to the product law, stationarity in (5) gives
\[
 \sum_t\|h_t-b_k(t) f\|_1
 \le \mathbb E\sum_t
     |b_{k-j}(t-S_j)-b_k(t)|\ll \sqrt{j/k}.                        \tag{13}
\]
Indeed compare to an independent copy of \(S_j\), then average.
The two shifts differ by \(O(\sqrt j)\) in expectation.
The sum of the absolute first differences of the unimodal law
\(b_{k-j}\) equals twice its maximal probability. Equations
(11) and (13) give
\[
                \sum_t\|g_t-b_k(t)f\|_1\ll k^{-1/2+\delta/2}.      \tag{14}
\]

## 2. The denominator mesh

Write \(\sigma_i\) for sampling as in
[Meshes, §2](Symbolic63Meshes.md), with weights
\(3^{-i}g(v/3^i)\) on positive odd v. By the exact preimage
calculation (13) there, \(\sigma_m g_t\) is the pushforward
of \(\sigma_r\rho_a\) with total gap t. One keeps t by grouping
the preimage words by their total.

For \(t\le 2k+k^{3/4}\), the variation of \(g_t\) is at most
\[
       b_k(t)\,2^{a+1}2^t/3^k .
\]
Therefore the integrated oscillation across the odd mesh cells
of width \(2/D\), summed over these t, is
\(O(2^{a+2k+k^{3/4}}3^{-r})\), exponentially small in k by
\(r\ge 3k/2\). The rest has exponentially small total integral
in a power of k, by concentration of \(S_k\). Its sampled mass
is also negligible. Indeed the full sampled mass is
\(1/2+O(2^a3^{-r})\), by the initial count, and the retained
mass has this same value up to negligible error by the variation
bound. All sampled masses are nonnegative.

Replacing f by its sampled values incurs negligible integrated
oscillation by (11) of Meshes, since \(m\ge k/2\).
Consequently the estimates (12) and (14) hold for the sampled
functions in the sum norm as well. This uses that absolute value
and positive part are both Lipschitz, and the polynomial number
of retained times in (12) is allowed.

For an odd initial numerator take \(a=0\) and normalize by the
full sampled mass. For unrestricted p, the inputs with initial
valuation a give exactly \(2^{-a}\sigma_r\rho_a\) at the odd
part, and increase the total by a. For larger
\(a>C_0\log_2 k\) one can discard the original inputs at cost
\(O(k^{-C_0})\) by divisibility, and the corresponding geometric
tail at the same cost. Summing the remaining comparisons gives
(2) and (3) by taking \(C_0\) large and \(\delta<2\epsilon\).
The constant C in the domination remains absolute because (6) is
uniform and \(\sum_a2^{-a}=2\).

## Status

The word realization and finite determinism are those of
[Meshes.lean](Symbolic63Meshes.lean). The joint asymptotic,
Fourier and sampling bounds here are written proofs. Neither
independence estimate permits prescribing an individual starting
integer. In (1) the initial residue and the two observed variables
are linked exactly, even in the regime of (2).
