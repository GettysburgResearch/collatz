# Recovering a whole past on the integer real section

**PROPOSED written theorem, source-qualified.** The trit angle at
a landing on an odd integer determines the integer and a whole
infinite chain of predecessors. The real coordinate here is in
a countable set, an exceptional section for the usual stationary
law of the real and ternary affine series. The inputs are
[TRIADIC §§1–2][T], [PULSES §§2–4][P] and [FLOW](FLOW.md),
with their stated dependencies.

## 1. The infinite experiment

Write $Sx=(3x+1)2^{-g(x)}$ for the next odd rational,
$g(x)=v_2(3x+1)$, and $L_d$ for the elapsed time through d gaps.
At each $d\ge1$ take the stationary probability on
$$
       x_d=m/3^d>0,\qquad m\text{ odd},\quad 3\nmid m,
       \qquad \nu_d(x_d)=3 f(x_d)/3^d ,
$$
where f is the real stationary density from TRIADIC.
Then $x_i=S^{d-i}x_d$ for $0\le i\le d$, with
$Y=x_0$ a positive odd integer. The law of $x_i$ is
$\nu_i$ for $i>0$, and that of Y is $\pi_*$. Indeed S
takes the unrestricted stationary grid law $\mu_d$ to
$\mu_{d-1}$, and unit status is preserved while at least
one power of three remains. Thus the $x_i$ form a consistent
infinite experiment, uniquely determined in law. In particular
each finite chain is deterministic given its deepest term.

Define
$$
         A_d=2^{-L_d(x_d)}3^d x_d\pmod{3^d}.
$$
These are the successive residues of one ternary unit A, since
each numerator transforms by $2^{-g(x_d)}$ on passing to the
next lower grid. Let $\sigma$ be the law of A and $m_d$ the
uniform probability on trit units modulo $3^d$. Equivalently,
for $G_i=g(x_i)$,
$$
       A=Y-\sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)}
                                     \quad\text{in }\mathbb Z_3.    \tag{1}
$$
This follows by iterating the gap equation.

**Theorem.** There are decoders from $A_d$ alone for $x_{r(d)}$
with error tending to zero for every $0\le r(d)\le d$ with
$r(d)=o(d)$. Thus the entire chain, including Y and all the
gaps in (1), is a measurable function of A almost surely.
Moreover for **every** $H=o(\sqrt d)$, $H\ge1$, one can transmit
an unknown integer shift $|s|\le H$ by giving the observation
$2^s A_d$. With probability tending to one, a common decoder
recovers **both** s and $x_{r(d)}$, simultaneously for all
these shifts. In particular
$$
     (2^s)_*\sigma\perp (2^t)_*\sigma\qquad(s\ne t).              \tag{2}
$$
Here $(2^s)_*$ denotes pushforward by multiplication by that
unit. The measure $\sigma$ is singular to Haar measure and
has no atoms.

[PR 229, Symbolic63Singular](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Singular.md)
already establishes recovery and wandering on integer sections
for the infinite observation. The refinements here concern finite
observations, growing histories and shift windows, and the joint
local mass estimates in (3).

The comparison with [PR 233, CODING][C] is with its recovery
and wandering properties for a stationary **continuous** real
coordinate. Conditioning that result on a positive odd integer
would involve a null event. Here (1) uses the probability law
on the integer section specified above, with no choice of a
version of conditioning on a null set.

## 2. Local masses at one angle

Put $r=r(d)$ and use densities relative to $m_d$,
$$
    p_d(a,z)=\frac{\Pr(A_d=a,\ x_r=z)}{m_d(a)},
                 \qquad p_d(a)=\sum_z p_d(a,z).
$$
At the random angle in §1, with $B_\infty$ of Maxwell law
$2b^2\phi(b)\,db$ on $b>0$ for the standard normal density $\phi$,
$$
 \begin{split}
   \frac{p_d(A_d,x_r)}{2\sqrt d}&\Longrightarrow B_\infty,\\
   \frac1{\sqrt d}\left(
       \sum_{|s|\le 2H}p_d(2^s A_d)-p_d(A_d,x_r)\right)
                                      &\longrightarrow0 .          \tag{3}
 \end{split}
$$
The second convergence is in probability. Both statements
also hold in all fixed positive moments. In particular the
mass of the whole small angular neighborhood away from the
observed atom and observed label is negligible in this scale.

To prove (3), write $x=x_d$, $u=3^d x\bmod3^d$ and
$t_0=L_d(x)$. For any integer k use the odd grid row
$x'\in X_d(2^k u)$ in the notation of TRIADIC and put
$$
          \Delta=t_0+k-L_d(x'),\qquad z'=S^{d-r}x'.
$$
By the definition of $\nu_d$ the exact identity is
$$
       p_d(2^s A_d,z)=2\sum_{k\in\mathbb Z}
                  \sum_{x'\in X_d(2^k u)}
                           f(x')1_{\{\Delta=s,\ z'=z\}}.          \tag{4}
$$
For any contributing $x'$ the integer k is uniquely
$L_d(x')-t_0+s$, even though the rows are periodic.
For $r=0$, $s=0$, $z=Y$ this is $2\sqrt d$ times the height
in [PULSES (5)][P], under the untilted law $\nu_d$. Its
claimed limit is precisely PULSES §§3–4.

Here is the additional detail needed for r growing.
For each $k/\sqrt d\to v$ and fixed nonnegative even
translations of the two base representatives, the probability
at uniform u of
$$
                    \Delta=0,\qquad x_r\ne z'                      \tag{5}
$$
tends to zero. In fact in [FLOW §§2–3](FLOW.md) stop at
remaining depth fraction $\delta>0$. All successful changes
of an input through a cut preserve its **entire chain**
on the final r gaps for large d. Each is proved by equality
of the actual states and remaining depths at a shortcut date
when a fixed positive fraction of d gaps is still available.
In §2 of FLOW choose the lookahead strictly less than the
limiting remaining depth, as specified there. This also works
for the removal of fixed even translates. Through finitely
many transitions the total error from the mergers can be
made arbitrarily small at fixed $\delta$. The other errors
in passing to the finite Brownian experiment vanish against
any bounded test of the remaining observations, so (5)
is allowed. Equal positions on the final rounded mesh have
identical inputs and hence identical remaining chains.
The limiting probability of such a tie is at least the
probability that the coalescing motions have met by
$-2\delta$, on removing the mesh and truncation. Sending
$\delta$ down to zero gives the full limiting probability
of $\Delta=0$ in FLOW (2), since the meeting time has
no atom at the terminal time. This proves (5).

The other unwanted terms with $0<|\Delta|\le 2H$ have
probability tending to zero by the same exact-equality flag
and scaled clock difference in FLOW. The two estimates are
uniform for $|k|\le R\sqrt d$ with R fixed, by subsequences.
One may truncate x and $x'$ to bounded translates and use
the bounded density of u against uniform, exactly as in
PULSES §2. Thus after division by $\sqrt d$ the sum of
all unwanted terms in this range tends to zero in mean.
It is bounded by a constant depending on R, giving convergence
in every fixed positive moment. Outside this range, a
necessary condition is
$$
              |t_0-2d|+|L_d(x')-2d|\ge |k|-2H.
$$
The same moment and tail estimate of PULSES §2 applies,
using TRIADIC (5). There is no factor H, since each term
indexed by $k,x'$ has a single $\Delta$. Let R increase.
This proves the second assertion in (3), and justifies
replacing Y by $x_r$ in the first.

## 3. Decoding and the unrestricted grid

At observation b choose the largest value of
$p_d(2^{-t}b,z)$ over $|t|\le H$ and all possible z,
breaking ties in a fixed order. A nonzero maximum exists
whenever a positive value occurs, since the list is
summable. At $b=2^s A_d$ the intended entry is
$p_d(A_d,x_r)$. Every other entry is bounded by the
error sum in (3), simultaneously for $|s|\le H$. The
probability that this sum attains even the intended
value tends to zero, since $B_\infty$ is strictly positive
almost surely. This proves the finite decoding assertions.
For each fixed r choose a subsequence with summable errors
to get almost sure recovery, then intersect the countably
many full-measure events. Two fixed shifts similarly give
disjoint full-measure sets by almost sure decoding along a
subsequence. A countable intersection gives (2) for all pairs.

From (3), $p_d(A_d)/\sqrt d$ has a strictly positive finite
limiting law. Under Haar measure the mean of $p_d$ is one.
The events $p_d>d^{1/4}$ thus separate the two laws with
error tending to zero, proving singularity. An atom of mass
c would have $p_d$ at least $c\cdot2\cdot3^{d-1}$ there,
contrary to tightness under $\sigma$.

Now use the **unrestricted** stationary odd grids $\mu_d$
and the same definition of A, allowing nonunits. Put
$Q=v_3(A)$. Then
$$
                  \Pr(Q=q)=2/3^{q+1}\quad(q\ge0).
$$
Conditionally on $Q=q$ we may sample the unit experiment
of §1 with output $(U,Y)$ and set
$$
               A=3^q 2^{-L_q(Y)} U,\qquad x_0=S^qY.               \tag{6}
$$
Indeed at depth $d>q$ the starting point is the same
rational sampled at its true depth $d-q$ with unit
numerator, and there are q additional gaps at ordinary
integers. This proves (6) consistently at all finite
levels. Therefore A also determines the **whole past**
for this unrestricted integer section. It gives q and
then the shift $-L_q(Y)$ and U by (2), after division
by $3^q$. One recovers the primitive chain from U and
appends the q ordinary gaps. In particular this proof
retains the exact ordinary gap clocks.

This result does not bound the future clocks $L_q(Y)$.
It gives a representation of all of them on a trit
measure singular to Haar probability. In particular a
Haar-almost-everywhere assertion about future clocks
would not alone exclude any exceptional positive orbit.

[T]: ../sampling/TRIADIC.md
[P]: ../sampling/PULSES.md
[C]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/CODING.md
