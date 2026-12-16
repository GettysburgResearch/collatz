# The pointwise three-clock Fourier upgrade fails

**REFUTED target. Exact finite counterexample.** This note tests a direct
strengthening of [Cycle](CYCLE.md). In the proposed pair argument, if two
full prime-power clocks never occur in one Fourier mode, a four-point
rectangle identity for the heights and the shortcut branch defects forces
a parity period. For three clocks the analogous pointwise assertion fails.

The global assertion that a primitive positive Collatz cycle has a Fourier
mode containing three prescribed full prime powers remains **OPEN**. More
information is needed than positivity, distinctness, parity and the two
mixed-difference identities on a single cube.

## 1. The candidate implication

For three commuting shifts $S_1,S_2,S_3$ put
$$
             \Delta=(S_1-1)(S_2-1)(S_3-1).
$$
On a periodic shortcut orbit write
$$
 u_t=x_t\bmod 2,\qquad d_t=u_t(2x_t+1)=2x_{t+1}-x_t.
$$
If the period is $M$, its full prime powers include $q_i=p_i^{a_i}$
for three distinct primes $p_i$, and no Fourier frequency has order
divisible by all three $q_i$, take $S_i=S^{M/p_i}$ with $S$ the
forward shift. Each Fourier mode is killed by at least one factor, so
$$
                         \Delta x=\Delta d=0.                 \tag{1}
$$
For two shifts, the corresponding four values force all four parity bits
to agree by the positivity argument of [Cycle §1](CYCLE.md). The tempting
three-clock step is to claim that (1) at one translated cube forces
the bits to be invariant in at least one of its directions.

## 2. Counterexample

Index vertices by $(a,b,c)\in\{0,1\}^3$ and list the values in
lexicographic order.
$$
\begin{array}{c|rrrrrrrr}
abc&000&001&010&011&100&101&110&111\\ \hline
x_{abc}&131&24&21&145&160&10&174&255\\
u_{abc}&1&0&1&1&0&0&0&1
\end{array}                                                     \tag{2}
$$
All eight heights are positive and distinct, and $u_{abc}=x_{abc}\bmod 2$.
With $\sigma_{abc}=(-1)^{a+b+c}$ we have
$$
\begin{aligned}
 \sum \sigma x
  &=(131+145+10+174)-(24+21+160+255)=0,\\
 \sum \sigma u(2x+1)
  &=263-43+291-511=0.
\end{aligned}                                                    \tag{3}
$$
These equations are exactly (1), up to the common overall sign in
the expansion of $\Delta$.

Nevertheless parity changes in every coordinate direction, since
$u_{000}\ne u_{100}$, $u_{001}\ne u_{011}$ and $u_{000}\ne u_{001}$.
Thus none of the three directions is a parity period on the cube.

A linear explanation is helpful. For a prescribed Boolean cube $u$,
the two requirements are
$$
 \sum\sigma x=0,\qquad
 2\sum_{u=1}\sigma x+\sum\sigma u=0.                              \tag{4}
$$
An eight-point cube leaves room for cancellations separately inside
the odd and the even vertices. In (2) we have $\sum\sigma u=0$ and
the signed odd heights balance exactly.

## 3. Consequence for the cycle attack

The pairwise argument is unaffected. Applying the four-point sign
argument pointwise to a three-dimensional cube is invalid. A global
three-clock proof needs additional information, such as the following.

1. Equations (1) hold for **every** translate $t$ of an actual cycle.
2. A single cyclic ordering links consecutive translates through
   $2x_{t+1}=3^{u_t}x_t+u_t$.
3. Complete denominator or size restrictions hold for a putative cycle.
4. Further spectral conditions may apply beyond one third mixed difference.

This finite integer example is independent of the simultaneous adelic
comparison, the absolute spectral height inequalities, the external
December manuscripts and PRs #234, #236, #238 and #239.

Run the command below from this directory to check (2)–(3), distinctness,
positivity and failure of the three parity periods.

~~~sh
python3 -B rotation/check_three_clock.py
~~~
