# A comparison at dyadic torsion retaining the exact grade and lift

**PROPOSED written theorem.** Use the stationary real and ternary
pair, and $D_k(s)$ of [OVERLAP](OVERLAP.md), the density on the
unit circle of $(R-Z)/3^k\pmod1$. Use the version (4) there,
with the left-continuous f from [PR 229 DENSITY][F]. The inputs
are [PR 231 PAIR][P] and the density and diagonal properties
used in [PR 232 DYNAMICS_SOLENOID §§1–2][S]. In particular
$$
       0<f(x)\ll(1+x)^{-2}\ (x>0),\qquad
             \sum_{x>0\text{ odd}} f(x)=1/2 .
$$
The comparison below has three features.

* The dyadic sample and its continuous comparison use the same
  cell of the binary grid, with the **exact cell index** retained.
* We keep the exact final grade and may also keep the signed
  integer lift and the first $\lfloor n/2\rfloor$ outer bits.
  The error is in sum norm at **each** central grade.
* The only ordinary-orbit data needed for a scalar comparison
  are the gap weights $d_j$ from [DYNAMICS_SOLENOID §7][S].
  We do not prove that their Cesàro means tend to one.

## 1. The formula

Write $Q_h(x)$ for the grade of the first h shortcut steps from
signed integer x. Let $L_j(y)$ be the elapsed time through j
next-odd transitions from positive odd y, with $L_0(y)=0$. Put
$$
  d_j=\sum_{y>0\text{ odd}} f(y)(L_j(y)-L_{j-1}(y)) ,\qquad j\ge1 .
$$
For uniform $P\in\{0,\ldots,2^n-1\}$ put
$$
  K_j(P)=j+Q_n(3^j P),\qquad
  \overline D_{k,n}(P)=\int_0^1 D_k(2^{-n}(\alpha-P))\,d\alpha .
$$
Then for any fixed $C>0$ and $I_n=\{k: |k-n/2|\le C\sqrt n\}$
we have
$$
 \boxed{\displaystyle
 \sup_{k\in I_n}\mathbb E_P
  \left| D_k(-2^{-n}P)-\overline D_{k,n}(P)
           -\sum_{j\ge1}(d_j-1)\mathbf1_{K_j(P)=k}\right|
                     \longrightarrow0 .}                          \tag{1}
$$
This is stronger than comparing masses. For instance any tests
of modulus one depending on both k and P are allowed. If
$d_j$ have Cesàro limit d, the last sum can be replaced by
$(d-1)\sum_{j\ge1}\mathbf1_{K_j(P)=k}$. Under universal
convergence d is one. Under failure the limsup of the Cesàro
means is strictly below one by the ordinary clock estimate
of [DYNAMICS_SOLENOID][S]. Thus vanishing of the absolute
discrepancy at $k=\lfloor n/2\rfloor$ in (1) **without** the last sum would
prove the conjecture.

## 2. Late dates

Split (4) of OVERLAP into dates $t>n$ and $t\le n$. Write
$t=n+h$ for the late dates. We may take $s=2^{-n}(\alpha-P)$
as a real representative without reducing modulo one.

At $\alpha=0$, the late part is obtained by summing over
$h\ge1$ and positive odd y with weight $f(y)$. The start is
$p=2^hP+y$. Write $j=Q_h(y)$ and $x=T^h y$. The exact grade
and final lift in the real representative are
$$
          j+Q_n(3^jP+x),\qquad T^n(3^jP+x).                       \tag{2}
$$
By lift we mean the integer l in the pair $(l+3^k s,l)$.
Thus we can regard the summand as a mass on grade, lift and
the last $\lfloor n/2\rfloor$ chronological bits in reverse.
For given y the multiplicity of grade j before the last n
steps is exactly $L_j(y)-L_{j-1}(y)$.

For $0\le\alpha<1$ uniform use instead $p=2^hP+z$ with
z any odd signed integer and weight $f(z+2^h\alpha)$.
Use $j=Q_h(z)$ and $x=T^h z$ in (2). The integrated weight
at given $h,j$ is
$$
                         2^{-h}\binom{h-1}{j-1}.
$$
Indeed the intervals $z+[0,2^h)$ tile the line for z in
each binary class, and there are $\binom{h-1}{j-1}$ such
classes. Summing h gives weight one for each $j\ge1$.

We now replace x by zero in both late measures. For fixed x,j
the chance over P that this changes **any** of the
observables in (2) or the additional word is
$$
                     \ll\sqrt{\frac{1+\log(1+|x|)}{n}} .          \tag{3}
$$
Indeed $3^jP$ is uniform modulo $2^n$. Apply the preliminary
contraction and PAIR argument of [DECODE (7)](DECODE.md)
with $O(1+\log(1+|x|))$ preliminary steps, then run to
$\lfloor n/2\rfloor$, using the trivial bound if necessary.
Fusion by then implies agreement of the grade, the lift and
the indicated final bits for any ordinary representative.
For any single prescribed final k we can multiply (3) by
$O(1/\sqrt n)$ for the sum-norm cost per unit weight. Indeed
the event of nonfusion is known at date $\lfloor n/2\rfloor$.
Conditionally on those bits each arm adds a fresh binomial
grade in the remaining steps, so the probability that either
arm lands on k is $O(1/\sqrt n)$.

Here are details for summing this estimate. For the dyadic
measure
$$
    L_J(y)\le \log_2 y+2J,\qquad
    |T^h y|\le (3/2)^h(y+1) .
$$
The first follows because the product of the odd numerators
$3v+1$ relative to the current odd v is bounded by $4^J$
and the final value is at least one. Thus for $j\le J$
the total sum-norm cost is
$O((1+J)^{3/2}/n)$ by the inverse-square envelope.
For the integrated measure,
$v=z+2^h\alpha>0$ gives $|z|\le v+2^h$. The same tiling
calculation bounds the cost at $h,j$ by
$$
       C2^{-h}\binom{h-1}{j-1}\sqrt{1+h}/n,
$$
using $\int f(v)\sqrt{1+\log(1+v)}\,dv<\infty$.
At fixed j the distribution in h has mean $2j$, so the
same total bound holds.

Take $J=\lceil\sqrt n\log n\rceil$. For $j>J$ the cost
restricted to $k\in I_n$ is negligible, even with no
coupling. Each side of (2) has exactly a shifted binomial
grade. Its chance of landing in $I_n$ is
$O(\exp(-c\log^2 n))$, and the total weights through $j\le n$
are $O(n)$, since $\sum_{j\le n}d_j\ll n$. Larger j cannot
contribute for large n. This proves (1) for the late parts,
uniformly at each k in the indicated range,
in fact retaining the lift and word by placing each comparison
mass on $T^n(3^jP)$ and the corresponding word.

## 3. Early dates

At $1\le t\le n$ use the same odd p on both sides of the
comparison and change only the real f factor. All labels just
specified remain the same. Put $b=n-t$ and
$$
        a_b=2^{-b}\sum_{l\in\mathbb Z}\int_0^1
          | f(2^{-b}l)-f(2^{-b}(l+\alpha))|\,d\alpha .
$$
These numbers are bounded and tend to zero by the density
envelope and continuity away from dyadic points. In fact
this is the integral of the absolute error of the left
endpoint step function.

Write $P=2^b P'+r$, $0\le r<2^b$, and $p=P'+u$.
Independently of r, $P'$ is uniform modulo $2^t$. For each u,
the chance that p is odd with grade k is
$\tfrac12\Pr(1+\operatorname{Bin}(t-1,1/2)=k)$.
The arguments in the two f factors are $u-2^{-b}r$ and
$u+2^{-b}(\alpha-r)$. Summing u and averaging r and
$\alpha$, the resulting sum norm bound for this date is
$$
     \tfrac12 a_b\,\Pr(1+\operatorname{Bin}(t-1,1/2)=k).
$$
The sum of these probabilities is at most two, by the
waiting-time identity for the kth success. Each bounded b
contributes $O(1/\sqrt n)$ by the binomial maximum.
This proves the early-date estimate $o(1)$ and finishes
(1), including its stated lift and word version.

## 4. Averaging the gap weights

Suppose $\sum_{j\le J}d_j=dJ+o(J)$. For $B>2C+2$ fixed
truncate the last sum of (1) at $j\le B\sqrt n$. The sum-norm
cost at each k is $O_C(e^{-cB^2})$,
using dyadic shells above that cutoff, the binomial point bound
$\Pr(K_j(P)=k)\ll n^{-1/2} e^{-cj^2/n}$ there, and
$\sum_{j\le J}d_j\ll J$. In the retained range split j into
intervals of length $\lceil\xi\sqrt n\rceil$. In each
interval use the grade, lift and word of its first j instead
of the others. By PAIR (1), starting at grade difference
at most $\xi\sqrt n+1$ and zero offset, the probability of
a change is $O(\xi+n^{-1/2})$ for each term. At a given k
this again costs a further factor $O(1/\sqrt n)$ by conditioning
at $\lfloor n/2\rfloor$. The total cost is $O(B(\xi+n^{-1/2}))$. Now in each of the
boundedly many intervals replace $d_j$ by d, at cost $o(1)$
by the hypothesis and the binomial maximum. Undo the approximations, then let
$\xi\downarrow0$ and $B\to\infty$. This proves the replacement
assertion.

For clarity, the last criterion in §1 does not assume existence
of the Cesàro limit. If the uncorrected discrepancy tends to
zero at $k=\lfloor n/2\rfloor$, (1) implies that
$$
    \sum_{j\ge1}(d_j-1)b_{n,j}\to0,\qquad
    b_{n,j}=\Pr(j+\operatorname{Bin}(n,1/2)=k).
$$
By symmetry and unimodality $b_{n,j}$ is nonincreasing in
$j\ge0$. Under failure we have
$\sum_{j\le J}(d_j-1)\le -c_0 J+O(1)$ for a fixed $c_0>0$.
Summation by parts gives an upper bound
$-c_0 \sum_{j\ge1}b_{n,j}+o(1)$, bounded away
from zero on the negative side by the binomial central limit
theorem. Conversely, under universal convergence the Cesàro
replacement with $d=1$ gives vanishing of the uncorrected
discrepancy. This is an equivalence, not a proof of that
vanishing.

[F]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[S]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_SOLENOID.md
