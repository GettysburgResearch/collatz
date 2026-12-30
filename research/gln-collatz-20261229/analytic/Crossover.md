# A sharp upper envelope at reciprocal parameter time

**Explore · PROPOSED, SOURCE-QUALIFIED.** Use the laws and
inputs of [Conductors](Conductors.md) including (C1). We
obtain a sharp bound on the fraction that can still be shared
with fair binary digits, and an exact criterion for attaining
that bound throughout a specified range of scales. The bound
uses all the equations in (C1), with $0\le s\le S$ fixed
as a range. The upper estimate is attained in the infinite
defect example of [PR 224, Riesz][riesz]. We give a distinct
example at finite defect. Neither identifies the laws selected
from a hypothetical positive escape.

Keep the convention $\epsilon=p-1\downarrow0$ and set
$$
    b=\log(4/3),\qquad \omega=b/2,\qquad
    J_\mu(h)=1-\|\mu_{2^h}-u_{2^h}\|_{\rm TV}.
$$
Uniformly over laws (C1), if $\epsilon h\to\tau\in(0,\infty)$,
$$
                   \limsup J_\mu(h)\le e^{-\omega\tau}.           \tag{C8}
$$
There is a strict loss relative to this envelope in the
finite-defect example in §3. The dependence on $\tau$ in
that example is $e^{-(\log2)\tau}$.

## 1. Reading the trit density through odd gaps

Let $\nu$ be the odd section as in Conductors §2, and put
$$
     f_r(y)=3^r\nu\{x\equiv y\pmod {3^r}\}.
$$
The functions here depend on the law at the current p.
Write $I_\nu(r)$ for the common mass of the first r gap
words on this section with r independent fair gaps.
The common mass of two laws on a countable space is the sum
of their pointwise minima. For $r=O(1/\epsilon)$,
$$
   I_\nu(r)=\int W_r(y)\min(1,e^{-b\epsilon r}f_r(y))\,dm(y)
                            +o(1),                                \tag{C9}
$$
with the error uniform for fixed implied constant in the
range of r. Here $m,W_r$ are the Haar measure and trit
density from Conductors §2.

Indeed a gap word w with total v has probability $2^{-v}$
in the fair law, and its likelihood ratio from (C1) is
$$
    A_w^\epsilon 3^r
    \int_{y\in F_w(G)}(t/(t+B_w))^s\,d\nu(y,t).
$$
Under fair gaps, $\epsilon(v-2r)\to0$ in probability
since the variance of v is $2r$. Thus one may replace
$A_w^\epsilon$ by $e^{-b\epsilon r}$ after taking the
minimum with one, regardless of the size of the remaining
factor. Indeed a multiplicative change by $e^z$ changes
a nonnegative number clipped at one by at most $|z|$.
The contribution from $B_w>\epsilon^{-1/2}$ tends to zero
by the square-root moment in Conductors §4. On the
remaining words and for defects $t\ge1/\epsilon$, removing
the defect factor likewise costs $o(1)$ uniformly.

For $t<1/\epsilon$, let g denote the trit density obtained
as $f_r$ with that restriction. The clipped cost of removing
the restriction or weight is at most $\min(1,g)$ evaluated
at the terminal class. That class sampled by fair gaps has
density $W_r$. Hence (C4) bounds the mean cost by
$O(\sqrt{\nu(t<1/\epsilon)})=o(1)$ by Conductors §3.
This proves (C9).

For any $0\le j\le r$ and $0<c\le1$ we have
$$
 \int W_r\min(1,c f_r)\,dm
    = c\int W_j f_j\,dm
         - c\int W_j(f_r-1/c)_+\,dm
                     + O(\|W_r-W_j\|_{L^1(m)}).                   \tag{C10}
$$
This is just truncation after replacing the weight by $W_j$
and conditioning on the first j trits. By the density input
of Conductors §2, $W_j$ converges in $L^1(m)$, since it is
the projection of an integrable density. Also for fixed j
the first integral on the right tends to one by (C2).
Consequently (C9) has upper limit $e^{-b u}$ whenever
$\epsilon r\to u\in(0,\infty)$, in the sense of an upper
bound. More precisely, along any such sequence
$$
 I_\nu(r)\to e^{-b u}
   \quad\Longleftrightarrow\quad
    \int_{3\nmid y}(f_r(y)-e^{b u})_+\,dm(y)\to0 .                \tag{C11}
$$
For the reverse implication in (C11), fix $j\ge1$ first.
The second integral on the right of (C10) tends to zero,
since $W_j$ is bounded and supported on the units.
Then increase j. In the forward direction, take arbitrarily
large fixed j and use the uniform positive lower bound on
$W_j$ on units by the central floor at modulus one.
Take the limsup and increase j as before. In both uses
one can replace $e^{-b\epsilon r}$ by its limit in (C9)
by the same clipping argument.

## 2. Raw binary observations

Take $r_\pm=\lfloor h/2\pm h^{2/3}\rfloor$. Then
$$
        I_\nu(r_+)-o(1)\le J_\mu(h)\le I_\nu(r_-)+o(1) .          \tag{C12}
$$
First work on the odd section with $h-j$ observed binary
digits, $0\le j\le h^{1/3}$. The first $r_-$ gaps end
within the observed digits except on a set of fair mass
$o(1)$, uniformly in j, by the mean and variance of the
total v. On that event the digits specify the short gap
list, including the final odd date. Summing the common
mass over each such list bounds it from above by the
common mass on the lists. The discarded common mass is
at most its fair mass. In the other direction the
$r_+$ gaps determine the observed digits except on a
set of fair gap mass $o(1)$ by the same estimates.
Keep the common mass on the determining lists and send
it to the digits. This gives the lower bound.
For the raw law first mix over the initial even run j.
Replacing its distribution by the fair one costs
$O(\epsilon)$ in TV, as in Conductors §5, and larger j
have exponentially small mass in $h^{1/3}$. For each
of the retained j the observations occupy disjoint
initial-run events. This proves (C12). Applying (C9)–(C10)
proves (C8).

For any given family of laws as $\epsilon\downarrow0$,
and any fixed $\tau>0$, we therefore have the equivalence

* $J_\mu(h)\to e^{-\omega\tau}$ on **every** sequence
  with $\epsilon h\to\tau$,
* $\int_{3\nmid y}(f_r(y)-e^{\omega\tau})_+\,dm(y)\to0$
  on **every** sequence with $\epsilon r\to\tau/2$.

For necessity choose, for a given r, an h with $r_-\ge r$
and $h=2r+O(r^{2/3})$, and use monotonicity of $I_\nu$,
(C12) and (C11). Sufficiency follows by (C11) at $r_+$.

## 3. Two controls separate the possible outcomes

At $d=\infty$ the [Riesz construction of PR 224][riesz]
gives a family obeying (C1) for small $\epsilon$ whose
odd trit projection dominates $(1-O(\epsilon))m$ on all
finite trit quotients. This implies the second condition
above, recovering the saturation proved there.

At finite d take the **whole** set of negative ordinary
integers $-n$, $n\ge1$. Give $(x,d)=(-n,n)$ mass proportional
to $n^{-p}$ and set $s=p$. Every legal raw inverse remains
negative, and the ratio on inverting a branch from $(-t,t)$
is $A^p(t/(t+B))^p$. Thus these also satisfy (C1).
On every sequence $M\to\infty$ with
$\epsilon\log M\to z\in[0,\infty)$ the common mass with
uniform residues modulo M tends to $e^{-z}$.

To see this, write the normalizer as
$1/\epsilon+O(1)$ by integral comparison. For $n\ge M$
the sum on each residue before normalization is
$$
       \frac1M\int_M^\infty t^{-p}\,dt+O(M^{-p}).
$$
The decreasing summand gives the error uniformly, including
the initial rounding. After normalization this part differs
from $M^{-\epsilon}u_M$ by $O(\epsilon)$ in sum norm.
Below $M^{1-\delta}$ the contribution can overlap uniform
mass on at most $M^{1-\delta}$ residues, for fixed
$0<\delta<1$. The remaining interval up to M has normalized
mass tending to $e^{-(1-\delta)z}-e^{-z}$. Let $\delta$
decrease to zero. This proves the formula, including
$M=2^h$ and the claimed distinct profile. The same example
shows that the finite defect bound in (C2) has the right
order for $\epsilon\log(2D)\le1$ by summing through D.

The two controls do not use positive trajectories in their
construction. Extra information about the ordinary source
of a critical law would be needed to decide between these
behaviors or any others.

[riesz]: https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/RIESZ_CONTROLS_AT_THE_HAAR_ENDPOINT.md
