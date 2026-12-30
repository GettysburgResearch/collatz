# Exact rank of the real affine sections from a pair comparison

**Explore · PROPOSED, SOURCE-QUALIFIED for the ordinary conclusion.**
Use the positive shortcut $T(2u)=u$, $T(2u+1)=3u+2$. Write $Q_t$ for
the number of odd departures before date t. Throughout, inputs
$x_i(n)=3^{a_i}n+b_i$ have $a_i\ge0$ integral and $b_i$ integral.
All the finite filters below have fixed addresses and fixed real
coefficients.

## 1. An elementary strict positivity statement

On a common uniform binary input X let
$$
 G_i(t)=a_i+Q_t(x_i(X)),\qquad
 H_{ij}=\lim_{t\to\infty}\mathbb E|G_i(t)-G_j(t)|.
$$
At each finite t only the low t bits of X are used, and these are
uniform on a full period. Assume the limits finite for the displayed
input list. Existence in the extended reals follows by conditional
Jensen, since all the differences are martingales. Each arm separately
has a fair next bit given the low t source bits. The arms are **not**
assumed independent.

For distinct inputs and any nonzero list c with $\sum_i c_i=0$,
$$
                  -\sum_{i,j}c_i c_j H_{ij}>0.                    \tag{1}
$$
Here is the proof. For deterministic integer grades g we have
$$
 -\sum_{i,j} c_i c_j |g_i-g_j|
    =2\sum_{r\in\mathbb Z}\left(\sum_{i:g_i>r}c_i\right)^2.
$$
This follows by writing distance as a sum of squared indicator
differences. Let $\delta$ be the least nonzero absolute subset sum
of the coefficients. Then
$$
 \left|\sum_i c_i g_i\right|
 \le \delta^{-1}\sum_{r\in\mathbb Z}\left(\sum_{i:g_i>r}c_i\right)^2.
$$
Indeed the signed sum before taking absolute values is the sum of the
threshold sums. If the left side of (1) were zero, the martingale
$W_t=\sum_i c_i G_i(t)$ would satisfy $\mathbb E|W_t|\to0$.
Conditional Jensen would give $W_t=0$ at every date, on every input
residue. Its increments would then give
$\sum_i c_i(-1)^{T^t(x_i(n))}=0$ identically, contrary to
[Parity](Parity.md). This proves (1).

Even the finite-date quadratic form on the right of the distance
identity, averaged over the tape, is strictly positive once t exceeds
the last date in [Parity §4](Parity.md#4-an-explicit-window-of-dates).
Indeed vanishing forces $W_t=0$, which forces all earlier increments
to vanish.

## 2. The ordinary input needed

Let f be a Boolean component label, so $f(Tx)=f(x)$ on all positive
integers. More generally one may allow a fixed finite set of exceptions.
Use the following **additional hypothesis** for every fixed finite
input list. The $H_{ij}$ are finite and there is a common number
$C>0$ with
$$
 \lim_{k\to\infty}\sqrt k\,
 \Pr_{2^k\le n<2^{k+1}}\left[f(x_i(n))\ne f(x_j(n))\right]
                              =C H_{ij}.                          \tag{2}
$$
All arguments are positive at sufficiently large k. The specific
source is [PR 251, LOCAL_LAW §§2,4,5][LL], including the unsigned
fixed-chart conclusion of §4 and its calibration in §5. It proposes
$C=4p(1-p)\sqrt{(1-\log_2(3)/2)/\pi}$ if f has natural density
$p\in(0,1)$. Its inputs include other unreviewed drafts.
For the label of reaching 1 under failure, positivity of both densities
requires an additional predecessor-density result as described in
[PR 251, OCTAVE][OC]. We treat (2) with $C>0$ as a hypothesis,
without certifying any of those inputs.

Under (2) the sequences $n\mapsto f(3^a n+b)$ for distinct $(a,b)$
are **linearly independent over the reals modulo eventual constants**.
In fact for every zero-sum c as above,
$$
 \lim_k\sqrt k\,\mathbb E_{2^k\le n<2^{k+1}}
     \left|\sum_i c_i f(x_i(n))\right|^2
                     =-\frac C2\sum_{i,j} c_i c_j H_{ij}>0.        \tag{3}
$$
Expand squared differences to obtain the equality. For a proposed
relation with any sum of coefficients and an eventual constant
on the right, subtract its translate $n\mapsto n+h$ with positive
integer h large enough that the two input lists are disjoint. This
gives a nonzero zero-sum filter, contradicting (3).

Thus the conclusion also holds modulo eventual periodic sequences.
Equivalently the generating functions of the sections at all
$a\ge0$, $0\le b<3^a$ are independent over $\mathbb R(z)$ modulo
rational functions. To see this, clear denominators in a rational
function relation, obtaining a polynomial on its right. Each shift
of the series changes b by a multiple of $3^a$ up to initial terms.
Distinct residue and shift pairs lead to distinct inputs.

## 3. The exact binary rank and a loss in its exponent

For $0\le c<2^t$ put $q=Q_t(c)$ and $b=T^t(c)$, including
$T(0)=0$. For any sufficiently large positive n,
$$
                f(2^t n+c)=f(3^q n+b).                            \tag{4}
$$
Every intermediate input grows with n, so finitely many exceptional
edges do not affect this identity of tails. It follows that under
(2) the real rank modulo eventual constants of the binary sections
at depth t equals
$$
              w_t=\#\{(Q_t(c),T^t c):0\le c<2^t\}.
$$
This works also for an arbitrary finite union of depths, by taking
the union of endpoint pairs. Every linear identity of tails is
generated by collisions of these pairs. The elementary upper bound
on rank using $w_t$ requires no hypothesis.

More precisely every endpoint is the **least nonnegative**
representative modulo $3^q$. Begin at $(q,b)=(0,0)$. Appending
one high input bit e changes the state before the next step to
$y=b+3^q e$, by (4) at the level of iterates. If $0\le b<3^q$
then $y<2\cdot3^q$. For even y we obtain $T y<3^q$. For odd y
we obtain $T y\le3^{q+1}-1$ and $T y\equiv2\bmod3$.
Once q is positive, every further even step preserves the unit
condition. Conversely for a given $q>0$, words of q odd steps
followed by h even steps give residues $-2^{-h}\bmod 3^q$.
The initial q odd steps start at $2^q-1$ in their own fundamental
interval and end at $3^q-1$. The h high bits can force the even
steps by the parity bijection. As h varies these residues give
every unit, since 2 has order $2\cdot3^{q-1}$ modulo $3^q$.
For example, this order follows from $v_3(4^{3^j}-1)=j+1$ by
induction using the binomial formula. Thus the union of all binary
sections consists of the original sequence and exactly the unit
trit sections, as tails, allowing coincidences if (2) is absent.

There is an exponential loss relative to $2^t$ already for $w_t$.
The odd count has multiplicities $\binom tq$ by the parity
bijection. Thus
$w_t\le1+\sum_{q=1}^t\min(\binom tq,2\cdot3^{q-1})$. Let
$H_2(u)=-u\log_2 u-(1-u)\log_2(1-u)$ with its continuous endpoint
values, and let $u_*\in(1/2,1)$ satisfy $H_2(u_*)=u_*\log_2 3$.
Using $3^q$ on the left of this crossing and the binomial bound on
the right gives $w_t\le(t+1)2^{t H_2(u_*)}$.

This addresses the temptation to use small binary section rank
alone as a source of algebraicity. Even with (2), which yields full
independence in the ternary sections, a substantial loss in the
binary count is forced by deterministic endpoint collisions.
The first missing step toward Collatz by this route would be a
nontrivial **extra** dependence for the arrival-at-1 label, beyond
those collisions. The lower bound applies equally to labels which
are invariant away from finitely many entries if (2) holds for them.
This is a serious obstacle to a proof using only a tail recurrence.

[LL]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md
[OC]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/OCTAVE.md
