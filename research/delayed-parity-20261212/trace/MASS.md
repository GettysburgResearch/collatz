# Energy of polynomially large terminal coefficients

**PROPOSED written theorem.** Use the sign coefficients
$P_n(h)$ and grade contributions $M_{n,q}(h)$ of
[TERMINAL](TERMINAL.md), with the uniform normalization on
$\mathbb Z/2^{n+1}$. For every $\epsilon>0$, $0<a\le1$,
$n\ge1$,
$$
 \boxed{\displaystyle
    \sum_{\substack{h,q\\\sqrt n\,|M_{n,q}(h)|\ge a}}
              |M_{n,q}(h)|^2
                       \ll_\epsilon n^{-1/2}a^{-\epsilon}.}       \tag{1}
$$
In particular, for any fixed A and $\delta>0$, all grade
coefficients above $n^{-A}$ together carry
$O_{A,\delta}(n^{-1/2+\delta})$ of the total squared mass one.
The proof uses [SEPARATION](SEPARATION.md), the arithmetic
input there and [grade localization](TERMINAL.md).
The next note applies (1) to moments above order two.

In the frequency coordinate adapted to the intercept, the
squared masses are consistent under dyadic projection.
A large coefficient implies that for long stretches of
binary precision the frequency has to agree with a rational
of small height and denominator a power of three. Along
any such stretch from depth u to v, the mass costs a
factor about $\sqrt{u/v}$. Multiplying these factors on a
bounded list of stretches saves nearly $1/\sqrt n$.
We also need to control an arbitrarily long tail of
precisions when n is large compared with $1/a$.

## 1. A probability on the dyadic units

For r odd modulo $2^{n+1}$ and q integral put
$$
 S_{n,q}(r)=M_{n,q}(3^q r)
     =\mathbb E_w 1_{Q_n(w)=q}\,
              e([r C_w]_{2^{n+1}}/2^{n+1}),\qquad
       \nu_n(r)=\sum_q |S_{n,q}(r)|^2.
$$
Here w is a fair word, e is the exponential in turns and
$2^n T^n x=3^q x+C_w$ on that word. Missing grades are zero.
The measures $\nu_n$ have mass one since
$$
              \sum_{r\ {\rm odd}} |S_{n,q}(r)|^2=\pi_n(q),
                 \qquad \pi_n(q)=2^{-n}\binom nq .               \tag{2}
$$
This is Parseval on the masked parity sign. They also satisfy
$$
  \sum_{r'\equiv r\bmod 2^{u+1}} |S_{v,q}(r')|^2
       =\sum_j\pi_{v-u}(j)|S_{u,q-j}(r)|^2,\qquad v\ge u,         \tag{3}
$$
where $r'$ ranges modulo $2^{v+1}$. Indeed in the square,
summing lifts forces agreement of intercepts modulo
$2^{v-u}$. At fixed grade q this is precisely agreement
of the first $v-u$ chronological bits by the parity bijection.
These common bits contribute a weight $2^{-(v-u)}$ per
prefix after the lift factor. Their phase cancels since
the two remaining grades agree, and the remaining
intercepts are multiplied by $2^{v-u}$. This gives (3).
Summing on q proves consistency. We may speak of events
at earlier precisions under $\nu_n$ without specifying
the unconstrained later digits.

## 2. Cost of a prescribed rational continuation

There are absolute constants $\eta,c>0$, with $\eta$
sufficiently small, such that the following holds. At
depth u take all rational numbers
$$
            r=b/3^d,\qquad b\text{ odd},\quad d\ge0,\quad
              |b|,3^d\le 2^{\eta u}.                             \tag{4}
$$
They have distinct residues modulo $2^{u+1}$ since after
a common denominator each nonzero difference has numerator
smaller in magnitude than $2^{u+1}$. The continuations
to depth $v\ge u$ are their residues modulo $2^{v+1}$.
For any subset E of the depth-u residues, let $E'$ consist
of the prescribed continuations of its members admitting
(4). For $R\ge2$, $1\le u\le R$ and $v\ge u$ arbitrary,
$$
 \boxed{\displaystyle
 \nu_v(E')\ll_B\sqrt{\frac{u\log(2R)}v}\,\nu_u(E)
             +\frac{R^{-B}+e^{-cu}}{\sqrt v}
                         \quad(B>0).}                            \tag{5}
$$
The value of R will generally be much smaller than n.
In particular a factor growing with v in the numerator
of the error would not suffice.

For the proof use the fixed character
$\chi_r(y,z)=e(ry/2-\{rz/2\}_3)$ of TERMINAL §2.
For a word of length v and intercept $C_w$, the exponential
defining S is precisely $\chi_r(C_w/2^v,C_w/2^v)$.
Uniformly in (4), truncating to the outermost u bits
(the last u chronological bits) gives
$$
 S_{v,\cdot}(r)=\pi_{v-u}*S_{u,\cdot}(r)+E_{v,u}(\cdot),\qquad
       \|E_{v,u}\|_1+\sqrt v\|E_{v,u}\|_\infty\ll e^{-c_0 u}       \tag{6}
$$
for absolute $c_0>0$ independent of small enough $\eta$.
To verify this, bound the real phase change by summing
the square roots of the omitted terms times $O(\sqrt{|r|})$.
The fair expectation of the bound for term $i+1$ in
outer-first order is
$O(2^{\eta u/2}\rho^i)$ for
$\rho=(1+\sqrt3)/(2\sqrt2)<1$ as in TERMINAL §2.
The trit error vanishes if the retained number of ones
is at least d. The exceptional probability is
$\ll e^{-c_1u}$ by the binomial tail for small $\eta$.
These estimates prove the sum norm bound. With any
prescribed total grade, an error bound using the first
i outer digits gains a factor $O((1+v-i)^{-1/2})$ by
the remaining binomial maximum. For terms with $i>v/2$
(including the trit error if $u>v/2$) absorb $\sqrt v$
into the exponential. This proves (6). The same estimates
hold if an arbitrary mark of modulus at most one multiplies
the character **difference** before averaging.

For $v<2u$ use (3) directly to prove (5). Otherwise by
Young's inequality the squared norm on the left of (6)
is at most a constant times
$$
       v^{-1/2}\left(\sum_j |S_{u,j}(r)|\right)^2
                              +v^{-1/2}e^{-2c_0u}.
$$
The last term sums to $O(v^{-1/2}e^{-cu})$ over (4) by
choosing $\eta$ sufficiently small. For the first term
restrict the j sum to $|j-u/2|\le C_B\sqrt{u\log(2R)}$
and use Cauchy–Schwarz. For the complement the sum over
all r of the squared tail sums is at most
$(u+1)\sum_{j\ {\rm outside}}\pi_u(j)\ll_B R^{-B}$
by (2) and $u\le R$. This proves (5).

## 3. Forcing long intervals of prescribed continuation

Fix $A\ge1$, $0<\delta<1/10$ and an even integer R sufficiently
large with $R\le n$. Suppose
$$
                   \sqrt n |S_{n,q}(r)|\ge R^{-A}.                \tag{7}
$$
There is an integer $J_{A,\delta}$ such that on the range of
depths from $\lceil R^{3\delta}\rceil$ to R, apart from
at most $O_{A,\delta}(R^\delta\log R)$ exceptional depths,
there are at most $J_{A,\delta}$ stretches of consecutive
depths, each with the following property. If its endpoints
are i and j, then r agrees modulo $2^{j+1}$ with an
odd-at-two rational $b/3^d$ of
$$
                         |b|,3^d\le 2^{C(i+1)}                   \tag{8}
$$
for an absolute C. A stretch consisting of a single depth
is harmless.

Here is the path argument. Condition on the prefix of
length $n-R$ in the word formula for S. Given its required
suffix grade k the prefix phase is fixed by the prefix
and k. Therefore
$$
          |S_{n,q}(r)|\le
              \sum_k \pi_{n-R}(q-k)|S_{R,k}(r)|.
$$
If $n\ge2R$ use the binomial maximum and at most $R+1$
terms. If $n<2R$ use the probability sum. In either case
(7) implies $|S_{R,k}(r)|\ge R^{-A-2}$ for some k and large R.
Hence $a_R(3^k r)\ge R^{-A-2}$ in SEPARATION.

Use the proof of SEPARATION §§1–4 at length R with a
long run defined by at least $\lceil R^\delta\rceil$
sites. We detail the changes to the constants. The
observation length there called R is now
$\lceil R^{\delta/4}\rceil$ and the count-exit test
uses $P=\lfloor\delta(\log_3 R)/16\rfloor$.
For count exits with residual at least half the long
threshold, $3^{2P+2}\ll R^{\delta/8}$ is below the
square-root scale of that residual. The atom bound,
seed domination and trit tests in §2 there thus save
a fixed power of R. For the side exit the small-residual
cost is $O(R^{-\delta/4})$, and the other case has
$\gg_\delta\log R$ white sites. The trial argument now
uses a sufficiently large fixed number of successes
depending on A and $\delta$. It yields a path with $O_A(\log R)$
white starts and $O_{A,\delta}(1)$ long runs.

For (8) one further detail is essential. The path can
be taken with **terminal grade exactly k**. In the proof
of SEPARATION (3), keep the indicator of grade k before
Cauchy–Schwarz. Since R is even, k is determined by the
pair totals. Thus the discounted mass on paths of this
grade alone is at least $|S_{R,k}(r)|^2$. The exceptional
discounted masses in the trial argument can still be
made smaller than this. On each long run the label
$K=3^{A_t+1}r_t$ of that proof is constant, and
$$
               r\equiv K3^{-k}\pmod {2^{R+1-2t}} .
$$
Take the rational $K3^{-k}$ at the **end** of this run,
with $i=R-2t$ remaining bits. Since $0\le k-A_t\le i$
and $|r_t|\le2^i$, it satisfies (8). Its congruence
holds up to the depth at the beginning of the run.
This gives the required stretches, filling intermediate
depths by reduction. White sites and the $O(\log R)$
short runs leave at most the claimed exceptional length.
Intersecting with the required range at the lower end
only relaxes (8).

## 4. The very last stretch

Suppose $n>R$ can be arbitrarily large and
$\sqrt n |S_{n,q}(r)|\ge c_* R^{-1/4}$, with $c_*>0$
fixed. Among the stretches in §3 consider their
intersections with $[R^{2/3},R]$. At least one such
intersection has endpoints i and j with $j/i$ exceeding
any prescribed fixed constant for R sufficiently large.
Indeed their number is bounded, the total uncovered
length is $o(R^{2/3})$ and the full ratio is $R^{1/3}$.
Take a sufficiently large fixed ratio and the rational
$r_0$ in (8). In particular it satisfies (4) at depth
$\lfloor j/3\rfloor$.

We claim that this agreement extends through **all n
digits and the sign bit**. Otherwise take the first
difference at $l=v_2(r-r_0)\le n$, so $l\ge j+1$.
Write $m=n-l$ and $z=(r-r_0)/2^l$ odd at two, taking
an odd integer representative for r. As in TERMINAL §3
the phase factors as
$$
      \chi_{r_0}(C_w/2^n,C_w/2^n)
                     e([z C_w]_{2^{m+1}}/2^{m+1}).
$$
Truncate the first character to the **last**
$u=\lfloor l/2\rfloor$ bits at cost
$O(e^{-c_0u}/\sqrt n)$ in the masked average, by (6) since $u\ge\lfloor j/3\rfloor$.
Read the first m and last l bits as separate words.
Given prefix grade b and total grade q the second factor
splits into the prefix character giving $M_{m,b}(z3^q)$
after averaging, times $(-1)^{C_{\rm suf}}$ on the suffix.
The latter is the sign of its first chronological parity.

For the suffix of length l with any prescribed grade,
the masked average of that sign times the truncated
character is $O(1/l)$. Indeed the first $l-u$ bits
contribute the signed grade law
$\frac12(\pi_{l-u-1}(j)-\pi_{l-u-1}(j-1))$, with supremum
$O(1/l)$ by the first-difference bound from SIGNED §7.
The remaining u bits have sum norm at most one.
By [TERMINAL (6)](TERMINAL.md), including the trivial
case $m=0$, it follows that
$$
    \sqrt n |S_{n,q}(r)|
        \ll \frac{\sqrt n}{l\sqrt{1+m}}+e^{-c_0u}
        \ll l^{-1/2}\ll R^{-1/3} .
$$
This contradicts the lower bound. The use of the suffix
sign is needed when m is small. The conclusion allows us
to replace the selected stretch by one going all the
way to n and discard subsequent stretches. On the
initial part retain all the preceding stretches.
If the selected stretch was clipped below at $R^{2/3}$,
use its original left endpoint, for which (8) still
holds with the same $r_0$.

## 5. Multiplication of the costs

We make precise how the bounds over a continuum of
amplitudes follow. Let
$0<\epsilon<1$, choose $A>2/\epsilon$, then take
$\delta>0$ sufficiently small in terms of $\epsilon$,
say $\delta=\epsilon/100$. Smaller positive $\epsilon$
also suffices for larger ones. If $a\le n^{-A/2}$, (1)
is immediate by total mass one. Otherwise choose
$$
          R=2\left\lfloor\frac{\min(n,a^{-4})}{2}\right\rfloor.
$$
We can assume R sufficiently large, since for bounded
R either n is bounded or a is bounded below. In the
latter case (2) of TERMINAL and its uniform absolute
sum bound give (1) by counting $O(\sqrt n)$ frequencies.

If $n\le a^{-4}$, (7) holds and we stop the required
agreement at R, which differs from n by at most one.
Otherwise $a\asymp R^{-1/4}$ and we apply §4 to extend
one stretch to n. We now have at most $J_{A,\delta}$
ordered stretches $[i,j]$, from $R^{3\delta}$ to R
or n as applicable, with the uncovered-length bound
in §3. All left endpoints are at most R. We can
choose a larger C in (8) if needed.

For each stretch choose u as the least power of two
at least $C(i+1)/\eta$ and v the greatest power of two
at most j. For an extended stretch in §4 instead use
$v=n$. Discard any stretch with $u\ge v$, retaining
the rest as the precision intervals $[u,v]$. If the
extended stretch is used, then $u\le R$ by the
sufficiently large ratio chosen in §4. Otherwise
$u<v\le R$ on every retained interval. The required
continuation on each of them is of type (4). The
product satisfies
$$
                      \prod_{[u,v]}\frac vu
                           \gg_{A,\delta} n/R^{3\delta}.          \tag{11}
$$
Indeed before rounding, the omitted gaps together lose
a bounded factor in the product of successive endpoint
ratios, since the total gap length including one-depth endpoint
rounding is $o(R^{3\delta})$ and the smallest endpoint
is at least $R^{3\delta}$. Each rounding or discarded
stretch costs at most a fixed further factor. There
are only boundedly many. The number of possible lists
of rounded endpoints is at most $(1+\log(2R))^{O_{A,\delta}(1)}$
up to a fixed factor, including the optional endpoint n.

For each fixed list apply (5) consecutively. Between
these intervals all continuations are allowed for free
by (3). Equivalently, on multiplying the mass by the
square root of the current depth, each prescribed interval
costs a factor $O_B(\sqrt{\log(2R)})$ plus an additive
$O_B(R^{-B}+\exp(-cu))$ in the resulting bound.
Each unrestricted interval costs the square root of
the ratio of depths. By (11) all unrestricted factors
together, starting at depth one and ending at n, have
product $O_{A,\delta}(R^{3\delta/2})$. This holds as well
for any sublist of those factors since they are at least
one. Thus after summing over all endpoint lists, the mass
under $\nu_n$ of r admitting any grade in question is
$$
                \ll_{A,\delta} n^{-1/2}R^{3\delta/2}
                              (1+\log(2R))^{O_{A,\delta}(1)} .
$$
All additive errors are covered, even with $B=1$.
Since $R\le a^{-4}$ this gives (1) on decreasing
$\delta$ as chosen above. Indeed the change of variables
$h=3^q r$ is bijective at each q, so the sum in (1)
is at most this mass.
