# A linear deadline for merging exponentially many Collatz trajectories

**Proposed written theorem.** Use the shortcut T and the adjusted
count $h+p_t$ of [BLOCK](BLOCK.md). Fix an integer $H\ge1$ and
prescribe **any** $r\le H$ low bits of x. Start all the trajectories
$$
                   3^h x+c,\qquad 0\le h\le H,\quad |c|\le 2^H       \tag{1}
$$
with integer h and c. Let $P_n$ be the fraction of extensions
modulo $2^n$ for which the endpoints and adjusted counts all coincide
at time n. There is an absolute $K_0'$ such that
for any fixed $A>0$, with a suitable $C_A>0$, one has
$$
 \boxed{\qquad
          \exp(-C_A H^2/n)\le P_n\le \exp(-H^2/(2n))
          \qquad (K_0'H\le n\le A H^2).
       \qquad}                                                       \tag{2}
$$
This includes **every** prescription of the first r bits.
The upper bound works at every positive n. The range of the
lower bound matters because [BLOCK](BLOCK.md) gives a different
order for the small *failure* fraction at much later deadlines.

In particular a single binary class of depth $O(H)$ suffices,
uniformly in the prescribed bits. **Every positive integer lift**
large enough for the list to be positive works. This depth is
optimal in order. The initial adjusted counts of $x$ and $3^H x$
differ by H and can approach by at most one per step.

The mechanism is to read some bits to reduce the list using BLOCK,
then favor odd steps of a new trajectory whose adjusted count
starts below the list. At its first count tie with any member we
remove the bias until the two actual values agree. New ties during
this wait begin their own waits immediately. The bounds below
control both the time used by the waits and the number of changes
in each count gap. The argument is a finite count of classes,
using branch weights to prove a lower bound. It gives no control
of the common future once the trajectories agree.

## 1. Reducing the list and its spread

Take an internal time parameter $H\le S\le H^2$ and put
$B=H/\sqrt S\ge1$. We will obtain success at time at most $K S$
on at least $\exp(-K'B^2)$ of the extensions for absolute constants.
Constants can be increased to handle rounding, and we take H
sufficiently large for now.

Read $m=K_0H$ bits including the prescribed ones, all free bits
fair. Take the sufficiently large constant of BLOCK (5).
Then read $\lceil S\rceil$ more fair bits and put $b=m+\lceil S\rceil$.
Retain one copy of each distinct formula
$$
                          3^k2^{-b}x+d.
$$
With probability at least $1/2$ all of the following hold, with
absolute constants:
* the number of formulas is at most $C_1 B$,
* every k is at least H, and the spread of the k's is at most $C_2 H$,
* all $|d|\le H^{10}$.

The first assertion follows from BLOCK (3) or directly its proof
with $\lceil S\rceil$ fresh bits. The minimum assertion follows
already at m from the binomial law on the free bits for each
start and a union bound over $(H+1)(2^{H+1}+1)$ arms. Increase
$K_0$ as needed. The moment recurrence of BLOCK gives
$\mathbb E M_b=O(H+b)$ for the sum of the square roots, sufficient
for the third assertion.

For the spread, use the adjacent pairs of BLOCK at time m, with
initial gaps s and integer offsets D. Set
$J=1+s+\sqrt{|D|/3^s}$. For each such pair the signed difference
$G_u$ of counts after u fresh steps is a martingale with increments
bounded by one, frozen at zero upon merger. By BLOCK (6),
conditionally at m,
$$
    \mathbb E G_u^2\le s^2+\sum_{v<u}\Pr(\text{unmerged at }v)
                  \ll s^2+J\sqrt u .
$$
Thus $\mathbb E|G_u|\ll J$ for $u\ge1$. Indeed use Cauchy with
$\Pr(G_u\ne0)\ll\min(1,J/\sqrt u)$, using the trivial bound
on probability for the $s^2$ term. The spread is at most the sum
of absolute differences along this same original chain, whether
or not the order has since changed. The expected sum of J is
$O(H)$ by BLOCK. This proves the simultaneous assertions by
Markov's inequality with sufficiently large constants.

On each such prefix $x=a+2^b z$ choose an auxiliary formula with
count $k_*=\min k-H$,
$$
           Y=3^{k_*}z+\lfloor 3^{k_*}a/2^b\rfloor
                    =3^{k_*}2^{-b}x+d_*,\qquad |d_*|\le1 .
$$
Thus all initial gaps above this reference lie in $[H,(1+C_2)H]$.
This auxiliary formula has odd slope in z and is used only
to choose the remaining bits.
## 2. The choice of bits and the time to change a count gap

Use $N=\lceil K_1 S\rceil$ further bits. Choose each by specifying
the reference parity, which determines the next bit bijectively.
Normally give odd reference parity probability $1/2+\epsilon$,
where $\epsilon=H/(100 S)\le .01$. From the instant a member
first ties the reference count until it merges with it, require
fair bits, including during **any** overlap of these intervals.
Call these steps pauses. The rule uses only past information.

For one member let g be its count minus the reference count,
positive until its first tie. The next step is mixed if the two
parities differ. This is known before the draw since the unread
slopes are both odd. At a mixed step g moves down by one with
probability $1/2+\epsilon$ or $1/2$, according as we are running
normally or pausing. Otherwise g holds.

Write $v(j)=v_2(3^j-1)$ for $j\ge1$. At gap j the chance the next
l steps have equal parities on the two paths is at most
$$
                    .51^{\max(0,l-v(j))}.                         \tag{4}
$$
Indeed equality of the parity words is equivalent to agreement
of the two current values modulo $2^l$. Their difference has
slope of 2-order $v(j)$ in the unread integer. If $l>v(j)$ this
prescribes one class of the next $l-v(j)$ bits or is impossible.
Thus the time through the next mixed draw is bounded by
$W(j)=1+v(j)$ plus an excess with a uniform geometric tail,
conditionally on entry to j. The bit at that mixed draw is still
fresh. These facts allow the rule to be continued after the time
budget if necessary to analyze a waiting time.

## 3. Cost of all the pauses

For a single member the expected number of visits to j in the
walk of mixed steps before the first tie is at most $2j$. Indeed,
from j the first move goes down with probability at least half,
and from $j-1$ the probability of hitting zero before j is at least
$1/j$ by the supermartingale property or coupling to the fair
walk. Exit from this finite interval occurs almost surely, by
the uniform probability of j downward moves. Including holds,
the expected number of physical dates at gap j is
$O(j(1+v(j)))$ by (4).

Let $\tau$ be the first count tie, and consider the offset d of
either of the two formulas, in coordinates relative to the original
x with the current common denominator. If a is the next parity,
$d'=(3^a d+a)/2$, and conditionally
$$
 \mathbb E\sqrt{|d'|}
 \le \chi_0\sqrt{|d|}+1,\qquad
 \chi_0=.49\sqrt{1/2}+.51\sqrt{3/2}<1 .
$$
Fix $\chi_0<\rho<1$. Until the first tie the quantity
$V=\rho^g\sqrt{|d|}$ satisfies
$\mathbb E(V'\mid\text{past})\le(\chi_0/\rho)V+\rho^{g-1}$
since g decreases by at most one. Stop at $\tau$ or N.
The initial value is at most $\rho^H H^5$. Summing the
expected additive terms costs at most an absolute constant
by the preceding visit bound. Consequently
$$
                 \mathbb E[{\bf1}_{\tau\le N}\sqrt{|d_\tau|}]
                         \ll 1.                                   \tag{5}
$$
This argument accounts for the choice of the tie time.

At a tie the integer difference of the entries is the difference
of their offsets. All steps while this tie's merger is pending
are fair, even if the counts separate again. By BLOCK (6), the
expected waiting time truncated at N, given the tie prefix,
is at most $C(1+\sqrt{|d_\tau|}+\sqrt{|d_{*,\tau}|})\sqrt N$
by summing the tail. The reference offset at this tie is denoted
by $d_{*,\tau}$. Summing (5) over the list and bounding a union
of intervals by their sum gives
$$
              \mathbb E\,\#\{\text{paused steps}\}\ll B\sqrt N .
                                                                    \tag{6}
$$
This is at most $O(N/\sqrt{K_1})$ since $S\ge H$.
## 4. Reaching each first tie

Here is a uniform bound on the time lost to equal parities.
It is important that it works for every pattern of pauses.
Extend the process past N as needed. At the mixed-step clock
stop at zero. Define
$$
 w(j)=\max_{l\ge0}\sum_{i=j}^{j+l-1}(W(i)-8),\qquad
 L(j)=\sum_{i=1}^j w(i),\quad L(0)=0 .
$$
We have $w(j)=O(\log(2+j))$ and $L(j)=O(j)$.
Indeed $v(i)=1$ on odds and $2+v_2(i)$ on evens by factoring
$3^i-1$ successively. On any interval of length l,
$\sum v_2(i)\le l+\max v_2(i)$ by counting multiples of
successive powers of two. Thus a positive candidate for w
is bounded by $\max v_2(i)-4l$, which proves finiteness
and the logarithmic bound. For integer $z\ge1$ the number of $j\le J$
with $w(j)\ge z$ is at most
$$
         \sum_{l\ge1}l(J+l)2^{-z-4l}\ll J2^{-z},
$$
since a witnessing interval must contain a multiple of
$2^{z+4l}$. Summing gives the linear bound.

At gap j, the expected decrease in L at the next mixed move is
at least
$$
        (w(j)-w(j+1))/2\ \ge\ (W(j)-8)/2,
$$
because the downward probability is at least half and w is
nonnegative. This also holds conditionally before the wait.
Set $W(0)=0$ after stopping and pad with zeros. Through any
$M\le N$ mixed moves the steps of L are $O(\log(2+N))$, since
the initial gap is $O(H)$ and each move changes it by one.
Applying Azuma to the centered decreases and using $L\ge0$
shows that, except with probability
$\exp(-cM/\log^2(2+N))$,
$$
                       \sum W(g)\ll M+H .
$$
The sum of excess waits is $O(M)$ except with probability
$\exp(-cM)$ by iterating the conditional exponential moment
from (4). Thus for an absolute sufficiently small $\alpha>0$,
putting $M=\lfloor\alpha N\rfloor$ and taking $K_1$ large, by
$N/2$ draws the arm has tied or made M moves with these bounds
on the failure probability.
By (6), the event of at least $M/2$ paused steps has probability
at most $1/8$ for $K_1$ sufficiently large. Off that event and the clock-failure event, if
the arm still has positive gap after M mixed moves by $N/2$, its total
conditional downward drift on these moves was at least $\epsilon M$.
Here the conditional means are taken just before the fresh mixed
draws, with their pause status known. Their centered increments
are bounded martingale differences, also for the filtration of
successive completed moves by conditioning first just before each
draw. The initial gap is at most $\epsilon M/2$ for sufficiently
large $K_1$. Thus the probability of this joint event is at most
$$
                 \exp(-c\epsilon^2 M)\le\exp(-c'K_1 B^2)
$$
by Azuma, stopping at zero. A union bound over $C_1 B$ members
for this and the earlier clock failures costs at most $1/4$
for sufficiently large $K_1$ and H, uniformly in $B\ge1$.
The large-pause event is charged just once. Thus with probability
at least half all arms first tie by $N/2$ and none remain unmerged
at N. Indeed a tie still pending would force pauses throughout
the last half.

## 5. Counting the classes

Under fair bits the likelihood ratio of these choices has second
moment at most $(1+4\epsilon^2)^N$ by conditional multiplication,
even for the adaptive rule. Cauchy gives uniform mass at least
$\tfrac14\exp(-4\epsilon^2N)$ conditional on each good prefix.
Including the prefix probability proves the claimed
$\exp(-K'B^2)$ bound by $K S$ bits.

For $KH\le n\le K H^2$ use $S=n/K$ with ceilings absorbed in K.
For $K H^2<n\le A H^2$ use $S=H^2$ and increase the constant in
the exponent. Equality persists when more bits are read.
For the bounded range of smaller H the assertion follows after
increasing the time constant, using BLOCK.
## 6. Necessity

Even for the subfamily $x+c,\ 0\le c<2^H$, at date H select
one all-even and one all-odd prefix, as in BLOCK §4. Given the
first H bits, all later ones are fair in the uniform count. The
signed count difference starts at H and has mean-zero increments
of magnitude at most one. Agreement by n requires zero difference
at n. Thus for $n>H$ the fraction is at most
$\exp(-H^2/(2(n-H)))$ by Azuma, independently of the prescribed
bits. For $n\le H$ agreement of this subfamily is impossible.
This proves the uniform upper estimate.

## 7. Block capacity at fixed odd weight

Let $D_{\max}(k)$ be the maximal length of a consecutive block
merging at equal odd count k, optimizing the binary cylinder
and the horizon as in [287 §3](https://rstation.ai/problems/collatz/papers/287).
Then
$$
                        2^{c k}\le D_{\max}(k)\le 2^{k+1}-1
$$
for some absolute $c>0$ and all sufficiently large k.
The cited paper gives the upper bound and a lower bound
$\exp(c k^{1/8})$. For the new lower bound use (2) with
$H=\lfloor k/(2K_0')\rfloor$ and $n=\lceil K_0'H\rceil$.
Keep the consecutive starts with $h=0$ and $0\le c<2^H$.
Their common count $q\le n$ can be increased to exactly k by
appending $k-q$ odd steps. The common endpoint has odd stride
$3^q$ on the remaining lifts, so these steps are available on
a further binary cylinder. The total number of steps remains
$O(k)$. For the upper bound every $2^{k+1}$ consecutive starts
include a start with $k+1$ initial odd steps. A horizon shorter
than $k+1$ cannot merge such a block either, since it contains
both extreme prefix counts, or distinct initial values at time zero.
