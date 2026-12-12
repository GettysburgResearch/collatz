# Independent fluctuations for almost all smooth displacements by exponent

**Proposed written theorem with named inputs.** Put
$\gamma=\log_2 3$, $\mu=1-\gamma/2$. Use the shortcut Collatz map T,
a single Haar binary input x, the number $Q_t$ of odd departures through
t steps and
$$
       H(h)=\lim_{t\to\infty}\mathbb E|Q_t(x+h)-Q_t(x)|
$$
as in [SPECTRUM](SPECTRUM.md).

Fix any sequence of positive integer multipliers $g=g(M)$ with
$\log g=o(M)$. For all but $o(M)$ integers $M\le j\le 2M$,
**simultaneously for every** $a,b\ge0$ integral with $a+2b=j$, put
$$
           h=g2^a3^b,\qquad n_j=\left\lfloor\frac{\gamma j}{2\mu}\right\rfloor.
$$
Then
$$
              \boxed{\quad H(h)=(1+o(1))\sqrt{n_j/\pi}.\quad}        \tag{1}
$$
The first a steps match exactly. Over the next $n_j$ steps the
two odd-count processes have **independent Brownian limits**. Precisely,
interpolate linearly on $[0,1]$ from the values at $u=l/n_j$,
$$
       \frac{2}{\sqrt{n_j}}
       \left(Q_{a+l}(x)-Q_a(x)-l/2,\
             Q_{a+l}(x+h)-Q_a(x+h)-l/2\right).
$$
The laws tend to those of two independent standard Brownian motions.
Convergence here and in (1) means along every sequence avoiding the
exceptional j, with the same exceptional set for all splittings.
For example $H(2^j)$ and $H(3^{j/2})$ have the same leading term
at almost every even j. These displacements could **all** belong to
an exceptional set of the size in SPECTRUM. The upper envelope there
alone would give different bounds at the two ends of the family.

The main step concerns a tie at any deterministic restart date r.
Changes of binary digits in a rectangle of the powers-of-three array
force a new fluctuation on the next short interval, even after
conditioning on the entire prefix. Summing over overlapping choices
of r makes the proportion of ties small. The limiting assertion
does not analyze the subsequent time to absorption. A prescribed
exponent can be exceptional, and neither input in the probability
experiment is a prescribed positive integer.

## 1. Local cost of a fresh experiment

Use first a positive integer shift d, a fresh Haar input, and a large
scale T. Suppose a probability on pairs of integers $(l,q)$ has the
following properties with fixed positive constants:
$$
 \begin{gathered}
     l\asymp T,\qquad |z|=|q-l/2|\le C\sqrt T,\qquad
            \operatorname{dist}(3^q d/2^l,2\mathbb Z)\ge 1/4,\\
     \Pr(l\in I,\ z\in J)\le C
         \min(1,|I|/T)^{3/4}\min(1,|J|/\sqrt T)
                   \quad(|I|,|J|\ge1).
 \end{gathered}                                                    \tag{2}
$$
Then at $L=\lceil C' T\rceil$ with $C'$ sufficiently large,
$$
                  \mathbb E|Q_L(x+d)-Q_L(x)|\gg\sqrt T.             \tag{3}
$$
In particular there is no upper bound on d in this assertion.

Use [PR 230, CAPACITY §§2–3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CAPACITY.md).
Writing $a(s,v)$ for the probability of a mixed departure from equal
counts v at date s, its estimate (7) gives
$$
 T^{-1/2}\ll
 \sum_{s\le l,v} \frac{a(s,v)}{1+l-s}
       \exp\left(-c\frac{(z-v+s/2)^2}{1+l-s}\right).                \tag{4}
$$
We specify two details of that application. The input in §3 there
can be weakened from a changed bit to the distance condition in (2),
since on the good event the error in the approximation by an even
integer is strictly below $1/4$. The proof uses just a bounded number
of preceding positions and the estimate (6) there at those positions.
Thus only $s\le l$ are needed, with uniform constants for
$l\asymp T$ and $|z|\le C\sqrt T$. The binomial and intercept
bounds depend on these parameters alone.

Integrate against (2). At fixed $(s,v)$, for $1+l-s\asymp R$ the
integrated kernel is at most
$O(R^{-1}(R/T)^{3/4}\sqrt{R/T})$ by dividing z into strips of width
$\sqrt R$ about $v-s/2$. Summing over dyadic $1\le R\ll T$ gives
$O(T^{-1})$. Now $\sum_{s<L,v}a(s,v)$ is the expected absolute
difference at L by its conditional drift, proving (3).

## 2. Getting the changes on almost every horizontal line

Use the board of [QUADRATIC §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md)
and [SLICES](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md)
on $X=g/2^d\in[1,2)$ with $d=\lfloor\log_2 g\rfloor$.
Here d is a normalization exponent, independent of the fresh shift
of §1. Use $100M$ rows. In coordinates $(u,v)$ write
$w=v+\mu u$. A change on row i at bit position p has coordinates
$u=p/\gamma$, $w=i-p/2$ up to bounded errors.

**Small tiles.** The largest tile side on this board is $o(M)$.
In fact for each tile use the center Z and parameters $h_*,a_*,b_*$
of QUADRATIC (2)–(3), with side $s=h_*+a_*-b_*$ and $b_*\ge h_*$.
The two positive integers
$$
      A=2^d3^{b_*} Z,\qquad B=3^{b_*}g
$$
are distinct since $|Z|_2<1\le|X|_2$ (one may omit zero or negative
centers, impossible when $s\gg M$). At infinity take B and $A-B$,
at two and three take A and B. The product of the absolute values
is at most
$$
    (3^{b_*}g)(2^d3^{b_*-a_*})\,
           2^{-d}3^{-h_*}3^{-b_*}\le g\,3^{-s}.
$$
The vector has height at most $2^{O(M)}$. For $s\gg M$ the rational
Subspace Theorem, in the form used in [ERASURE PROJECTIONS](../sums/ERASURE_PROJECTIONS.md),
would put these pairs on finitely many rational lines. But $A/B\to1$
since $a_*\ge s$, and $A\ne B$. This proves the claim uniformly
for $\log g=o(M)$.

**Slicing with an arbitrarily small loss.** For an admissible rectangle
$Q=I\times J$ in $(u,w)$ of width T and height $T/32$, and any fixed
$\delta>0$, use a measurable set $G\subset J$ of length at least
$(1-\delta)|J|$ with the following property. For each $w\in G$
there is a probability supported on changed bits $(p,i)$ with
$$
  p/\gamma\in I+[-C,C],\quad |i-p/2-w|\le C,\qquad
       \Pr(p\in I')\ll_\delta (|I'|/T)^{3/4}\quad(|I'|\ge1).        \tag{5}
$$
The constant C is absolute. This uses the **proof** in SLICES
§§4–6. In §5, stop the nonnegative supermartingale at the first
prefix whose cumulative surplus is below $-A$. The lost joint mass
is at most $2^{-\lambda A}$, which can be taken below $\delta/2$,
in place of $1/2$ in that proof. Except on a $\delta$ fraction of
w the conditional retained mass is at least $1/2$. The fixed-w
estimate (5) there for each retained prefix, the disjoint-interval
argument immediately following it and normalization now give the
horizontal estimate in (5) here. Move to changed bits as in §6
there. There are only finitely many output bits, and the choices
can be made measurably as in that construction.

In particular, for a band of w of length $\sqrt T$ inside J with
at least half its length in G, sample w uniformly in the good part
and use (5). This gives the rectangular estimate of (2) for
$(p,i-p/2)$ after translating both coordinates and using the band
center to center the second coordinate. Indeed for a test interval
of length at least one in the second coordinate only a bounded
enlargement of that interval contributes. Bounded errors in moving
to the bit and the fixed factor $\gamma$ are harmless.

## 3. Restarting at ties on a tower of powers of three

First take $h=g3^k$ with $M/4\le k\le 2M$. Set
$N_k=\lceil(\log_2 h)/\mu\rceil$. Write
$$
       D_r=Q_r(x+h)-Q_r(x),\qquad H_r(h)=\mathbb E|D_r|.
$$
We show
$$
      \sum_k\sum_{0\le r<N_k}\Pr(D_r=0)=o(M^2).                   \tag{6}
$$
Fix a small $\eta>0$. Ignore $r<\eta M$ and
$r>N_k-\eta M$. Put $T=\lfloor \theta M\rfloor$ with a small
fixed $\theta>0$ depending on $\eta$.

Use one common x for all k. At date r set $q_0=Q_r(x)$,
$z_0=q_0-r/2$. We can discard $|z_0|> M^{2/3}$ at negligible
probability. For each k we may also discard either affine intercept
at r exceeding $M^4$, at cost $o(1)$ uniformly in k and r, by
[SPECTRUM §1](SPECTRUM.md). These are prefix events. At a tie
the actual state difference is the ordinary integer
$$
         D^*=2^{-r}3^{q_0}h+E'_r-E_r ,
$$
positive for large M since the logarithm in base two of the main
term is at least $\mu\eta M-O(M^{2/3})-O(1)$. Conditional on the
low r bits the first new state is Haar since the slope on the
unread tail is odd.

For this r take the horizontal interval
$$
             I=\left((r+2T-d)/\gamma,\ (r+2T-d)/\gamma+T\right)
$$
and vertical bands of length $\sqrt T$ centered at
$$
                         w_k=k+d/2+z_0 .
$$
On all these bands $u>2T$ and
$v=w-\mu u\gg\eta M$ provided $\theta$ is sufficiently small.
Indeed $\gamma w_k-\mu(r-d)=\log_2 h-\mu r+\gamma z_0+O(1)$.
Also $u+v<100M$. Thus all the bands fit in a stack of rectangles
of width T and height $T/32$ on the board, with room for one
extra rectangle on either side. Use consecutive vertical intervals
of length $T/32$, altogether $O(M/T)$ of them. By the small-tile
estimate all these rectangles are normal, hence admissible.

For each fixed r and allowed $q_0$ all but $O(\delta M)+o(M)$
values of k have their band in a single rectangle with at least half
the band good in (5). In fact the centers are spaced by one, so
at most $O((M/T)\sqrt T)=o(M)$ bands cross the cuts. The total
length of the bad sets in the stack is $O(\delta M)$ and each
point occurs in $O(\sqrt T)$ bands. This count precedes any
conditioning on the tie.

On a retained band use the probability from §2. To a changed
bit $(p,i)$ assign
$$
             t=p+d,\qquad l=t-r,\qquad q=i-k-q_0 .
$$
Then $T<l<5T$ for large M and
$z=q-l/2=i-p/2-w_k=O(\sqrt T)$. In particular q is positive.
The changed bit of $\lfloor X3^i\rfloor$ gives
$$
       \operatorname{dist}(3^{q+q_0}h/2^t,2\mathbb Z)\ge 1/2 .
$$
This follows by comparing bits p and $p-1$ of the floor, since
$2^{-p}X3^i=3^{q+q_0}h/2^t$. Replacing the quantity by
$3^q D^*/2^l$ changes it by at most
$$
                2M^4 3^q/2^l \ll M^4 2^{-\mu l+O(\sqrt T)}
                           <1/4 .
$$
Consequently (2) holds at this prefix for the fresh shift $D^*$.
By (3) we have
$$
              \mathbb E(|D_{r+6T}|-|D_r|\mid x\bmod2^r)
                           \gg_\delta\sqrt T                       \tag{7}
$$
on every such tie. All other prefixes have nonnegative conditional
drift. Constants in (7) are independent of $\theta$ and $\eta$.

Sum (7) in k and r. The upper bound for the total drift is
$O(M T\sqrt M)$: for each k the nonnegative increments of $H_r(h)$
are counted at most $6T$ times, and $H(h)\ll\sqrt M$. Averaging
the discarded bands over x is legitimate by the uniform count
for each $q_0$ and the common input. The left side of (6), divided
by $M^2$, is therefore at most
$$
                 O(\eta+\delta)+O_\delta(\sqrt\theta)+o(1).
$$
Send M to infinity first, then $\theta$ to zero, then $\delta,\eta$
to zero. This proves (6).

## 4. Matching parity prefixes and the two limits

By (6), except for $o(M)$ values of k the expected number of ties
up to $N_k$ is $o(M)$, uniformly. Call the exceptional integers in
$[M/4,2M]$ bad. When $h=g2^a3^b$, on every low a-bit prefix the
paths agree in parity for a dates, after which the first state
is Haar and the second differs by the positive integer
$$
                         g3^K,\qquad K=b+Q_a(x).                   \tag{8}
$$
Here $K$ has law $b+\operatorname{Bin}(a,1/2)$ of mean $j/2$.

Uniformly except on $o(M)$ integers j, the probability of hitting
the bad set is $o(1)$ for **every** split. For completeness, if the
bad set has size $B=o(M)$, choose $\epsilon\downarrow0$ so slowly
that $B/\epsilon=o(M)$. Discard indices j where some integer
radius $R\ge1$ gives at least $\epsilon R$ bad integers within R
of $j/2$. There are $O(B/\epsilon)$ such j: take one interval
per j, select disjoint closed intervals in descending radius,
and cover the centers by their triple enlargements. The sum of the
selected radii is at most $B/\epsilon$. For every remaining j
the binomial atom bound
$$
 \Pr(K=k)\ll(1+a)^{-1/2}\exp(-c(k-j/2)^2/(1+a))
$$
summed in successive rings of width $\sqrt{1+a}$ gives
$O(\epsilon)$, including the degenerate case $a=0$.
With probability tending to one also $|K-j/2|\le M^{2/3}$, so K
is in the required range and $N_K=n_j+o(M)$. Conditional on
each prefix in (8), integrate the tie estimate for good K
and use the trivial bound $n_j$ on the other prefixes. This gives
$o(M)$ expected ties over the active $n_j$ dates.

Write $L_l$ for the number of different parities in the first l
active dates. Apply [SPECTRUM §2](SPECTRUM.md) on each fresh input
in (8) at $l=\lfloor u n_j\rfloor$, for fixed $0<u\le1$.
Its conclusion (5) is uniform in the initial shift, and the
total number of ties divided by $n_j$ tends to zero in probability.
Thus
$$
          \max_{0\le l\le n_j}|L_l-l/2|=o_{\Pr}(n_j)
$$
by monotonicity on a fixed fine grid, then refining the grid.
The decision whether the parities differ is known before the next
bit. Use two independent simple random walks A and B to provide
the signs $2\,\text{parity}-1$ of the first arm, taking from A on
equal departures and B on different ones. This realizes precisely
the pair law since either sign at a fresh step is equally probable.
The two centered processes after multiplication by two are therefore
$$
                   A_{l-L_l}+B_{L_l},\qquad A_{l-L_l}-B_{L_l}.
$$
Donsker's theorem and the uniform clock limit give two independent
standard Brownian motions after the displayed normalization in the
statement. Indeed the two limiting walks run for half the time
and their sum and difference are independent. Independence of
the random clocks from the walks is not needed.

At $l=n_j$ the absolute odd-count gap consequently has expectation
$(1+o(1))\sqrt{n_j/\pi}$ by the second moment bound from bounded
martingale increments. The deterministic cutoff in SPECTRUM (4)
is $\lceil\log_2 h/\mu\rceil=a+n_j+o(M)$, at least $a+n_j$.
Reaching that cutoff changes the expected absolute gap by $o(\sqrt M)$
by the same second moment estimate on the extra increments.
SPECTRUM (4) now gives (1).

[Restart.lean](Restart.lean) verifies the exact prefix dynamics in
(8), the affine comparison at a restart and the overlap cost for
the local increments. The geometry, probability and limiting
arguments, including the cited inputs, are written proofs.
