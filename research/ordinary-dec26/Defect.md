# Arbitrary second differences at the actual binary deadline

**Explore · PROPOSED.** For $T(2x)=x,T(2x+1)=3x+2$ put
$P(x)=T^{\ell(x)}x$, with $\ell$ the actual binary length.
Write $Q(x)$ for the number of odd departures up to that deadline.

**Ordinary theorem.** Given any signed integer t in binary we
can construct positive x,y of the same length, with integral
midpoint $z=(x+y)/2$, such that
$$
 \boxed{P(x)+P(y)-2P(z)=t,\qquad Q(x)=Q(y)=Q(z).}                \tag{1}
$$
Equivalently replace z by $x+y$ in the output statements, since
the sum has one more bit and its first step is a halving. For every
$l\ge1$ one common length $N\le36l+61$ works for **all**
$|t|<2^l$, and all have the same odd count $24l+4$.
The construction is deterministic logspace, also logspace-uniform
$\mathrm{TC}^0$ for fixed field lengths. For $t\ne0$ the starts
are necessarily different.

The extra restriction is an **exact input relation**. We do not
specify the three trajectories separately and round their starting
positions. The method extends the two-arm arithmetic of
[PR 249, Wire §§2–4][wire] and uses the binary-length fitting idea
of [PR 262, Neighbor §5][neighbor]. There is also an exact consequence
for typical real and ternary codes in §4.

## 1. Moving an additive discrepancy

For a chronological k-step departure word of weight four let
$$
 C=\sum_{h=1}^4 2^{i_h}3^{4-h},\quad
 0\le i_1<\cdots<i_4<k,
$$
and write $\mathcal C_k$ for the set of these integers. The word
maps its input a to $(81a+C)/2^k$. It occurs exactly when this
value is integral, by the ordinary parity bijection.
For three such trajectories track the first value plus the second
minus twice the third. A transition $d\to d'$ on six steps needs
$$
           64d'-81d\in\mathcal A=\mathcal C_6+\mathcal C_6
                                           -2\mathcal C_6,        \tag{2}
$$
where the last term is twice **one** element. We prescribe words
satisfying (2) first and realize all of them at once in §2.

Here is the small finite certificate, reproduced by
[check_defect.py](check_defect.py). The fifteen constants are
$$
 65,73,85,89,101,103,119,125,130,143,146,170,179,206,260.
$$
The set $\mathcal A$ has 514 elements. For every pair
$-81\le u,v\le81$ of integers there is an $i\in\{-2,-1,0,1,2\}$
such that
$$
                   u+64i,\quad v-81i\in\mathcal A.               \tag{3}
$$
To check, form the set using the fifteen cubed ordered triples,
then loop over all $163^2$ pairs, testing the five choices.

Take $m=6l$, and for $0\le j\le m$ let
$$
          d_j=\operatorname{trunc}\big((64/81)^{m-j}t\big)
$$
with truncation towards zero. Then $d_0=0$ since
$(64/81)^6<1/2$, and $d_m=t$. All errors of truncation have
the same weak sign, so $|64d_j-81d_{j-1}|\le81$.
At each odd j take the two successive discrepancies as u,v
and add i from (3) to $d_j$. These choices are independent.
For every transition fix the first witnessing triple in (2).

## 2. Putting all three inputs in the correct binary interval

Take the least $h\ge0$ with $N=8+h+6m$ divisible by 54.
Before the m blocks insert h even departures on each arm.
Put $n=h+6m$, and let $r_1,r_2,r_3$ be the residues modulo
$2^n$ for the three resulting words. They satisfy
$$
                  r_1+r_2-2r_3=0\pmod {2^n}.
$$
Indeed the total weighted intercept in the discrepancy equation
is $2^n t$ by the transitions from zero. Integrality at the end
forces the weighted input times the common odd slope numerator
to vanish modulo $2^n$.

Prepend eight more steps on each arm, choosing
$c_1,c_2,c_3\in\mathcal C_8$ with $c_1+c_2=2c_3$.
The three initial residues modulo $M=2^N$ are
$$
             a_i=(256r_i-c_i)81^{-1}\pmod M .
$$
Thus $a_1+a_2=2a_3\bmod M$. It suffices to place all least
representatives in $[M/2,M)$. The absolute discrepancy will then
be strictly less than M, so it is **zero as an integer**.

To place the residues, view $a_3/M$ and $(a_1-a_3)/M$ on the
circle. Since $M\equiv1\bmod81$, use $81^{-1}=(1+80M)/81$.
Relative to the unadjusted pair with the c terms set to zero,
the two coordinates change by
$$
 \frac{c_3}{81}-\frac{c_3}{81M},\qquad
 \frac{c_1-c_3}{81}-\frac{c_1-c_3}{81M}
                   \pmod1 .                                    \tag{4}
$$
The small error terms have modulus below $0.001$, as $N\ge54$.
There are 156 distinct pairs $(c_3,c_1-c_3)\bmod81$.
Restrict the first coordinate to **any eight consecutive residues**
cyclically. In the second coordinate the largest remaining circular
gap is at most 27. To check, enumerate all $c_3,c_1$ among the
70 constants, test membership of $2c_3-c_1$, and sort the second
residues for each of the 81 restrictions.

Ignoring the errors in (4), aim for the first circle coordinate in
$[0.70,0.80]$. This permits eight consecutive residues. Aim for
the second in $[-0.18,0.18]$, possible since $0.36>27/81$.
Restoring the errors puts the center and both neighbors strictly
inside $(1/2,1)$. We have proved the required placement.

## 3. Reading the answer

Take $x=a_1,y=a_2,z=a_3$ as integers. These follow the entire
prescribed words, with common grade $4(m+1)$. The opening
intercepts have discrepancy zero. The common halvings preserve
this zero, and (2) now gives the successive specified discrepancies
exactly, ending at t.

The encoder computes each rounded value and each two-block
choice separately. It recovers input residues by the unrolled word
formula with an odd inverse, using the finite geometric series
modulo a power of two. Finally it tries all constant-sized entrance
options. These are constant layers of polynomial-bit
[uniform integer arithmetic][hab]. The replay checks the local
tables and iterates the three actual trajectories for 269 examples,
also allowing one extra group of 54 padding steps.

This construction prescribes t. Obtaining the defect corresponding
to the answer of an **unevaluated** circuit without providing that
answer remains a different task. In particular (1) is not a
P-hardness proof.

## 4. A sharp number of typical codes for an integral displacement

Let $\mu_p$ be the real and ternary law of [Boundary](Boundary.md),
$0<p<\log_3 2$. For **every** full-measure Borel set of values S
and **every** integer t there are $X,Y,Z\in S$ with
$$
                          X+Y-Z=(t,t).                          \tag{5}
$$
In fact they can be taken with identical tails after fixed prefixes.
This holds simultaneously for all t for almost every choice of the
common infinite tail. There exists a full-measure S for which
no signed sum of one or two points equals any **nonzero** diagonal
integer. Thus three is sharp in this formulation.

For (5) use just the m six-step blocks of §1 with target $2t$.
Their three forward affine maps $A,B,C$ have identical slopes and
$A(u)+B(u)-2C(u)=2t$ identically. Apply them to a common tail u
and take $X=A(u)/2,\ Y=B(u)/2,\ Z=C(u)$. Each operation prepends
a fixed prefix to a code in outermost-first notation. The law after
any such prepending is absolutely continuous with respect to the
original law since all finite words have positive probability.
There are only countably many prefixes. For sharpness discard
the countably many diagonal integers and apply [Rational §1](Rational.md)
to $x\mapsto\pm x+t$ for every nonzero integral t. Each of those
image laws is singular to $\mu_p$, so one can remove a null set
to forbid all such pairs at once.

The three samples in (5) are strongly dependent. No continuous
law of independent samples would be enough by itself to give
the stated exact identities at every prescribed integer.

[wire]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md
[neighbor]: https://github.com/GettysburgResearch/collatz/blob/f0bcae4e0281b881a22882d7c38528a6263d797c/research/ordinary-p-20261226/Neighbor.md
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
