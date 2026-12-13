# A sharp converse from rare upward excursions

**PROPOSED written theorem.** Use $T(2u)=u,\ T(2u+1)=3u+2$.
Let $0\le d_i\le1$ be nonincreasing with
$\sum_{i\ge0}d_i=\infty$. There is a **single** set A with
$$
  \#(A\cap[2^i,2^{i+1}))\le 2^i d_i^2 \qquad(i\ge0)
$$
such that the following holds for a uniform start from 1 to X.
For **every fixed** $M\ge1$,
$$
 \boxed{\displaystyle
   \Pr_X\{r_{A\cap(M,X^2]}<r_{[1,M]}\}\longrightarrow1 .}       \tag{1}
$$
Here $r_E$ is the first date of visiting E, including zero,
with value infinity on a miss. In particular $r_A$ is finite
with probability tending to one and the actual integer at that
first hit tends to infinity in probability. For the last
conclusion even an earlier visit above $X^2$ is harmless.

Together with [BARRIERS (1)](BARRIERS.md) this gives a sharp
summability criterion for early visits to arbitrary sparse
targets above M. In one direction (1) holds as stated for
some A. In the other the corresponding probability with
**any** A in the class, even allowed to change with X, tends
uniformly to zero as M grows. For the density envelope
$O(1/(\log Y)^p)$ at scale Y this places the dividing line
at $p=2$, with (1) possible at equality. At that exponent
the next dividing line is power two of $\log\log Y$, and so on.

The construction depends on the same change of measure as in
[TAIL §2](../harmonic/TAIL.md) and [POLES §1](../harmonic/POLES.md).
The comparison inputs for (1) are [PROGRESSIONS (1)](../local/PROGRESSIONS.md)
and [TAO (1)](../harmonic/TAO.md), with their stated dependencies.
One can alternatively use the fixed inverse-power case of
[PR 225](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
for the former. We use short disjoint windows with space left
for **two** comparisons between windows. Only the binary
digits within a fresh window have to be independent.

## 1. Selecting the addresses

Use a large absolute constant D chosen below.
In octave $I_i=[2^i,2^{i+1})$ with i sufficiently large and
$d_i\ge i^{-3}$, put $u_i=2/d_i$. Include in A every integer y
in this octave legal for some binary word w of length
$\le D\log i$ whose slope
$$
                \lambda_w=3^{q(w)}2^{-|w|}
$$
is at least $u_i$, where $q(w)$ counts the ones.
Legality means belonging to the endpoint congruence
class modulo $3^{q(w)}$ from [TRIT](../harmonic/TRIT.md).
Leave all other octaves empty. Logs without subscript are
natural.

In any eligible word read the bits backwards, stopping at the
first crossing of $u_i$. The resulting suffix is legal at y.
The stopped words form a prefix-free family in this reversed
reading. Under independent bits of mean $3/4$, a word w has
probability $3^{q(w)}4^{-|w|}=3^{-q(w)}\lambda_w^2$.
Consequently the sum of $3^{-q(w)}$ over the stopped words
is at most $1/u_i^2$. Each word has modulus smaller than
$2^i$ for i large, so its class accounts for a fraction
at most $2\cdot3^{-q(w)}$ in this octave. This proves the
claimed size bound.

## 2. A window of ordinary fair bits

Let the real parameter L tend to infinity and put
$d=d_{\lceil2L\rceil}$. Let $\eta>0$ be a sufficiently
small fixed constant chosen in §3. Observe
$\lfloor\eta L\rfloor$ consecutive independent fair bits.
With probability at least $c_\eta b(L)-O(e^{-c_\eta L})$
they contain a contiguous word of slope at least $2/d$
and length at most $(D/2)\log L$, where
$$
 b(L)=
 \begin{cases}
          \min(1,Ld)& d\ge L^{-2},\\
          0&\text{otherwise}.
 \end{cases}                                                       \tag{2}
$$
Take the success event empty in the second case.

To prove this use a walk $S_n$ on the log slopes of initial
words, with increments $\log(3^e/2)$ for bit e, started at zero.
Under the fair law these increments have negative mean.
Its first time strictly below zero has exponentially decaying
tail by a Chernoff bound. Restarting at each strict new minimum
therefore gives independent excursions of lengths with finite
exponential moment.

Under the tilted law with mean bit $3/4$ the drift is
positive, and $e^{-S_n}$ is a martingale. There is a probability
at least $1/4$ of staying nonnegative forever. Indeed take
the first upward step, then the chance of ever falling below
zero is at most $2/3$ by the maximal inequality. Hence for D
sufficiently large the probability of reaching $\log(2/d)$
before falling below zero and by time $(D/2)\log L$ is at
least $1/8$ for all sufficiently large L. Use the positive
drift and $\log(2/d)\le\log(2L^2)$. On the stopped success
event the density of the fair law relative to this tilted law
is $e^{-S_n}\ge d/3$ by the overshoot bound. The fair success
probability in one excursion is thus at least $d/24$.
With exponentially small exceptional probability the window
contains the first $\lfloor c'_\eta L\rfloor$ whole excursions
for sufficiently small $c'_\eta>0$. Use independence of those
excursions before imposing the length test, then subtract the
exceptional probability. This gives (2).

For a uniform integer $x\le2^L$, the first N parity bits have
sum-norm distance $O(2^{N-L})$ from independent fair bits
for $N\le L/2$, by the parity bijection. Apart from
$O(2^{-L/4})$ probability $x>2^{3L/4}$. For
$N\le L/10$, through this prefix all states then have octave
indices $L/2\le i\le2L$ for large L. A success in any window
of §2 contained in this prefix forces a visit to A there.
Indeed $d_i\ge d\ge L^{-2}\ge i^{-3}$, the observed slope
is at least $u_i$, its length is at most $D\log i$, and the
actual endpoint supplies the congruence.

## 3. Leaving space for another window

We give a uniform recursion. Keep the original X and M fixed
during the recursion and put $B=A\cap(M,X^2]$. Let $g(x)$ be
the indicator that starting at x there is **no** visit to B
strictly before the first visit to $[1,M]$. It includes the
case of never reaching either set. For real W use the average
over integers $1\le x\le W$, and put
$$
   F(L,h)=\mathbb E_{x\le2^L} g(T^h x),\qquad
        0\le h\le\eta L .
$$
All dates such as h are integers. We claim that for some
$0<a<b<1$, for $L\le\log_2 X$ sufficiently large and
$L\ge 10\log_2(2M)$,
$$
 F(L,h)\ \le\ O(L^{-3})
       +(1-c_\eta b(L))
           \sup_{\substack{aL\le L'\le bL\\0\le h'\le\eta L'}}
                      F(L',h').                                  \tag{3}
$$
Here $b(L)$ always denotes (2) and the bare b the constant.

Set $m=\lfloor\eta L\rfloor$, $N=h+m$,
$j=\lceil L/3\rceil$, $h'=\lfloor\eta L/4\rfloor$.
Take $0<\eta<1/100$ small enough for the use of
PROGRESSIONS below. Observe the success event of §2 on the
m bits after h steps, thus on the last m of the first N.
Except for $x\le2^{3L/4}$ there can be no visit to $[1,M]$
through $N+j+h'$ since each step decreases by at most a
factor of two. A success is a visit to B, since the upper
bound on its octave follows even from $T^t x\le2^t x$
for $t\le N$. It follows that
$$
 F(L,h)\le
   \mathbb E_{x\le2^L}
       [\mathbf1_{\rm no\ success}\, g(T^{N+j+h'}x)]
       +O(2^{-L/4}).                                              \tag{4}
$$

**The first comparison keeps the observed bits.** Condition
on any of the possible initial N-bit words w with grade q.
The integer $T^N x$ then ranges uniformly over its fixed class
modulo $3^q$ in the interval $(\Delta,\Delta+V]$, where
$$
       V=2^{L-N}3^q,\qquad 0\le\Delta\le(3/2)^N .
$$
This is the affine formula and the input class modulo $2^N$.
Replacing the interval by $(0,V]$ in that same class costs
$O((1+\Delta)2^{N-L})$, exponentially small. Use PROGRESSIONS
(1) with $H=\lfloor V\rfloor$, modulus $3^q$ and j steps.
We have $j\ge(\log_2 H)/4$ for L large. The ratio
$(1+\log 3^q)/\log H$ can be made as small a constant as
desired by choosing $\eta$ small. Thus the cost is
$O(L^{-5})$ uniformly over w. In (4) conditioned on w
we may now use
$$
       \mathbb E_{z\le V} g(T^{j+h'}z).                           \tag{5}
$$

**The second comparison replaces j steps by a width.**
For every $W$ with $L/2\le\log_2 W\le2L$ and every $t\ge h'$,
$$
 \mathbb E_{z\le W}g(T^{t+1}z)=
   \tfrac12\mathbb E_{z\le W/2}g(T^t z)
   +\tfrac12\mathbb E_{z\le3W/2}g(T^t z)+O_\eta(L^{-5}).
$$
Split into even and odd z. For the latter use TAO (1) on
consecutive pieces of length $2^{h'}$ in the output interval,
with a negligible remainder, to replace the single class
two modulo three by its mean. Rounding costs $O(1/W)$.
The final $h'$ steps in (5) allow this also at the very
last replacement. Repeating j times, (5) is thus the average
of $F(L',h')$ at
$$
         L'=L-N-j+\gamma(q+Q),\qquad
    \gamma=\log_2 3,\quad Q\sim{\rm Binomial}(j,1/2)
$$
up to $O_\eta(L^{-4})$. At every intermediate step even
the extreme widths obey the required size bounds,
and $h'\le\eta L'$.

Return to (4), using the independent fair law for w at
exponentially small cost. Under this law and the independent
Q, the new L' is centered at $L-\mu(N+j)$, where
$\mu=1-\gamma/2>0$, and differs from it by more than
$\mu L/10$ with exponentially small probability. This
excludes the unwanted widths **before** conditioning on
window failure, so no bound on a conditional grade law is
necessary. All remaining widths obey $aL\le L'\le bL$
for fixed $0<a<b<1$. By (2) this proves (3).

## 4. Accumulating arbitrarily small chances

Iterate (3) from $L_0=\log_2 X$, $h=0$, stopping below a
fixed large K satisfying the lower requirements of (3).
On every possible sequence $aL_j\le L_{j+1}\le bL_j$
the error sum is $O(K^{-3})$ by a geometric bound.
Uniformly over these sequences,
$$
                 \sum_{j:\,L_j\ge K} b(L_j)\to\infty
                                    \qquad(X\to\infty).
$$
For details, $\widetilde d_i=\min(d_i,1/i)$ for $i\ge1$
still has divergent sum. Use Cauchy condensation, since
$\sum_j\min(2^jd_{2^j},1)$ diverges. For each consecutive
pair sum $\widetilde d_i$ over the integers in
$[\lceil2L_j\rceil,\lceil2L_{j-1}\rceil)$. The sum there
is $O_a(\min(1,L_jd_{\lceil2L_j\rceil}))$ by monotonicity.
The terms excluded by the cutoff in (2) cost only
$O(\sum_{L_j\ge K}L_j^{-1})=O(1/K)$. The intervals cover
all indices from $\lceil2K/a\rceil$ through
$\lceil2L_0\rceil-1$ for $L_0$ large. This proves the claim.

Therefore the product of the surviving factors in (3) tends
uniformly to zero. Taking first $X\to\infty$ and then
$K\to\infty$ proves (1). This is a statement about density
of starts. It imposes no individual trajectory hitting time,
and does not imply convergence to one.
