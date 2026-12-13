# A short proof of the renewal estimate by geometric time intervals

**Proposed written lemma.** This gives a self-contained proof of
the white-point estimate used for [inverse excess](INVERSE_EXCESS.md).
The Fourier pairing, triangular geometry and renewal problem are
due to [Tao, §7, especially Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
The argument here gets arbitrary powers by proving just a qualitative
statement on a fixed fraction of the remaining time. After a long
stay in one triangle, the horizontal position at exit has binomial
fluctuations. A second long stay soon afterwards requires a triangle
with a corner in a short interval around that position. A packing
bound makes this unlikely even if a bounded number of shorter stays
intervene. The proof below includes the geometric and probabilistic
details and takes no Collatz estimates as inputs.

## 1. Fourier statement and random walk

Use independent gaps $G_i$ with
$\Pr(G_i=g)=2^{-g}$ for $g=1,2,\ldots$. Write
$$
 S_i=\sum_{h=1}^i G_h,\quad
 Z_i=\sum_{h=1}^i3^{h-1}2^{-S_h},\qquad e(v)=\exp(2\pi\mathrm i v).
$$
For $Q=3^n$, $[z]_Q$ denotes a residue of a dyadic rational,
using the inverse of two modulo Q.

**Claim.** For every $A>0$, uniformly over integers $\xi$ prime to
three and complex functions $|v|\le1$,
$$
      \left|\mathbb E\left[v(S_{n-1})e(\xi[Z_{n-1}]_Q/Q)\right]\right|
                         \ll_A n^{-A}.                            \tag{1}
$$

Put $N=\lfloor(n-1)/2\rfloor$, $B_i=G_{2i-1}+G_{2i}$ and
$Y_j=B_1+\cdots+B_j$ with $Y_0=0$. The $B_i$ are independent
with law $\Pr(B_i=b)=(b-1)2^{-b}$ for $b\ge2$ and mean 4.
Condition on all the $B_i$ and any unpaired final gap.
This fixes $S_{n-1}$ and leaves independent uniform splits of
the pairs. If $B_{j+1}=3$ the two splits change just one summand,
with difference $9^j 2^{-Y_j-2}$ up to sign. Thus their averaging
factor in absolute value is $|\cos(\pi\theta(j,Y_j))|$, where
$$
       \theta(j,l)=\frac{[\xi'2^{-l}]_{3^{n-2j}}}{3^{n-2j}},
              \qquad \xi'\equiv \xi/4\bmod 3^n
$$
uses the centered residue, for $0\le j<N$, $l\in\mathbb Z$.
Fix $\epsilon=2^{-12}$. A point $(j,l)$ is black if
$|\theta(j,l)|\le\epsilon$, white otherwise. Let W count the
indices j with $(j,Y_j)$ white and $B_{j+1}=3$. The left side
of (1) is at most $\mathbb E \exp(-a W)$ for
$a=-\log\cos(\pi\epsilon)>0$. We will bound this latter quantity.

## 2. A direct description of the triangles

For a black point let d be the nonzero centered numerator in
$\theta(j,l)$. Write $d=2^u b$ with b odd, and associate the label
$(b,L)$ to the point, where $L=l+u$. For any such label its set
of points is exactly the lattice region
$$
                j\ge j_0,\qquad D+\gamma j\le l\le L,
                \qquad \gamma=\log_2 9<4,                         \tag{2}
$$
restricted to the original strip $0\le j<N$. Indeed the condition
$b\equiv\xi'2^{-L}\bmod 3^{n-2j}$ first holds at some $j_0$ and
persists thereafter. The remaining condition
$|b|2^{L-l}\le \epsilon 3^{n-2j}$ gives the lower line in (2),
with $D=L+\log_2(|b|/\epsilon)-n\log_2 3$. Conversely these
conditions give the centered numerator $2^{L-l}b$.

The regions are disjoint as sets of lattice points. In fact two
black points with $|j-j'|\le1$ and $|l-l'|\le4$ have the same
label. Compare the two centered numerators after multiplying one
by $2^{|l-l'|}$ to clear the shift in l. They agree modulo
$3^{n-2\max(j,j')}$ and the sum of their absolute values is at
most $2\epsilon\cdot 9\cdot 2^4$ times this modulus, hence less
than it. Exact equality gives the same odd part and cap L.

At any black point the distance to the cap obeys
$$
                  0\le L-l\le\gamma(N-j)+O(1)                     \tag{3}
$$
by the bound on the numerator and $n-2N\le2$.

## 3. Reduction to a bounded number of stays

Start at an arbitrary index s with $m=N-s$ pairs remaining and
an arbitrary present ordinate $Y_s$. Consider the next
$M=\lfloor 19m/20\rfloor$ points, with indices
$s,\ldots,s+M-1$, testing each with its next increment.
We call this interval an epoch. A stay is a maximal consecutive
run in one black region within the epoch. We claim that for every
fixed integer C,
$$
  \sup\Pr(\text{fewer than C successful white tests in this epoch}
                       \mid Y_s)\ \longrightarrow 0                \tag{4}
$$
as $m\to\infty$. The supremum includes all admissible parameters,
starting points and characters. A successful test means a white
state and a next increment equal to three.

Here are two reductions. If there are J white states in the epoch
and W' successful tests, conditional probability of success at
each white state is $1/4$. Thus
$\mathbb E[(8/7)^J 2^{-W'}]\le1$ by successive conditioning.
In particular with $W'<C$ the probability that J exceeds a large
constant can be made arbitrarily small.

Among transitions within the epoch let E count exits from a black
region to any point outside that same region, including an immediate
entry to another black region. Given the past, the probability of
exit to a white point is at least half the probability of exit.
Indeed when leaving below the sloping side of (2) the increment is
at most three, so the new point is white by §2. When leaving above
the cap, put $d=L-Y_j\ge0$. Given $B_{j+1}>d$ the excess is at most
four with probability at least one half, since
$\Pr(B_{j+1}>d)=(d+1)2^{-d}$ for integer $d\ge0$. In this case
the new point is white by comparison with the black point $(j,L)$.
For $E_0$ the number of exits to white, successive conditioning
gives $\mathbb E[(4/3)^E 2^{-E_0}]\le1$. Since $E_0\le J$, if
J is bounded we may make the probability of a large E arbitrarily
small. There are at most $E+1$ stays.

Consequently it suffices to show that for any fixed $J_0,K\ge1$
the probability of at most $J_0$ white states and at most K stays
is $o(1)$, uniformly. In this event the first stay of length at
least $\eta m$, where $\eta=1/(100(K+1))$, starts at some t
with $t-s\le m/50$ for large m. Otherwise the shorter stays
and the white states cannot account for the initial segment.

## 4. Leaving a long stay

Treat each of the first K possible starts of a black stay. Its
date t is a stopping time, so conditional on the walk through t
the future increments have their original law. This uses just
independence at each possible value of t. We bound the probability
that this is the designated long stay and that all the other
restrictions hold. We may assume $t-s\le m/50$. If its label
has cap L, put $H=L-Y_t$. We may assume
$$
                         \eta m\le H\le\gamma m+O(1)                \tag{5}
$$
because increments are at least two and (3) holds. Let T be the
first positive r with $Y_{t+r}>L$, allowing further independent
increments if necessary. Its law is exactly
$$
              T\ \stackrel{\rm law}{=}\,
                  1+\left\lfloor\mathrm{Bin}(H,1/2)/2\right\rfloor .
$$
Indeed geometric gaps are the successive waiting times for
successes of fair bits, and a pair ends at every second success.
In particular, uniformly under (5),
$$
     \sup_r\Pr(T=r)\ll_\eta m^{-1/2},\qquad
     \Pr(|T-H/4|>\sqrt m\log m)=o(1).                              \tag{6}
$$
These follow from the central binomial coefficient estimate and
the variance bound. Before T a stay lasting at least $\eta m$
can end only by leaving below the sloping line. This has probability
$o(1)$ at those late dates because for some $c>0$
$$
    \Pr(Y_{t+r}-Y_t<\gamma r)\le e^{-cr}.
$$
Use a small negative exponential moment of $B_i-\gamma$, which
has positive mean, and sum for $r\ge\eta m$. Thus in the event
under consideration we may take the exit index as $t+T$.
Outside a further probability $o(1)$ all increments through the
epoch are $O(\log m)$ by their exponential tails.

Put $J_*=t+H/4$, $w=\sqrt m\log m$. For large m the horizontal
line of lattice points $(j,L)$ with $|j-J_*|\le2w$ is entirely in
the old region. Indeed $j\ge t$ and the lower line of that region
is at most
$$
                 Y_t+\gamma(H/4+2w)< L
$$
by (5) and $\gamma<4$. This interval lies in the epoch and the
exit leaves at least $m/10$ points to be accounted for, by
$t-s\le m/50$, (5) and (6).

## 5. Packing the next long stays

Number the subsequent stays by $i=1,\ldots,K$ for as many
as occur. Put $\delta_i=i/(4(K+1))$, including $\delta_0=0$.
Except with probability $o(1)$ there cannot be a first subsequent
stay of length at least $m^{\delta_i}$ at its own index i.
We verify this for each i, still conditional only on the walk
through t for the probability estimates.

If all preceding subsequent stays are shorter than their bounds
and there are at most $J_0$ white states, then the proposed stay
starts at $(j,l)$ with
$$
   0\le j-(t+T)\ll_{K,J_0} m^{\delta_{i-1}},\qquad
   0< l-L\le R,\qquad
   R=C_{K,J_0}m^{\delta_{i-1}}\log m ,
$$
using the increment bound with a sufficiently large fixed constant.
Write $j_0'$ for the left coordinate of its region in (2).
This region is distinct from the old one since $l>L$.
Its left coordinate satisfies
$$
                    j-O(R)\le j_0'\le j .
$$
Otherwise the point $(j-\lceil(l-L)/\gamma\rceil,L)$ would be
in both regions, using $|j-J_*|\le w+o(w)$ from (6).
In particular $|j_0'-J_*|\le2w$, and the lower line of the new
region at $j_0'$ is strictly above L and at most $L+R$.
Its cap is at least $L+m^{\delta_i}$ for large m because the
increments are at least two throughout the proposed stay.

Count the regions meeting just these last deterministic conditions
on $j_0'$, the lower line and the cap. Their left coordinates
are separated by more than $m^{\delta_i}/10$. Indeed at the later
left coordinate, if closer, both regions contain the integer
ordinate $L+\lceil m^{\delta_i}/2\rceil$ because $R=o(m^{\delta_i})$
and $\gamma<4$. This is impossible by disjointness. Hence the
number of candidate regions is $O(1+w/m^{\delta_i})$. Given the
walk through t this candidate list is fixed, and $t+T$ must be
within $O(R)$ of one of the listed left coordinates. By (6)
this costs at most
$$
          O_\eta\big((1+w/m^{\delta_i}) R/\sqrt m\big)=o(1).
$$
This argument is a bound on the intersection of events. It never
conditions the binomial variable on the duration of the old stay.

Sum over the bounded choices of i and of the designated start.
If every subsequent stay is below its bound, their total length
and the white states amount to $o(m)$, contradicting the remaining
$m/10$. This proves (4) by the reductions in §3.

## 6. Iteration

For fixed $a>0$ as in §1 and any $\delta>0$, (4) gives a uniform
conditional expectation of $\exp(-a W')$ at most $\delta$ in
every epoch with $m\ge m_\delta$. First choose C large and
then use (4). Starting with $m=N$, successive epochs leave
$\lceil m/20\rceil$ pairs. There are at least
$\log_{20}(N/m_\delta)$ such epochs before the remaining count
drops below $m_\delta$, for $m_\delta$ taken large. Discarding
the final pairs only increases the exponential majorant.
Iterated conditional expectation with $\delta=20^{-A}$ gives
(1), since $N$ is comparable to n for large n.
