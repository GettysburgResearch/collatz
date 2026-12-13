# Derivative multiplicities in the character law at powers of two and three

**PROPOSED written theorem.** The one-moment criterion of
[BLOCKS (3)](BLOCKS.md) fails at growing powers of two and
three. We give a replacement using the first nonzero derivative,
and a classification of the limits on arbitrary positive odd
paths. This uses the derivative idea from
[Lichtman §§4–5](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
in a different arithmetic setting. The derivatives are in
characteristic zero. At high prime-power conductors their
**order of vanishing** changes the precision needed in the
ordinary starting integer. The proof below is elementary.

Use N consecutive positive odd states with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$ and
$\log_2 x_0\le C N$. There is no distinctness assumption.
Take $p=2$ or $p=3$, and a uniform multiplicative character
$\chi$ of the units modulo $p^k$, extended by zero elsewhere,
with $k,N\to\infty$ at arbitrary rates. Use the convention of
[MODULUS](MODULUS.md) for powers at zero. At most $x_0$
can be divisible by p.

**Example.** On the simple ordinary paths
$$
             x_i=1+3^i4^{N-i},\qquad 0\le i<N,
$$
take $k=2N$ for $p=2$ and $k=N$ for $p=3$.
For every nonzero fixed integer a,
$$
  \boxed{\begin{aligned}
      N^{-1}\sum_{i<N}\chi(x_i)^a&\to0,\\
      N^{-1}\sum_{i<N-1}\chi(x_{i+1})^4\chi(x_i)^{-3}&\to1/2
  \end{aligned}}                                                    \tag{1}
$$
in mean square over the character. The one-coordinate
empirical law tends to Haar but successive marks are
dependent. Indeed the exponent word is constant two,
and the first derivative of
$((3X+1)/4)^4 X^{-3}$ vanishes at one, while the second
does not. Section 3 proves (1).

## 1. Precision at a periodic rational

Use the signed rational odd cycles c and their phases v
from [RATIONAL §1](RATIONAL.md). Each phase is a unit at
both two and three by (4) there and the last nonzero
term of its numerator modulo three. Write $v_j$ for the
jth phase from v and $A_j$ for its cumulative clock.
Let $T_j(X)$ be its affine formula through j steps,
$$
         T_j(X)=v_j+3^j2^{-A_j}(X-v),\qquad
                  d_j=3^j2^{-A_j}/v_j.
$$
For a fixed nonzero integer pattern $e=(e_0,\ldots,e_h)$
put
$$
       f_v(X)=\prod_{j=0}^h T_j(X)^{e_j},\qquad
       m_v(e)=\operatorname{ord}_{X=v}(f_v(X)-f_v(v)).
$$
Then
$$
      m_v(e)=\min\left\{l\ge1:\sum_{j=0}^h e_j d_j^l\ne0\right\}
                   \le\#\{j:e_j\ne0\}.                            \tag{2}
$$
This follows by the logarithmic derivative at v.
The $d_j$ are distinct and nonzero since the affine roots
strictly decrease, so the Vandermonde matrix gives the bound.

Use $\operatorname{val}=v_p$ with $\operatorname{val}(0)=\infty$.
For arbitrary $|b_i|\le1$ fixed before choosing the character
define
$$
     w_{v,m}(b)=\frac1N\sum_{i<N-h}
                   b_i\mathbf1_{\operatorname{val}(x_i-v)\ge k/m}.
$$
Use $\mathcal V_K$ for the phases of rational cycles whose
total division clock per lap is at most K. Then
$$
 \boxed{\displaystyle
  \frac1N\sum_{i<N-h} b_i\prod_{j=0}^h\chi(x_{i+j})^{e_j}
        =\sum_{v\in\mathcal V_K}\chi(f_v(v))\,w_{v,m_v(e)}(b)
                                     +\mathrm{error}.}            \tag{3}
$$
The $L^2(\chi)$ norm of the error tends to zero on taking
first the upper limit as $N,k\to\infty$ and then
$K\to\infty$, uniformly in the paths and weights for fixed
C and e. The rational character arguments are reduced as
units modulo $p^k$.

## 2. A polynomial fibre at finite precision

Put $D=\sum_j |e_j|$ and $l=\lfloor k/(2D)\rfloor$.
For any fixed bound H on the total clock of the h steps,
there are finitely many words. On each word let $P(X)/Q(X)$
be the corresponding product of affine powers, with
integer polynomials of degree at most D. It is nonconstant
by the distinct roots. Thus $P,Q$ have some nonzero
two-by-two minor of their coefficient vectors. Uniformly
for integer y the coefficients of $P-yQ$ cannot all
be divisible by $p^{c+1}$, where c is the valuation of
that minor.

For large k, any fixed output residue y of the product
of units comes from at most D input residues modulo $p^l$.
Indeed actual inputs satisfy $P(X)-yQ(X)=0\bmod p^k$,
even if clearing powers of two put p in the denominator
polynomial. If there were $D+1$ inputs distinct modulo
$p^l$, interpolate $P-yQ$ at them. Each Lagrange
denominator has valuation at most $D(l-1)$, so all
coefficients have valuation at least $k-D(l-1)>c$.
This is impossible. This argument is needed because
counting roots in a field does not work over these rings.

For fixed K and large l the short periodic phases in
$\mathcal V_K$ have distinct unit residues modulo $p^l$.
Any other residue occurs at most $1+(C+2)N/K$ times.
The proof of [RATIONAL (5)](RATIONAL.md) works directly:
a repeated residue with clock gap at most K solves the
return equation, whose denominator $2^A-3^r$ is a unit
at both two and three. There is no need to invert an
actual forward step modulo $2^l$.

Consequently outside the residues of $\mathcal V_K$
modulo $p^l$, the norm of the left-hand contribution
to (3) is at most
$$
             \frac{(C+2)h}{1+H}
               +\sqrt{2^H D(1/N+(C+2)/K)}.                       \tag{4}
$$
Discard the longer words by the clock sum, then apply
the fibre count and character orthogonality. For the
latter step every unit output has normalized mass at
most $2^H D(1/N+(C+2)/K)$ and the sum of absolute masses
is at most one. Keep H fixed until after taking K large.

## 3. The terms in the short residues

Fix a phase v. For all but $O_{C,v,h}(1+N/l)$ dates in
its residue modulo $p^l$, the next h exponents coincide
with those of v. To see this, consecutive occurrences
of the residue with division clock gap $\le l/32$
must have an exact return word from v. This follows
by (4) of RATIONAL and its height bound, now with
modulus $p^l$. If the return is shorter than h use the
next returns as well, allowing at most h additional
exceptions per long gap or end. This works for three
even though forward residues alone do not determine
the next division exponent.

In addition, for each integer $t\ge l$ the number of
dates with $\operatorname{val}(x_i-v)=t$ is
$O_{C,v}(1+N/l)$. Indeed two such dates with division
clock gap at most $l/32$ would have an exact return
word of some length r and total clock A. Then
$$
                 x_{i+r}-v=3^r2^{-A}(x_i-v)
$$
changes that finite valuation by $-A$ at two or by r
at three, a contradiction. Both estimates use the full
clock bound $A_{N-1}\le(C+2)N$.

On the matched dates the output is $f_v(x_i)$. If
$t=\operatorname{val}(x_i-v)$ is finite and at least
l then for large l
$$
       \operatorname{val}(f_v(x_i)-f_v(v))=m_v(e)t+c_v           \tag{5}
$$
with a fixed integer $c_v$. Factor out $(X-v)^{m_v(e)}$
in the rational function and use the nonzero value of
the remaining factor at v. For infinite t there is
equality of the two rational values. Thus the output
is $f_v(v)\bmod p^k$ precisely at the threshold in
(3), up to $O_v(1)$ finite t levels. Each such level
has negligible mass by the preceding count. The
threshold is above l by (2).

Any other fixed output residue in this class forces
one finite t by (5), since the valuation on the left
is then less than k and determined by that residue.
Thus the contribution from the other residues tends
to zero in mean square, by orthogonality and the maximum
mass bound again. This proves (3) by summing over the
fixed finite set of phases, using (4) and finally
letting H grow.

In the example the depths at one are $2(N-i)$ at two
and i at three. No other fixed phase can contribute
in (3) since its difference from one has fixed finite
valuation and these depths are distinct. The single
powers have order one. For $(-3,4)$, (2) gives order
two from $d_0=1,d_1=3/4$. Thus the first threshold
contributes a vanishing fraction and the second one
half in the limit, with $f_1(1)=1$. This proves (1).

## 4. All limiting empirical measures

Keep the notation of [BLOCKS](BLOCKS.md) for the joint
empirical law of the halving exponents and marks $\chi(x_i)$,
the limiting stationary exponent law $\nu$ of finite
mean, the cycle law $\sigma_c$, independent Haar marks B,
and the random multiplicative character $\psi$ of the
signed rationals. Take a subsequence with limits
$$
   w_{c,m}=\lim\sum_{v\in c} w_{v,m}(1),\qquad
             \lambda_{c,m}=w_{c,m}-w_{c,m-1},\qquad w_{c,0}=0
$$
for every c and every integer $m\ge1$. The terminal
cutoff h in the definition of w can be taken to be zero
here. Each phase in c contributes equally to $w_{c,m}$,
and $\lambda_{c,m}\ge0$. For equality of the contributions,
at threshold $k/m$ the occurrences which have a next
return within clock $k/(64m)$ follow the correct step.
It changes the depth to the next phase by a bounded
integer. Only boundedly many finite depth levels near
the threshold might cross it, with negligible mass by
§3. The other occurrences also have negligible mass by
the clock bound. This gives the successive inequalities
of frequencies around the cycle, hence equality.
The same arguments on fixed exponent patterns imply
$\sum_{c,m}\lambda_{c,m}\sigma_c\le\nu$.

For a phase v define a closed subgroup of the circle
sequence by
$$
     G_{v,m}=\overline{\left\{
       \left(\exp\left(2\pi\mathrm i\sum_{l=1}^{m-1}
                     u_l d_j^l\right)\right)_{j\ge0}
                        : u\in\mathbb R^{m-1}\right\}} .
$$
Use the singleton identity for $m=1$. Let
$\tau_{c,m}(\psi)$ choose a uniform phase v of c and
record its exponent sequence and the marks
$\psi(v_j)Z_j$, with Z drawn from Haar probability on
$G_{v,m}$. Conditional on $\psi$ this is a probability
measure. Then the empirical measure converges in law
on the selected subsequence to
$$
 \boxed{\displaystyle
  \left(\nu-\sum_{c,m}\lambda_{c,m}\sigma_c\right)\otimes B
                      +\sum_{c,m}\lambda_{c,m}\tau_{c,m}(\psi).}  \tag{6}
$$
Indeed the expectation on $G_{v,m}$ of a monomial e
is one exactly if $m\le m_v(e)$ and zero otherwise
for nonzero e, by (2). Summing the increments of w
recovers precisely (3) for unit weights. For a mixed
test of a finite exponent pattern, §3 shows that on
the contributing phases the pattern is the one at v
up to negligible mass. Character values on any fixed
list of signed rational p-units converge jointly to
their $\psi$ values, by testing exact multiplicative
relations as in RATIONAL §2. The same compactness and
cylinder argument as [BLOCKS §2](BLOCKS.md) now gives
(6). See [DEPTH](DEPTH.md) for the restrictions on
these weights and the converse at two when $k=o(N)$.

In particular independent Haar marks on the entire
exponent law require **every** $w_{c,m}=0$. For if
$w_{c,m}>0$, take a phase v of c and choose a nonzero
integer pattern on m positions solving the first $m-1$
homogeneous rational equations of (2). Such a pattern
exists by dimension. Its coefficient in (6), before
averaging $\psi$, is a sum of rational character values
with nonnegative weights, including one at least
$w_{c,m}/r_c$. Its expected squared modulus is at least
$(w_{c,m}/r_c)^2$ by rational orthogonality. Thus some
nonconstant mark monomial persists. Sufficiency follows
immediately from (6).

## 5. Arbitrarily high orders and primitive characters

In (1) one can prescribe any integer $m\ge2$. Take the
integer exponents $e_j$ as the coefficients in increasing
order of
$$
                  \prod_{l=1}^{m-1}(4^l X-3^l) .
$$
At one we have $d_j=(3/4)^j$, so (2) gives exactly order m.
The corresponding m-term mark monomial on the same paths
converges in mean square to $1-1/m$ for both prime powers.

All results in this note also hold for a uniform
**primitive** character of conductor $p^k$. For $k\ge3$
these have proportion $1-1/p$ of the full character
group. The mean-square errors thus remain small after
conditioning. On fixed rational units the joint limiting
law is the same, since the primitive average is the
difference of the full character sums at levels k and
$k-1$, divided by the number of primitive characters.
Every fixed nonidentity rational monomial is eventually
nonidentity at both levels. This proves the claim.
