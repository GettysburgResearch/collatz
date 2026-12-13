# Decorrelation at a prescribed additive displacement of the numerator

**PROPOSED written theorem, source-qualified.** We use the
short binary comparison of [BLOCK](BLOCK.md), the changes-of-bits
estimate of [PR 232, TOWERS §§1–2][T] and its inputs, including
[PR 230, SLICES][S] and the classical rational p-adic Subspace
Theorem as in [PR 230, QUADRATIC §2][Q]. See
[PR 237, RELEASE §§2–3][R] for the board coordinates and
[CROSSOVER §3][C] for converting a large tile to a small
residue. We do not use a December 11 preprint here.

The comparison is for a **fixed difference of two numerators**
at many depths, including cuts already made at a positive
fraction of the whole time. No power saving in the count of
exceptional depths is claimed.

## 1. A block after a deterministic cut

Use $N\le n\le2N$ and a deterministic common elapsed time
$0\le t\le4N$ **independent of n**. Let
$$
 d_i=n-\lfloor t/2\rfloor+k_i,\qquad |k_i|\le C\sqrt N ,
$$
with $d_i\ge cN$ for a fixed $c>0$. The $k_i$ may depend on
n. Restrict to any subset of depths satisfying these conditions.
Take finitely many distinct integers $b_i$ of log size $o(N)$,
fixed across n but allowed to vary with N. All logarithms
here are binary. Use the same uniform trit integer u for
all arms, optionally conditioned on one class modulo a fixed
power of three. Take the unique odd representatives
$$
 x_i=a_i/3^{d_i}\in(0,2],\qquad
             a_i\equiv u+2^{-t}b_i\pmod{3^{d_i}}.
$$
Here nonunit numerators are allowed. Let $h/N\to s$ with
$0<s<c$, and $r=\lceil n-\lfloor t/2\rfloor-h/2+N^{3/4}\rceil$.
Use $Q_j$ for shortcut odd counts.

**Claim.** For all but $o(N)$ of the admissible n, the paths
$$
                 (2Q_j(x_i)-j)/\sqrt N,\qquad 0\le j\le h         \tag{1}
$$
linearly interpolated at times $j/N$, approach independent
standard Brownian motions, **conditionally on $u\bmod3^r$**,
in the sense of [BLOCK (2)](BLOCK.md). More precisely the mean
of the squared conditional errors for any fixed bounded
continuous test, summed over the admissible n and divided by N,
tends to zero. The claim includes endpoint bins with fixed
boundaries of zero limiting mass. One may pad a vanishing
difference at the endpoint by a constant.

## 2. Which ties have to be controlled

Repeat the two-copy construction of BLOCK §2, now taking u
uniform in the specified class, and the second input
$u+3^r\Delta$, with independent uniform $\Delta$ at the
remaining precision. Use an odd representative of u at the
largest depth D' as the common variable. For fixed $\Delta$
each input is $3^{D'-d_i}$ times that variable plus a fixed
rational constant on each real piece. Indeed the numerator
shifts are fixed trit residues, and reducing the output
to $(0,2]$ and prescribing parity uses integer translations.
There are $\exp(O(\sqrt N))$ pieces. The binary Haar model
of BLOCK §2 works unchanged, replacing the trit-unit
restriction by the specified fixed class. In particular the
next signs are given by a predictable vector times a fresh
fair sign after the initial step. Each component has the
fair binomial count law after its initial one up to exponentially
small total variation error. The good events of BLOCK §2
for counts and real sizes hold as there.

At date j call two slopes tied when the remaining depths
$d_i-Q_j(x_i)$ agree. Across replicas the argument of
BLOCK §3 still applies through $h-\lceil4N^{3/4}\rceil$.
At common remaining depth l the difference of the numerators
is congruent to
$$
      2^{-j}(3^r\Delta+2^{-t}(b_{i'}-b_i))\pmod{3^l}.
$$
Here $l\ge r+\tfrac12N^{3/4}$ on the good event. For any
deterministic $j,l$ this is uniform in a coset of $3^r$.
In the real range of length $4N^{10}3^l$ the probability
of any candidate divisible by $2^L$ is therefore at most
$4N^{10}2^{-L}+3^{r-l}$, by counting at spacing $2^L3^r$.
Use $L=\lceil20\log N\rceil$ and a union bound. Hence holds
at ties across replicas cost $o_{\Pr}(N)$ dates by the
jump walk argument of BLOCK §§3–4.

Within one replica this counting argument is unavailable.
We prove for each such pair
$$
         \sum_n\sum_{1\le j\le h}\Pr(\text{tie at }j)=o(N^2).   \tag{2}
$$
This suffices. In fact the occupation bound (4) of BLOCK
on nonzero slope differences uses only the jump walk and
the binary congruence for unequal slopes. Its zero term
is now negligible in probability along any sequence with
$o(N)$ expected tied dates. The empirical entropy argument
of BLOCK §4 and the martingale passage of §5 thus give
independent motions on all arms of both copies along such
sequences. The conditional second moment conclusion follows
as in BLOCK. By (2) such sequences suffice, since the errors
are bounded and every positive-proportion set of depths
contains such a sequence.

## 3. One common array, even after a long cut

Fix two different offsets in one copy, and put $b=b_{i'}-b_i$.
Use $D=5N$ and a positive integer G in $[2^{50N},2^{50N+1})$
satisfying
$$
                   G3^D\equiv b\pmod {2^{50N}}.                  \tag{3}
$$
G need not be odd. At a tie at date j with common remaining
depth l put $v=t+j$ and let $\Delta^*$ be the second state
minus the first. Numerator transport gives
$$
      e=2^v\Delta^*-b/3^l\in\mathbb Z,\qquad
      d^*=(G3^{D-l}+e)/2^v\in\mathbb Z .                            \tag{4}
$$
Indeed both terms in e have denominator dividing $3^l$ and
their numerators are congruent there. Also $\Delta^*$ is
binary integral, and (3) guarantees
$d^*\equiv\Delta^*\pmod{2^{50N-v}}$ in the binary integers.
On prefixes of interest $|2^{-v}e|\le 3N^{10}$, by the
bound on both real states, $l\gg N$, and $\log(1+|b|)=o(N)$.
In particular $d^*>0$ and a fresh binary comparison through
the rest of the block can use this integer displacement.

These conclusions apply in the conditional Haar model.
At slope equality the actual rational difference is fixed
by the real piece and the two words, as the common variable
cancels. The congruence, positivity and bound in (4) can be
required as **prefix events**, discarding the vanishing
exceptional probability by comparison with the grid. The
first current state in the Haar model is Haar conditional
on the prefix (for $j\ge1$), by its odd slope. This avoids
using a future restriction on the fresh binary input.

We use the powers-of-three array of [RELEASE §2][R] with
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 Q_*=200N,\quad P_*=\lfloor\log_2 G-\gamma Q_*\rfloor,\quad
 X=G 2^{-P_*}3^{-Q_*}\in[1,2).
$$
Take $3000N$ rows. Its coordinates $(u',w)$, with
$w=v'+\mu u'$ in the notation of TOWERS, correspond to
bit and row positions
$$
      p=P_*+\gamma u',\qquad i'=u'+v'-Q_*,\qquad
      i'-p/2=w-Q_*-P_*/2 .                                      \tag{5}
$$
Here $i'$ in (5) denotes a row number, not an arm index.
Bit p of $G3^{i'}$ on this part of the array is at bit
$p-P_*$ on row $i'+Q_*$ of X.

Ignore $j<\eta N$ and $j>h-\eta N$, with $\eta>0$ small.
Set $T=\lfloor\theta N\rfloor$ with $\theta$ small relative
to $\eta,c-s$. Use horizontal interval
$$
    I=((v+2T-P_*)/\gamma,(v+2T-P_*)/\gamma+T)
$$
and vertical bands of width $\sqrt T$ centered at
$$
                  w_l=Q_*+P_*/2+D-l-v/2 .                         \tag{6}
$$
It suffices to cover $c' N\le l\le 3N$ for a fixed
$c'>0$ by the depth bounds. Stack consecutive rectangles
of width T and vertical height $T/32$ as in TOWERS §3,
with one spare rectangle at each end. On each we have
$u'>2T$, $v'\gg N$ and $0<u'+v'<3000N$, because
$\gamma v'=\log_2 G+\gamma(D-l)-\mu v+O(T+1)$ and
$0\le v\le 7N$.

**All these rectangles are normal for N large.** Otherwise
the rounding argument of [CROSSOVER §3][C] gives integers
$p=v+O(T), i'=D-l+O(T)$ with
$$
                \|2^{-p}G3^{i'}\|\le 2^{-\kappa T}
$$
for absolute $\kappa>0$, where the norm denotes distance
to the nearest integer. Specifically a tile of side greater
than T meeting a rectangle has a point within $O(T)$ of
the contact with slack $\gg T$ in its three inequalities.
Round the bit and row in (5) there, losing bounded slack,
and use the tile center as in RELEASE §2 before any
coarser rounding.

Here $0<p<50N$ and $l'=D-i'\gg N$. Let z be the signed
least residue of $G3^{i'}$ modulo $2^p$. It satisfies
$$
     3^{l'}z\equiv b\pmod{2^p},\qquad |z|\le2^{p-\kappa T}.
$$
It is nonzero since $b\ne0$ has log size $o(N)$ and
$p\gg_\eta N$. For $(A,B)=(3^{l'}z,b)$ use A and B at
infinity and at three, and $A-B,B$ at two. The product
of the local absolute values is at most
$|z b|2^{-p}\le 2^{-\kappa T+o(N)}$. The height is at
most $2^{O(N)}$. Removing any common gcd only reduces
the local product. The rational p-adic Subspace Theorem
puts the pairs in a finite union of fixed lines, impossible
since $|A/B|\to\infty$ and $B\ne0$. This proves normality,
uniformly in the indicated bands. The small numerator b
in (3), instead of the very large G itself, is essential here.

## 4. Summing over depths

At each fixed j the slicing estimate [TOWERS §2 (5)][T]
on the normal rectangles gives, outside $O(\delta N)+o(N)$
integer values of l, a probability on changed bits with the
horizontal and vertical estimates there. The constant in
$O(\delta N)$ is absolute. Indeed the cost for crossing the
cuts is $O((1+N/T)\sqrt T)=o(N)$ at fixed $\theta$.
For bands with less than half their length good in the
slicing estimate, sum the bad lengths, using that the
centers (6) are spaced by one. The loss parameter $\delta$
is arbitrary and fixed. Constants in the changed-bit estimate
are allowed to depend on $\delta$.

This count is **before** any conditioning on ties. For the
first arm $l=d_i-Q_j(x_i)$, the total weight of the discarded
l's, summed over n, is $O_{\eta,C}(\delta N)+o(N)$. Indeed
for any l the sum over n of the binomial probabilities
at $Q_j=d_i-l$ is $O_{\eta,C}(1)$ by the Gaussian binomial
bound for $j\ge\eta N$: the centers
$n-\lfloor t/2\rfloor-j/2$ have spacing one and their
perturbations by $k_i$ are $O_C(\sqrt N)$. Exponentially
small grid comparison errors can be summed separately.
This argument works for arbitrary choices of the depth
errors as a function of n.

On a retained tie use the changed bits in the band to choose
$$
                    m=p-v,\qquad q=i'-(D-l).
$$
Then $T<m<5T$ for large N, $|q-m/2|\ll\sqrt T$, and
the changed bit gives
$\operatorname{dist}(3^{D-l+q}G/2^{v+m},2\mathbb Z)\ge1/2$.
Replacing this test argument by $3^q d^*/2^m$ costs at
most $3N^{10}3^q/2^m=o(1)$ by (4). The sampling probability
obeys [TOWERS §1 (2)][T] because the changes of coordinates
are just translations in the two quantities tested. Hence
for the difference of the two remaining depths, denoted
by $D_j^{\rm gap}$, we have
$$
 \mathbb E\left(|D_{j+6T}^{\rm gap}|-|D_j^{\rm gap}|
                        \mid\text{prefix}\right)
                                \gg_\delta\sqrt T
$$
by the fresh shift estimate there, with the horizon as
in TOWERS §3. Choose $6T<\eta N$. Every other prefix has
nonnegative conditional drift. For each n the total of
the expected increments over j is $O(T\sqrt N)$, since
the terminal expected absolute gap is $O_C(\sqrt N)$ by
the marginal laws and each one-step drift is counted at
most $6T$ times. Thus the left side of (2) divided by
$N^2$ is at most
$$
           O(\eta)+O_{\eta,C}(\delta)
                         +O_{\delta,C}(\sqrt\theta)+o(1).
$$
Let N increase, then $\theta,\delta,\eta$ decrease in
that order. This proves (2) and the conditional block claim.
See [NEIGHBORS](NEIGHBORS.md) for iteration and the
distinction between an additive and a multiplicative shift.

[T]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md
[R]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/RELEASE.md
[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/CROSSOVER.md
