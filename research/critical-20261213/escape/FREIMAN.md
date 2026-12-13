# An optional stronger doubling consequence

**Proposed corollary using a recent external theorem.** In [DOUBLING](DOUBLING.md)
one can improve (2) to
$$
       J\le M^{1-\delta}\quad\Longrightarrow\quad
       K\gg_\delta
       \frac{\log M}{\log\log M\,(\log\log\log M)^2}
$$
for any fixed positive orbit start and sufficiently large $M$.
Here $K=|H+H|/|H|$ counts doubling of the actual even dates.
The elementary restriction (1) of DOUBLING is independent of this input.

Use [Raghavan, arXiv:2512.11217v2, Theorem 1.4 and Definition 2.6](https://arxiv.org/pdf/2512.11217v2).
For $f=C\log(3K)\log\log(3K)$ with an absolute constant $C$,
$H$ lies in at most $\exp(f)$ translates of a convex progression $P$
of dimension at most $f$ and size at most $\exp(f)J$. The finite subgroup
in the theorem is trivial in the integers. Thus some $B\subseteq H$ in
one translate has $|B|\ge J\exp(-f)$.

For $k=\lceil\log_2 M\rceil$ we have
$$
        |k(B-B)|\le(4k+1)^f\exp(f)J.
$$
Indeed $P$ is the homomorphic image of the lattice points in an
origin-symmetric convex body $Q$. Take a maximal set of lattice points
in $2kQ$ whose translates of $Q/2$ have disjoint interiors. There are
at most $(4k+1)^{\dim Q}$ by volume. Their translates of $Q$ cover
all the lattice points in $2kQ$, giving the bound after projection.

Take $l=\lceil f+\log K+1\rceil$ and $X\subseteq H$ maximal with
the translates $B+\sum_{x\in S}x$ pairwise disjoint over
$S\subseteq X$, $|S|\le l$. For $m=|X|\ge l$ we have
$$
       (m/l)^l|B|\le\binom ml |B|\le |(l+1)H|\le K^{l+1}J
$$
using the minimal-growth bound of DOUBLING. Hence $m\le eKl$,
also true for $m<l$. On adjoining any $h\in H\setminus X$ one gets
an intersection between a translate using $h$ and one omitting it.
Two translates both using $h$ would already intersect after
subtracting $h$. Consequently every element of $H$ is in $B-B$
plus a sum of at most $2l$ signed elements of $X$.

As in (4) of DOUBLING, counting multisets of signed elements gives
$$
   M+1\le 2t_0 (4k+1)^f \exp(f)J\binom{2kl+2m}{2m}.
$$
The log of the last factor is
$O(Kl\log(e(1+k/K)))$ by $m\le eKl$ and monotonicity.
If $K\le c k/(\log k(\log\log k)^2)$ for fixed $0<c<1$,
then $f,l=O(\log k\log\log k)$ and the last log is $O(ck)$
with absolute implied constant once $k$ is large enough in terms
of $c$. Indeed $u\log(e(1+k/u))$ is increasing and at the stated
cutoff its logarithmic factor is at most $3\log\log k$ eventually.
The remaining prefactor has log $o(k)$. Taking $c$ small in terms of
$\delta$ contradicts $\log(M/J)\ge\delta\log M$, as required.
