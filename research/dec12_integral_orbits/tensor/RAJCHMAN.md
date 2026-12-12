# Decay on the profinite integers, relative to every zero entropy factor

**PROPOSED written corollary of [Endpoint](ENDPOINT.md).** Keep the
assumptions of its counting input. This result concerns *all* rational
frequencies as the reduced denominator tends to infinity. It gives
uniformity against marks chosen from the whole zero entropy part of a
limiting system. No assertion about a fixed denominator tending to
Haar measure is made.

Take $X\to\infty$, $N\ge X^\eta$ for fixed $\eta>0$ and integers
$Y_i=X b^{u_i}$ with $u_i\in[0,1)$, $0\le i<N$. Use either pair
$(b,\alpha)$ in [Endpoint](ENDPOINT.md), with
$$
       u_{i+1}=u_i+\alpha+\epsilon_i\pmod1,\qquad
                          \sum_{i<N-1}|\epsilon_i|\ll N/X .         \tag{1}
$$
For example, on successive odd states $2^{a_i}x_{i+1}=3x_i+1$
in $[s,2^d s)$ with d a fixed positive integer, use $X=2^{d-1}s$,
$b=2$, and $Y_i$ the unique dyadic lift of $x_i$ in $[X,2X)$.
On shortcut states of $T(2z)=z$, $T(2z+1)=3z+2$ in
$[s,3^d s)$ use ternary lifts and $b=3$.

Choose a uniform time origin, retaining the angles and all residues
of $Y_i$ at every fixed offset. One can include further marks in a
compact metric space. Pass to any weak limiting law $\mu$ on the
two-sided process, ignoring boundary offsets or using periodic
extension before passage to the limit. The law is stationary by
translation of the origin, and the angle marginal is uniform by
irrationality. Let $Y$ denote the profinite coordinate at zero.
For $a\in\mathbb Q/\mathbb Z$ let $\chi_a(Y)=e(aY)$ use the
residue at the reduced denominator.

Let $\mathcal Z$ be any zero entropy factor of the shift, for
instance the angle or the Pinsker factor. The factor may include
the invariant sigma-field. Then for **every** $F\in L^1(\mu)$,
$$
 \boxed{\qquad
     \left\|\mathbb E_\mu[F\chi_a(Y)\mid\mathcal Z]\right\|_1
                \longrightarrow0
       \qquad(\operatorname{den}(a)\to\infty).
       \qquad}                                                     \tag{2}
$$
Thus the joint law of the angle and the profinite integer is
Rajchman, meaning that its Fourier coefficients tend to zero
outside finite sets of characters. The same holds after any
integrable change of density. Indeed for unbounded denominators
use (2) with the angle factor. For each bounded denominator use
absolute continuity of the weighted angle marginal and the usual
Riemann–Lebesgue lemma as the angular frequency tends to infinity.

## 1. Transferring zero entropy marks

Here is a detail about empirical convergence used also in
[Corrections](CORRECTIONS.md). For any finite or countable list of
measurable observations of a limiting process with values in compact
metric spaces, one may augment the arrays along the same sequence
so that their joint local laws converge to the enlarged process.
For bounded real or complex observations, approximate each by bounded
continuous functions in probability under the limit, using regularity.
One may project approximants back to the closed interval or disc.
For a fixed approximation the joint convergence follows by continuity
at every fixed list of offsets. A diagonal choice gives the assertion,
since the error in probability of each approximation is the same at
every offset by stationarity. This argument suffices for the real,
complex and binary marks used here, using a compactification and
then truncation for unbounded real observations. For a general
compact metric target one can instead approximate by finite simple
functions whose level sets have null boundaries in the limit.
This follows by first covering the target by finitely many small
balls and then approximating the preimages using finite unions of
balls with null boundaries in the process space.

For a fixed finite-valued observation in a zero entropy factor, let
$H_N(k)$ be the Shannon entropy of the empirical k-word with periodic
extension. If the finite word frequencies converge, then
$$
                H_N(n)/n\longrightarrow0
              \qquad (n\to\infty,\ N\to\infty).                    \tag{3}
$$
Indeed $H_N(n)\le\lfloor n/k\rfloor H_N(k)+k\log d$ for an
alphabet of size d. Pass first to the limit for fixed k and then
send k to infinity. A law of entropy $o(n)$ is covered up to
probability $o(1)$ by $\exp(o(n))$ words. This follows by Markov
applied to the negative log probability of a sample. For a bounded
complex observation, make this argument at each fixed precision
by finite quantization with null boundaries. In particular these
marks satisfy the weight condition of Endpoint at logarithmic
lengths. When the limiting observation itself varies in a diagonal
argument, first choose it, then take N sufficiently large that the
word estimates at the first finitely many prescribed precisions
hold to any desired accuracy. No uniform convergence rate in the
observation is required.

## 2. Small frequencies, then arbitrary frequencies

First let $a_j\ne0$ be rationals tending to zero in their centered
representatives. We show
$$
            \sup_{|w|\le1,\ w\in\mathcal Z}
                \left|\int w\chi_{a_j}(Y)\,d\mu\right|\to0 .       \tag{4}
$$
Here $w\in\mathcal Z$ means measurability. If the claim fails,
take witnessing $w_j$ and then finite arrays approximating the
corresponding expectations and weight words as in §1. For each j,
$\chi_{a_j}$ is a continuous finite residue test. Make
$S_j=|a_j|X\to\infty$ by choosing X sufficiently large, with
$N\ge S_j^\eta$. We have $S_j N^{-1}\sum |\epsilon_i|\ll |a_j|$.
The finite phases are exactly $e(\pm S_j b^{u_i})$. Thus (2)
of Endpoint contradicts the lower bound. In choosing arrays one
may require the exceptional word proportions and normalized log
list sizes for precisions $1,1/2,\ldots,1/j$ to be below $1/j$,
using (3) at $n=\lfloor(\log S_j)/10\rfloor$.

For (2), by truncation and rescaling suppose $\|F\|_2\le1$.
If (2) fails, take a sequence of distinct $a_j$, converging in the
circle after passage to a subsequence, with witnesses $w_j$ of
modulus at most one in $\mathcal Z$. The functions
$v_j=w_j\chi_{a_j}(Y)$ may be oriented to have real inner
product at least a fixed $p>0$ with $\overline F$.
For distinct j,k sufficiently far out, (4) gives
$$
    |\langle v_j,v_k\rangle|
       =\left|\int w_j\overline{w_k}\chi_{a_j-a_k}(Y)\,d\mu\right|
                                                   \le p^2/2 .
$$
The squared norm of the sum of m such vectors lies between
$m^2p^2$ and $m+m(m-1)p^2/2$, impossible for arbitrarily large m.
This proves (2) by the dual characterization of the conditional
$L^1$ norm.

## 3. What this implies for blocks of digits

Let integers $m_j\to\infty$. In a fixed limiting system as above,
$Y\bmod m_j$ divided by $m_j$ tends to uniform measure on the
unit circle, jointly independent of any **fixed** observations.
Indeed each fixed nonzero Fourier harmonic has denominator tending
to infinity, so apply (2). One can use several such moduli provided
each nonzero fixed vector of harmonics gives a rational linear
combination of their reciprocals with denominator tending to infinity.
In particular a binary window and a ternary window at arbitrary
diverging positions have independent uniform limits, also against
any fixed finite mark. This statement uses the profinite law first,
and then the diverging positions.

The conclusion controls the $L^1$ norm of conditional expectations,
not almost sure convergence simultaneously along all sequences of
denominators. It does not require independence of adjacent high
positions of different observations when a fixed linear relation
among the frequencies persists. The fixed bottom grades and the
convergence question remain open.
