# The pointwise three-clock Fourier upgrade fails

**REFUTED target; exact finite counterexample.** This note tests the most direct
strengthening of [Cycle](CYCLE.md).  The pairwise theorem there is valid: if two
full prime-power clocks never occur in one Fourier mode, a four-point rectangle
identity for the heights and the Collatz branch defects forces a parity period.
For three clocks, the analogous eight-point positivity/parity argument is
false.

This does **not** disprove the possible global assertion that a primitive
positive Collatz cycle has a Fourier mode containing three prescribed full
prime powers.  It proves that such an assertion cannot follow pointwise from
positivity, distinctness, parity, and the two mixed-difference identities.
A proof would have to use compatibility between translated cubes or another
global property of one ordinary orbit.

## 1. The exact candidate implication

Let (S_1,S_2,S_3) be three commuting shifts and put
[
             Delta=(S_1-1)(S_2-1)(S_3-1).
]
On a periodic shortcut orbit write
[
 u_t=x_tmod 2,qquad d_t=u_t(2x_t+1)=2x_{t+1}-x_t.
]
If the period is (M), its full prime powers include
(q_i=p_i^{a_i}), and no Fourier frequency has order divisible by all
three (q_i), take (S_i=S^{M/p_i}).  Every Fourier mode is killed by at
least one factor, so
[
                         Delta x=Delta d=0.                 	ag{1}
]
For two shifts, the corresponding four values force all four parity bits to
agree; that is the positivity argument in Cycle section 1.  The tempting
three-clock step is to claim that (1), at one translated cube, forces the
bits to be invariant in at least one of its directions.  The following
positive, pairwise-distinct cube disproves that step.

## 2. Counterexample

Index the vertices by ((a,b,c)in{0,1}^3), and list the values in
lexicographic order:
[
egin{array}{c|rrrrrrrr}
abc&000&001&010&011&100&101&110&111\ hline
x_{abc}&131&24&21&145&160&10&174&255\
u_{abc}&1&0&1&1&0&0&0&1 .
end{array}                                                     	ag{2}
]
All eight heights are positive and distinct, and (u_{abc}equiv
x_{abc}pmod2).  With (sigma_{abc}=(-1)^{a+b+c}),
[
egin{aligned}
 sumsigma x
  &=(131+145+10+174)-(24+21+160+255)=0,\
 sumsigma,u(2x+1)
  &=263-43+291-511=0.                                           	ag{3}
end{aligned}
]
The equations in (3) are exactly (1), up to the irrelevant global sign in
the expansion of (Delta).

Nevertheless the parity changes in every coordinate direction:
(u_{000}
e u_{100}), (u_{001}
e u_{011}), and
(u_{000}
e u_{001}).  Thus no direction of this cube is a parity
period.  Positivity and distinctness do not repair the implication.

There is also a useful linear explanation.  For a prescribed Boolean cube
(u), the two requirements are
[
 sumsigma x=0,qquad
 2sum_{u=1}sigma x+sumsigma u=0.                             	ag{4}
]
Unlike a rectangle, an eight-point cube leaves enough degrees of freedom
for cancellations separately inside the odd and even vertices.  The witness
(2) has (sumsigma u=0) and balances the signed odd heights exactly.

## 3. Consequence for the cycle attack

The proven pairwise conclusion in Cycle remains unchanged.  What fails is
the proposed local route from a triple mixed difference to a full-order
frequency.  In particular, iterating the four-point sign argument one cube
at a time is invalid.

A viable three-clock proof now has to exploit at least one datum absent from
(2):

1. equations (1) for **every** translate (t), not one cube;
2. the fact that all vertices come from one cyclic ordering and
   (2x_{t+1}=3^{u_t}x_t+u_t) links consecutive translates;
3. complete denominator or size information for the putative cycle; or
4. an independent spectral restriction stronger than vanishing of one
   third mixed difference.

The simultaneous adelic comparison and absolute spectral height
inequalities are not used here.  The counterexample is an exact integer
calculation and therefore does not depend on the external December
manuscripts or on PRs #234, #236, #238, or #239.

Run `python3 -B rotation/check_three_clock.py` from this directory for the
finite verification.  That script checks (2)--(3), distinctness, positivity,
and failure of all three parity periods.
