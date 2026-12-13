# Merging a positive fraction of many grade levels

**PROPOSED written result.** We extend
[PR 230, MEETING (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MEETING.md)
from $D\le c\sqrt{m\log m}$ to $D\le c m$. The new argument
biases the parity stream of a single input x to favor odd steps.
The grade on that input catches each higher grade with high
probability. At the first catch, the size of the residual translation
is tight uniformly in the initial separation. The proof uses
occupation counts before the catch. This avoids any independence
assumption on how the catch time samples the affine corrections.

Use $T(2v)=v$, $T(2v+1)=3v+2$ and let $q_j$ count odd departures
in j steps. The sample x is a uniform odd binary integer, equivalently
a uniform odd residue modulo $2^m$ in events at date m. For
$2\le u\le D$ take all
$$
       w=3^u x+c,\qquad
       c=6b+2,\quad 0\le b<3^{u-2}.
$$
They are odd and prime to three at odd ordinary lifts. An arm
has joined if $T^m w=T^m x$ and $u+q_m(w)=q_m(x)$.
This condition is well-defined on the indicated residue of x.
Indeed adding $2^m k$ to x preserves both words and on grade
equality translates both final states by $3^{q_m(x)}k$.
The score S is the sum over u of the fraction of arms joined
at level u.

**Theorem.** For some absolute positive constants, at large m,
$$
 \boxed{\displaystyle
      c_1 e^{-C_1D^2/m}\le
         \Pr\{S\ge(D-1)/2\}
      \le C_2 e^{-c_2D^2/m},
             \qquad 2\le D\le c_0m.}                              \tag{1}
$$
The estimates still apply if at each level we take any
probability distribution of even offsets in $[0,3^u]$ and use
the weighted fraction joined. In particular no summation of
individual failure probabilities over an exponential family is needed.

For the lower bound the only external analytic input needed is
eventual counted synchronization at each **fixed** translation.
We use it via
[PR 222, GROWING_BLOCKS (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md)
with the cited [Leen estimate](https://doi.org/10.5281/zenodo.23268751).
For each fixed integer h and Haar X, the states and counts
from X and $X+h$ agree by date K with probability tending to one
as $K\to\infty$. Negative h may also be handled by translating X.

## 1. A biased walk and its occupation times

After the first prescribed odd parity of x, sample its parities
independently with odd probability $p=1/2+\epsilon$,
$0<\epsilon\le 1/100$. The parity bijection defines this law
on binary integers. A prefix of j parities of x determines the
simultaneous prefixes from x and w. At the next date the two
parities either agree for both possible choices, or differ for both.
In fact the two affine slopes in the unread tail are odd integers.
At date j if
$$
                 g_j=u+q_j(w)-q_j(x)\ge0
$$
then $T^j w=3^{g_j}T^jx+h_j$ for an ordinary integer $h_j$
determined by the prefix. Write $\tau$ for the first zero of
the gap g. The first departures agree, so $g_1=u$.

Call a departure mixed if the two parities differ. Before $\tau$
the gap in mixed time is the nearest-neighbor walk with down
probability p and up probability $1-p$, killed at zero.
Indeed the decision to take a mixed step precedes the
new parity draw, and the sign is down exactly at an odd
draw from x. The wait through the next mixed step, starting
at a positive gap d after at least one departure, has conditional
mean at most
$$
             C(1+v(d)),\qquad v(d)=v_2(3^d-1).
$$
For the first r departures to agree, the two current states
must be congruent modulo $2^r$ by the same parity bijection.
Thus the current state from x is restricted to at most one
class modulo $2^{\max(0,r-v(d))}$, of conditional probability
at most $p^{\max(0,r-v(d))}$. This proves the mean bound
and excludes infinite waits. Also
$$
      \sum_{d=1}^b(1+v(d))\ll b,
$$
since v is one on odd d and $2+v_2(d)$ on even d, as follows
by factoring successive squares.

Put $\rho=(1-p)/p$.
The expected number of departures at d in mixed time is
$$
         G(u,d)=\frac{1-\rho^d}{2p-1}
                     \min(1,\rho^{\,d-u}).                       \tag{2}
$$
To see this, the chance of reaching d from below before
zero is $(\rho^{-u}-1)/(\rho^{-d}-1)$, by the two-boundary
walk formula. From above it is one by the negative drift.
Starting at d itself the probability of reaching zero before
the next return is $p(1-\rho)/(1-\rho^d)$, giving (2) by
the geometric mean. These formulas also follow directly by
solving the two-point difference equation.

Use (2) and the mean wait estimate for the physical time.
In particular, with absolute constants,
$$
 \begin{split}
     \mathbb E\tau&\ll
           1+\epsilon^{-1}(u+\epsilon^{-1}),\\
     \mathbb E\#\{0\le j<\tau: g_j\le r\}
           &\ll 1+r^2\qquad(r\ge1).                              \tag{3}
 \end{split}
$$
For the first inequality sum $(1+v(d))G(u,d)$ using
$G(u,d)\le(2\epsilon)^{-1}\rho^{\max(0,d-u)}$ and the prefix
bound for the sum of $1+v$ (or sum over successive blocks
of length $\lceil1/\epsilon\rceil$ above u). For the second
use $G(u,d)\le d/p$ and sum only through r. Include the
initial odd departure separately in both estimates.

## 2. Translation at the first zero

Write $L_{j,r}=3^{q_{j+r}(x)-q_j(x)}2^{-r}$ for the slope
on r departures of the anchor x after date j. We claim that
$$
             |h_\tau|\le 2\sum_{r=0}^{\tau} L_{\tau-r,r}.         \tag{4}
$$
Use ordinary lifts of the prefixes. At time $\tau$ the x
coefficient cancels in the difference of the two affine
formulas. The contribution from the initial offset c is
at most $L_{0,\tau}$ because $0\le c\le3^u$. Moreover for
each suffix of length r the **arm's** multiplier is
$L_{\tau-r,r}3^{-g_{\tau-r}}$, at most $L_{\tau-r,r}$.
Both accumulated additive corrections are sums of rewards
$1/2$ on odd departures, times the subsequent multipliers.
This proves (4).

Let $\mathcal F_j$ record the first j anchor parities.
Uniformly in j and r,
$$
    \mathbb E\big[\sqrt{L_{j,r}}\mid\mathcal F_j\big]
          \ll \lambda^r,\qquad
    \lambda=(.49+.51\sqrt3)/\sqrt2<1 ,
$$
allowing an absolute factor for the very first departure.
For $r\ge1$, if $\tau=j+r$ then $j<\tau$ and $g_j\le r$.
These latter two conditions are already $\mathcal F_j$-measurable.
Consequently
$$
  \mathbb E\big[1_{\tau\ge r}\sqrt{L_{\tau-r,r}}\big]
      \le \sum_{j\ge0}
           \mathbb E[1_{j<\tau,\ g_j\le r}\sqrt{L_{j,r}}]
      \ll (1+r^2)\lambda^r
$$
by (3). Summing, and using square-root subadditivity in (4),
proves
$$
                  \mathbb E\sqrt{|h_\tau|}\ll1 .                  \tag{5}
$$
In particular there is no loss here growing with m or D.

## 3. Joining and returning to the fair law

Choose a sufficiently large fixed H for the chance of
$|h_\tau|>H$ to be below $1/100$ by (5). For all integer
$|h|\le H$, choose one fixed K making the counted
synchronization failure at K under the fair law at most
$1/100$. After $\tau$, the next K anchor parities have the
fresh product law of parameter p. Coupling them to K fair
parities costs at most $K\epsilon$ by the union bound. The
merger test at the prescribed translation uses only those
K parities. This use of the fair estimate is conditional
on the stopped prefix, including its translation.

Take
$$
              \epsilon=A\max(D/m,1/\sqrt m)
$$
with A a sufficiently large absolute constant. By the first
bound of (3), for large m each arm has probability below
$1/100$ of $\tau>m/2$. Choose $c_0$ small and m sufficiently
large to have $\epsilon\le1/100$ and $K\epsilon\le1/100$,
and take $m\ge2K$. The chance of failure for any fixed arm
under this biased law is therefore at most $4/100$.
Markov's inequality on the average failed fraction gives
$\Pr_p(S\ge(D-1)/2)\ge .9$.

On the $m-1$ free parity draws, the second moment under
the fair law of this biased likelihood ratio is
$(1+4\epsilon^2)^{m-1}$. Cauchy–Schwarz now gives the
lower bound of (1). For the upper bound under the fair
law, any arm with $u\ge D/4$ that joins requires a
simple symmetric walk to move down by u at some time
through m. Complete its mixed steps with independent
fair steps after killing and apply the maximal binomial
tail bound. The probability is $\ll e^{-cD^2/m}$.
For large D the score event requires at least a constant
fraction of the total score from such levels. Markov's
inequality proves the upper bound, enlarging the constant
for bounded D.
