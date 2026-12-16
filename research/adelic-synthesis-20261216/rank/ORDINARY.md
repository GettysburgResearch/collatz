# Small precision and a free pair term on ordinary products

**Proposed deduction using the written analytic inputs below.** Take
three independent factors $u,v,w$, each uniform on the integers or
primes in $[P_i,2P_i)$ with $P_i\ge X^\Delta$ and $X=\prod_i P_i$
tending to infinity. The Boolean tensor M tests whether $uvw$
hits 1 by $\lceil8\ln X\rceil$ shortcut steps, exactly as in
[PR 239, WIRES][W]. Write p for the limiting mean, $V=p(1-p)$.
The nontrivial case $V>0$ is equivalent to failure of the conjecture
under those inputs. We take the simultaneous singular energy
assertion in WIRES §2 and the signed coarse transfer in
[PRODUCTS][P] with their dependencies as hypotheses.

Take $0\le\delta<\sqrt V$. Allow
$$
  M=Z+G+L,\qquad Z\in 2^{-b}\mathbb Z,\quad G\in2^q\mathbb Z,\qquad
                   \mathbb E |L|^2\le\delta^2                         \tag{1}
$$
entrywise on the first two grids, with integer $b\ge0,q\ge1$.
Then there is $c>0$ such that the rational slice rank R of Z satisfies
$$
  \boxed{\quad R\gg\max\left\{\frac{\min(2^q,X^c)}{b+q},
                               \frac{\log X}{1+b}\right\}.\quad}    \tag{2}
$$
Thus in the range $q\to\infty$, $2^q\le X^c$, $b=O(q)$, a sum of J
rational triangle networks realizing Z requires at least one with
wire cost
$$
                \tfrac32(q-\log_2 J-\log_2 q)-O(1).
$$
This is a rational network obstruction. WIRES used a planar
spectral estimate on complex images with different precision and cost
bounds. We do not conclude a lower bound on that spectral functional
by reversing a wire inequality.

## 1. High precision with finite samples

Fix K tending to infinity with $K\le X^c$ for sufficiently small c,
and $\log_2 K\le q-C$ for the constant C in [TRIANGLE](TRIANGLE.md).
Use the witness in WIRES (4) with $R_{\rm there}=K$, namely
$D=(I-P_1)(I-P_2)(I-P_3)(M-p)$ with $P_i$ orthogonal projection
onto the left singular functions of the i-th flattening of $M-p$
above normalized singular value $K^{-1/2}$. All norms in this section
are probability norms unless otherwise specified. The witness has
$$
  \langle M,D\rangle=\|D\|_2^2+O(K^{-1/2}),\quad
  1\ge\|D\|_2^2\ge w_0>\delta^2,\quad
                 \max_i\|D_{(i)}\|_{op}\le K^{-1/2}.
$$
Its pointwise bound in WIRES would be too large for direct sampling.
We need the following refinements, valid for every choice of distinct
indices $i,j$ and every value of their factors:
$$
    \|D(x_i,\cdot,\cdot)\|_2\le1,\qquad
    \|D(x_i,x_j,\cdot)\|_2\le 1+2\sqrt K,\qquad
    \|D\|_\infty\le 1+3\sqrt K+4K .                                 \tag{3}
$$
Indeed after applying only $I-P_i$, the squared row norm is the sum
of $s_l^2|u_l(x_i)|^2$ over retained terms of the singular expansion,
bounded by the original row norm squared. The other projections are
contractions on each such row. Before those projections the same
one-index bound holds. Now $P_j$ has evaluation norm at most $\sqrt K$
from probability $L^2$ to scalars, by the same row formula on the
removed terms, also for Hilbert-valued functions. To control a
two-index row, the unprojected-in-j term after $I-P_i$ has
norm at most $1+\sqrt K$ by applying the evaluation estimate to
$P_i$ on each original j-row. The $P_j$ term costs at most $\sqrt K$
by the one-index row bound. This proves the middle inequality in (3). Applying the last projection similarly
gives $O(K)$ in the last inequality. More explicitly, the
inclusion-exclusion expansion into eight terms has singleton
terms bounded by $\sqrt K$, pair terms by K, and the triple
term by K since $P_i(M-p)$ has the same one-index row bound.
These absolute constants have no effect below.

Sample K independent values on each leg. The variance of the sampled
mean of $D^2$ is $O(1/K)$ by classifying the two triples by the number
of identified draw indices. For one, two and three identifications
the conditional second-product moments are at most $1,O(K),O(K^2)$,
respectively, using (3) with the absolute constants just proved and
$\mathbb E D^2\le1$. The same bound on the variance applies to MD
by Cauchy–Schwarz or directly by boundedness of M.

For the sampled fourth trace along the first leg use the rectangle
$$
  D(u,v,w)D(u',v,w)D(u',v',w')D(u,v',w').
$$
Without identified indices the normalized average is $\le1/K$ by
the operator bound. Identifying $u=u'$ gives at most one by (3).
Identifying only $v=v'$ or only $w=w'$ gives the fourth trace of
a one-coordinate slice averaged over the common variable, also at
most one. Any two identifications give $O(K)$ by (3), and all
three give $O(K^2)$. The repeat probabilities are $O(K^{-j})$ with
j identifications. Thus the unnormalized fourth traces have expectation
$O(K^5)$ on all three legs. This verifies exactly the selection (3)
of TRIANGLE, including the small error by Markov. The rest of that
proof is purely finite. Taking $K$ a sufficiently small constant
times $\min(2^q,X^c)$ proves the first term in (2) whenever that
minimum tends to infinity. Bounded q is covered below.

## 2. Free two-factor errors, even at precision one

Here is a distinct obstruction on the same ordinary product tensor.
Let
$$
    Z=Z_{12}(u,v)+Z_{23}(v,w)+Z_{31}(w,u)+Z_0,
$$
where each pair term is an **arbitrary real table**. Require the
$2^{-b}$ lattice only of $Z_0$, and measure only
$R=\operatorname{slice\ rank}_{\mathbb Q} Z_0$. Keep $G,L$ as in
(1). Then $R(1+b)\gg\log X$. This includes $q=1$. In particular
the binary slice rank of any binary approximation with error fraction
$\le\delta^2$ is $\gg\log X$, since one may lift a binary slice
decomposition term by term, changing only an even error.

We first record the signed version of the relevant input. If H is
bounded by 1 and is a sum of $X^{o(1)}$ products of three missing-
coordinate functions of modulus at most one, then
$$
                \mathbb E[(M-p)H]=o(1).                            \tag{4}
$$
Use precisely the signed transfer of PRODUCTS §§2–3 with
$I=[1,8]$, $A_{\rm freq}=12$, $w(x)=X\Pr(uvw=x)$ and
$b(x)=X\mathbb E[H1_{uvw=x}]$ in the notation there. Its
second moment hypothesis holds by conditional expectation. In the
cell Fourier estimate PRODUCTS (4) apply
[ALL_PRODUCTS, hypothesis 3][A] with three variables and degree
one to each summand individually. These tests have exactly the form
allowed there. The prohibited rational approximation has accuracy
$X^{-1+6\kappa+o(1)}$ as in WIRES §2, so the fixed power saving
survives summing a subpower number of tests (choose each fixed
$\kappa$ first). The two positive hypotheses on w are unchanged.
The rest of the signed transfer applies to H as a whole, avoiding
the invalid step of summing an unquantified $o(1)$ per term.
This proves (4) with the cited hypotheses.

Assume $R(1+b)=o(\log X)$ along a subsequence. As in TRIANGLE §2
write $2^b Z_0$ as at most R integer slices per leg. Partition each
leg according to its singled-out vectors modulo $2^{1+b}$. There
are $\le2^{3R(1+b)}=X^{o(1)}$ product cells. On any such cell Z
modulo two is exactly a sum of three real functions of pairs. Let
$\psi(t)=\operatorname{dist}(t,2\mathbb Z)$. For every fixed integer
h, $\exp(\pi i h Z)$ is a sum of one bounded product per cell,
absorbing the three cell indicators into the pair functions. Apply
(4) and approximate the continuous two-periodic $\psi$ uniformly by
trigonometric polynomials to obtain
$\mathbb E[(M-p)\psi(Z)]=o(1)$. Since $\psi$ is 1-Lipschitz,
fixes 0 and 1 and ignores G, this yields
$$
  \delta^2\ge \mathbb E|M-\psi(Z)|^2
     \ge \mathbb E|M-p|^2-o(1)=V-o(1),
$$
a contradiction. The positive constant in the lower bound follows
by subsequence contradiction.

[W]: https://github.com/GettysburgResearch/collatz/blob/research/trace-fibres-20261213/research/trace-fibres-20261213/ranks/WIRES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/research/trace-fibres-20261213/research/trace-fibres-20261213/ranks/PRODUCTS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/ALL_PRODUCTS.md
