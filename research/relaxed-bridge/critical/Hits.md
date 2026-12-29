# Probability and multiplicity for a nested-prefix hit

**Explore · PROPOSED, source-qualified.** In [Prefixes](Prefixes.md)
the Maxwell distribution samples a match, thereby weighting each
real number according to its multiplicity. The distinction from
sampling uniformly conditional on a hit matters for small
multiplicities. Here we remove that weighting. In addition to the
inputs there, we use [Ties (1)][ties] and the finite-arm argument
of [Collisions §3][col].

[ties]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
[col]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/COLLISIONS.md

## 1. Claim

For a **uniform** $u\in[0,1)$ let
$K_j=\#\{s\ge j:Q_s(\lfloor2^s u\rfloor)=j\}$.
Then, as $j\to\infty$,
$$
 \boxed{\begin{aligned}
    \Pr(K_j>0)&\sim\sqrt{2/(\pi j)},\\
    \Pr\{K_j/(2\sqrt{2j})>x\mid K_j>0\}
                            &\longrightarrow e^{-x^2}\quad(x\ge0).
 \end{aligned}}                                                   \tag{1}
$$
In particular the expected number of distinct positive values of
$Q_s(\lfloor2^s u\rfloor)$ through date $N$ is asymptotic to
$2\sqrt{N/\pi}$. The conclusion is about the prefixes of a random
real, with no assertion about a fixed positive trajectory.

The main point will be
$$
 \lim_{\epsilon\downarrow0}\limsup_{j\to\infty}
               \sqrt j\,\Pr(0<K_j\le\epsilon\sqrt j)=0.          \tag{2}
$$
The weighted limit alone would allow many single hits.

## 2. A common tape for the central range

By [Prefixes (4)](Prefixes.md) we need only count hits with
$|s-2j|\le L\sqrt j$ for any large fixed $L$. Extend this
range on both sides by $\sqrt j$, rounding outwards, with first
date $s_0$. For a small fixed $\delta>0$ set
$t=\lfloor\delta^2 j\rfloor$, $b=\lfloor j/2\rfloor$.
First send $j\to\infty$ at fixed $L,\delta$.

Reveal all binary digits of $u$ in the extended range strictly
after $s_0$. The first $s_0$ digits, interpreted as the integer
$X=\lfloor2^{s_0}u\rfloor$, are still uniform. Write
$x_s=\lfloor2^s u\rfloor=2^r X+a_r$ with $r=s-s_0$.
After the first $r$ steps from $x_s$ the state and grade are
$$
          3^{h_r}X+c_r,\quad h_r=Q_r(a_r),\quad c_r=T^r a_r .
$$
Now run these arms for $s_0$ common steps, reading the low
bits of $X$. Write $G_s(l)=Q_{r+l}(x_s)$ for their grades after
$l$ common steps. A class at that time consists of arms with
equal grade and state, an identity in the unread tape. This is
decidable from the bits already read, since the coefficient
of that tape is $3^{G_s(l)}$. Classes can merge but never split.
Write $N_l$ for the number of classes across the extended range.
At $b$ we still have $s_0-b\asymp j$ fresh bits. The conditional
probability of final grade $j$ for any specified surviving class
is thus $O(j^{-1/2})$.

Two adjacent dates $s,s+1$ belong to different classes at $l$
with probability $O((1+l+r)^{-1/2})$. Indeed use the comparison
of Prefixes §2 after $l+r$ steps rather than $s$, averaging here
over the digits initially revealed as well.

Hence $\mathbb E N_t\ll_L1/\delta$. Also put
$$
                B=\max_s |G_s(t)-(t+r)/2|/\sqrt t .
$$
We claim for $z\ge C$ that
$$
                 \Pr(B>z)\ll_L \delta^{-1} e^{-c z^2}.           \tag{3}
$$
Partition the extended range into blocks of $\lceil\sqrt t\rceil$
dates. Within a block the center varies by at most $\sqrt t$
for large $j$. A large deviation must occur, up to this loss,
at the initial date of a block or at the right member of an
adjacent pair in different classes. At block starts use the
binomial tail since $t\le t+r\le2t$. On adjacent pairs the
probability of both nonmeeting and the indicated deviation
is $O(e^{-c z^2}/\sqrt t)$. To see this use the dyadic split in
Prefixes §2 on the entire $t+r$ steps. For a large deviation
in any one block, pay for nonmeeting before that block times
the conditional binomial tail on it. No final atom is needed.
The case of a new zero bit is already merged. Summing gives
(3). In particular $\mathbb E B^2\ll_L 1+\log(1/\delta)$.

## 3. Controlling the surviving classes at a later cut

At time $t$ the arms are still affine functions of a common
fresh tape. Except on an event of probability smaller than
any inverse power of $j$, any two ordered by current grade have
the form $Y,3^hY+D$ with
$$
                     \log(2+|D|)=O_L(j^{2/3}).                    \tag{4}
$$
Here and below the event is determined by time $t$. Indeed,
write $X=X_0+2^t U$. The contribution to the constant term
from $X_0$ is $3^{G_s(t)}X_0/2^t$ and cancels exactly in $D$.
The remaining terms are
$3^{Q} c_r/2^t$ and the new affine intercept, with $Q=G_s(t)-h_r$.

Conditionally on the initially revealed digits, $Q$ is binomial,
$\log(2+|c_r|)=O_L(\sqrt j)$, and the intercept has bounded square
root moment by the fair affine recursion. Outside the stated
exception all $Q$ differ from $t/2$ by at most $j^{2/3}$ and
all intercepts are at most $\exp(j^{2/3})$. All grade gaps are
then $O_L(j^{2/3})$ as well, proving (4).

Arrange the $N_t$ classes in increasing grade, breaking ties
arbitrarily. The number of classes at $b$ is at most one plus
the number of adjacent failures to fuse in this list. Use the
conditional [Ties (1)][ties] estimate on each such pair, summing
the grade gaps by telescoping. On (4),
$$
       \mathbb E[N_b\mid\text{data through }t]
             \ll_L 1+\delta B+j^{-1/6}N_t .                       \tag{5}
$$
The total contribution off (4) even with $O_L(\sqrt j)$ classes
is negligible. Take $z=C_0\sqrt{\log(1/\delta)}$ for a sufficiently
large absolute $C_0$. By (3), (5) and Cauchy–Schwarz, the expected
number of classes at $b$ on the event $B>z$ is $o_{L,\delta}(1)$
in the sense of first taking limsup in $j$ then letting $\delta$
decrease to zero. This step avoids conditioning the remaining
tapes on any future event.

## 4. A fixed grid represents the central classes

Mark a grid in the extended range of spacing
$\lceil\delta\sqrt j\rceil$ starting at $s_0$. There are
$O_L(1/\delta)$ grid dates. When $B\le z$, each arm from the
original central range has two grid arms bracketing its **grade**
at $t$ and within $O((1+z)\delta\sqrt j)$ in grade of each
other. Indeed move left and right by between
$(5z+4)\delta\sqrt j$ and $(5z+7)\delta\sqrt j$ dates to grid

points, possible for small enough $\delta$ since the padding is
$\sqrt j$. The deterministic centers change by half the number
of dates, dominating both deviations.

We spell out the three-arm bound used conditionally from time
$t$ to $b$. Let $d_1,d_2$ be the two adjacent grade gaps at $t$,
and $x_i=d_i/\sqrt{b-t}$. With (4) and bounded $x_i$, the
conditional probability that the middle arm remains distinct
from **both** outside classes at $b$ is
$$
   1-H(x_1)-H(x_2)+H(x_1+x_2)+o(1)
      \ll (x_1+x_2)^3+o(1),\quad H(x)=\operatorname{erfc}(x).     \tag{6}
$$
Use inclusion-exclusion on the two pair mergers. Each pair
uses [Maxwell (4)](Maxwell.md), with $H(0)=1$ also supplied
by Ties. The three-way merger probability is given by the
outside pair, up to $o(1)$, by [Collisions (5)][col]. Here is
the extension to the offsets (4). A grade tie of the outside
pair by $(1-\eta)(b-t)$ further dates implies a grade tie of
the middle arm with one outside arm by then, since differences
change by at most one. At each first tie the integer shift has
log size $o(j)$ in probability by the square root moment at
a grade tie in Ties. Stop each pair at its own first tie.
The fresh-tape meeting bound gives failure of actual merger
within the remaining $\eta(b-t)$ steps with probability $o(1)$
on these early ties, using a union bound over pairs. This
argument does not condition on the outside pair's future.
Finally send $\eta$ to zero in the outside-pair grade hitting
law of Ties. The estimates are uniform for the indicated
gaps and offsets by taking subsequences. The cubic bound follows
by cancellation of the constant and linear terms in the Taylor
series and the zero second derivative at zero.

Apply (6) to a representative of each class at $t$ with a
central date, using its two chosen grid arms. Since
$\mathbb E N_t\ll_L 1/\delta$, the expected number of classes
at $b$ containing a central date but **no grid date** is at most
$$
             O_L(\delta^2(1+z)^3)+o_{L,\delta}(1) .
$$
This includes the error estimate (5) on the exceptional event.
Thus the limsup tends to zero with $\delta$.

For fixed $\delta$ a grid class at $b$ containing fewer than
$\epsilon\sqrt j$ dates must differ across some adjacent pair
within $2\epsilon\sqrt j+2$ positions of its grid date, using
the side away from the nearest endpoint. The adjacent estimate
at $l=b$ bounds the expected number of such classes by
$O_L((\epsilon+j^{-1/2})/\delta)$. Consequently the expected
number of classes containing a central date but at most
$\epsilon\sqrt j$ dates in all tends to zero, taking $j$
to infinity then $\epsilon$ to zero and finally $\delta$ to
zero, with an immaterial rounding increase in $\epsilon$.
Each such class has conditional probability $O(1/\sqrt j)$
of final grade $j$. A larger class reaching that grade already
forces more than $\epsilon\sqrt j$ hits. Sending $L$ to infinity
using Prefixes (4) proves (2).

## 5. Undoing the weighting

Write $Y_j=K_j/(2\sqrt{2j})$. For any bounded continuous $f$
vanishing near zero, [Prefixes (2)](Prefixes.md) gives
$$
         \sqrt{2j}\,\mathbb E f(Y_j)
                     \longrightarrow \mathbb E[f(M)/M].
$$
By (2) this extends to the indicator of the positive half-line,
and also to indicators $(x,\infty)$ with $x>0$ by continuity
of the Maxwell law. Now
$\mathbb E[{\bf1}_{M>x}/M]=2e^{-x^2}/\sqrt\pi$. This proves (1).

Finally, sum (1) for $1\le j\le N/2$. At distance more than
$N^{2/3}$ from this boundary, the probability cost of any
misclassification from stopping at date $N$ is exponentially
small in a power of $N$, by the binomial tails summed over dates
on the incorrect side. The intervening band contributes
$O(N^{2/3}/\sqrt N)=o(\sqrt N)$ by (1). This proves the claimed
expected number of distinct positive values.
