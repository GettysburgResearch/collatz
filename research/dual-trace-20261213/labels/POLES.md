# Removing the inverse-word input in the scalar theorem

**Proposed written proof.** This replaces §4 of
[LABELS](LABELS.md) and uses no analytic estimates. The idea
from the higher-rank analysis is to prove that each new
coefficient is a Laurent polynomial, then bound its two pole
orders. Together with [AUTOMATIC](AUTOMATIC.md) it removes
all dependencies on recent Collatz results from the conclusion
of LABELS for a nontrivial component.

Assume the scalar setup of LABELS through (8), with $c\ge2$,
$P=2^c$, $m=|3-P|$, $k=\overline{\mathbb F}_2$ and
$W=X^{1/m}$. We use $\sigma W=W^3$.

## 1. Every coefficient is rational in W

For rational $f\in k(W)$, any Laurent series h in W satisfying
$$
                      h(W^3)+h(W)^P=f(W)                          \tag{1}
$$
is rational. Indeed the coefficients of f are eventually
periodic, say of period L, since f is defined over a finite
field and the coefficients satisfy a fixed linear recurrence
outside a finite range. Write $h_i,f_i$ for the coefficients.
At exponent $3i$,
$$
                    h_i=f_{3i}+\mathbf1_{P\mid i} h_{3i/P}^P.
$$
So for large positive i with $a=\lfloor v_2(i)/c\rfloor$,
the value $h_i$ is determined by i modulo $L P^{a+1}$.
All the arguments $i(3/P)^j$ through $j=a$ tend uniformly to
infinity as i increases: the two endpoints are i and a
positive integer at least $3^a$, with the second tending to
infinity also when a stays bounded. The residue class fixes
a and all relevant indices modulo L.

In the other direction at exponent Pi,
$$
                    h_i^P=f_{Pi}+\mathbf1_{3\mid i}h_{Pi/3}.
$$
Thus $h_i$ is also determined for large i by its residue
modulo $L3^{v_3(i)+1}$, using uniqueness of P-th roots
and the same endpoint observation. For any sufficiently
large $i,j$ congruent modulo L, choose an arbitrarily large
integer matching i for the first modulus and j for the second.
This is possible by the Chinese remainder theorem. Hence
$h_i=h_j$, proving rationality.

Apply this at each step of [DESCENT §2](DESCENT.md). After
the leading normalization all coefficients are rational in W.
Each next change of variables uses (1), hence again rational
coefficients. Every fixed coefficient of the limiting product
comes from finitely many such changes. Consequently
$G_j(W)=[\tau^j]R$ is rational in W for every j.

## 2. The coefficients are Laurent polynomials

A nonzero coefficient at address x and index j propagates
by (8) to one at address $T^t x$ and index
$j+c Q_t(x)-t$. The latter cannot become negative. In
particular no arithmetic progression of positive numerators
can all be supported at a fixed j. To check this, take
$x=(u+v n)/m$ on a progression with $v>0$. Let $b=v_2(v)$.
The first b bits are constant, with say q odd bits.
After b steps the numerator varies on a progression with
odd step $3^q v/2^b$. We can therefore select arbitrarily
many subsequent halvings by prescribing n modulo a power
of two, while keeping n arbitrarily large. This violates
the nonnegative index. Since the coefficients of a rational
series in W are eventually periodic, its positive tail must
vanish. There are already only finitely many negative exponents.

## 3. A uniform bound after dividing the exponents by $2^j$

We have $A U=B$, $U R=(\sigma R)\tau^c$ from LABELS,
where A and B are skew polynomials. Clear ordinary denominators
on the left so their coefficients are polynomials in W. With
$A=\sum_i a_i\tau^i$, $B=\sum_i b_i\tau^{c+i}$ and $a_0 b_0\ne0$
the coefficient of $\tau^{j+c}$ gives
$$
 a_0 G_j(W^3)+b_0 G_j(W)^P=
   \sum_{i=1}^{\min(j,d)}
       \left(a_i G_{j-i}(W^3)^{2^i}+b_i G_{j-i}(W)^{P 2^i}\right), \tag{2}
$$
padding coefficients by zeros through d.

Let $H_j$ be the maximum absolute exponent of $G_j$, zero if
it vanishes. At the worse pole among zero and infinity,
$G_j(W)^P$ has pole order $P H_j$, whereas $G_j(W^3)$ has
order at most $3H_j$. Coefficients change orders by bounded
amounts. As $P>3$, for some fixed D, (2) forces
$$
                  H_j\le D+\max_{1\le i\le\min(j,d)} 2^i H_{j-i}
$$
with an empty maximum read as zero. This follows by unique
dominance of the $b_0$ term if the inequality fails. Dividing
by $2^j$ and summing the geometric error gives $H_j\le2D2^j$.

## 4. Reverse expansion

For each supported x let $w(x)$ be its least index. From (8),
$w(2x)=w(x)+1$ and $w(Tx)=w(x)+c-1$ for odd x. Both relations
also propagate support in reverse on all legal steps. We have
proved that $|x|/2^{w(x)}$ is uniformly bounded.

Take a nonzero supported ternary unit y. One exists by applying
a forward odd step after finitely many halvings of any supported
nonzero entry. Zero has no support by (8). Choose e large with
$2^e y\equiv4\bmod9$ and $|2^e y|\ge8$, possible since 2
generates the unit group. Following $e-1$ inverse doublings
and one inverse odd step gives another supported ternary unit
$z=(2^e y-1)/3$ with $w(z)=w(y)+e-c$. Consequently
$$
        \frac{|z|/2^{w(z)}}{|y|/2^{w(y)}}
           =\frac{2^c}3\left|1-\frac1{2^e y}\right|
                         \ \ge\ \frac{7}{6}.
$$
Iteration contradicts the uniform bound. This disposes of
$c\ge2$, as required.
