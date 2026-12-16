# A three-terminal obstruction with two simultaneous errors

**Proposed written theorem, conditional on the stated inputs from PR 239.**
The algebraic reduction below is independent of the Collatz conjecture.
It handles a sum of networks that may have *different cheap cuts*. The
test is finite. The conclusion is a necessary cost if Collatz fails.
Producing a sufficiently cheap network remains open.

## Statement

Use the finite miss test of
[PR 239, RANK](https://github.com/GettysburgResearch/collatz/blob/research/trace-fibres-20261213/research/trace-fibres-20261213/ranks/RANK.md).
For a trit unit u modulo $3^n$, choose its positive odd representative
$a<2\cdot3^n$ and take n odd steps of the Collatz map from $a/3^n$,
using binary valuations to strip the twos after each $3x+1$. This lands
at a positive odd integer. Write $m(u)$ for 1 if this landing avoids
1 through the first n shortcut steps including time zero, 0 otherwise.
On $G=(\mathbb Z/3^n)^\times$ of size N put
$$
                M(u,v,w)=m(uvw).
$$
Let V be the variance of the eternal failure indicator under the
limiting landing law. By PR 239, $V>0$ if and only if Collatz fails.

Take any $0\le\delta<\sqrt V$. For some $c,c_0>0$ depending on
the gap, for large n, and integers $b\ge0$, $q\ge1$, suppose
$$
   M=Z+G'+L,\qquad Z\in 2^{-b}\mathbb Z,\qquad G'\in2^q\mathbb Z,
   \qquad\|L\|_F\le\delta N^{3/2}.
$$
The lattices apply entrywise. If $K\to\infty$, $K\le 2^{cn}$ and
$\log_2 K\le q-C$ for a sufficiently large constant C, then
$$
          \boxed{\operatorname{slice\ rank}_{\mathbb Q}(Z)
                \ge c_0 K/(b+q).}                                      \tag{1}
$$
Slice rank counts summands that each split off *any* one leg.
With $G'=0$ and no grid restriction, complex slice rank is at least
$c_0 K$ for every $K\le 2^{cn}$ tending to infinity. In particular,
for $q\to\infty$, $q\le cn$ and $b=O(q)$ the lower bound in (1) is
$\gg 2^q/q$. In this range the scale of the exponent is independent
of c. A fixed modulus is outside this conclusion.

## The three points

Place the three legs on the unit equilateral triangle. Charge the
base-two logarithm of its alphabet to each independent wire between two
vertices. The shared index at all three points has half-perimeter 3/2,
as in [OpenAI, Arithmetic tensor geometry, introduction and Part II][O].
For any rational wire product of cost W restricted by rational local maps,
one vertex is incident to at most $2W/3$ bits. Splitting that leg off
therefore costs at most $2^{2W/3}$ slices. Thus a sum of J such
restrictions realizing Z must include one with cost at least
$$
     \tfrac32\bigl(\log_2 K-\log_2 J-\log_2(b+q)-O(1)\bigr).           \tag{2}
$$
In particular a subexponential number of networks of sublinear
wire cost cannot approximate the finite test at a fixed positive
linear precision with $b=O(n)$, unless Collatz holds. For unrestricted
complex local maps in the norm-only version drop the denominator term.
The estimate also works with extra interior vertices if each leg is
isolated by its own specified cut and the sum of those three bit costs
is at most twice the claimed network budget. No such cut assumption is
implicit for general planar networks.

The preprint deals with a product of shared labels, with a general
geometric theory for simultaneous approximation. Here the target is a
dense field, and a direct three-leg proof works. In particular we do not
identify this field with a diagonal over the integers or apply a
complex Fourier transform to a congruence.

## 1. A finite cube

Use only the analytic witness in RANK §2 equations (3)–(5), with its
stated inputs. Choose $w_0>\delta^2$ there. There is a uniformly
bounded real $d:G\to\mathbb R$ with
$$
 E(dm)\to w_0,\qquad E d^2\to w_0,\qquad
                   \sum_\chi |\widehat d(\chi)|^4\le O(2^{-2cn})
$$
for some c small enough, with all means normalized. Write $B=M-L$,
$D(u,v,w)=d(uvw)$. For each leg independently sample K addresses
uniformly with replacement. Subscripts 0 denote restriction to this cube.
For a tensor A write $P_i(A)$ for the sum of fourth powers of the
singular values of its flattening along leg i.

We can arrange
$$
  \|B_0\|_F\le C_1 K^{3/2},\qquad
  \langle B_0,D_0\rangle\ge c_1 K^3,\qquad
  P_i(D_0)\le C_1 K^5\qquad(1\le i\le3).                             \tag{3}
$$
For the complex version take the real part in the middle. Indeed choose
$\delta<\delta'<\sqrt{w_0}$. The chance that the restricted norm error
exceeds $\delta'K^{3/2}$ is at most $(\delta/\delta')^2$. The averages
of $MD,D^2$ have variance $O(1/K)$, since disjoint indices are independent.
Their concentration gives the first two claims by Cauchy–Schwarz.
For the fourth trace, the expansion on leg 1 averages
$$
 d(uvw)d(u'vw)d(u'v'w')d(uv'w').
$$
With all six draws independent its mean is the fourth Fourier sum,
since $vw,v'w'$ are independent uniform. Index coincidences contribute
$O(1/K)$ by boundedness. The argument applies to all three legs, so
Markov with sufficiently large constants gives simultaneous success.

For the norm-only claim, if $Z_0$ has slice rank R, take the three
spaces of singled-out vectors in a slice decomposition, of dimensions
at most R each. Project every leg orthogonally off its space. This
kills $Z_0=B_0$. The squared norm of the part of $D_0$ lost in that
projection is at most $\sum_i\sqrt{R P_i(D_0)}$, by Cauchy–Schwarz on
the three Gram matrices. Thus $R=o(K)$ contradicts (3), quantitatively.

## 2. Small sign vectors annihilating a modular cut

Take rational slice rank R for $Z_0$. One can decompose $2^b Z_0$
into **integer** slices with at most R singled-out vectors on each leg.
For each rational space spanned by the corresponding singled-out
vectors, its intersection with $\mathbb Z^K$ is saturated, hence
has an integral basis extending to an integral basis of the whole
lattice. Express the integral tensor in these three unimodular bases.
All entries using none of the three selected blocks vanish over
$\mathbb Q$, hence vanish integrally. Assign every remaining entry
to the first selected block it uses, then collect by its index there.
This proves the assertion without any height bound on the rational
decomposition.

Map a uniform sign vector s on the first leg to the list A of
its inner products with those first-leg vectors modulo $2^{b+q}$.
Conditionally on A draw an independent copy $s'$ in the same fibre.
Then $x=s-s'$ kills all first-leg slices modulo $2^{b+q}$ and
$$
   E xx^T=2(I-P),\quad 0\le P\le I,\quad
              \operatorname{tr}P\le 2\ln(2) R(b+q).                \tag{4}
$$
Indeed $P=E[E(s\mid A)E(s\mid A)^T]$. The squared conditional
bias of each sign averaged over A is at most twice its mutual
information with A in nats by Pinsker. Summing costs at most twice
the entropy of A by independence of the input bits. Importantly the
difference vector has uniformly bounded entries and the two signs
separately remain uniform even though their joint law depends on Z.

Write $B_x,D_x$ for contraction of the sampled tensors with x.
We have
$$
  B_x=Z'_x+G''_x,\quad
  Z'_x\in2^{-b}\mathbb Z,\quad
  \operatorname{rank} Z'_x\le2R,\quad G''_x\in 2^q\mathbb Z.       \tag{5}
$$
Indeed the first-leg terms pass into the divisible error and each of
the other slices now has matrix rank at most one.

## 3. Retaining a large matrix after contraction

Suppose $R(b+q)\le c_2 K$ for a sufficiently small positive $c_2$.
By (4),
$$
  E\langle B_x,D_x\rangle
   \ge 2c_1K^3-2\|B_0\|_F\,
      (\operatorname{tr}P\cdot P_1(D_0))^{1/4} \ge c_1 K^3.
$$
Here $\|P D_{0,(1)}\|_F^2\le
\sqrt{\operatorname{tr}(P^4)P_1(D_0)}$ for the first flattening.
Also $E\|B_x\|_F^2\le2C_1^2K^3$. We claim
$$
          E\operatorname{tr}((D_x D_x^T)^2)\ll K^5.                \tag{6}
$$
By convexity of the fourth power of the Schatten 4-norm it suffices
to use a single uniform sign s, with a factor 16. Let $A_i$ be the
matrix slices of $D_0$ on the first leg. The three pairings in the
Rademacher fourth moment contribute
$$
  \big\|\sum_i A_i A_i^T\big\|_F^2,\qquad
  \big\|\sum_i A_i^T A_i\big\|_F^2,\qquad
  \sum_{ij}\operatorname{tr}((A_i A_j^T)^2).
$$
The first two are $P_2(D_0),P_3(D_0)$ and the last is at most
$\sum_{ij}\|A_i A_j^T\|_F^2=P_3(D_0)$. The all-equal correction
is nonpositive, giving (6).

One can simultaneously retain inner product $\gg K^3$,
$\|B_x\|_F\ll K^{3/2}$, and trace $\ll K^5$.
Indeed the last two bounds fail with arbitrarily small probability
by Markov with large constants. On an event of probability p the
expected absolute inner product restricted to it is $O(K^3 p^{1/4})$
by Hölder, the norm bound in expectation and
$E\|D_x\|_F^4\le K E\operatorname{tr}((D_xD_x^T)^2)$.
Fix a successful x. Projecting $D_x$ onto the column space of $B_x$
and using Cauchy–Schwarz gives
$$
  K^3\ll \|B_x\|_F\,
      (\operatorname{rank}(B_x)\operatorname{tr}((D_xD_x^T)^2))^{1/4},
$$
so $s=\operatorname{rank}(B_x)\gg K$.

## 4. Integer determinant

A nonzero minor of order s in (5) has absolute determinant at least
$2^{qs-2R(b+q)}$ by row expansion. The upper bound by the geometric
mean of singular values is $(\|B_x\|_F/\sqrt s)^s\le(C_3 K)^s$.
Thus $2R(b+q)\ge s(q-\log_2 K-\log_2 C_3)$. Taking the constant
C in the statement at least $1+\log_2 C_3$ proves (1), including
the case $R(b+q)>c_2K$ directly.

## Scope

Every fixed nonconstant Boolean mark of the landing with positive
variance gives the same lower bounds using the same analytic inputs.
The argument by itself cannot distinguish a trajectory-invariant mark
from those other marks. Any cheap upper construction must exploit that
distinction. In particular, interpolating an arbitrary bounded landing
test with only a small number of different output values is insufficient.

[O]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex
