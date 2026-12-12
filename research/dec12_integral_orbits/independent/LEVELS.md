# Ordinary ancestral probabilities at individual negative levels

**PROPOSED written theorem, conditional on the analytical estimates of
[FIRST_PASSAGE](FIRST_PASSAGE.md).** For a fixed nonperiodic positive
ordinary y not leading to $1\leftrightarrow2$, the first-passage
result there extends to the natural inverse path, which uses densities
of actual precursor sets. We prove the needed formulas with logarithmic
densities and identify the same weights for natural densities under
the cited record-cone result. We also give a pointwise limit at
each successive negative level of a hypothetical escape, retaining
the distribution of any fixed number of whole, unbounded words.

Use $T(2x)=x,T(2x+1)=3x+2$ and $U_t=2Q_t-t$. Keep the notation
$D,A_w,y_w,p_k,H,\mathcal N,\Lambda_z$ of FIRST_PASSAGE. Let
$P(y)=\{x>0:T^n x=y\text{ for some }n\ge0\}$, and define
$$
      J_*(y)=\nu\,d_{\log}(P(y)),\qquad
         \nu=\log2-\tfrac12\log3,\qquad
      d_{\log}(F)=\lim_{X\to\infty}
                 \frac1{\log X}\sum_{\substack{x\le X\\ x\in F}}\frac1x.
$$
We use all positive integers in the density, including even ones.
For §§1–2 suppose y is nonperiodic and does not reach one.
Then every precursor is greater than 400 by the small check in [check_levels.py](check_levels.py),
which also checks the integer margins used below. All calculations
of convergence of probabilities here concern this conditional case.
The canonical statement of FIRST_PASSAGE already applies to every
positive target of nonzero H.

## 1. From a strict weighted sum to an ordinary logarithmic density

Set $g_z(v)=z/(z-v)$ for $0\le v\le C_0<200$ and $z>400$.
These tests have uniformly bounded supremum and Lipschitz norm.
The strict rows $L_z(n,q;g_z)$ weight the sources x by $z/x$
exactly since $z=A_w x+\beta_w$. Write $\lambda_z=\Lambda_z(g_z)$.
Thus $\Lambda(z)\le\lambda_z\le2\Lambda(z)$ for these z.

For a fixed nonperiodic z missing one the strict cone consists of all x
admitting a strict path to z, including the empty path. The paths
are disjoint by nonperiodicity. Its logarithmic density is
$\lambda_z/(\nu z)$. To see this, the total normalized mass at
date n tends to $\lambda_z$ by FIRST_PASSAGE (4). The portion
with $|q-n/2|>\epsilon n$ is $O_{A,\epsilon}(n^{-A})$
for every A. Indeed the free recursion convolves its signed
source with the fair binomial law. Terms of source date
$r>\epsilon n$ are bounded by (6) there, and the rest by the
binomial tail after a shift of at most $r/2$. On the retained part
$$
          \log(x/z)=\nu n+O(\epsilon n\log3+1),
$$
where the error can be taken at most $\epsilon n\log3+\log2$
by positivity and $\beta_w<z/2$. Sandwich the harmonic count
through X by sums through
$(\log(X/z)\pm\log2)/(\nu\mp\epsilon\log3)$, respectively,
and let $\epsilon$ decrease to zero. The normalized cone
contribution divided by $\log X$ is bounded uniformly by
$C/z$ for $X\ge2$, since $x\ge(z/2)e^{\gamma n}$ and all
row masses are bounded uniformly.

For a fixed target y, the first-maximum cut of FIRST_PASSAGE §3
partitions all $P(y)$ into the strict cones at $z=y_a$ for
$a\in\mathcal N(y)$. Distinct pieces cannot overlap by
nonperiodicity and the uniqueness of the cut.
The sum $\sum_{a\in\mathcal N(y)}1/y_a$ is finite by the same
dyadic argument as for J there. Dominated convergence now gives
$$
 J_*(y)=\sum_{a\in\mathcal N(y)}\frac{\lambda_{y_a}}{y_a},
 \qquad
 J_*(y)\ge H(y)/y.                                                  \tag{1}
$$
The comparison follows from $A_a\le y/y_a$ and
$\lambda_{y_a}\ge\Lambda(y_a)$.
If one uses the natural count and uniform cone bound of
[PR 231, RECORD_CONES (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md),
the same domination gives $J_*(y)=\nu\,d(P(y))$ for ordinary
natural density d. The logarithmic calculation above needs no
local renewal theorem on the real axis.

## 2. Actual probabilities through the first hit

At an endpoint y let $\mathcal F_k(y)$ be the complete family of
legal inverse words first hitting reverse U equal to k. Let n
denote the full number of shortcut bits. For $b\le B\log(2+k)$
we claim
$$
 \sum_{n,r\bmod3^b}\left|
   \sum_{\substack{w\in\mathcal F_k(y),\ |w|=n\\y_w\equiv r\bmod3^b}}
      \frac1{y_w}-J_*(y)\frac{p_k(n)}{3^b}\right|\longrightarrow0.     \tag{2}
$$
Only r is reduced modulo $3^b$. Apply (8) of FIRST_PASSAGE,
replacing each summand $A_a B_{y_a}(k-h_a)$ by
$$
                 \frac1{y_a}\sum_n B_{y_a}(k-h_a,n;g_{y_a}).
$$
This change is exact for the reciprocal of the original source.
For each fixed a the relative time shift costs $O_a(1/k)$ as
in that proof. The summable majorant is now $C/y_a$. Formula (7)
there and (1) here prove (2).

Write $R_k(y)$ for the sum of the true masses in (2). The same
bounds give $R_k(y)\le C J_*(y)$ for ternary units y, since
$\lambda_z$ is uniformly positive on units. For clarity about
nonunits, the sum of $1/y_a$ over **all** a is bounded by a
constant times the sum over a with $3\nmid y_a$, plus $1/y$.
Indeed use the removal of the first odd letter in §3 of
FIRST_PASSAGE, giving a strict word b of score at most 13 and
a unit site $u=y_c$. The input to b has reciprocal at most
$2A_b/u$, and the extra initial odd inverse increases this by
at most another factor two. The uniformly bounded sum of $A_b$
proves the claim. For nonunit y, $J_*(y)=R_k(y)=0$ when $k\ge1$,
as no inverse word can include an odd step.

Since $R_k\to J_*$, Fatou in
$R_{k+1}(y)=\sum_{w\in\mathcal F_1(y)}R_k(y_w)$ gives
$\sum_w J_*(y_w)\le J_*(y)$. The uniform majorant just proved
then allows dominated convergence, giving equality. Hence
$$
     \Pr_y(w)=\frac{J_*(y_w)}{J_*(y)},\qquad w\in\mathcal F_k(y),
                                                                       \tag{3}
$$
is a consistent probability for $3\nmid y$. The same law is
obtained by choosing ordinary single-step predecessors in
proportion to $J_*$, since the densities of the finitely many
one-step precursor sets add at each nonperiodic target, and
the displayed first-hit probabilities already total one.

With $m_3$ Haar probability on the trits, the following law holds
for the inverse experiment (3), with the true time and starting
trits of the physical path jointly observed:
$$
 \boxed{\quad
 \sum_{n,r\bmod3^b}\left|
    \Pr_y(|w|=n,\ y_w\equiv r\bmod3^b)
            -p_k(n)\int_{r+3^b\mathbb Z_3}H\,dm_3\right|
                                  \longrightarrow0 .\quad}          \tag{4}
$$
Indeed (1) bounds the exact mass from below by
$H(y_w)/(y_w J_*(y))$. Approximate H from below by a nonnegative
function of fixed trit depth and use (2), refining b to include
that depth. Its limiting total mass can be made arbitrarily
close to one by $\int H\,dm_3=1$. Both sides of (4) have total
mass one, so this proves the sum-norm comparison by positivity.
This use of (2) for **fixed** y avoids an unsupported assertion
of uniform integrability at moving targets.

## 3. Whole blocks and negative imbalance levels

Take r fixed. At depth k in the inverse experiment, look at
the final r first-passage blocks in inverse order, each of the
form $1w$ in physical order with w Dyck. Equivalently they are
the first r forward last-exit blocks at the source. Jointly with
the **total** clock and the initial trits of that source, the
law in sum norm tends to the product of the following measures,
where the clock comparison depends on k:

* the fair first-hit law $p_k$,
* r independent blocks, each specified Dyck choice of length
  $2m+1$ including its leading one having probability $2^{-2m-1}$,
* the projection of $H\,dm_3$ to the first $b\le B\log(2+k)$
  trits.

For a proof fix one tuple of r blocks and let v be its
combined word, of length a and grade q. The inverse path
to the intervening site u at level $k-r$ is counted in (2).
The required branch v exists on a cylinder modulo $3^q$ of u.
On that cylinder $x=u_v$ satisfies
$$
            J_*(x)\ge H(x)/x\ge A_v H(x)/u.
$$
Replace H by a fixed nonnegative cylinder approximation from
below. The congruence of x uses at most $q+b$ trits of u,
within the range of (2) for a larger fixed B. Under Haar on u
the cylinder has measure $3^{-q}$ and the inverse trit x is
uniform there. Its combined factor is
$A_v3^{-q}=2^{-a}$. This proves the required lower approximation,
using also $\|p_{k-r}(\cdot-a)-p_k\|_1\to0$ by FIRST_PASSAGE §2.
Take finitely many tuples of total fair weight arbitrarily close
to one, then approximate H as above. Positivity gives the full
claim. The same proof for the canonical inverse replaces (2)
by FIRST_PASSAGE (3) and uses its exact $A_v H(x)$ weight.

For an escaping component choose an integer level function I
with $I(Tx)-I(x)=+1$ at odd departures and $-1$ at even ones.
It exists because all orbits merge with no cycles, so one may
declare an arbitrary base level and transport differences along
the unique forward tails. Along each trajectory $U_t\to+\infty$.
Indeed on an escaping orbit each state exceeds 400, and
$$
 \log(T^t x/x)
     \le Q_t\log3-t\log2+t/1200 .
$$
The left side is bounded below by $-\log x$, so $2Q_t-t$
tends to infinity at least linearly. Define
$$
 M_i=\{x:I(x)=i,\ I(T^t x)>i\ \text{for every }t>0\}.
$$
These are the last exits of [PR 222, CATALAN_LAST_EXITS](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/wild/CATALAN_LAST_EXITS.md).
At each i they form an antichain, so
$B_i=\sum_{x\in M_i}J_*(x)\le\nu$ by disjointness of precursor
sets and finite partial sums. The first-passage rule partitions
$M_{i-1}$ by its forward last exit in $M_i$ and gives
$B_{i-1}=B_i$. The common value is positive since the trajectory
of a ternary unit remains a unit and has last exits at all
sufficiently high levels. This also shows that each level is
nonempty.

Choose a random site in $M_i$ of law $J_*(x)/B_i$. As
$i\to-\infty$, its first $b\le B\log(2+|i|)$ trits and its
next r whole forward blocks obey the joint limit above.
In fact fix an integer j and sample the site in $M_j$ first.
Use (3) for $k=j-i$ to recover the required distribution.
The full clock to level j may be retained as in the preceding
claim. Sum the errors by dominated convergence over the fixed
countable mixture at j. The identical deduction works with
canonical weights when using the canonical conservation and
normalization of PR 222. This gives a statement at **each
individual negative level**, complementary to the block averages
of [PR 224, CATALAN_FRONTIER_TERNARY_TESTS](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/CATALAN_FRONTIER_TERNARY_TESTS.md).

For $i\to+\infty$ the same fixed-j disintegration is unavailable.
In particular no conclusion here identifies the positive-level
law with the negative one. A proof of that identification even
for the clipped mean in PR 222 would contradict its upper bound
along an escaping orbit. This argument gives no such proof and
does not address nonstandard bounded cycles.
