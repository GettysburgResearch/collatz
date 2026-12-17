# Short additive recurrences and time spent in a multiplicative interval

**Proposed written proof, elementary.** Let $x_0,\ldots,x_N$ be
distinct positive odd integers satisfying
$$
              2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1.
$$
Put $A_i=\sum_{j<i}a_j$, $U_i=2^{A_i}$,
$V_i=2^{A_i}x_i$ and $\gamma=\log_2 3$. For each fixed
$1<C<\sqrt8$, we prove
$$
  \boxed{\qquad Y\le x_i\le CY\ \ (0\le i\le N)
             \ \Longrightarrow\ N\ll_C\sqrt Y\log^2(2Y).\qquad} \tag{1}
$$
Here $Y\ge1$. For instance, on an escaping orbit every contiguous
visit to $[Y,2.8Y]$ obeys this length bound. **No upper bound on
the number of returns is proved.** This distinction matters when
passing to first arrivals or critical-date statistics.

The bridge to arithmetic dependence is a forced, exact, shared
linear recurrence of $U_i,V_i$. Once a segment is long enough, the
recurrence would extend it in both directions with rational growth
per period. The powers of two and the inhomogeneous term of the
Collatz recurrence then bound the number of distinct observed odd
states. The argument uses the normalization of [Two octaves](TWO_OCTAVES.md)
and the sum comparison of [Rank sums](RANK_SUMS.md), without a
cyclic closing assumption or an irrationality measure.

## 1. A collision forces a recurrence

Fix $0<\sigma<1/2$ with $C<2^{1+\sigma}$. We can assume
$$
                         C\exp(N/(3Y))<2^{1+\sigma},               \tag{2}
$$
by first truncating at $\lfloor cY\rfloor$ steps for a sufficiently
small fixed $c>0$. The bound on the truncated segment rules out
truncation for all sufficiently large Y, and bounded Y follows by
counting integers.

Define $w_i=3^i x_0/U_i$ and $Y_*=Y\exp(-N/(3Y))$. The product
formula
$$
     x_i/w_i=\prod_{j<i}(1+1/(3x_j))
$$
gives $Y_*\le w_i\le CY$. Choose $d_i\in\{0,1\}$ so that
$2Y_*\le2^{d_i}w_i<4Y_*$, and put
$$
 z_i=2^{d_i}x_i,\quad r_i=2^{d_i},\quad
 \theta_i=\log_2\frac{2^{d_i}w_i}{2Y_*},\qquad
 s_i=\lfloor\theta_i+\gamma\rfloor .
$$
Then $\theta_{i+1}=\{\theta_i+\gamma\}$,
$s_i=a_i+d_i-d_{i+1}\in\{1,2\}$ and
$2^{s_i}z_{i+1}=3z_i+r_i$. Also $r_i=2$ for $\theta_i>\sigma$
by (2).

Use shifts $1\le l\le m$, with $m<N$, and write
$q_l=\lceil l\gamma\rceil$, $\eta_l=q_l-l\gamma$.
For shifts with $0<\eta_l<1-\sigma$ put
$$
   K_i(l)=2^{-\mathbf1_{\theta_i<\eta_l}}z_{i+l},\qquad
   R_i(l)=2^{-\mathbf1_{\theta_i<\eta_l}}r_{i+l}
                       \qquad(0\le i\le N-m).
$$
If $\theta_i<\eta_l$ then
$\theta_{i+l}=1+\theta_i-\eta_l>\sigma$, so the halved lift
is integral and $R_i(l)=1$. In every case $R_i(l)\in\{1,2\}$,
and the mark equals two when $\theta_i>\eta_l+\sigma$.
The phase identity yields
$$
 K_i(l)=2^{d_i-A_i}2^{-q_l} V_{i+l},\qquad
 R_i(l)=2^{d_i-A_i}2^{-q_l} U_{i+l}.                              \tag{3}
$$
Indeed subtracting the expressions for $\theta_{i+l}$ and
$\theta_i$ gives
$d_{i+l}-d_i+l\gamma-A_{i+l}+A_i
 =l\gamma-q_l+\mathbf1_{\theta_i<\eta_l}$. Hence
$$
              2^{s_i}K_{i+1}(l)=3K_i(l)+R_i(l).                 \tag{4}
$$

Take one early shift with $0<\eta_l<1/2-\sigma$ and three
**distinct** late shifts with $1/2<\eta_l<1-\sigma$, considered
as an unordered triple. Each interval contains $\gg_\sigma m$
shifts for sufficiently large m. This follows even from bounded
gaps of visits of an irrational rotation to a fixed open arc, by
density and compactness. There are $\gg_\sigma m^4$ choices.
At $i=0$ their four-term sums of $K_0$ are positive integers
at most $8CY$. With $m=\lceil K Y^{1/4}\rceil$ for a large enough
constant $K=K(C,\sigma)$, two choices give the same sum. If $m\ge N$
the desired bound is immediate.

Let $c_l\in\{-1,0,1\}$ be their difference of multiplicities.
It is nonzero since the two shift ranges are disjoint. At every
date $i$,
$$
               \left|\sum_l c_l R_i(l)\right|<2^{s_i}.
$$
Below phase $1/2$ all late marks are one. At or above this phase
all early marks are two and $s_i=2$. By (4) and integrality, a
zero $\sum_l c_lK_i(l)$ propagates to the next date, and the sum
of marks must also vanish. Thus
$$
 \sum_l c_l 2^{-q_l}V_{i+l}=0\quad(0\le i\le N-m),\qquad
 \sum_l c_l 2^{-q_l}U_{i+l}=0\quad(0\le i<N-m).                   \tag{5}
$$
For the smallest shift $l_0$ with $c_{l_0}\ne0$, let
$$
           f(T)=\sum_l c_l 2^{-q_l}T^{l-l_0},\qquad d=\deg f.
$$
The sum uses only nonzero terms. Its degree is at most m, both
end coefficients are nonzero, and $f(3)\ne0$ by reduction modulo
three of the constant term. Distinct late shifts ensure that this
coefficient has numerator $1$ or $-1$.

## 2. Two quadratic identities extend the clock

Write $S$ for the forward shift on sequences. By (5) we can
restrict to a common subsegment of length $L=N-m$ **entries**
starting at $l_0$, reindexing it from zero. There $f(S)$ annihilates
both sequences on every fully contained window, and
$$
                       V_{i+1}=3V_i+U_i.                          \tag{6}
$$
Both sequences admit a unique extension to all integer indices
satisfying this recurrence $f(S)=0$, using its nonzero end
coefficients. We may assume $L$ is much larger than $d+1$.
The sequence of errors in (6) is annihilated by $f(S)$ and
vanishes on at least d consecutive entries, so (6) holds
everywhere on the extension.

Choose fixed coprime positive integers $t,t'$ such that both
$\{t\gamma\}$ and $\{t'\gamma\}$ are in $(\sigma,1-\sigma)$.
First choose t by density, then $t'$ in the progression
$1\bmod t$ by the same argument. For $h=t,t'$ and $k=\lfloor
h\gamma\rfloor$, (2) implies
$$
     \frac{U_{i+h}}{U_i}\in\{2^k,2^{k+1}\}
$$
where both entries are observed. Indeed
$|\log_2(U_{i+h}/U_i)-h\gamma|=|\log_2(w_i/w_{i+h})|<1+\sigma$.
Consequently
$$
            (U_{i+h}-2^kU_i)(U_{i+h}-2^{k+1}U_i)=0.              \tag{7}
$$

The left side is a quadratic expression in the d consecutive
coordinates of the state of the recurrence $f$. The
$d(d+1)/2$ products of pairs of coordinates evolve by a fixed
invertible linear map, the symmetric square of the recurrence
transition. By Cayley–Hamilton any one linear combination,
including (7), is annihilated by a polynomial of that degree with
nonzero constant term. If
$$
                         L\ge d(d+1)/2+\max(t,t'),
$$
both identities extend to all integer indices. Otherwise (1)
already follows.

Positivity of $U_i$ on the initial t entries now propagates
in both directions by (7). As $\gcd(t,t')=1$, a fixed Bézout
combination of the two lags shows that $U_{i+1}/U_i$ everywhere
belongs to a **finite** set of integer powers of two. The
normalized state
$$
                    (U_i,\ldots,U_{i+d-1})/U_i
$$
has finitely many possibilities. Its next and previous states are
uniquely determined by the invertible projective recurrence.
Therefore it is periodic, giving some $P>0$ and integer A with
$$
                    U_{i+P}=2^A U_i \quad\text{for all i}.
$$
The multiplier is independent of i by periodicity of the ratios.
By (6), $V_{i+P}-2^A V_i$ is a multiple of $3^i$. It is also
annihilated by $f(S)$, so $f(3)\ne0$ gives
$V_{i+P}=2^A V_i$.

The period P itself may be large. The next step depends only on
d, and does not require the observed segment to cover one period.

## 3. A bound on the frequencies of the extension

Write $A/P=a/b$ in lowest terms with $b>0$, $R=2^{a/b}$.
Then $R\ne3$. Expand the periodic sequences
$$
      u_i=R^{-i}U_i=\sum_{\zeta} c_\zeta\zeta^i,\qquad
      v_i=R^{-i}V_i=\sum_{\zeta}
                     \frac{c_\zeta}{R\zeta-3}\zeta^i             \tag{8}
$$
over $P$th roots of unity, using (6) for the second equality.
Include just the frequencies with $c_\zeta\ne0$.
By positivity $c_1>0$ and $|c_\zeta|\le c_1$. Every $R\zeta$
in the support is a root of f. In particular $b\le d$ because
the absolute norm of R is rational and equals
$2^{a[\mathbb Q(R):\mathbb Q]/b}$.

We claim
$$
              \sum_{\zeta\ne1}\frac1{|1-\zeta|}
                         \ll d\log^2(2d).                        \tag{9}
$$
For a frequency $\zeta$ let $m$ be the order of $\zeta^b$.
We have $\mathbb Q(\zeta^b)\subseteq\mathbb Q(R\zeta)$ by
taking bth powers. Also
$$
               [\mathbb Q(R\zeta):\mathbb Q]
                        \ge \tfrac12 b\,\varphi(m).              \tag{10}
$$
To verify the relative degree bound, enlarge the base
$\mathbb Q(\zeta^b)$ to a cyclotomic field E containing
$\zeta$ and all bth roots of unity. Over E the degree of
$R\zeta$ equals that of R, say e. The conjugates of R over E
are R times bth roots of unity. Their product gives $R^e\in E$.
Since E is abelian over the rationals, every conjugate of the
real element $R^e$ is real, by commuting its automorphism with
complex conjugation. There are at most two real bth roots of
$2^{ae}$. Applying the rational norm to $R^e$ gives
$b\mid e[\mathbb Q(R^e):\mathbb Q]$, proving $e\ge b/2$.
Enlarging the base cannot increase the degree, which proves (10).

Distinct orders m require distinct irreducible factors of f,
since the order of $(R\zeta)^b/2^a$ is preserved by conjugacy.
Consequently $\sum_m\varphi(m)\le2d/b$ over represented orders.
For each m all its frequencies are $bm$th roots, contributing
$O(bm\log(2bm))$ to (9) by the harmonic sum. The elementary
inequality
$$
      m/\varphi(m)=\prod_{p\mid m}p/(p-1)
                   \le1+\#\{p:p\mid m\}\le 1+\log_2 m
$$
uses that the jth distinct prime is at least $j+1$.
Thus $m\ll\varphi(m)\log(2d)$ for all represented orders
(first $m\ll d^2$). Summing proves (9).

## 4. Counting odd parts on the extended word

Put $D=d\log^2(2d)$. A geometric sum in (8) and (9) show that
the average of $u_i$ on **any** interval of J consecutive integers
is
$$
                          c_1(1+O(D/J)).
$$
Since $3|1-\zeta|\le2|R\zeta-3|$, (8) also gives
$$
                 |v_i-c_1/(R-3)|\ll c_1 D\quad\text{for all i}. \tag{11}
$$
Assume $L$ exceeds a large absolute multiple of D, as otherwise
we are done. On the observed segment $u_i$ is within a fixed
factor of $H(3/R)^i$ for some $H>0$, by the definition of
$w_i$ and (2), allowing for the reindexing. Take the first and
last $\lfloor L/4\rfloor$ entries. Their averages are comparable
to $c_1$, and the corresponding averages of this geometric
progression differ by the factor $(3/R)^{L-\lfloor L/4\rfloor}$.
This factor is bounded above and below. It follows that
$u_i\asymp c_1$ throughout the observed segment.

On indices in one residue class modulo b the ratios of the
$u_i$ are integer powers of two. Hence all observed values
$v_i=u_i x_i$ in the class lie on the lattice generated by its
smallest observed $u_i$, of spacing $\gg c_1$. They are distinct,
since equal values would give a power of two as the ratio of two
distinct odd integers. By (11) there are $O(D)$ entries in that
class. Summing over $b\le d$ yields
$$
                    L\ll d^2\log^2(2d).
$$
This also covers the shorter cases with a constant depending
on the two fixed lags. With $d\le m=O_C(Y^{1/4})$ it proves (1).

## Sources and limits

The earlier [rank lift for cycles][rank] uses an order argument
on a rank permutation. The present finite argument needs no
permutation. The arithmetic dependence (5) is obtained from
a long uninterrupted stay, not from an arbitrary non-descent.
The frequency argument does not assert that the actual Collatz
map would realize the entire two-sided extension.

The [checker](check_residence.py) tests the finite shift
identities, the quadratic lag criterion, and the spectral and
lattice calculations on explicit periodic clocks. These checks
do not prove the estimates in the manuscript.

[rank]: https://rstation.ai/problems/collatz/papers/259/v1
