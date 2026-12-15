# No sparse arithmetic fit at separated dates

**PROPOSED written theorem.** Take a long flat segment of the
ordinary shortcut map. On any fixed number of sufficiently
separated dates in a window of logarithmic length, the heights
almost never satisfy a prescribed polynomial relation, even
approximately. The coefficients may be arbitrary integers and
can depend on the observed parities near *all* the dates. We
require no bound on their integer heights. The proof uses a
simultaneous version of [AUXSCALES](AUXSCALES.md).

## 1. Statement

Use $T(x)=(3^e x+e)/2$, $e=x\bmod2$, and binary logs. Take
$L\to\infty$ integral, $X=2^L$, a fixed $\eta>0$ and $P\ge X^\eta$
consecutive departures with
$$
                      \log x_i=L+o(L)\quad(0\le i\le P)             \tag{1}
$$
uniformly. Repetitions are allowed. Take fixed $C,c>0$ and a
fixed number $d\ge1$ of integer offsets
$$
         0\le t_1<\cdots<t_d\le CL,\qquad t_{u+1}-t_u\ge cL .
$$
They may vary with the size of the path. Choose a uniform date
$I$ in $[4L,P-(C+4)L)$, and put
$Z=(x_{I+t_u})_{u=1}^d$. Let $W(s)$ be the vector of shortcut
parity words at offsets $[-s,s)$ around all these dates.

For every fixed $\delta>0$ and fixed degree bound $D\ge1$ there
exists $\kappa>0$ depending on the fixed parameters such that,
with $s=\lfloor\kappa L\rfloor$, the following holds. For each
possible $W(s)$ specify any list of at most $X^\kappa$
**nonconstant integer polynomials** in d variables of total
degree at most D. Then
$$
 \boxed{\qquad
 \Pr\{\exists F\text{ on the selected list}:
                         |F(Z)|\le X^\kappa\}\le\delta             \qquad} \tag{2}
$$
for all sufficiently large L. Lists can depend on the entire
given trajectory so long as one list is used at all dates
yielding the same $W(s)$.

In particular a subpower number of polynomial tests selected
by $o(L)$ nearby parities on each side, at integer tolerance
$X^{o(1)}$, succeed on $o(P)$ dates. This includes affine
recurrences, fixed-size determinants when their polynomials
are nonconstant, and fixed-degree relations with arbitrary
integer coefficients. One can include a bounded number of
extra date windows in the selection, with all centers still
separated as required. Equivalently adjoin those unused
variables and increase d. Additional arbitrary side data with
$X^{o(1)}$ possible values are harmless, by taking a union
of lists. The price of a rational relation with tolerance is
measured **after** clearing its denominators.

Compare the [arbitrary lag estimates of PR 238][arc] for
real linear combinations of several odd paths, which allow
widely varying intervening heights. Our qualifications here
are flatness, the fixed size of the observation pattern and
the range of the offsets on the shortcut clock. In particular
the exact quadratic relation at consecutive dates is excluded
from (2) by the gap condition.

[arc]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/tensors/ARC_ENTROPY.md

## 2. Entropy at a common modulus

Put $m=\lfloor 2^{-j}L\rfloor$ for fixed $j\ge j_0$,
choosing $j_0$ large in terms of $c,d$ so that the d
length-m words are disjoint and $dm\le L$. Put
$$
 \Delta_j(L)=\sup_{\substack{m/2\le\log M\le m\\(M,6)=1}}
      \left(1-\frac{H(Z\bmod M\mid W(jm))}{d\log M}\right).
$$
The same M is used for each coordinate. Then
$$
         \sup_{J\ge j_0}\ \limsup_{L\to\infty}
                \sum_{j=j_0}^J\frac{\Delta_j(L)}{j\log j}
                    \ll_{\eta,c,C,d} 1.                            \tag{3}
$$
The constants are uniform in the offsets satisfying §1.

Here the input beyond AUXSCALES is
[PR 232, ERASURE_SMOOTHING (1)][smooth] on separated intervals,
with its dependencies including the Subspace Theorem.
Let $A$ be the vector of parity words of length m starting at
the offsets, $Q=(q_u)$ their vector of odd counts and $B(A)$
their vector of affine offsets. Take independent copies
$A_1,\dots,A_r$ using the **same** sampled date within each
copy across all the $d$ words. For specified Q and z, and
fixed $0<\epsilon<1/4$, we have
$$
 \Pr\left\{Q(A_i)=Q\text{ for all }i,\quad
     \sum_{i=1}^r (-1)^{i-1} B(A_i)\equiv z\bmod M\right\}
                 \le M^{-d}2^{\epsilon L+o(L)}                     \tag{4}
$$
for a suitable even $r=O_\eta(\log(2/\epsilon))$.
Indeed as in AUXSCALES §2 each offset is $2^{m+o(L)}$
or smaller. There are at most $2^{dm+o(L)}M^{-d}$ possible
integer lifts of the vector up to a fixed factor. Each lift
determines a residue modulo $2^m$ of the signed sum of the
vectors Z, since every $3^{q_u}$ is odd. Apply the cited
bound with total observation length $dm$ and launch exponent
$\eta/2$ to each of these targets.

[smooth]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/ERASURE_SMOOTHING.md

Now use the graph on vector residues
$$
     U=Z\bmod M,\qquad V=(x_{I+t_u+m}\bmod M)_u,\qquad
     2^m V=\operatorname{diag}(3^{q_u})U+B(A)\pmod M.
$$
The proof of AUXSCALES §3 works coordinatewise for the affine
updates and jointly for all the conditional distributions.
The signed sum determines the final vector given the initial
one and the count vector, so (4) gives
$$
             d\log M-H(U)\le
          r\big(\mathsf I(U;A)+d\log(m+1)\big)+\epsilon L+o(L).
$$
In the decrement argument use the vector tape
$(e_{i+t_1},\ldots,e_{i+t_d})$ with
$E_j=H(A)/(dm)$. Each vector word again acts by an invertible
affine update on vector residues. Longer vector windows may
overlap between coordinates, which is permitted by the chain
rule. Thus AUXSCALES (6), normalized by $dm$ instead of m and
using $H(U)\le d\log M$, and then (7) there hold verbatim for
the vector tape and its normalized entropies. This proves (3).
It matters that the offsets are the same for the different
j in any one use of the weighted sum.

## 3. Comparing with a uniform vector

Fix $\delta>0$, which we may assume below one.
By (3) we can choose a fixed $J$ so that at every sufficiently
large L some $j_0\le j\le J$ gives
$\Delta_j(L)\le\delta/(8d)$. This finite choice works uniformly,
since an offending sequence of offsets and paths would contradict
(3). Use that j. By Bertrand's postulate there is a prime
$M>3$ in $[2^{m/2},2^m]$ for large L, with degree bound $D<M$.
Choose $\kappa>0$ so small that $s\le jm$ and
$2\kappa L\le(\log M)/4$ in the entire range through J.

Condition on a value of $W(jm)$. It determines the list in (2).
For a polynomial F on the list write
$F=gF_0+a$, with a its constant coefficient, $g>0$ the gcd
of the other coefficients and $F_0$ primitive in its nonconstant
coefficients. The event $|F(Z)|\le X^\kappa$ restricts
$F_0(Z)$ to at most $2X^\kappa+1$ integer values. For each such
value b the reduction of $F_0-b$ is nonzero modulo M. Its zero
set on a uniform vector of residues has probability at most
$D/M$, by the polynomial root bound over a field. For example,
induct on d, taking the highest power r of the last variable.
The leading coefficient has degree at most $D-r$ in the others.
Charge its zero set to the induction and count at most r roots
in each remaining fiber.

Let E be the union of all these congruence events. Under the
law with the same conditioning words but an independent uniform
vector of residues, E has probability at most
$X^\kappa(2X^\kappa+1)D/M\le M^{-1/2}$ eventually. The relative
entropy of the actual joint law with respect to this product is
at most $(\delta/8)\log M$ by choice of j. If the actual
probability of E is p, the binary relative entropy bound gives
$$
                   \tfrac12 p\log M-1\le(\delta/8)\log M.
$$
Thus $p\le\delta$ eventually. The event in (2) is a subset of E.

An analogous argument applies to nonzero polynomial congruences
modulo the good primes in §2, with no archimedean tolerance.
The proof leaves open which particular scales are good. It does not
force the offsets to cover all dates of a growing period or
give independence for unrestricted functions of the integers.
