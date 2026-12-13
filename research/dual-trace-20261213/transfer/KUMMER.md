# A finite-field realization of the complete cycle determinant

**PROPOSED written theorems.** For one prescribed positive block
alphabet we construct a product of Kummer $L$-polynomials over a
finite field of characteristic three. Its reduction at one prime
over 3 recovers the **entire** polynomial counting ordinary
integer cycles. Replacing the inverse roots by $3^e$-th powers
gives a comparison modulo the $(e+1)$-st power of that prime.
In the limit it recovers the ratio of the two values of
$\mathcal F_3$ in [LIFTS.md](LIFTS.md) specified below.

The starting map is the fixed skew product
$$
                   (X,u)\longmapsto (X^2,u+Xu^3).
$$
Averaging over the square-root fibers reads the forward Collatz
orbit. A two-variable Cartier operator reads the full inverse
tree with the odd count marked. Both use the same iterate of
this skew product.

The comparison yields a congruence between traces. Bounding
the ordinary unit roots to exclude nonstandard cycles is **OPEN**.

## 1. The map and its two readings

Use the shortcut map $T(2x)=x$, $T(2x+1)=3x+2$. Write
$Q_j(x)$ for the number of odd inputs in the first j steps.
Throughout, exponents of monomials are ordinary integers.
Over $\mathbb F_3$ write the j-th iterate as
$(X^{2^j},L_{j,X}(u))$. Then
$$
 \begin{aligned}
  L_{0,X}(u)&=u,\qquad
  L_{j+1,X}(u)=L_{j,X}(u)+X^{2^j} L_{j,X}(u)^3,\\
  L_{j,X}(u)&=\sum_{r=0}^j P_{j,r}(X) u^{3^r},\\
  P_{j,r}(X)&=\sum_{\substack{w\in\{0,1\}^j\\|w|_1=r}} X^{C_w},
       \qquad C_w=\sum_{l=1}^r 2^{i_l}3^{r-l}.                    \tag{1}
 \end{aligned}
$$
Here $0\le i_1<\cdots<i_r<j$ are the one positions in chronological
order. Indeed appending a zero keeps the digit and appending a one
maps $C\mapsto 3C+2^j$. We use the same $P_{j,r}$ over the integers
when evaluating complex roots of unity.

For an integer x and nonzero X in the algebraic closure of
$\mathbb F_3$,
$$
       2^{-j}\sum_{Y^{2^j}=X} L_{j,Y}(Y^x u)
                 =X^{T^j x} u^{3^{Q_j(x)}} .                        \tag{2}
$$
The roots exist and are distinct. The average selects precisely
the words with $2^j\mid3^r x+C_w$. The first bit e must have
the parity of x by reduction modulo two. Substituting the resulting
$T(x)$ and continuing proves uniqueness and the formula.

For the reverse reading define
$$
         \Omega_{j,y}=X^{-2^j y}L_{j,X}(u)\,\frac{dX}{X}\wedge
                                              \frac{du}{u}.
$$
On a Laurent monomial times this logarithmic differential, Cartier
$\mathcal C$ divides **both** exponents by 3 if possible and
returns zero otherwise. Coefficients here belong to $\mathbb F_3$.
For every $j\ge0$ and integer y,
$$
       \mathcal C\Omega_{j,y}
            =\sum_{\substack{1\le d\le j\\3\mid 2^d y-1}}
                         \Omega_{j-d,(2^d y-1)/3}.                   \tag{3}
$$
In fact $L_{j,X}=u+\sum_{l<j} X^{2^l}L_{l,X}^3$.
The first term is killed even at $j=0$ by the exponent of u.
For the other terms put $l=j-d$. The surviving exponent of X
is shifted by $-2^l(2^d y-1)/3$. This proves (3), with a
genuine odd predecessor followed by $d-1$ halvings in every term.

In particular, suppressing the common logarithmic differential
before extracting the indicated coefficient,
$$
 [u]\,\mathcal C^r\Omega_{j,y}
       = \sum_{\substack{T^j x=y\\ Q_j(x)=r}} X^{-x}.                \tag{4}
$$
This also follows directly from (1) by selecting the exact grade r
and using $3^r x+C_w=2^j y$. There is no cancellation since a
given x has only one word. If $y>0$ all these x are positive by
sign preservation of nonpositive integers.

## 2. The determinant comparison

Fix $1\le q<n$, $a=3^q<b=2^n$, $P=P_{n,q}$, $D_d=b^d-a^d$,
and $R=\max_w C_w/(b-a)$ at that grade. As in
[PRIME.md](PRIME.md), write
$$
 U_m(x,y)=[X^{by-ax}]P(X)^m,\qquad
           F_m(z)=\det(I-zU_m)
$$
on the integers $x,y\in[-mR,mR]$. The matrix $U_1$ is a partial
function and its cycle polynomial $F_1$ has degree at most
$\lfloor R\rfloor$ since every periodic vertex is positive.

Choose any cutoff $H\ge1$. On complex roots of unity of order
prime to six let r send $\zeta$ to $\zeta^{a/b}$, using modular
inversion on each order. The fixed set of $r^d$ is $\mu_{D_d}$.
Let $\mathscr O_H$ be all its orbits of size at most H.
Take $Q=3^M$ with $M>n$ and $D_d\mid Q-1$ for $1\le d\le H$.
This is possible since $3\nmid D_d$. Fix an isomorphism
$\chi:\mathbb F_Q^\times\to\mu_{Q-1}\subset\mathbb C^\times$ and
extend by $\chi(0)=0$. In $A=\mathbb Z[\mu_{Q-1}]$, reduction
via $\chi^{-1}$ on roots defines a homomorphism onto $\mathbb F_Q$
with prime kernel $\mathfrak p$. Indeed a primitive $(Q-1)$-st root
in the field satisfies the corresponding cyclotomic polynomial as
$3\nmid Q-1$. Write $\bar\zeta$ for the reduction of $\zeta$.

For $\zeta$ in any of these orbits, define on nonzero field
elements
$$
 G_\zeta(u)=L_{n,\bar\zeta}(u)/u^a,\qquad
 S_s(\zeta)=\sum_{u\in\mathbb F_{Q^s}^\times}
           \chi\!\left(N_{\mathbb F_{Q^s}/\mathbb F_Q}
                              (G_\zeta(u))\right).
$$
Define the Kummer series
$$
       \mathcal L_\zeta(t)=\exp\!\left(\sum_{s\ge1}S_s(\zeta)
                                                      t^s/s\right).
$$
It is a polynomial in $A[t]$ of degree at most $3^n-1$, as shown
in §3.

For a polynomial $f(t)=\prod_i(1-\alpha_i t)$ of constant term one,
write $\psi_m f=\prod_i(1-\alpha_i^m t)$. A tensor product
$\boxtimes_j f_j$ uses as its inverse roots all products formed by
taking one inverse root from each factor, with multiplicities.
These operations are integral polynomials in the input coefficients
by symmetry in each group of roots. One can pad by zero inverse
roots without changing the results.

For $e\ge0$ put
$$
 \mathcal K_{H,e}(t)=
    \prod_{O\in\mathscr O_H}
       \left(\boxtimes_{\zeta\in O}\psi_{3^e}
                  \mathcal L_\zeta\right)(t^{|O|}).
$$

**Theorem.** For all the choices above one has
$$
 \boxed{\displaystyle
         \mathcal K_{H,e}(t)\equiv
          \frac{F_{3^e}(bt)}{F_{3^e}(at)}
                       \pmod{\mathfrak p^{e+1},\,t^{H+1}}.}         \tag{5}
$$
In particular, for $H\ge\lfloor R\rfloor$ the complete ordinary
cycle polynomial is the reduction of the truncation through H of
$\mathcal K_{H,0}(bz)$, since $a\equiv0$ and $b^2\equiv1\bmod3$.
This includes all multiplicities in the polynomial over
$\mathbb F_3$. The degree of $F_1$ is preserved because each
directed cycle of length l contributes the factor $1-z^l$.
This avoids loss of cycles of length divisible by 3 which can
occur when using traces alone.

For fixed H the truncations of $\mathcal K_{H,e}$ converge
$\mathfrak p$-adically as $e\to\infty$ to the truncation of
$\mathcal F_3(bt)/\mathcal F_3(at)$ by (5) and
[LIFTS.md, §1](LIFTS.md). No compatibility of the choices of Q
across different cutoffs is required for (5).

## 3. Interpolation on the Kummer side

Fix $\zeta$ and put $B(u)=L_{n,\bar\zeta}(u)/u$.
This polynomial has degree $3^n-1$ and constant term one by (1).
For monic $h\in\mathbb F_Q[u]$ of degree l with $h(0)\ne0$, set
$$
 V(h)=\prod_{h(\gamma)=0}G_\zeta(\gamma)
      =((-1)^l h(0))^{1-a}\operatorname{Res}(h,B)
          \in\mathbb F_Q ,
$$
using multiplicities throughout. This is multiplicative on such h.
The product over monic irreducibles other than u of
$(1-\chi(V(h))t^{\deg h})^{-1}$ is $\mathcal L_\zeta$.
Indeed the logarithmic coefficients group the points of
$\mathbb F_{Q^s}^\times$ by degree dividing s, with the norm
from an extension taking exactly the repeated power. Thus
$$
       [t^l]\mathcal L_\zeta
            =\sum_{\substack{h\text{ monic of degree }l\\h(0)\ne0}}
                           \chi(V(h)).                             \tag{6}
$$

For $l\ge3^n$, the polynomials h range uniformly modulo $uB$
before imposing $h(0)\ne0$. The coordinates $h(0)$ and $h\bmod B$
are independent by the Chinese remainder theorem. At fixed l,
$\operatorname{Res}(h,B)$ depends only on $h\bmod B$ by reversing
the resultant. The character in $h(0)$ with exponent $1-a$
sums to zero over nonzero values because $0<a-1<Q-1$.
This proves polynomiality.

Now reduce (6) modulo $\mathfrak p$. For $l\ge2$ hold all
coefficients of h fixed except its linear coefficient.
The resultant is a polynomial in that coefficient of degree at
most $\deg B=3^n-1$, by multiplying the evaluations at the roots
of B. The factor using $h(0)$ is fixed. Every polynomial of
degree below $Q-1$ sums to zero on $\mathbb F_Q$ including the
constant term, so (6) vanishes modulo $\mathfrak p$.
For $l=1$ sum (1) divided by $u^a$ over nonzero u. Since
$|3^j-a|<Q-1$ for $0\le j\le n$, only $j=q$ survives and
the field sum of 1 there is $-1$. Hence
$$
             \mathcal L_\zeta(t)\equiv1-P(\zeta)t
                                        \pmod{\mathfrak p}.         \tag{7}
$$
This proves an assertion about every coefficient, including
degrees divisible by the characteristic.

As a direct trace check, reducing the norm inside $S_s$ raises
$G_\zeta$ to the power $1+Q+\cdots+Q^{s-1}$. The exponents of u
in its expansion are
$$
                 \sum_{i=0}^{s-1}(3^{j_i}-a)Q^i ,
                   \qquad 0\le j_i\le n .
$$
Their moduli are strictly less than $Q^s-1$. A surviving exponent
must be zero. Reducing modulo Q and iterating forces every
$j_i=q$. It follows that $S_s(\zeta)\equiv-P(\zeta)^s\bmod
\mathfrak p$. This check alone would leave the coefficient
ambiguity removed by (6).

### Powers and lifting

For any fixed coefficient index i, the i-th coefficient of
$\psi_3 f$ in terms of the coefficients $c_j$ of f has the form
$$
                         c_i^3+3\,W_i(c)
$$
with an integral polynomial $W_i$. Indeed the formula in inverse
roots is symmetric, and reduces to the coefficient cubed in
characteristic three. The elementary symmetric polynomials are
algebraically independent over $\mathbb F_3$, so divisibility of
the difference by 3 holds in the coefficient polynomial ring
itself. Thus if inputs agree modulo $\mathfrak p^v$, $v\ge1$,
their images under $\psi_3$ agree modulo $\mathfrak p^{v+1}$
by the binomial expansion and $3\in\mathfrak p$. Iterating (7)
gives
$$
       \psi_{3^e}\mathcal L_\zeta(t)\equiv
                    1-P(\zeta)^{3^e}t\pmod{\mathfrak p^{e+1}}.      \tag{8}
$$
Applying $\psi_m$ preserves congruences, since its coefficient
polynomials are integral. In particular
$$
              S_s(\zeta)\equiv -P(\zeta)^s
                                      \pmod{\mathfrak p^{1+v_3(s)}}
                                                                    \tag{9}
$$
by comparing linear coefficients, since the s-th power sum of
the inverse roots is $-S_s$.

## 4. Closing the orbit product

For each orbit O put $B_O=\prod_{\zeta\in O}P(\zeta)$.
For every positive m the characteristic-zero identity
$$
      \prod_O (1-B_O^m t^{|O|})=\frac{F_m(bt)}{F_m(at)}               \tag{10}
$$
holds as formal power series with the left product over all finite
r-orbits on roots of order prime to six. Each coefficient uses
only finitely many orbits. Indeed by the complete character
calculation of [BOUNDARY.md, §1](BOUNDARY.md),
$$
  \sum_{|O|\mid d}|O| B_O^{md/|O|}
     =\sum_{\zeta^{D_d}=1}
           \left(\prod_{i<d}P(r^i\zeta)\right)^m
     =D_d\operatorname{tr}(U_m^d).
$$
The first and last quantities are exactly the d-th coefficients
of the negative logarithmic derivatives, multiplied by t, of
the two sides of (10). Constant terms one give (10) in
characteristic zero. Reduction of **the identity of series**
is legitimate since both sides are integral. Reducing just
the logarithmic derivatives would be insufficient.

In (8), tensor over the elements of each orbit and use (10) at
$m=3^e$. Orbits longer than H do not affect the truncation.
This proves (5). There is also the following trace version, for
$d\le H$ and $s\ge1$, by (9):
$$
   (-1)^d\sum_{\zeta^{D_d}=1}\prod_{i<d} S_s(r^i\zeta)
       \equiv D_d\operatorname{tr}(U_s^d)
                                   \pmod{\mathfrak p^{1+v_3(s)}}.    \tag{11}
$$
Here the product uses d entries even if the orbit is shorter.

## 5. What transfers

The two-trace comparison over extensions and the interpolation
of free coefficients are inspired by
[Lichtman, §§2 and 4](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
The monic polynomial variable in (6) is genuinely over a finite
field and the map in (1) reads the actual Collatz carries. The
comparison with the ordinary polynomial is local at the chosen
prime over 3. An estimate of complex absolute values of the
finite-field sums would not by itself bound $F_1\bmod3$. Also Q
can be very large as H grows. For the critical alphabets $5n<8q$,
one still needs the truncation in (5) at $e=0$ to reduce to 1
through $H=\lfloor R\rfloor$ whenever this is positive.

[The Lean arithmetic](Kummer.lean) checks the separated exponents
test in §3 and the integer lifting step for maps of the displayed
cubic form. [The Python checks](check_kummer.py) exercise the forward and
inverse readings, finite-field norm sums through a power of 3,
coefficient interpolation, and the orbit determinant on small
examples. They are finite controls. The general statements are
written proofs. From the repository root with Lean 4.36.0 and
Python 3 use

```sh
lean -DwarningAsError=true research/dual-trace-20261213/transfer/Kummer.lean
python3 -B research/dual-trace-20261213/transfer/check_kummer.py
```
