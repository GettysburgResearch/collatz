# The sharp upper constant and a counting law for displacements

**Proposed written theorem.** Let $T(2x)=x$, $T(2x+1)=3x+2$, and
let $Q_j(x)$ count odd departures in j steps. Use a Haar input x in
$\mathbb Z_2$, or equivalently a uniform residue modulo $2^j$ at
any finite date j. For an integer h put
$$
 D_j=Q_j(x+h)-Q_j(x),\qquad
 H(h)=\lim_{j\to\infty}\mathbb E|D_j|,\qquad
 \gamma=\log_2 3,\quad \mu=1-\gamma/2.
$$

Then as integer $m\to\infty$,
$$
 \boxed{\quad
 \sup_{1\le h\le2^m} H(h) \sim \sqrt{\frac{m}{\pi\mu}},\qquad
 \#\left\{1\le h\le 2^m:H(h)\le a\sqrt{\frac{m}{\pi\mu}}\right\}
                \le 2^{(a^2+o(1))m}\quad(0\le a<1).\quad}          \tag{1}
$$
Here a is fixed. In particular almost every displacement has the
sharp asymptotic, with an exponentially small exceptional fraction
at each fixed relative tolerance. If $2^k\mid h$ one has the
stronger uniform upper bound
$$
                    H(h)\le\sqrt{(m/\mu-k)/\pi}+o(\sqrt m)
                 \qquad(1\le h\le 2^m).                          \tag{2}
$$
So even a uniform asymptotic with this leading constant for all h
is false. We do not give a matching construction for each exponent
$a^2$, or prove the sharp order of the **minimum** on an octave.

Here are consequences for a binary label f invariant outside a
finite set and of density $p\in(0,1)$. Under the additional
[interface theorem](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
the limiting coefficients
$$
 C(h)=\lim_{X\to\infty}\sqrt{\log_2 X}\,
     \Pr_{X\le x<2X}(f(x+h)\ne f(x))
$$
are asymptotic to $4p(1-p)\sqrt m/\pi$ for typical $1\le h\le2^m$,
with the same exceptional exponent and the same normalized upper
envelope. Indeed that theorem gives $C(h)=4\sqrt{\mu/\pi}\,p(1-p)H(h)$.
The X-limit is taken first at every h. This applies to the proposed
law for true components, but finite defects in f are also allowed.
It gives no proof that a nonconstant everywhere invariant f exists
or that it is impossible.

[PR 230, CAPACITY](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CAPACITY.md)
gave a lower bound of the sharp **order** outside a set of small
exponent. Here the clock is followed all the way to $m/\mu$, and
we obtain the constant. Two ingredients are important.

* An occupation argument from [PR 212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
  works after deleting **all** dates with equal counts, including
  any number of distinct excursions. We give an expected collision
  bound in place of a simultaneous cap on directions.
* The deleted dates themselves save bits in the description of h.
  The expected fraction of such dates need not be large. A fixed
  probability of one slow realization per exceptional h suffices.

## 1. Martingales and the late tail

At date j condition on the j low digits of x. Each current arm
is an odd affine function of the unread Haar tail, with slope
three to the corresponding count. The next bit therefore flips
both parities. The indicator $M_j$ of distinct parities is already
known. On a mixed departure D moves by a fresh fair sign, otherwise
it stays put. Each separate arm sees independent fair parities.
Thus $|D_j|$ is a submartingale. Its drift is precisely
$1_{\{D_j=0\}}M_j$.

For a uniform integrability estimate at a **finite cutoff** we
use the scalar absorption estimate in
[PR 222, Mixed affine families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md),
with its cited Leen input. For the common slope at departure
zero it says that the first simultaneous equality of states and
counts has tail
$$
         \Pr(\text{no such equality by j})
                  \ll \sqrt{\log(2+|h|)/(1+j)}.                   \tag{3}
$$
After equality both states and counts stay equal. Thus
$\mathbb E D_j^2=\sum_{s<j}\mathbb E M_s\ll\sqrt{j\log(2+|h|)}$.
Cauchy on the event in (3) proves $H(h)\ll\sqrt{\log(2+|h|)}$
and finiteness. This also gives a bound on the expected number
of mixed departures from zero.

Let $N=\lceil m/\mu\rceil$ and let $\tau$ be the first date at
or after N with $D_\tau=0$. We claim, uniformly for $1\le h\le2^m$,
$$
             0\le H(h)-\mathbb E|D_N|\ll m^{1/4}.                \tag{4}
$$
At a tie the state gap $d_\tau$ is an ordinary integer fixed on
the prefix because the two slopes coincide. Stopping the absolute
difference at the earlier of $\tau$ and any deterministic later
date costs no expected drift. After the tie the remaining expected
increase up to that later date is bounded by $H(d_\tau)$ conditionally.
Here the first state is Haar conditional on the prefix. Taking the
limit, it suffices by Jensen to check
$\mathbb E\log_2(2+|d_\tau|)\ll\sqrt m$.

Write $E_j,E'_j$ for the two affine intercepts. For example
$E_{j+1}=(3^{b_j}E_j+b_j)/2$, $E_0=0$, where $b_j$ is the first
parity at j. Thus $\sup_j\mathbb E(\sqrt{E_j}+\sqrt{E'_j})\ll1$
by the geometric factor $(1+\sqrt3)/(2\sqrt2)<1$.
At the tie,
$$
          d_\tau=h3^{Q_\tau(x)}2^{-\tau}+E'_\tau-E_\tau .
$$
The two intercepts at j are bounded by $(1+j)^4 W$ simultaneously
with $\mathbb E\sqrt W\ll1$, by summing the square root estimates.
By (3), $\mathbb E\log(2+\tau)\ll\log(2+m)$, so these terms
cost at most $O(\log(2+m))$. The positive part of
$m+\gamma Q_N(x)-N$ has mean $O(\sqrt m)$ by the binomial
variance. The subsequent changes $\gamma b_j-1$ are independent
with negative mean, so their running maximum of partial sums has
finite mean by a geometric exponential moment. This proves (4).
The argument only uses bounded stopping on the gap martingale.

## 2. Only equal counts can slow the clock on a linear scale

Write $L=\sum_{j<N} M_j$ for the number of mixed departures,
$J=\{0\le j<N:D_j\ne0\}$ and $Z=N-|J|$. We prove
$$
                 2L=N-Z+o_{\Pr}(N)                              \tag{5}
$$
uniformly in h. The expected count of transitions across the boundary
of J is $O(\sqrt N)$, since each new excursion starts with a mixed
departure from zero. Thus we can ignore those departures in (5).
We need fair pair frequencies on J, even if it is highly fragmented.

**Direction collisions.** For $\ell\ge1$ the order of 3 modulo
$2^\ell$ is $P_\ell\asymp 2^\ell$, by repeated squaring. At a
nonzero gap d put $v(d)=v_2(3^{|d|}-1)\le2+v_2(|d|)$.
Conditionally at a date of gap d, the mean number of dates up to
and including the next mixed departure is at most $v(d)+2$.
Indeed r matching departures imply equality of the input state
residues modulo $2^r$ by the parity bijection. Their difference
as an affine function of the remaining digits has slope of
valuation $v(d)$, giving a probability at most
$\min(1,2^{v(d)-r})$.

At any date before N and with its history fixed, the conditional
expected count of subsequent dates of J in any one direction
$3^{D_j}\bmod 2^\ell$, up to date $N-1$, is at most
$$
 C\big((1+\ell)N2^{-\ell}+\sqrt N\log(2+N)\big).                  \tag{6}
$$
To see this, use the simple symmetric walk at mixed departures,
starting from the current d, completed with independent signs if
there are no more departures. Each nonzero visit pays the above
conditional mean waiting bound, with at most $N+1$ visits in
the walk to consider. This comparison can also be made by
stopping at the horizon and appending a fresh independent walk.
The decision to use a next actual sign is made before revealing
that sign, since $M_j$ is predictable. Dropping the truncation
only in the upper bound on the number of visits, the expected
contribution at step i is bounded by
$$
 \sum_{\substack{0<|b|\le2N\\ b\equiv a\bmod P_\ell}}
 \frac{C(1+v(b))}{\sqrt{i+1}}\exp(-c(b-d)^2/(i+1)).
$$
For nonzero residue a the weights are $O(1+\ell)$.
For the zero residue, the sum of the weights in an interval of
length R in this range is
$O((1+\ell)R/P_\ell+\log(2+N))$ for $\ell\le 2+\log_2(2N)$,
by counting multiples of successive powers of two. The same
interval bound holds for other residues and for larger $\ell$
by the trivial single-site bound where needed. Summing by
Gaussian annuli and then in i proves (6).

**Incidence and entropy.** For fixed K, at date $j\in J$ the two
state residues modulo $2^K$ have conditional law uniform on a
line of odd slope $3^{D_j}$. Let P be the sum of these line laws
divided by N, with total mass $b=|J|/N$. Its order-two collision
sum has bound
$$
 \limsup_{N\to\infty} \mathbb E\left[4^K\sum_z P(z)^2\right]
                       \ll(1+K)^2.                              \tag{7}
$$
Two line laws of slopes A and B have inner product times $4^K$
at most
$1+\sum_{\ell=1}^K2^\ell1_{A\equiv B\bmod 2^\ell}$, by solving
the intersection congruence. Sum over ordered dates with the
earlier date fixed first. Apply (6) to its known direction, then
divide by $N^2$. This gives (7), with the diagonal negligible at
fixed K.

Replace P by the empirical distribution of the actual K-bit
parity word pairs at these dates, permuting the residue alphabet
by the parity bijection. Each coordinate error tends to zero in
$L^2$ at fixed K. Indeed the centered observations at distance
at least K have zero covariance by conditioning on the later prefix,
and selection of the date is known at that prefix. Thus (7) holds
for the empirical distribution as well.

On $b\ge\eta>0$ normalize the empirical distribution by b. With
probability at least $1-O((1+K)^{-2})-o_N(1)$, or outside
$b\ge\eta$, its Shannon entropy in bits is at least
$2K-4\log_2(1+K)-2\log_2(1/\eta)$ by Markov and the order-two
entropy bound. Each of its K one-date marginals differs from the
first by $o_{\Pr}(1)$ for fixed K on this event, since translating
the date set by a bounded amount costs at most a bounded multiple
of one plus its transition count. By subadditivity of entropy the
first marginal tends to the uniform law on four pairs, first taking
N large, then K large at fixed $\eta$. On $b<\eta$ the possible
error in (5), divided by N, is $O(\eta)+o_{\Pr}(1)$. Letting
$\eta$ decrease proves (5).

## 3. Converting a deficit to a positive probability

Realize $D_N=S_L$ on the mixed walk S continued independently
after the horizon. This uses a stopped sequence of independent
signs. More explicitly one may use an independent tape for the
nonmixed dates, and take the signs at the mixed dates from S.
Revealing all of the first tape in advance makes L a bounded
stopping time for the second. At each date use the appropriate
fresh fair bit to reconstruct the source digit.

For any fixed $0\le b\le1$ put $l=\lfloor bN/2\rfloor$. Bounded
optional sampling for $|S|$ gives
$$
 \begin{aligned}
 \mathbb E|S_L|&\le \mathbb E|S_l|+
               \sqrt{N\Pr(L>l)},\\
 \mathbb E|S_L|&\ge \mathbb E|S_l|-
               \sqrt{N\Pr(L<l)} .
 \end{aligned}                                                    \tag{8}
$$
In the first line compare at $\min(L,l)$, in the second at
$\max(L,l)$, and use the second moment of the difference by
the stopped square martingale. The ordinary walk has
$\mathbb E|S_l|=\sqrt{bN/\pi}+o(\sqrt N)$ by the normal limit
and its second moment.

For $2^k\mid h$, the first k parities match. Thus (5) gives
$2L\le N-k+o_{\Pr}(N)$. Taking b just above any subsequential
limit of $1-k/N$ gives (2) by (4) and (8). When the limit
is 1 one can instead compare at $\lfloor(1+\epsilon)N/2\rfloor$
for fixed small $\epsilon$, since the same walk calculation
applies there.

Fix $0\le a<1$ and any $a^2<b<b'<1$. If
$H(h)\le a\sqrt{m/(\pi\mu)}$, (8) and monotonicity up to the
limiting expectation imply $\Pr(L<l)\gg_{a,b}1$. Thus by (5)
$$
            \Pr\{Z\ge(1-b')N\}\gg_{a,b,b'}1 .                     \tag{9}
$$
All little-oh bounds above are uniform in the indicated displacements.

## 4. Counting displacements that can wait

Work on the same probability space for all h by using one Haar x.
For each h separately discard events of probability $o(1)$, uniformly
in h, to impose the following conditions.

1. The number of changes of $1_J$ up to N is at most $N^{3/5}$,
   and all intercepts in §1 up to N are at most $N^6$.
2. Split $[0,N)$ into full blocks of $w=\lfloor N^{1/4}\rfloor$
   dates and a shorter remainder. Write $r_t=t-\gamma Q_t(x)$.
   For each full block $[t,t+w)$,
   $r_{t+w}-r_t=\mu w+O(w^{2/3})$.

The first conditions follow by the expectations in §§1–2 and a
union bound, the last by the binomial tail estimate with union
over the blocks. In particular at the grid positions $r_t$ increases
from zero and the final grid position is $m+o(m)$.

Retain the full blocks on which $D_{t+j}=0$ for every $0\le j\le w$,
discarding also any whose right grid height exceeds m. Under
the event in (9) the retained blocks have total length at least
$(1-b')N-o(N)$, since $wN^{3/5}=o(N)$. There are only $2^{o(m)}$
possible lists of these blocks.

Fix x and one list. For every displacement on that list the equality
of counts forces matching parities throughout each retained block.
Thus the actual state difference at its beginning is divisible
by $2^w$. With $A=3^{Q_t(x)}$, $B=2^{t+w}$ we get
$$
             A h+e=B k,\qquad k\in\mathbb Z,\qquad
                         |e|\le E=2^t N^6 .                       \tag{10}
$$
This uses equal grades already at t. It is valid for a Haar input
by taking finite ordinary lifts, since the common high coefficient
cancels. The error is the difference of the two intercepts
multiplied by $2^t$.

Use the dyadic box widths
$$
 U=2^{\lfloor r_{t+w}\rfloor},\qquad
 V=2^{\lceil r_t+8\log_2 N\rceil}.
$$
For large N one has $V<U$, $AU+2E\le B$ and $2E\le AV$.
In one half-open box of width U all admissible h have the same k
in (10), because the possible change on the left is strictly
less than B. Hence these h lie in an interval of diameter at
most V and occupy at most two dyadic boxes of width V.
The intervals of scales $[\log_2 V,\log_2 U]$ are disjoint over
the list. Start with the two width-$2^m$ boxes containing
$1,\ldots,2^m$, split freely on all unused scales, and pay
only a factor of two at every retained block. The resulting log
count at width one is at most
$$
 \begin{aligned}
  1+m-\sum_{\rm retained}(\log_2 U-\log_2 V-1)
        &\le m-\mu(1-b')N+o(m)\\
        &= b'm+o(m).
 \end{aligned}
$$
[DelaySpectrum.lean](DelaySpectrum.lean) proves (10) with the
actual integer error for ordinary inputs, the two-child bound
and the free refinement bound.

The count holds for each x, including the cost $2^{o(m)}$ of the
lists. Integrate in x. By (9) every exceptional h contributes
a positive probability bounded below independently of m. This
gives the exponent $b'$ and letting $b'\downarrow a^2$ proves
the counting claim of (1). Taking any fixed a less than one
also gives the lower bound on the supremum.

## 5. A sharp finite cutoff and an obstruction

At $N=\lceil m/\mu\rceil$ the estimate (4) reduces the asymptotic
problem to a single finite parity experiment of that length, with
an additive error $O(m^{1/4})$ in H. In particular along any sequence
of positive displacements $h\le2^m$,
$$
 H(h)=o(\sqrt m)
 \quad\Longleftrightarrow\quad
 \frac1N\sum_{t<N}\Pr\{Q_t(x+h)=Q_t(x)\}\longrightarrow1 .
$$
Indeed the left side is equivalent to $L/N\to0$ in probability.
For one direction use $\mathbb E D_N^2=\mathbb E L$ and
$\mathbb E D_N^4=O(N^2)$ by bounded martingale increments and
interpolation of moments, and for the other use Cauchy and (4).
Now use (5). Thus a failure of the sharp order on a sequence in
$[2^{m-1},2^m]$ requires coincidence of the counts at almost all
dates all the way to this cutoff. The count above permits subexponential
exceptional sets of this kind. Nor does the typical result control the
infinite continuation of a specified ordinary positive trajectory.
