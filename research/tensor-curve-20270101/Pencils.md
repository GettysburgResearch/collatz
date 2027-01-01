# Many shared prime factors force a line, with a power bound

**Explore · PROPOSED, unconditional.** This is a quantitative replacement
for [Overlap O1](Overlap.md) on the raw positive odd states. The
interpolation in that note is still useful. The new step avoids counting
branch words or waiting for a fixed algebraic curve to occur again.
We will get many rational points on **one** curve, with exact
denominators at three. On a short interval of dates, differences
between these points have simultaneous constraints over the rationals
and at three. These force collinearity.

## 1. Statement

Let $x_i,y_i$ be two lists of $N$ positive odd states satisfying
$$
      2^{a_i}x_{i+1}=3x_i+1,\qquad
      2^{b_i}y_{i+1}=3y_i+1,\qquad
      \sum_{i<N-1}(a_i+b_i)\le C N,\qquad C\ge 1
$$
with indices starting at zero and positive gaps. Assume the states
are units at three, dropping the initial entry if needed. Put
$$
 H_*=\min_i\{\log x_i,\log y_i\},\qquad
 J_i=\sum_p\log p\min\left(\frac{v_p(x_i)}{\log x_i},
                          \frac{v_p(y_i)}{\log y_i}\right).
$$
Logs are natural except where indicated. For a reduced positive
rational $q=u/v$, let $h(q)=\log\max(u,v)$.

**P1.** For $0<\delta,\rho\le1$ and an absolute constant $K$,
$$
 \min(N,H_*)\ge K C^2\delta^{-16}\rho^{-2}
 \quad\Longrightarrow\quad
 \#\{i:J_i\ge\delta,\ h(y_i/x_i)> 100 C/\rho\}<\rho N .          \tag{1}
$$
Thus a power saving in the proportion is possible even with a
shrinking overlap threshold. There is no dependence on the larger
of the two log heights. The large absolute constants in the proof
are not intended for numerical use.

## 2. A window with three prescribed lengths

Suppose there are at least $\rho N$ offending dates. Define
$$
 D=\lceil512/\delta\rceil,\quad r=\lfloor D^2/4\rfloor,\quad
 d=10D^2,\qquad m=\lceil10^8 C d^6/\rho\rceil.
$$
Order the offending dates. There is an offending date with at
least $m$ of them counting itself and future dates, and such that
the sum of both clocks through the arrival at the $j$th of these
is at most $16 C j/\rho$ for each of $j=2,r,m$. Indeed omit
the final $m-1$ starts, then use the sum bound $j C N$ for
each $j$ by counting each gap at most $j$ times. These omissions
cost less than $\rho N$ in total by (1)'s hypothesis.

Use this start as date zero, and interchange the arms so $X=x_0\le
Y=y_0$. Put $H=\log X$, $L=\log Y$, $k=\lfloor L/H\rfloor$.
Write the two branches at offset $t$ as
$$
      2^{A_t} x_t=3^t X+C_t,\qquad
      2^{B_t} y_t=3^t Y+E_t,\qquad
      C_t=\sum_{0\le j<t}3^{t-1-j}2^{A_j}
$$
and likewise for $E_t$ with $B_j$. Here $A,B$ are the cumulative
gaps from the new origin. The centers are
$$
                  Z_t=(-C_t/3^t,-E_t/3^t).
$$
Their coordinates decrease strictly with $t$ and have exact
denominator $3^t$ for $t>0$. Write $W=16 C r/\rho$,
$W'=16 C m/\rho$. Thus $W\ll C D^2/\rho$ and
$W'\ll C^2D^{12}/\rho^2$. All displacement in log heights up
to the $r$th and $m$th selected dates is $O(W)$ and $O(W')$
respectively. The hypothesis permits $H$ to exceed
$D^4 W+D^3 W'$ by any required fixed constant factor.

## 3. The initial equation

Apply the following version of [Overlap §§3–5](Overlap.md) to
the first $r$ selected dates. We track the degree and height
dependence. Write $f_t=3^t U+C_t$, $g_t=3^t V+E_t$.
There is a nonzero integral polynomial $P$ of bidegree at most
$(kD,D)$ with
$$
       P\in(f_t^k,g_t)\quad\text{over }\mathbb Z[1/6]
       \qquad\text{and}\qquad \log\|P\|_\infty\ll k D W,          \tag{2}
$$
where the norm denotes maximum absolute coefficient. Indeed substitute
$U=(z-C_t)/3^t,\ V=-E_t/3^t$ and set the first $k$ Taylor
coefficients to zero. Clearing denominators gives at most $kr$
integer equations with entry logs $O(kDW)$ in more than $4kr$
unknowns. The common bound here follows by binomial expansion.
Two points of the integer coefficient box of side
$\lceil\exp(c k D W)\rceil$ have the same image for sufficiently
large absolute $c$, by bounding each output by the box bound
times the largest entry and number of unknowns. Subtract. The
Taylor conditions give membership over the indicated ring.

For $0\le j\le\lfloor k/2\rfloor$ the integer
$P_j(X,Y)=(\partial_U^j P)(X,Y)/j!$ is a multiple of
$q_t=\gcd(x_t^{\lceil k/2\rceil},y_t)$ at each selection. This
uses the units at two and three and expansion of (2) at $U+z$.
The overlap condition gives
$$
     \log q_t\ge\delta\min(\lceil k/2\rceil\log x_t,\log y_t)
                      \ge\delta L/8 .
$$
For two such dates, the common factor of the corresponding $x_t$
divides the offset of the intervening word, of log size $O(W)$.
Consequently the lcm of all $q_t$ has log at least
$r\delta L/8-O(r^2 k W)$ by subtracting the pairwise log gcds.
A nonzero $P_j(X,Y)$ has log magnitude at most
$2D L+O(k D W)$. Since $r\delta/8> 10D$ and $L\ge kH$,
all these derivatives vanish.

If $k>4(D+1)$, $P(U,Y)$ is nonzero by the integer root bound
on a nonzero coefficient polynomial in $V$ and $L\gg kDW$,
with the implied factor sufficiently large. Take a basis from
the coefficient polynomials of the powers of $V$, as polynomials
in $U$, and form their Wronskian of size at most $D+1$. It is
a nonzero integer polynomial, by passing to a basis with distinct
degrees and taking the leading term. By (2) and determinant
expansion its log coefficient bound is
$$
        O(k D^2 W + D^2\log(kD))=O(kD^2 W).
$$
Replacing a suitable column by $P(U,Y)$ preserves this determinant
up to a nonzero scalar. The vanishing just proved gives a root at
$X$ of multiplicity at least $k/4$ in the original Wronskian.
Its lowest nonzero coefficient must be divisible by
$X^{\lceil k/4\rceil}$ by monic division, a contradiction.

We thus have $k\le4(D+1)$. Factor $P$ over the rationals and
take a primitive irreducible factor $Q$ with $Q(X,Y)=0$. It has
total degree at most $d$ and
$$
                  \log\|Q\|_\infty\ll D^2 W+d^2 .                \tag{3}
$$
For example substitute $(U,V)=(z,z^{d+1})$, preserving the
coefficients without collisions. The univariate Mahler measure
of the factor is bounded by that of the product, since the other
integer factors have measure at least one. This product measure
is bounded by the coefficient sum by the circle average formula.
Expanding the roots of the factor bounds its coefficients by its
measure times two to its degree, which is $O(d^2)$ in the exponent.

## 4. Many centers on that same curve

For **all** $m$ selected dates we have $Q(Z_t)=0$. Indeed
$\gcd(x_t,y_t)$ has log at least $\delta H/2$.
The integer $3^{td}Q(Z_t)$ is divisible by this gcd by
$Q(X,Y)=0$ and the affine formulas. Its log magnitude if nonzero
is $O(D^2 W+d^2+dW')$, too small. This is why the cost of
interpolating all $m$ points at once is unnecessary.

Decompose $Q=\sum_{j=0}^d Q_j$ into homogeneous parts. For each
nonzero part let $v_j$ be the smallest 3-valuation of its
coefficients. At date $t$ its valuation on $Z_t$ is at least
$v_j-jt$. Set $R=\lfloor m/(100d^2)\rfloor$. Discard selected
dates where two of the distinct affine functions $v_j-jt$
are within $R$ of one another. This costs at most
$\binom{d+1}2(2R+1)$ dates, by nonzero integral slopes of their
differences. Also discard zero. More than $m/2$ dates remain.

For the unique minimizing $j$ at any remaining date we have
$$
       3^{-v_j}Q_j(1,E_t/C_t)\equiv0\pmod {3^R}                  \tag{4}
$$
in the 3-adic integers, since $C_t$ is a unit and the other
parts have strictly larger valuation by at least $R$.
In particular $j>0$. The polynomial in (4) has at least one
unit coefficient. Its solutions occupy at most $d$ classes
modulo $3^s$, $s=\lfloor R/(2d)\rfloor$. Otherwise interpolate
at $d+1$ solutions from different classes. Every Lagrange
denominator has valuation at most $d(s-1)<R$, so all coefficients
would be divisible by three.

Group the remaining dates by $j$, this residue class and the
integer part of $(A_t+B_t)/w$ with $w=\lfloor s/20\rfloor$.
There are at most $d^2(1+W'/w)$ groups. Since
$w\ge m/(10000d^3)$ with the chosen parameters, some group
has at least $d+1$ dates.

For two dates $t<u$ in this group the slope of $Z_u-Z_t$ is
$$
       \frac{E_u-3^{u-t}E_t}{C_u-3^{u-t}C_t}
           = 2^{B_t-A_t}\frac{E_{t,u}}{C_{t,u}},
$$
using the positive offsets on that subword on the right.
The denominator on the left is a unit at three, so the slope
has the common residue in (4) modulo $3^s$ (the class of
$E_t/C_t$). Divide every slope in the group by $2^{B_v-A_v}$
with $v$ its earliest date. The resulting rationals still agree
modulo $3^s$. Their numerators and denominators are at most
$2^w 6^w$, since all clock increments and lengths are bounded
by $w$ and each subword offset is at most $3^w2^w$.
Thus a difference after cross multiplication has absolute value
at most $2\cdot12^{2w}<3^s$ and vanishes. The $d+1$ centers
lie on one rational line. Restriction of $Q$ to it is zero
identically by degree, so irreducibility makes $Q$ that line.

The center at zero belongs to the line. Hence $Y/X=E_t/C_t$ at
the second selected date, where $A_t+B_t\le32 C/\rho$. Its log
height is at most $32(\log6)C/\rho<100 C/\rho$, contradicting
the choice of the offending start. This proves (1).

The selection, congruence and slope checks are illustrated in
[check_pencils.py](check_pencils.py). The estimate does not
exclude genuinely proportional pairs. Those are treated as
equivalence classes in [Forecast](Forecast.md).
