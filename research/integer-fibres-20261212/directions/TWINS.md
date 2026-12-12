# Simultaneous directions from an arbitrary positive-entropy tape

**Proposed written theorem.** The source need not admit a single
allowed finite change of symbols preserving its two outside tails.
Use either shortcut parities or ordinary binary digits as the
input process. For the ordinary digit input we obtain the following
conclusion on $x\in\mathbb Z_2$.

Let its bits read from the right have any stationary ergodic law
of positive entropy. Take nonconstant integral polynomials
$P_1,\ldots,P_d$. Almost surely **every subsequential joint
empirical word law** of the input and the shortcut tapes from
$P_i(x)$, with the outputs aligned as below, is a mixture of
the following laws. Partition the output indices. Give each
part one fair iid tape, independently for different parts and
independently of the original input tape. Copy it throughout
the part. Alignment means omitting the first $s_i=v_2(P'_i(x))$
bits of output i.

For instance, for two polynomials whose odd derivative parts have
ratio $5$ or $7$ modulo 8 at x, their tapes are jointly normal and
independent of the input in empirical word frequencies, even for
a source with arbitrary dependence. This includes $x,5x$.
The same assertion applies on the event of this derivative test
if the test need not hold almost surely. When the outputs are
independent the initial finite shifts do not matter.

For an input sampled by stationary ergodic **shortcut parities**
of positive entropy we give a more general classification using
the upper information dimensions of the slopes. In each ergodic
component of the limiting system including coefficients, the outputs of positive slope dimension again split
into classes of copies of independent fair tapes. They are
independent even of the joint collection of the original input
and the outputs of zero slope dimension. Each of the latter
outputs has precisely the input's mean odd frequency. There is
a genuine obstruction here. Even $5x+45$ can preserve a
supercritical nonfair frequency on a positive-entropy parity
source, as shown in §6.

These are extensions of the stationary argument in
[PR 233, DIRECTIONS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/DIRECTIONS.md)
for an iid input, and of the two-tape positive-entropy results in
[INTERSECTION](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/INTERSECTION.md).
We use the **fair** vector theorem of
[SLOPES](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SLOPES.md)
with the extra tape allowed there. The new points are a conditional
replica argument in place of a finite swap, and a way to start
it even at equal mean drift. All sources here are written proofs.

## 1. Stationary theorem

Use
$$
           Tz=(3^e z+e)/2,\quad Rz=(z-e)/2,\quad e=z\bmod2 .
$$
Let $U_{t+1}=S U_t$ with $S=T$ or R, and write
$a_t=e_t$ or 0 respectively, $e_t=U_t\bmod2$. All output
states follow T. In a two-sided stationary ergodic experiment let
$$
 Y_{i,t}=A_{i,t}U_t+B_{i,t},\quad f_{i,t}=Y_{i,t}\bmod2,\quad
 A_{i,t+1}=3^{f_{i,t}-a_t}A_{i,t}
$$
for unit slopes and integral intercepts at two. Use vectors
$A_t,B_t$, write $W_t=(e_t,f_{1,t},\ldots,f_{d,t})$ and suppose
$$
 H(e_t\mid\mathcal F_t)=h(e)>0,\qquad
 \mathcal F_t=\sigma(A_t,B_t,W_{<t}).                             \tag{1}
$$
Here h is entropy rate, with logarithms to base two. Then the
tape law has the stated classification, with a deterministic
partition in this ergodic experiment. The upper information
dimension used here is
$$
     d_i^*=\limsup_{m\to\infty} H(A_{i,0}\bmod 2^m)/m.
$$
It is either zero or one. For $S=R$ it is always one.

The input tape determines its state by the parity bijection.
The fields satisfy $\mathcal F_{t+1}=\mathcal F_t\vee\sigma(e_t)$
because the next input letter specifies all output parities,
and the branch updates of both slope and intercept are invertible
given the letters. Equality (1) gives the conditional independence
of the entire future input from $\mathcal F_t$ given just the
input past, by the equality case of conditional entropy and
iteration. The conditional future is nonatomic almost surely:
the information of the realized prefix given the infinite input
past, divided by its length, tends to $h(e)$ by the chain rule
and ergodic theorem. In particular an affine equation in $U_t$
whose coefficients are $\mathcal F_t$-measurable can hold with
positive probability only on its identically zero part, up to
null sets.

If $S=T$, equality of a state and the input is a forward-persistent
event and hence invariant modulo null sets. On that event its
slope is 1 and its intercept zero by nonatomicity. Remove such
outputs. Similarly keep just one index per class of identical
output states. On a removed class all slopes also agree.
Condition (1) persists on the smaller system by conditioning
between the input past and the former field.

## 2. A direction even at zero mean difference

Whenever some remaining $d_i^*>0$ we have
$$
 H(A_0\bmod2^m)\ge c m,\qquad
 I(A_0\bmod2^m; W_{[0,n)})=o(n)                                   \tag{2}
$$
where the first holds on a subsequence with some fixed $c>0$
and the latter is uniform in m.

For the information bound let $h=h(W)$ and fix n and m.
An initial slope residue plus previous letters determines
the current slope residue at any n-block start. Thus
$nh\le H(W_{[0,n)}\mid A_0\bmod2^m)$ by applying the entropy
chain rule to arbitrarily many n-blocks and paying the initial
$dm$ bits just once. This proves the second estimate.

For $S=R$ the slope occupation argument of INTERSECTION §2
applies directly: each output has positive entropy by (1),
so its mean exponent is positive. For $S=T$ with unequal
mean exponents the same argument applies. These give
$H(A_{i,0}\bmod 2^m)\ge m-o(m)$ by absolute continuity, hence
$d_i^*=1$ for such outputs. For equal mean exponents, we will
need only the definition of $d_i^*$.

## 3. Two futures, with no assumption on finite substitutions

For any remaining family with a positive upper slope
dimension let
$$
 \mathcal D_r=\sigma(A_r,W_{<r},e_{\ge r}),\qquad
 \lambda_r=\mathcal L(Y_r\mid\mathcal D_r).
$$
We claim this last random probability measure has a nonzero
translation symmetry with positive probability.

At time zero draw a second input future $e'_{\ge0}$ with
the law given the input past $e_{<0}$, independently of the
original system given that past. Keep $\mathcal F_0$
unchanged. Form $U'_0$ from the new tape and set
$$
          Y'_0=A_0 U'_0+B_0=Y_0+A_0D,\qquad D=U'_0-U_0 .
$$
By (1) the primed and original experiments, including their
pasts, are exchangeable. Their past letters and affine records
are common. Their past states are reconstructed separately by
the inverse branches from their respective futures. They see the same starting slopes
and intercepts. Almost surely $D\ne0$ by nonatomicity. It
need not be fixed or odd. Forcing a swap while keeping the
rest of the input future unchanged would require a different
hypothesis.

Write $A^{[j]}=A_0\bmod 2^j$. For $k=\lceil\sqrt n\rceil$ and
$1\le r<n$ observe
$$
 \mathcal H_r=\sigma(A^{[r]},W_{[0,r)},e_{[r,r+k)},e'_{[0,r+k)}).
$$
This field is symmetric in the two experiments. Indeed $D\bmod
2^{r+k}$ is known, and the prefix of $Y'_0$ through precision
r is determined by that of $Y_0$ together with $A^{[r]}$.
The converse is the same subtraction.

**The extra tape costs sublinear information.** With
$Z=W_{[0,n+k)}$ and $Z'=e'_{[0,n+k)}$, the chain rule gives
$$
 I(A^{[n]};Z,Z')\le I(A^{[n]};Z)+I((A^{[n]},Z);Z')
          \le o(n)+ I(e_{<0};Z')=o(n).
$$
The middle bound uses the conditional sampling. The last
information is $H(e_{[0,n+k)})-(n+k)h(e)$ since the two input
futures have the same conditional law given the past. Therefore
on the subsequence in (2)
$$
 \sum_{r=1}^{n-1}H(A^{[r+1]}\mid\mathcal H_r)
       \ge H(A^{[n]}\mid Z,Z')-d\ge cn-o(n).                       \tag{3}
$$
In particular with a uniform r and two independent draws
of $A_0$ conditional on $\mathcal H_r$, the probability of
differing at bit r in at least one coordinate is bounded
below. To see this use the fixed finite alphabet of next
bit vectors: an entropy lower bound on average gives positive
probability of entropy at least $c/2$, and the collision
probability on that compact subset of the simplex has maximum
strictly less than one.

**The extra tape does not change the local conditional law.**
Fix b and consider the output vector $Y_r\bmod 2^b$. Given
either $\mathcal H_r$ or $\mathcal H_r\vee\sigma(A_0)$ its
conditional law is within $o(1)$ in expected total variation
of $\lambda_r\bmod 2^b$ as $\min(r,k)\to\infty$. Indeed both
fields are contained in
$\mathcal D_r\vee\sigma(e'_{\ge0})$, on which the output
conditional law is precisely the one on $\mathcal D_r$
since $\mathcal D_r$ contains the input past at zero.
Both fields contain
$$
 \sigma(A_r\bmod 2^r, W_{[0,r)},e_{[r,r+k)}).
$$
Translation to date zero and martingale convergence on the
increasing finite approximations to $\mathcal D_0$ give the
claim, by the projection inequality for intermediate fields
applied to each output atom. The same is true in the primed
experiment by symmetry.

For $k\ge b$, given $\mathcal H_r$ and the full $A_0$,
the primed output at r modulo $2^b$ is obtained from the
original by a known affine bijection. In fact let
$g_i=Q_r(Y_{i,0}),g'_i=Q_r(Y'_{i,0})$ and use the respective
integer parity numerators $C_i,C'_i$ in
$2^rY_{i,r}=3^{g_i}Y_{i,0}+C_i$. Then
$$
 Y'_{i,r}
   =3^{g'_i-g_i}Y_{i,r}
       +\frac{3^{g'_i}A_{i,0}D+C'_i-3^{g'_i-g_i}C_i}{2^r}.         \tag{4}
$$
Here $D\bmod 2^{r+b}$ suffices. Compare this bijection
with the one for an independent copy $\widetilde A$ of
$A_0$ given $\mathcal H_r$. The linear parts agree, and
the two bijections carry the respective fully conditioned
laws to the two corresponding primed laws. The original
laws are close in expected total variation to a common
$\mathcal H_r$-conditional law, and so are the primed
ones to their own common law. Pull back by the first
bijection and use the triangle inequality, as in
DIRECTIONS §2. It follows that
$$
 \mathbb E\big\|\lambda_r\bmod2^b-
         (+v_r)_*(\lambda_r\bmod2^b)\big\|_{\rm TV}=o(1),\qquad
 v_r=\operatorname{diag}(3^{g_i})D(\widetilde A-A_0)/2^r .         \tag{5}
$$
The conditional draws are coupled only through
$\mathcal H_r$. In particular no independence between D
and the next bit of the original slope is used.

For uniform r the bound holds for each b. By (3) the
difference quotient in (5) has a unit coordinate with
probability bounded below. Choose a fixed j so large that
$\Pr(2^j\mid D)$ is below half this lower bound. Thus
$v_r\bmod2^j$ is nonzero with positive lower probability.
Take a joint subsequential limit of $(\lambda_r,v_r)$
using compactness. Its first marginal has the stationary
law of $\lambda_0$, and (5) at every finite precision gives
the claimed nonzero symmetry.

## 4. Removing the independent outputs

For clarity we detail the use of DIRECTIONS §3 here.
The stabilizers
$$
           J_t=\{z\in\mathbb Z_2^d:(+z)_*\lambda_t=\lambda_t\}
$$
are closed submodules, measurable by their finite tests.
The field $\mathcal D_{t+1}$ is $\mathcal D_t$ augmented by
the output letters at t. Translations by $2J_t$ preserve
those letters. Applying the corresponding branches gives
$\operatorname{diag}(3^{f_{i,t}})J_t\subset J_{t+1}$. The
cardinalities modulo each power of two have the same expectation
by stationarity, so equality holds. Thus
$\operatorname{diag}(A_t)^{-1}J_t$ is invariant, the remaining
factor $3^{a_t}$ being a scalar unit. By ergodicity this is
a fixed nonzero module.

Choose a fixed nonzero member z and let I be its support,
$z_i=2^{l_i}b_i$ with $b_i$ a unit there. Translate by
$\operatorname{diag}(A_t)z$ times an independent Haar
scalar. On I this preserves the first $l_i$ parities.
With
$$
 X_{i,t}=T^{l_i}Y_{i,t},\qquad
 L_{i,t}=b_i A_{i,t}3^{Q_{l_i}(Y_{i,t})}
$$
the new action on the X's adds the vector of units L
times that scalar. For any reference $i\in I$, $X_{i,t}$
is consequently Haar independently of all relative slopes
$L_{j,t}/L_{i,t}$, all relative intercepts $X_{j,t}-(L_{j,t}/L_{i,t})X_{i,t}$,
and the entire forward input and outside-output tapes jointly.
The relative slopes update by three to the difference of
the new X parities.

Equality of two such relative directions would force
coincidence of the two X states on that event. Indeed with
one as reference, the mixed-date argument of SLOPES §3
makes the slope distribution on mixed dates absolutely
continuous. Thus at slope ratio one the two next letters
agree, keeping the ratio one. Iterate and use the parity
bijection. Conditioning on $\mathcal F_t$ and splitting by
the finitely many prefixes through $l_i,l_j$, coincidence
gives an affine equation in $U_t$, with the coefficients
of valuation $-l_i$ and $-l_j$. By nonatomicity they have
to be equal on this event up to null sets. This forces
$l_i=l_j$ and equality of the original outputs at a common
date, already excluded by the removal of copies.

The fair vector theorem of SLOPES now gives independent
fair tapes on I independent of the input and all remaining
outputs jointly. For one index this was just shown directly.
Translate finite tests forward to undo the shifts $l_i$,
and repeat on the complement, retaining (1).

Every extracted index has slope information dimension one.
Indeed projecting to just e and that output, the output
letters form an independent fair tape. Modulo $2^b$, fix
the coset of $\langle3\rangle$ containing the slope, fixed
by ergodicity. The product tape law with the uniform slope
on this coset is invariant for the skew update, and ergodic.
Here is a direct check. For two bounded cylinder tests
of the slope and tapes spaced n dates apart, expand the
slope dependence in characters of the finite cyclic group.
Opposite nontrivial characters acquire a factor decaying
geometrically in n by the independent fair output letters
between the two cylinders, since each such letter contributes
$(1+\chi(3))/2$ in expectation. Nonopposite characters vanish
by the initial uniform slope. For the trivial characters
Cesàro correlations factor by ergodicity of the input and
independence of the disjoint output letters. This proves
ergodicity. The actual invariant law projects to that same
tape law, hence is absolutely continuous with respect to
this product with a finite uniform slope. The two laws
coincide. The slope entropy modulo $2^b$ is therefore
$b-2$ for $b\ge3$.

The induction ends with only zero-dimensional slopes, whose
mean exponents equal the input mean exponent by §2.
In particular none remain for $S=R$. This proves the
stationary theorem.

## 5. Typical polynomial inputs

For either choice of S draw the infinitely many input letters
from a stationary ergodic source of positive entropy and choose
the unique $x\in\mathbb Z_2$ with this tape. Extend the input
tape to a two-sided stationary realization. The input is
nonatomic, so almost surely all $s_i$ are finite.

For fixed derivative orders write $x_t=x\bmod 2^t$, a
nonnegative integer, and observe
$$
 U_t=S^t x,\quad Y_{i,t}=T^{t+s_i}P_i(x),\quad
 g_i(t)=Q_{t+s_i}(P_i(x)),\quad g_0(t)=\sum_{j<t}a_j
$$
where in the last sum $0\le j<t$. At $t>\max s_i$ put
$$
 A_{i,t}=3^{g_i(t)-g_0(t)}2^{-s_i}P'_i(x_t),\qquad
 B_{i,t}=T^{t+s_i}P_i(x_t)-A_{i,t} S^t x_t .
$$
These quantities are known from the first t input letters,
as is the full earlier output history. Indeed the Taylor
formula of INTERSECTION §3 gives
$P_i(x)-P_i(x_t)\equiv0\bmod2^{t+s_i}$ and, after taking the
branches, $Y_{i,t}\equiv A_{i,t}U_t+B_{i,t}\bmod2^{t-s_i}$.
The slope update holds through this precision as well.

On a set of full probability take any weak subsequential
limit of the path empirical measures with these state and
coefficient coordinates, filling missing past arbitrarily.
This is stationary, supported on the exact equations by
the increasing precision, and has the prescribed ergodic
input law. We give a direct argument for (1) on every such
limit. Write $p_t$ for the conditional probability of
input 1 given its full two-sided past at t. For any atom
of finitely many low coefficient bits at t and a fixed
window of past W letters, let $I_t$ indicate membership
in that atom. We have almost surely
$$
 \frac1n\sum_{t<n} I_t(e_t-p_t)\to0,\qquad
 \frac1n\sum_{t<n} H_2(p_t)\to h(e)
$$
by the bounded martingale difference strong law and the ergodic
theorem. Here $H_2$ denotes binary entropy. For predictability
use the fixed tuple of orders only if the prefix already verifies
it and t exceeds the orders, setting $I_t=0$ otherwise. On the
event of these orders only a finite initial interval is lost.
There are countably many tests and tuples. By continuity and
concavity of binary entropy the empirical conditional entropy
given this finite partition is at least $h(e)-o(1)$: replace
the observed frequency in each part by the mean of its
$p_t$'s, discarding parts of vanishing mass. Pass to the
limit and increase the partition. Conditioning on the input
past alone gives the matching upper bound. This proves (1).

The invariant field of the limit system belongs to
$\mathcal F_0$ modulo null sets, since a finite observation
can be translated into the past and earlier coefficients
recovered there using the branch inverses from the coefficients
and letters. First approximate any state observations by finitely
many bits. The state bits
are read by finitely many future letters by the parity
bijection. Shift this entire enlarged finite window into the
past. Approximation of invariant events in probability now
gives the claimed inclusion. Thus (1) passes to almost every
ergodic component: the conditional entropies there average
to $h(e)$ and cannot exceed that number since the input
law is unchanged. This proves the asserted empirical theorem.

Finally the ratio of the two odd derivative parts, times a
power of three, equals the corresponding slope ratio modulo
8 at all sufficiently late dates. The powers generate just
$\{1,3\}$ modulo 8. Hence the test in the statement excludes
copies. The test against the input itself for $S=T$ uses
the same calculation with input slope one.

## 6. A nonfair image at a supercritical odd frequency

Take $S=T$ and $P(x)=5x+45$. Let the input shortcut
parities consist of independent equiprobable choices between
the two blocks in the left column. Here the first letter is
read first. On aligned blocks the right column is forced.

| input | output |
|---|---|
| 011011 | 110110 |
| 100111 | 011110 |

Indeed each word has four ones. For the carries in
$64 T^6x=81 x+C$ we have
$C_{\rm out}=5C_{\rm in}-17\cdot45$ in both rows.
Hence the output word is forced by the low six bits, and
$T^6P(x)=P(T^6 x)$ holds on these two input cylinders.
Repeat indefinitely.

To make the input process stationary, randomize its phase
uniformly among the six possibilities. It is ergodic since
the six-step shift on a prescribed phase is Bernoulli and
the phases are cyclically permuted. Its entropy rate is
$1/6$ since the phase costs at most $\log_2 6$ bits and
the complete blocks in a phase recover their choices.
With probability at least $1/6$ both observed frequencies
are $2/3$, strictly above $\log_3 2$. The slope relative
to the input assumes only finitely many values on this event.
There are no copies since the derivative ratio is 5. Thus
this zero-dimensional case cannot in general be promoted
to independent noise. The experiment is on the binary
integers. The random source gives the countable ordinary
integers zero probability.

## Limits of the method

On the ordinary positive line the initial binary tape is
eventually zero. Condition (1) with positive entropy is then
unavailable for the digit input. Even for the random digit
source, the classification above permits different derivative
ratios to approach equality along the actual evolving clocks
when they lie in the same coset. It does not assert exclusion
of all such near coincidences.

## Ordinary check and formal scope

The input words in §6 correspond to $x=54,61\bmod64$.
For positive integers write $x=64j+54$ or $64j+61$.
The next input at the block boundary is $81j+71$ or
$81j+80$ respectively. If such an ordinary path were to
continue forever, the block states from the first image on
would have $x+10=9k$ with positive integer k and
$$
              64k'=81k+b,\qquad b=0,1
$$
in the two cases. Setting $A=17k+1$ gives
$64A'=81A-17(1-b)$, a case of the
[centered chart, T-9315](https://github.com/GettysburgResearch/collatz/blob/8538af0fd883539f7be7bc2cf3c4b15219432545/research/adelic-cusp/claims/T-9315-centered-rational-power-equivalence.md).
In particular this is a constraint on a familiar ordinary
realization question, with no assertion of an infinite positive
realization.

[Twins.lean](Twins.lean) verifies the affine exchange, conjugation
and odd-bit arithmetic in §3, and the two complete six-step
cylinders over the naturals in §6 including the centered
coordinate change. Replay with Lean 4.36.0 and Mathlib by
running `lean -DwarningAsError=true Twins.lean`. The entropy
calculations, limiting measures and cited theorems are written
inputs.
