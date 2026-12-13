# The random law given a fraction of the low trits

**PROPOSED written theorem.** We use [BLOCK](BLOCK.md) and
[FLOW](FLOW.md), with their stated inputs. For the translation
application we also use [LIFTS](../angle/LIFTS.md). At depth n,
let u be uniform on the ternary units, $X_n(u)$ the odd
representative divided by $3^n$ in $(0,2)$, and S the odd
Collatz map with elapsed time $L_n$. At an integer shift j set
$$
    W_n(j)=\frac{2n+j-L_n(X_n(2^j u))}{\sqrt n},\qquad
    Y_n(j)=S^n X_n(2^j u).
$$
Use any fixed finite list of shifts with $j_i/\sqrt n\to v_i$.
Let $D_n$ be the observed vector of pairs $(W_n(j_i),Y_n(j_i))$,
together with all **exact** equality indicators of the first
coordinates. For $0<\theta<1$ put
$$
       K_{n,\theta}=\mathcal L(D_n\mid u\bmod 3^{\lfloor\theta n\rfloor}).
$$
This is a random probability measure.

### The limiting experiment

Choose finitely many $0<\theta_1<\cdots<\theta_r<1$ and put
$\theta_0=0$. Independently for each $1\le l\le r$ draw the
coalescing Brownian map $M_l$ from time $-2\theta_l$ to
$-2\theta_{l-1}$. Thus a finite family follows standard independent
Brownian motions until they meet, and joined trajectories move as
one, through duration $2(\theta_l-\theta_{l-1})$. The maps on
the line can be built by the rational-start construction in
[WINDOW §1](../sampling/WINDOW.md). Give the countable set of
distinct outputs of $M_1$ independent labels of law $\pi_*$
from [LAW](../angle/LAW.md), independently of all the maps.
Write $B_l=M_1\circ\cdots\circ M_l$ and let $C_l(w)$ denote
the label at $B_l(w)$.

Holding these maps and labels fixed, generate the probability
law $K_{\theta_l}$ as follows. Start a fresh finite coalescing
Brownian system at the $v_i$ at time $-2$ and run to
$-2\theta_l$. For the resulting positions $w_i$, report the pairs
$(B_l(w_i),C_l(w_i))$ and the equality indicators for $B_l(w_i)$.

**Theorem.** Jointly in the weak topology of probability measures,
$$
            (K_{n,\theta_l})_{l=1}^r\ \Longrightarrow\
                       (K_{\theta_l})_{l=1}^r.                    \tag{1}
$$
One can include any fixed number of conditionally independent
samples from these random laws and **all cross-sample exact
shifted clock equality flags** in the convergence. The flags
in the limit are equality of the real positions after the maps.
Each sample uses a fresh independent system through its own
$-2\theta_l$ before using the common maps.

## 1. A comparison for several lifts

For each sample at level l, keep the low
$r_l=\lfloor\theta_l n\rfloor$ trits of the common u and
choose all higher trits independently, obtaining $u_i'$.
The index i here names a sample, each of which uses the
whole list of angular shifts on its own $u_i'$. Two samples
at levels l and h share the first $\min(r_l,r_h)$ trits
and have independent continuations above that cut. This
description also covers many samples at the same level.

Run the iteration of FLOW §3 with baseline depths descending
from n. Insert a cut at
$$
                   d_l=r_l-\lfloor n^{4/5}\rfloor
$$
for every l. End at some $\lfloor\delta n\rfloor$ with
$0<\delta<\theta_1$. Insert enough further fixed positive
depth fractions between these values so that the shortcut
time $2(d-d')$ between successive baseline depths is
asymptotic to $sn$ with $0<s<\lim d/n$.
At first all samples are separate groups. At cut $d_l$
combine all samples with level at least l into one group,
including any that had previously been combined.

During each transition apply BLOCK separately to the current
groups. Within a group all inputs use one common ternary
source, including the specified rotations. Choose a **common**
angular origin for all groups as in FLOW §3, so the new
shifts after a transition are identical across groups.
At a cut ending at $d_l$, retain exactly $R=r_l$ low trits.
At an intervening cut ending at $d'$ retain
$R=\lceil d'+n^{3/4}\rceil$ trits.
In either case the retained residues determine the entire
remaining experiment for each rounded position list in
a bounded range. In particular at $d_l$ all such depths
are below $r_l$ for large n, so combining groups there
is exact.

We check the two uses of independence. First BLOCK (2) holds
also with the prescribed $R=r_l$ when the baseline cut is
$d_l$. The difference $R-d_l$ is $O(n^{4/5})$. In BLOCK §3
stop the cross-copy holding estimate $4\lceil n^{4/5}\rceil$
shortcut dates early instead. The remaining depth then
exceeds R by at least $n^{4/5}/2$ on the same good count
event. The omitted fraction tends to zero, so all the
bracket and path conclusions remain valid. The state
replacement in FLOW §2 is unchanged since the lookahead
is still a fixed positive fraction of n.

Second, **conditional on all retained residues**, the upper
lifts in the different current groups are independent.
Indeed R is at least every uncombined pair's common prefix
length. Each group either still uses its own independent
upper trits, or uses a segment of the common u above R.
At most one group uses such a segment, since the earlier
combinations were nested. Therefore the conditional
probability of any vector of rounded bins is a product of
the separate conditional probabilities. The $L^2$ comparison
of BLOCK gives $o(1)$ in $L^1$ for that product by telescoping,
even though the residues themselves can be dependent.
The estimate can be used against any bounded remaining test
and summed over finitely many bins. This justifies starting
each transition with fresh sources having the original
sharing law, after the preceding bins have been replaced by
independent Brownian transitions.

For completeness the replacement errors at fixed mesh
$\epsilon\sqrt n$ are $O(\epsilon)+o(1)$ per transition
for each retained deterministic list, just as in FLOW §3.
They are taken unconditionally on the fresh sources for
that list. One takes n large, removes the mesh and bounded
range, then lets $\delta$ decrease. The Brownian transition
continuity and equality-partition comparison of FLOW §3
apply within each group and after combining them. The
last transition to $\delta$ has all samples in one group.
FLOW §4 then assigns independent marks at the distinct
surviving positions and gives the exact equality flags
through the terminal observation. This proves the joint
sample assertion, including cross-sample equality.
The independent-map description is precisely this Brownian
evolution, by consistency of the finite systems and the
independence between successive positive-duration transitions.

## 2. From samples to random conditional laws

For any finite list of bounded continuous tests the joint
moments of their integrals under the random measures on the
left of (1) are expectations of products over the independent
lifts just compared. Hence they converge to the stated joint
moments. These bounded variables are determined by their
moments by polynomial approximation.

The unconditional laws are tight by FLOW. This gives tightness
of the random measures as well. For example take compact sets
carrying all but $\epsilon 2^{-2i}$ of the unconditional mass,
for $i\ge1$, uniformly in n. With probability at least
$1-\epsilon$ all these compact sets then carry at least
$1-2^{-i}$ of the conditional mass, by Markov's inequality.
This is a tight family of measures, hence relatively compact.
A countable determining collection of tests now gives (1).
The same comparison with additional sample factors proves the
joint assertion with the random measures themselves. Exact
flags on a specified finite list of samples are inserted
in that list before taking products with additional tests.

## 3. Physical translation averages

For one coordinate the conditional law of the position at
$-2\theta_l$ in the construction is normal of mean v and
variance $2(1-\theta_l)$. Thus if F is a bounded mark of the
odd landing, the predicted mark from the low trits converges
jointly over the levels and finite v lists to the field
$$
  J_{\theta_l}(v)=
       \int_{\mathbb R} F(C_l(w))
       \frac{\exp(-(w-v)^2/(4(1-\theta_l)))}
            {\sqrt{4\pi(1-\theta_l)}}\,dw .                       \tag{2}
$$
Equivalently this is a Gaussian convolution of the random
step function of labels. If F is the restriction of a
bounded T-invariant function f of natural mean p as in LIFTS,
extend f to positive rationals of denominator a power of
three by following T. For any widths
$\log_2 Y_{n,l}\sim (2-\log_2 3)(1-\theta_l)n$,
the same joint limit (2) holds for
$$
   \frac1{Y_{n,l}}
        \sum_{\substack{0<x\le Y_{n,l}\\
            x\equiv 2^{j_i}u/3^n\pmod1}} f(x)
                                       \qquad(j_i/\sqrt n\to v_i).
$$
Indeed LIFTS (1) provides the mean-square replacement at
each level, and multiplication by two permutes uniform units.
The integer part in its retained depth here is
$\lfloor \theta_l n\rfloor$.

For an indicator F with $0<\pi_*(F)<1$ the one-point law
in (2) is **atomless with support $[0,1]$**. Conditional on
the Brownian maps, its summands are positive weights of
total one multiplied by independent Bernoulli labels.
There are infinitely many such weights, since the map has
unbounded range and is a locally finite step function.
To see atomlessness, fix any m of the weights and condition
on all the other labels. Subsets giving the same weighted
sum form an antichain by strict positivity. Its probability
under independent labels of common parameter p is at most
the largest point probability of $\operatorname{Bin}(m,p)$.
Indeed a uniform random ordering gives a nested chain of
subsets, meeting the antichain at most once. Its first k
indices are uniform among k-element subsets, giving sum
at most one for the antichain's fractions at the different
sizes. The binomial maximum tends to zero.

For support, approximate a prescribed number in $(0,1)$
by the Gaussian mass to the left of a threshold. Use a
large compact interval and remove a small interval around
the threshold, losing arbitrarily little Gaussian mass.
The two endpoints of this gap have distinct outputs with
positive probability by reflection. By monotonicity the
two retained sides then use disjoint finite sets of
terminal labels. Giving all labels on the left value one
and all on the right zero has positive probability and
makes (2) as close as desired to the prescribed number.
The endpoints follow by closure. No argument here shows
that an invariant mark with this nontrivial law exists.
