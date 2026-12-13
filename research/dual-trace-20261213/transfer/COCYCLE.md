# A signed first-hit current on the irrational rotation

**PROPOSED written theorem, source-qualified.** Use the shortcut
$T(2x)=x$, $T(2x+1)=3x+2$ on the positive integers. Put
$\gamma=\log_2 3$ and $\mu=1-\gamma/2$. Given a nonempty finite
set B of positive odd integers prime to three, let $q(x)$ be the
number of odd departures **before first visiting B**. Set
$q(x)=\infty$ on a miss. Let $d_i$ be the ordinary natural density
of starts whose first visit to B is at i, and $d=\sum_{i\in B}d_i$.
In particular $q(i)=0$ for $i\in B$ even on a cycle.

We construct an integrable signed edge current over rotation by
$\gamma$ on the circle. Its generating function $A(z)$ has absolutely
summable coefficients, computable one at a time by bounded tests.
It satisfies
$$
 A(1)=0,\qquad
 \boxed{\displaystyle
      \lim_{z\uparrow1}\frac{A(z)}{\sqrt{1-z}}
                      =\sqrt 2\,\mu\,d^2 .}                         \tag{1}
$$
Recording the target of the smaller clock gives the contribution
$\sqrt 2\,\mu\,d_i d$ to (1). Recording the targets of **both**
finite clocks in increasing order gives the matrix
$\sqrt 2\,\mu\,(d_i d_j)_{i,j\in B}$. The scalar and one-target
observables have finite coefficient tests even if no decision
procedure for eventual visits is available.

A version with no generating function is
$$
 \boxed{\displaystyle
 \lim_{H\to\infty}\frac1{\sqrt H}
 \sum_{x\ge1}\log_2\!\left(\frac{2x+2}{2x+1}\right)
    \operatorname{sgn}\big(q(2x+1)-q(x)\big)
    {\bf1}_{\min(q(x),q(2x+1))\le H}
                 =\frac{2\sqrt2\,\mu}{\sqrt\pi}\,d^2 .}            \tag{2}
$$
The sign compares the two clocks with $\infty$ last and equals zero
on ties, including two misses. Each sum in (2) is absolutely
convergent and can be cut at $x<2^{16(H+1)}$ with exponentially
small error as $H\to\infty$ for fixed B.

For $B=\{1\}$, attaining the full value with $d=1$ in either (1)
or (2) is equivalent to universal convergence. In fact, if any
start misses 1, its orbit has a positive odd trit unit y, and the
positive-density set of starts visiting y also misses 1. The
**open step** is to prove this full value independently. Positive
and negative contributions at a clock receive equal weight in (2).
The check that each threshold is decidable gives no control of
this limit by itself.

### Inputs

The proof uses the following proposed results with their listed
inputs and review status.

* [VANDERMONDE (2)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md)
  gives the two- and three-arm first counted merger upper bounds.
* [GRIDS §§1–3](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/GRIDS.md)
  and [COALESCENCE §§2–4](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/marks/COALESCENCE.md)
  give the joint Brownian limit, including the landing and color
  arguments. Section 3 explains the sign information from these
  proofs. The conditioning in §4 follows
  [NEIGHBORS §§2–3](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/NEIGHBORS.md).
* [BOUNDARY §§1–2](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/BOUNDARY.md)
  yields existence of the densities, since first-target and miss
  indicators are invariant above $\max B$. The positive lower
  bound for a single trit unit follows from
  [JUMPS (2)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/JUMPS.md)
  together with existence of its ordinary density.

## 1. A path with eventually constant reduction

For Lebesgue-uniform $t\in[0,1)$ let
$$
  R t=\{t+\gamma\},\qquad X_k(t)=\lfloor2^{k+t}\rfloor,\qquad
  Y_k(t)=q(X_k(t)),\qquad Z_k(t)=1+Y_k(Rt).
$$
For recording targets attach the target i to each finite value.
The shift S adds one to a finite clock, retaining its target, and
fixes $\infty$. Use the complete graph on these vertices. An edge
$[u,u]$ is empty. Reduce paths by cancelling each immediate
backtrack, equivalently by the unique reduced word in oriented
edges with reversal as inverse. Put $p_k(t)=[Y_0(t),\ldots,Y_k(t)]$.
Consider the reduced product
$$
        \alpha_k(t)=p_k(t)[Y_k(t),Z_k(t)](S p_k(Rt))^{-1}.
$$
This path has the same initial and terminal vertices for every k.
Its limit $\alpha(t)$ exists by **eventual equality** for almost
every t. Iterating the same construction for positive rotation
steps amounts to concatenating the corresponding shifted paths
$\alpha(t),S\alpha(Rt),\ldots$. Thus we have a path cocycle.

Indeed, among $Y_k,Y_{k+1},Z_k,Z_{k+1}$ the probability of at least
two distinct vertices is $O_B(k^{-1/2})$ and of at least three is
$O_B(k^{-3/2})$. To check this for $k\ge2$, use the common base
$w=\lfloor2^{k-2+t}\rfloor$. Each unshifted input is
$2^r 3^e w+c$ for $e=0$ on the Y side and $e=1$ on the Z side,
with $0\le r\le3$ and bounded integer c. Here
$\lfloor t+\gamma\rfloor$ is one or two. Take r steps on this
input. The result is $3^g w+b$, with fixed b and $g=e+Q_r$ for
each of finitely many choices, where $Q_r$ counts odd inputs in
those steps. The clock of the original vertex is now g plus the
remaining count. No arm can visit the target set within these
steps and $\lfloor k/2\rfloor$ further steps for large k, by the
halving lower bound.

A counted merger of these affine arms, meaning agreement in both
state and cumulative grade including g at the same later date,
forces equality of the two vertices. This merger test through
$\lfloor k/2\rfloor$ depends only on that many binary digits of w
since equal grades give equal slopes on the unread variable.
The distribution of w has density bounded against uniform on its
complete octave. Use the fixed-data estimates in VANDERMONDE on
all possible pairs and triples, dropping the restrictions selecting
their offsets. The displayed probability bounds follow. Whenever
there are at most two vertices, the path around this quadrilateral
reduces to the empty path. Therefore $\alpha_{k+1}=\alpha_k$
except on a summable sequence of events.

## 2. The abelian current and its finite coefficients

Take values in $\ell^1(\mathbb N_0)$ with basis $e_h$. The signed
edge observable is
$$
 J(u,v)=\operatorname{sgn}(v-u)e_{\min(u,v)}
$$
for distinct numerical clocks and zero otherwise. With targets
attached we still compare only clocks. It is antisymmetric and
equivariant under S, which acts on sequences by $S e_h=e_{h+1}$.
Sum it along a path. For the target-specific versions restrict to
the indicated smaller target or ordered pair of targets, which
preserves both properties. The sum on a path is unchanged by
reduction. The difference between $J(\alpha_{k+1})$ and
$J(\alpha_k)$ has norm at most four and vanishes off the
three-vertex event. In particular $J(\alpha)$ is integrable and
$$
       \|J(\alpha_k)-J(\alpha)\|_{L^1(dt;\ell^1)}=O_B(k^{-1/2}).
$$
This is a bound for the signed observable. Undoing cancellations
can create long conjugate words in the full path.

Put $A=\mathbb E J(\alpha)$, $A(z)=\sum_{h\ge0} A_h z^h$, and
$j_k=\mathbb E J(Y_k,Y_{k+1})$. The connector $[Y_k,Z_k]$ costs
$O_B(k^{-1/2})$ in expected norm. Rotation invariance of Lebesgue
measure therefore gives
$$
       A=\lim_{K\to\infty}(I-S)\sum_{k<K}j_k\quad\text{in }\ell^1,
       \qquad \sum_{h\ge0} A_h=0 .                                 \tag{3}
$$
For each fixed h the sum $U_h=\sum_{k\ge0}j_k(h)$ is absolutely
convergent. Indeed for $k\ge16(h+1)$ and $k$ sufficiently large
in terms of B, a finite $Y_k\le h$ requires at most h ones in the
first $\lfloor k/2\rfloor$ parities. The complete octave, bounded
sampling density and parity bijection give an exponentially small
upper bound. The same holds for $Y_{k+1}$. Consequently
$$
 A_h=U_h-U_{h-1},\qquad U_{-1}=0,\qquad
 \sum_{h\le H}(H+1-h)A_h=\sum_{h\le H}U_h .                        \tag{4}
$$
Here $U_h\to0$ by (3). To compute $U_h$ to any given precision for
the scalar or smaller-target version, it suffices to recognize a
visit with at most h odd departures. One iterates until the target
is reached or the $(h+1)$-st odd departure has been made. Positive
inputs cannot halve forever. All needed comparisons are then
determined. Logarithmic weights of the cells are explicit. For
the version requiring a target also on the larger side, identifying
the second target can instead require a later hit.

In the scalar case $\sum_{h\le H}U_h$ is exactly the sum in (2).
Indeed the two possible successors of $x=X_k(t)$ are $2x$ and
$2x+1$. The even one gives no change since B consists of odd
integers. The odd one occurs on a cell of length
$\log_2((2x+2)/(2x+1))$.

## 3. Ordered clocks at the end of a smooth progression

We detail the consequence of GRIDS used for taking a sign. In the
notation of that note let the two arms be
$$
   x_i=3^{s_i}z+b_i,\qquad z=3^j v+c,\qquad
   \min(s_1,s_2)=0,\qquad 0\le s_i\le C\sqrt M .
$$
Here v is uniform on consecutive integers, $z\asymp2^M$,
$3^j\#\{v\}\asymp 2^M$, $\log_2\#\{v\}/M\to\rho>0$ and
$\log(2+|b_i|)=o(M)$. Set $L_i=s_i+q(x_i)$. Use the scalar sign
for $L_2-L_1$, or retain targets of the smaller clock or of both
clocks in the stated way. Write D for $d^2$, $d_i d$ or $d_i d_j$
respectively, with i,j now indexing **targets** in the last two
expressions. Then the expected selected sign is
$$
       D\,\operatorname{erf}\big(\sqrt{\mu/M}\,(s_2-s_1)\big)+o(1).
                                                                    \tag{5}
$$
Every finite clock also satisfies $L_i=M/(2\mu)+O_{\Pr}(\sqrt M)$,
in the sense that the probability of a hit outside these bounds
can be made arbitrarily small by increasing the implicit constant.
The errors apply along every sequence under the stated hypotheses.

For clarity about (5), a limit for two **different colors** alone
would not suffice. Pass to a subsequence with $s_i/\sqrt M$ convergent.
GRIDS §§2–3 give the joint ordered coalescing Brownian system of
variance rate $1/4$ up to each time $(1-\kappa)/\mu$, with
$0<\kappa<\rho/4$. At the common landing height $2^N$,
$N=\lfloor\kappa M\rfloor$, the absolute landing grades g, centered
at $(M-N)/(2\mu)$ and divided by $\sqrt M$, converge to these
positions divided by $\mu$. The menu comparison in GRIDS §3 uses
bins of width $\epsilon$ in this normalization and preserves
**exact** equality of the final hit clocks within a bin, with
limiting error $O(\epsilon/\sqrt\kappa)$ per selected bin.
Indeed the comparison gives equal absolute grades on synchronous
merging before any target is reached. It applies simultaneously to
the fixed finite B since those early states stay high.

On a finite hit the further count after landing differs from
$N/(2\mu)$ by $O_{\Pr}(\sqrt N)$, with an additional possible change
$O(\epsilon\sqrt M+1)$ for using a bin representative. To see this,
use COALESCENCE (7) separately for first visits to each member of B.
On the color for i, the first B-hit is exactly the first i-hit. For
a fixed representative grade the angular sampling in GRIDS §3 has
bounded density, so the estimate transfers by the same rounding
and bounded-factor comparison as there. The selected-bin use is
justified by mean conditional bin convergence on the cells, as in
COALESCENCE §3. Thus in the successive limits $M\to\infty$,
$\epsilon\downarrow0$, $\kappa\downarrow0$, the finite final
clocks, after centering and scaling, agree up to vanishing errors
in probability with the corresponding Brownian terminal positions
divided by $\mu$.

In particular coalesced particles have equal clocks on a hit,
up to vanishing exceptional probability. One can first take the
particles coalesced by $(1-\kappa)/\mu$, when their equal positions
lie in the same bin, and then use continuity of the collision
probability as $\kappa$ decreases. Distinct terminal positions are
strictly ordered according to the initial order. The probability
of a positive limiting gap smaller than a tolerance tends to zero
with that tolerance. Their colors, including the miss color, are
independent with the ordinary probabilities by the coloring step
in GRIDS §3. This assignment applies on the distinct-particle
event by the same box argument there. It also follows for any
prescribed pair of colors by subtracting the common-color
contribution on the coalesced event. One-hit and one-miss outcomes
cancel in expectation by symmetry, including when one prescribes
the only finite target. Two finite hits yield the factor D. The
signed reflection probability at time $1/\mu$ is the error function
in (5). This proves (5) and the asserted tightness.

## 4. The sign of a single odd extension

Let $x$ be uniform on $[a2^k,b2^k)$ for fixed $1\le a<b\le2$.
For large k the clocks of interest are
$$
                  q(x),\qquad q(2x+1)=1+q(3x+2).
$$
Write $W$ for the selected sign of the second clock minus the first,
with the same choices as in §3. Let $h_*$ be their minimum, setting
$h_*=0$ on a double miss where $W=0$. We claim
$$
   \lim_{k\to\infty}\sqrt k\,\mathbb E[W f(h_*/k)]
        =\frac{2\sqrt\mu}{\sqrt\pi}\, D\, f(1/(2\mu))              \tag{6}
$$
for every bounded f continuous at $1/(2\mu)$. This includes bounded
sequences of tests tending to the same value whenever the argument
tends to $1/(2\mu)$.

Use a Haar binary base for the first $m=\lfloor\epsilon k\rfloor$
steps of $x$ and $3x+2$, with $0<\epsilon<1/4$. Let $G_1,G_2$ be
the grades starting at 0 and 1. Put $D_l=G_2(l)-G_1(l)$ and let
$\tau$ be the first counted merger. Each new parity is marginally
fair given the previous low bits since the slopes in the fresh
coordinate are odd. Thus $D_l$ is a martingale starting at one,
with jumps of size at most one and no more jumps after $\tau$.
By the two-arm bound,
$$
   \mathbb E D_m=1,\qquad
   \mathbb E D_m^2\le 1+\sum_{l<m}\Pr(\tau>l)\ll\sqrt{m+1},\qquad
   \Pr(\tau>m)\ll (m+1)^{-1/2}.                                    \tag{7}
$$
The low m bits have exponentially small total variation error from
Haar on the given interval. No target can be met that early. Thus
absorbed prefixes contribute zero. In particular
$\mathbb E|W|\ll_B k^{-1/2}$ by taking a fixed fraction of k.

Discard prefixes on which a grade differs from $m/2$ by more than
$2\sqrt k\log k$, or an additive intercept in the affine formula for
either iterate exceeds $k^4$. This costs $o(k^{-1/2})$ by the fair
bit bounds and the expected intercept $m/4$ on each arm. The latter
follows from iteration of $y\mapsto(3^e y+e)/2$ with independent fair
bits e. Also discard $|D_m|>C\sqrt k$ at cost $O(C^{-2}/\sqrt k)$ by
(7), letting C grow after taking k to infinity.

On a remaining prefix, order the arms by grade and use the smaller
grade $g=\min_iG_i(m)$. Writing $x=2^m v+l$ for the given prefix l,
the two states are $z=3^g v+c$ and $3^{|D_m|}z+b'$, with integral
constants, where $|b'|\ll 3^{|D_m|}(k^4+1)$ by the affine formulas.
Indeed the original second input only differs from three times the
first by two. We have
$$
   M=k-m+\gamma g=k-\mu m+O(\sqrt k\log k),\qquad
   \log_2\#\{v\}=k-m+O(1).
$$
These data meet §3 uniformly by the sequential criterion. The common
removed grade g must be added to both final clocks. On a finite hit
this gives $g+M/(2\mu)+o_{\Pr}(k)=k/(2\mu)+o_{\Pr}(k)$. Thus (5)
with the original orientation applies, times $f(1/(2\mu))$. Multiply
the conditional $o(1)$ error by the survivor probability in (7).
After replacing M by $k-\mu m$ and letting C grow, we obtain
$$
 \mathbb E[W f(h_*/k)]
   = D f(1/(2\mu))\,
        \mathbb E\operatorname{erf}\big(\sqrt{\mu/(k-\mu m)}\,D_m\big)
        +o_\epsilon(k^{-1/2}).
$$
The expectation on the right can include all Haar prefixes since
$D_m=0$ on absorption. By $\operatorname{erf}(z)=2z/\sqrt\pi+O(z^2)$
on the whole real line and (7), after multiplication by $\sqrt k$ it is
$$
          \frac{2\sqrt\mu}{\sqrt\pi}\,(1-\mu m/k)^{-1/2}
                  +O(\sqrt{(m+1)/k}).
$$
Letting $\epsilon$ decrease proves (6). Keeping the **signed**
grade gap has removed the unknown harmonic coefficient for
absolute survival.

## 5. Summation in the clock variable

In the vertical pair $Y_k,Y_{k+1}$ only the odd extension contributes.
The weights of x in §2 are $(2x\log2)^{-1}+O(x^{-2})$ over the
octave. Use (6) on fixed subintervals, then approximate this smooth
weight by step functions, using the $O(k^{-1/2})$ bound for total
absolute contribution. This yields
$$
     \lim_{k\to\infty}\sqrt k\sum_{h\ge0} j_k(h) f(h/k)
                 =\frac{\sqrt\mu}{\sqrt\pi}\,D\,f(1/(2\mu)).       \tag{8}
$$
The factor one half comes from $\int_1^2 du/(2u\log 2)=1/2$.

For the partial sum $\sum_{h\le H}U_h$, use $f(h/k)={\bf1}_{h\le H}$
in (8) along sequences $k/H\to y>0$, excluding the single value
$y=2\mu$. The limit has the indicator $y<2\mu$. The bound
$\|j_k\|_1\ll (1+k)^{-1/2}$ dominates the normalized sum on
$k\le16(H+1)$ by a constant times the integrable density
$y^{-1/2}$. The remaining tail is exponentially small by §2.
Consequently
$$
   \lim_{H\to\infty}\frac{\sum_{h\le H}U_h}{\sqrt H}
     =\frac{\sqrt\mu}{\sqrt\pi}D\int_0^{2\mu}y^{-1/2}dy
     =\frac{2\sqrt2\,\mu}{\sqrt\pi}D .                             \tag{9}
$$
This proves (2) and the target refinements. By (4),
$A(z)=(1-z)^2\sum_{H\ge0}z^H\sum_{h\le H}U_h$. The elementary
Riemann-sum limit
$(1-z)^{3/2}\sum_{H\ge0}\sqrt H\,z^H\to\Gamma(3/2)=\sqrt\pi/2$
proves (1).

In particular the mean signed current A cannot have an absolutely
summable potential $U$ with $A=(I-S)U$ when $d>0$, although (3)
places it in the norm closure of such differences. Any such potential
on the nonnegative clocks must be the sequence in (4), contradicting
(9). Thus summing absolute edge currents as if the rotation transfer
had an integrable potential would lose a first-hit term even for the
ordinary target 1.

## 6. Formal scope and finite replay

[Cocycle.lean](Cocycle.lean) uses Lean 4.36.0 with Std. The theorem
`signedTotal` proves the exact signed mean in (7) on the full binary
grid for the actual starts $x,3x+2$. The proof derives the two-lift
martingale identity from the shortcut map. The remaining printed
results verify the scalar coefficient test by truncation, cancellation
of the four-edge increment on a two-vertex square, the formula for
that increment and the index shift in (3). The printed axioms use
only `propext` and `Quot.sound`. Probabilities, asymptotics,
conditional progressions and the passage to the limit are outside
this formalization.

[check_cocycle.py](check_cocycle.py) checks the paired raw grades
through depth 13. For $B=\{1\},\{5,7,11\}$ it also checks the
scalar path identities with $(K,H)=(6,4),(8,9),(10,18)$. It splits
$2^t\in[1,2)$ into $3\cdot2^K$ equal cells and represents all sums
of log weights by exact products of rational numbers. In particular
the finite rotation identity includes the last connector. At the
largest K the two tests reported respectively 5,673 and 4,553 changes
of reduced path over all cells and all ten increments per cell.
These are finite checks only.

Replay from this directory with

```sh
lean -DwarningAsError=true Cocycle.lean
python3 -OB check_cocycle.py
```
