# Two sublinear bounds and separation by inverse offsets

This part of [All](All.md) starts only from its deformation data
(2). It handles negative support and the case of all positive
trajectories periodic after a finite prefix. The idea of applying
Hasse derivatives to an algebraic relation comes from
[Arc poles §1](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/ARC_POLES.md) and
[Positive cycles §3](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/POSITIVE_CYCLES.md).
Here the relevant pole envelope is sublinear. We can divide
using a Gauss norm and separate specially chosen **binary
projections** of a single phase by the exact integer offsets of
inverse paths. No general independence theorem about rotations
of a tree is required.

## 1. Two possible configurations

Use (2) of All, with phases starting at some sufficiently large
N. Call an address x a unit if $3\nmid mx$. Put
$\gamma=\log_3 2$. Reducing phases to
$N\le i<N+h$ uses the shift of indices by $t\mapsto t^P$.
The even extension of the coefficients in All need not give a
Laurent series in W when summed. We use even addresses only
individually in the proof of this note.

**Negative support when $\lambda<\gamma$.** Suppose a negative
unit y has a nonzero t-coefficient at degree n. For arbitrarily
large D choose $2^D y\equiv1\bmod3$ and take the odd predecessor
$x=(2^D y-1)/3$. It has a nonzero coefficient of degree n
divided by three at phase $i-D$, in the perfect closure, by
(2). Moving this phase back into the fixed h phases multiplies
the degree by $3^{\lambda D+O(1)}$. This contradicts the linear
pole bound on the odd series, since $|x|\gg2^D$ and
$3^\lambda<2$. This excludes every negative unit in this case.

**Negative support when $\lambda>\gamma$.** Suppose again that
a negative unit is supported. At a nonzero coefficient of degree
n in $\Xi_{i,x}$, put
$$
   d=3^{-\lambda(i-N)}n,\qquad
   \kappa=\gamma/\lambda<1,\qquad
   B=\frac{|x|}{d^\kappa}\qquad(x<0).                              \tag{1}
$$
These quantities are unchanged under reducing phases. On an even
step B is unchanged. At an odd step with negative successor,
B is multiplied by
$$
                 3^{1-\kappa}(1-1/(3|x|)).
$$
Consequently B increases by a fixed factor greater than one
on every sufficiently large odd departure.

In this case $|x|/d$ is bounded for all negative support. On
odd addresses this follows from the linear pole bound in All.
At even addresses apply the even extension, since replacing an
address by its double one phase earlier multiplies this ratio
by $2/3^\lambda<1$. But on a forward step it is multiplied by
$3^\lambda/2$, with an extra factor $1-1/(3|x|)$ in the odd
case. Thus a path cannot stay entirely below $-C$ for C large,
since this last ratio would grow geometrically. On first entry
into $[-C,0)$ we have a finite list of addresses in the reduced
phases, with $d$ bounded below. Increasing C if necessary, the
forward B comparison now shows that B is bounded. Its maximum
**on negative units** is positive and attained. Indeed unit
addresses stay units, and the largest B at any given address
in the finite list is achieved at its least nonzero t-degree.

If $B\ge\epsilon>0$ at some supported address, unit or otherwise,
the number of odd steps before this first entry is bounded
in terms of $\epsilon$, since each increases B uniformly.
At entry the reduced t-degree belongs to a finite list, by
(1) and $B\ge\epsilon$. Along a sequence in this range with
$n\to\infty$ in the reduced phases we therefore have
$$
                              v_3(n)\to\infty.                    \tag{2}
$$
In fact the unreduced t-degree after L steps, q of them odd,
equals $3^q n$. Reducing the final phase divides this by
$P^{\lfloor(i+L-N)/h\rfloor}$ to get one of the finite list.
Consequently (2) follows directly.

**Positive support consisting of eventual cycles.** We consider
this after exclusion of negative units. A supported negative odd
address can then lie only in $(-1/3,0)$ since the next step
gives a unit and $-1/3$ is off the lattice. Hence some supported
positive unit exists. Suppose all supported positive units
eventually enter cycles. All supported positive points then do
so, since even steps eventually lead to an odd step and its
successor is a unit.

Take n to be the t-order of a nonzero coefficient series at
such an address and d as in (1). The ratio $d/x$ changes at
each step by the factor $2/3^\lambda$, with an extra factor
$(1+1/(3x))^{-1}$ at odd steps. If $\lambda>\gamma$ a positive
cycle cannot occur. Indeed repeat it h times to restore the
phase. We may thus assume $\lambda<\gamma$. Now $d/x$ increases
by a uniform factor greater than one outside a fixed bounded
interval. Hence all cycles hit that interval and there are
only finitely many cycles.

Temporarily restrict to the first h phases. Every supported
positive coefficient series is, up to a sign, a power $3^j$ of
one of a finite list S of series, with $j\ge0$. Also some
common power of $\theta$ fixes all of them. To see this,
on a cycle return to the same phase after L steps, with L a
multiple of h and q odd departures. The t-order gives
$q=pL/h$. Thus the series is fixed up to sign by
$\theta^{L/h}$ using (2) of All, and so has finite orbit.
An arbitrary series on the way to that cycle is a signed
Frobenius power of one of these finitely many shifts in the
perfect closure. Only boundedly many successive cube roots
are possible since the t-orders in the reduced phases are
positive integers. Include the needed roots in S. The same
argument covers negative odd addresses that take one step to
positive ones. Increase $(p,h)$ by a common factor so that
$\theta$ now fixes all the coefficient series. The assertion
about S still holds in the enlarged phase window.

Specialize $k[S]$ to $k((u))$ so that one fixed positive unit
coefficient has a pole. This uses the construction of
[Positive cycles §2](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/POSITIVE_CYCLES.md). Namely that
coefficient is transcendental over k by positive t-order.
Localize at the nonzero polynomials in it and take a maximal
ideal. The residue field is finite over the rational function
field in the chosen coefficient by the field form of the
Nullstellensatz. At a place above its pole take the Laurent
expansion with respect to a uniformizer u, using that k is
algebraically closed. Write n for the positive pole order at
an address with a pole in this specialization. It obeys exactly
the original t-order scaling laws. Indeed $\theta$ now acts
trivially on the original series in (2) of All, so the phase
change is an ordinary P-th power.

In this case put
$$
       d=3^{-\lambda(i-N)}n,\qquad
       \kappa=\lambda/\gamma<1,\qquad
                    B=d/x^\kappa\qquad(x>0).                       \tag{3}
$$
On an even step B is unchanged. On an odd step its multiplier is
$3^{1-\kappa}(1+1/(3x))^{-\kappa}$, greater than one uniformly
outside a fixed interval. As all paths considered reach that
interval, B is bounded and attains a positive maximum on
positive units. The analogous derivative fact in this case is
that, for fixed $l>0$, the positive pole orders after the l-th
Hasse derivative in u are uniformly bounded in each phase.
Indeed all but finitely many powers of each specialized seed
are killed by that derivative.

## 2. Additive reduction at a sublinear envelope

Write $U,V$ for the Laurent and ordinary variables respectively.
For $0<\kappa<1$ put
$$
  \mathcal O_\kappa=
  \left\{f\in k((U))[[V]]:
            \max(0,-\operatorname{ord}_U [V^n] f)=o(n^\kappa)\right\}.
$$
This is a ring by the nonarchimedean inequality. We will use the
following division fact. If f has pole bounds $O(1+n^\kappa)$
and belongs to the fraction field of $\mathcal O_\kappa$, then
$f\in\mathcal O_\kappa$. Indeed for such a nonzero series put
$$
     L_s(f)=\max_n\{-\operatorname{ord}_U [V^n] f-sn\},
                           \qquad s>0 .
$$
The maximum is attained and $L_s(fg)=L_s(f)+L_s(g)$, by the
first maximizing indices. Membership in $\mathcal O_\kappa$
is equivalent here to
$L_s(f)=o(s^{-\kappa/(1-\kappa)})$ as $s\downarrow0$.
One direction follows by maximizing $\epsilon n^\kappa-sn$
and taking $\epsilon$ arbitrarily small. In the other direction
use $s=\epsilon n^{\kappa-1}$ to bound the individual
coefficient. The division fact follows by subtraction.

In the negative case take $(U,V)=(W,t)$ and differentiate
in t. In the positive case take $(U,V)=(u,W)$ and differentiate
in u, using the positive W-part after specialization. At one fixed
phase i consider any finite list of projections $Z_l$ of the
respective odd series to binary classes of W-exponents. These
series have pole bounds $O(1+n^\kappa)$ by (1) or (3).
Every positive Hasse derivative in the indicated variable belongs
to $\mathcal O_\kappa$. In the negative case use (2) and the
vanishing of $\binom nq$ modulo three if $0<q<3^{v_3(n)}$.
In the positive case this was checked at the end of §1.

If the projections are algebraically dependent over $k((W))$,
there is therefore a nonzero finite array $A_{l,a}(W)\in k((W))$
with
$$
                     \sum_{l,a} A_{l,a}(W) Z_l^{3^a}
                                  \in\mathcal O_\kappa.            \tag{4}
$$
Here is the derivative argument. Extend the Taylor map in the
indicated variable to the fraction field of $\mathcal O_\kappa$,
which it preserves coefficient by coefficient. In
$k((U))((V))$ its constants are exactly $k((W))$ by the
Hasse test on integer exponents. Take a relation Q over the
fraction field with smallest leading monomial in graded lexicographic
order, normalized to leading coefficient one. If $Q^+$ denotes
Taylor change on coefficients and H the Taylor changes of the
$Z_l$ minus their initial values, then $Q^+(Y+H)=Q(Y)$.
Indeed each coefficient of the difference vanishes on the
tuple and has smaller leading monomial if nonzero. The same
transformation law holds for each positive Hasse partial of Q
in Y. Its value on the tuple is invariant, hence in $k((W))$.
Subtracting this value and using minimality makes the partial
constant in Y. Thus Q is a sum of a constant and single-variable
powers of three. Comparing the nonconstant coefficients in
the transformation law makes them Taylor-invariant. This gives
membership of the sum in the fraction field and the division
fact gives (4).

The number of algebraically independent projections in either
case is bounded by a constant independent of the binary modulus.
For the negative case this is the rotation bound of All.
For the positive case, removing the finitely many negative
odd exponents adds at most that many scalar series to the
transcendence degree, for that fixed phase. Relations over
$k((W))$ on the positive parts pass through specialization by
reading one W-coefficient at a time in $k[S]$. Thus the same
finite bound applies after specialization.

## 3. Choosing the binary projections

We show that **arbitrarily many** projections are algebraically
independent in either case, contradicting §2. Choose a unit seed y
at a reduced phase i attaining the positive maximum M of B
over units of the indicated sign at all reduced phases. We can
take y odd by stripping even steps, which preserve B. Write n
for the t-degree in (1), or the specialized pole order in (3).
For the positive case the leading coefficient at $u^{-n}$ is
nonzero. In the negative case $[t^n]\Xi_{i,y}\ne0$.

Fix an arbitrarily large desired list size. Choose $q\ge2$ large
and distinct nonnegative integers l for this list, such that
$$
    C_l=2^{l+1}(3^{q-1}-2^{q-1})+3^{q-1}
          \pmod{3^q}
$$
are distinct and all lie in $y\langle 2^h\rangle$ modulo $3^q$.
Such a choice exists. The affine map on $2^l$ carries all units
bijectively to units as its linear coefficient is a unit and
the added term is divisible by three. Two generates the units
since $v_3(4^{3^j}-1)=j+1$ by cubing, and the order of $2^h$
therefore tends to infinity with q.

For a chosen l take arbitrarily large $D=hk$ with
$2^D y\equiv C_l\bmod3^q$. The address
$$
                    x=\frac{2^D y-C_l}{3^q}                       \tag{5}
$$
is odd on the lattice. It is reached in reverse from y by
$D-q-l$ doublings, then $q-1$ consecutive inverse odd steps,
l doublings, and one final inverse odd step. Indeed the inverse
odd map is $u\mapsto(2u-1)/3$. Integrality over the lattice at
the end guarantees it at every stage since a trit denominator
once introduced persists. For D large the sign is the chosen
one at every step. Its chronological prefix has one odd step,
l even steps, $q-1$ odd steps, and then only even steps
through date D.

Choose a common fixed $L>q+\max l$. For each l project to that
chronological pattern through L steps, one binary class of W
exponents modulo $2^L$. These classes are distinct and odd.
Indeed the parity itinerary determines an address class by
successive lifting since the multiplier after multiplication by
the denominator at each step is odd. Explicitly an address w
in this class satisfies
$$
                     2^L T^L w=3^q w+C_l .
$$
The projections at phase i are the $Z_l$ of §2. In (5) the
value of B at x is
$3^{-q(1-\kappa)}M+o(1)$ as D grows. More precisely the
nonzero t-coefficient or leading pole at x has index
$$
                         n_x=P^k n/3^q,                            \tag{6}
$$
by transporting through D steps to y at phase $i+D$.
In the positive case all expressions here are taken after
specialization and use the enlarged h.

## 4. The unique term at the edge

Suppose (4) holds. Let A be the **largest** power index a used,
choose l with $A_{l,A}(W)\ne0$, and take any fixed exponent
$b_0$ with a nonzero coefficient in that Laurent series. In the
sum (4) read the coefficient of
$$
       W^{3^A m x+b_0} t^{3^A n_x}
       \quad\text{or}\quad
       W^{3^A m x+b_0} u^{-3^A n_x}
$$
respectively, with D arbitrarily large from (5) for this l.
It must vanish by the little-oh estimate, since the pole order
here is asymptotic to a positive constant times the ordinary
index to the power $\kappa$.

A contributing term from $l',a'$ with multiplier exponent $b'$
requires an odd address $x'$ of that class with
$$
   3^{a'}m x'=3^A m x+b_0-b',\qquad
                  n'=3^{A-a'} n_x .
$$
Here n' is the contributing t-degree or the required positive
pole order. In the latter case the actual pole order may be
larger. Since b' is bounded below uniformly, in the negative case
$|x'|\ge 3^{A-a'}|x|-O(1)$ and $x'<0$ for large D. In the
positive case $0<x'\le 3^{A-a'}x+O(1)$, and $x'\to\infty$
by the upper bound on (3). Apply the first L steps of the class
to $x'$. These q odd steps have aggregate multiplier
$3^{q(1-\kappa)}(1+o(1))$ on B. The output $y'=T^L x'$
is a unit because an odd step has occurred. Thus
$$
                         M\ \ge B(y')\
                        \ge 3^{(A-a')(1-\kappa)}M-o(1).
$$
The notation B here uses the transported degree at the indicated
phase, or the actual pole if larger. Necessarily $a'=A$ and
$B(y')\to M$.

Now put $Y=2^{D-L}y=T^L x$. This is a unit with B equal to M,
by even steps and the phase convention. At $y'$ and Y the
degrees in the negative case coincide, and the actual pole of
$y'$ in the positive case is at least that at Y. Maximality
therefore gives $y'\ge Y$ in **both** cases. Hence
$$
  0\le 2^L(y'-Y)=\frac{3^q(b_0-b')}{m3^A}+C_{l'}-C_l .
$$
Thus b' also has a fixed upper bound. The possible differences
$y'-Y$ belong to a finite set.

For every fixed J, the next J departures of $y'$ must all be
even for sufficiently large D. Otherwise a further odd step,
still at arbitrarily large absolute value, would multiply
$B(y')\to M$ by a factor uniformly greater than one while
staying at units. Thus $y'\to0$ dyadically and the same holds
for Y. The finite difference set forces $y'=Y$ exactly.
In particular
$$
             x'-x=(C_l-C_{l'})/3^q\ \in m^{-1}\mathbb Z.
$$
Since m is prime to three, the distinct choices modulo $3^q$
force $l'=l$. Then $x'=x$ and $b'=b_0$. This leaves exactly
the original nonzero term and contradicts (4). All asymptotic
exclusions can equivalently be made along any sequence of
competing terms with $D\to\infty$, by passing to fixed $l',a'$
from the finite list.

This excludes negative unit support when $\lambda>\gamma$,
and excludes the configuration with all supported positive
units eventually cyclic when $\lambda<\gamma$. Together with
§1 these are precisely the two assertions needed in All.
