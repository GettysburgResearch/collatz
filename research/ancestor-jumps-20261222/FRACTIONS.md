# A thin set of possible limiting fractions

**PROPOSED.** Put $R_n=|A_n|/|G_n|$, the fraction of growth
survivors which are also least ancestors. This note combines
[Sizes](SIZES.md), [Count](COUNT.md), [Transfer](TRANSFER.md) and
[Loss](LOSS.md). The exact normalization in [Root](ROOT.md)
has an observable consequence.

**Claim.** The set of subsequential limits of $R_n$ is a compact
subset of $(0,1]$ with at least two points and upper box dimension
at most $1/2$. In fact it can be covered by $O(\delta^{-1/2})$
intervals of length $\delta$ for every $0<\delta<1$.
The empirical distributions of the fractions converge weakly to a
nonconstant law supported on this set. In particular the limiting
law is singular with respect to Lebesgue measure. This allows atoms.
Neither the exact dimension nor absence of atoms is claimed.

## 1. Cancellation of the leading jumps

The plain growth analogue of [Sizes (1)](SIZES.md) is
$$
       F_G(x)=\kappa\sum_{r\ge1}\rho^{r-x}U^+(r-x).
$$
Indeed use Walk (2) with the polynomial error in Bridge (2), multiply
by $\rho^s$ and sum. If $N_n$ is the positive word count, then
$2^{-Hn}N_n=n^{-3/2}F_G(x_n)+O(n^{-2})$, with $x_n=\{pn\}$.
The count for $G_n$ differs only by exponentially negligible small
launches after this normalization. Both $F_G$ and $F_A=c_\infty F$
are bounded above and away from zero. Consequently
$$
          R_n=R(x_n)+O(n^{-1/2}),\qquad R=F_A/F_G.                \tag{1}
$$

The downward jump of $F_G$ at $x_n$ is exactly
$\kappa 2^{-Hn}N_n$. To see this use Sizes (2)–(3) with $C$ in
place of $M$. The maximum suffix has length $n$ on positive
$n$-letter words with earlier past under $\eta$ by Walk §2.
Their weighted mass is $\sum_w P(w)\rho^{\sigma(w)}=2^{-Hn}N_n$.
Equivalently sum the individual renewal atoms directly.

Thus **both** profiles have relative jumps
$\kappa n^{-3/2}+O(n^{-2})$. Taking the ratio cancels the first term, giving
$$
       |R(x_n-)-R(x_n)|\ll n^{-2},\qquad n\ge1.                 \tag{2}
$$
There is no other source of variation inside $[0,1)$.
For detail, write the ratio using $f=\rho^x F_A(x)$ and
$g=\rho^x F_G(x)$. Both are decreasing pure step sums, so on any
interval the variation of $f/g$ is at most a constant times the
sum of their variations by the positive lower bound for $g$.
Its variation measure is therefore supported on their countable
set of atoms. Its mass at each point is the absolute jump of the
ratio, not the sum of the two individual jump sizes.

## 2. Cover and distribution

Partition $[0,1)$ at $x_1,\dots,x_N$ into half-open intervals,
including each left endpoint. Right continuity puts the large jumps
outside each interval's internal variation. By (2) the sum of the
diameters of the images is bounded by
$C\sum_{n>N}n^{-2}=O(N^{-1})$. Enclose each image in its closed
interval hull. Their union also covers the closure of the range,
and needs at most $O(N+1+1/(N\delta))$ intervals of length $\delta$.
Choose $N=\lceil\delta^{-1/2}\rceil$.

By density of every tail of the irrational rotation, each right-hand
value is approached along a subsequence. Therefore (1) identifies
this closed range with the full set of subsequential limits. By
equidistribution and bounded variation, for every continuous test
function $h$ on $[0,1]$,
$$
            \frac1N\sum_{n=1}^N h(R_n)
                   \longrightarrow \int_0^1 h(R(x))\,dx.
$$
Every neighborhood of a range value has preimage of positive length
by right continuity. Thus the support is the whole closed range,
which is nontrivial by Loss (2). This gives the claimed singular
law. A finite plot of the fractions would not establish this covering
estimate.

## 3. Consequence at finite resolution

At the resolution of the counting error this also predicts a bound
on how many bins the actual fractions can occupy. For any large integer
$N$, bin $[0,1]$ at width $N^{-1/2}$. Then
$$
        \#\{\lfloor\sqrt N R_n\rfloor:n\ge N\}=O(N^{1/4}).
$$
Indeed (1) places each point within a fixed multiple of one bin width
of the closed range. Apply the cover above with $\delta=N^{-1/2}$,
enlarging each covering interval by that same multiple at both ends.
This is a bound on the entire tail of the sequence. The argument
does not give a small implicit constant at accessible horizons.
