# Perfect powers on an arbitrary positive orbit

**PROPOSED written theorem.** Use positive odd integers with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, without any growth or
distinctness assumption. Let $H_i=\log_2 x_i$. Write
$w(H)=\sqrt{H\log_2(2+H)}$.

Fix a squarefree integer polynomial f of degree $d\ge1$. Call a
rational number periodic if a nonempty word of the affine maps
$u\mapsto(3u+1)/2^a$, $a\ge1$, sends it to itself. Either sign
is allowed. Assume only that **if f is linear, its root is not
periodic**. In particular $f(U)=U$ works, since every nonempty
word has positive intercept. All degree-two and higher squarefree
polynomials are allowed, even $(U-1)(U+1)$.

For every finite odd path of N states, every integer $D\ge1$,
and every fixed integer $k\ge2$ we propose the uniform bounds
$$
 \boxed{\qquad
 \begin{aligned}
  \sum_{\{i:\ |f(x_i)|\in D\mathbb Q_{>0}^{\,k}\}} H_i
     &\ll_f N+H_0,\\
  \sum_{\{i:\ |f(x_i)|=D u^m,\ \exists\,u,m\in\mathbb Z,\ u\ge1,\ m\ge2\}}
       w(H_i)
     &\ll_f N+H_0 .
 \end{aligned}\qquad}                                             \tag{1}
$$
The second sum counts each date once. The power exponent can
change *at every date*. The same D is used throughout each test.
For the first bound one can even allow any positive rational D,
and all implied constants are independent of k. Section 4 gives
finite counterexamples if f has degree one with periodic root.

In particular on **any fixed escaping positive orbit**, perfect
powers among the odd states have density zero. This holds also
for the values of each f above. On **any cycle** of minimum s and
least odd period P, the number of such dates per lap is
$O_f(P/w(\log_2 s))$, or $O_f(P/\log_2 s)$ for one fixed exponent,
as $s\to\infty$. There is no restriction on the maximum height.
For the cycle result repeat laps and divide by their number.
For the escape result raise the floor on a tail and divide by
the length. An orbit with very few perfect powers is still
possible.

The first estimate uses the elementary argument of
[CLASSES](CLASSES.md). For the second, a simpler elementary
variant with $\log_2(2+H)$ in place of $w(H)$ follows already
from Chebyshev's prime count, up to adding a constant per date.
The stronger form uses the classical Baker–Wüstholz theorem
on linear forms in logarithms. No December preprint is assumed.
Compare the broader but conditional radical bounds in
[PR 235, MARKS](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/MARKS.md)
and [ROOTS](../cycles/ROOTS.md). A periodic rational root is an
obstruction there even in higher degree. Here the power test
concerns the entire polynomial.

## 1. Short intervals on the division clock

Use base-two logs except in the linear form below. Begin at
$X=x_0$, $H=\log X$ large. Put $A_i=\sum_{j<i}a_j$,
$C_i=\sum_{j<i}3^{i-1-j}2^{A_j}$. For integer $L\ge1$ restrict
to $A_i\le L$. Then $i\le L$ and
$$
   x_i=T_i(X),\qquad
   T_i(U)=\lambda_i U+2^{-A_i}C_i,\qquad
   \lambda_i=3^i2^{-A_i},\qquad H-L\le H_i\le H+L .
$$
Take $L=\lfloor cH\rfloor$ with $c>0$ sufficiently small
depending only on f, decreasing c when needed below. In all
bounds of the form $2^{O_f(L+1)}$ the implied constants are
independent of c.

Writing a for the leading coefficient of f, form the monic
polynomials
$$
       P_i(U)=\frac{f(T_i(U))}{a\lambda_i^d}.
$$
They have rational coefficients with common denominator
$B=|a|3^{dL}$ and coefficients of magnitude $2^{O_f(L+1)}$
or less. This follows by expansion and $C_i\le6^L$.
Their root sets are distinct. Indeed equality for $i<j$
would make $T_j\circ T_i^{-1}$ permute the roots of f.
That map is the intervening word. Its positive slope differs
from one, so its only finite orbit is its fixed point. This
would force $d=1$ with periodic root.

We will also need that no two $P_i(X)$ agree. Their nonzero
difference after multiplying by B has integer coefficients
of magnitude at most $2^{O_f(L+1)}$. Any root has magnitude
at most $2^{O_f(L+1)}$ by the elementary polynomial root bound.
This is less than X for small enough c and large H. The same
argument on $T_i-T_j$ proves distinctness of the states in
this window.

## 2. At most seven hits for one power class

It suffices to consider $k=p$ prime by taking a prime factor.
All values of $f(x_i)$ have the sign of a and absolute value
between 1 and $2^{O_f(H)}$. If p is larger than a suitable
constant times H, two positive values in one pth power class
would be equal, by bounding each prime valuation. Absolute
values of f are strictly increasing at large positive arguments,
so this gives at most one hit. Hence take $p\ll_f H$.

Suppose there are eight hits. On the union of the roots of
the eight $P_i$, form the eight incidence vectors of their
root sets over $\mathbb F_p$. They are distinct nonzero binary
vectors. If their rank were at most three, projection to at
most three pivot coordinates would be injective on their span,
leaving at most seven nonzero binary vectors. Select four
linearly independent vectors, and retain the corresponding
four dates I.

Take integers $0\le e_i<p$ on I, not all zero, with
$$
          \sum e_i=\sum i e_i=\sum A_i e_i=0\pmod p.
$$
Such a vector exists by dimension. The product
$\prod_{i\in I}P_i(X)^{e_i}$ is a positive rational pth power,
since the four absolute values belong to one class, the common
factor $|a|$ is raised to a multiple of p, and the powers of
two and three in the leading factors also cancel modulo p.
But the **polynomial** $\prod P_i^{e_i}$ has some root whose
multiplicity is not divisible by p by the independence of
the incidence vectors and squarefreeness. At least one such
root is nonzero, since the total degree is divisible by p.

We give details of the separation for rational coefficients.
Set
$$
   b=d\sum e_i/p\in\mathbb Z,\qquad Q_i(t)=t^d P_i(1/t),\qquad
   F(t)=\prod_{i\in I}Q_i(t)^{e_i/p}
           =\sum_{n\ge0} f_n t^n,\qquad F(0)=1.
$$
Now $b\le4d$, and F is not a polynomial by the nonzero root
just found. Put $R=\prod Q_i$ and
$S=\sum(e_i/p) Q_i'\prod_{j\ne i}Q_j$. Then $RF'-SF=0$.
As in [CLASSES §1](CLASSES.md), applying that operator to the
Taylor polynomial through b shows that the next nonzero term
has index $J\le b+4d$. Indeed its derivative gives order
$J-1$ in a nonzero polynomial of degree at most $b+4d-1$.

The coefficients satisfy
$$
      B^n p^n n! f_n\in\mathbb Z,\qquad
      |f_n|\le 2^{O_f(n(L+1))}\quad(n\ge1).
$$
For the first claim expand each binomial in $Q_i-1$. At order
n, the total number of factors of the $Q_i-1$ is at most n.
Their denominators divide the corresponding powers of B,
and the binomial denominators divide $p^n n!$ in product.
For the second claim, on a circle of radius $2^{-C_f(L+1)}$
with $C_f$ sufficiently large every $Q_i$ is within $1/2$
of one. There the chosen branches are bounded absolutely,
so Cauchy's estimate gives the claim. It follows that
$$
  0<\left|X^bF(1/X)-\sum_{n\le b} f_n X^{b-n}\right|
                            \le 2^{-H+O_f(L+1)} .                 \tag{2}
$$
For strict positivity use $|f_J|\ge2^{-O_f(L+\log(2H))}$
and the tail after J bounded by $2^{-H+O_f(L+1)}$ times
$X^{-J}$ before multiplying by $X^b$. These bounds hold
by first choosing c small enough and then H large.

The first term of (2) is the positive rational pth root of
$\prod P_i(X)^{e_i}$. Its denominator divides $B^4$, since
multiplication by $B^{4p}$ clears the product denominator.
The second denominator divides $B^b p^b b!$. Therefore their
strictly positive difference is at least
$2^{-O_f(L+\log(2H))}$, contradicting (2). This gives the
seven-hit bound.

## 3. A pair with large exponents

For the second test, dates with $u=1$ cost at most one
per window by strict increase of $|f|$ on large arguments
and distinctness of states. On the other hits take prime
divisors of the exponents and absorb the remaining powers
into the roots. Consider two dates $i<j$ with
$$
        |f(x_i)|=D u^p,\qquad |f(x_j)|=D v^q,\qquad u,v\ge2,
$$
where $p,q$ are primes. They may coincide. The leading term
estimate $P_\ell(X)=X^d(1+O(2^{-H+O_f(L+1)}))$ and the
distinctness of their evaluations give, with natural logs,
$$
  0<|\Lambda|
   =|q\ln v-p\ln u-d(j-i)\ln 3+d(A_j-A_i)\ln 2|
       \le 2^{-H+O_f(L+1)} .
$$
Indeed the signed linear form is $\ln(P_j(X)/P_i(X))$.
The common D cancels.

We use Baker–Wüstholz, *Logarithmic forms and group varieties*,
J. reine angew. Math. **442** (1993), 19–62, in its fixed
four-logarithm consequence for positive rational integers.
A nonzero integer combination of the logs of four integers
$\alpha_r\ge2$ with coefficients of absolute value at most
$B_1\ge2$ satisfies
$-\ln|\Lambda|\ll (\ln B_1)\prod_r\max(1,\ln\alpha_r)$.
Here the coefficients are $O_f(H)$, $\log u\ll_f H/p$ and
$\log v\ll_f H/q$. Comparing the two bounds gives
$$
                         pq\ll_f H\log(2+H).
$$
Consequently **all but at most one** chosen prime exponent
are $O_f(\sqrt{H\log(2+H)})$. By Chebyshev's upper estimate
for the number of primes and §2, the window contains
$O_f(\sqrt{H/\log(2+H)})$ hits, counting also $u=1$.
If the linear form estimate is omitted, all chosen primes
are still $O_f(H)$, giving $O_f(H/\log(2+H))$ hits.

Each of the weighted sums in (1) thus costs $O_f(H)$ on this
window. For bounded H process one date at bounded cost.
Continue at the first unused date, charging to the clock
through the jump to the following window, with the final
window charged to $N+H_0$ as in [CLASSES §3](CLASSES.md).
This proves (1).

## 4. The linear exception

Let the root $\theta$ of f be fixed by a nonempty word of
length t and clock A. Its value is an odd numerator over
the odd denominator $2^A-3^t$ before reduction. Each
intermediate rational is a 2-adic unit by applying the
inverse maps $u\mapsto(2^a u-1)/3$ backwards. Write b for
the positive reduced denominator of $\theta$. Choose a fixed
integer $X_*>\max(1,\theta)$ and put $D=|f(X_*)|$. For fixed
$k\ge2$ and arbitrarily large R let
$$
   B'=A k R\varphi(b),\qquad
   x_0=\theta+2^{B'}(X_*-\theta).
$$
Here $\varphi(1)=1$. This is integral by reduction modulo b.
The prescribed word repeated R times is realized exactly.
At each intermediate date the prescribed affine image is
dyadic rational and its difference from the corresponding
2-adic unit has 2-order at least $B'-AR\ge1$. Thus the
image is an odd integer, positive by forward iteration.
In particular every division exponent is exact.

For every $0\le m\le R$ we have
$$
                   |f(x_{tm})|=D\,3^{tm}2^{B'-Am}.
$$
When $k\mid m$ these are D times positive integral kth powers.
Their log heights $H_{tm}$ are $\gg R$ and there are $\gg_k R$
of them, whereas the number of dates plus $H_0$ is $O_{f,k}(R)$
for this fixed word. Both uniform estimates fail. This is a
family of finite witnesses, with no claim of one infinite
trajectory exhibiting the obstruction.

## 5. Uniformity above a floor

For each fixed degree bound d there is a constant $\eta>0$
such that the implied constants in (1) can be taken to
depend only on d whenever $x_i\ge s$ throughout and the
integer coefficients of the one chosen f have absolute value
at most $s^\eta$. Assume s large and retain the squarefreeness
and periodic-root hypotheses. In particular this permits
choosing f after seeing an entire primitive lap, with s its
minimum and with no size restriction above s.

Indeed on each clock window the claim $2^{O_f(L+1)}$ in §1
can throughout be replaced by $2^{O_d(L+1+\eta H)}$, by the
same explicit denominator and expansion. The fixed sign,
strict increase in absolute value and nonvanishing on all
large states are uniform by the elementary root bound
applied to f and its derivative. The same replacement in §2
works for B and all coefficients, with the Cauchy radius now
$2^{-C_d(L+1+\eta H)}$. The degree bounds on b and J are
unchanged. For §3, the relative error becomes
$2^{-H+O_d(L+1+\eta H)}$, and $\log|f(x_i)|\ll_d H$
still holds. Thus the inequalities in §§1–3 have the same
strict margins by choosing c and $\eta$ sufficiently small
in terms of d. This asserts uniform constants for one chosen
polynomial, without summing over a family.

### Checks

Run `python3 -B check_powers.py` here with assertions enabled.
It checks 512 rational root lists and their monic
normalizations, tests the rank bound on the incidence
matrices at four primes, and constructs 156 examples of §4.
These are exact finite tests of identities and constructions.
The separation and logarithmic estimates in the proof are
written arguments.
