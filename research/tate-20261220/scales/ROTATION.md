# A single interval on an irrational rotation

**PROPOSED written corollary.** No escaping positive orbit can
have an eventual parity sequence of the form
$$
          b_i=\mathbf1_I(\{\theta+i\alpha\}),
$$
where $\alpha$ is irrational and $I$ is a half-open interval of
the circle. This includes the binary differences of consecutive
floors of $\theta+i\alpha$ for $0<\alpha<1$. No Diophantine
condition on the rotation or initial angle is imposed. Start
at the beginning of the proposed tail. Write $\|t\|$ for
distance to an integer. The constant words are immediate from
[Dictionary](DICTIONARY.md), so let the length $l$ lie in $(0,1)$.

## Very good rational approximations

Suppose $\inf_{q\ge1}q\|q\alpha\|=0$. Take a sequence of reduced
fractions $a/q$ with $q\to\infty$ and
$\eta=q^2|\alpha-a/q|\to0$. Reduction only improves this
quantity, and irrationality forces unbounded denominators.

Fix $D$ as in Dictionary for $b=4$ and length ratio $1$.
For each $0\le j<D$ and $0\le i<q$, the point at date $jq+i$
is within $D\eta/q$ of $\theta+ia/q$ on the circle. The latter
$q$ points form an equally spaced grid. Eventually at most one
grid point lies within this distance of each endpoint of $I$.
Thus all the first $D$ blocks of length $q$ agree outside the
same at most two positions. They use at most four words.
This contradicts Dictionary.

## Bounded quality of approximation

Otherwise $c=\inf_{q\ge1}q\|q\alpha\|>0$. Any $N$ consecutive
points on the rotation meet every open arc of length larger
than $(1/c+2)/N$. Indeed among $0,\alpha,\ldots,N\alpha$ two
lie in the same one of $N$ equal intervals. This yields a
reduced fraction $a/q$ with $q\le N$ and
$|\alpha-a/q|\le1/(qN)$, whence $q\ge c N$. The first $q$
points of the segment shadow a translated $q$-grid within $1/N$,
proving the claim.

A substring of length $m$ and period $p\le m/2$ forces $m-p$
consecutive rotation points to miss the symmetric difference of
$I$ and $I-p\alpha$. It contains an open arc of length
$\min(l,1-l,\|p\alpha\|)$ by direct intersection of the two
arcs. Consequently
$$
     \min(l,1-l,c/p)\le(1/c+2)/(m-p).
$$
This forces $p\gg m$ for large $m$, hence bounded powers. Yet
the length-$n$ words have at most $2n$ possibilities since the
$2n$ translated endpoints divide the circle into that many
half-open arcs with constant word. This contradicts
[Factors](FACTORS.md).
