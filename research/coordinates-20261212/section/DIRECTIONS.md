# A fresh Haar input inside a biased family

**Proposed written theorem.** In [SLOPES §1](SLOPES.md) the
conclusion for an arbitrary bias $0<p<1$ holds for **every**
finite d. Thus even with a biased input the d output tapes in
that stationary theorem are jointly iid fair bits, independent
of the input tape and of C. We retain the assumption excluding
equality of any pair of slopes. At the end we explain the case
with output ties. This uses the one-slope theorem and the fair
vector theorem of SLOPES, including its finite maximum principle.
The main new step is to recover a direction of translation
symmetry from just **one bit per date** of slope entropy, even
when we do not yet have full entropy of the slope vector.

The theorem is about stationary laws. For its use on individual
polynomials a separate estimate is needed to keep distinct
outputs from spending most dates with very nearly identical
slopes. The jump probabilities in [POLYNOMIAL §3](POLYNOMIAL.md)
for comparisons between two outputs need not be balanced when
the original input is biased.

## 1. Information at a cut

Use the notation of SLOPES. Write U for the input state, Y
for the vector of d output states, $A,B$ for the coefficient
vectors and W for the finite-alphabet tape of input parity,
all output parities and C. Use subscripts for time. Work in
a two-sided stationary extension, with each state determined
by its own future parity tape. We give the proof under ergodicity.

Here is why this reduction is valid. At every time t the future
input has law $\nu_p$ independently of
$$
           A_t,\ B_t,\ W_{<t},\ (C_j)_{j\in\mathbb Z}.
$$
For any finite past this follows by applying the hypothesis at
its left end. The coefficients update from their previous values
and observed parities by affine substitution, and the input
parities are iid. Pass to the full past by approximation.
The invariant sigma field is contained, up to completion, in
$\sigma(A_t,W_{<t})$. Indeed approximate an invariant event by
finite observations of A and W (B is given by the affine relation
using future states), shift them into the past and recover all
earlier A from $A_t$ and W there by the invertible slope update.
Thus the independence persists on almost every ergodic component.
The same applies to the hypotheses of slope separation.

Let $A^{[m]}$ be $A_0$ modulo $2^m$. We have
$$
          H(A^{[m]})\ge m-o(m),\qquad
          I(A^{[m]};W_{[0,n)})=o(n)                              \tag{1}
$$
uniformly in m for the second estimate, with entropies in bits.
The first uses just the first output in SLOPES §3. The second
is SLOPES (3). Restricting to an event of fixed positive
probability specified by the first two input parities preserves
the first estimate by independence, and the second after dividing
the bound by the event probability by the chain rule, for $n\ge2$.

At time t set
$$
 \mathcal D_t=\sigma(A_t,W_{<t}, U_t,(C_j)_{j\ge t}),\qquad
 \lambda_t=\mathcal L(Y_t\mid\mathcal D_t).
$$
This conditions on all the input parities and all of C,
but only past output parities. In particular it need not
determine $B_t$. Let
$$
      J_t=\{v\in\mathbb Z_2^d:(+v)_*\lambda_t=\lambda_t\}.
$$
It is a closed additive subgroup and hence a $\mathbb Z_2$-module
by approximation by integer scalars. Its measurability follows
by taking the decreasing intersection of the inverse images of
the finite stabilizers modulo $2^j$. Nonempty intersection with
any fixed cylinder is tested at all finite precisions by compactness.

## 2. How to find a nonzero translation

Swap the input parity prefixes 01 and 10, keeping the entire
subsequent input tape fixed. Act identically on 00 and 11.
This preserves the input law independently of $A_0,B_0,C_{\ge0}$.
Write primes for the resulting forward experiment with the
same initial coefficients. On the swap event E, of probability
$2p(1-p)$, we have
$$
             U'_0=U_0+D,\qquad Y'_0=Y_0+A_0D,                    \tag{2}
$$
where D is a fixed unit on each of the two prefix cases.
The inverse words have the same slope $4/3$, and their constants
are distinct modulo two. Off E use $D=0$.

Take a large n, set $k=\lfloor\sqrt n\rfloor$ and use
$2\le r<n$. Observe the following data at a cut:
$$
   \mathcal H_r=\sigma\big(A^{[r]},\
        W_{[0,r)},\ (e_{0,j}, C_j)_{r\le j<r+k}\big).
$$
The same data field is obtained using primes. In fact (2) modulo
$2^r$ determines the new output prefixes from the old data,
and the swap is an involution. The same is true with $A_0$
fully revealed. Also $A^{[r]}$ may equivalently be replaced
by $A_r\bmod2^r$ in the original data, or by $A'_r\bmod2^r$
in the primed data.

Fix any b. In the original experiment the conditional law
of $Y_r\bmod2^b$ given $\mathcal H_r$, or given
$\mathcal H_r\vee\sigma(A_0)$, differs in expected total
variation by $o(1)$ from $\lambda_r\bmod2^b$ as
$\min(r,k)\to\infty$. Indeed shift the cut to time zero.
Both data fields are between finite approximations increasing
to $\mathcal D_0$ and that full field, so this follows by
conditional expectation on each finite atom of the output
alphabet. One may use the $L^2$ projection inequality for
intermediate fields. In particular revealing the rest of
$A_0$ changes the conditional law by $o(1)$. The latter
conclusion also holds for the primed experiment by equality
of the forward laws. This comparison deals with dependencies
on the whole input, including any bias detectable arbitrarily
far from the cut.

Conditionally on $\mathcal H_r$ draw an independent copy
$\widetilde A$ of $A_0$ given that field. We compare the
conditional output laws for these two choices. For each one,
(2) sends the original state at r to the primed one by an
affine bijection of $\mathbb Z_2^d$. Its linear part is
diagonal with entries $3^{g'_i-g_i}$, where $g_i,g'_i$
are the two counts of output i before r, both already
observed. Its translation part changes between the two
choices by
$$
   \operatorname{diag}(3^{g'_i})\,D\,(\widetilde A-A_0)/2^r .
$$
This follows by writing $2^r T^r z=3^{Q_r(z)}z+I_r(z)$,
where the intercept depends only on the r-bit word. The
difference is integral at two. Pulling back by the common
linear part, the conditional comparisons give
$$
 \mathbb E\left\|\lambda_r\bmod2^b-
       (+v_r)_*(\lambda_r\bmod2^b)\right\|_{\rm TV}=o(1),
 \qquad
       v_r=\operatorname{diag}(3^{g_i})D\,(\widetilde A-A_0)/2^r .
                                                                    \tag{3}
$$
Explicitly the two fully conditioned original laws are close
on average to the same partially conditioned law, and the two
primed laws have the same property. Conjugate the primed
comparison by one affine bijection and use the triangle
inequality with the original comparisons. Finally replace
the partially conditioned original law by $\lambda_r$.
All of this is on finite quotients, on which the affine maps
are permutations.

For r uniform on $2,\ldots,n-1$ the event $v_r\not\equiv0\bmod2$
has probability bounded below. Indeed by (1) and the chain rule,
in the experiment conditioned on E,
$$
 \sum_{r=2}^{n-1} H_E(A^{[r+1]}\mid\mathcal H_r)
 \ \ge\ H_E(A^{[n]}\mid W_{[0,n+k)})-2d
 \ \ge\ n-o(n).
$$
Thus on a positive fraction of conditional samples the next
d-bit law has entropy at least $1/2$, and its two independent
draws have probability bounded below of differing, by compactness
of that finite simplex. On E the multiplier in (3) preserves
nonzero vectors modulo two.

The unconditioned joint laws of $(\lambda_r,v_r)$ have a
weak subsequential limit on a compact space. The first marginal
is exactly the law of $\lambda_0$ by stationarity. By (3) for
each b, the second coordinate stabilizes the first almost
surely, and it is nonzero modulo two with positive probability.
In particular $\Pr(J_0\ne0)>0$.

## 3. Transport and removal of one group of outputs

The next conditioning field equals $\mathcal D_t$ augmented
by the current output parities, by the invertible slope update.
Translations by $2J_t$ preserve every such parity choice.
Applying the shortcut to the conditional restricted law gives
$$
           \operatorname{diag}(3^{e_{i,t}})J_t\subset J_{t+1}.
$$
The two sides have the same expected size after reduction
modulo every power of two, by stationarity and invertibility
of the diagonal. Thus equality holds almost surely, by
compactness. Consequently
$$
                       \operatorname{diag}(A_t)^{-1}J_t
$$
is shift invariant, since the remaining scalar is a unit.
By ergodicity this is a fixed nonzero closed subgroup.

Choose a nonzero vector c in it. Let I be its nonempty support,
and write $c_i=2^{s_i}b_i$ with $b_i$ a unit on I. At each t
the conditional law $\lambda_t$ is invariant under addition of
$(c_i A_{i,t}z)_i$ for any $z\in\mathbb Z_2$. This does
not move the output states outside I. It also leaves the first
$s_i$ parity bits of each output in I unchanged. Set
$$
       X_{i,t}=T^{s_i}Y_{i,t},\qquad
       L_{i,t}=b_i A_{i,t} 3^{Q_{s_i}(Y_{i,t})},\qquad i\in I .
$$
The induced translation is $X_{i,t}\mapsto X_{i,t}+L_{i,t}z$,
simultaneously. Each L is a unit.

Fix $a\in I$. The state $X_{a,t}$ is Haar independently of
all relative slopes $L_{i,t}/L_{a,t}$, relative intercepts
$X_{i,t}-(L_{i,t}/L_{a,t})X_{a,t}$ and the entire future tape
of U, C and the outputs outside I, jointly. To verify this
one may add an independent Haar z in the conditional law.
The relative data and the extra tapes stay unchanged and
$X_{a,t}$ becomes uniform. The relative slopes update by
the difference of the new departure bits. Indeed
$$
       L_{i,t+1}/L_{i,t}
                  =3^{(X_{i,t}\bmod2)-e_{0,t}} .
$$

No two L's agree with positive probability. To check this
for i,j take i as reference and use the mixed-date argument
of SLOPES §3, which gives absolute continuity on mixed
dates **even without** the no-tie assumption. Thus whenever
$L_{i,t}=L_{j,t}$ they have equal next departure bits almost
surely. The ratio then stays one, and by induction and the
parity bijection $X_{i,t}=X_{j,t}$. But condition on the
original $A_t,B_t$ and split by the finitely many choices
of the parity prefixes of lengths $s_i,s_j$. On each choice
the equality is affine in the nonatomic fresh $U_t$, with
coefficients
$$
        2^{-s_i}3^{Q_{s_i}(Y_{i,t})} A_{i,t},\qquad
        2^{-s_j}3^{Q_{s_j}(Y_{j,t})} A_{j,t}.
$$
A positive probability requires equal coefficients there.
Their valuations give $s_i=s_j=s$, and their equality then
gives $A_{i,t+s}=A_{j,t+s}$, excluded by hypothesis.

Now apply the **fair** theorem of SLOPES to the X's with
reference a, and the extra tapes just specified. For a
singleton I just use the direct Haar assertion. We obtain
jointly independent fair parity tapes on I independent of
all the extra tapes. This also holds at the original dates:
translate any finite joint test forward by $\max_{i\in I}s_i$
and use stationarity. The original hypotheses still hold
on the family outside I. Induction on d proves the biased
theorem. We did not need the direction c to have every
coordinate nonzero.

## 4. Possible coincidences

Suppose only that each output slope is almost surely different
from the input slope one. In an ergodic experiment the outputs
can then be partitioned into exact duplicates, with the same
product conclusion on any list of representatives.

Indeed coincidence of both state and slope at a date persists
forward and is therefore invariant modulo null sets. For any
two outputs, equality of their states at a fixed date forces
equality of slopes almost surely on that event, by the nonatomic
input and its independence. Keep just one index per class of
permanent duplicates. The proof in §§1–3 works unchanged on
these representatives: its only use of separation **between
outputs** was to exclude the simultaneous coincidence of
their states and slopes at the end of §3. At that step
$X_{i,t}=X_{j,t}$ and $s_i=s_j$ already give equality of their
original states at the common shifted date. This suffices.
In particular the resulting independent tapes of distinct
representatives have zero probability of coincident states.
In a nonergodic experiment one can use this conclusion in
each ergodic component. This does not control the duration
of approximate coincidences in a prelimit experiment.

## 5. Finite verification

[Directions.lean](Directions.lean) imports Linear and checks
the finite comparison behind (3). The theorem compare uses
two bijections P,Q on a finite alphabet, with $P\circ R=Q$.
If the respective original laws are close to u and their
pushforwards close to v, the sum of the four unnormalized
total variation errors bounds the distance from u to its
translate by R. The theorem swap checks the conjugation
in §2 on nonnegative integral lifts, with slope difference
$2^rw$. The same identities on arbitrary finite binary
quotients follow by choosing nonnegative representatives big
enough in precision before division. The theorems odd_output
and reference check parity and cancellation of the translated
terms after shifting the clocks. These do not formalize the
entropy, stationarity or limiting arguments.
