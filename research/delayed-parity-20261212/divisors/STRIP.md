# Middle frequencies down to a subpower wavelength

**PROPOSED written estimate.** Let w be any of the
fixed smooth weights in [MAYNARD (5)](MAYNARD.md)
with the stated strict support inequalities from
[SPLIT](../primes/SPLIT.md) or [SHARP](../primes/SHARP.md).
Use $N=2^L$, $\ell=\log N$, $E=\exp(L^{3/4})$,
$I\subset[cN,CN]$ any interval of length N for fixed
$0<c<C$. For some $b_0>0$ and each fixed $0<b<b_0$,
there is a $\delta>0$ with
$$
 \boxed{\displaystyle
   \left|\frac1N\sum_{x\in I}w(x)e(\beta x)\right|\ll E^{-\delta}
           \qquad\left(N^{-1+4b}\le|\beta|\le E^{-1/2}\right).}   \tag{1}
$$
Here $e(t)=\exp(2\pi i t)$. The estimate also holds for
the log-weighted prime indicator alone. This refines
MAYNARD (2) using the proof of
[BILINEAR](../primes/BILINEAR.md). Its underlying estimates
are elementary. One must avoid the crude maximum divisor
bound on this narrower scale.

## 1. The coefficient costs

Expand the smooth divisor sums and the allowed small
classes exactly as in MAYNARD §2. For an untested square
the modulus d is at most $N^{\theta_0}$ with $\theta_0<1$.
With a tested prime it is at most $N^\theta$ with
$\theta<1/2$ and is splittable as in SPLIT §1 with a
fixed positive margin. At the prime coordinate the
smooth factors are replaced by their value at zero on
the support of $\Lambda'$ before expansion. For that
case translate to the prime variable n, and otherwise
take $n=x$.

First fix one of the allowed classes modulo
$W_0=\prod_{p\le\log\log\log N}p=\ell^{o(1)}$. At all
other primes there are at most k allowed residues, and
on the tested prime these are units, as in MAYNARD.
For each modulus d the multiplicity of decompositions,
the number of classes and the absolute coefficient
sum cost at most
$$
                         O(\ell^{C_0}\tau(d)^{C_0})                \tag{2}
$$
for fixed $C_0$, since all divisors in the expansion
divide d. More particularly on a **single** class its
coefficient satisfies this bound, and the choices of
residue labels at any factor a of d cost at most
$\tau(a)^{C_0}$ by increasing $C_0$. The case of primes
alone has $d=1$ and no residue restrictions.

For tested primes replace $\Lambda'$ by $\Lambda$
after this expansion. The cost from higher powers
is $N^{1/2+o(1)}$. Indeed every contributing d divides
$W_0\prod_i(x+h_i)$, the only possibilities for n
are the prime powers, and every fixed power of the
divisor count is $N^{o(1)}$ on integers of polynomial
size. Use Vaughan's identity for $\Lambda$ in
[BILINEAR §3](../primes/BILINEAR.md#3-short-divisors)
with both cutoffs $N^{1/5}$.

For the bilinear term only, restrict to
$$
               \tau(d),\tau(m),\tau(l)\le E^\zeta,
                           \qquad n=ml,                          \tag{3}
$$
where $\zeta>0$ is a sufficiently small fixed constant
to be chosen last. The cost in (1) of the discarded terms
is $\ll\ell^{O(1)}E^{-\zeta}$. To check this, the sum
of the absolute weights at a given x, even with any
one of the three divisor factors inserted, is at most
a fixed power of $\ell,\tau(n)$ and
$\tau(\prod_i(x+h_i))$. This follows by the divisibilities
above and (2), and the elementary convolution bounds in
Vaughan's identity. The mean of any such product on I
is $\ll\ell^{O(1)}$ by Hölder, submultiplicativity for
divisor counts, and
$\sum_{v\le CN}\tau(v)^A\ll_{A,C} N\ell^{O_A(1)}$
from the Euler product. Thus insert the offending factor
divided by $E^\zeta$. These restrictions keep the m
and l coefficients separate and only cut down the set
of moduli. In particular every subsequent coefficient
or label multiplicity in the bilinear estimate costs
$\ell^{O(1)}E^{O(\zeta)}$ with fixed constants independent
of $\zeta$.

## 2. The short terms

Here is the version of [BILINEAR (3)](../primes/BILINEAR.md)
we use. With the same bounded number of variables and
exponents in $\{1,2\}$, assume for some fixed $c_0>0$
$$
     X\ge E^{c_0},\qquad |\alpha|\le E^{-c_0},\qquad
              X|\alpha|\prod_i U_i^{a_i}\ge E^{c_0}.
$$
Then
$$
    \mathbb E_u \min(1,1/(X\|\alpha\prod_i u_i^{a_i}\|))
                                               \ll E^{-\delta_1} \tag{4}
$$
for some fixed $\delta_1>0$, with the usual distance
to the nearest integer. This follows from BILINEAR (2)
by the same proof with $E^{\delta_1}$ in place of
$N^\delta$. Indeed an average exceeding $E^{-\delta_1}$
forces a fraction $\ge E^{-2\delta_1}$ of hits at radius
$E^{2\delta_1}/X$. For small enough $\delta_1$, (2)
there gives a multiplier $q\le E^{O(\delta_1)}$ with
$|q\alpha|<1/2$ and
$X|\alpha|\prod_i U_i^{a_i}\ll E^{O(\delta_1)}$,
a contradiction.

For an untested weight use the geometric sum on each
progression on I. At $d\asymp D$ the bound normalized
by $N/D$ is the minimum in (4) up to constants with
$X=N/D$, variable d, coefficient $\beta$.
The restrictions on $\beta$ and $D\ll N^{\theta_0}$
give (4). By Cauchy, (2) contributes a power of $\ell$
and at most halves the saving exponent, using the
second moment of that divisor bound over d. Thus the
short terms have the required saving. For the two
Vaughan terms with a free factor first require
$(u,d)=1$, where $u\le N^{2/5}$ is the product of
the short variables. The inner sum now has increment
$\beta du$ and length $O(N/(du))$. Remove a log
weight by partial summation. At $d\asymp D$, $u\asymp U$
use (4) with monomial du and $X=N/(DU)$, which is
at least a fixed power of N since $\theta<1/2$.
The u coefficient is $O(\ell)$ by $\sum_{v\mid u}
\Lambda(v)=\log u$. This proves the same bound. The
short $\Lambda$ term vanishes.

## 3. The bilinear term

We detail the changes in [BILINEAR §§4–5](../primes/BILINEAR.md).
Use the **whole** interval I, so the length H there is N,
and the frequency lower bound gives $|\beta|N\ge N^{4b}$.
Write $m\asymp M,\ l\asymp R$ as there, $MR\asymp N$.
Take the same choice $d=a d_2$ satisfying (4) there
with a fixed margin $\tau_0>0$, namely
$$
                 a\le R N^{-\tau_0},\qquad
                 a d_2^2\le M N^{-\tau_0}.
$$
Its existence is precisely the support calculation in
SPLIT §1 or BILINEAR §4. Dyadically use
$a\asymp A,\ d_2,d_2'\asymp B$, and put
$$
         K=N/(AM),\qquad X=N/(RAB^2),\qquad
         g=(d_2,d_2'),\qquad l'-l=ah .
$$
Both K and X are at least $N^{\tau_0/2}$. Use Cauchy
on $(a,r_a,m)$ as there, changing $r_a$ only through
the allowed residue choices. The m sum in the expanded
square must be over an interval in one progression.
For clarity, the m coefficient **including** the cutoff
in (3) on m was put into the first Cauchy factor.
Thus the second factor sums m on the full dyadic range
subject to the two product intervals and congruences,
with no divisor cutoff left on m. The resulting bound
is BILINEAR (6), with phase
$\beta a^2 d_2d_2'h/g$, and the reference size (7)
there is $N^2$.

The $h=0$ contribution is power-saving even including
(3), by the bound $(1+\log(2B))/K$ there. At
$h\ne0$ use the compatibility count of BILINEAR §5.
For $g>E^{1/8}$, the normalized estimate before
coefficient losses is now
$$
          O\left(\sum_{E^{1/8}<g\ll B}
                      g^{-1}(1/g+1/R)\right)
                         \ll E^{-1/8}+\ell/R .
$$
For smaller g use $d_2=g u,\ d_2'=g u'$.
Apply (4) with parameter $Xg$, coefficient $\beta g$,
monomial $a^2 u u'|h|$ and respective lengths comparable
to $A,B/g,B/g,K$. We have $|\beta g|\le E^{-3/8}$ and
$$
           Xg\,|\beta g| A^2(B/g)^2 K
                    \asymp |\beta|N\ge N^{4b}.
$$
Thus the savings are uniform in g, whose remaining
factor is at most $\sum_{g\ll B}1/g$. Every coefficient
loss in this calculation is at most
$\ell^{O(1)} E^{O(\zeta)}$ by (3), including (2)
and the label counts for subfactors. Choose $\zeta$
sufficiently small after (4), and absorb the dyadic
ranges and small-modulus classes into the final saving.
This proves (1).
