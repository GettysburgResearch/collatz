# An open route to the moving-cutoff upper bound

**OPEN proof plan.** This is a proposed alternative to part of
[Meeting](../dual/MEETING.md). Its existing hypotheses remain in force.
In particular the quantitative comparison (2) below is missing. The
averaging strategy follows [Lean Assurance Lab 355, C1357, (5)–(7)](https://rstation.ai/problems/collatz/papers/355).
That argument treats fixed Boolean labels of known density. Here the
test would be the entire vector of first-arrival indicators.

## Target and a first cut

Use the shortcut $T(m)=(3^{m\bmod2}m+(m\bmod2))/2$, put
$d=2-\log_2 3$, $b_i=2^{i-d\lfloor i/d\rfloor}$ and $N=2R/d$.
Let $x=B2^R U$ with U uniform on a fixed interval
$[c_1,c_2]\subset(0,\infty)$, and let $B,R\to\infty$. Launch at
$\lfloor b_i x\rfloor,\lfloor b_j x\rfloor$ with
$|i|+|j|=O(\sqrt R)$ and $|i-j|/\sqrt N\to s$.
Write $L_A$ for the first state at most A, using one common symbol
for nonarrival. A common state before either path first reaches
$[1,B]$, even at unequal dates, implies equal $L_A$ for every
$1\le A\le B$. The goal is
$$
 \limsup\Pr(L_B(\lfloor b_i x\rfloor)=L_B(\lfloor b_j x\rfloor))
                    \le \operatorname{erfc}(s/2).                 \tag{1}
$$
This permits nonarrival on both sides of the equality. Equality at B
implies equality at A by determinism, including nonarrival. Rounding x to
an integer costs only bounded displacements, as in
[Full shift §2](../renewal/FULLSHIFT.md). For a ratio
$3^m2^{-\nu}$ of bounded log size with $|m|=O(\sqrt R)$, take
index $2m-\nu$ and check the bounded
$d$-wrap by [Arcsine (4)](../renewal/ARCSINE.md).

At cutoff A put $r=\log_2(B2^R/A)$, $N_A=2r/d$. In each case
below $r/R\to1$. For fixed $0<\delta<1$ use
[Full shift (3)](../renewal/FULLSHIFT.md) with $q=\lfloor(1-\delta)r/d\rfloor$
and $J=2^{dq}$. The proposed reduction uses the **common-base**
clock in [Voter §2](../renewal/VOTER.md) and position stability in
Full shift (4). The new rank is $r_*=r-dq$. The new indices can be
replaced, in integrated label tests, by the floors of $\sqrt{N_A}$
times the positions of two coalescing standard Brownian motions at
$1-\delta$, independent of U. Work along convergent subsequences of
the initial scaled indices. This step needs the short-period comparison
of [Replica law §§2–5](REPLICA_LAW.md) and its iteration in Full shift.
It uses neither Full shift (7) nor Voter's arrival conclusion, both
of which already call the desired pair law.

The coalesced part has mass $\operatorname{erfc}(s/(2\sqrt{1-\delta}))$
by reflection for a gap of variance rate two. It remains to bound
coincidences on the separated part.

## Two ranges of the cutoff

* If $\log_2 B\ge\epsilon R$, use $A=B$. For
  $\delta\ll\epsilon$, binary periods through $20r_*$ dates fit.
  Truncate the indices at $K\sqrt{N_A}$ first. With probability
  $1-O(e^{-cH^2})-o(1)$, each arm arrives by that horizon and its
  odd counts through each date t differ from $t/2$ by at most
  $H\sqrt{r_*}$. Check this by marginal maximal bounds. As in
  [Meeting §3](../dual/MEETING.md), distinct affine slopes differ by
  at least $2^{-O(r_*+K\sqrt R)}$ while corrections are at most
  $2^{O(r_*)}$. Equal endpoints therefore require equal calendar
  dates and grades, hence an index gap at most $4H\sqrt{r_*}$.
  On separated Brownian positions this costs vanishing probability
  as $\delta\downarrow0$ at fixed H and K. Then remove both tails.
* If $\log_2 B=o(R)$, use a **fixed** integer $A\le B$.
  The separated positions have a joint subprobability density given
  by the difference of the two reflected Gaussian products on the
  ordered half-plane, converging in $L^1$ as $\delta\downarrow0$.
  Approximate the limiting density by a fixed finite sum of bounded
  rectangles. On each rectangle the coincidence test integrates to
  an expected inner product of two averages of the vectors
  $F_{r_*}(i)=e_{L_A(\lfloor b_i A2^{r_*}U\rfloor)}$, with distinct
  orthonormal vectors for the symbols. The two integer intervals have
  lengths comparable to $\sqrt R$, up to end cells. Cauchy–Schwarz
  reduces this case to small $L^2(U)$ norms of those averages.

## The missing quantitative comparison

Use the same $F_r$ at arbitrary rank r. Put
$n=2\lfloor r/100\rfloor$, $r'=r-dn/2$ and
$P_nF(i)=\mathbb E_Z F(i+\lfloor\sqrt n Z\rfloor)$ for a standard
normal Z independent of U. Set $D_i=F_r(i)-P_n F_{r'}(i)$.
**Prove**, uniformly in A and the initial index, for some $c>0$,
$$
 |\mathbb E_U\langle D_i,D_j\rangle|
 \ll n^{-c}+(1+|i-j|/\sqrt n)^{-c},
                    \qquad |i-j|\le n^{2/3}.                     \tag{2}
$$
Three checks would establish the needed estimate.

1. Recenter at the smaller index by taking its physical multiplier
   into the base. Extend [Block clock (1), (2), (5)](BLOCK_CLOCK.md)
   to entering grades and dates $O(n^{2/3})$ and translation length
   $\log_2 H=dn/2-n^{2/3}$. Recheck the higher-word length versus
   grade gap and the cross-copy spacing. The $n^{3/4}$ margins
   suggest room for both changes. Confirm full periods fit on the
   current shell.
2. For a smooth test $\psi$ of the two centered position increments
   scaled by $\sqrt n$, telescope its backward Gaussian heat
   extension. Aim for integrated absolute error of the conditional
   mean over the common translation, relative to independent normals,
   at most $C\|\psi\|_{C^4}(n^{-1/40}+e^{-c_0|i-j|^2/n})$.
   Use Block clock (5) for the predictable linear term, (2) for the
   mixed derivative, and a maximal fair-walk bound for any grade tie.
   Check the entry delay and Taylor remainder. The one-coordinate
   estimate must omit the exponential term and still allow testing
   against each lower profile. This is needed for both mixed terms
   when expanding (2).
3. For $Q=\lfloor\min(n^{1/2000},|i-j|/\sqrt n)\rfloor\ge2$,
   use mesh $1/Q$ on $[-Q,Q]$, smoothing edges at $Q^{-6}$.
   Check the sum over $O(Q^4)$ rectangles with derivative loss
   $O(Q^{24})$ and boundary mass $O(Q^{-6}+n^{-1/2})$ per
   rectangle. For the scalar test use $Q=\lfloor n^{1/2000}\rfloor$.
   The shorter translation should freeze the lower floors up to
   negligible integrated error. Verify the selected-arm comparison
   of [Full shift §3](../renewal/FULLSHIFT.md) on this growing grid
   using [Clearing (1)](../orbit/CLEARING.md) after selection, and
   charge rounding the normal increments by position stability.
   All errors must be independent of the alphabet size.

## Why the rate matters

Let $E_r(L)$ be the supremum over initial indices of the
$L^2(U)$ norm of a length-L average of $F_r$. Summing (2) and
using Jensen on blocks of length comparable to $n^{2/3}$ for longer
intervals would give, for some $a>0$,
$$
 E_r(L)\le E_{r'}(L)+C\big((\sqrt r/L)^a+r^{-a}\big).
$$
The coefficient one follows because $P_n$ averages translations
of the whole interval. Iterate from $r_*$ to a rank in $[M,2M]$.
The total cost is $O((\sqrt{r_*}/L)^a+M^{-a})$. A qualitative
one-step error alone would not justify this iteration.

At fixed M and A, irrational rotation of the index modulo d gives
uniform log averages at the last rank as $L\to\infty$. Check
uniformity by the bounded number of floor changes for these fixed
parameters. For $A$ sufficiently large relative to M, use binary
periods through $\lceil20r\rceil$ dates at $M\le r\le2M$.
Charge **all** paths missing A by this deadline, including later
arrivals, at expected cost $O(e^{-cM}+2^{O(M)}/A)$ by the binomial
tail and incomplete periods. Among earlier arrivals each symbol has
mass at most $2^{O(M)}/A$ by injectivity on each parity word. Thus the vector
norm should tend to zero in the required successive limits. Take
$R\to\infty$, then $\delta\downarrow0$, then $A\to\infty$
at fixed M, then $M\to\infty$, with the rectangle approximation
error arbitrarily small. This would address only (1), with no rate
or conclusion for one prescribed positive launch.
