# A fixed error fraction over the binary field

**PROPOSED, conditional on [Packets](PACKETS.md),
[Arcsine](../renewal/ARCSINE.md) and
[Square-root rotation](../renewal/SQRTROTATION.md).**
The binary rectangle of [Label rank](LABELRANK.md) loses a
factor depending on the rank in front of the errors. We remove
this loss for ordinary orbit labels. The idea is to lift XOR to
a **product** of signs and test it with the difference between
a sign and its own local mean, multiplied by that mean. Using a
local mean also covers two global label densities of exactly
one half.

Let f be a Boolean invariant label of natural mean $p\in(0,1)$.
Set $R=\log_2 X$ for integer X increasing to infinity. For
the binary tensor
$$
       f\big(X+[i+j+k]_X\big),\qquad i,j,k\in\mathbb Z/X\mathbb Z,
$$
where brackets denote the least nonnegative residue, there is
$\delta_f>0$ such that any binary slice fit with disagreement
fraction at most $\delta_f$ satisfies
$$
                        \boxed{\quad r\ge(1-o(1))\log_2 R.\quad}             \tag{1}
$$
Together with Label rank (2) this makes the modulus cost
$r\log m\ge(1-o(1))\log R$ valid for every $m\ge2$ at one fixed
small error fraction. The threshold may depend on the label.
This gives no construction of a low-cost fit.

## 1. The local test

On the cyclic group use $G(i)=1-2f(X+i)$, $H=\lfloor\sqrt X\rfloor$,
$M=E_H G$ the forward H-term average, and the real test
$$
             D=M(G-M).
$$
Use normalized Fourier coefficients with physical frequencies
as in Packets. We need
$$
 \begin{split}
       &\|D\|_\infty\le2,\qquad
           \max_\xi|\widehat D(\xi)|\ll_\epsilon R^{-1/2+\epsilon},
                                                                    \tag{2}\\
       &\liminf_{X\to\infty}\ \mathbb E_y M(y)^2(1-M(y)^2)>0 .   \tag{3}
 \end{split}
$$

For (2), for any $1\le J\le H$ we have
$$
      \|(E_J-E_{2J})D\|_1
               \ll_\epsilon R^{-1/2+\epsilon}+O(J/H).
$$
In fact $M(y+h)-M(y)=O(|h|/H)$ pointwise, so in forming both
averages freeze M at y and use the $L^1$ estimate of Packets §2
on G. As there, the absolute multiplier is bounded below on
$|\xi|\in[t,2t)$ if $J=\max(1,\lfloor1/(8t)\rfloor)$.
Thus (2) holds for $|\xi|\ge R/H$.
For the other frequencies set $J=\lfloor H/R^3\rfloor$. We
have $\|E_J G-M\|_1\ll_\epsilon R^{-1/2+\epsilon}$ by doubling
from J up to H, with a final comparable change of length.
Each change uses Packets (1) and the discrete version in its
§2. Absorb the factor $O(\log R)$ by starting with a smaller
epsilon. Hence D differs by this much in $L^1$ from
$M(G-E_JG)$. Move the average off G against $M(y)e(-y\xi)$.
Its change costs $O(J/H+J|\xi|)$, proving (2) also at zero and
all remaining frequencies.

For (3), let $m=1-2p$. The ordinary-window calculation of Arcsine
gives
$$
                 \mathbb E M^2\to m^2+(1-m^2)/2\ge1/2.           \tag{4}
$$
The cyclic end correction is $O(H/X)$. We show that for a fixed
$\eta>0$ we can make
$\limsup \Pr(|M|>1-\eta)<1/4$ by choosing $\eta$ small enough.

Here are the details. With $t\in[0,1)$ of density $(\log2)2^t$
use $y=\lfloor 2^{R+t}\rfloor-X$. Write $d=2-\log_2 3$ and
$$
 n=\left\lfloor\frac{R/2-R^{3/4}}d\right\rfloor,\qquad
 r=R-dn,\qquad
 Z_r(t)=1-2 f(\lfloor 2^{r+[t]_d}\rfloor).
$$
By [Arcsine §3 and the proof of (3)](../renewal/ARCSINE.md),
$$
       M(y)=\sum_{v\in\mathbb Z}\pi_n(2n+v) Z_r(t-v)+o_{L^1}(1),
                                                                    \tag{5}
$$
where $\pi_n$ is the sum law of n independent positive geometric
letters of probabilities $2^{-a}$. In that proof the width for
H consecutive integers differs from $2^{-R/2}$ in log coordinates
by a bounded factor, covered there by a finite relative mesh.
The same n is used throughout. For each large fixed K put
$L=\lceil K\sqrt R\rceil$ and
$Z^*(t)=(2L+1)^{-1}\sum_{|v|\le L} Z_r(t-v)$.
The squared circle norm of $Z^*-m$ is
$O(\log(2+K)/K)+o(1)$ by expanding into correlations and using
Square-root rotation (6). The density in t has bounded ratio
to normalized circle measure after periodization. Fix K so large
that the upper limiting probability of
$|Z^*|>(1+|m|)/2$ is less than $1/8$.

For $|v|\le L$ the central binomial estimate for the negative
binomial law gives $\pi_n(2n+v)\ge c_K/(2L+1)$ for fixed
$c_K>0$ and large R. If the average on the right of (5)
has absolute value above $1-2\eta$, use its sign to conclude
$|Z^*|\ge1-2\eta/c_K$. Choose $\eta$ so small that this
exceeds $(1+|m|)/2$. The $L^1$ error in (5) exceeds $\eta$
on a set of vanishing probability. This proves the claimed
tail estimate. On the complementary event use
$1-M^2\ge 1-(1-\eta)^2$ together with (4), proving (3).

## 2. Local means after a small partition

Take any interval I of H consecutive indices and any partition
of it into $a\le R^{1/3}$ nonempty cells C. Set
$$
 M_C(y)=\frac1{|C|}\sum_{k\in C}G(y+k),\qquad
               M_I(y)=\frac1H\sum_{k\in I}G(y+k).
$$
Uniformly in these choices, we claim
$$
       \sum_C\frac{|C|}H\|M_C-M_I\|_2^2=o(1).                   \tag{6}
$$
For $|\xi|<1/(HR)$ the difference of the two multipliers is
$O(1/R)$ by the length of I. At $|\xi|\ge1/(HR)$, any frequency
interval of length $1/H$ carries at most
$O_\epsilon(R^{-1/2+\epsilon})$ of the energy
$|\widehat G(\xi)|^2$ in this range. Indeed such an interval
meets $O(\log R)$ relevant dyadic bands and each is controlled
by Packets (3), again starting with a smaller epsilon.

For a cell C take its polynomial
$P_C(\xi)=\sum_{k\in C} e((k-\min I)\xi)$ using unwrapped indices
inside I. Partition the frequency circle into H equal intervals.
The sum of the squared suprema of $P_C$ over these intervals is
$O(H|C|)$. Indeed on each interval the squared supremum is at
most the mean square plus the integral of the absolute derivative
of $|P_C|^2$. Sum and use Cauchy–Schwarz,
$\|P_C\|_2^2=|C|$ and $\|P_C'\|_2\le2\pi H\sqrt{|C|}$ on the
continuous circle. Therefore the high-frequency contribution
from $P_C/|C|$ to the squared norm is at most
$O_\epsilon(R^{-1/2+\epsilon}H/|C|)$, with the same calculation
for I. Summing with the stated weights costs
$O_\epsilon(aR^{-1/2+\epsilon})=o(1)$, proving (6).

## 3. The binary lift

Assume along a sequence that $r\le(1-\gamma)\log_2 R$ for
fixed $\gamma>0$. Take k to be a leg with the fewest isolated
slices, so $2^{r_k}\le R^{1/3}$. Partition k into intervals of
length H, dropping the last incomplete one at cost $O(H/X)$,
then within each I partition by the k-coefficient list as in
Label rank. Take uniform k on the retained intervals and $k'$
uniform in its cell. Both marginals are uniform on the retained
indices. At $y=i+j$ consider the sign product
$$
                    G(y+k)G(y+k').
$$
Its expectation against $D(y+k)$ over uniform i,j and these k
pairs is
$$
               \mathbb E_y M(y)^2(1-M(y)^2)+o(1).              \tag{7}
$$
Indeed the conditional mean over $k'$ is $M_C(y)$. Replace it
by $M_I(y)$ by (6) and Cauchy–Schwarz. Replace this by $M(y+k)$
at cost $o(1)$ in mean, since the starting positions of the two
H-term averages differ by at most H. Apply Packets (1) with
that shift, including the negligible cyclic end error. Finally
$D G M=M^2-G M^3$. Its integral differs from
$\mathbb E(M^2-M^4)$ by $o(1)$, since one may replace G by
$E_HG$ in the integral against $M^3$ by transferring the shifts
to $M^3$ with the very same bound. This proves (7).

For each pair of indices add the two fitted matrices over
$\mathbb F_2$ and lift each entry b to $(-1)^b$. The k terms
cancel, so the lifted matrix has at most $2^{r-r_k}$ distinct
rows. It agrees with the sign product except possibly on the
two original error sets. It has normalized Frobenius norm one.
By the real projection bound (4) of Label rank, now for
$D(i+j+k)$, its absolute inner product with the test matrix is
at most
$$
            2^{(r-r_k)/2}\max_\xi|\widehat D(\xi)|
                         \ll_\epsilon R^{-\gamma/2+\epsilon}.
$$
Take $\epsilon<\gamma/2$. The errors cost at most
$8\delta/(1-H/X)$ in expectation since $|D|\le2$ and both
marginals are uniform on the retained set. Equations (3) and
(7) force $\delta$ bounded away from zero by a constant depending
only on f, independently of $\gamma$. Taking $\delta_f$ smaller
proves (1).

This lower bound tests the same data in every residue ring. A
positive fraction of errors is allowed even in the binary field.
Producing the opposite bound from global orbit invariance remains
open.
