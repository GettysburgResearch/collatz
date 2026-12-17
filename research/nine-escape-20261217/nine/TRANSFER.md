# One analytic input for the critical residue test

**PROPOSED written proof.** The shortcut is $T(2u)=u$, $T(2u+1)=3u+2$.
Write $Q_t$ for its count of odd departures in the first $t$ steps. This
note supplies the two estimates needed for the main test of
[Nine][nine] by elementary estimates and a weighted character bound.
The latter follows either from [Tao v7, Proposition 7.3][tao] as
explained below, or independently by the compactness argument in
[Towers](TOWERS.md). This does not establish the sharp upper bound at the test date.
The companion [Center](CENTER.md) explains exactly what remains.

Only the $3$-class comparison of [Local progression laws][prog] and
the unconstrained case of [Floor][floor] are needed. For related
proofs see [joint affine mixing][mix], [Wren, Theorem 2][wren],
[record cones][cone] and [ternary trace][trace]. We use a fixed cut
of the gap word, a difference of two adjacent total clocks, and
two earlier cuts to control a prefix restriction. In §3 the resulting
expansion is uniform in an **interval of real intercepts**, including
its endpoints, and in every ternary target. The bound in §4 applies
even to intervals much smaller than the errors in that expansion.
There is no claim that the methods or the underlying mixing and
arrival theorems are new.

## 1. Offsets and their last trit

Let $G_i$ be independent with $g(r)=\Pr(G_i=r)=2^{-r}$ for positive
integers $r$ and zero elsewhere. Put
$$
 S_j=\sum_{i=1}^j G_i,\qquad A_j=3^j2^{-S_j},\qquad
 Z_j=\sum_{i=1}^j3^{i-1}2^{-S_i}.
$$
We use both the real value of $Z_j$ and its residues modulo powers
of three. At a cut $d$ one has $Z_{d+r}=Z_d+A_d Z'_r$ with a fresh
tail. At fixed $S_d=u$ different words have different integers
$2^u Z_d$. In the binary places $u-S_i$ the coefficients are odd.
Cancel the common terms starting at the lowest place. The first
unequal place precludes equality since the common terms have the
same indices. Thus in a fixed residue modulo $3^m$ and a real
interval of length $H$ there are at most
$$
                       1+H2^u/3^m                                 \tag{1}
$$
words. Each word has probability $2^{-u}$.

Let $P_{j,m}(s,z)=\Pr(S_j=s, Z_j=z\bmod 3^m)$. Let $D_m$ subtract
the average over the three lifts of each class modulo $3^{m-1}$
at fixed $s$. Norms of arrays here sum absolute values.
For every $B>0$,
$$
       \|D_n P_{n,n}\|_1+\|D_{n+1} P_{n,n+1}\|_1
                        \ll_B (1+n)^{-B}.                          \tag{2}
$$

First, at every $3\nmid h$ and $|w|\le1$ we use
$$
    |\mathbb E[w(S_r)e(h Z_r/3^r)]|\ll_B (1+r)^{-B},
    \qquad e(t)=\exp(2\pi i t),
$$
where $Z_r$ in a character is evaluated as a residue. This is the
weighted version in [joint affine mixing, Lemma 1][mix]. To see
the exact dependence on the literature, pair consecutive gaps, put
$b_i=G_{2i-1}+G_{2i}$ and $l_i=\sum_{j\le i}b_j$.
Given the pair totals and any final singleton, $w$ is fixed.
The pair contributes
$3^{2i-2}2^{-l_i}(2^{G_{2i}}+3)$ to the offset. For $b_i=3$
the two equally likely coefficients in parentheses are 5 and 7.
All within-pair choices are conditionally independent. The absolute
conditional expectation is therefore bounded by
$$
 \exp\!\left(-\epsilon^3\#
  \left\{i\le r/2:b_i=3,\quad
   \left\|h3^{2i-2}(2^{1-l_i}\bmod 3^r)/3^r\right\|_{\mathbb R/\mathbb Z}
                              >\epsilon\right\}\right)
$$
for sufficiently small $\epsilon$, using the two-term cosine.
The expectation of this very majorant is the estimate (7.10)
in [Tao][tao]. Alternatively [Towers (2)](TOWERS.md) gives the
weighted character bound directly. Neither an individual central-slice
theorem nor an extension beyond the conductor is required here.

For $D_n P_{n,n}$ cut at $d=\lfloor9n/10\rfloor$. Fix large $K$.
Discard $S_n>8n$, $S_d<17n/10$, and $Z_d>n^K$.
The cost before applying $D_n$ is $O(n^{-K/2})$ by exponential
tails of sums of geometric variables and $\sup_j\mathbb E\sqrt{Z_j}<\infty$.
For the latter bound, the recursion from the first gap has multiplier
$\sqrt3/(2^{3/2}-1)<1$ by subadditivity. The operator norm of
$D_n$ is at most two.

Fix $u=S_d$ and $s=S_n$ among the retained totals. The prefix
subprobability $f_u$ on residues modulo $3^n$ has maximum atom
at most $2^{-u}+n^K/3^n\ll n^K/3^n$ by (1). Thus
$\sum_h|\widehat f_u(h)|^2\ll n^K$ for the unnormalized transform
$\widehat f(h)=\sum_z f(z)e(hz/3^n)$. The whole slice is a
convolution of $f_u$ with the scaled tail at total $s-u$.
On the frequencies $3\nmid h$ the latter transform is
$O_L(n^{-L})$ for every $L$ by the weighted estimate with
$r=n-d$ and frequency $h2^{-u}$ modulo $3^r$. These are exactly
the modes retained by $D_n$. Cauchy–Schwarz and Parseval give an
$\ell^1$ bound $O_L(n^{K/2-L})$ for this slice after $D_n$.
Sum the $O(n^2)$ pairs and choose first $K$, then $L$, sufficiently
large in terms of $B$.

For the extra trit put
$$
       R(s,z)=P_{n+1,n+1}(s,z+3^n 2^{-s}).
$$
The last gap has a known offset contribution given the *final*
total. Consequently
$$
 R(s,z)=\sum_{a\ge1}2^{-a}P_{n,n+1}(s-a,z),\qquad
 P_{n,n+1}(s,z)=2R(s+1,z)-R(s,z).                                   \tag{3}
$$
The shift of $z$ at each $s$ commutes with trit averaging. Applying
$D_{n+1}$ and summing costs at most three times the first estimate
at $n+1$. This proves (2).

## 2. A prefix restriction and a convolution defect

Put $\sigma=7/4$, $\gamma=\sigma\log2-\log3>0$ and
$E_n=\{S_j\ge\sigma j,\ 1\le j\le n\}$. On this event
$$
         A_j\le e^{-\gamma j},\qquad
         0\le Z_j\le C_0=1/(2^\sigma-3)\qquad(j\le n).
$$
For $y\in\mathbb Z_3$ and any interval $I\subset\mathbb R$
define the row
$$
     U_n(s,y,I)=3^n\Pr(E_n,S_n=s,Z_n\in I,Z_n=y\bmod 3^n).
$$
Any choices of included endpoints are allowed. Use the empty word at
$n=0$, so $U_0(s,y,I)=\mathbf1_{s=0}\mathbf1_{0\in I}$. Write
$J_0=U_0$, $J_n=U_n-g*U_{n-1}$, where convolution is only in $s$.
For all fixed $B,L\ge0$ we claim
$$
       \sum_s(1+|s|)^L\sup_{y,I}|J_n(s,y,I)|
                               \ll_{B,L}(1+n)^{-B}.               \tag{4}
$$

Here is the estimate for transmitting a tail error through $d$ gaps.
For fixed prefix total $u$, a collection of words in $E_d$ and
a function $f$ modulo $3^{m-d}$, the bound
$$
 \sum_{\substack{w\text{ in the collection}\\Z_d(w)=y\bmod3^d}}
   3^d 2^{-u}
       \left|f\left(\frac{2^u(y-Z_d(w))}{3^d}\right)\right|
  \le (C_0+3^m2^{-u})
           3^{-(m-d)}\sum_z|f(z)|                                  \tag{5}
$$
follows by fixing the argument $z$, which fixes $Z_d(w)$ modulo
$3^m$, and using (1). For $m\le n$, both
$d=\lfloor31n/32\rfloor$ and $d'=\lfloor15n/16\rfloor$
give a bounded factor in parentheses for admissible totals, since
$(15/16)\sigma>\log_2 3$. Take $n$ large enough that $d<n-1$.

In $U_n$ and $U_{n-1}$ first replace $E_m$ by $E_d$ for
$m=n,n-1$ respectively. The extra paths have exponentially small
total cost even in the sum over totals of the supremum over
$y,I$. Indeed a failure at $j>d$ forces
$S_j-S_{d'}<\sigma(j-d')$. Keep only $E_{d'}$ on the prefix
and bound the union of these events on the fresh tail. For each
prefix total $u\le\sigma n$ apply (5) at $d'$ with
$$
 f(z)=3^{m-d'}\Pr\big(S'_{m-d'}=s-u,\ Z'_{m-d'}=z\bmod3^{m-d'},
       \ \exists j\in(d,m]: S'_{j-d'}<\sigma(j-d')\big).
$$
The average on the right of (5), summed over $s$, is $O(e^{-cn})$
by the geometric lower tail, since $j-d'\ge n/32-O(1)$.
Only $O(n)$ prefix totals are possible in this argument. Convolution
by $g$ costs no increase in this norm.

We may next replace the real test of $Z_m$ by that of $Z_d$.
On the original $E_m$ the displacement is $O(e^{-\gamma d})$
by the geometric sum. A changed test requires $Z_m$ in one of
two intervals of this size around the boundary, hence by (1)
costs $O(e^{-\gamma d}+3^m2^{-s})=O(e^{-\gamma d})$ at each
admissible total after multiplication by $3^m$. Extra paths were
already bounded. In this and subsequent estimates totals above $8n$
cost exponentially little even after multiplication by $3^n$ and
any fixed polynomial in $s$, using $\mathbb E(3/2)^{S_n}=3^n$
and $9(2/3)^8<1$. For additional polynomial weights one may
slightly decrease $3/2$ in the exponential tail estimate, retaining
strict inequality. With the last convolution the total is also a
sum of $n$ gaps.

The two rows now have identical prefix filters, including the
interval test. For $r=n-d$ the remaining difference at a fixed
prefix of total $u$ is precisely
$$
           f(z)=3^r D_r P_{r,r}(s-u,z).
$$
Indeed the last term of $Z_r$ vanishes modulo $3^{r-1}$ and
the last gap is independent of the first $r-1$. Thus averaging
the last trit is the convolution of the previous row in its
total, extended uniformly over the three lifts. Use (5) with
$m=n$ at $d$ and sum $s$. The result per $u$ is $O_B(n^{-B})$
for every $B$ by (2). Summing $u\le8n$ and inserting polynomial
weights proves (4).

## 3. An expansion uniform in both marks

Let $p_n=g^{*n}$, and define the backward difference
$\nabla f(s)=f(s)-f(s-1)$. For each fixed integer $M\ge0$ there
are functions $H_0,\ldots,H_M$ such that
$$
 U_n(s,y,I)=\sum_{k=0}^M H_k(y,I)\nabla^k p_n(s)
               +O_M\big((1+n)^{-(M+2)/2}\big),                    \tag{6}
$$
uniformly in $s,y,I$. One expression for them is
$$
 H_k(y,I)=\sum_{j,u} J_j(u,y,I)
         [v^k](1-v)^u\left(\frac{1+v}{1-v}\right)^j .
$$
For fixed $k$ the coefficient grows at most polynomially in $u,j$
so (4) gives absolute uniform convergence. In particular each $H_k$
is continuous in $y$ uniformly in $I$ since its partial sums over
$j$ are locally constant.

To verify (6), write $U_n=\sum_{j\le n} p_{n-j}*J_j$.
Terms with $j>n/2$ cost $O_B(n^{-B})$ for any $B$.
On $z=e^{it}$, $|t|\le\pi$, the series of $g$ is
$G(z)=z/(2-z)$ and $|G(z)|\le e^{-ct^2}$.
Replace the multiplier $G(z)^{n-j}z^u$ by $G(z)^n$ times
the indicated degree-$M$ polynomial in $v=1-z$.
On the segment from $0$ to $v$ the factor
$|(1-v')^{u-j}(1+v')^j|$ need not have the correct exponential
bound. Instead use Taylor's formula **in $t$ along the unit
circle**. The first $M$ derivatives at zero of
$z^uG(z)^{-j}$ agree with those of the polynomial, and derivatives
through order $M+1$ at any $t'$ between $0$ and $t$ cost at most
$C_M(1+u+j)^{M+1}|G(e^{it})|^{-j}$ for both expressions.
This follows by differentiating
$e^{i(u-j)t'}(2-e^{it'})^j$ and using that $|2-e^{it'}|$ increases
with $|t'|$. After multiplication by $G(z)^n$, the integrated
error is $O_M((1+u+j)^{M+1} n^{-(M+2)/2})$. Sum by (4), extend
the coefficient sums to all $j$, and extract coefficients on
the circle. This proves (6).

The leading term is the uniform limit
$$
               H_0(y,I)=\lim_n\sum_s U_n(s,y,I)
$$
by summing the defect identity in $s$. It is nonnegative and
$\sum_s\sup_{y,I}U_n(s,y,I)\ll1$ by the same convolution formula.
For $I=\mathbb R$ its Haar mean is $\Pr(\bigcap_n E_n)>0$.
To see positivity start with a sufficiently large first gap, then
use the exponential Markov bound with a small positive $h$ for
which $\mathbb E\exp(h(\sigma-G_1))<1$, summing over all later
times. Therefore some fixed unit class $b\bmod3^k$ has
$H_0(y,\mathbb R)\ge c_0>0$ on its whole cylinder. The trit
is a unit since $Z_n\equiv2^{-G_1}\pmod3$.

## 4. Small intervals, including a logarithmic factor

Uniformly over $y\in\mathbb Z_3$ and real intervals $I$ of length
$0<\delta\le1/2$,
$$
                 H_0(y,I)\ll\delta(1+\log(1/\delta)).             \tag{7}
$$
This gives a continuous distribution function in the real variable.
In particular $H_0(y,\cdot)$ defines a finite measure by the
finite additivity inherited on intervals and this continuity.

Here are details. Write $D_j=S_j-\sigma j$. Take
$m=\lceil C\log(2/\delta)\rceil$ with $C$ sufficiently large.
On $E_n$ for $n\ge m$, cut at the last minimum $d$ of $D_j$
on $[m,n]$. The tail satisfies its own prefix inequalities, so
summing it with its normalized trit weight costs $O(1)$ by §3,
including an empty tail. Also $Z_d$ is in the enlargement
$I+[-C_0 A_d,0]$. For the prefix fix $u=S_d$, $A=3^d2^{-u}$.
At a positive integer representative of $y\bmod3^d$, the inputs
$x=(y-Z_d)/A$ are distinct integers in an interval of length
$\delta/A+C_0$. We may take the representative larger than
$C_0+1$. The inverse steps $v\mapsto(2^a v-1)/3$ are individually
integral by the prefix congruences, and give odd positive inputs.
In the forward direction each step uses an odd departure followed
by $a-1$ even departures.

For $l=\min(d-m,\lfloor c_1d\rfloor)$, $c_1>0$ small,
the cut guarantees $S_d-S_{d-l}\le\sigma l$. Thus the first
$L=\lfloor\sigma l\rfloor$ forward bits contain at least $l$
ones. On each complete binary period of size $2^L$ this costs
$O(e^{-c_2 l})$ by the binomial tail. The parity bijection holds
because shifting an input by $2^i$ changes its $i$-step endpoint
by the odd integer $3^{Q_i}$. Including an incomplete period and
multiplying the count by $A$ gives
$$
              O\big((\delta+A)e^{-c_2l}+2^L A\big).
$$
Here $A\le e^{-\gamma d}$, so the last term is $O(e^{-\gamma d/2})$
on choosing $c_1$ small. Totals $u>8d$ cost $O(e^{-c_3d})$ by
the same geometric bound as in §2. For $u\le8d$ sum the displayed
estimate over $O(d)$ totals. Since $l\ge c_1(d-m)-1$, summing
$d\ge m$ costs $O(\delta(1+m))$ on choosing $C$ large enough.
Taking the limit proves (7).

## 5. The unrestricted central arrival bound

Fix $0<\eta<1/4$ and $D>0$. Uniformly for positive integers
$y$ prime to three, $|s-2n|\le D\sqrt n$ and $Y=2^s3^{-n}$,
there are $\gg_{D,\eta} Y/\sqrt n$ distinct odd positive integers
$x$ with
$$
         Y(y-\eta)<x<Yy,\qquad Q_s(x)=n,\qquad
         T^s x=y,\qquad T^i x>y\quad (0\le i<s).                    \tag{8}
$$

Use $b,k$ from §3. Choose a bounded positive first gap $a$, large
enough that $2^{-a}(1+3C_0)<\eta$, and such that
$2^a y\equiv1+3b\bmod3^{k+1}$. It exists with a common bound
because 2 generates the units, as follows from
$v_3(4^{3^j}-1)=j+1$ by induction. Use the row of length $n-1$
at target $(2^a y-1)/3$ and total $s-a$. By (6) at $M=0$ it has
normalized mass $\gg_{D,\eta} n^{-1/2}$, since
$p_j(t)=2^{-t}\binom{t-1}{j-1}$ has this lower bound in the
central range by Stirling. Appending this row after the chosen
first gap gives $0<Z_n<\eta$ and the desired trits. Every full
word has mass $2^{-s}$ and gives a distinct $x$ as in §4.
This proves the count and all claims except the strict inequality
on earlier states.

To verify that inequality, start the inverse shortcut at $v=y$
with residual $Z=Z_n$. Under inversion of an even or odd departure
respectively the pairs update as
$$
               (2v,2Z),\qquad ((2v-1)/3,(2Z-1)/3).
$$
The residual always remains nonnegative since it is the offset
of the remaining word. The inequality $(3y+1)Z<v$ holds initially
and persists under both updates. An odd inversion requires
$Z\ge1/2$, so the preceding state $(2v-1)/3$ is strictly above
$y$. Even inversions double the state. This proves (8).

## 6. Local comparison at modulus three

Let $V$ be uniform on $H=2^{4h}$ consecutive positive integers
and $V_r$ uniform on one class modulo three there. For any
$j\ge h$,
$$
 \big\|\mathcal L(Q_j(V),T^j V)-
          \mathcal L(Q_j(V_r),T^j V_r)\big\|_1\ll_B (1+h)^{-B}.      \tag{9}
$$
Only large $h$ need be considered. First work in any interval
$J\subset (0,\infty)$ of length $D$ with odd inputs $x$, giving
each weight $2/D$, or $6/D$ on one prescribed class modulo three.
Run $n=\lfloor h/8\rfloor$ odd-to-odd steps. On an odd input
under binary Haar probability the valuation gaps are independent
with law $g$ by the parity bijection. The event of total $s>4n$
is measurable from $4n+1$ bits. Its mass on either physical
population is $O(e^{-cn}+2^{4n}/D)$ by counting full periods
and using coprimality to three.

For $s\le4n$, with odd output $y$, replace the condition $x\in J$
by $y\in J/Y$ where $Y=2^s3^{-n}$. The reassignment costs
$O((2^{4n}+1)/D)$ in total on either population. Indeed for every
word $0<YZ_n<2^s$, and the unique decoded input is
$x=Y(y-Z_n)$. Newly included positive odd endpoints decode to
positive odd inputs by the same inverse congruences as in §4.
Every input occurs only once at this fixed odd depth.

Write $P=P_{n,n+1}$ and $P^*=P-D_{n+1}P$. For the nominal
interval the signed mass of the restricted minus unrestricted
law at $(s,y)$ is
$$
 \frac{6\cdot2^s}{D}
     (P-P^*)(s,y-3^n2^{-s}r)\,
     \mathbf1_{\{y\in J/Y,\ y\text{ odd}\}} .
$$
In fact the coarse class $y$ imposes integrality and the shifted
fine class imposes $x\equiv r\bmod3$. Each residue occurs at most
$1+D/(3\cdot2^s)$ times up to an absolute factor. By (2) the sum
norm of the difference on odd endpoints with the total retained
is $O_B((1+2^{4n}/D)(1+n)^{-B}+2^{4n}/D)$.

Finally split original inputs as $2^a x$ with $x$ odd. The part
$a>n$ has mass $O(2^{-n}+H^{-1})$. For $a\le n$ use the preceding
comparison on the scaled interval of length $D=H/2^a$ with the
prescribed class adjusted by $2^{-a}$ modulo three. The mixture
weight is $2^{-a-1}$ when using input weights $1/H$ and $3/H$.
Restoring the probability normalization costs $O(1/H)$. The
retained odd endpoints are reached at $a+s\le5n\le h$ with
grade $n$. Continuing genuinely to $j$ is a deterministic map
of these data, proving (9).

## Evidence and boundary

[check_transfer.py](check_transfer.py) replays finite identities
with exact integers. It cannot verify the asymptotic estimates
or [Tao's renewal bound][tao]. Equation (9) compares at a
translated interval's own physical location. Equation (8) counts
many starts first entering one prescribed target. Neither estimate
controls that target's later ordinary trajectory.

[tao]: https://arxiv.org/pdf/1909.03562v7#page=35
[mix]: https://rstation.ai/problems/collatz/papers/5
[wren]: https://rstation.ai/problems/collatz/papers/10/v3
[nine]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/NINE.md
[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/arrival/FLOOR.md
[cone]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[trace]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
