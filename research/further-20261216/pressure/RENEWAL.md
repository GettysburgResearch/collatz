# Fourth moments with a prescribed count

**Proposed theorem.** All assertions of [Edge §1](EDGE.md) hold
with $D=\{4\}$ and a possibly smaller closed interval I about
$1/3$, still with $1/3$ in its interior. In particular
$$
 \begin{split}
 \|A_n\|_{4,n}&\ll_J (1+n)^{-3/8},\\
 \|L_{n,g}\|_{4,n}&\ll_J (1+n)^{-1/2}\|g\|_4 .
 \end{split}                                                        \tag{1}
$$
The all-orders tightness (2)–(3) there holds at exponent four.
Here $L_{n,g}$ weights the absolute grade transforms, allowing
independent marks of modulus at most one on the last J bits.
$A_n=L_{n,1}$, and the norms in (1) count odd residues modulo
$2^n$. See [Grades §1](GRADES.md) and Edge for the conventions.
We use the finite calculation and written estimates of
[Quartic](../sieve/QUARTIC.md). There is no Diophantine hypothesis.

The difficulty is that Quartic uses a common fourth-power
budget for a whole set of boundary packets at **all levels**.
Taking a separate supremum for each packet can spend this
budget many times. We first transport the estimate over
intervals of levels and translates of g. The eventual bounds
on single values pay a fixed factor determined by those intervals.

## 1. Two estimates on a boundary

Write $g_a(i)=g(i+a)$. Use $n=s+h$, $v=3^r m$ centered,
$s=2+\lfloor\log_2|m|\rfloor$, $\gamma=\log_2 3$ as in Edge.
Use $(j,u)$ for a boundary index b, including both the floor
and ceiling of $\gamma u$ at positive u. When subtracting an
interior bit, s and $a+r$ stay fixed along each summand of
the one-bit inequality. The weight of the paths going back
from $(h,r)$ to b before touching any other boundary is at most
$$
              b_{h-j}(r-u),\qquad b_l=\operatorname{Bin}(l,p).
$$
This uses binomial probabilities, extended by zero. It also
holds for an extra stopping site where the bit inequality is
unavailable. The floor can only contribute to itself. We use
$$
    \sum_{h\ge j,r} b_{h-j}(r-u)^4\ll1,\quad
    \sum_{h-j\ge H,r} b_{h-j}(r-u)^4\ll(1+H)^{-1/2},                 \tag{2}
$$
uniformly for $p$ in a small fixed neighborhood, by the binomial
maximum. A single estimate in norm can thus be propagated by
summing fourth powers in $(h,r)$. Different sources may be added
in norm.

**Individual estimates for long paths.** We have (4)–(5) of Edge
at $d=4$ with
$$
     \sum_b B_b<\infty,\qquad t_b\le .95j\quad(j\text{ large}).       \tag{3}
$$
The sums have uniformly small tails. For this use $t_b=\lfloor
.9j\rfloor$ on the left and $t_b=u$ on the right at large indices.
At small indices take length one with a trivial bounded column
estimate. The unstarred bounds $R_t,W_t\ll(1+t)^{-5/4}$ from
Edge (7) hold uniformly near one third. For either corresponding
starred estimate of Quartic §3, split after $\lfloor t/2\rfloor$
letters. Given the first grade, the mass in any particular
remaining grade is $O(t^{-1/2})$. The phases of the remaining
block depend on the first block only through that grade. Hence
each grade maximum is bounded by $O(t^{-1/2})$ times the
unstarred bound at the split. Keep
$|q-pt|\le C\sqrt{t\log(2+t)}$ and use binomial tails elsewhere.
Thus the sum of grade maxima is
$O((1+t)^{-5/4}\sqrt{\log(2+t)})$. The real perturbation on
the left has exponentially small cost even summed over all
grades, as in Quartic §3. On the right the phase is purely
real at this length. The injection and weighted fourth-power
estimate there now give $B_b\ll(1+j)^{-6/5}$, proving (3).

**A joint estimate for bounded h.** Fix H. We record the
following use of the constant
$$
                         q_0=.847752^{1/4}<1.
$$
Use at the boundaries of the rows $h\le H$ the actual fourth
norms over some subsets of the indices $(n',v',a')$, all
$n'$ sufficiently large depending on $H,J$. In the case without
a translate index use just $(n',v')$. Suppose every mask of
Quartic §§2–3 needed for these rows has all its images in a
common set of input levels and translates. At an input pair
include every primitive frequency. Let M be the norm over
this common input. Then the fourth norm of the propagated
rows, including their boundaries, is at most
$$
                             (q_0+o_H(1))M,                         \tag{4}
$$
where the error goes to zero as $p\to1/3$ for fixed H. Here
the propagation is the positive scalar averaging recursion
of Quartic. The norm at each boundary counts each triple
at most once, and distinct b have disjoint frequency packets.

To see this at $p=1/3$, the proof of (Q4) applies to each
**union** of relevant indices. For fixed mask length t and
grade l the image is
$$
       (n',v',a')\longmapsto
       (n'-t,\ 3^{-l}v'\bmod 2^{n'-t},\ a'+l).                      \tag{5}
$$
Each image determines the old level and translate. Thus the
bounds on sums over lifts in (Q6) hold unchanged. The same
is true for the injections in Quartic §3. For each cumulative
bound use the same t on the whole union, choosing it separately
for each bound. The prefix minima remain valid by inclusion.
Only finitely many lengths are needed, since the left thresholds
and the right indices are bounded. Beyond the finite table one
may use the direct long estimates of §3 at the relevant indices.
Set absent boundary values to zero. Combine the floor and
ceiling by fourth norm as in (Q3)–(Q5). If a ceiling is just
outside the requested rows, count the extra boundary there
in the upper estimate. Now (Q5) gives (4).
Each grade mask at the new p is the old mask multiplied by
$(3p)^l(3(1-p)/2)^{t-l}$. The same ratio formula applies
to each path probability in the averaging recursion. All lengths
here are bounded for fixed H, which proves the continuity
assertion without any estimate on the continuity of M.

We will also use (4) with weights $(1+n')^\alpha$ inside
each norm. If $n'\ge n_*$ in the boundary data, the extra
factor is at most $1+O_H(1/n_*)$ for large $n_*$, by (5).
Transporting the weight up to H interior steps also costs
at most $1+O_H(1/n_*)$. These observations use only positive
upper bounds on the transfers.

## 2. Summability over levels

Take $M_N$ as in Edge (9) with exponent four. On $h\le H$
take the fourth norm over all levels through N in each
packet and use (4) with $g=1$, without weights. Equivalently
one sums over s, preserved by the interior inequalities.
Small boundary levels where the prescribed lengths cannot
be used, and small interior levels $n\le J$, can be charged
as extra sources at bounded cost depending on $J,H$. More
explicitly, stop when the level is too small or the first
boundary is reached. Propagate the small stopped values with
(2). For the other contributions dropping the small-level
stops only enlarges the positive propagation bound. Thus the
cost in norm is at most $(q_0+o_H(1))M_N+O_{H,J}(1)$.

For $h>H$ use (3) instead. The norm of each individual
boundary b over the levels where its mask applies is at
most $B_b M_N$, by Edge (5) summed in n. The indices where
these masks or interior steps fail have bounded n depending
only on J, by $n\ge j+2$ and (3). Using (2) separately for
$j\le H/2$ and $j>H/2$, the norm in these rows is at most
$$
             C M_N\left((1+H)^{-1/8}\sum_b B_b+
                      \sum_{j>H/2,u}B_{(j,u)}\right)+O_J(1).       \tag{6}
$$
First take H large and then restrict p to a sufficiently
small neighborhood. Absorb the terms in $M_N$ and include
level one. This gives
$$
 \sum_{n\ge1}\|A_n\|_{4,n}^4\ll_J1,\qquad
 \left(\sum_{s\ge2}F_{s+j,j,u}(1)^4\right)^{1/4}\le B'_b,
                  \qquad \sum_b B'_b\ll_J1,                      \tag{7}
$$
using the notation of Edge (8)–(10) for norms on individual
packets. The last assertion follows from (3) with the finitely
many small terms added. All tails in b are uniform in p.

## 3. Moving intervals

For an integer $R\ge1$, let $\|Z\|_{[R]}$ be the supremum
over finite intervals U and V in the integers with lengths
at least R of
$$
        \left(\frac1{|U||V|}\sum_{n\in U,a\in V}
                     \sum_{v\ {\rm primitive}} |Z(n,v,a)|^4
        \right)^{1/4}.
$$
Arrays are extended by zero outside the allowed levels. This
norm is at most the supremum of the primitive norms for each
$(n,a)$, and bounds this supremum times $R^{-1/2}$. Any
translation of the two intervals is permitted. Extending the
intervals by C places on both sides costs a factor at most
$(1+2C/R)^{1/2}$ in norm with the old denominator.

Use either $g=1$ and $\alpha=3/8$, or any $g\ge0$ of fourth
norm one and $\alpha=1/2$. Define
$$
  Z(n,v,a)=(1+n)^\alpha L_{n,g_a}(v),\qquad
  K_N=\|1_{\{1\le n\le N\}} Z\|_{[R]}.
$$
We bound $K_N$ uniformly. Levels $n\le n_0$ may be charged
at cost $O_{n_0}(1)$. In the following estimates a given U,V
is used for the output, which is restricted to $n_0<n\le N$.

**Short rows $h\le H$.** Use the common variables
$s=n-h,z=a+r$. Their ranges lie inside U,V enlarged by
$O(H+1)$ places. Along an interior path they are unchanged.
Consequently the triangle inequality in $(s,z,m)$ gives
the same averaging recursion on packet norms as in (Q3),
with $(s,z)$ in these common intervals. To spell out the
extension, unroll the paths on the requested outputs first.
At b majorize their data by all triples with
$$
             n'=s+j,\quad a'=z-u,\qquad n_0-H\le n'\le N
$$
in that packet for $(s,z)$ in the enlarged intervals. Each
triple occurs at most once in this enlarged source. All
paths from the same packet have the same $(s,z)$ and m
at arrival for given output. Dropping restrictions on
admissible paths is harmless provided the boundary resets
of (Q3) are retained. This gives the positive propagation
used in (4).

Every image (5) now lies in U,V enlarged by $C_H$ places
on each side, at levels at most N, with $C_H$ independent
of J. Choose $n_0$ large enough for the masks to apply.
Using (4) with weights and dividing by the original interval
sizes gives the bound
$$
       \left(q_0+o_H(1)+O_H(1/n_0)\right)
                    (1+2C_H/R)^{1/2} K_N.                        \tag{8}
$$
Here and below $o_H(1)$ refers to $p\to1/3$ with H fixed.

**Other rows.** Write $l=h-j$ on a path to b. First keep
$l<n/4$. For $n_0$ sufficiently large the masks (3) apply
and the input level $n-l-t_b$ is at least $c n$ for an
absolute $c>0$, since $j\le n-l$ and $t_b\le .95j$ at
large indices. For fixed $b,l,r$ the unweighted boundary
norm before applying the mask is
$F_{n-l,j,u}(g_{a+r-u})$. By Edge (5), for each mask
grade i the two input intervals are translates of U and V
by $-l-t_b$ and $r-u+i$, respectively. The weight ratio
costs at most an absolute constant. Thus after averaging,
this boundary term costs at most $C B_b K_N$, before its
factor $b_l(r-u)$. For fixed b sum the fourth powers over
$l,r$ with $l+j>H$, then sum in norm over b. This gives
exactly the form of (6) with $K_N$ in place of $M_N$ and
an absolute constant.

When $l\ge n/4$, the last estimate of Edge §4 applies
pointwise in $(n,a)$, with (7) in place of Edge (10).
Indeed for $g=1$ the fourth-power sum over r of the binomial
kernel costs $O(n^{-3/2})$. In the other case its maximum
to the fourth power costs $O(n^{-2})$ and
$\sum_r F_{s+j,j,u}(g_{a+r-u})^4\le F_{s+j,j,u}(1)^4$
by the sequence triangle inequality. In either case sum over
$s=n-l-j$ and use (7). Extra small stops have the same
bound. These contributions to the norm of Z are $O_J(1)$.

Choose H large enough that the long-row coefficient of $K_N$
is below $(1-q_0)/4$. Shrink I, then take $n_0$ and R large
enough to make (8) less than $(q_0+(1-q_0)/2)K_N$ in
coefficient. We can do this with H and I independent of J.
Absorption proves a uniform bound. Since R is now fixed,
this proves (1).

## 4. Tightness

Use $g=1_{\{0\}}$, so a corresponds to exact grade $k=-a$.
For a finite list E of pairs as in Edge (3), remove the
frequencies on that list at each n and k. Define
$$
     T=\inf_E \lim_{m\to\infty}\sup_{p\in I}
             \|1_{n\ge m} Z_{\text{outside }E}\|_{[R]} .
$$
The limit exists by monotonicity and T is finite by (1).
For the paths with $l\ge n/4$, given $\epsilon>0$ the
argument of Edge §5 removes all but cost $\epsilon$ by a
finite list. Indeed (7) first reduces to finitely many b.
The first estimate in (1) then makes the tail over s
uniformly small for each remaining b. For bounded s,j,u
the condition $0\le k-(r-u)\le s+j$ puts the frequency
on the finite list $(0,3^{r-k}m')$ with $v=3^r m'$ and
$|m'|<2^s$. This also covers the small stops.

In the other paths with $h>H$ and $l<n/4$, discard $h>H'$
for a further sufficiently large fixed $H'$. Their cost
is at most $\epsilon$ by (6) with $H'$ in place of H, as
applied in §3, and the bound already proved. For all paths
left, the total length and grade of the transfer are bounded.
Take a list on the input side with limiting norm at most
$T+\epsilon$. For each pair $(\xi,a_0)$ in that list,
include all pairs
$$
               ((3^i\xi+c)/2^t,\ a_0),\qquad 0\le c<2^t
$$
for the bounded total lengths t and grades i. By (5), a
frequency outside this enlarged list has each relevant
input outside the original list. Thus we may use the same
estimates (8) and (6) on the restricted inputs. All input
levels tend uniformly to infinity as the output cutoff m
tends to infinity. This proves
$T\le 2\epsilon+\theta(T+\epsilon)$, with the same fixed
$\theta<1$ as in §3. Hence $T=0$. The comparison for
fixed R proves the primitive tightness pointwise, uniformly
in p and k. The final paragraph of Edge §5 now gives
the full all-orders assertion since $\sum_l(1+l)^{-3/2}$
converges.

All constants and windows here concern estimates on ensembles
of words. The bounds give neither a stopping criterion for an
individual orbit nor a pointwise estimate for a single
ternary target of the inverse process.
