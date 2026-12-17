# The four-date power test at every launch

**Proposed written theorem.** Use the inputs of
[Coefficients](COEFFICIENTS.md), [Mixed](../offsets/MIXED.md),
[Lacunary](LACUNARY.md), [Odd](../states/ODD.md),
[Cube](../states/CUBE.md) and [Fourth](../states/FOURTH.md). Fix **any** positive odd launch
$X=x_0$ and use $2^{a_i}x_{i+1}=3x_i+1$ with odd states,
$A_n=\sum_{i<n} a_i$, $2^{A_n}x_n=3^n X+C_n$. Take four
positive dates $n_0<n_1<n_2<n_3=N$, integer coefficients $B_i$
and $k\ge2$ with $k\nmid B_3$. Divide k and all coefficients by
their gcd to get the reduced modulus h and coefficients $b_i$.

There exists $\delta_X>0$ such that for all sufficiently late N,
either
$$
   \sum_{\substack{q\ {\rm prime},\ q\nmid 6X\\
           k\nmid\sum_i B_i v_q(C_{n_i})}}\log_2 q
                                 \ \ge\delta_X N,                \tag{1}
$$
or **all** of the following hold.

* The reduced modulus h is **exactly two**. All $b_i$ are odd.
* Writing $M_i=-C_{n_i}/(3^{n_i}X)$, the product
  $\prod_i M_i^{b_i}$ is an exact rational hth power. In particular
  the sum on the left of (1) is zero. The unweighted product of
  the four integer offsets is an exact square.
* There are $O_X(1+\log T)$ possible exceptional quadruples
  through terminal date T, even allowing all coefficients and
  moduli together.

Thus (1) always holds eventually for **every odd modulus**. No
exceptional launches are removed.

## 1. The mixed loci for arbitrary prime coefficients

Suppose there is a sequence of violations with left side $o(N)$.
The first three dates are comparable to N by Coefficients, since
deleting dates $o(N)$ costs $o(N)$ in prime support. Similarly
each $b_i$ is coprime to h. Otherwise reduce modulo a prime
dividing both, delete the vanishing coefficients and apply
Coefficients on the remaining one to three dates. At least one
coefficient survives by primitivity. Eventually periodic paths
are already excluded by [Private §2](../offsets/PRIVATE.md).

Reduce modulo any prime p dividing h. It may vary. Group the
four coordinates $z_n=X+C_n/3^n$ as in Mixed. A singleton
terminal group is impossible by [Torus](TORUS.md), since a
prime occurring exactly once in the total product detects the
relation. Consider the other cases with more than one group.

For each nonsingleton group use the polynomial parameter t of
Mixed §1. Define F to be the product, once each, of monic
irreducible factors of the $P_i-X$ whose **weighted**
multiplicity is nonzero modulo p. Pass to a fixed selection
of factors, possible even for varying p. Outside a fixed finite
set of primes the specialized factors are integral, with disjoint
prime supports, by the fixed polynomial resultants. The weight
of primes outside this set where the group's congruence fails
is bounded above by the log radical of $F(t)$ outside the set,
and includes every prime occurring just once in $F(t)$. The
degree f of F is positive by Coefficients, since the group
has at most three labels. For a singleton use F of degree one
as in Mixed.

Consequently Mixed (3) applies unchanged and excludes two
groups. In the remaining case of one pair containing N and
two singletons, both inequalities in Mixed (4) still hold.
For the lower one a prime occurring just once among the
singletons needs to occur in the pair's F, up to negligible
exceptions. For the upper one a prime occurring once across
F and the larger singleton needs to occur in the smaller one,
again up to negligible exceptions.

Thus $f=1$, $r>1/5$ and the parameter weight $\kappa=1-r<4/5$
by the calculation after Mixed (4). Retain its notation $a,b$
for the two degrees and $m,m_N$ for their positive orders at
zero. All but at most one distinct geometric root of
$(P_i-X)(P_N-X)$ have **total multiplicity at least two**.
Indeed at a simple root the coefficient of its label is
nonzero modulo p. No parity of $a+b$ is needed. Therefore
$2m_N\le a+b+1$ by counting the roots of $P_N-X$ as in Mixed.
Its inequalities (1)–(2) give
$$
 m>.78a,\quad m_N>.78b,\quad b>a,\quad
 b\le (a+1)/.56,\qquad
 .37(b-a)\ge .315(b-a-1)+.156a.
$$
In particular $a\le3$, $b\le7$, $m=a$. Put $g=b-a\le4$.
If $g=2$ or $4$, then $b-m_N\ge g/2$ by integrality.
Mixed (2) gives $.37g\ge\kappa g/2+r a$, impossible for
$g=2$, or for $g=4$ since then $a=3$. If $g=3$ then $a\ge2$
and $1.11\ge\kappa+r a>1.2$, impossible. For $g=1$,
$.37\ge r a$ gives $a=1$ and both polynomials are monomials.
This is the final contradiction of Mixed §3.

## 2. All four dates on the curve

Use the fixed rational polynomials of [Curve4](CURVE4.md),
with $M_i=1-P_i/X$. For the full reduced modulus h, keep
once each the irreducible factors whose weighted order is
nonzero modulo h. Pass again to a fixed selection. If it
has positive degree f, the one-line argument of Mixed §2
on this parameter line alone gives weight at least
$(f-2r)H-o(N)$ for primes occurring just once in the
specialization of the selected factors. Here $H\asymp N$
and $r\le.37$. These primes detect failure modulo h,
a contradiction. Therefore
$$
           h\mid\sum_i b_i\operatorname{ord}_z M_i
                  \quad\text{at every geometric root }z .      \tag{2}
$$
Odd and Cube exclude any odd prime divisor of h. If four divides
h, reduce (2) modulo four. All $b_i$ are odd, hence are congruent
to signs. This is impossible by Fourth. Thus $h=2$.
Each polynomial $M_i$ has constant term one. Factor them over
the rationals with every factor normalized to constant term
one. Equation (2) proves the exact rational function power
and hence the power at the actual parameters. Reduction
modulo two gives the unweighted normalized square. As in
[Six Square §3](SIXSQUARE.md), all offsets are prime to three,
so the sum of the dates must be even and the integer product
is square.

These implications along subsequences give a positive uniform
threshold for each X. Otherwise take an increasing sequence
of counterexamples at thresholds tending to zero, with at least
one of the first two conclusions violated each time. The argument forces both.
Finally apply Lacunary to the exact squares for the count,
decreasing the threshold if necessary.
