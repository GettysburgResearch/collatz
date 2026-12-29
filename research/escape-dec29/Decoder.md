# Recovering the full source weighting at one fixed odd target

**Explore · PROPOSED written proof.** This continues [Period](Period.md)
using its notation and elementary formulas (1), (4), (6)–(8).
In particular the positive shortcut halves evens and sends odd $x$
to $(3x+1)/2$, and $S$ takes the odd part of $3x+1$ at an odd $x$.
All counts use ordinary positive integers. The result concerns a
single target and many lengths. It gives no lower bound on the number
of hits in a short window.

## 1. Two conclusions

Fix $d\ge1$ and any odd $y>0$ prime to three. For **any rational weight table**
$w:\mathbb Z/3^r\mathbb Z\to\mathbb Q$, let
$$
 b(n)=\sum_{S^d x=y,\ B_d(x)=n}w(x)
        =\sum_{a\bmod3^r} w(a)c_d^{r,a}(n,y).
$$
Here $x$ runs through odd starts, $B_d$ is the total division count,
and the coefficients $c$ count starts in a given source class.
Write $q_j=2\cdot3^{j-1}$ for $j\ge1$.

* **Exact period, even with signed cancellation.** Suppose $r>0$
  is the *least* source depth on which $w$ is defined. The function
  $\sum b(n)z^n$ has poles at **every** primitive root of order
  $3^{d+r-1}$ and every primitive root of twice that order. In
  particular, the periodic term of $b(n)$ for $n\ge1$ has least
  period $q_{d+r}$. For a constant nonzero weight use Period with
  $r=0$. This removes the restriction on the number of included
  classes in §1 of Period, provided the true depth is used.
* **Recovery modulo three.** Allow $r\ge0$ arbitrary and put
  $J=q_{d+r}+d-1$. The count matrix with $3^r$ columns indexed by
  $a$ and rows from **any $J$ consecutive positive lengths** has
  full column rank over $\mathbb F_3$. Hence that block determines
  all rational weights. More precisely
  $$
      \min_{n\ \text{in the block}}v_3(b(n))=\min_a v_3(w(a)),
                                                                  \tag{1}
  $$
  with $v_3(0)=+\infty$. Indeed, after scaling nonzero tables to
  minimum valuation zero, full rank makes at least one output a unit.

For example at $d=3$ and $r=2$ one may use any 164 consecutive
positive lengths, at the *same* odd unit target, to distinguish all
nine source weights even modulo three. The bounds on block length
here are sufficient, with no claim of optimality.

## 2. The local calculation that gives both conclusions

Assume $r\ge1$. Abbreviate
$$
 s=d-1,\qquad D=3^s,\qquad M=3^{r+s},\qquad E=2M/3=D q_r.
$$
Let $\zeta$ be a primitive $M$th root, $\pi=\zeta-1$ and $v$ the
valuation on $\mathbb Q_3(\zeta)$ normalized by $v(\pi)=1$.
Thus $v(3)=E$, by the Eisenstein polynomial
$\Phi_M(1+X)$, which reduces to $X^E$ modulo 3 and has constant
coefficient 3. Abbreviate the integer numerator in Period (1)
by $P_a(z)$. Let $\Delta$ be forward difference in $a$.

For $\epsilon=\pm1$ and $0\le k<q_r$ we claim
$$
 \boxed{\displaystyle
    v\left(\left.\Delta^k P_a(\epsilon\zeta)\right|_{a=0}\right)
                =D k+\epsilon s\,\mathbf1_{k\ {\rm odd}}.}       \tag{2}
$$
In particular all these numbers are distinct and in $[0,E)$ since
$D>s$. They are also the multiplicities at $z=\epsilon$ of the
corresponding difference polynomials modulo three. Indeed the first
term of the expansion at $\epsilon$ with coefficient prime to three
determines the valuation if its degree is below $E$. Otherwise the
valuation would be at least $E$.

### Consequences of (2)

At fixed $r$, subtract from $w$ a table constant on each triple of
lifts of a residue modulo $3^{r-1}$, using the last value in each
triple. The remainder is supported on $0\le a<q_r$. The subtracted
part has normalized numerator divisible by
$$
             D_{r+d}(z)=1+z^{q_{r+d-1}}+z^{2q_{r+d-1}}.
$$
This follows by using the lower-depth denominator of Period.
At $\epsilon\zeta$ this factor vanishes. Modulo three its multiplicity
at $\epsilon$ is $E$.

By an integral triangular change of basis with diagonal one, the
remaining linear combination of $P_a$ is a linear combination of
$\Delta^k P_0$ for $0\le k<q_r$. Over the rationals, a nonzero
combination cannot vanish at $\epsilon\zeta$. The nonzero terms have
valuations distinct modulo $E$ by (2), so the minimum is unique.
Conjugacy gives the assertion for every primitive root in §1.

Over $\mathbb F_3$, the distinct multiplicities below $E$ imply
that a vanishing numerator must have zero remainder table.
The lower-depth numerator must then vanish as well, since
$D_{r+d}$ is a nonzero polynomial modulo three. Induct down to
$r=0$, where the numerator takes value 1 at 1 by Period.
This proves injectivity on polynomials. Their degree is at most
$J$, the constant coefficient is zero, and the common denominator
has constant coefficient one. Thus lengths 1 through $J$ already
give full rank. The recurrence after degree $J$ can be reversed
because the leading coefficient of the denominator is a sign.
This proves the assertion about every block.

## 3. A finite sum at the highest roots

Write $\psi(u)=2\log(u)/\log4$ on $1+3\mathbb Z_3$ with the
3-adic logarithm. For a unit $u$, extend by $\psi(-u)=\psi(u)$.
This is additive under multiplication, $\psi(2)=1$, and
$\psi(1+3v)\equiv2v\bmod3$. These facts follow from the convergent
logarithm series, $v_3(\log4)=1$, and the formal logarithm identity
for products. Read powers of $\zeta$ with 3-adic exponent by reducing
the exponent modulo $M$. Then
$$
 \chi_\epsilon(u)= \operatorname{sgn}_3(u)^{(1-\epsilon)/2}
                                  \zeta^{\psi(u)}
$$
is the character of units modulo $3^{r+d}$ with
$\chi_\epsilon(2)=\epsilon\zeta$.
Here $\operatorname{sgn}_3(u)$ is the sign congruent to $u$ modulo
three. The character is well defined since $v_3(\log u)\ge r+d$
for $u\equiv1\bmod3^{r+d}$.

Index the $d$ inverse gaps from the **source** side, so $g_d$
is the one immediately before $y$. Each $g_j$ has period
$q_{r+j}$ for admissibility by (4) of Period. One can also check
this by applying $g_d$ first and retaining only $r+d-1$ trits of
the predecessor. Sum each geometric series of lifts, using
representatives $1\le g_j\le q_{r+j}$. For $1\le j\le s$ write
$$
 g_j=1+b_j+2 t_j,\qquad b_j\in\{0,1\},\quad 0\le t_j<3^{r+j-1}.
$$
Define
$$
 G=\sum_{j=1}^s g_j,\qquad
 Y=\sum_{i=1}^s 3^{i-1}2^{-(g_s+\cdots+g_{s+1-i})},\qquad
 \sigma=(-1)^G.
$$
The required $g_d$ is the unique representative satisfying
$$
        2^{g_d}y\equiv1+3Y+3^{s+1}2^{-G}a\pmod{3^{r+d}}.
$$
This uses that 2 generates the units. Thus at $z=\epsilon\zeta$
we have
$$
 \begin{aligned}
 P_a(z)&=\chi_\epsilon(y)^{-1}
      \frac{(1-z)^s}{\prod_{j=1}^s(1-z^{q_{r+j}})} C_\epsilon(a),\\
 C_\epsilon(a)&=\sum_{\mathbf b,\mathbf t}\epsilon^G\zeta^F,\qquad
 F=G+\psi(1+3Y+3^{s+1}2^{-G}a).
 \end{aligned}                                                    \tag{3}
$$
Put
$$
       L=\sum_{j=1}^s(3^{r+j-1}-1),\qquad
       L+s=(M-3^r)/2 < E .
$$
The denominator product in (3) has valuation $L+s$, by
$v(\zeta^{3^a}-1)=3^a$ for $a<r+s$. This last identity follows by
binomial expansion, or by the same cyclotomic polynomial at the
lower order. In general $v(\zeta^c-1)\ge3^{v_3(c)}$ for $c\ne0$.
It will suffice to prove
$$
 v(\Delta^k C_\epsilon(0))=Dk+L+
                  s\,\mathbf1_{\epsilon(-1)^k=-1}.               \tag{4}
$$

## 4. Keeping track of finite differences

We give details of the divisibility behind (4). Use the binomial
basis on the finite boxes in $a,\mathbf t,\mathbf b$ that occur,
so a coefficient of a function is its iterated forward difference
at zero. A binomial monomial is a product of factors
$\binom{x_i}{\nu_i}$. The following rules will be used.

* An integer-valued rational polynomial of total degree less than
  $L$ in the $t_j$, summed over the indicated box in $\mathbf t$,
  gives a multiple of three. Expand in the binomial basis and use
  $$
       \sum_{t=0}^{3^u-1}\binom tj=\binom{3^u}{j+1}.
  $$
  The result for one variable is zero modulo three unless
  $j=3^u-1$, when it is one. With sign $\sigma$ in the sum over
  $\mathbf b$, a polynomial missing any one bit cancels exactly.
* For a coefficient $c\in\mathbb Z_3$ times a binomial monomial
  $P$, the factor $\zeta^{cP}$ is
  $\sum_{m\ge0}(\zeta^c-1)^m\binom Pm$ on the box. The sum is
  finite there. Its $m$th multiplier has valuation at least
  $m\,3^{v_3(c)}$ if $c\ne0$, and the integer-valued polynomial
  has degree at most $m$ times that of $P$ in each variable.
  Thus lower bounds on valuations can be added across products
  while retaining upper bounds on polynomial degrees.

Let $F_0=G+\psi(1+3Y)$ and split
$$
                      F=F_0+2D\sigma a+R.
$$
Two coefficient estimates will be useful.

**First estimate.** In $F_0$, any binomial term of positive total
degree $e$ in $(\mathbf t,\mathbf b)$ has coefficient $c$ with
$3^{v_3(c)}\ge e$, strictly for $e\ge2$. The linear coefficients
modulo three are 2 for each $t_j$, 1 for each $b_j$ except the
last $b_s$ where it is 2 when $s\ge1$.

Indeed expand
$$
       \psi(1+3Y)=\frac{2}{\log4}
                       \sum_{m\ge1}(-1)^{m+1}3^m Y^m/m .
$$
The scalar coefficients are 3-integral and tend to zero 3-adically.
In $Y^m$ the dependence of any product term on $t_j$ is through
$4^{-c_j t_j}$ with $c_j\ge0$. Each difference in that variable
supplies a factor divisible by three. Dependence on a bit $b_j$
requires a factor from $Y$ already carrying $3^{s-j}$.
Hence for difference orders $\mathbf u$ in the $t$ variables and
a subset $I$ of the bits, the coefficient from the logarithm has
valuation at least
$$
          |\mathbf u|+\max(\{s-j:j\in I\}\cup\{0\}).
$$
For $e=|\mathbf u|+|I|\ge2$ this is at least $e-1$, with
$3^{e-1}>e$. The linear coefficients follow by reducing
$F_0\equiv G+2Y\bmod3$. Only $b_s$ can affect $Y$ modulo three,
through $(-1)^{1+b_s}$.

**Second estimate.** Fix the bits for now. For a binomial term
of $R$ with degree $j$ in $a$ and multi-degree $\mathbf u$ in
$\mathbf t$, the coefficient $c$ is zero at $j=0$, and otherwise
$$
                3^{v_3(c)}\ge D j+|\mathbf u|+s+1                \tag{5}
$$
when $c\ne0$.

To check this, expand the difference of the logarithms as
$$
 \frac{2}{\log4}\sum_{m\ge1}
   \frac{(-1)^{m+1}3^{(s+1)m} 2^{-Gm}a^m}
        {m(1+3Y)^m}.
$$
The coefficient at order $j\ge1$ in $a$ comes from $m\ge j$.
For this $m$ its valuation after the differences in $\mathbf t$
is at least
$$
       (s+1)m-1-v_3(m)+v_3(j!)+|\mathbf u|.                        \tag{6}
$$
Indeed $\Delta_a^j a^m$ at zero counts surjections onto $j$
distinguished places and is a multiple of $j!$. Expand
$(1+3Y)^{-m}$ in powers of $3Y$ and apply the same exponential
difference argument as for the first estimate, now including
$2^{-Gm}$.

At $j=1$ the subtraction of $2D\sigma a$ raises the bound for the
constant-in-$\mathbf t$ coefficient to $s+1$, since
$2^{-G}\equiv\sigma\bmod3$. For $|\mathbf u|\ge1$ we have at least
$s+|\mathbf u|$. Both give (5). For $m\ge j\ge2$ and $s\ge1$,
(6) is at least $sm+|\mathbf u|$, which gives (5) since
$3^{sm}\ge 3^s m+s+1$. When $s=0$ there are no $t$ variables.
For $m=2,3$ check $j=2,3$ where applicable in (6).
For $m\ge4$ use $v_3(m)\le(m-1)/2$ and
$3^{(m-1)/2}>m$. This proves (5) in the empty-box case too.

## 5. Evaluating the first surviving order

Apply the rules of §4 to the $k$th difference in $a$ and sum in
$\mathbf t$, first at fixed bits. Give a polynomial monomial
weight $D$ per degree of $a$ and one per degree of $\mathbf t$.
In the expansion of $\zeta^F$ every term using a nonconstant
factor from $\zeta^R$ costs at least its weight plus $s+1$ in
valuation by (5). All other factors cost at least their weight.
Terms of $a$-degree below $k$ disappear under the difference.
If the total $\mathbf t$-degree is below $L$, summation supplies
at least $E$ additional valuation. Since $E>L+s$, terms involving
$R$ can all be dropped modulo $\pi^{Dk+L+s+1}$.

The difference applied to $\zeta^{2D\sigma a}$ at zero gives
$(\zeta^{2D\sigma}-1)^k$. Moreover
$$
              \zeta^{2D\sigma}-1
                     \equiv 2\sigma\pi^D\pmod{\pi^{D+s+1}} .
$$
Indeed $(1+\pi)^D=1+\pi^D\bmod 3\pi$ and $E\ge2D$, $D>s$.
At each fixed bit pattern the sum of $\zeta^{F_0}$ over
$\mathbf t$ has valuation at least $L$, by the first estimate
and the summation rule. Thus, with $\omega=\epsilon(-1)^k$,
$$
 \Delta^k C_\epsilon(0)\equiv
    2^k\pi^{Dk}\sum_{\mathbf b,\mathbf t}\omega^G\zeta^{F_0}
                                \pmod{\pi^{Dk+L+s+1}} .           \tag{7}
$$

For $\omega=1$ the inner sum has valuation exactly $L$.
To attain this order a term must use all its degree in the
$t$ variables. For $\omega=-1$ the necessary degree is at least
$L+s$ since every bit must also occur. In either case, the first
estimate shows that at the indicated order only linear terms of
$F_0$ can be used in the binomial-factor expansion, besides its
constant phase, which is one modulo $\pi$. The $t_j$ each require
degree $3^{r+j-1}-1$ by the summation rule. Thus their combined
leading coefficient modulo $\pi$ is $2^L$. For $\omega=1$ the
sum over bits simply multiplies this by $2^s$. For $\omega=-1$
each bit must occur once, so the factor is the product of the
linear bit coefficients, all units. Here we used
$\sum_{b=0,1}(-1)^{1+b} b=1$. Empty products are one. This proves
(4), hence (2) by (3), including $d=1$.

## Finite replay

Run `python -X utf8 -B research/escape-dec29/check_decoder.py`.
It imports the count recurrence from `check_period.py`. For
$r,d\ge1$ with $r+d\le5$ and every unit target residue, it checks
the two lists of multiplicities modulo three by polynomial division
and checks full column rank by elimination. This tests the finite
consequences of (2). It does not check the valuation proof itself.

The reconstruction needs exponentially many lengths as stated,
and it concerns functions of a fixed number of source trits.
No rule is given here for recovering an arbitrary invariant
component label from the few lengths where most of the inverse
weight lies.
