# A process limit at every ordinary target

**Explore · PROPOSED, source-qualified written proof.** Use
the positive integer shortcut $T(2x)=x,T(2x+1)=3x+2$.
Take any fixed odd target b prime to three. Use $\lambda_b$
as in [Shape](Shape.md), the unnormalized natural limiting
measure of
$$
 z_b(x)=\log_2 x+\gamma q_b(x)-\ell_b(x)
$$
on starts visiting b, where $\gamma=\log_2 3$ and
$q_b,\ell_b$ are the odd count and date at first visit.
Let $\mu=1-\gamma/2,\ \sigma=1/(2\mu^{3/2})$. In what
follows $\lambda$ may be $\lambda_b$ or **any** of these
unnormalized ordinary measures of positive total mass:

* the natural law of $\log_2 U$ on a single escaping component,
  with
  $U(x)=\prod_{y\ {\rm odd\ on\ trajectory}}3y/(3y+1)$,
* the same law on any union of escaping components.

A component here consists of starts whose trajectories
eventually meet, with arbitrary lag.

### Theorem

Sample Z with distribution $\lambda/d$ where
$d=\lambda(\mathbb R)$. Set
$$
 A_n(t,I)=\frac{\lambda(Z+2^{-nt} I)}{2^{-nt}\sqrt n},
                   \qquad Y_n(t)=A_n(t,[0,1]).
$$
For every fixed finite S and R positive,
$$
 \begin{split}
 (Z,Y_n)&\Longrightarrow (Z,|W|) \quad\text{in }
                          \mathbb R\times C([0,S]),\\
 \sup_{0\le t\le S}\ \sup_{I\subset[-R,R]\ {\rm interval}}
       \left|A_n(t,I)-|I|Y_n(t)\right| &\longrightarrow 0
                                   \quad\text{in probability}.    \tag{1}
 \end{split}
$$
Here W is three-dimensional Brownian motion from zero
**independent** of Z with variance rate $2\sigma^2$
per coordinate, so the common amplitude is a scaled Bessel
process of dimension three. These measures have no atoms.
Any fixed absolutely continuous change of the sampling
probability is allowed, by approximation in $L^1$ by bounded
continuous weights. This is a functional limit in law, with
no assertion of almost-sure convergence.

For direct prior coverage, [Palm][palm] and [Track][track]
already give the Bessel process for the ordinary phase at b
modulo one, including tightness without high moments.
Here we give an alternative proof on the real line,
joint with the sampled point, and extend to escape laws.

The single-scale limit at b is [Maxwell (1)][max].
Compare [Bessel][bessel] and [Process][process] for the
stationary random point. Here the target is an individual
ordinary integer. We pass through several **different**
launch octaves and one common system of prospective maps.
No uniform bounds on high moments of ordinary multiplicities
are assumed. Our proof of process tightness uses a change of
sampling probability on each block. The passage from grids
to intervals uses Process §3 directly. We also use
[Coalescence][coal] and its inputs (including the Subspace
Theorem), [Spectral](Spectral.md) §2 and [Flux][flux].
We make no priority claim.

## 1. Several launch octaves on one calendar

Work first with $\lambda=\lambda_b$. Choose a fixed
$B>S$, an integer $M=\lceil Bn\rceil$ and a fixed finite
list of integer $m_i$ with $m_i/n\to t_i\in(0,S]$.
Write $D_M$ for the image density obtained on hits of b
by translating v uniform on $[0,1)$ to
$$
    Z_M(v)=M+v+\gamma q_b(x)-\ell_b(x),
                   \qquad x=\lfloor 2^{M+v}\rfloor ,
$$
and similarly $D_{m_i}$. As in Maxwell §1 each preimage
counts once. At $Z_M(v)$, ignoring null boundaries, the
preimages from octave $m_i$ are indexed without repetition
by precisely those integers k which pass this test:
$$
 \begin{gathered}
     y=\lfloor2^{m_i+\{v+\gamma k\}}\rfloor,\qquad
     j=M-m_i+\lfloor v+\gamma k\rfloor,\\
     y\to b,\qquad k+q_b(y)=q_b(x),\qquad
                              j+\ell_b(y)=\ell_b(x).              \tag{2}
 \end{gathered}
$$
Indeed equality of images forces $k=q_b(x)-q_b(y)$ and
then exactly this fraction and integer difference.

Take finitely many candidate indices with
$$
     \frac{k-(M-m_i)/(2\mu)}{\sqrt n}\longrightarrow u .
$$
In the comparison system start an origin particle at zero
at time zero. Insert each candidate at position u at time
$B-t_i$. Run coalescing Brownian motions with variance
rate $\sigma^2$ through time B. Particles move independently
until meeting and identically thereafter. Insertion at an
already occupied point gives one particle with both labels.

**Claim.** Under the unnormalized law on origin hits, the
joint limit of $Z_M(v)$ and all indicators (2) is
$\lambda_b$ times the law of indicators of final equality
with the origin in this system.

Here are the changes to [Coalescence §§1–3][coal].
Start y at absolute date j with grade k. Thus at absolute
date a its effective grade is $G=k+Q_{a-j}(y)$, where
$Q_l$ counts odd departures in l steps. The linear input is
$$
  3^G2^{-a} X,\qquad X=2^{M+v}.
$$
This is exact before rounding the starting real input.
In particular every arm uses **the same** prospective map
at each positive absolute cut where it is active. Use
normalized time $\mu a/n$, centered position
$(G-a/2)/(\mu\sqrt n)$. Initially
$$
     \mu j/n\to B-t_i,\qquad
         (k-j/2)/(\mu\sqrt n)\to u .
$$
The large offsets k and j do not appear in the projected
map or the centered grade range at the cut.

Take $h=\lfloor\kappa n\rfloor$, $0<4\kappa<\min_i t_i$.
Stop each arm on its first linear landing strictly below
$2^h$. Conditional in mean on X-cells of length
$2^{M-h-\sqrt M}$, the effective grades at landing, centered
by $(M-h)/(2\mu)$ and divided by $\sqrt n$, converge to the
comparison system at $B-\kappa$. To verify this in detail:

* Up to any time strictly less than $B-\kappa$ use the
  single array of prospective maps in Coalescence §1 on
  positive-date cuts, including cuts just after all
  deterministic start times. Its conditional limit on
  short successive pieces consists of independent
  nondecreasing coalescing maps. Indeed the strict cell
  length criterion there is
  $\mu a < M-h-\Omega(n)$ at the latest cut, satisfied
  here. The change of units multiplies the variance rate
  $1/4$ at raw step scale by $\mu^{-3}$.
* At a cut a fixed small time $\delta$ after its limiting
  insertion, each actual centered path lies within
  $\delta^{1/4}$ of its starting position with error
  probability tending to zero as first n grows and then
  $\delta$ decreases. This is just the marginal short-time
  bound, since the rotated input phase is uniform for
  each fixed k, and the local calendar differs from its
  deterministic approximation by $o(n)$. The marginal
  tightness and polynomial offset estimate of Coalescence
  §1 apply to each on its own octave up to a little past
  $B-\kappa$, since its duration there is strictly less
  than $t_i$ in normalized units. These are unconditional
  errors and hence also control the mean conditional errors.
* On this same array propagate deterministic brackets on
  either side of each insertion at that delayed cut,
  at distances between $2\delta^{1/4}$ and
  $3\delta^{1/4}$. Use the rational order comparisons with
  polynomial offsets of Coalescence §1. Each later map
  is continuous almost surely at the bracket inputs,
  which depend only on earlier maps. The brackets squeeze
  the actual path in any limit and have expected separation
  at most $6\delta^{1/4}$. This argument requires no
  independence of new actual starting errors from older
  paths. Inserting at the limiting times instead changes
  the comparison by vanishing error, by continuity of
  the Brownian paths and the mean distance identity
  for a common subsequent map.
* Extend up to $B-\kappa$ by the individual moduli of
  continuity, as in the last paragraph of Coalescence §1.
  The absolute landing date for effective grade G is
  $\lfloor M+v+\gamma G-h\rfloor+1$ because crossing
  requires an even step. It has normalized time converging
  to $B-\kappa$ by the marginal bounds. Substitution in
  the centered grade gives the stated landing normalization,
  exactly as in Coalescence (5).

The rest is the common-bin argument of [Fans §4](Fans.md).
We spell out why it applies despite the different octaves.
A fixed bounded bin of normalized landing grades of width
$\eta$ has the same candidate list for **all** arms,
using the absolute landing dates and states within a
polynomial of $2^{h-1+\{M+v+\gamma G\}}$. Thus the cell
and bin test of Coalescence (6) gives actual meetings at
equal absolute date and effective grade above any fixed
cutoff with failure $O(\eta/\sqrt\kappa)+o(1)$ per selected
bin. The mean conditional bin comparison pays this error
with the marginal bin weights, including for bins selected
using the whole list. For any fixed finite origin mark
invariant above a cutoff and having joint natural
probabilities with the origin hit, read it and the origin
hit at one representative in the origin bin. Its mean is
the natural mean by the uniform phase at fixed integral G
and octave h. The replacement by a cell representative costs
$o(1)$ by the rounding count of Fans §4. Hence this mark
and the hit are independent of the limiting bins.

On an origin hit, actual meeting above the cutoff implies
(2), taking the cutoff at least b. Conversely on (2) both
normalized landing grades must be close in probability as
first n grows and then $\kappa$ decreases. Indeed
Coalescence (8) applies to each marginal on hits with the
same remaining center $h/(2\mu)$ subtracted from the
additional odd count after landing. Effective offsets cancel.
The probability of near equality outside a common bin
can be made arbitrarily small by the comparison in Fans §4:
each pair has convergent equality mass as comparison time
increases from $B-\kappa$ to B, by reflection after the
last insertion and its strictly positive remaining duration.
Choose the distance tolerance small, then $\kappa$ small,
then the bin box large and mesh sufficiently fine compared
with both the tolerance and $\sqrt\kappa$. Finally approximate
continuous tests of $Z_M$ by first entrance labels into
a fixed large initial segment, with the density and uniform
packing argument of [Shape §2](Shape.md). This proves
the claim.

## 2. Sampling multiplicities at a finer octave

Use the common coalescing maps $H_{a,b'}$ from time a
to time $b'$ on the finite partition of $[0,B]$ given by
the insertion times. As in Shape §§2–3 take independent maps
on successive pieces, with rational inputs and nondecreasing
right-limit versions, and compose. Write
$$
   P=H_{0,B}(0),\qquad
   L_t(z)=|\{u:H_{B-t,B}(u)=z\}| .
$$
We get the following finite-measure convergence:
$$
 \left(z,\left(D_{m_i}(z)/\sqrt n\right)_i\right)_*
                     (D_M(z)\,dz)
         \ \Longrightarrow\
            \lambda_b\otimes\mathcal L((L_{t_i}(P))_i).            \tag{3}
$$
For fixed A restrict each k in (2) to distance at most
$A\sqrt n$ from $(M-m_i)/(2\mu)$. The truncated
normalized counts are bounded. Expand their mixed moments
against a continuous test of $Z_M$. The claim of §1
gives the limit by integration over the u variables in
$[-A,A]$, rounding each to the nearest available index
and applying bounded convergence as in Shape §2. By Fubini
these are the moments of the corresponding truncated lengths.

To undo truncation, discard origin inputs with
$|q_b(x)-M/(2\mu)|>A\sqrt n/3$ by Coalescence (7),
and points with $D_M>C\sqrt n$ by Maxwell (6).
Both cost arbitrarily little mass for large A,C.
A missing partner then has
$|q_b(y)-m_i/(2\mu)|>A\sqrt n/3$. Where $D_M\le C\sqrt n$
the mean missing count divided by $\sqrt n$ is therefore
at most C times the omitted mass in that partner octave,
again small by (7) there. Take C large before A and use
monotone convergence of the truncated lengths. This proves (3).

### Identifying the joint length law

At each t the final image $\mathcal P_t$ of $H_{B-t,B}$
is locally finite by Shape §3. These images are nested, with
$\mathcal P_B$ contained in every other one. For a bounded
continuous function f of the list of lengths, stationarity
gives
$$
 \mathbb E f((L_{t_i}(P))_i)=
   \mathbb E\sum_{z\in\mathcal P_B\cap[0,1)}
                    L_B(z) f((L_{t_i}(z))_i).
$$
Transport the test value from each real starting point at
time zero to its final position and use equality of expected
incoming and outgoing mass per unit length as in Shape §3.
In particular the sum of weights on the right has expectation
one.

Let $G_t^\epsilon$ be the total length at time $B-t$
mapping into $(0,\epsilon)$ at time B. We have
$$
 \mathbb E f((L_{t_i}(P))_i)
     =\lim_{\epsilon\downarrow0}\epsilon^{-1}
          \mathbb E[G_B^\epsilon f((G_{t_i}^\epsilon)_i)].         \tag{4}
$$
Indeed scale the preceding intensity identity to
$(0,\epsilon)$. The discrepancy is supported on points with
another point of $\mathcal P_{\min_i t_i}$ within $\epsilon$.
Their weighted intensity tends to zero by local finiteness
and dominated convergence on $[0,1)$.

By the two-boundary inverse identity of
[Spectral §2](Spectral.md), applied to each independent
map in reverse order, the spacings $G_t^\epsilon$ have
the law of Brownian motion of variance rate $2\sigma^2$
from $\epsilon$ absorbed at zero. Boundaries have no
ambiguity by stationarity and independence at each step.
For duration s its positive transition density is
$$
   p_s(x,y)=\phi_{2\sigma^2 s}(y-x)-\phi_{2\sigma^2 s}(y+x)
$$
where $\phi_v$ is the centered normal density of variance v.
Weighting by $G_B^\epsilon/\epsilon$ deletes absorbed paths
and telescopes to transitions $y p_s(x,y)/x$.
These are exactly the radius transitions in three dimensions,
by integrating the Gaussian density on a sphere about zero
with starting vector $(x,0,0)$. Taking $\epsilon$ to zero
in (4) proves the desired joint law of $(|W_{t_i}|)_i$.

### Returning to $\lambda_b$

Take any finite list of real resolutions $a_i/n\to t_i>0$
with $t_i\le S$. Put $r_i=2^{-a_i}$ and
$m_i=\lceil a_i+a_i^{1/4}\rceil$. For every bounded interval I,
[Maxwell (3)][max] gives
$$
 \left\|\lambda_b(\,\cdot+r_i I)/r_i-|I|D_{m_i}\right\|_1=o(1).
$$
Indeed adjust $a_i$ by a bounded amount to solve the octave
relation without rounding, then pass to subsequences of
the resulting bounded scale factors and use $L^1$ continuity
of the box kernels. Atomlessness follows already from Maxwell
(1), since an atom gives an unbounded amplitude on a fixed
positive fraction of the sample. Integrating this error
after division by $\sqrt n$ under $D_M\,dz$ again uses
clipping at $C\sqrt n$. Thus (3) applies to all these
interval tests at once.

Jitter Z by adding a uniform offset of length
$2^{-M+O(M^{1/4})}$, chosen using the exact octave equation
for M. By Maxwell (3) its distribution differs by $o(1)$
in total variation from $D_M\,dz/d$. The displacement is
$o(r_i)$ for every i since $B>S$. Sandwich each original
interval by expanding and contracting about the jittered
point in units of $r_i$, and send the expansions to zero.
This proves the finite-dimensional assertion jointly with Z.
It applies also to any deterministic translated dyadic grids
at integer depths $a_i$, using the cell containing Z.
Indeed a fixed fine net of endpoints sandwiches every
possible relative cell placement and all its tests have
the same limiting density. The argument includes differing
translations and depths tending to identical positive times.

## 3. Tightness from two observations

Fix any translated dyadic grid of nested cells, allowing
the translation to depend on n. At depths $j\ge0$ let
$$
           V_j(z)=2^j\lambda_b(J_j(z))/\sqrt n
$$
where $J_j$ is the cell of length $2^{-j}$ containing z.
Use $\mathbb P=\lambda_b/d$ and the cell filtration.
Under $\mathbb P$ the variables $1/V_j$ are nonnegative
supermartingales. This follows by averaging over the
positive-mass children, whose probabilities are proportional
to their masses. Thus, at the first crossing of $\eta>0$
by $V_j$ before or at l, the conditional probability of
$V_l\ge\eta/2$ is at least $1/2$. Hence
$$
  \mathbb P(\max_{0\le j\le l}V_j>\eta)
              \le 2\mathbb P(V_l\ge\eta/2).
$$
Taking $l=\lceil n\delta\rceil$ gives control tending to
zero as $\delta\downarrow0$ after the limit in n.

Now consider depths
$u=\lfloor ns\rfloor,\ v=\lfloor n(s+h)\rfloor$ with
$0<s<s+h\le S$. For fixed $0<c<C$ put
$E=\{c\le V_u\le C\}$. Define the probability Q with
density $\sqrt n\, V_u/d$ with respect to Lebesgue measure.
Under Q the sequence $V_j$ from u to v is a martingale,
by averaging over equal-length children. The two measures
agree at depth u and at v the density of $\mathbb P$
with respect to Q is $V_v/V_u$, on positive parent cells.
For $\eta>0$ put
$$
             \Psi_j=(|V_j-V_u|-\eta/2)_+ .
$$
By convexity $\mathbf1_E\Psi_j$ is a submartingale
under Q.

On $E\cap\{V_v\ge c/2\}$ its terminal Q expectation
is at most
$$
      (C+2C^2/c)\mathbb P(|V_v-V_u|>\eta/2)
$$
by multiplying the payoff by $V_u/V_v$. By §2 the
limsup is $O_{c,C}(\exp(-c_0\eta^2/h))$ for an absolute
$c_0>0$, since a change of radius is bounded by the
length of the Brownian increment.

On $E\cap\{V_v<c/2\}$ the payoff is bounded by C.
Crucially the Q probability of that event, **including
the zero cells**, is exactly
$$
     \mathbb P(E)-
       \mathbb E_{\mathbb P}
         [\mathbf1_E\mathbf1_{V_v\ge c/2}\,V_u/V_v].
$$
All functions here are bounded on their selected regions
with limit-null discontinuities. By §2 the limit is
$$
 \int_{[c,C]} \left(1-\int_{c/2}^\infty p_h(x,y)\,dy\right)
                                  d\mathcal L(|W_s|)(x)
          \ll \exp(-c_1 c^2/h)
$$
for an absolute $c_1>0$, by reflection. The inverse ratio
has canceled the radius transform of the killed kernel.

By Doob's inequality the Q probability on E of
$\max_{u\le j\le v}|V_j-V_u|>\eta$ is bounded by
$2\mathbb E_Q[\mathbf1_E\Psi_v]/\eta$.
Under $\mathbb P$ use also
$V_v/V_u\le1+\eta/(2c)+\Psi_v/c$ on E. Consequently the
limsup of the same $\mathbb P$ probability is
$O_{c,C,\eta}(\exp(-c_2/h))$ for some $c_2>0$ depending
only on c and $\eta$.

For a fixed mesh of spacing at most h on $[\delta,S]$
with $O_S(1/h)$ blocks use this bound on each block.
The limsup probability of leaving $[c,C]$ at any mesh
point is at most the probability that the limiting radius
reaches one of those thresholds or lies outside them on
$[\delta,S]$. This is small uniformly in h for small c
and large C. The radius is strictly positive there almost
surely, for example by applying the nonnegative
supermartingale $1/|W|$ from $\delta$ onwards (also
immediate from the killed kernel). Now let h decrease.
Together with the estimate near zero this proves tightness
of the interpolated observations and vanishing maximal jump
in probability. The argument works jointly on any fixed
finite collection of such grids. By §2 all the interpolations
converge to **one and the same** continuous process, jointly
with Z.

## 4. From dyadic cells to local measures

We apply the deterministic argument of [Process §3][process].
For clarity let $j=\lfloor nt\rfloor$ and consider
$$
         \nu_{n,j}(I)=
           2^j\lambda_b(Z+2^{-j}I)/\sqrt n .
$$
For $\delta\le t\le S$, on compact spatial ranges, these
measures differ on all intervals by $o_{\mathbb P}(1)$
uniformly from $V_j(Z)$ times Lebesgue measure, where $V_j$
uses the unshifted grid.

Indeed use all fixed shifts $a/d'$ for odd positive $d'$
and $0\le a<d'$. At depths $j-l$ for any fixed integer l,
§3 on a slightly longer time range implies that, for any
finite list, the grid observations uniformly differ from
$V_j(Z)$ by $o_{\mathbb P}(1)$. The indices are eventually
nonnegative. The observations are uniformly tight.
If the assertion failed, select violating samples and
indices along a subsequence on which these differences
go to zero for every fixed shift and l in this countable
list, and $V_j(Z)\to A$ finite. This selection follows
by increasing finite lists arbitrarily slowly while the
probability of a violation stays bounded below.

For length $L=2^l$ the observed cells in local coordinates
contain zero. Their left endpoints for denominator $d'$
are equally spaced modulo L, because multiplication by
$2^{j-l}$ permutes those residues. Large L and three shifts
give local boundedness of the measures. Pass to a vague limit
$\nu$. By sandwiching endpoints with arbitrarily large odd
$d'$ as in Process (10), one has
$$
               \nu((-p,L-p))=LA\qquad (0<p<L)
$$
at every p with atomless endpoints. Subtracting at two
such positions shows that translation by L identifies the
restrictions to $(-L,0)$ and $(0,L)$. There is no atom at
zero by shrinking L about zero. Taking one-sided limits gives
mass LA on each of those open intervals. The translation
relation at $2L$ gives mass LA also on $(L,2L)$ and
$(-2L,-L)$, hence no atoms at $\pm L$. Doubling the
translation length repeatedly copies the cell masses to
the entire L-grid. Shrinking L now gives $\nu=A\,dz$.
Convergence is uniform on compact subintervals by
atomlessness and a finite endpoint mesh, contradicting
the selected violation.

For $0\le t\le\delta$ a sufficiently large fixed $2^l$
and the three shifts of denominator three cover the desired
spatial range by **one** of the cells at depth $j-l$.
Use the early maximal bound of §3 on these grids. For
$j<l$ the trivial bound $2^ld/\sqrt n$ suffices.
Finally $2^{j-nt}\in(1/2,1]$, so the interval statement
and convergence for real t follow directly from the
preceding estimates and §3. This proves (1) at b.

## 5. Full escape measures

On an escaping component C write $P(x)=x/U(x)$.
For every visit to b in C,
$\log_2 U(x)=z_b(x)-\log_2 P(b)$. By [Flux §§1–3][flux],
along successive odd unit sites b on the ray the translated
measures increase to the full natural measure of
$\log_2 U$ on C. Indeed the visit classes increase and
their omitted densities tend to zero. Component densities
sum to one over all components. For any union of escaping
components we can therefore approximate its measure
$\lambda$ from below by an increasing sequence
$\lambda_i$ of finite sums of such translates, one per
included component, with total masses increasing to d.
All measures are atomless and supported on one compact
interval by simple-path packing.

We give the transfer details because (1) uses unnormalized
local masses. Each finite sum has (1): sample by first
choosing the component according to its mass, then use
that translated single-target law. All other summands are
mutually singular to the selected law by [Mutual](Mutual.md).
Consequently their sum on $Z+r[-R,R]$ is little-oh of
the sampled summand's mass there as $r\downarrow0$, almost
surely, by differentiation of finite measures. The resulting
error divided by $r\sqrt n$ tends to zero in probability
uniformly for $2^{-nS}\le r\le1$. Indeed the sampled
normalized masses have tight supremum by (1), and any
fixed lower cutoff on r gives a trivial $O(1/\sqrt n)$
bound.

For the increasing limit, $d\lambda_i/d\lambda\uparrow1$
almost everywhere. Given $\epsilon>0$, by taking i large
we can sample from the normalized $\lambda_i$ at total
variation cost at most $\epsilon$, and off a set of
probability at most $\epsilon$ arrange that
$$
   (\lambda-\lambda_i)(Z+r[-R,R])
            \le 2\epsilon\,\lambda_i(Z+r[-R,R])
$$
for all sufficiently small r, by the same differentiation
theorem. For fixed i the upper cutoff on small r can be made
deterministic at another cost $\epsilon$. Again use the
tight normalized supremum, whose limiting law is the same
for every i, and the trivial bound above that cutoff.
Sending $\epsilon$ to zero proves (1) in full.

This result describes the entire scale process at an
ordinary sample, including in any hypothetical escaping
component. It gives no estimate at the prescribed endpoint
$U=1$ and does not exclude such a component.

## Finite checks

Run `python -B check_radial.py` in this directory. Direct
rational cell enumeration agrees with (2) at 1,479 locations
with 6,242 partners. The terminal change of measure including
zero cells is checked on 624 finite rows. These checks do
not certify the asymptotic inputs.

[max]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[coal]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[process]: https://github.com/GettysburgResearch/collatz/blob/87c37fdffa68e77a53d235422e71e8f6eff82ea5/research/delayed-parity-20261212/local/PROCESS.md
[bessel]: https://github.com/GettysburgResearch/collatz/blob/87c37fdffa68e77a53d235422e71e8f6eff82ea5/research/delayed-parity-20261212/local/BESSEL.md

[palm]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/PALM.md
[track]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/TRACK.md
