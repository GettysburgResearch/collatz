# The full hierarchy of first-arrival coincidences

**PROPOSED written theorem.** The two-arm argument has a different
proof which works at every fixed multiplicity. The distribution
appearing on the surviving clocks is the ordered Gaussian orthogonal
ensemble eigenvalue density, in the scaling with Gaussian factor
$e^{-z^2/2}$. Its origin here is one absorbing boundary for each
pair of clocks. A separate arithmetic constant is needed for each
**ordered partition**. This note derives those constants and
distinguishes three events which can otherwise be confused, namely
equality of odd counts, actual counted merger, and equality of a
first-arrival time.

## 1. Statement

Use the notation and allowed progressions $x=av+r$, $X=aV$ of
[BOUNDARY](BOUNDARY.md). Use a fixed number d of starts
$3^{e_i}x+b_i$, $e_i\ge0$, $\min e_i=0$, with signed integer
offsets. Initially take all these parameters fixed. Let P be an
**ordered** partition of the d arms into k nonempty classes,
$2\le k\le d$. Put
$$
 K=k(k-1)/2,\qquad p=K/2,\qquad
 V_k(g)=\prod_{i<j\le k}|g_j-g_i|.
$$
For the same family on a common binary Haar input at date n,
write $g_i=e_i+Q_n$ for effective grade.
Identify arms with the same grade and the same state. Let $P_n$
be the partition in strictly increasing order of grade, leaving
it undefined if distinct classes have equal grades. In $V_k$
take one representative per class. Then
$$
     H_P=\lim_{n\to\infty}\mathbb E[1_{\{P_n=P\}}V_k(g)]
                                                                   \tag{1}
$$
exists and is finite. For $k=d$, summing over orders gives the
coefficient of
[PR 233, VANDERMONDE (1)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md).
We use that paper and
[SURVIVE](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/SURVIVE.md)
with their stated arithmetic inputs, as well as [WIDE](../probe/WIDE.md)
and [ROW](ROW.md).

Choose a fixed odd target b with ordinary predecessor density D.
Retain starts for which **every arm hits b**, with exactly the
partition P into equal first times, ordered by increasing time.
Use one time per class and rescale it to
$z=(t-t_*)/s_*$ with
$$
 t_*=(\log_2 X)/\mu,\qquad
 s_*=\gamma\sqrt{t_*}/(2\mu),\qquad
 \gamma=\log_2 3,\qquad\mu=1-\gamma/2.
$$
A common deadline $\lceil5\log_2 X\rceil$ is optional.
Then the retained subprobability, multiplied by $t_*^p$, has
the following weak limit including total mass, on $z_1<\cdots<z_k$.
$$
 \boxed{\displaystyle
 D^k H_P\,\frac{2^K}{\prod_{j=0}^{k-1}j!}\,
           V_k(z)\prod_{j=1}^k \phi(z_j)\,dz_j,\qquad
     \phi(z)=e^{-z^2/2}/\sqrt{2\pi}.}                              \tag{2}
$$
One may instead order and partition by effective odd counts at
arrival, using the same normalized raw times as observations.
For each class one may additionally prescribe a fixed finite
mark invariant above a fixed cutoff, replacing its D by the
ordinary joint probability of the hit and mark. Those joint
probabilities must exist. Within each class all such marks agree
up to error $o(t_*^{-p})$ on the original scale.

There is a version without clocks. For a coloring with ordinary
probabilities $p_j$ invariant above a fixed cutoff, prescribe a
color for each arm, using exactly k distinct colors. Form the
unordered partition by these colors. The limiting probability
times $t_*^p$ is
$$
     c_k \left(\prod_{\text{colors used }j}p_j\right)
                   \sum_{P\ \text{ordering this partition}} H_P,
                                                                   \tag{3}
$$
where $c_k$ is the integral in (2) with $D^k H_P$ removed.
These are the constants in VANDERMONDE (3), by the same normal
determinant. The formulas remain true along varying families
$\max e_i=o(\sqrt{\log X})$, $\log(2+\max|b_i|)=o(\log X)$ as
comparisons with additive error $o(B^p)$ **after multiplying**
by $t_*^p$, where
$$
 B=1+(\max e_i)^2+
       \log(2+\max_{e_i\le e_j}|b_i-3^{e_i-e_j}b_j|).
$$
This does not give a relative error for arbitrarily small $H_P$.
In particular [ALIAS](../probe/ALIAS.md) illustrates why the
coefficient cannot simply be replaced by an initial product
of grade gaps. The two-arm result of BOUNDARY has its stronger
relative scale for varying displacements.

## 2. A moment estimate on the rare prefixes

Write $A_k(n)$ for at least k classes after counted identifications,
regardless of grade ties, and $R_n=\max_i |g_i-n/2|$. For $n\ge B$
and every fixed $q\ge1$ we have
$$
 \Pr(A_k(n))\ll(B/n)^p,\qquad
 \mathbb E[1_{A_k(n)}(1+R_n/\sqrt n)^q]\ll_q (B/n)^p.             \tag{4}
$$
The first follows by taking every k-subset and using VANDERMONDE
(7). For the second split the increments of an arm into blocks
from $\lfloor n/2^{j+1}\rfloor$ to $\lfloor n/2^j\rfloor$,
ending when zero is reached. Given the prefix at a block start
the arm has fair bits, and survival to n implies survival to
that start. For any $l>\max(q,2p)$, the $L^l$ norm of the
centered block increment times $1_{A_k(n)}$ is thus at most
$$
 C_l \sqrt{n/2^j}\, (2^j B/n)^{p/l}.
$$
Constants cover the last block. Sum by Minkowski, add the initial
grade using the first bound, and interpolate with that bound.
This proves (4), including common translations of the centered
grades coming from the same random prefix.

Let Z be the sum of the square roots of the absolute normalized
pair offsets at the restart as in SURVIVE §2. For $n\ge C B$,
using its (3) twice, once unconditionally and once conditionally
from half time, yields
$$
                \mathbb E[1_{A_k(n)}Z_n]\ll(B/n)^p.               \tag{5}
$$
Indeed the original $Z_0\ll_d e^{B/2}$ is contracted by an
exponentially small factor. In the second half we can use
$1_{A_k(\lfloor n/2\rfloor)}$ throughout.

## 3. A stable leading coefficient for each order

Denote the expectation in (1) by $h_P(n)$. For $n\ge C B$
and $n\le l\le3n$ we claim
$$
       |h_P(n+l)-h_P(n)|\ll B^p\{n^{-c}+(B/n)^{k/2}\}             \tag{6}
$$
with some $c>0$. At date n, fewer than k classes can never
contribute. More than k cost $O(B^p(B/n)^{k/2})$, by (4) with
$k+1$ and the conditional binomial moments through l, since
the exponent increases by $k/2$. Omit this term if $k=d$.

When there are k classes, select their representatives in any
fixed deterministic order. Their unordered partition must already
be the requested one, since a further merger removes them from the
calculation. By VANDERMONDE (4), the conditional expectation of
the surviving Vandermonde at $n+l$ is its current value plus
$$
 O\left(n^{p-c}
       [1+(R_n/\sqrt n)^{4K+8}+Z_n/n]\right).
$$
Use (4),(5) for the integrated error. Imposing the **same order**
costs a further $O(B^p n^{-c'})$ after integration. In fact on
$Z_n\le n^4$, a change of order, including an initial tie, requires
a grade tie through l with no merger. Its conditional probability
is $O(n^{-c''})$ by [WIDE (2)](../probe/WIDE.md), comparing both
survival indicators with the same Brownian law. The spread on
restart is $O(n)$ deterministically. Use conditional Cauchy–Schwarz
with the binomial moments and then (4). For $Z_n>n^4$ use (5)
and Cauchy–Schwarz with (4) directly. If final grades tie, the
product itself vanishes. This proves (6).

Sum (6) on doubling dates. For arbitrary $n'\in[n,2n]$, compare
both dates with $4n$ using (6). This proves (1) and
$$
    H_P=h_P(n)+O\big(B^p[n^{-c}+(B/n)^{k/2}]\big),\qquad
                          H_P\ll B^p.                             \tag{7}
$$
It is harmless that the VANDERMONDE exponent and all rates depend
on the fixed number of arms.
## 4. Transfer to ordinary starts

Fix a sufficiently small constant $\delta>0$ and take
$n=\lfloor\delta t_*\rfloor<(\log_2 V)/3$. All small fixed
$\delta$ work because $a\le V^C$. Exposing the prefix as in
BOUNDARY costs an exponentially small absolute error. All starts
stay above every cutoff through n. Fewer than k classes there
preclude every event of interest. More than k contribute
$o((B/t_*)^p)$ by (4) since $B=o(t_*)$. Keep the case of exactly
k classes. Their unordered partition must be the desired one.
As before truncate $R_n$ to $O(\sqrt n)$ using (4), and Z to
$n^4$ using (5). The loss after scaling by $(t_*/B)^p$ is
arbitrarily small for fixed $\delta$ on enlarging the truncation.

Condition on each retained prefix. The lowest-grade arm has
spacing $3^{\min g_i}a$ and intercept bounded by a constant times
that spacing, by the shortcut identity in BOUNDARY §2 and
$\max|b_i|=2^{o(n)}$. Each other representative is a power of
three times it plus an integer of log magnitude $O(\sqrt n+\log n)$.
Apply ROW and the recentering calculation of BOUNDARY §2. In the
limit the k representatives must survive as distinct Brownian
particles from the centered grades $g_i-n/2$ to date $t_*$,
with variance rate $1/4$. Otherwise at least two clocks or
required marks coincide. Tied initial grades give zero limiting
survival. For (2) the order of the survivors has to be P,
whereas for (3) all orders count. The color factor now follows
from ROW. The uniform conditional $o(1)$ costs $o((B/t_*)^p)$
by (4), for fixed $\delta$. This also covers the common deadline
by tightness of the observed times, and exact equality of times
and effective counts as required.

## 5. The shrinking initial configuration

On scaling position by $\sqrt{t_*}/2$, put
$u_i=2(g_i-n/2)/\sqrt{t_*}$ in increasing order,
$h=1-n/t_*$. The killed Gaussian density on ordered destinations is
$\det[\phi_h(z_j-u_i)]$ with $\phi_h$ the centered variance-h
Gaussian density. For $1/2<h<1$ it has the following expansion
in sum norm on that chamber, writing $R=\max |u_i|$:
$$
  \det[\phi_h(z_j-u_i)]=
     \frac{V_k(u)V_k(z)}{h^K\prod_{j=0}^{k-1}j!}
          \prod_j\phi_h(z_j)
       +O_{L^1,k}(R^{K+1}).                                      \tag{8}
$$
For $R\le1$ take the Taylor expansion in the rows under a common
scaling of u from zero to one. Terms below degree K vanish by
repeated rows. The first surviving term is the product of the
two Vandermondes, since the degree-j Gaussian derivative in the
start is the Gaussian times a polynomial with leading coefficient
$h^{-j}$. The next derivative is integrable uniformly for these
shifts. For $R>1$ use the unit bound for the killed mass and
$V_k(u)\ll R^K$.

Apply (4) to the remainder in (8). After scaling by $t_*^p$
the cost is $O(B^p\sqrt\delta)$. The leading coefficient is
$2^K h_P(n)$ times the displayed destination density without
$V_k(u)$, including the factorial denominator. In particular
the factor $n^{-p}$ from survival has canceled against the small
entrance Vandermonde. Use (7) at fixed $\delta$, then let
$\delta\downarrow0$. The Gaussian density times the polynomial
converges in sum norm. This proves (2) and (3).

## 6. Consequences and scope

For three starts $x,x+1,x+2$, the coefficient summed over all
six orders is strictly positive by [TRIPLES](../probe/TRIPLES.md).
Thus the proportion of triples all hitting 1 by the deadline
at **three different dates** has precise order
$(\log X)^{-3/2}$, whether or not all positive orbits converge.
By (3), three specified distinct components in this order would
also occur at this order if they exist. The comparison with the
case of exactly two clocks, of exponent $1/2$ where its coefficient
is positive, explains why one cannot infer three distinct answers
by multiplying two adjacent disagreement probabilities.

For $k=d$ and a vanishing coefficient, the event already requires
survival on the initial prefix. For fixed parameters VANDERMONDE §6
then gives decay faster than every power of $1/\log X$. For
general ordered partitions a zero leading coefficient in (2)
is only an upper bound at the displayed scale. No estimate in
this argument forces the predecessor density D of 1 to be one.
