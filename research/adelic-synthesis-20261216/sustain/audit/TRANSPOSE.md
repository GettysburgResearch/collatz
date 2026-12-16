# The two departure counts and a polynomial with no denominator

**PROPOSED.** An odd departure and an even departure give two
different ways to organize the same histories. Fixing the count
of even departures gives a finite polynomial at each ordinary
target. On a putative escaping component its reversals exhaust
a second class series. We compare its radius with the rate of
the minima in [Classes](CLASSES.md). At the extreme rate
$\nu=\log_2(3/2)$ the coefficients grow faster than every
polynomial and the unit circle is a natural boundary. We have
no argument against that possibility.

Use base-two logarithms throughout except in the Fourier calculation.
Write $L=\log_2 3$, $\kappa=L-1$, $d=2-L$. An odd departure of
the shortcut $T$ is a one and an even departure is a zero.

## 1. Stop after a given number of zeros

Every positive integer $x$ starts with exactly $r=v_2(x+1)$ ones.
Stop just after the next zero, with
$$
  Bx=T^{r+1}x=\frac{3^r(x+1)/2^r-1}2,\qquad
  B^{-1}(z)=\left\{2^r\frac{2z+1}{3^r}-1:
                         0\le r\le v_3(2z+1)\right\}.            \tag{1}
$$
All these predecessors are positive. Their indicated values of
$r$ are exact because $(2z+1)/3^r$ is odd. Write $R_n(x)$ for
the number of ones through $n$ such blocks and define
$$
 P_n(z,u)=\sum_{B^n x=z}u^{R_n(x)}=\sum_{r\ge0} b_{n,r}(z)u^r.
$$
This polynomial has constant one from $x=2^n z$. Its degree is
at most $(n+\log_2 z)/\kappa$, since
$z\ge(3/2)^{R_n(x)}2^{-n}x$. Every coefficient through the
degree is positive. Follow the inverse blocks of a maximizing
word until reaching the desired count of ones, shortening the
current block by (1) and using zero ones in every remaining block.

Recall the excess counts $a_{r,k}$ from [Excess](EXCESS.md).
For $n,r\ge1$,
$$
             b_{n,r}(z)=\sum_{k=0}^{n-1} a_{r,k}(2z).             \tag{2}
$$
Delete the final zero, leaving endpoint $2z$, and strip all
initial zeros. A word starting with a one and containing $r$ ones
is a word of $r$ positive gaps, the last gap allowed to end at
the even endpoint. In the reverse construction the inverse
formula for that gap still gives a positive odd integer. The
number of stripped initial zeros is $n-1-k$.

There is a finite-polynomial version of [Mass](../dual/MASS.md).
For $s>1$,
$$
  \sum_{z\ge1}\frac{P_n(z,(3/2)^s)}{2^{sn} z^s}
             \ \downarrow\ \sum_{x\ \mathrm{escaping}}H(x)^{-s}. \tag{3}
$$
Here all positive integers are included and
$H(2^a w)=2^aH(w)$ for odd $w$. The left side sums inverse
$s$th powers of $2^n(2/3)^{R_n(x)} B^n x$. As the shortcut runs,
the state divided by its multiplicative gain stays constant
on a zero and increases on a one. It starts at $x$, tends to
$H(x)$ on escape by [Edge](../rigid/EDGE.md), and tends to
infinity on an eventually periodic trajectory by the strict
loss of gain around a positive cycle. The observation times go
to infinity. Dominated convergence proves (3). For any fixed
$z$ the summand tends to zero by the same domination, inserting
$\mathbf1_{B^n x=z}$. An escaping $x$ would keep the summand
at $z=B^n x$ at least $H(x)^{-s}$.

## 2. The common lattice

Work in an escaping component with odd classes $C_i$ as in
[Classes](CLASSES.md), and take an odd reference $y\in C_0$,
$H_0=H(y)$. Every positive member has a unique pair of integers
$(i,e)$ with
$$
                H(x)=H_0(3/2)^i2^{-e}.
$$
Indeed a common future state gives the representation by counting
ones and zeros on the paths to it. Uniqueness follows at the primes
two and three. A one increases $i$ by one. A zero increases $e$
by one. The odd part of $x$ belongs to $C_i$. Two starts in the
component have the same $e$ exactly when they meet at equal
$B$-depth. At any common state they have used equal numbers of
zeros if their initial $e$ agree, and the next zero gives a
common end of a block.

Write $N(i,e)$ for the number of members of the cell, counting
even and odd integers. For $m_i=\min_{x\in C_i}H(x)$ put
$$
 E_i=\kappa i-\log_2(m_i/H_0),\qquad
 \nu=\liminf_{i\to+\infty}\frac{\log_2 m_i}i,\qquad
 b=\kappa-\nu=\limsup_{i\to+\infty}\frac{E_i}i .
$$
Then $E_i$ is integral and $0\le E_{i+1}-E_i\le3$ by
[Classes §1](CLASSES.md). For every $i,e$ we have
$$
 N(i,e)=\#\{x\in C_i:H(x)\le H_0(3/2)^i2^{-e}\},\qquad
 N(i,e)>0\quad\Longleftrightarrow\quad e\le E_i .              \tag{4}
$$
Each counted odd integer has a unique multiple by a power of two
in the specified cell. In particular $N(i,e)$ is finite since
$H(x)\ge x$. Also $E_i\to-\infty$ as $i\to-\infty$ and
$E_i\to+\infty$ as $i\to+\infty$. For the latter assertion follow
the fixed ray of $y$, which uses infinitely many zeros by (1).

Fix any integer $e$ and let $I=\min\{i:E_i\ge e\}$. Choose a
launch $w$ in cell $(I,e)$ and write $z_n=B^n w$, $R_n=R_n(w)$.
Then
$$
 u^{R_n} P_n(z_n,1/u)\ \uparrow\
            G_e(u):=\sum_{j\ge0}N(I+j,e)u^j                      \tag{5}
$$
coefficientwise. In fact a launch with $r$ ones ending at $z_n$
belongs to cell $(I+R_n-r,e)$. Thus $r\le R_n$ with equality
attained. The left side is a monic polynomial of degree $R_n$
with positive constant. The preimage sets increase to the full
equal-$e$ class by the meeting property. The degrees tend to
infinity since a positive trajectory cannot end in all zeros.

One can also pass from an entire column back to an odd class.
For $x\in C_0$ write $e(x)$ for its second index. With
$A_i(z,t)=\sum_{k\ge0}a_{i,k}(z)t^k$ one has
$$
 \sum_{i\ge1}\ \sum_{z\text{ in }(i,e)} A_i(2z,t)
            =\sum_{x\in C_0:\ e(x)<e} t^{e-e(x)-1}.               \tag{6}
$$
Use the first crossing of $e$ from $x$, deleting its last zero.
Conversely appending that zero to each counted word gives the
first crossing. This proves equality coefficientwise. In particular
the radius in $t$ is $2^{-\alpha}$ for the odd-class abscissa of
Classes, since the omitted members of $C_0$ are finite in number.

## 3. Bounds on the radius

Define $\beta_e$ by
$$
 \beta_e=\limsup_{i\to\infty}\frac{\log_2 N(i,e)}{\kappa i},
       \qquad \operatorname{rad}G_e=(3/2)^{-\beta_e}.
$$
It is nonincreasing in $e$. We obtain
$$
 \boxed{\qquad
 \frac b\kappa\log_2(25/17)\le \beta_e\le
        \frac b\kappa A(\nu),\qquad
 A(\nu)=\max_{0\le p\le1/2}
            \frac{h(p)(1-Lp)}{1-(L-\nu)p}.
 \qquad}                                                       \tag{7}
$$
Here $h$ is binary entropy. The first inequality is strict for
$b>0$. Under the additional external input of
[Classes §4](CLASSES.md), the factor $\log_2(25/17)$ in the
nonstrict bound can be replaced by the unique $s\in(0,1]$ solving
$\nu s=d(1-s)+c(1-s)^2$ with an absolute $c>0$. In particular
under that input $\nu=0$ gives $\beta_e=1$ at every $e$.

For the upper bound take $\nu>0$, since otherwise $N(i,e)\ll_e
2^{\kappa i}$ suffices. For a member $x$ at $(i,e)$ let $z$ be
the point of least corrected height among its future odd states,
starting at the odd part of $x$. Let $t$ count shortcut steps
to that point and $r$ count ones. Then, with $D=H(x)$ and
$R=\log_2(D/H(z))=t-Lr$,
$$
     R\ge0,\qquad t,r=O_e(i),\qquad R+\nu r\le b i+o(i).
$$
Indeed $H(z)\ge m_{i+r}$ and $\log_2 m_j\ge\nu j-o(j)$.
For each $(t,r)$ there are $O_e(i+1)$ possible endpoints by
[Classes §3](CLASSES.md). Explicitly $H(z)$ is fixed, and the
correction $H(z)-z$ is at most
$$
  \frac13\sum_{l\ge0}
          \min(1,H(z)C_\nu 2^{-\nu(i+r+l)/2})=O_e(i+1)
$$
using $m_j\ge C_\nu^{-1}2^{\nu j/2}$ for $j\ge0$.
Every intermediate corrected height is at least $H(z)$, by
taking the odd part at that date. Thus [Record](RECORD.md)
applies. At $0<t$ and $p=r/t\le1/2$ the log count per endpoint
is at most $R h(p)+o(i)\le A(\nu)(R+\nu r)+o(i)$. At $r>t/2$
use $R<dr$ and Record (2) to bound it by
$d(R+\nu r)/(d+\nu)+o(i)$. The case $t=0$ is immediate. Summing
the polynomial number of possibilities proves the upper bound.

For the lower bound suppose $b>0$. Call an odd integer a unit
when prime to three and put $K_n(x)=T_n(x)-n$, where $T_n$
is the odd clock. We give a stopping argument valid whenever
$s>0$, integers $n,J\ge1$ and $\epsilon>0$ satisfy, at every
odd unit $z$,
$$
 \sum_{\substack{S^n x=z,\ x\ \mathrm{unit}\\ K_n(x)\le J}}
                  2^{s(bn-K_n(x))}\ge 2^\epsilon .               \tag{8}
$$
The conclusion will be $\kappa\beta_e\ge b(s+\epsilon/J)$.
For $s=\log_2(25/17)$ the truncated transfer in
[Pinch §1](PINCH.md) gives (8). Iterate its inequality on the
positive unit vector, use the ratio of its smallest to largest
unit entry, and take $n$ large enough with $J=25n$. The factor
$2^{sbn}$ can only help. Under the additional input of Classes §4,
that section gives the untruncated left side at least a constant
depending on $s$ times
$2^{n(d(1-s)+c(1-s)^2-\nu s)}$ for $0<s<1$. A strictly positive
exponent suffices, since at fixed $n$ the tails are uniformly
bounded by the corresponding tails over all gap words. Approach
the stated root from below.

Take $j\to\infty$ with $E_j=bj+o(j)$. Choose a unit $z\in C_j$
at index $E'_j\ge E_j-2$ by replacing a nonunit minimizer $v$
by $4v+1$ if needed. Put $D_j=E'_j-e=bj+o(j)$. Walk backwards
from $z$ using the probabilities in (8) normalized separately
at each unit. Stop when the accumulated excess $K$ first exceeds
$D_j-J$ or when the accumulated odd depth $q$ reaches
$n\lfloor j/n\rfloor$, whichever comes first. Each stopped word
has $K\le D_j$, and its probability is at most
$$
                       2^{s(bq-K)-\epsilon q/n}.
$$
At fixed $q$ all resulting odd launches are distinct because
the forward history is deterministic. They belong to $C_{j-q}$
at second indices $E'_j-K\ge e$, so they are counted in
$N(j-q,e)$ by (4).

The probability of reaching the depth cap is exponentially
small in $j$. There $i=j-q<n$ is bounded, so there are only
boundedly many launches. Each satisfies $E'_j-K\le E_i$, giving
$K\ge bj+o(j)$ in the probability bound. Thus at some earlier
$q$ the stopping probability is $\gg1/j$. With $i=j-q$ we have
$$
  \log_2 N(i,e)\ge s b i+\epsilon q/n+o(j),\qquad
             q/n\ge (D_j-J)/J .
$$
Since $N(i,e)\ll_e 2^{\kappa i}$, this forces $i\gg j$.
Divide by $i\le j$ to obtain $\kappa\beta_e\ge b(s+\epsilon/J)$
as asserted.

## 4. The endpoint $\nu=\kappa$

In every regime and for every fixed $e$,
$$
                 \frac{\log_2 N(i,e)}{\log_2 i}
                           \longrightarrow\infty .              \tag{9}
$$
Indeed the number of zeros before odd date $i$ on the ray of $y$
is at most $E_i$. By [Orthogonal (6)](ORTHOGONAL.md), using the
Subspace Theorem, the number of odd gaps bigger than one between
dates $Q$ and $2Q$ tends to infinity. Sum over consecutive dyadic
windows to get $E_i/\log_2 i\to\infty$.

Take $q=\lfloor(E_i-e-2)/5\rfloor$ for large $i$. At $i+q$ choose
an odd unit with second index at least $E_{i+q}-2\ge E_i-2$.
Every unit has two unit predecessors with gap at most six,
since the three valid gaps through six cycle the predecessor
residues modulo three. Thus $2^q$ distinct odd starts at $i$
have second index at least $e$. This proves (9). A small optional
integer check in [check_transpose.py](check_transpose.py)
improves the bound to
$$
                \log_2 N(i,e)\ge 0.505(E_i-e)-O(1).              \tag{10}
$$
It certifies at least $289409237731525$ distinct unit predecessors
at odd depth $38$ with excess at most $95$ for every odd unit.
Compose $\lfloor(E_i-e-2)/95\rfloor$ such blocks. The finite
test starts with the unit indicator modulo $3^5$ at all budgets.
At each step and each budget take the minimum over the three
lifts modulo $3^6$ of the sum of the preceding bounds at the
legal predecessors with their costs subtracted. Induction gives
a lower bound on the count. The recursion in the code handles
all positive costs by doubling the endpoint and subtracting
one from the budget, as in [Reciprocity](../dual/RECIPROCITY.md).

When $\nu=\kappa$, (7) gives $\operatorname{rad}G_e=1$. A rational
function of radius one has polynomially bounded coefficients by
partial fractions. Thus (9) and the classical
[Pólya–Carlson theorem](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf)
give the unit circle as a natural boundary for every $G_e$.

There is also a polynomial zero statement. At $\nu=\kappa$
the normalized zero measures of the monic polynomials in (5)
converge to uniform probability on the unit circle. Indeed their
sums of coefficients are $2^{o(R_n)}$ by (7). This same conclusion
holds for any subsequence with $R_n/n\to\infty$, even without
$\nu=\kappa$, since the sums are bounded by
$\binom{R_n+n}{n}$ by counting all block lengths.

For completeness let $Q$ denote one of these polynomials, $m$
its degree, and $\zeta$ its zeros with multiplicity. The mean of
$\log_e|Q(e^{it})|$ is $\sum_\zeta\log_e^+|\zeta|$ by the linear
factor formula. It is between zero and $o(m)$, so the integral
mean of the absolute log is $o(m)$ as well. Since $|Q(0)|\ge1$,
$\sum_\zeta|\log_e|\zeta||=o(m)$. For each fixed integer $l>0$,
the Fourier coefficient at $l$ of that log is
$$
  -\frac1{2l}\sum_\zeta
         e^{-il\arg\zeta}\min(|\zeta|,|\zeta|^{-1})^l.
$$
This follows from the log series of a linear factor, by the
integrable boundary limit also at radius one. Removing the radial
weights costs $o(m)$. Thus every nonconstant angular Fourier mean
tends to zero and the radial concentration gives the claim.

The natural boundary and the zero distribution are compatible
with a nonzero moving summand of (3). The formulas leave open
both the endpoint rate and the rates below it.
