# Shorter windows for repeated differences of rational labels

**PROPOSED.** In the notation of [RATIONAL](RATIONAL.md) take a fixed
$1<R<4$ and a positive primitive rational odd cycle of least period $p$,
minimum $s$, maximum at most $Rs$, and complete reduced denominator $q$.
Write $A$ for its total native halving exponent, $g=\gcd(A,p)$ and
$P=p/g$. Assuming $\mu(\log_2 3)\le3$ as stated by
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
for sufficiently large $p$ one has
\[
 \boxed{\quad q>
 \begin{cases}
    \min\{p^{0.208}g^3,\ (pg)^{1.18}\} & p\le s,\\
    p^{0.914} & p\ge s .
 \end{cases} \quad}                                                   \tag{1}
\]
Both bounds hold at equality of $p$ and $s$. The second line is
independent of the approximation hypothesis. In particular the
first line recovers the factor $g^3$ for $g\le p^{0.53}$.
The bound $p^{0.208}g^{1.93}$ of RATIONAL used a single deletion
argument. Here we use every offset in the packet. The new observation
is that a difference with many representations has **both** a
smaller denominator and a smaller real size. Two overlapping
windows can then each identify that difference. We use a fourth and
an eighth Fourier moment on the ends of the windows.

No claim for large excursions or for the complete conjecture follows.
The main contribution concerns rational cycles with noncoprime clocks.
At $g=1$ the earlier argument already gives the same period exponent.

## 1. Setup and the branch with many states

Use binary logarithms and $\gamma=\log_2 3$. As in RATIONAL,
$x_i=n_i/q$ where $n_i$ is odd, $(n_i,q)=1$ and $(q,6)=1$.
Extend $x_i$ periodically and $E_i$ by $E_0=0$ and
$E_{i+1}=E_i+a_i$, where $2^{a_i}x_{i+1}=3x_i+1$.
Put $e_i=\log_2(1+1/(3x_i))$, so $0<e_i<1/s$,
$\rho=A/p=\gamma+\overline e$ and $E_{i+p}=E_i+A$.
The distinct numerators give $p\le4qs$.

First suppose $p\ge s$ and $q\le p^{0.914}$ along a growing
sequence. Then $s\ge p^{0.086}/4$ and
$N=\lceil\log_3(64qs)\rceil+2=O(\log p)$. Choose $\eta>0$ with
$\eta+\log R<2$. Keep $\gg_R p$ offsets $0\le i<p$ for which
the fractional part of $\ell_i=\log(x_i/s)$ lies in the same
interval $[\theta,\theta+\eta)$. Set
\[
  B_t=\lceil t\gamma+\theta-\log R\rceil,\qquad
  c_{t,i}=2^{E_{t+i}-E_i-\lfloor\ell_i\rfloor-B_t},\qquad
  Z_{t,i}=c_{t,i}x_{t+i} .
\]
For $0\le t\le N$, the identity
\[
 E_{t+i}-E_i-\lfloor\ell_i\rfloor
   =t\gamma+\{\ell_i\}-\ell_{t+i}+\sum_{u=0}^{t-1}e_{i+u}
\]
puts the integer on the left in an interval of length less than two
starting at the argument of the ceiling. Hence $c_{t,i}\in\{1,2\}$.
The tags on the $N$ departures distinguish the offsets. Equal tags
give $2^{B_N-B_0}\mid q(Z_{0,i}-Z_{0,j})$ by
$2^{B_{t+1}-B_t}Z_{t+1,i}=3Z_{t,i}+c_{t,i}$. Size gives equality,
and the odd parts identify $i=j$.

Pair winding-one dates with their successors as in RATIONAL §4.
The bits $c-1$ here give $(2\gamma-3)N+O(1)$ singleton letters
and $(2-\gamma)N+O(1)$ ternary letters $00,01,11$. Counting all
words gives
\[
             p\ll_R(qs)^U,\qquad
 U=\frac{2\gamma-3+(2-\gamma)\gamma}{\gamma}<0.5223.
\]
This contradicts $s\le p$, $q\le p^{0.914}$ and
$1.914\cdot0.5223<1$. This branch used only a short window.

We henceforth take $p\le s$, $p\to\infty$, and $q\le p^4$ since
larger denominators already suffice. By the clock and approximation
hypothesis, $s\le P^{3+o(1)}$. Only this inequality will be used
from the approximation hypothesis. Put
\[
     X=\log(qs),\qquad Y=\log(s/p),\qquad L=\log p,\qquad G=\log g .
\]
In particular $X\asymp L$ and $Y\le2L-3G+o(L)$.

Use the whole-lap packet of [RATIONAL §1](RATIONAL.md), whose
size is $\gg_R p$ under $p\le s$. From now on $B_t,c_{t,i},Z_{t,i}$
refer to **that** packet. Recall $k_i=\lfloor i\rho\rfloor$,
$\alpha_i=i\rho-k_i$ and
\[
 c_{t,i}=2^{E_{t+i}-k_i-B_t},\qquad Z_{t,i}=c_{t,i}x_{t+i},\qquad
 W_t=2^{E_t-t\rho}x_t.
\]
The sequence $W$ is called $Y$ in RATIONAL. Its least period is $p$.
It satisfies
\[
  W_{t+1}=2^{e_t-\overline e}W_t,\qquad
  \max W/\min W\le \exp(p/(3s)),\qquad
  W_t\asymp s,\qquad |W_{t+1}-W_t|\ll1.                              \tag{2}
\]
For the ratio use $0<(\ln2)e_t\le1/(3s)$ on at most p dates.
Also $Z_{t,i}=2^{t\rho-B_t+\alpha_i}W_{t+i}$, with the prefactor
bounded above and below. The packet tags are 1 or 2 throughout.
Use $N=\lceil\log_3(64qs)\rceil+2=X/\gamma+O(1)$.

## 2. A multiplicity saves twice

Consider ordered differences $H=Z_{0,i}-Z_{0,j}$ for $i\ne j$.
Write $m(H)$ for the number of representations in the packet.
As proved in RATIONAL §§1–2, equality at date zero propagates to
all dates, both for label differences $H_t$ and for differences of
tags. Moreover, when $m(H)>1$ all indices in all representations
belong to the same rank $r\bmod P$. For this H we prove
\[
 \boxed{\quad
       \max_t |H_t|\ll p\,2^{\omega(g)}/m(H),\qquad
       a(H):=\gcd(q,qH)\ \ge\ m(H)/2^{\omega(g)} .
       \quad}                                                        \tag{3}
\]
Here $\omega$ counts distinct prime factors. We use absolute
values inside the gcd for negative arguments.

Write the two indices as $r+Pk,r+Pl$. There are at most
$2^{\omega(g)}$ possible lags $k-l\bmod g$ for the same H.
Indeed for each prime power $\ell^a\parallel g$, select a frequency
$h$ in the Fourier support of $W$ with $\ell\nmid h$ as in RATIONAL
§3. The chord from $\zeta_g^{hk}$ and $\zeta_g^{hl}$ is fixed.
For zero chord the lag is zero modulo $\ell^a$. Otherwise
the unit pairs are either equal or of the form $(u,v),(-v,-u)$,
so their ratios are equal or reciprocal. This fixes the lag
modulo $\ell^a$ up to sign. Use the Chinese remainder theorem.
In particular one fixed lag $d$ occurs at least
$m(H)/2^{\omega(g)}$ times.

For this lag the derivatives $W_{t+r+P(l+d)}-W_{t+r+Pl}$ coincide
as functions of $t$ at all corresponding $l$. Indeed they equal
$H_t$ divided by the same prefactor, as all $\alpha_i$ in the
rank are equal. Thus $V_t=W_{t+Pd}-W_t$ has a subgroup of periods
modulo p containing the shifts $P(l-l_0)$ for any one of these
$l_0$. There are at least $m(H)/2^{\omega(g)}$ distinct such shifts.
Its least period is at most $p\,2^{\omega(g)}/m(H)$. It has mean
zero and bounded successive differences by (2), so its absolute
maximum is bounded by a constant times that period. This proves
the first bound in (3).

For the second bound the residue
$u=3^P2^{-A/g}\bmod q$ has order exactly g. This is also a
consequence of the
[residue-fiber order theorem](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/RESIDUE_FIBER_INVERSIONS.md).
Here is a short proof for $p\le s$. Interpret dyadic rationals
modulo q using the inverse of 2, with the trivial group for $q=1$.
Clearly $u^g=1$. If $u^d=1$ for $0<d<g$, compare
$2^{E_t}x_t$ with $2^{E_{t+Pd}-d A/g}x_{t+Pd}$ for all $t$.
Multiplication by q gives the same residue
$3^t n_0\bmod q$ on both sides. Dividing the original two labels
by their smaller dyadic factor thus makes their difference an
integer, necessarily nonzero by distinct odd parts. The ratio of
the larger dyadic factor to the smaller is at most
$R\exp(p/(3s))<8$ by (2), hence at most 4. The next pair is
obtained by multiplication by 3 and addition of the corresponding
dyadic factors. After the same rescaling the two additions differ
by at most 3. Thus the order of the pair is preserved, as equality
at the next step is impossible. This fixes the sign of
$W_t-W_{t+Pd}$ for all $t$, contradicting its zero mean.

In a rank $qZ_{0,r+Pl}\equiv C u^l\bmod q$ for a fixed unit C.
For a representation of H at the fixed lag d,
\[
                   qH\equiv C u^l(u^d-1)\pmod q.
\]
There are at most $\gcd(q,u^d-1)=a(H)$ choices for $u^l$, and
distinct $l\in[0,g)$ give distinct residues. This proves (3).

Finally, the recurrence shows $\gcd(q,qH_t)=a(H)$ at every date.
The chord count (5) of RATIONAL and its lag summation imply
\[
                    \sum_{H:m(H)>1} m(H)^2\le p g\, 2^{o(L)}.        \tag{4}
\]
Indeed the sum over one rank of size $m_r$ costs at most
$2^{1+\omega(g)}\tau(g)m_r^2$ by summing over all nonzero lags,
including the original representation in each count. Use
$m_r\le g$, $\sum m_r\le p$ and the elementary divisor bound there.

## 3. Two windows determine the same difference

Group the H with $m(H)>1$ by $a(H)$ and by
$T=\lfloor\log m(H)\rfloor$. There are at most $2^{o(L)}$ groups
by the divisor bound for q. For this group, each symbolic
difference on a consecutive window of length $n$ determines H
provided
\[
           n\gamma\ge X-Y-2T+C(1+\omega(g))                         \tag{5}
\]
for an absolute sufficiently large C, enlarged for fixed R if needed.
Use the same letters as in §1, with any cut triangle split into
singletons. A symbolic difference specifies both symbols at an
unequal position, and a common zero otherwise. For a triangle its
nonzero ordered bit differences are all distinct. Thus H determines
the symbolic difference, by the propagation recalled in §2.

Conversely let two H in this group have identical symbolic differences
on the window. At its start $t$, the integer
\[
                    J=q(H_t-H'_t)/a(H)
\]
has magnitude $O(qp\,2^{2\omega(g)-2T})$ by (3). Iteration with
the same tag differences gives $2^{B_{t+n}-B_t}\mid J$, since the
corresponding final value is integral too. This power of two is
at least $3^n/2$ as the ceiling increases at rate $\gamma+e_t$.
Since $\log(qp)=X-Y$, condition (5) forces $J=0$. Propagation now
gives $H=H'$. The two occurrences of $T$ come from the period and
the denominator separately.

For each group split the window of $N$ dates into left, central
and right blocks. The two outer blocks have length
$b/\gamma+o(L)$, where
\[
                         b=\min(Y+2T,X/2).
\]
Trim them inward in length so that both the left-plus-central
and the central-plus-right windows meet (5). If $b=o(L)$ and
(5) would exceed the whole window, take both ends empty and use
the full-window injectivity from RATIONAL §1. More precisely one
can fix a preliminary partition into $\lfloor\sqrt N\rfloor$
nearly equal short intervals, splitting any cut triangle. Choose
the longest two ends with equal numbers of whole short intervals
satisfying the length restrictions, using empty ends if necessary.
The errors are $O(\sqrt N+1+\omega(g))=o(L)$ by the divisor bound.
This makes one common Fourier test possible for every group.

## 4. Projection estimate

Give a letter of size $a=2,3$ an arbitrary labeling by
$\mathbb Z/a$. Let $d(y)$ be the sum of $\log a$ over nonzero
coordinates of a group difference y. For each such y at most
$2^{d(y)}$ symbolic differences yield y. Use a nonnegative
function $F=F_l F_c F_r$ factoring over the three blocks, and
consider only the distinct H in one group with $d(y(H))\le D$.
For $k=1,2$ one has
\[
 \sum_H F(y(H))^k\ \le\
  2^D \left(\sum_{y_c}F_c(y_c)^k\right)
     \prod_{j=l,r}
         \left(\sum_{y_j} 2^{-d(y_j)}F_j(y_j)^{2k}\right)^{1/2}.       \tag{6}
\]
To see this, replace each summand by the majorant
$2^D 2^{-d(y(H))}F(y(H))^k$. Use weighted Cauchy with common
weight $2^{-d(y_c)}F_c^k$ and side factors $2^{-d(y_j)}F_j^k$.
In the sum of a squared side factor times the common weight,
the projection onto that side and the center has fibers of size
at most $2^{d(y_j)+d(y_c)}$, by (5) and the symbolic count.
This yields (6). [Projection.lean](Projection.lean) checks
the squared form of this argument for arbitrary finite sets and
the two supplied projection caps.

## 5. A test with controlled fourth and eighth moments

We use [SPECTRAL §§1–2](SPECTRAL.md) with a product of the
nonnegative shell maximizers on the preliminary short intervals
in §3. Normalize each to squared norm one and use the same radii
$r_2=1/30$, $r_3=4/15$ on every interval. Each calendar interval
has the limiting letter proportions there uniformly, since the
winding counts differ from $\gamma n$ by $O(1+n/s)$ on $n$
dates. For the global vector v the eigenvalues on the supports
add, because the operator is the sum of the interval operators.
In particular one can still take $D= \log|\mathcal G|-\Lambda+1$,
where $\mathcal G$ is the full product group and $\Lambda$ is
the sum of the eigenvalues. Write $F=|\widehat v|^2$, using the
unnormalized transform. For the full packet of $M\gg_R p$ words,
the lower-bound argument in SPECTRAL (before its Sidon estimate)
gives
\[
 M^2 \le \sum_{\text{ordered pairs}} (D-d(y))F(y),\qquad
 \begin{cases}
   D\le 0.1012 X+o(L),\\
   D+\log|\mathcal G|\le 0.6234 X+o(L),\\
   F(0)\le 2^{0.3117 X+o(L)}.
 \end{cases}                                                        \tag{7}
\]
All end-block transforms in (6) now factor into transforms of
whole preliminary intervals. Empty blocks have a single value one.

Here are the extra moment bounds. On a preliminary interval take
the maximizing vector invariant under permutations of coordinates
of each size and under permutations of nonzero letters fixing zero
separately at each coordinate. These permutations preserve both
the operator and the support. Averaging a nonzero nonnegative
maximizer over them leaves a nonzero eigenvector on the support.
Hence v on this interval is constant on each product of shells.
If the two letter counts are $n_a$, every such product in its
support has size
\[
    2^{\sum_a n_a H_a(r_a)+o(\sum n_a)},\qquad
    H_a(r)=-r\log(r/(a-1))-(1-r)\log(1-r),
\]
by the binomial coefficients, uniformly over the windows of
width $\sqrt{n_a}$ in shell index. Thus each entry of the normalized
interval vector has magnitude at most the inverse square root
of this size up to the same subexponential error.

For the interval vector, also denoted v in this calculation,
consider
\[
            \sum_y 2^{(1-c)d(y)}|\widehat v(y)|^{2k},
             \qquad (k,c)\in\{(2,2),(2,1),(4,2)\}.                  \tag{8}
\]
Expand the $2k$ sums, k conjugated. The local multiplier when
the signed sum of the $2k$ symbols is z equals
\[
        1-a^{1-c}+a^{2-c}\mathbf 1_{z=0}.
\]
It is nonnegative. Charge $t$ per nonzero symbol, $0<t<1$,
separately at each alphabet size. The resulting local sum over
all $2k$ symbols equals
\[
         (1+(a-1)t)^{2k}+(a-1)a^{1-c}(1-t)^{2k}.
\]
Indeed the transform of the weight on a single symbol takes
values $1+(a-1)t$ and $1-t$ at zero and elsewhere. In the
shells the total count of nonzero symbols of size a across the
$2k$ arguments is $2k r_a n_a+O(\sqrt{n_a})$. Remove those
weights and bound the entries of v as above. The binary logarithm
of (8) is at most $\sum_a n_a J_{a,k,c}(t_a)+o(\sum n_a)$ with
\[
 J_{a,k,c}(t)=
 \log\left((1+(a-1)t)^{2k}+(a-1)a^{1-c}(1-t)^{2k}\right)
                 -2k r_a\log t-k H_a(r_a).
\]
The following entries give strict upper bounds. The last column
is an upper bound after division by the interval length in dates
times $\gamma$, using the limiting letter proportions.

| $k,c$ | $t_2$ | $t_3$ | $3000 J_2$ | $3000 J_3$ | combined |
|---|---|---|---:|---:|---:|
| 2,2 | 5/73 | 3/14 | 2528 | 6923 | 0.6947 |
| 2,1 | 6/55 | 11/43 | 3313 | 7309 | 0.7564 |
| 4,2 | 5/91 | 11/59 | 3487 | 13286 | 1.2844 |

The comparison uses $1.58496<\gamma<1.58497$ as in SPECTRAL.
The three combined bounds and all six local ones after
exponentiation are checked in Projection.lean.

Apply (6) first at $k=1$. For the center use Parseval and
$\log|\mathcal G|=U X+o(L)$ with the corresponding proportional
length. At $b=0$ the exponent bound is $0.6234 X$ by (7).
At $b=X/2$ it is
$(0.1012+0.6947/2)X< (0.6234-0.349/2)X$.
All errors here are $o(L)$, including the total over the
preliminary intervals. The rate on the whole range is linear
in b before rounding, using the shell bound on D from SPECTRAL
on all intervals. For $k=2$ the endpoints are at most
$(0.1012+0.7564)X$ and $(0.1012+1.2844/2)X$ respectively.
Consequently
\[
 \log\sum_H F(y(H))\le 0.6234 X-0.349 b+o(L),\qquad
 \log\sum_H F(y(H))^2\le 0.858 X-0.228 b+o(L).                       \tag{9}
\]
An empty sum can simply be omitted.

## 6. Combining the bounds

In (7) keep only $d(y)\le D$. The diagonal contributes at most
$D M F(0)$ and the H of multiplicity one contribute at most
$D2^D|\mathcal G|$ by the count of symbolic differences and
Parseval. A full symbolic difference indeed identifies H by
RATIONAL §1. If either of these contributions reaches
$2^{2L-o(L)}$, (7) gives $L\le0.3117 X+o(L)$. Hence
\[
       \log q\ge(1/0.3117-3)L+3G-o(L)
                   >0.208 L+3G
\]
eventually on that subsequence.

Otherwise some group from §3 reaches $2^{2L-o(L)}$, since there
are only $2^{o(L)}$ groups. The bound $m(H)<2^{T+1}$ and the
first part of (9) give one inequality below. Cauchy using (4)
and the second part of (9) gives the other.
\[
 \begin{split}
   2L &\le T+0.6234 X-0.349 b+o(L),\\
   3L &\le G+0.858 X-0.228 b+o(L).
 \end{split}                                                        \tag{10}
\]
The factor $D=O(L)$ is absorbed in the errors. Since $T\le G$,
if $b=X/2$ we would have
$X\le2(Y+2T)\le4L-2G+o(L)$ and
$3L\le G+0.744 X+o(L)\le2.976 L-0.488 G+o(L)$, impossible.
Thus $b=Y+2T$. Multiply the first inequality of (10) by $3/2$
and add the second to get
\[
                  6L\le G+1.7931 X-0.7515 Y+o(L).
\]
Here the net coefficient of T is nonpositive.
As $X=\log q+Y+L$ and $Y\le2L-3G+o(L)$, this gives
\[
             1.7931\log q\ge 2.1237 L+2.1248 G-o(L)
                        >1.7931\cdot1.18(L+G)
\]
eventually. One may always choose a largest contribution in (7)
after dropping negative terms and pass to a subsequence of constant
case. This proves (1).

## Replay and scope

[Projection.lean](Projection.lean) checks (6) after squaring,
the displayed moment comparisons, and the linear implication of
(10) for limiting log ratios without the little-oh terms.
The periodicity, denominator compression, support choice, moment
expansion and asymptotic applications remain written arguments.
[test_projection.py](test_projection.py) checks moment tables
by direct symbol enumeration, both projection caps on a synthetic
example, and three genuine rational words with repeated differences.

For the latter, take $A/g=65$, $P=41$, and $g=6,12,15$. Use
$b_i=\lfloor(i+1)65/41\rfloor-\lfloor i65/41\rfloor$. For the two
maximal prime powers $m_1,m_2$ dividing g, in increasing order of
underlying primes, choose the first two different ranks $r_1,r_2$
in $[0,41)$ with $27<[65r_j]_{41}<32$. At $i=r_j+41k$ take
$w_i=1$ when $m_j\mid k$ and put zero at all other positions.
The word $a_i=b_i+w_{i+1}-w_i$ has positive exponents and the
test computes its complete rational cycle directly. All three
have $p\le s$, ratio below 2.46, and respectively 8, 18 and 26
different repeated nonzero ordered differences on rank zero.
The examples exercise the multiplicity step even on the branch
$p\le s$. They give no evidence of an ordinary integer cycle.

~~~sh
lean -DwarningAsError=true Projection.lean
python3 -B test_projection.py
~~~
