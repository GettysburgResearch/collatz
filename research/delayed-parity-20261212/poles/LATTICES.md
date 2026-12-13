# Recovering cycle slopes from a single meromorphic function

**PROPOSED written results.** Use [TRACE](TRACE.md), including
all of its inputs. The weights here are $b_y=a_y=\log(1+1/(3y))$.
Write $a=\log(4/3)$, $\nu=a/2$ and $t_k(x)=\sum_{j<k}a_{S^j x}$,
where $S$ advances the positive shortcut map to the next odd state.
The additional input used to count poles is nullity of the
closed correction set at each periodic odd target, for example
[PR 234, CONTENT (1)][C]. For the qualitative detection claim
alone, the singularity argument of [TARGET §2](../trace/TARGET.md)
suffices with its stated inputs.

## 1. A sharp window test

Form the finite sum
$$
 W_k=\frac1a
      \sum_{\substack{1\le x\le2^{20k},\ x\text{ odd}\\
                  \sqrt k<t_k(x)\le\sqrt k+a}}
                      \frac{a_{S^k x}}x .
$$
Then
$$
 \boxed{\begin{aligned}
    &W_k\to\nu &&\text{if all positive inputs reach one},\\
    &\liminf W_k<\nu &&\text{if any positive input fails}.
 \end{aligned}}                                                   \tag{1}
$$
More precisely the sequence has a limit exactly when there are
no additional positive cycles. The mean in the correction
variable is $\nu(1-d_\infty)$. An escape decreases that mean.
Each extra cycle slope creates persistent oscillations, even
if escapes coexist with cycles. Unlike the kernel in TRACE (1),
this window retains those oscillations. Its needed lower bound
on **all** sufficiently large k remains open.

The test is finite even at its interval boundaries. For example
one has $t_k=\log(2^{s_k}S^k x/(3^k x))$, with $s_k$ the number
of shortcut steps to advance k odd steps. The endpoint
comparisons are strict for positive k since $\exp(\sqrt k)$
is transcendental by Lindemann's theorem.

## 2. The two descriptions

On $\operatorname{Re}z>0$, let
$$
                  F(z)=\int_0^\infty e^{-zt}\,dM(t).
$$
By the fixed-window convergence and common local bound in
TRACE §4, this is also the limit of the transform of $M_k$.
Thus, with the independent gaps and ternary grid of TRACE (2),
$$
 F(z)=\lim_k 3^k\mathbb E
       \sum_{\substack{y>0\ {\rm odd}\\y\equiv Z_k\ (3^k)}}
                   \frac{a_y}{y}\left(1-\frac{R_k}{y}\right)^{z-1}.
                                                                    \tag{2}
$$
There are no unknown basin parameters in these finite-depth
expressions. The tail truncations in TRACE §2 may be used here.

On the other hand, putting $L_y(z)=\int e^{-zt}d\lambda_y(t)$,
the first-visit decomposition of the same measure gives
$$
     F(z)=\sum_{y\text{ odd, nonperiodic}}a_y L_y(z)
          +\sum_C
             \frac{\sum_{y\in P_C} a_y L_y(z)}
                       {1-\exp(-\sigma_C z)}.                   \tag{3}
$$
This sums all odd addresses in the individual transforms
[of the preceding pass, §4](../trace/README.md) at $s=1-z$.
The convergences in TRACE justify both expressions.
In particular $|L_y(z)|\le \nu d_y e^{1000|\operatorname{Re}z|}$
and $\sum_y a_y d_y<\infty$.

Equation (3) continues meromorphically to the plane with at
most simple poles. The possible locations are
$2\pi i k/\sigma_C$, $k\in\mathbb Z$. Indeed
$\sum_C\sigma_C<1000$, so only finitely many cycles
contribute candidates at nonzero heights on any compact set.
After multiplication by z the remaining series converges
normally there, using $|z/(1-e^{-\sigma z})|\le2/\sigma$
for small enough $\sigma$ and $\sum_C d_C\le1$.
At zero we obtain the exact residue
$$
                \operatorname{Res}_{z=0}F(z)
                              =\nu(1-d_\infty).                  \tag{4}
$$
The total number of **positive** pole heights at most T is
at most $T\sum_C\sigma_C/(2\pi)$, even with multiplicity
of the candidate lattices, by the integer-part bound.

## 3. No slope can be invisible

For each cycle write its slope as the rational
$R=n_C/p_C=P/Q$ in lowest terms. Here $n_C$ is the shortcut
period and $p_C$ the odd count. Then
$\sigma_C=m_C\delta_R$, where $m_C$ is a positive integer
and $\delta_R=P\log 2-Q\log 3>0$. There are finitely many
cycles of each such slope by the sum bound on $\sigma_C$.
Moreover nonzero frequencies from different slopes never
coincide. An equality $k/\sigma_C=l/\sigma_{C'}$ at
nonzero k,l forces equality of the slopes by rational
independence of $\log2,\log3$.

Fix a slope that occurs. The corresponding part $\Lambda_R$
of TRACE (7) is periodic of period
$D=\delta_R\operatorname{lcm}_{C:\,n_C/p_C=R} m_C$.
Its restriction to a period defines a positive measure
on that circle, of mean density
$\nu\sum_{C:\,n_C/p_C=R}d_C>0$. At each nonzero integer k
we have
$$
 \frac1D\int_{[0,D)} e^{-2\pi i k t/D}\,d\Lambda_R(t)
                       =\operatorname{Res}_{z=2\pi i k/D}F(z) .   \tag{5}
$$
A regular point is assigned residue zero. To see (5), a
summand of period $\sigma_C$ contributes zero unless
$D/\sigma_C$ divides k, by summing a geometric progression.
Otherwise it contributes
$\sum_{y\in P_C}a_y L_y(2\pi i k/D)/\sigma_C$, exactly the
residue in (3). The other slopes have no candidate pole there.

Each $\lambda_y$ is singular. One way to see this is [TARGET
§2](../trace/TARGET.md) at a periodic odd target y, which
must be prime to three. The natural limiting law there agrees
up to normalization and the change $V\mapsto-\log V$ with
$\lambda_y$ by partial summation against continuous tests and
[FIRST (2)](../trace/FIRST.md). A finite sum of translates
on the circle is still singular. Thus $\Lambda_R$ cannot
be a trigonometric polynomial density. Fourier uniqueness
gives infinitely many genuine poles in (5).

Consequently the set of nonzero pole heights of F determines
**exactly** the set of slopes of positive cycles. Given such
a height u, write $2\pi/u$ as a rational combination
$A\log 2-B\log 3$. Existence follows from (3), uniqueness
from independence, and $A/B$ is the slope. Slope 2 occurs
only for the standard cycle, since otherwise every odd
departure is at least three and
$\sigma_C/p_C\le\log(10/9)<\log(4/3)$. In particular
$$
 \begin{split}
 &\text{all positive starts reach one}\\
 &\qquad\Longleftrightarrow\quad
       \operatorname{Res}_0 F=\nu\quad\text{and all other poles lie on }
                              (2\pi i/a)\mathbb Z.
 \end{split}                                                       \tag{6}
$$

## 4. Positive lower density of genuine harmonics

Use here the additional research input [CONTENT (1)][C].
For each periodic odd y it makes the closure of the
first-visit log corrections Lebesgue null. The translation
and constant scaling from that paper's coordinate to
$t=-\log V$ preserve this property. The measure
$\Lambda_R$ on a period is now carried by a compact null
set, being assembled from finitely many translates of finitely
many such measures. The same is true after projection to a
circle of period $D/q$ for any fixed integer $q\ge1$.

Among the harmonics $k=qj$, $j=1,2,\ldots$, the nonzero
residues in (5) have **positive lower density** in j.
Indeed normalize that projected measure to a probability
on the unit circle. Cut at an open gap in its compact
support and rotate to put the support in
$[-(1-\eta)/2,(1-\eta)/2]$ for some $\eta>0$. The Fourier
transform f of this lift has $f(0)=1$ and
$|f(z)|\le\exp(\pi(1-\eta)|\operatorname{Im} z|)$.
Its integer samples up to phases and a nonzero normalization
are exactly (5) at $qj$. Jensen's formula, using both
signs of each vanishing integer sample, gives
$$
       \sum_{1\le j<T,\ f(j)=0}\log(T/j)\le(1-\eta)T .
$$
One may take a limit of radii avoiding boundary zeros.
The sum over all j is $T+O(\log T)$ by Stirling.
For m nonzero samples the largest possible complementary
sum is at most $m\log(eT/m)$ by the factorial bound.
Thus $m\ge c_\eta T$ for large T. No lower bound on each
individual residue follows from mere nonvanishing.

## 5. From the residues to the finite sum

Define
$$
                  w(t)=a^{-1}\Lambda((t,t+a]).
$$
By (7) of TRACE this is a uniform limit of continuous
periodic sums, since $\lambda_y$ has no atoms and the
tails have uniformly small mass on intervals of length a.
It is uniformly continuous and almost periodic. Its mean is
$\nu(1-d_\infty)$ by averaging each summand. For a nonzero
frequency u the mean Fourier coefficient is
$$
                 \frac{e^{iua}-1}{iua}
                       \operatorname{Res}_{z=iu}F(z),
$$
as follows by integrating the translated interval against
one periodic measure at a time. Thus all standard harmonics
vanish. Each other slope present gives a nonzero harmonic by
§3, since a standard harmonic cannot coincide with one of
its lattice frequencies. Hence w is constant exactly when
there are no extra cycles.

By TRACE §§2,4, $W_k=w(\sqrt k)+o(1)$. The limit inferior
and limit superior are the infimum and supremum of w over
the line. To check this, finite sums of continuous periodic
functions have arbitrarily accurate uniform returns with
bounded gaps, by compactness of the closure of the real
translation orbit on their finite product of circles. For
example cover that closure by finitely many translates by
orbit points of a small neighborhood of the identity and
subtract one of those translation times. Uniform limits
retain this return property. Since the mesh of $\sqrt k$
tends to zero, every value of w is approached. A nonconstant
w has infimum strictly less than its mean, since intervals
on which it exceeds its infimum by a fixed amount repeat
with bounded gaps. This proves (1).

[C]: https://github.com/GettysburgResearch/collatz/blob/5d9522ba4b2f602a228cb3560ee9b20d4cf57dff/research/integer-fibres-20261212/spectrum/CONTENT.md
