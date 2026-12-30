# Exact exponential growth of the binary endpoint table

**Explore · PROPOSED.** This is a statement about a finite table of the
ordinary shortcut $T(2u)=u$, $T(2u+1)=3u+2$, including $T(0)=0$.
It needs no hypothesis on convergence or on the distribution of
ordinary labels. The connection to the **rank** of section sequences
follows for nonconstant component labels from
[Drift](Drift.md) and [Isolation](Isolation.md), or under
the additional pair-law input in [Labels §2](Labels.md).
The entropy argument takes inspiration from [PR 230, PADIC][P]
but uses fixed blocks, a common multiplier, and only Shannon
entropy. We include the argument.

For $0\le k\le n$ let
$$
 w(n,k)=\#\{T^n c:0\le c<2^n,\ Q_n(c)=k\},\qquad
 w_n=\sum_k w(n,k).
$$
The count $Q_n$ is the number of odd departures before date n.
For every sequence of k with $k/n\to u\in[0,1]$,
$$
 \lim_{n\to\infty}\frac1n\log_2 w(n,k)
                    =\min(H_2(u),u\log_2 3).                      \tag{1}
$$
Consequently $w_n=2^{(\theta+o(1))n}$, where
$\theta=H_2(u_*)\simeq0.96538444$ and $u_*\simeq0.60908977$
is the crossing in [Labels §3](Labels.md). The upper bounds there
apply directly. We prove the lower bound at every fixed interior
slope. The endpoints follow from $w(n,k)\ge1$.

## 1. A homogeneous digit calculation

All entropies in this section are in base three. For a 3-adic random
variable X let $H_l(X)$ be the entropy of its residue modulo $3^l$,
and $h_i=H_{i+1}-H_i$ the conditional entropy of digit i. Multiplication
by a trit unit preserves all of these. For independent X,Y the
inequality $h_i(X+Y)\ge h_i(X)$ follows by conditioning also on the
two separate residues through digit $i-1$. The carry is fixed, and
adding the independent next digit cannot decrease entropy. The same
argument works for a whole block of q digits, using the cyclic
additive group of order $3^q$.

Fix positive integers q and s. Let the $A_j$ be independent uniform
choices from a fixed finite set of M distinct trit integers. Put
$$
 r=3^q/2^s,\quad S_m=\sum_{j<m}r^j A_j,\quad
 X=\sum_{j\ge0}r^j A_j .
$$
Assume that for some fixed integer $B>q$ all $M^m$ words give distinct
values of $S_m\bmod 3^{Bm}$ for every sufficiently large m. Then
$$
           \lim_l H_l(X)/l=\min(1,(\log_3 M)/q).                 \tag{2}
$$

Indeed $X$ has the law of $A_0+rX'$ with an independent copy $X'$.
It follows that $h_{i+q}(X)\ge h_i(X)$. Each phase modulo q thus
has a limit, and $H_l(X)/l$ tends to the average D of those q limits.
We have $D\le1$ and $D\le(\log_3 M)/q$, since $X\bmod3^{qm}$
uses only m choices.

Suppose $D<1$. **Every** q-digit block has conditional entropy at
most $qD$, as the sum of one digit from each phase, bounded by
their limits. Here conditional entropy means the average over the
earlier digits. For any fixed $\delta\in(0,1)$, any independent Y
with $H_l(Y)\ge\delta l$, and any trit unit v, we claim
$$
               H_l(vX+Y)\ge H_l(X)+c_\delta l                     \tag{3}
$$
for all sufficiently large l, with $c_\delta>0$ independent of Y,
v and l. At least $\delta l/2$ digit positions have
$h_i(Y)\ge\delta/2$. Drop the last $q-1$ positions, then select
disjoint q-blocks beginning at at least $(\delta l/2-q)/q$ of
the remaining positions.

At each selected position condition separately on the two pasts.
With probability bounded below depending only on D, the conditional
block law of $vX$ has entropy at most $q(1+D)/2$, by the upper
bound on its average. With probability bounded below in terms of
$\delta$, the first digit of the conditional Y-block has entropy
at least $\delta/4$. These events are independent. For any two laws
with these properties the entropy of their convolution on
$\mathbb Z/3^q$ exceeds the first law's entropy by a **uniform**
positive amount. Indeed equality would force all translates by the
second support to agree, by strict concavity. Two of its support
elements differ by a unit, which generates the group. This forces
the first law uniform, a contradiction. Compactness of the finite
probability simplices gives uniformity. Summing the gains over
selected blocks and using individual digit nondecrease elsewhere
proves (3).

Now suppose also $qD<\log_3 M$. Condition on
$R=S_m\bmod 3^{qm}$, represented from zero. Above this residue X
has conditional tail law
$$
      Y_R+2^{-sm} X',\qquad Y_R=(S_m-R)/3^{qm}\ \mid\ R,
$$
where $X'$ is independent. With $l=(B-q)m$ the average entropy
$\mathbb E_R H_l(Y_R)=m\log_3 M-H_{qm}(X)$ is bounded below by
a positive multiple of l. Thus a positive fraction of the R mass
has $H_l(Y_R)\ge\delta l$ for some fixed $\delta>0$. Applying (3)
there, and the nondecrease elsewhere, gives
$$
             H_{Bm}(X)\ge H_{qm}(X)+H_l(X)+c m
$$
for some fixed $c>0$. This contradicts convergence of the rate to
D and proves (2).

## 2. Apply the digit calculation to parity words

Choose $1\le q<s$. A length-s word e of weight q acts formally
on a starting value by
$$
                 x\longmapsto r x+A_e,\qquad
 A_e=2^{-s}\sum_{j:e_j=1} 2^j3^{\#\{i>j:e_i=1\}} .
$$
There are $M=\binom sq$ choices. For m composed words the translation
is $S_m$ with the last word outermost, and the choices give
$M^m$ distinct rationals. In fact $2^{sm} S_m$ is an integer and
the location of the first differing bit of two concatenations
determines the valuation at two of the numerator difference. At
that position exactly one term occurs with odd coefficient and
the earlier terms agree by equality of the total weights. These
numerators lie in $[0,2^{sm}3^{qm})$, so any $B>q+s\log_3 2$
gives the separation required in §1.

By the parity bijection each concatenation is realized by a
representative in $[0,2^{sm})$. Its ordinary endpoint modulo
$3^{qm}$ is precisely $S_m$ modulo $3^{qm}$. This is also the
residue of X to that depth. Entropy is bounded by log support
size, hence the endpoint **residues** of these concatenations
number at least
$$
               2^{m(\min(q\log_2 3,\log_2\tbinom sq)-o(1))}
$$
as $m\to\infty$ with q,s fixed.

For the general sequence $k/n\to u\in(0,1)$ fix large s and
$q=\lfloor su\rfloor$. Take
$m=\min(\lfloor k/q\rfloor,\lfloor(n-k)/(s-q)\rfloor)$.
Append a fixed word of the remaining length and weight. It
preserves distinctness of residues when the modulus is raised by
the remaining weight, because differences are multiplied by
$3^{k-mq}/2^{n-ms}$. This argument works on formal translations,
and the enlarged words again have honest binary representatives.
Now $ms/n$ tends to $\min(su/q,s(1-u)/(s-q))$, itself tending
to one as s grows. Taking s to infinity proves (1) by the
binomial entropy estimate. Maximizing the exponent and using
the polynomial number of possible weights gives the stated
rate for $w_n$.

This counts distinct reachable endpoints of changing finite words.
It gives no uniform mass on their trit addresses and no conclusion
about the parity word of one fixed integer.

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/PADIC.md
