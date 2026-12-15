# Separating escapes and cycles by the first alignment lag

**PROPOSED written theorem, source-qualified.** At just one late
date take the two ordinary endpoints from neighboring starts.
Test whether either can reach the other within a specified
number of additional steps. Two radii of order $\sqrt n$
give a finite statistic whose limit is a positive multiple of
the sum of squares of the **escaping** component densities.
All finite cycles cancel, regardless of their sizes or periods.

Use [PRECRITICAL](PRECRITICAL.md), [MEETING](MEETING.md),
[UPPER §2](UPPER.md), [AFFINE][A], [RECORD_CONES][E] and
the inputs there. We do not prove that this statistic vanishes.

## 1. Statement

Use the ordinary shortcut T and the notation of
[MEETING §1](MEETING.md), in particular a uniform integer
a in $[2^n,2^{n+1})$, and
$$
       A_j=\{(Q_j(a),T^j a)\ne(Q_j(a+1),T^j(a+1))\}.
$$
Fix $L=5n$, or any integer sequence with
$(L-n/\mu)/\sqrt n\to+\infty$, where
$\gamma=\log_2 3$, $\mu=1-\gamma/2$. For
$x=T^L a,\ y=T^L(a+1)$ put
$$
       D_L=\min\{j\ge0:T^j x=y\ \text{or}\ T^j y=x\},
                     \qquad \min\varnothing=+\infty .
$$
This tests extra steps of only one endpoint at a time.
Let
$$
       P_2=\sum_{C\ {\rm cyclic}}p_C^2,\qquad
       E_2=\sum_{C\ {\rm escaping}}p_C^2
$$
with $p_C$ the ordinary component densities. For every fixed $s>0$,
$$
 \boxed{\displaystyle
      \Pr\{D_L\le s\sqrt n\mid A_L\}
          \longrightarrow P_2+
                    \left(1-e^{-\mu^3s^2/\gamma^2}\right) E_2 .}  \tag{1}
$$
The same holds with $A_\infty$ in place of $A_L$.
There is a change at the exact cutoff zero. By MEETING the
limit for $D_L=0$ is $\sum_{C\ {\rm cyclic}}p_C^2/d_C$,
where $d_C$ is the shortcut period.

For example set $\sigma=\gamma/\mu^{3/2}$. Then
$$
 \boxed{\displaystyle
   \Pr\{\sigma\sqrt n<D_{5n}\le2\sigma\sqrt n\mid A_{5n}\}
                           \longrightarrow (e^{-1}-e^{-4})\,E_2 .} \tag{2}
$$
Thus every positive orbit is bounded exactly if the lower
limit in (2) is zero. Also
$$
 \boxed{\displaystyle
    \text{every positive orbit reaches one}\quad
       \Longleftrightarrow\quad
    \limsup_n \Pr\{D_{5n}\le\sqrt n\mid A_{5n}\}=1 .}             \tag{3}
$$
Indeed every component has positive density, the standard
component exists, and $P_2+E_2<1$ if there is any other
component. The observations in (1)–(3) use finitely many
integer operations. In particular computing the event of (2)
does not require determining whether a lag exists beyond
the tested range.

## 2. Retaining both component marks and the gap

Fix $1<c<1/\mu$, set $J=\lfloor cn\rfloor$ and write
$$
    V_n=\frac{|Q_J(a)-Q_J(a+1)|}{\sqrt n},\qquad w=1-\mu c.
$$
For any fixed component C write $I_C$ for the event that
both starts belong to C. On $A_J$ we have, for bounded
continuous f on $[0,\infty)$,
$$
 \begin{split}
 \lim_n \mathbb E[f(V_n)\mathbf1_{I_C}\mid A_J]
   &=\int_0^\infty f(v)\,K_C(v,c)\,\frac{2v}{c}e^{-v^2/c}\,dv,\\
 K_C(v,c)&=p_C^2+p_C(1-p_C)
                          \operatorname{erfc}(\sqrt{\mu/w}\,v).
 \end{split}                                                       \tag{4}
$$
This also holds with C replaced by the full set of integers
or by a union of components of known ordinary density. We
justify the joint statement because neither marginal alone
would give the subsequent lag law.

Take $m=\lfloor\eta n\rfloor$ as in
[PRECRITICAL §2](PRECRITICAL.md) and work on its retained
unjoined prefixes. Let $g_1\le g_2$ be the grades there,
$X,Y$ the two states, $d=g_2-g_1$. Along a sequence with
$d/\sqrt n\to D$ the centered relative grades at J converge
after division by $\sqrt n$ to the coalescing positions of
[PRECRITICAL §3](PRECRITICAL.md), at duration $c-\eta$.
First take f supported on a compact subinterval of $(0,\infty)$.
Then any nonzero contribution implies $A_J$.

Use the rectangles and full cells of PRECRITICAL §3 at
$j=J-m$ exactly. Here the cofactor log size within a full
cell is $(\mu c-\eta)n+o(n)$, and the number of cells has
log size $w n+o(n)$. Both are positive linear margins for
the backed-off comparison. With mesh $\epsilon$ let
$k_i$ be the lower integer relative grade in each bin and
$W_i$ its representative. On a rectangle, each representative
has the full octave law up to negligible endpoints, with
log size
$$
                  N_i=n-J+\gamma(g_1+k_i) .                       \tag{5}
$$
Indeed the left endpoint before rounding is the lower
input scale $3^{g_1}2^{n-m}$ times $3^{k_i}2^{-j}$,
up to relative exponentially small error from the intercept.
The two representatives are continuous dilates with common
real input, rounded down, up to the same endpoint costs.
This follows by giving the uniform larger cell index an
independent fractional part, then dividing by the relative
power of three and flooring for the smaller one.

By the mixed families (6) of PRECRITICAL the true states
join their representatives within $\lfloor w n/4\rfloor$
steps except on cells of relative measure
$O_c(\epsilon)+o(1)$. This uses all the possible states in
each bin and the available binary length $w n+o(n)$.
The union of these exceptional cells is an allowed test in
[PRECRITICAL (5)](PRECRITICAL.md). Therefore the two component
marks can be read on $W_1,W_2$ at that cost times the
rectangle probability, plus $o(1)$. On the uniform cells
[AFFINE (1) and §3][A] give joint probability $K_C(v,c)+o(1)$
with $v=|k_1-k_2|/\sqrt n$, since $N_i/n\to w$. This
test also transfers by the same cell comparison. Let the
mesh decrease and remove compact grade truncations. We
obtain, conditional on the retained m-prefix, the expectation
of $f(v)K_C(v,c)$ on the absolute Brownian gap after
duration $c-\eta$, up to $o(1)$ along the chosen sequence.
As in PRECRITICAL this holds uniformly with starting gap
$d/\sqrt n$ by subsequences.

From a starting gap x the positive part of the Brownian
gap law at duration t has density on $v>0$
$$
        p_t(v-x)-p_t(v+x),\qquad
                  p_t(v)=\frac1{\sqrt{\pi t}}e^{-v^2/t}.
$$
At $x=0$ its derivative in x is $4v p_t(v)/t$, with
$O(x^2)$ remainder in sum norm by integrability of the
Gaussian second derivatives for t bounded away from zero.
Average at $x=d/\sqrt n$ on the m-prefixes and multiply
by $\sqrt n$. As in [PRECRITICAL §4](PRECRITICAL.md) the
leading factor on the derivative tends to h, the adjacent
potential, and the remainder is $O_c(\sqrt\eta)$ by (3)
there. Now send $\eta\downarrow0$ and divide by the
scaled probability of $A_J$, tending to $2h/\sqrt{\pi c}$
by PRECRITICAL (1). This proves (4) for the stated compact
support away from zero.

For the full set of integers the limiting density integrates
to one. Consequently no mass is lost at zero or infinity
on $A_J$. Dominating any restricted event by this whole
conditional law allows all bounded continuous f in (4).

As $c\uparrow1/\mu$, for every $v>0$ we have
$K_C(v,c)\to p_C^2$. Also
$$
              \Pr(A_L\mid A_J)\longrightarrow\sqrt{\mu c}         \tag{6}
$$
by [MEETING (1)](MEETING.md) and [PRECRITICAL (1)](PRECRITICAL.md).
Here $A_L\subseteq A_J$ eventually for each fixed c.
Thus in the successive limits, first n large and then c
approaching $1/\mu$, the same-component mass is $p_C^2$,
and the gap on that mass has density
$2\mu v e^{-\mu v^2}$ on $v>0$. Either $A_J$ or $A_L$
can be used in this last statement.


## 3. From the grade gap to an escape lag

Suppose C is escaping. For every $\epsilon_0>0$,
$$
 \lim_{c\uparrow1/\mu}\ \limsup_{n\to\infty}
  \Pr\left\{ I_C,\ 
       \left|D_L/\sqrt n-(\gamma/\mu)V_n\right|>\epsilon_0
                                  \ \middle|\ A_J\right\}=0 .      \tag{7}
$$
Treat $D_L=\infty$ as an error here. We explain how the
clock information is retained on the rare event.

Choose a fixed site z far along a ray in C. The subset
of C visiting z has density increasing to $p_C$ as z
advances on that ray. This follows, for instance, from
[UNCORRECTED §2][U]. More explicitly, the visit sets are
nested with union C. Their densities converge by retaining
a finite list of strict record roots up to arbitrarily
small density using [RECORD_CONES (3),(5)][E], then
advancing beyond the meeting of all those roots with the
ray. On a full octave of log size N tending to infinity
we can therefore ensure the following exception bound for
any prescribed $\lambda>0$, choosing z and then a constant H
independently of N:
$$
   \Pr\{X\in C,\ 
        \text{no visit to z at a time within }
                    H\sqrt N\text{ of }N/\mu\}\le\lambda .         \tag{8}
$$
Indeed the record-site proof of [UPPER §2](UPPER.md)
uses the Gaussian clock of [RECORD_CONES (3)][E] on the
finitely many retained sites and a fixed extra time from
each of those sites to z. The bound holds on all sufficiently
large octaves, including real log sizes. No uniformity in
the chosen height z is needed.

Fix $\eta>0$ small enough in the m-cut for all c near
$1/\mu$, and keep this same $\eta$. Truncate the scaled
grades at m and J to a fixed bounded range, with arbitrarily
small cost conditional on $A_J$ uniformly as c approaches
$1/\mu$, by [ENTRANCE (6)](ENTRANCE.md) and PRECRITICAL (1).
Also discard the large residuals at m as before. Use the
same full cells at J as in §2 here. On each rectangle,
(8) for $W_i$ holds with $N=N_i$ from (5), up to $o(1)$
in its probability, and transfers with cost multiplied
by the rectangle mass plus $o(1)$. As before both actual
states join their representatives within $\lfloor w n/4\rfloor$
dates except on relative measure $O_c(\epsilon)+o(1)$
for mesh $\epsilon$. For fixed c all the times in the
windows (8) are beyond this joining deadline for n large,
since $N_i=w n+O(\sqrt n)$. Thus a visit supplied by (8)
is also a visit of the true arm at the **same** date from
the cut. Component memberships agree as well.

For clarity, these discards cost at most
$O_\eta(\lambda)+O_{c,\eta}(\epsilon)+o(1)$ after conditioning
on $A_J$, in addition to the grade truncation costs.
One can cover the exceptional inputs using only $A_m$ in
the numerator, sum the cell estimates over the finite
rectangles, and use $\Pr(A_m)/\Pr(A_J)\to\sqrt{c/\eta}$.
This is bounded in c near $1/\mu$. The mesh limit is taken
separately for each fixed c. In particular $\lambda$ and
then $z,H$ can be chosen **before** making $w=1-\mu c$
small.

On the retained part of $I_C$ the two actual visits to z
occur at absolute times
$$
                         h_i=J+N_i/\mu+O(H\sqrt{N_i}) .
$$
They precede L for all large n by the hypothesis on L.
Since z never repeats, $D_L=|h_1-h_2|$ exactly. On the
fixed bounded grade range (5) gives
$$
      \left|D_L/\sqrt n-(\gamma/\mu)V_n\right|
           \le 2(\gamma/\mu)\epsilon+O(H\sqrt w)+o(1).
$$
Let the mesh decrease for each c, then take c close enough
to $1/\mu$. Since the other exception budgets were arbitrary,
this proves (7).

## 4. Summing the components

For an escaping C, (4),(6),(7) and continuity of the limiting
gap distribution give
$$
     \Pr\{I_C,\ D_L\le s\sqrt n\mid A_L\}
             \to p_C^2\int_0^{\mu s/\gamma}
                          2\mu v e^{-\mu v^2}\,dv .
$$
For example use bounds with the threshold shifted by
$\pm\epsilon_0$ for the normalized lag and then let
$\epsilon_0\downarrow0$. For a cyclic C, on $I_C$ both
arms lie on that cycle by L except on a set of conditional
probability $o(1)$, by the finite-date argument in
[MEETING §4](MEETING.md) and $\Pr(A_L\mid A_n)\to\sqrt\mu$.
Then $D_L\le d_C$, so the corresponding limit is $p_C^2$.

A finite lag requires the same component. To remove a
finite truncation of the component list one may take the
omitted union as a single invariant set in (4)–(6).
Its limiting two-member mass on $A_L$ is the square of
its density and can be made arbitrarily small. This proves
(1), and $A_\infty$ is interchangeable with $A_L$ by
[MEETING (1)](MEETING.md). The two criteria follow.

[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/UNCORRECTED.md


## 5. Resolving the periods without testing either endpoint for a return

There is also an exact distribution at each fixed integer
radius. For $k\ge1$ set
$$
       H_k=\lim_n\Pr\{\exists\,0\le j<k\ \ T^j x=y\mid A_L\},
                       \qquad H_0=0 .
$$
Use the same oriented pair $x=T^La,y=T^L(a+1)$ as in §1.
Then these limits exist and
$$
 \boxed{\begin{aligned}
       H_k&=\sum_{C\ \mathrm{cyclic}} p_C^2\min(1,k/d_C),\\
       d(2H_d-H_{d-1}-H_{d+1})
                    &=\sum_{C:\,d_C=d}p_C^2\qquad(d\ge1).
 \end{aligned}}                                                    \tag{9}
$$
In particular $2(2H_2-H_1-H_3)=(1-p)^2$ for the failure
density p. The finite experiment for these three numbers
tests equality to the other endpoint at dates $0,1,2$
after L. It does not require evaluating a period or
identifying a cycle.

We give the phase argument. For fixed cyclic C, let
$\theta_C$ be its time phase modulo $d_C$ from
[MEETING §4](MEETING.md). For $0<j<d_C$ take
$$
       F(z)=\mathbf1_C(z)\exp(2\pi i j\theta_C(z)/d_C)
$$
evaluated only on C and zero elsewhere. We claim
$$
          \mathbb E[F(a)\overline{F(a+1)}\mid A_L]\to0,     \tag{10}
$$
where the left hand side denotes conditional expectation.
In (4) replace $\mathbf1_{I_C}$ by the product of these
two marks. It can still be read at the representatives,
since each simultaneous step multiplies the two marks by
the same scalar of modulus one. On the full cells formula
(5) of MEETING with $\zeta=1$ gives
$p_C\operatorname{erfc}(\sqrt{\mu/w}\,v)$ in place of
$K_C(v,c)$. If the first member was the higher grade,
conjugation has no effect on this real limit. The
remaining proof of (4) applies to the bounded complex
product, dominated in absolute value by one, and the new
integral tends to zero as $c\uparrow1/\mu$. This proves
(10) by (6).

Thus the relative phase on $I_C$ in the conditional
experiment tends to the uniform residue modulo $d_C$ by
finite Fourier inversion, on total mass $p_C^2$ by (4).
When both endpoints have reached the cycle, the event in
(9) tests whether the relative phase is one of the first
k residues. The restriction to the cycle loses negligible
probability on $I_C$ by §4. On each escaping component
the probability of any fixed bounded lag tends to zero,
by (7) and the positive-gap law (4), or by taking
$s\downarrow0$ in that component's contribution to (1).
Remove the omitted components as in §4. This proves the
first equality in (9). The second follows by successive
differences since $H_k-H_{k-1}=\sum_{d_C\ge k}p_C^2/d_C$.
The shortcut has only the standard cycle of length two
as observed in MEETING.

