# Centering the inverse shortcut clock on every fixed part of a terminal law

**PROPOSED, conditional.** We use the common-landing construction
of [Weaver 175, §8](https://rstation.ai/problems/collatz/papers/175)
and the joint estimate (J) of [Source](../bridge/SOURCE.md), with
their dependencies as external inputs. In particular we do not
independently certify the passage, terminal-law or natural-density
theorems cited there. The application to identifiability of phases
is in [Phase](PHASE.md).

We retain $K_t,g_t,C_t$ from [Aliases](ALIASES.md) for the shortcut
map $T$. Logs here are natural. Write
$$
           d=\log2-\tfrac12\log3,\qquad \alpha=1.001 .
$$

## 1. Inputs and assertions

Fix an odd positive integer $z$ whose orbit-minimum cell has positive
natural density. The cell consists of starts whose least value on
the full forward orbit is $z$. Use the natural inverse ray law
$\mu_z$ of Weaver 175, reading the steps in **shortcut time**
by inserting the intermediate even values. A path has
$$
 X_0=z,\qquad TX_s=X_{s-1},\qquad
 Q_s=\#\{1\le j\le s:X_j\text{ odd}\}.
$$
Every $X_s$ has orbit minimum $z$ and first reaches it at shortcut
time $s$. We give the precise properties of the input we need.
Choose $L_i=L_0\alpha^i$, $N_i=\alpha L_i$. There is a coupling
of odd-uniform $W_i\in[e^{N_i},2e^{N_i})$ in which, almost surely,
for all sufficiently large $i$:

* $W_i,W_{i+1}$ have the same first odd landing $P_i$ at or below
  $e^{L_i}$ on their forward trajectories.
* Membership in the cell of $z$ stabilizes. Eventual membership
  has positive probability. On this event the segments from
  $P_{i+1}$ to $P_i$ belong to one infinite inverse path, of law
  $\mu_z$ under the conditioning.

For a fixed finite cylinder of this path and membership in the
cell, the corresponding event of $W_i$ converges almost surely to
the event on the coupling. The odd-octave density of its indicator
$f$ exists. Such an event prescribes a fixed finite ending at the
first minimum and is invariant under a forward shortcut step from
all sufficiently large inputs. These are the common-landing,
cylinder and density assertions of Weaver 175 §8. An intermediate
even endpoint of a cylinder can equivalently be treated by
prescribing a finite initial segment of the reversed shortcut bits.

Let $t_i$ be the shortcut time from $W_i$ to $P_i$ and $s_i$ the
inverse depth of $P_i$. Quantities involving the ray are henceforth
on eventual membership. Define
$$
 U=\lim_{s\to\infty}3^{Q_s}2^{-s} X_s,\qquad
 V_s=X_s-2^s3^{-Q_s}U.
$$
We will prove:

1. Almost surely $U>0$, $V_s\ge0$ and
   $Q_s=s/2+O(s^{0.51})$. For every integer
   $0.015 N_i\le t\le0.04 N_i$, eventually
   $$
         s=s_i+t_i-t=N_i/d-t+O(N_i^{0.51}),\quad
         X_s=T^t W_i,\quad
         |V_s-C_t(W_i)|\le e^{-cN_i}                             \tag{1}
   $$
   with some absolute $c>0$. The whole subsequent forward segment
   through another $0.08 N_i$ steps also lies on the ray.
2. For any probability $\nu\le A\mu_z$ with $A<\infty$, for fixed
   $0<a<b$ and $R\ge1$,
   $$
      \limsup_{N\to\infty}\frac1N
        \sum_{aN\le s\le bN}\nu\{V_s>R\}
                     \ll_{a,b,A,z} R^{-1/2}.                    \tag{2}
   $$
3. There are random variables $B_s$ on the coupling for which
   $$
    \frac{Q_s-s/2}{\sqrt s}-B_s\longrightarrow0
          \quad\text{almost surely},\qquad
    \sup_s\mathbb E_\nu B_s^2<\infty,\qquad
                 \mathbb E_\nu B_s\longrightarrow0              \tag{3}
   $$
   for every such fixed $\nu$. Expectations of functions on the
   coupling use the lift given by conditioning on the ray and then
   reweighting the ray by $d\nu/d\mu_z$. We do not assume any
   uniform integrability of the original clock on atypically late
   stabilization events.

## 2. The actual inverse path and its real error

On the first $N_i/4$ shortcut bits of $W_i$ the parity law differs
from fair bits with prescribed first odd bit by $O(e^{-cN_i})$ in
total variation, by the binary bijection. The following estimates
hold almost surely at all sufficiently large $i$, simultaneously on
subintervals of these bits. The number of odd bits differs from
half the length by at most $N_i^{0.505}$, and by at most $N_i^{0.3}$
on intervals of length at most $N_i^{0.52}$. Every affine multiplier
and intercept on such a subinterval is at most $N_i^5$.
Indeed the first claims follow by Hoeffding and a union bound. For
the last claims, the fair expectations are one and one quarter of
the subinterval length, respectively, with at most a factor two
from the prescribed bit. Markov's inequality and the quadratic
number of subintervals give a summable probability over geometric
scales. No independence between $W_i$'s is used.

Through this initial segment
$$
      \log T^t W_i=N_i-dt+(K_t(W_i)-t/2)\log3+O(1)
$$
since $2^{-t}W_i$ is exponentially large. Thus for $j=i,i-1$
the time from $W_i$ to its first odd landing at or below $e^{L_j}$
is
$$
                      (N_i-L_j)/d+O(N_i^{0.505}).
$$
Indeed no crossing is possible before the early side of such a
window, and beyond its late side every value in this initial segment
is below the threshold. There is an odd date within a further
$O(N_i^{0.3})$ steps by the short-interval bound. Both predicted
centers are below $0.02N_i$. The two landings are $P_i,P_{i-1}$
on all sufficiently late links.

Subtracting the two estimates and summing geometrically yields
$s_i=L_i/d+O(N_i^{0.51})$, where the slightly enlarged exponent
absorbs any fixed initial segment. The same geometric summation of
the centered odd counts, including any last partial segment, gives
$Q_s=s/2+O(s^{0.51})$. In particular $X_s$ grows exponentially,
by the lower bound on the heights through each segment between
landings. The identity
$$
     3^{Q_s}2^{-s} X_s
        =z\prod_{1\le j\le s,\ X_j\ {\rm odd}}
                         (1+1/(3X_j))^{-1}
$$
then gives $U>0$ and $V_s\ge0$.

Across each segment from $P_{i+1}$ to $P_i$ the $V$'s obey the
same affine rule as the $X$'s, since the subtracted terms obey the
homogeneous rule. The multiplier across that segment is at most
$e^{-cN_i}$ by the positive limiting ratio of its length to $N_i$
and the centered count bound. Its intercept is $O(N_i^5)$.
Iteration gives $V_{s_i}=O(N_i^5)$. Indeed the tail term tends to
zero at a fixed lower depth by the definition of $U$, and the
intercept series is bounded by its first polynomial term up to a
constant. Within a segment the polynomial multiplier bound gives
$V_s=O(s^{10})$ eventually.

For $t$ in (1), the part from $P_i$ to $T^t W_i$ has length at
least $0.007N_i$ eventually, since $t_i/N_i\to(1-1/\alpha)/d$.
Its multiplier is exponentially small. At the start of this part
$V_{s_i}$ and $C_{t_i}(W_i)$ are both polynomially bounded. Their
difference shrinks by that multiplier. This proves (1), including
the claimed range since $s\gg N_i$ with $s>6N_i$ eventually.

The intervals of depths in (1) cover all sufficiently large depths.
Their predicted centers shift by less than $0.008N_i$ per link,
and their widths are $0.025N_i$ up to rounding. A fixed range
$[aN,bN]$ needs only a bounded number of indices $i$ with $N_i$
in a fixed comparable range. The probability that the needed
estimates fail tends to zero. On successful ranges count $V_s>R$
by summing the indicators $C_t(W_i)>R/2$ over the corresponding
$t$ intervals, using injectivity of $t\mapsto s$ within each link.
The moment $\mathbb E C_t(W_i)^{1/2}$ is bounded uniformly by the
contracting fractional-moment argument in Aliases §3. Conditioning
and bounded reweighting cost only a fixed factor. This proves (2).

## 3. Centered bits of a source with a fixed terminal mark

For an odd-uniform source $W\in[e^N,2e^N)$ and one of the
indicators $f$ from §1 with odd-octave limit $p_f$, we claim
$$
   \sup_{0\le t\le N/10}
         |\mathbb E[f(W)(K_t(W)-t/2)]|=o(\sqrt N).              \tag{4}
$$
We give details because convergence of the unmarked clock law
does not by itself imply this assertion.

Let $S$ be the next-odd map and let $T_j^*(W)$ be the total number
of halvings through $j$ odd steps. Use the clock probabilities
$\pi_j$ and $Q_{j,y}$ from [Trace](../bridge/TRACE.md), with
$Q_{0,y}=\pi_0=\delta_0$. Uniformly in $0\le j\le N/10$ we have
$$
  \sum_l \left|\mathbb E[f(W){\bf1}_{T_j^*(W)=l}]
                                    -p_f\pi_j(l)\right|=o(1).     \tag{5}
$$
First discard $l>N/2$ with exponentially small error by the
shortcut parity count and the geometric tail bound. Write
$g=3^j2^{-l}$, $I_l=g[e^N,2e^N)$. For the other $l$ the expectation
in (5) equals
$$
          \frac{2}{g e^N}\sum_{y\in I_l,\ y\ {\rm odd}}
                           f(y) Q_{j,y}(l)                      \tag{6}
$$
up to errors summably exponentially small in $N$. Indeed all the
actual source trajectories through the recorded date stay high,
since every earlier value is at least $2^{-l}W$. Thus the terminal
mark is the same at $y=S^jW$. Replacing the inverse launch interval
by the interval for $y/g$ changes only launches within $2^l$ of a
boundary, by the inverse affine formula in Source §2. A prescribed
inverse word at $y$ counts exactly one legal positive odd source
on its required congruence, with weight $g$ in $Q_{j,y}(l)$.

Put $b=\min(j,\lfloor\log N\rfloor)$. In (6) we can replace
$Q_{j,y}$ by $Q_{b,y}*\pi_{j-b}$ in total absolute error $o(1)$
over $l$. This is exact for $b=j$. Otherwise (J) averages the
last $j-b$ trits at word length $j$, retaining the full clock.
The resulting projection is the stated convolution, and the error
averaged over $y\bmod3^j$, summed over clocks, is $O_A(b^{-A})$
for each fixed $A>0$. On each interval $I_l$ the normalized
multiplicity of any such residue among odd integers is
$O(3^{-j})$ because $|I_l|/3^j=e^N2^{-l}$ is exponentially large.
So the same total bound applies to (6).

By [Source (2)](../bridge/SOURCE.md), the mark $f(y)$ on the odd
integers of $I_l$ is equidistributed over the $3^b$ source residues
in the sense of that estimate, with error $O_A(N^{-A})$ after
normalization. To apply it, use a small fixed multiple of $\log |I_l|$
odd steps as there. On the short-clock event the entire trajectory
stays above the finite threshold for invariance of $f$, so $f(y)$
is a mark of the recorded endpoint. The other launches cost an
exponentially small error as in Source. The coarse coefficients are
bounded by $3^b$, so these errors remain negligible after summing
over $l$. The residue average of the convolution at $l$ is
$\pi_j(l)$, and the normalized mean of $f$ is $p_f+o(1)$ uniformly
since $|I_l|\to\infty$. This proves (5).

For an odd start, $K_t\ge j+1$ is the event $T_j^*<t$.
Thus all upper tails of the marked count through $t\le N/10$
differ by $o(1)$ from $p_f$ times the tails for fair bits with
first bit odd. Truncate the centered count at $\pm B\sqrt N$.
The normalized first moments of the truncations differ by $o_B(1)$,
by summing those tails. The omitted normalized moments are
$O(1/B)$ by the unmarked second moment bound and $|f|\le1$.
The first prescribed odd bit costs $O(1/\sqrt N)$. Let $B$ grow
to prove (4).

## 4. A proxy for the whole inverse clock

For deterministic $t\le N_i/10$ put $Z_i(t)=K_t(W_i)-t/2$.
For each fixed probability $\nu\le A\mu_z$,
$$
     \sup_t|\mathbb E_\nu Z_i(t)|=o(\sqrt{N_i}),\qquad
           \sup_t\mathbb E_\nu Z_i(t)^2=O_{A,z}(N_i).           \tag{7}
$$
For a fixed cylinder, use the indicator $f(W_i)$ of §1 in (4).
It can be replaced by the limiting cylinder event on the coupling
by Cauchy–Schwarz, the unmarked second moment and the almost sure
stabilization of the indicators. Finite linear combinations of
cylinders approximate the bounded path density in $L^2$. The same
Cauchy–Schwarz argument proves the first assertion in (7). The second
follows directly by bounded reweighting.

Write $\bar s_i=L_i/d$. For $\bar s_i\le s<\bar s_{i+1}$ construct
$\sqrt s B_s$ by adding for $j=1,\ldots,i$ the centered counts
$$
      Z_j(\lfloor (N_j-L_{j-1})/d\rfloor)
                - Z_j(\lfloor (N_j-L_j)/d\rfloor)
$$
and then the final partial count
$$
      Z_{i+1}(\lfloor (N_{i+1}-L_i)/d\rfloor)
                - Z_{i+1}(\lfloor N_{i+1}/d-s\rfloor).
$$
Set $B_s=0$ on the bounded remaining range. All dates are at most
$N_j/10$ in their respective sources. The normalized $L^2$ bound
and mean conclusion of (3) now follow from (7) and geometric summation
of $\sqrt{N_j/s}$.

Almost surely at each sufficiently late link, replacing the actual
crossings by the displayed deterministic dates costs $O(N_j^{0.3})$
in centered count by §2. For the partial segment its actual endpoint
at the specified inverse depth differs in date from the predicted
one by $O(N_{i+1}^{0.51})$. If $s$ lies just outside the actual
segment, first truncate to its nearest endpoint. The resulting
two errors involve intervals of length $O(N_{i+1}^{0.51})$ in
that segment and an adjacent one, still costing $O(N_{i+1}^{0.3})$.
All earlier finite discrepancies give one finite random error.
This proves the almost sure assertion in (3) and completes the proof.
