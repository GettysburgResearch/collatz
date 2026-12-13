# Finite windows for paths between any two given starts

**Proposed quantitative consequence of [SPARSE_ARMS](SPARSE_ARMS.md).**
Fix any two positive integers s and t, an admissible source class
as in SPARSE_ARMS, $A>0$ and $\alpha>h_*$ (for example $.95$).
For **every sufficiently large Z** there is a finite path from s
to t using ordinary edges in either direction and
$$
                     O_{s,t,A,\alpha,\mathrm{class}}
                              ((\log\log Z)^\alpha)
$$
directed edges $q\to3q$, all in the specified class with
$$
                 (\log Z)^A\le q\le Z,\qquad
                  M(q),M(3q)\le J(q)^{21}.                         \tag{1}
$$
Here $J(q)$ is the integer double logarithm of SPARSE_ARMS §4.
There is no height bound on the intermediate ordinary edges
or effective threshold on Z. The chosen path can depend on Z.

In particular if there is a nonconvergent t, every sufficiently
large such window has an odd q in the specified class that
reaches one while its triple misses one, and another with the
opposite outcomes. Both witnesses satisfy (1). The exceptional
component on such an edge need not be that of t.

## 1. A uniform lower bound on separating cuts

Put $m=\lfloor\frac12\log_2 Z\rfloor$,
$N=\lceil(4A+4)\log_2 m\rceil$. For each invariant binary
color b separating s and t, let $U_j$ be the fraction of
different-colored siblings on the j-th octave of DIAGONAL.
There exists $\delta>0$, independent of Z and the separating
color, such that
$$
              \sum_{.9N\le j\le m} U_j/\sqrt j\ge\delta.           \tag{2}
$$

Indeed iterate [DIAGONAL](DIAGONAL.md) (2) until its level
first goes below N. With the notation there, $f_m$ is within
$$
          O(N^{-2})+
            O\left(\sum_{.9N\le j\le m}(U_j+V_j)/\sqrt j\right)
$$
in $L^1$ of a rotation of some $f_n$, $.94N\le n<N$.
The windows have bounded overlap since the levels decrease
geometrically. The initial adjacent-disagreement term at the
bottom costs only $O(1/\sqrt N)$ by geometric summation
of $V_j\le U_{j-1}+V_{j-1}/2$. More precisely one can bound the V
sum by a constant times the U sum over these indices plus
$O(1/\sqrt N)$, using $V_{\lceil.9N\rceil}\le1$.

The rotated function has $O(2^N)$ intervals of constancy.
Discard those of length less than $c2^{-N}$ with c a small
absolute constant, leaving at least half the circle. On each
remaining interval both colors occur for $f_m$ with proportion
bounded below uniformly. To see this choose one fixed unit
target from each of the trajectories of s and t. Apply
[DENSE](DENSE.md) with these targets, $H=1$, $r=0$ and
exponent $4A+6$. The relative interval lengths in the original
integers are $\gg 2^{-N}\gg m^{-4A-4}$, so the bound applies,
omitting partial endpoint cells. The coordinate change
$\theta\mapsto 2^{m+\theta}$ has bounded distortion on the
octave. Thus the approximation error is bounded below by a
positive constant depending only on s,t,A. This proves (2).

## 2. Applying the cut bound to shortest paths

In the ordinary graph include only directed tests of the stated
class satisfying (1). Let $d(x)$ be the fewest directed tests on
a path from s to x, or infinity if none exists. For each integer
$0\le k<d(t)$, the invariant color $\mathbf 1_{d\le k}$ separates
s and t. The constants in (2) are uniform for these colors,
including when Z changes.

Use the controllers of SPARSE_ARMS §2 throughout the octaves in
(2). By its formula (7), $q=2^j j^{O(1)}$ with both upper and
lower bounds, so all charges lie in the required numerical
window. Unfused paths cost $o(1)$ uniformly per cut.
Charges crossing from one to zero that fail the visit bound
cost $o(1)$ per cut by SPARSE_ARMS (8) with $Y=(\log j)^{21}$,
summing as in its §4, since $J(q)\ge\log j$ eventually.
Choose $1/21<\theta<1-h_*$ with $1-\theta<\alpha$.
Consequently at least $\delta/2$ in the weighted sum (2) for
each k is charged to allowed edges with
$$
                   d(q)\le k<d(3q).
$$
Such an edge necessarily has $d(q)=k$ and $d(3q)=k+1$.
In particular each individual charge contributes to just one
cut, even though the controller was run for both marks.

A crossing with $M(q)\le\log m$ is possible only at one of
$O((\log m)^{h_*})$ levels, since $d(q)=d(M(q))$ and the
minimum itself is one of the possible minima counted in
SPARSE_ARMS §4. On all other levels the required charges have
$M(q)>\log m\ge\log j$. Sum SPARSE_ARMS (8) with the smaller
Y and with f the invariant value $d/(1+d)$, interpreted as one
at infinity. The total available over all these levels is
$$
                 O\left(\sum_{3\le j\le m}
                       j^{-1}(\log j)^{-\theta}\right)
                        =O((\log m)^{1-\theta}).
$$
Here we again used the bounded sum of selecting prefix
fractions in SPARSE_ARMS §2. Dividing by $\delta/2$ shows
$d(t)<\infty$ and proves the claimed bound.

If the ordinary graph has only finitely many components, the
directed paths can instead use at most one fewer edges than
the number of components by removing repetitions. Under this
extra assumption one can replace the sparsity bound in
SPARSE_ARMS by $o(g(X))$ for any prescribed computable
nondecreasing unbounded positive integer function g. Indeed
with a fixed integer upper bound C on the number of components
hard-coded, search at stage j for a path with at most C tests,
each source beyond both the previous cutoff and the point
where g first reaches $j^2$. Such paths exist by the theorem,
using that stage's class. Up to X the resulting set has size
at most $C\sqrt{g(X)}$. This conditional statement provides
no finite-component hypothesis for the actual map.
