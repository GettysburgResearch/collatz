# A total height bound for positive sums

**PROPOSED, written proof.** This extends the scale argument in a
different direction. It allows arbitrary allocation of the available
height among the terms and it does not need a last cut separated
from the terminal date. The proof uses positivity at a specific step.
Logs are binary.

Fix $0<\delta<1$. For each sufficiently large integer $d$, **all but
$O_\delta(d^{12})$ powers of two $M$** have the following property.
For any $1\le l\le d$ and any integers
$$
  t_0=0,\qquad 0\le t_i,b_i\le M,\qquad z_i\ge1\quad(0\le i<l)
$$
we have
$$
  2^M\mid\sum_{i=0}^{l-1} 2^{t_i}3^{b_i}z_i
       \quad\Longrightarrow\quad
               \sum_{i=0}^{l-1}\log z_i>(1-\delta)M .             \tag{1}
$$
The exceptional set serves every choice of exponents and coefficients.
One may in particular strip all powers of three from coefficients when the
resulting exponents stay within the bound. No sign cancellation is allowed.

## 1. Small linear spaces can be removed

Suppose (1) fails. Ignore for now $M<2^{d^2}$. Among representations
with the same divisibility, in the same ranges including $t_0=0$, and
with
$$
          \sum_i\log z_i\le(1-\delta)M+(d-l)\delta M/(2d),
                                                                    \tag{2}
$$
choose one of least length $l$. Then $l\ge2$, since for a single
term $2^M$ must divide $z_0$. Write
$$
     X=(U_i z_i)_{i<l},\qquad U_i=2^{t_i}3^{b_i},\qquad
     \eta=\delta/(4d^2).
$$

**Claim.** Every proper rational linear space containing $X$ has
Euclidean projective height greater than $2^{\eta M}$, where height
means the norm of the primitive Plücker vector.

Suppose $X$ lies in a space $W$ of dimension $k<l$ violating this
claim. On $W$ consider the coordinate functionals $\chi_i$ and
$Y=\sum_i\chi_i$. There is an independent set of coordinate functionals,
including $\chi_0$, expressing $Y$ with strictly positive rational
coefficients.

To see this, maximize $\alpha_0$ on
$$
               Y=\sum_i\alpha_i\chi_i,\qquad\alpha_i\ge0 .
$$
The all-ones choice is feasible and evaluation at $X$ bounds every
coefficient since every $X_i>0$. Take an optimizer of minimal support.
If the supported functionals are dependent, variation in both directions
along a dependence is feasible for small steps. Its zeroth component
must be zero by maximality. Continue in one direction until a coefficient
vanishes, a contradiction. In particular $\alpha_0\ge1$ and the support
has size at most $k$.

Extend this independent set to a basis of coordinate functionals.
Cramer's rule expresses the nonzero coefficients as ratios with one
common denominator, up to simultaneous sign. The denominator is a
primitive minor. The numerators are sums of at most $l$ signed
primitive minors since the replacing row is $Y$. Taking positive
denominator, the nonzero numerators are positive integers at most
$d\,2^{\eta M}$. At $X$, multiply the original sum by the denominator
and use the shorter expression. It retains the power of two, and
each new coefficient is the old $z_i$ times the corresponding positive
numerator. The exponent pair of the designated term survives. The total
log cost increases by at most
$$
              d(\log d+\eta M)\le\delta M/(2d).
$$
This is within (2) for the shorter length, contradicting minimality.
This proves the claim.

## 2. The stronger gap

Use the lattice of [Gap](Gap.md) in dimension $l$ with the congruence
modulo $2^M$ and now use norm $\max_i |u_i|/z_i$ on coefficient
vectors $u$. The witness is $u=z$. As there,
$$
 \begin{gathered}
 -M\le \ell_1\le0,\qquad \ell_l\le M,\\
 M-\sum_i\log z_i-\log(l!)\ \le\ \sum_j\ell_j
                       \ \le\ M-\sum_i\log z_i .
 \end{gathered}
$$
In particular $\ell_l\ge\delta M/(4d)$. Clip the ordered list to
$[0,\delta M/(4d)]$. There is a consecutive gap at index $k<l$
with $\ell_{k+1}>0$ and
$$
                    \ell_{k+1}-\ell_k\ge gM,\qquad
                       g=\delta/(4d^2).
$$
The first $k$ vectors span the witness. After diagonal multiplication
by the $U_i$ their span contains $X$, so §1 gives the required height
lower bound. This replaces the replacement-minor estimate of Gap §1.

Gap §§2–3 now apply verbatim with row rescaling exponents
$u_i=\log U_i+\log z_i$. Thus $r=l-k$, $N=\binom l r$, and the
hyperplane has height $>2^{\eta M}$. The finite coefficients at 2
are $-M$ on row zero and $-t_i$ elsewhere, and at 3 they are
$-b_i\log 3$. The infinite ones are $u_i+\ell_{\pi^{-1}(i)}$.
They all have magnitude at most $5M$ and their total over all
rows and places is at most zero. The discount $gM$ applies at one
exterior coordinate as before.

## 3. Counting scales at variable dimension

Here are the parameter changes in [Polynomial](Polynomial.md) and
[Scales](Scales.md). Use the common upper bound $d$, possibly different
ambient dimensions $l_h\le d$ and exterior powers $1\le r_h<l_h$,
$N_h=\binom{l_h}{r_h}$. Use
$$
        t=\lceil C_0 d^7/g^2\rceil=O_\delta(d^{11}),
        \qquad \epsilon=g/(10^6 d\,2^d).
$$
In each weight mean replace $r_h/d$ by $r_h/l_h$. When
$N_h<10^6d^5$ the full-space proof of Polynomial (3) uses only the
upper bounds on dimension and weights. Otherwise $l_h\to\infty$
uniformly as $d\to\infty$, and Balance in dimension $l_h$ applies
with $Q_h\ge 100d^3 N_h^2$. Its dimension loss is at worst
$2^{-C d^3}$. The same $J=\lceil C_1d^3\rceil$ works, and the
permutation variance argument uses $l_h/(l_h-1)\le2$. Thus the same
variance bound $O(d^7 L^2)$ holds. The relative codimension charge
is now $O(d^7/(g^2t))$. All degree and coefficient size estimates
continue to hold.

In Scales use the same ratio threshold $8\,2^d t^2/\epsilon$
and require $\log M_1>C_\delta d^{12}$. For the grid inequality
the left side after taking logs is at least $\eta L$.
The log of the required bound on $M_1$ is still
$O_\delta(d+t\log(t/\epsilon))=O_\delta(d^{12})$. All comparisons
in the product formula use the displayed $g,\epsilon$.
The greedy count is $O_\delta(dt)$ after the initial range. This
proves (1).

## 4. A stronger period estimate

On a positive orbit set $y_i=x_i+1$. The rule is
$$
       2y_{i+1} =
        \begin{cases}
            3y_i & x_i\text{ odd},\\
            y_i+1 & x_i\text{ even}.
        \end{cases}
$$
Take a dyadic $M\ge4$ and start a window of length $M$ at $s=M/4$.
Assume $\log(x_0+1)\le M/20$. Then
$\log y_s\le M/20+s\log(3/2)<M/5$.
Write $q$ for the odd count in the window. Each maximal run of $a$
even departures starting at relative date $u$ contributes
$2^u 3^{b}(2^a-1)$ to the unrolling, where $b$ counts the odd
departures following the run. Thus
$$
                2^M y_{s+M}=3^q y_s+\sum_{\rm runs}
                                   2^u 3^b(2^a-1).                \tag{3}
$$
To control the cost of the run terms, use the unshifted dynamics
and suppose the states through the window are distinct. Then
$$
       0\le\log x_{s+M}
         \le \log x_s+ q\log 3-M+O(\log M)
$$
since the sum of reciprocal states is at most $1+\ln M$.
Consequently $q\ge(4M/5-O(\log M))/\log 3$. The total coefficient
cost in (3) satisfies
$$
 \log y_s+\sum_{\rm runs}\log(2^a-1)
       \le M/5+M-q < 4M/5
$$
eventually. This is a witness of the forbidden kind at $\delta=1/5$
unless there are at least $d$ runs or the size is exceptional.

For a primitive cycle of least shortcut period $P$ and $m$ local
minima, launch at its minimum. As in [Orbits §3](Orbits.md),
$\log(x_0+1)=O(\log P)$ by the cited two-logarithm bound.
Use only $M$ that are powers of eight with
$20\log(x_0+1)\le M\le(P-1)/2$. Their windows are disjoint
and there are $\gg\log P$ choices. Set
$d=\lfloor c(\log P)^{1/12}\rfloor$ for a sufficiently small absolute
$c>0$. At least half the choices are outside the exceptional set.
Each then contains at least $d-1$ transitions from odd to even.
There are exactly $m$ such cyclic transitions. This yields
$$
         \boxed{\quad m\gg(\log P)^{13/12},\qquad
                        P\le\exp(O(m^{12/13})) .\quad}             \tag{4}
$$
The same reasoning gives $\gg(\log F)^{13/12}$ parity switches
in the first $F$ departures of a fixed escape. It does not here give
the stronger exponent for arbitrary shifts in Orbits.

## 5. A constraint on every cut of an orbit

For $M$ outside the same exceptional set, take any positive $x$ and
partition its first $M$ departures into at most $d-1$ pieces.
For a piece $w=w_0\ldots w_{a-1}$ put
$C_w=\sum_{i:w_i=1}2^i3^{\sum_{j>i}w_j}$.
The ordinary unrolling has first term $3^q x$ followed by
$2^{t_i}3^{b_i} C_{w_i}$ with $t_i$ the starting date and $b_i$
the number of ones after the piece. Omit zero carries. By (1),
$$
               \log x+\sum_{w:C_w>0}\log C_w>(1-\delta)M .
$$
The same statement holds for $x+1$ with even carries
$\sum_{i:w_i=0}2^i3^{\sum_{j>i}w_j}$ by the shifted dynamics.
The inequalities price each occurrence separately. The argument
has no general mechanism to charge all copies of a repeated block
only once.
