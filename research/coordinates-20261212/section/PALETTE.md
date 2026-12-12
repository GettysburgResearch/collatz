# All outcomes present in a block, including outcomes of vanishing frequency

**Proposed written theorem, source-qualified.** A fixed number of
sampled positions does not in general find all the eventual
component labels in an interval. We give a simultaneous result
at the scale $\log D\asymp\sqrt{\log X}$, where D is the number
of consecutive starts observed about a typical anchor of size X.
Two such intervals of the same logarithmic width give **identical
sets of actual counted classes** by an early clock date with
probability tending to one. They can be separated by any fixed
power of their width. We also propose a distribution for the
exponents of the multiplicities in each eventual component.

We use the stated inputs of [LANDSCAPE](LANDSCAPE.md),
[POPULATION](POPULATION.md) and [GRIDS](GRIDS.md), including
the PR 231 trit argument and the PR 212 and PR 230 coalescence
arguments. We give an additional short-block calculation at the
end. All clocks count shortcut steps.

## 1. Statements

Let x be uniform on the integers in $[X,2X)$ and write
$m=\log_2 X$. Let f be a finite or countable coloring of positive
integers, invariant on T-edges above a fixed cutoff, with natural
probabilities $p_b$ summing to one. The case of interest is the
actual component, including any components escaping to infinity.
For those labels we use the density, total mass and positivity
inputs listed in [NEIGHBORS](NEIGHBORS.md).
Take any fixed finite list of intervals
$$
     \mathcal B_j=x+s_j+[0,D_j)\cap\mathbb Z,\qquad
     |s_j|\le 2^{C\sqrt m},\qquad
     (\log_2 D_j)/\sqrt m\to c_j\in(0,\infty)
$$
with integer shifts and lengths chosen in advance. Use the
interval I, function F, constants $\mu,a$ of LANDSCAPE.

* **Before the color decision.** At date $t=\lfloor\eta m\rfloor$
  for any fixed $0<\eta<1$ take the set of all pairs
  $(Q_t(y),T^t y)$ with $y\in\mathcal B_j$. If $c_i\le c_j$,
  the set for i is a subset of the one for j with probability
  tending to one. Equality of the limiting widths gives equality
  of sets. This conclusion keeps both the exact grade and the
  exact state. It also holds for all later dates by persistence.
* **After the decision.** Start coalescing Brownian motions of
  variance rate $1/4$ at the points of the intervals $c_j I$
  on one common line and run for time $1/\mu$. Give each distinct
  final motion an independent label of law p. Write $b(z)$ for
  the outcome at initial coordinate z. The dense countable
  interpretation given below suffices. The sets of colors in
  the blocks converge jointly in law to the sets of labels on
  the respective intervals. Jointly with these sets, for each
  color b in any fixed finite list,
  $$
    \boxed{\quad \frac{\log_2(1+\#\{y\in\mathcal B_j:f(y)=b\})}
                              {\log_2 D_j}
          \ \Longrightarrow\
       \sup_{z\in c_j I:\ b(z)=b} F(z/c_j)\quad}                  \tag{1}
  $$
  with empty supremum zero. In particular, at equal limiting
  widths these exponents differ by $o_{\Pr}(1)$ across the blocks.
  The limits depend on the widths, not on the relative shifts.

For one interval $c I$, let $K_c$ be the number of **distinct
motions** at time $1/\mu$. Then
$$
      \mathbb E K_c=1+2ac\sqrt{\mu/\pi},\qquad
      \Pr(K_c\ge2)=\operatorname{erf}(ac\sqrt\mu).
                                                                    \tag{2}
$$
The limiting probability of seeing just one color in the full
block is $\mathbb E\sum_b p_b^{K_c}$. It is one for a single
positive c if and only if one color has full probability.
With component labels this is equivalent to Collatz by positivity.
For the two colors indicating whether 1 is reached the same
criterion applies. These formulae do not determine p.

To define the experiment, include the endpoints of the specified
intervals, zero and all points of a nested sequence of finite
meshes of vanishing spacing. Consistent coalescing motions on
this countable set suffice. On a finite ordered mesh the number
of remaining motions is one plus the number of adjacent pairs
still separated, by order preservation. At time s an initial
gap w survives with probability $\operatorname{erf}(w/\sqrt s)$
by the Brownian reflection principle. Refine and use monotone
convergence to obtain the first identity of (2) and almost sure
finiteness. The two extremes give the second identity. Each fixed
mesh point agrees in the limit with some arbitrarily near points
on either available side almost surely, by the pair formula.
Taking a countable intersection handles all the chosen points.
The law of the sets and suprema is independent of the choice
of dense meshes, by passing to the union of two choices.

## 2. Preparing grades and a finite list

Use x as common anchor. Work with the full containing interval
of offsets $[-2^{C'\sqrt m},2^{C'\sqrt m}]$ with integer rounding
and $C'$ large enough. Choose a common date $J=\lceil C''\sqrt m\rceil$
with a sufficiently large fixed $C''$. Write
$$
             z_i=(Q_J(x+i)-J/2)/\sqrt m .
$$
By LANDSCAPE the $z_i$ in block j fill $c_j I$ in Hausdorff
distance in probability, with the upper and lower exponent
bounds there after rescaling. Its proof applies with any common
J for which $J/\lceil\log_2 D_j\rceil$ stays bounded and
sufficiently large. The distribution of the prefix at a shifted
anchor is the translated uniform distribution. We use only
finitely many blocks. Changing the joint x-prefix to Haar
through any date $t=\lfloor\eta m\rfloor$, $\eta<1$, has
total variation cost $O(2^t/X)$.

Use the offsets R of POPULATION with center zero, starting
with the possibly negative offsets i. By its drift estimate
$\mathbb E V_J\ll\sqrt m$ for the containing interval, taking
$C''$ large. In particular, all but a vanishing probability
has $V_J\le m^3$. These estimates are about distinct classes,
even though we still keep multiplicities for (1).

Choose a fixed small mesh size $\delta>0$. In each block take
points of a mesh of its limiting interval of gaps at most
$\delta$, with endpoints, requiring $O(1/\delta)$ points. Use
a common refinement including other blocks' mesh points in
any overlap. Select a representative of nearest $z_i$ to
each requested coordinate, taking actual extrema at the two
ends. Use only the J-prefix to decide and break ties. With
probability tending to one, all selected coordinates differ
from their requests by $o(1)$ and are in the required order.
One can use deterministic shrinking tolerances by convergence
in probability.

Conditional on that prefix $x=l+2^J v$, the selected arms
are $3^{q_i}v+d_i$ in the remaining integer v, with
$d_i=3^{q_i}l/2^J+R_i$ integral. Relative to the selected arm
of least count, their grade spread is $O(\sqrt m)$ and their
integer shifts are bounded by $2m^6 3^{O(\sqrt m)}$ by
cancellation of the common center. The least arm has
logarithmic size $M=m-\mu J+O(\sqrt m)\sim m$, and the
length in v times its slope is comparable to its size.
The spacing is a power of three. The positive ordinary inputs
cannot encounter a color defect through J. Thus GRIDS applies
on each good prefix, uniformly by taking subsequences. It
gives exactly the joint limiting color law on the selected
mesh at time $1/\mu$. Repeated mesh coordinates across blocks
give the same color. More strongly, they give the same
counted class by date t with probability tending to one, by
the two-arm comparison of [PR 231, RANGE (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
on the Haar continuation. This last assertion uses normalized
offsets at most $2m^6$ and grade differences $o(\sqrt m)$.

## 3. Why the mesh misses no counted class

In one block consider the whole family whose J-grades are
between two successive selected grades, including ties.
Use [POPULATION](POPULATION.md) starting on the J-prefix with
the center $l/2^J$, keeping only distinct classes. Its
parameter S may be taken as $3\delta\sqrt m$ for fixed
$\delta$ and large m on good prefixes. Indeed the range
is at most $2\delta\sqrt m$ and the log offset weight is
$O(\log m)$. For any fixed $1/2<\lambda<3/2$ and small
enough $\delta$, the probability that **three** or more
classes remain in this family at t is
$O_\eta(\delta^{2\lambda})$. Use, for instance, $\lambda=1$.
When the two selected ends stay distinct and there are at
most two classes, every arm attaches to one of the ends.

There is a separate issue when both ends agree but an interior
arm might still differ. Here is the ordering argument with the
delay controlled. In the whole containing block of offsets
look at date $J'=J+\lceil m^{2/3}\rceil$.
By (3) of POPULATION from date zero,
$\mathbb E N_{J'}=O(1+m^{1/6})$.
Also $V_{J'}\le m^3$ with high probability by the drift
estimate. All the centered grades have changed by $o(\sqrt m)$
in probability since J, by Hoeffding and the expected number of
classes at J. At $J'$ choose the actual smallest and largest
grades of our family, with their representatives. Their
positions on the $\sqrt m$ scale differ by $o_{\Pr}(1)$ from
the corresponding selected endpoints. Each of these new ends
therefore fuses with its old end by t with probability tending
to one, again by RANGE (4).

Use [RANGE (5) and §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
at $J'$. For any fixed $0<\epsilon<\eta/2$, with probability
tending to one every comparison between a remaining class
and either new end fuses within $\epsilon m$ steps of its
first grade equality after $J'$ (including equality there).
Indeed on $V_{J'}\le m^3$ the union bound costs
$O((1+m^{1/6})\sqrt{\log m}/\sqrt{\epsilon m})$. The comparison
list is fixed before exposing future digits. By the time
these new ends have equal grade every intermediate arm must
have touched one boundary, since count increments are zero or
one. If the ends agree at t but some intermediate arm is still
separate, the first grade contact of the ends must therefore
be in the last $\epsilon m$ steps up to t, outside the small
failure event just bounded. By the pair first-contact law
of [PR 231, CLOCK (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md),
its limiting probability tends to zero with $\epsilon$,
by continuity at positive times. For a fixed mesh take m to
infinity first, then $\epsilon$ to zero.

Summing over the mesh segments, the upper limiting probability
of any missing class is $O_\eta(\delta^{2\lambda-1})$.
Moreover on success **each arm attaches within its mesh
segment**. Endpoints in two blocks that represent the same
coordinate fuse, as in §2. Taking $\delta$ to zero gives
the claimed exact set inclusion for nested limiting intervals.
Since all arms stay above the defect cutoff through t, the
joint color-set convergence follows from the mesh law.

## 4. Multiplicities

On the same event each color occurs only within segments with
a selected representative of that color at one of the ends.
The upper bound of LANDSCAPE on each slightly enlarged closed
segment thus gives the upper estimate of (1) with an error
tending to zero with $\delta$, by uniform continuity of F
on I. Summing a fixed finite number of counts costs $o(1)$
in the exponent.

For the reverse inequality, fix the mesh and take a smaller
radius $h>0$ around each intended coordinate. All classes there
in the block, together with the chosen representative, fuse by
t except with upper limiting probability $O_\eta(h)$ per point.
This is the family estimate (3) of POPULATION and Markov's
inequality from date J with $S=O(h\sqrt m+\log m)$. On success
the representative's color has at least the count supplied by
(2) of LANDSCAPE on the open neighborhood. This gives at least
the coordinate's own F exponent with arbitrarily small loss,
including at endpoints by continuity. Take h to zero at fixed
mesh. Consequently the exponents are approximated in probability
by the maxima on the selected mesh with a loss tending to zero
as the mesh is refined. Nested maxima in the Brownian experiment
increase to the suprema in (1). This proves the joint assertion,
including the color sets. For countably many colors one can
retain a finite list and an extra remainder color at each
fixed mesh, with the probability of any remainder bounded by
the mesh size times its marginal probability in the limit.

## 5. The scales on either side

Take one block of length D at x. For
$k=\lceil\log_2 D\rceil\to\infty$ with $k=o(\sqrt m)$,
$$
 \boxed{\qquad
    \Pr(\text{more than one color})
       =\left(1-\sum_b p_b^2+o(1)\right)
              \frac{2a\sqrt{\mu}}{\sqrt\pi}\frac{k}{\sqrt m}.
       \qquad}                                                      \tag{3}
$$
In this range absolute $o(1)$ errors would be insufficient.
Cut at $t=\lfloor m/3\rfloor$. By POPULATION with
$\lambda=1$, at least three counted classes cost
$O(k^2/m)=o(k/\sqrt m)$. One class cannot contribute.
The mass with two classes is $O(k/\sqrt m)$ by (3) there.
On all the prefixes discard $V_t>m^5$, costing $O(m^{-4})$
by the drift estimate. Also discard any centered grade larger
in absolute value than $2\sqrt m\log m$, at superpolynomially
small cost. Indeed after $C_1k$ steps the expected number of
arms is $O(k)$ for large fixed $C_1$, the grades at that date
are $O(k)$ and each individual continuation is fair.

On every remaining two-class prefix let g be the grade gap.
The argument of [NEIGHBORS §2](NEIGHBORS.md), with $t$ as
the cut, gives conditional probability of distinct colors
$$
     \left(1-\sum p_b^2\right)
            \operatorname{erf}(g/\sqrt{n-t})+o(1),
                       \qquad n=\lfloor m/\mu\rfloor .
$$
Indeed the two shifts relative to their common center are
polynomially bounded before changing base, the slope exponent
range is $O(\sqrt m\log m)$, and the remaining ordinary
length in the quotient is a fixed positive power. The binary
probability of two classes still being separate at n uses the
same formula without the prefactor, also with uniform $o(1)$.
The comparison costs $o(k/\sqrt m)$ after integration, since
only the surviving prefixes are used. The full binary
probability at n is
$(1+o(1))\operatorname{erf}(ak/\sqrt n)$ by
[PR 231, RANGE (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
and the extreme-count convergence of LANDSCAPE. Its small
argument expansion proves (3).

If instead $\log_2 D/\sqrt m\to\infty$, every specified
finite list of positive-probability colors is present with
probability tending to one. It suffices to take a subblock
of width $2^{c\sqrt m}$ with c arbitrarily large and apply
§1. For a fixed number of equally spaced mesh points the
merger probability tends to zero with c by the pair formula,
so $K_c\to\infty$ in probability. This proves the claim by
independent marking.

## 6. Nearest changes

In a nonconstant coloring with at least two positive masses, let
$R_\pm$ be the least $d>0$ with $f(x\pm d)\ne f(x)$, using only
positive starts and setting the radius to infinity if absent.
For $c>0$,
$$
    \Pr(\log_2 R_\pm> c\sqrt m)
                   \longrightarrow \mathbb E\sum_b p_b^{K_c}.
$$
Apply §1 to the two blocks extending in opposite directions
from x. Their color sets agree with probability tending to
one. The limit on the right is continuous in c since the
probability of a new motion in an added interval is at most
a constant times its length by (2). It tends to one as
$c\downarrow0$ and to zero as $c\to\infty$. Thus both
radii are finite with probability tending to one and
$$
                   \log_2 R_+-\log_2 R_-=o_{\Pr}(\sqrt m)
$$
on that event, by testing a fixed fine grid of thresholds.
This symmetry is on the logarithmic scale. It implies no
bounded ratio of the actual radii.
