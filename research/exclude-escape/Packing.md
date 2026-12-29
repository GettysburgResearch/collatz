# Zero or infinity for packing measure of the whole closed set

**Explore · PROPOSED, source-qualified written proof.** For
the positive shortcut $T(2u)=u,T(2u+1)=3u+2$, take either

* the closed set K of first-visit log residuals at an
  individual odd integer b prime to three, exactly as
  in [Shape](Shape.md), or
* the closed set K of $\log_2 U$ over all starts in any
  **nonempty** union of escaping components, as in
  [Endset](Endset.md).

Take the corresponding ordinary unnormalized natural
measure $\lambda$. In both cases it has positive mass
and is supported on K. We use [Envelope](Envelope.md),
[Content][content] and [Endset](Endset.md), with the
inputs stated there. All exceptional starts are included
in forming K.

For the ordinary phase modulo one, infinite packing
measure at the base gauge $r\sqrt{\log(1/r)}$ on
every positive-mass Borel set is already in
[Palm (2)][palm] using [Track][track]. Our concern here
is the transition across smaller gauges, including the
upper bound on the full closed sets.

For positive continuous nonincreasing $\psi$ on $[1,\infty)$
use the gauge
$$
         g(r)=r\sqrt{\log_2(1/r)}\,\psi(\log_2(1/r))
                                 \qquad(0<r\le1/2).
$$
It increases with r and tends to zero at zero. Use disjoint
balls centered in the specified set, charging g of the
**diameter**. Denote by $\mathcal P^g_0$ the limit of
supremal packing costs as the diameter cap decreases to
zero, and by $\mathcal P^g$ the packing measure given
by infimal sums of $\mathcal P^g_0$ over countable covers.

**Theorem.**
$$
 \boxed{\displaystyle
    \mathcal P^g(K)=
      \begin{cases}
       0,&\sum_{k\ge0}\psi(2^k)<\infty ,\\
       +\infty,&\sum_{k\ge0}\psi(2^k)=\infty .
      \end{cases}}
$$
In the first case even the premeasure is zero. In the
second, every set of positive outer $\lambda$-mass has
infinite packing measure. In particular K then has
non-$\sigma$-finite packing measure.

**Proof.** For $N=2^k$ group the balls with diameters
$d$ satisfying $N\le\log_2(1/d)<2N$. Their total length
is at most $|V_{2^{-N}}(K)|\ll1/\sqrt N$ by Content or
Endset. Thus the total cost of this group is
$$
        \sum_d g(d)\le\sqrt{2N}\,\psi(N)\sum_d d\ll\psi(N),
$$
counting all balls with multiplicities. A diameter cap
$2^{-2^j}$ allows only groups $k\ge j$. Summability
gives the first conclusion.

Suppose instead the series diverges. At almost every z,
by Envelope (1)–(2), for any fixed $\epsilon>0$ there
are arbitrarily small r with
$$
      \lambda(B(z,5r))\le 6\lambda(B(z,r))
                      \le\epsilon g(r)\le\epsilon g(2r).
$$
In particular we need no doubling assumption on g.
Given a set E of positive outer mass, retain its points
with this property, losing no outer mass. For any positive
diameter cap choose such balls centered on the retained set
and of smaller diameter. By the five-times covering lemma
a disjoint subcollection has fivefold enlargements
covering the retained points. Thus
$$
          \lambda^*(E)\le\epsilon\sum_i g(2r_i).
$$
Since $\epsilon$ was arbitrary, $\mathcal P^g_0(E)$ is
infinite. Every countable cover of E has a member of
positive outer mass. This gives the result for
$\mathcal P^g$ and rules out a countable cover by sets
of finite packing measure.

For example the gauge
$r\sqrt n / \log(2+n)$ gives the second case, and replacing
the log denominator by any power greater than one of it
gives the first. This statement does not establish whether
any escaping set exists.

[content]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/CONTENT.md

[palm]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/PALM.md
[track]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/TRACK.md
