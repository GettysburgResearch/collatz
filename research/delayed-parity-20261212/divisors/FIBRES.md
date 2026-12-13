# A power saving for every power class of a polynomial value

**PROPOSED written theorem.** Let $2^{a_i}x_{i+1}=3x_i+1$ on
N positive odd integers with $a_i\ge1$, all $x_i\ge s$, and
$N\ge s^\epsilon$. Take $s\to\infty$ and put $H=\log_2 s$.
Fix $\epsilon>0$, $C\ge2$, an integer degree bound d and
$0<\tau<1$. We use the classical finite Diophantine type
of $\gamma=\log_2 3$, via
[G26](../grid/SHORT_PERIODS.md). The nonlinear case also
uses the elementary ideal theory of number fields, including
Minkowski's bound and Dirichlet's unit theorem. All bounds
are uniform in the choices below for fixed $\epsilon,C,d,\tau$.

Let f be a nonconstant squarefree integer polynomial of degree
at most d, with coefficients bounded by $s^C$ in absolute value.
Assume the absolute discriminant of its splitting field is at
most $s^\kappa$ for sufficiently small fixed $\kappa>0$. For
example f can split into rational factors with no further size
restriction within the coefficient bound, or be obtained by
any rational affine change of variable from a fixed polynomial.
Section 2 allows all f of sufficiently small power-law height.
Test the dates with

* $x_i\le s^{2-\tau}$ in degree one,
* $x_i\le s^C$ in degrees two and higher.

There exist $\xi,\eta,\delta>0$ with both of the following
properties.

1. For every integer $k\ge2$ and $D\in\mathbb Q_{>0}$,
   $$
     \#\{i\text{ tested}:\ |f(x_i)|\in D\mathbb Q_{>0}^{\,k}\}
                                  \ll Ns^{-\xi}.                 \tag{1}
   $$
2. Choose at most $H^{1+\eta}$ primes S. Outside $O(Ns^{-\xi})$
   tested dates, $f(x_i)\ne0$ and **simultaneously for all integers**
   $k\ge2$,
   $$
    \boxed{\displaystyle
       \prod_{\substack{\ell\notin S\ {\rm prime}\\
                   k\nmid v_\ell(f(x_i))}}\ell >s^\delta .}        \tag{2}
   $$
   Each prime is counted once. In particular the odd valuations
   alone outside S contribute this much to the radical. The
   gcd of the positive valuations outside S is one.

One can choose f and S after seeing the path, keeping them the
same on the tested dates. For primitive cycles take N equal to
one odd period as in G26 §1. There is no hypothesis on the
period or the number of higher states.

[Lichtman, §5](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
isolates the primes with odd valuation in a derivative outside
a fixed bad set and controls the number of derivatives giving
one such prime product. We use a congruence on the integer
root for affine f, a difference of roots in a bounded-degree
field for nonlinear f, and a short list of admissible power
classes to allow the moving prime set. This also strengthens
the type of information in [PRIME_POOLS](../cycles/PRIME_POOLS.md)
under additional hypotheses. Its upper bound counts valuations
with multiplicity and permits arbitrary primitive polynomials.

## 1. One affine class

Fix $\nu>2$ with $\|t\gamma\|\gg t^{1-\nu}$ for positive
integers t. Fix
$$
       0<a<\min(\epsilon/2,1/(8\nu),\tau/16).
$$
Partition the path into intervals of T dates with
$s^a\le T\le 3s^a$. There are no repeats in one interval.
Indeed a repeat at gap t requires $\|t\gamma\|\ll t/s$ by
multiplying the steps, implying $t\gg s^{1/\nu}$.

It suffices in (1) to treat primes $p\mid k$ in place of k.
Use the unique positive integer A representing the class of D
modulo rational pth powers with all prime exponents less than p.
At a hit,
$$
                     |f(x_i)|=A y^p,\qquad y\in\mathbb Z_{>0}.
$$
This follows by reducing the valuations of the integer on
the left. Choose $C_1$ fixed so $|f(x)|\le s^{C_1}$ throughout
the test range, e.g. $C_1=(d+2)C+1$. For $p>4C_1/a$, there are
at most $s^{a/4}$ values of y. Each gives at most $2d$ values
of x in one interval. This gives a power saving for all such
p in all degrees. In the rest of the proof p is bounded.

For degree one, divide f by its content, adjusting the given
rational class and taking A anew. Write $f(U)=uU+v$ with
$u>0$ and $\gcd(u,v)=1$, changing the sign if needed. Separate
the two signs of $f(x_i)=\pm A y^p$. Then $\gcd(u,Ay)=1$
and
$$
                      y^p\equiv \pm v/A\pmod u .
$$
This gives at most $(2p)^{\omega(u)}=s^{o(1)}$ residue classes
for y. For each odd prime power the unit group is cyclic,
and at two it is a product of at most two cyclic groups,
one of order at most two. For $u=1$ take a single class.
The bound on $\omega(u)$ follows from $u\le s^C$ and
$u\ge\omega(u)!$.

For hits of this sign the y values span at most
$(u s^{2-\tau}/A)^{1/p}$, by $|y-y'|^p\le |y^p-y'^p|$.
In one residue class write $y=y_0+uZ$ with $y_0$ one of
the hit values. Then
$$
             |Z|\le s^{1-\tau/2},\qquad
              u x_i+v=\pm A(y_0+uZ)^p.                           \tag{3}
$$
The factor u gained from the congruence permits a large slope.

Here are details of the use of G26 to rule out $T s^{-o(1)}$
such hits in a single interval. Bin x into octaves $[U,2U)$,
costing only $O(H)$ bins. For $t_i=\log_2(x_i/U)$
the formula and interval estimate of G26 §1 hold since the
rotation errors are $O(1/s)$ per date. In particular a
Dirichlet step $q\le s^{a/(8\nu)}$ has angular increment of
magnitude $s^{-\ell+o(1)}$ along a subsequence, $0<\ell\le a/8$,
and any interval of $t_i$ containing $T s^{-o(1)}$ hits has
width $s^{-o(1)}$ or larger. The polynomial relation (3)
defines an absolutely irreducible curve, since it is linear
in x with nonzero constant coefficient of x. It depends on
Z and has at most one hit per Z in this interval.

Apply G26 §§2–4 from the point where the polynomial for Z
is available, with $w=1-\tau/2$ and $U2^t$ in place of
$s2^t$. In detail, choose $r\ge2$ with $w<r\ell<1-a$,
possible by the choice of a. On the real branches
$Z=h(t)$ the polynomial in $2^t,Z$ has bounded degree
and arbitrary coefficients. Integrality and (3) give the
variation bounds $s^{a-o(1)}$ and $s^{w+o(1)}$ on the
monotone blocks of G26 §3. Its interpolation argument
uses just the interval estimate, the bounded degree
and these bounds. Hence for $T s^{-o(1)}$ retained hits
one has on the enclosing interval with the margins of §3
$$
      |h'|\le W s^{o(1)},\qquad |h^{(r)}|=W s^{\pm o(1)}
                     \quad(0<W\le s^{w+o(1)}).
$$
Along a progression of step q, replacing the times by their
unperturbed rotation gives errors $W s^{a-1+o(1)}$.
The rth divided difference has size $W s^{-r\ell+o(1)}$
and keeps its sign under these errors. On pieces of length
$s^\rho$ with $\rho<\ell$ and $w-r\ell+\rho r(r+1)/2<0$,
$r+1$ hits with the same rotation lift give a nonzero
integer determinant of magnitude $o(1)$ as in G26 §4.
There are boundedly many lifts per piece. This contradiction
gives a uniform power saving by the same subsequence argument,
also after summing over the $s^{o(1)}$ residue classes.

## 2. Two separated roots

Suppose $m=\deg f\ge2$. For bounded p we bound the number
of *integers* x in the test range lying in the prescribed
class by $s^{2\kappa+o(1)}$. Take $\kappa<a/8$.
This suffices for (1) by the interval reduction in §1.

Let b be the leading coefficient. The monic polynomial
$G(U)=b^{m-1} f(U/b)$ has integral coefficients and distinct
roots $\alpha_j$ in a field K of degree at most $d!$, the
splitting field of f. Its discriminant is a nonzero integer
of size $s^{O_{C,d}(1)}$, and the absolute values of all roots
are bounded by $s^{O_{C,d}(1)}$ by the elementary root bound.
If there is a hit, $A\le s^{C_1}$. Put $Y=bx$. Then
$$
             \prod_j (Y-\alpha_j)=\pm b^{m-1} A y^p .
$$
Outside the prime ideals over $bA\operatorname{disc}G$ the
factors are pairwise coprime, by the formula for the
discriminant. Thus the valuation of each factor is divisible
by p outside a set of $O_{C,d}(H/\log H)$ prime ideals,
using the same factorial bound as in §1.

For each factor $Y-\alpha_j$ there are at most
$s^{\kappa+o(1)}$ classes in $K^\times/K^{\times p}$.
Indeed the list of ideal valuations modulo p has
$s^{o(1)}$ possibilities. For a fixed list the ratio
between two factors on different hits has principal
fractional ideal $\mathfrak a^p$ for some fractional ideal
$\mathfrak a$. Its class in the ideal class group has at
most $h_K$ possibilities. Within each, ratios differ by a
pth power times a unit, giving $O_{d,p}(1)$ further classes
by Dirichlet's unit theorem. Minkowski's bound gives
$h_K\ll_d |\operatorname{disc}K|$, since each ideal class
has an integral ideal of norm $O_d(\sqrt{|\operatorname{disc}K|})$
and the sum of inverse squared ideal norms is at most
$\zeta(2)^{d!}$ by the Euler factors.

Fix these classes at two distinct roots $\alpha,\beta$.
Adjoin a pth root of each representative to K, obtaining
a field L of uniformly bounded degree. For every hit with
these classes there are $r,t\in L$ with
$$
     r^p=Y-\alpha,\qquad t^p=Y-\beta,\qquad
                     (r-t)\mid(\beta-\alpha)
                     \quad\text{in }\mathcal O_L.
$$
Indeed both elements are integral by their monic equations,
and the divisibility follows by subtraction. We have
$0<|N_{L/\mathbb Q}(\beta-\alpha)|\le s^{O_{d,p,C}(1)}$,
so the possible ideals $(r-t)$ number $s^{o(1)}$. For
instance the ordinary divisor count of this norm raised to
$[L:\mathbb Q]$ bounds the ideal divisor count by factoring
over each rational prime.

All conjugates of $r-t$ have absolute value at most
$s^{O_{d,p,C}(1)}$ and at least $s^{-O_{d,p,C}(1)}$ by
integrality of the nonzero norm. For a fixed ideal there
are $O((1+H)^{[L:\mathbb Q]})$ such generators uniformly
over L of bounded degree. Partition the logarithms of
the conjugate absolute values into unit boxes. Ratios
within one box are units with all conjugates bounded by
two in absolute value, so belong to a bounded finite
list by bounding coefficients of their monic polynomials.
For fixed nonzero $r-t$, the equation $r^p-t^p=\beta-\alpha$
gives at most $p-1$ choices for t, hence at most this many
x. This proves the claimed count.

Finally the splitting field condition is automatic for
integer coefficients of size at most $s^{\kappa'}$ for
sufficiently small $\kappa'>0$. Indeed the roots of G
are integral and bounded by $s^{O_d(\kappa')}$ for large s.
Some bounded integral linear combination generates K.
Choose coefficients from a fixed grid large enough to avoid
the finitely many hyperplanes where two embeddings give the
same value, at most $(d!)^2$ hyperplanes. Its discriminant,
a product of squared differences of conjugates, bounds the
absolute field discriminant by $s^{O_d(\kappa')}$.

## 3. Remove the primes in the pool

Take a uniform exponent $\xi_0$ from (1) before reducing it.
If (2) fails for k and $n=|f(x_i)|>0$, it fails for any
prime $p\mid k$. Indeed $p\nmid v$ implies $k\nmid v$.
There are only $O(H)$ p to test, counting one case for all
$p>C_1 H$, which retain every prime divisor of n. Let
$r\le s^\delta$ be the product of the retained primes outside
S. The class representative A of n modulo pth powers is
supported on $S\cup\{\ell:\ell\mid r\}$.

For fixed S and r, this union has size $O(H^{1+\eta})$.
For any $0<\sigma<1$ the number of possible A is at most
$$
      s^{C_1\sigma}\prod_{\ell\ \rm in\ union}
                    (1-\ell^{-\sigma})^{-1}
      \le s^{C_1\sigma}\exp(O_\sigma(H^{(1+\eta)(1-\sigma)})).
$$
This is the estimate of [PRIME_POOLS §2](../cycles/PRIME_POOLS.md)
obtained by ordering the available primes and bounding the jth
below by $j+1$. Choose $\sigma,\delta$ with
$C_1\sigma+\delta<\xi_0/2$ and then $\eta>0$ small enough that
$(1+\eta)(1-\sigma)<1$. Summing (1) over these A, all r and
the indicated primes proves (2) after decreasing the saving
exponent. Zeros of f cost $O_d(1)$ per interval of §1.
This completes the proof.

No step forces the product in (2) to have the full size of
$|f(x_i)|^{1-o(1)}$. For example the estimates do not rule
out values all of whose nonzero prime valuations are two
or three, with substantial contributions of both kinds.
