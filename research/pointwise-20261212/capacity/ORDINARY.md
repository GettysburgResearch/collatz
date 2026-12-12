# Fluctuations when the displacements themselves are ordinary Collatz states

**Proposed written theorem.** Use $T,Q,H,\gamma,\mu$ and the Haar binary
input x of [TOWERS](TOWERS.md). Let $L\to\infty$, $P/L\to\infty$.
Take a fixed number of lists $y_i^{(s)}$, $0\le i<P$, of positive odd
integers, each following the actual accelerated Collatz rule
$$
                 2^{e_i}y_{i+1}=3y_i+1,\qquad e_i\ge1 .
$$
Different lists can start at different points or on the same orbit.
Assume
$$
          c\,2^L\le y_i^{(s)}\le C\,2^L
$$
with fixed $0<c<C<\infty$. Adjoin the constant list zero, indexed by 0.
At index i consider displacements $h=|y_i^{(s)}-y_i^{(t)}|$.
Ignore displacements less than $2^{L-o(L)}$, with any prescribed
sublinear loss. For **all but $o(P)$ indices**, simultaneously
on every remaining displacement,
$$
                  H(h)=(1+o(1))\sqrt{L/(\pi\mu)} .                 \tag{1}
$$
Each individual list against zero qualifies everywhere with a
sufficient constant loss. If all pairs qualify, the processes
$$
        \frac{2Q_l(x+y_i^{(s)})-l}{\sqrt n},
         \qquad n=\lfloor L/\mu\rfloor,\qquad u=l/n
$$
interpolated at $0\le l\le n$, converge jointly to **independent**
standard Brownian motions, including the process based at x.
As in TOWERS the conclusion is along every sequence of retained
indices. In particular one can choose i uniformly on a full turn
of a hypothetical family of primitive cycles of bounded height
ratio. The period hypothesis follows from a finite irrationality
measure as in [PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
(using the cycle product there for any bounded ratio).

This includes several fixed, distinct time offsets of a single
list wherever the indices fit. Their separation follows from the
fixed bounds on the exponents, since the leading multiplier between
two such dates is $3^d/2^e\ne1$ from a finite set and the additive
error is bounded. In fact offsets of span $2^{o(L)}$ are allowed
on any common stretch with these height bounds, by the same finite
irrationality measure: $|d\gamma-e|\ge 2^{-o(L)}$ while the
logarithmic correction is $2^{-L+o(L)}$.

The ordinary values enter as **translations of the same random
input**, not as observations of the parities of the ordinary paths
themselves. No conclusion about the fate of an individual integer
follows just from independence here.

## 1. A general translation array

We first prove a statement permitting a slowly varying height.
Assume all positive states on a list have logarithms $L+o(L)$
uniformly, and write $B_i=\sum_{l<i}e_l$. Call an index bad if
$$
       Z(h):=\sum_{0\le r<n}\Pr\{Q_r(x+h)=Q_r(x)\}>\epsilon L
                          \qquad (h=y_i)                           \tag{2}
$$
for fixed $\epsilon>0$. Then
$$
         \#\{\,2i-B_i:\ i\text{ bad}\,\}=o(P).                      \tag{3}
$$
This counts different clock readings, even if a reading is bad
at just one of its occurrences. With bounded height ratio a reading
has bounded multiplicity on every $O(L)$-length block, as is clear
from $B_j-B_i=\gamma(j-i)+O(1)$ there. The block proof gives
$o(P)$ bad indices in this case. Without that ratio it still
gives at least $(2-\gamma-o(1))P$ indices with $Z(h)=o(L)$:
on each long block the clock increases overall by about
$(2-\gamma)$ times the block length and never goes up by more
than one at a step.

Here is the precise form we need on each block. Fix a large constant K
and reindex a block of $\lfloor KL\rfloor$ observations from zero.
We allow interest in only some of its indices. On them take
positive integer shifts $h_i$ of logarithm $L+o(L)$ with
$$
    h_i=3^i2^{-B_i}H_0+O(2^{o(L)}),\qquad
    H_0\in\mathbb N,\quad \log_2 H_0=L+o(L),\quad
    B_i=\gamma i+o(L),\quad B_i\in\mathbb Z .                      \tag{4}
$$
All little-oh terms can depend on fixed K and must be uniform
within the block. The upper limit of the number of distinct
bad readings divided by $KL$ tends to zero as K tends to infinity.

For one real orbit list, (4) follows from
$$
 y_i=3^i2^{-B_i}y_0\prod_{l<i}(1+1/(3y_l)).
$$
The product differs from one by $2^{-L+o(L)}$. For two lists of
bounded height ratio use $B_i$ from the first. The difference
$f=B_i-B'_i$ takes only boundedly many values. For each such f
apply (4) on its own indices to the difference of the two formulas.
The initial magnitude $|y_0-2^f y'_0|$ is a dyadic rational of
bounded denominator. Clear this denominator in $H_0$ and add the
same bounded exponent to $B_i$. If any displacement qualifies,
$\log_2 H_0=L+o(L)$ as required. The multiplicity bound on the
clock is unchanged.

## 2. A single arithmetic budget for the whole block

Use the same board as [TOWERS §2](TOWERS.md), now with
$X=2^{-d}H_0$, $d=\lfloor\log_2 H_0\rfloor$, and
$\lceil 100(K+1)L\rceil$ rows. For a tile use
$h_*,a_*,b_*,s,Z$ for its right edge, top, birth, side and center.
For any fixed $\theta>0$, all right edges of tiles with
$s\ge \theta L/4$ are covered by $O(1/\theta)$ intervals of
length $2L$ for all sufficiently large L at fixed K. The constant
in the O bound is **independent of K**.

In fact take any fixed number of such tiles with right edges
at least L and separated pairwise by at least L. Then
$$
                         \sum s\le L/\gamma+o(L).                   \tag{5}
$$
Use as coordinates X and all the corresponding Z. Take X and
the differences $Z-X$ at infinity and the coordinate forms at two
and three. Their product of absolute values is bounded by
$$
        2^{d+1}3^{-\sum s}.
$$
This uses precisely the three bounds of QUADRATIC (3). Multiply
all coordinates by $2^d3^{\max b_*}$ to obtain integers of
height at most $2^{O_K(L)}$, with no change in the product.
If (5) fails along a sequence, the Subspace Theorem supplies a
fixed nonzero rational linear relation along a subsequence.
But $v_2(X)\le0$ and $v_2(Z)=\gamma h_*+O(1)$ are separated for
the Z coordinates. Thus also the
valuations of all the coordinates, after multiplication by any
fixed nonzero coefficients, have a unique minimum. This contradicts
the relation. Selecting a maximal separated list, or just enough
members to contradict (5), and covering $[0,L]$ too proves the
claim.

## 3. Summing over different readings

Choose one interested i for each different bad reading, forming
a set A. We prove that
$$
      \lim_{K\to\infty}\limsup_{L\to\infty}
                \frac1{KL^2}\sum_{i\in A}Z(h_i)=0 .                \tag{6}
$$
Fix $\eta>0$ small, discard $r<\eta L$ and $r>n-\eta L$,
and take $T=\lfloor\theta L\rfloor$ with $\theta>0$ small compared
with $\eta$. For a fixed remaining r use the same x for all i,
$q_0=Q_r(x)$ and $z_0=q_0-r/2$. As in TOWERS §3 discard
$|z_0|>L^{2/3}$ and either intercept above $L^4$ at negligible
average cost.

For each i use the board interval in u and band center in w
$$
    I_i=\left(\frac{r+B_i-d+2T}{\gamma},\
              \frac{r+B_i-d+2T}{\gamma}+T\right),\qquad
    w_i=i+(d-B_i)/2+z_0 .                                        \tag{7}
$$
Ignore the first $10L$ indices so $u\ge2T$. The bands of length
$\sqrt T$ in w lie in $\eta\mu L/(2\gamma)\le v\le 2L$
for L large, by $d+\gamma i-B_i=L+o(L)$.
Group i in consecutive groups of length $\lfloor T/10\rfloor$.
For each group all $I_i$ contain one common interval of width
$T/2$ because $B_i=\gamma i+o(L)$. All the bands in the group
fit in a bounded stack of rectangles with this width and height
$T/64$, since the centers vary by at most T. The rectangles
can be chosen with $0<v<3L$.

If any tile meets this stack, its right edge satisfies
$u<h_*<u+v$ at a meeting point by $b_*\ge h_*$.
Also $|u-i|\ll L$. Thus after omitting $O(L/\theta)$ indices
in total, by §2 all remaining stacks are normal in the sense
of SLICES. Indeed omit whole groups within a sufficiently large
constant times L of the exceptional right-edge intervals. This
estimate is uniform in $q_0$ and r.

For fixed r and $q_0$ the $w_i$ in A are separated by at least
$1/2$. As in TOWERS §3 we can therefore use its (5) and the
horizontal-band construction simultaneously except for
$O(\delta KL)+o_K(L)$ indices. This follows by summing the bad
lengths of order $O(\delta T)$ per stack, and allowing
$O(\sqrt T)$ boundary indices per stack. All stack counts are
$O(KL/T)$, with constants independent of K. The conditional
estimates from SLICES have constants allowed to depend on
$\delta$.

For a change $(p,j)$ drawn from the band, put
$$
             l=p+d-B_i-r,\qquad q=j-i-q_0 .
$$
Thus $T<l<5T$ and $q-l/2=j-p/2-w_i=O(\sqrt T)$.
If the counts are tied at r, the new integer gap is
$D^*=3^{q_0}2^{-r}h_i+E'_r-E_r$. Its test value $3^q D^*/2^l$
differs from $2^{-p}X3^j$ by at most
$$
     2 L^4 2^{-\mu l+O(\sqrt T)}
                    +2^{-\mu(r+l)+o(L)} .
$$
The second term is the transformed error in (4).
It tends to zero, as does the first. This supplies (2) in TOWERS.
In particular the gap on such a prefix is positive, by
$r\le n-\eta L$ and the intercept bounds.

Apply (7) of TOWERS and sum the drifts over all r and i.
The right side after dividing the tie count by $KL^2$ is
$$
      O(\eta+\delta)+O(1/(K\theta))+O_\delta(\sqrt\theta)+o(1).
$$
Take L large at fixed parameters, then K large, then $\theta$
small and finally $\eta,\delta$ small. This proves (6) and
the block conclusion of §1. Split the original list into
these blocks and an incomplete block. Different origins change
the clock readings only by translations. Counting distinct bad
readings by the sum of the block counts proves (3) since
$KL/P\to0$ for fixed K. With bounded height ratio the bounded
multiplicity constant in a block depends only on $c,C$, since
the entire block correction is $o(1)$ at every fixed K.

## 4. Joint fluctuations

Let $\epsilon$ tend to zero sufficiently slowly in the bounded-ratio
conclusion for each pair. For a qualifying absolute difference h,
the cutoff $\lceil\log_2 h/\mu\rceil$ differs from n by $o(L)$.
Apply [SPECTRUM (5)](SPECTRUM.md) to the pair at finitely many
fixed fractions of n. By the same monotonicity argument as in TOWERS,
the number of mixed steps through time l is $l/2+o_{\Pr}(n)$,
uniformly on $0\le l\le n$. To apply the pair law, translation of
x by one of the two list values preserves Haar measure and the
filtration by low digits. As in TOWERS the cutoff estimate and
uniform integrability give (1).

For clarity about higher joint laws, at each date the centered
signs $2\,\mathrm{parity}-1$ of all arms form a vector
$\pm v$, where the direction v is determined by the past and
chosen from the fixed finite sign cube with first coordinate 1.
The fresh sign is fair. The sum of the matrices $vv^\top$ through
l is $lI+o_{\Pr}(n)$ entrywise and uniformly by the pairwise
mixed-step conclusion, when all pairs qualify.

Here is a direct characteristic-function argument. Use a bounded
piecewise constant test vector $\lambda_t$ on a fixed partition
of normalized time, with sign vector $\xi_t$ at date t. Divide
$\exp(i\sum_{t<n}\lambda_t\cdot\xi_t/\sqrt n)$ by
$\prod_{t<n}\cos(\lambda_t\cdot v_t/\sqrt n)$.
The quotient has expectation one by successive conditioning and
is bounded uniformly for large n. By the matrix estimate the product
differs by $o_{\Pr}(1)$ from
$\exp(-\sum_{t<n}\|\lambda_t\|^2/(2n))$, using the Taylor expansion
of log cosine. This gives the independent Brownian finite-dimensional
laws. Each coordinate alone has the usual random-walk tightness
by its fair parity tape, giving joint convergence.

[OrbitShifts.lean](OrbitShifts.lean) verifies the finite alignment
of the integer coordinates at a restart, the transformed error
estimate after clearing denominators, and the shared-source
comparison for two ordinary lists. The Subspace Theorem application,
the imported slice construction and the limiting laws are written.
