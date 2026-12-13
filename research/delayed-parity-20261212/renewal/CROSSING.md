# A ratio-three crossing test at the middle grade

**PROPOSED written theorem.** Use the shortcut Collatz map
$T(2v)=v$, $T(2v+1)=3v+2$ and let $q_n$ count odd departures
in n steps. Logs are natural. Put
$$
       \nu=\tfrac12\log(4/3),\qquad R=(4/3)^{n/2}
$$
with n even. For any positive real X define the signed harmonic
sum
$$
 \begin{aligned}
   D_n(X)=\sqrt{\frac{\pi n}{2}}\left(
       \sum_{\substack{X<x\le 2X\\q_n(x)=n/2\\T^n x\ {\rm even}}}\frac1x
       -\sum_{\substack{2X/3<x\le X\\q_n(x)=n/2\\T^n x\ {\rm odd}}}\frac1x
                                    \right).                     \tag{1}
 \end{aligned}
$$
Equivalently, on $2X/3<x\le2X$ at this grade, subtract the
odd terminal bit from $\mathbf1_{x>X}$. The entire test uses
just the start, the middle-grade mask and one further bit.

**Criterion.** The full Collatz conjecture is equivalent to
$$
       \boxed{\displaystyle
       \limsup_{n\to\infty,\ 2\mid n} D_n(R e^{-\sqrt n})\ge\nu .} \tag{2}
$$
The upper bound by $\nu$ and existence of a limit follow below.
The lower bound remains open. In particular the log width is
the fixed number $\log3$, and the sample center is a
square-root displacement from the central scale.

## 1. A formula including every periodic component

For each periodic component C let $d_C$ be the logarithmic
density of its basin and $p_C$ the odd fraction on its cycle.
Write
$$
        m_C=2p_C-1,\qquad \chi_C=\log2-p_C\log3.
$$
For the standard pair $m_C=0$ and $\chi_C=\nu$.
For every extra cycle both parameters are positive.
Write $d_1$ for the standard basin density and $d_\infty$
for the density of escaping starts. Then
$$
              d_\infty+\sum_{C\ \mathrm{periodic}} d_C=1.
$$
The component identities used here are justified in §2.

Let $b_n\to+\infty$ with $b_n=o(n)$ and
$b_n/\sqrt n\to s\in[0,\infty]$. Then
$$
 \boxed{\displaystyle
       D_n(R e^{-b_n}) \longrightarrow
       \nu\sum_{C\ \mathrm{periodic}}
                  d_C\, e^{-(s m_C/\chi_C)^2/2}.}                 \tag{3}
$$
At $s=\infty$ keep only the standard component. At $s=0$
one gets $\nu(1-d_\infty)$. The $s=0$ limit also holds
with any **fixed** sufficiently large $b_n=b$, for example
$b=20$ by [WINDOW §1](WINDOW.md). A version at arbitrary
fixed displacements is in [LEVEL](LEVEL.md).

The input for (3) is Tao's Proposition 7.3 as used in
[TAO](../harmonic/TAO.md), [ONE_GRADE §1](ONE_GRADE.md)
and [CELLS](../bit/CELLS.md). This argument uses exact
cancellation between the two strips of (1). The individual
unsigned masses in the two strips need no uniform upper
bound after multiplication by $\sqrt n$. A cycle can drift
very slowly in the real coordinate, and a priori many
cycles could contribute.

At $s=1$ the right side of (3) is at most
$\nu[d_1+e^{-8}(1-d_1)]$. Indeed an extra cycle has
$p_C>.59$ by [WINDOW (3)](WINDOW.md) and
$m_C/\chi_C>4$, using $\log 2<.69315$, $\log3>1.09861$.
The latter log bounds follow for example from the series
for the inverse hyperbolic tangent. If there is a failure
then $d_1<1$ by [CURRENT §§2–4](../harmonic/CURRENT.md).
This proves the implication from (2). Conversely if all
starts converge then (3) has only its standard term and
$d_1=1$.

Varying s in (3) gives the Laplace transform of the finite
measure with weight $d_C$ at $(m_C/\chi_C)^2/2$. Thus the
limits determine the mass at every periodic odd fraction
even if there are infinitely many periods. For example the
values at $s=\sqrt j$ for $j=0,1,\ldots$ are moments after
the map $t\mapsto e^{-t}$, and polynomials are dense on
$[0,1]$. The function $(2p-1)/(\log2-p\log3)$ increases
strictly on $[1/2,\log_3 2)$.

## 2. Decomposing nonstandard components

Use $\beta=11/20$, $r_j(y)=2q_j(y)-j$ and
$R(t,h)=2^t3^{-h}$. The strict cell $A_y(t,h)$ consists of
the starts x with $T^tx=y,\ q_t=h$ and
$\beta t-h>\beta i-q_i$ for every $0\le i<t$.
Include the empty cell path at date zero. For $y\ge3$
the paths are simple, since a repeated state would put
an entire extra lap at the end of a strict cell, which is
impossible by $p_C>.59$. Use
$$
       U=\frac{x}{yR(t,h)}\in[c_*,1],\qquad c_*=e^{-9}
$$
by the product bound [WINDOW (2)](WINDOW.md).
Let $\Lambda_y$ be the reciprocal strict measure in CELLS,
the limit of $\sum_h\sum_{x\in A_y(t,h)}(y/x)\delta_U$.
Its mass is bounded uniformly in y. Put
$$
     \mathcal R=\{y\ge3:q_i(y)\ge\beta i\text{ for every } i\ge1\}.
$$
For each nonstandard component C,
$$
                \nu d_C=\sum_{y\in\mathcal R\cap C}
                                   \|\Lambda_y\|/y .               \tag{4}
$$
The same holds for any union, including all escaping starts.

Indeed $\beta j-q_j(x)\to-\infty$ for every such x, by
the extra-cycle inequality or [CURRENT §4](../harmonic/CURRENT.md)
on escape. Cut at the first global maximum. Its prefix
is strict and its endpoint belongs to $\mathcal R\cap C$.
Conversely every strict arrival to one of those endpoints
gives this cut. We have $\sum_{\mathcal R}1/y<\infty$
by the binary period test at $\lfloor\log_2 y\rfloor$ and
a binomial tail. Thus [MOMENTS §2](MOMENTS.md) applies
with test one. For clarity, at fixed y the limiting
reciprocal weight per row is $\|\Lambda_y\|/y$.
Up to $o(\log X)$ total error one may sum whole rows
through $(\log X)/\nu$ when counting through X. Outside
an arbitrarily small relative strip around this date,
an erroneous cutoff requires an odd count differing
linearly in $\log X$ from the central count. Use
[MOMENTS (4)](MOMENTS.md) there. There are only
$O(1+\log X)$ relevant rows since the inverse scale
grows exponentially on a strict cell, and their individual
masses are $O(1/y)$. This gives (4) by summable domination
in y. The decomposition covers all failures and proves
the stated sum of densities.

## 3. Why the two strips telescope

For a starting value on the central grade write $v=\log(x/R)$.
If the next departure is even, the next homogeneous
log coordinate is $v-\log2$. If it is odd, it is
$v+\log(3/2)$. Here the coordinate at any date i means
$\log x-\log R(i,q_i(x))$. With $B=-b_n$ the signed test
in (1) is exactly
$$
                      \mathbf1_{v>B}-\mathbf1_{v'>B}.              \tag{5}
$$
Endpoint equality is part of this identity.

For large n every term has $x/R\le2e^{-b_n}<e^{-18}$,
so no simple trajectory contributes. We first compute
the part ending on the standard pair. The input tends
to infinity and passed 4 at a unique date $t=n-j$,
$j\ge1$. With U the correction product up to 4, the
coordinates at $j=2l+1,2l+2$ steps after 4 are
$$
        v_{2l+1}=\log(2U)-l\log(4/3),\qquad
        v_{2l+2}=\log U-l\log(4/3)
$$
by the table of WINDOW §2. At consecutive j they change
by exactly the rule in (5). For $U\in[c_*,1]$ the possible
j in the crossing strips are confined to
$b_n/\nu+O(1)$. Thus only a bounded number of interval
tests is involved, $t/n\to1$, and $2q_t-t$ equals one
or two. By [ONE_GRADE (3)](ONE_GRADE.md) each scaled sum
uses the same U measure of mass $\nu d_1$ up to $o(1)$.
For each U the signs telescope to one, since $v_1>B$
and $v_j\to-\infty$. The standard contribution tends
to $\nu d_1$.

## 4. Nonstandard contributions and uniform summability

Suppose $T^n x>2$. Cut at the first maximum of
$\beta i-q_i$ through date n, writing $t=n-j$ for
the cut date, y for its state, $h=n/2-q_j(y)$.
Then $q_i(y)\ge\beta i$ for all $0\le i\le j$,
$j\le10n/11$ and the prefix is strict.
At fixed U the log coordinate is
$$
                v_j(y,U)=\log(yU)+q_j(y)\log3-j\log2 .
$$
In particular the crossing test is
$B_j-B_{j+1}$ with $B_j=\mathbf1_{\{v_j(y,U)>-b_n\}}$.
The same expression applies inside the strict limiting
integrals.

Only $y\in\mathcal R$ belonging to an extra cycle's
basin can contribute, either in the count or in the
limiting integral. Indeed until a repetition in the
path starting at y,
$v_j=\log(U T^jy\,U_j(y))\ge-18$, where $U_j(y)$ is its
own product, by [WINDOW §1](WINDOW.md). A repetition
above two gives a complete extra lap. The prefix
inequalities then hold forever since the extra lap adds
positive excess. Conversely for each such y all suffixes
j up to $10n/11$ are eligible, with impossible grades
understood to have zero count.

By [CELLS (3)](../bit/CELLS.md), the scaled contribution
at y in (1) is
$$
  \frac1y\int
     \sum_{0\le j\le10n/11} w_j(B_j-B_{j+1})\,d\Lambda_y(U)
                      +E_n(y),\qquad
            w_j=\exp(-r_j(y)^2/(2n)).                             \tag{6}
$$
The change of normalization uses
$2\phi(t)\sqrt{\pi/2}=e^{-t^2/2}$. Uniformly
$|E_n(y)|\ll1/y$, since the per-interval errors after
scaling are $O(y^{-1}n^{-1/2}(1+j/\sqrt n)^{-2})$.
For **fixed** y on a trajectory ultimately in component C,
$$
       v_j(y,U)=-\chi_C j+O_y(1),\qquad
       r_j(y)=m_C j+O_y(1)
$$
uniformly in U. Hence the only possible strip dates are
$j=b_n/\chi_C+O_y(1)$. There are boundedly many for this
fixed y, including in the actual interval tests, and
$E_n(y)\to0$. They lie below the cutoff for all large n.
On these dates the weights tend to the factor in (3)
for C, and the unweighted signs telescope to one by (5).
Thus the inner sum has exactly that limiting factor.

To sum over all y, the crucial bound is
$$
 \left|\sum_{0\le j\le10n/11} w_j(B_j-B_{j+1})\right|\ll1 .
$$
Indeed $r_j\ge j/10$ and $|r_{j+1}-r_j|=1$, so
$\sum|w_{j+1}-w_j|\ll1$ by the derivative of the Gaussian.
Summation by parts gives the bound, without a factor
depending on period or reciprocal drift. The summable
majorant in (6), together with (4), now proves (3).

## 5. Why this form uses a ratio of three

For any function P on the line with distinct limits at
the two ends, consider the two possible differences
$P(v)-P(v-\log2)$ and $P(v)-P(v+\log(3/2))$.
If both vanish outside an interval from a to b, the width
is at least $\log3$. Indeed on $v<a$ iterating the first
identity gives the negative-end limit, and the second
extends it up to $a+\log(3/2)$. On $v>b$ use the second
identity toward positive infinity, then the first to
extend that limit down to $b-\log2$. These regions
cannot overlap. Thus (5) has minimum width for this
particular telescoping mechanism.
