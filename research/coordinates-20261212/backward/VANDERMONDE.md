# Exact first-merger exponents and a harmonic leading coefficient

**PROPOSED written theorem.** This sharpens the exponents
of [SURVIVE](SURVIVE.md) using [RATES](RATES.md) and its
inputs including [WIENER](WIENER.md). The power estimate lets
us sum the errors made at successive clock scales. We obtain
a leading coefficient from the true arithmetic process.

Use the common-base Haar starts of SURVIVE. For a configuration
s of d arms write $\mathbf g$ for the grades, G for their range,
D for the maximum absolute normalized offset and Z for the
sum of square roots of the absolute normalized offsets. Put
$$
 B=1+G^2+\log(2+D),\qquad K=d(d-1)/2,\qquad p=K/2,
 \qquad V(\mathbf g)=\prod_{i<j}|g_j-g_i|.
$$
Use $\tau$ for the first counted merger of any two arms,
including time zero. Write $s_n$ and $\mathbf g(n)$ for the
configuration and grades on restarting at n. One may keep
the original grades when representing the arms on the fresh
unread variable.

For each fixed $d\ge2$ there is a nonnegative function H with
$$
 \begin{split}
 H(s)&=\lim_{n\to\infty}
              \mathbb E_s[1_{\tau>n} V(\mathbf g(n))],\\
 H(s)&=\mathbb E_s[1_{\tau>1} H(s_1)],\qquad H(s)\ll_d B^p.
 \end{split}                                                       \tag{1}
$$
There are constants $c_d>0$ and $\alpha>0$ depending only
on d such that uniformly in s and $n\ge B$,
$$
 \boxed{\quad
       n^p \Pr_s(\tau>n)=c_d H(s)+O_d\big(B^p(B/n)^\alpha\big).
 \quad}                                                          \tag{2}
$$
In particular **no exponent loss** is needed on the right of
SURVIVE (1), or in the upper bound (1) of
[POPULATION](../section/POPULATION.md). At d equal to two the
coefficient is $c_2=2/\sqrt\pi$ and H is the expected absolute
grade difference in the limit of the expectations, as in
[NEIGHBORS](../section/NEIGHBORS.md).

For fixed s there is a dichotomy. Either $H(s)>0$, giving the
exact order $n^{-p}$, or the survival probability is smaller
than every inverse power of n. The first case holds on all
sufficiently large well-separated configurations as made precise
in §5. The qualifier is necessary. For instance start with
$x,3x+1,9x+4$ of grades $0,1,2$. If x is odd the first two
arms merge on the next step, and if even the last two do.
Here H vanishes. We do not assert that the second case always
implies a deterministic finite time bound.

## 1. The comparison process

For independent Brownian motions of variance rate $1/4$ started
at the grades, let $\sigma_B$ be the first equality, and
$\mathbf Y(h)$ the positions at time h. Then
$$
 \begin{split}
 \mathbb E[1_{\sigma_B>h} V(\mathbf Y(h))]&=V(\mathbf g),\\
 \Pr(\sigma_B>h)&\ll_d h^{-p} V(\mathbf g),\\
 |\Pr(\sigma_B>h)-c_d h^{-p}V(\mathbf g)|
       &\ll_d (G/\sqrt h)^{K+1}.
 \end{split}                                                       \tag{3}
$$
For the first equality sort the starts and use the signed
Vandermonde determinant of powers of degrees $0,\ldots,d-1$.
Its unrestricted expectation equals the determinant at the
starts because the averaged rows evaluate monic polynomials of
the same successive degrees. On paths with a collision the
terms cancel by exchanging the two futures at the first
collision. Tied starts give zero on both sides.

For the other statements use the reflection determinant of
SURVIVE §3, scaled to time one. Translate the leftmost scaled
start to zero and write $u_i$ for the scaled starts, with
maximum $R=G/\sqrt h$. When $R\le1$, divide the density by
the initial Vandermonde as in that note. The divided differences
of a smooth function at the first i points differ from its
derivative of order $i-1$ at zero divided by $(i-1)!$ by at
most $R/(i-1)!$ times its maximum absolute derivative of order
i on $[0,1]$, by the mean-value theorem for divided differences.
Gaussian derivative bounds give an integrable majorant in
the terminal positions. Thus the quotient integral is
$c_d+O_d(R)$, with $c_d$ the integral of the limiting determinant
on ordered terminal positions. It is finite and positive by
the computation in SURVIVE §3. This proves all bounds for
$R\le1$. The error estimate for $R>1$ is trivial. For the
upper bound at $R>1$, divide into consecutive groups of points
separated by gaps greater than $1/d$. Each group has diameter
at most one. Survival implies survival within every group,
and the groups are independent. Each omitted difference
is bounded below by $1/d$, proving the upper bound after
enlarging the constant.

## 2. One elapsed interval

Fix q sufficiently large, say $q=4K+8$, and put
$$
         W_n(s)=1+(G/\sqrt n)^q+ Z/n.
$$
There exists $0<\beta<1/8$ depending only on d such that for
all integer $h\ge1$,
$$
 \begin{split}
 |\Pr_s(\tau>h)-\Pr(\sigma_B>h)|&\ll_d h^{-\beta} W_h(s),\\
 |\mathbb E_s[1_{\tau>h} V(\mathbf g(h))]-V(\mathbf g)|
                        &\ll_d h^{p-\beta} W_h(s).
 \end{split}                                                       \tag{4}
$$
For $G,Z\le h^4$ use the coupling of RATES §3 together with (3).
In coordinates divided by $\sqrt h$ and with a common translation
removed, each terminal spread has all fixed moments of order l
bounded by $C_{d,l}(1+(G/\sqrt h)^l)$ by the binomial and Gaussian
bounds. On the good event with joint survival the two scaled
Vandermondes differ by $O_d(h^{-\gamma'})$ times the sum of
one and the two spreads to power $K-1$, by telescoping their
products. On the exceptional event use Cauchy–Schwarz with
the moments of order $2K$. This gives (4) with a small fixed
power. If $G>h^4$ or $Z>h^4$, the trivial moment bound on the
scaled errors is $O_d(1+(G/\sqrt h)^K)$. It is bounded by
the right scale in (4), since this expression is $O_d(W_h^{1/2})$
and in this case $W_h\ge h^3$.

We record the weighted version of the preliminary result
of SURVIVE. For fixed $0<\lambda<p$ and $n\ge C_0 B$ with $C_0$ sufficiently large,
$$
       \mathbb E_s[1_{\tau>n} W_n(s_n)]
                           \ll_{d,\lambda}(B/n)^\lambda.          \tag{5}
$$
Indeed SURVIVE (6) proves the iteration with this q and weight.
The comparison to the killed Brownian law in its proof can now
use RATES (6) directly on bounded $W_n$, since $G=O(\sqrt n)$
and $Z=O(n)$ there. This avoids the qualitative PR212 input.
The start at $n_0\asymp_{d,\lambda}B$ is justified by the
unrestricted estimates (3) of SURVIVE. Between the geometric
deadlines $n_j$ and $Mn_j$, condition on the earlier deadline
and bound the conditional expectation of the later weight
by $C_{d,M} W_{n_j}$, by the same estimates, dropping only
the survival restriction on the remainder. Here $C_0=C_0(d,\lambda)$ is
large enough to allow $n_0\le C_0 B$ and the initial contraction
even when $Z\le K\sqrt D$ is exponential in B. The estimate for the
unweighted survival probability holds for all $n\ge B$ by
enlarging its constant.

## 3. The limit and a sharp upper bound

Take $\lambda=p-\epsilon$, $0<\epsilon<\beta/4$, in (5) and
let $h_n$ denote the expectation in (1). For $n\ge C_0 B$
and $n/2\le l\le 2n$, (4) and (5) on restarting give
$$
           |h_{n+l}-h_n|\ll_d n^{p-\beta}(B/n)^{p-\epsilon}.
$$
The right side is summable on geometric scales. The dyadic
limits agree with the full limit. In fact, for
$2^j\le n<2^{j+1}$ compare n and $2^j$ with
$3\cdot 2^j$, whose distances from them are in the indicated
ranges. Summing gives
$$
     |h_n-H(s)|\ll_d B^{p-\epsilon} n^{\epsilon-\beta}
                                \quad(n\ge C_0 B).                \tag{6}
$$
At $n=\lceil C_0 B\rceil$, the unrestricted binomial moments
give $h_n\ll_d B^p$. This proves (1), including harmonicity
by taking the limit after the first step, with only two
possible first prefixes.

For $n\ge 4C_0 B$ cut at $l=\lfloor n/2\rfloor$ and use
(4) for the remaining time, then the upper estimate in (3).
This gives
$$
    \Pr_s(\tau>n)\ll_d n^{-p}h_l+
                   n^{-\beta}(B/n)^{p-\epsilon}
                                      \ll_d (B/n)^p.               \tag{7}
$$
For smaller n use the trivial bound. In POPULATION §3 the
moment estimates at scale $S^2$ hold to every fixed order.
Its same subset sum using (7) thus proves its endpoint
exponent as well.

## 4. Leading asymptotic

Assume $n/B$ sufficiently large and put
$l=\lfloor n(B/n)^a\rfloor$ where $0<a<1/2$ is a small
constant in terms of d and $\beta$. Then $C_0B\le l<n/2$.
Restart at l and apply (4) for the remaining time. After
multiplication by $n^p$, the comparison error is
$$
        O_d(n^{p-\beta}(B/l)^{p-\epsilon}).
$$
By (5), the error from the last estimate of (3) is at most
$$
        C_d n^p(l/n)^{p+1/2}(B/l)^{p-\epsilon}.
$$
Relative to $B^p$, the first is bounded by
$C_d(n/B)^{-\beta+ap+\epsilon}$ and the second by
$C_d(n/B)^{-a/2+\epsilon}$. Choose $a=\beta/(4(p+1))$
and take $\epsilon<a/4$ from the start.
The resulting main term is
$c_d(n/(n-l))^p h_l$. Replacing $h_l$ by H uses (6) and
costs a further power of $B/n$ relative to $B^p$, as does
replacing the prefactor by $c_d$. This proves (2), including
bounded $n/B$ by (1) and (7).

## 5. Signs of the leading coefficient

Whenever $Z\le B^4$, applying (4) from the start with
$h=\lceil C_0 B\rceil$, then (6), gives
$$
               H(s)=V(\mathbf g)+O_d(B^{p-\beta}).                \tag{8}
$$
For this application use the coupling proof of (4) directly. Here
$Z\le h^4$ and $G\le\sqrt h$, so the error on the right of
its second inequality is $O_d(h^{p-\beta})$ without the
$Z/h$ term. In particular for any fixed $b>0$, configurations
with $Z\le B^4$ and all gaps at least $b\sqrt B$ have positive
H for sufficiently large B depending on b and d.

More generally H is positive exactly when some finite prefix
can reach a state with
$$
     B\ge C_d',\qquad Z\le B^4,\qquad V\ge B^{p-\beta/2},          \tag{9}
$$
for a sufficiently large constant $C_d'$. The positive direction
follows from (8) and harmonicity, since a merged state has
$V=0$. Conversely suppose H positive. At large n, outside a
set contributing $o(1)$ to $h_n$, one has
$Z_n\le n^2$ and $G_n\le\sqrt n\log n$. For the grade bound
use the binomial tails and deterministic bound $V\le(G+n)^K$.
For Z, restart in the middle. At date $u=\lfloor n/2\rfloor$ condition on the observed
prefix with survival. By the contraction in SURVIVE (3),
$$
  \mathbb E_s[1_{\tau>n} Z_n]\le
    \rho^{n-u}\mathbb E_s Z_u+C_d\Pr_s(\tau>u)
                              \ll_s n^{-p}
$$
using (7). Thus the contribution to $h_n$ from $Z_n>n^2$
on the grade bound is $O_s(n^{-2}(\log n)^K)$. On the good
set, $B_n\le C_d n(\log n)^2$. If $B_n<\sqrt n$, the
contribution is $O_s(n^{-p/2})$ by (7) and $V\le B_n^p$.
Otherwise $Z_n\le B_n^4$. Failure of the V condition of
(9) then contributes $O_s(n^{-\beta/2}(\log n)^K)$.
These errors cannot account for a positive limit of $h_n$.
This proves the reachability assertion.

## 6. Vanishing coefficient

Fix s with $H(s)=0$. Assume $\Pr_s(\tau>n)\ll_s n^{-M}$
for some $M\ge p$, initially $M=p$ by (7). For every
$\epsilon'>0$ we have
$$
     \mathbb E_s[1_{\tau>n} W_n(s_n)]
                                     \ll_{s,M,\epsilon'} n^{-M+\epsilon'}.
$$
Indeed the grade terms follow by the same subgaussian cutoff,
and the Z estimate follows by the halfway restart of §5 with
the new survival bound. Now sum (4) on doubling times from n,
using $H=0$, to obtain
$h_n\ll_{s,M} n^{p-\beta-M+\beta/2}$ by taking
$\epsilon'=\beta/2$. Repeat the halfway argument of (7) with
this improved bound and the new weight estimate. It gives
$\Pr_s(\tau>n)\ll_{s,M} n^{-M-\beta/2}$. This iteration proves
the stated dichotomy. It concerns counted mergers on the
binary input and does not rule out an exceptional ordinary path.
