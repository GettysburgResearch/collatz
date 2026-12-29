# A square-integrable inverse law with fixed block totals

**Explore · PROPOSED.** The proof is split between this file,
[Errors](Errors.md) and [Packing](Packing.md). It adapts
[Cheng, Fang, Ma and Zhang, arXiv:2612.33422v1, §§6–9][cfmz] to
a ternary Fourier problem. Their real Bernoulli convolution theorem
does not state the result here. The adaptation uses a different
clock for anticipating sparse errors, the real size of a residue.
A row estimate uses [Cone](Cone.md) with random deletion. The
arithmetic input is the Subspace Theorem. [OptimalSupply](OptimalSupply.md)
explains the application to ordinary positive Collatz paths.

## 1. Fixed total per block

Fix positive integers $b,u$ and a set $\mathcal D$ of $M$ distinct
words $(g_1,\ldots,g_b)$ of positive integers of total $u$. Assume
$$
                  M>3^b .                                        \tag{1}
$$
Write $P=3^b$, $Q=2^u$, $\beta=Q/P$. We have $Q>P$ by counting
compositions. Sample an infinite sequence of independent uniform
words from $\mathcal D$. Concatenate and write $S_i=\sum_{j\le i}g_j$.
The proposed conclusion is
$$
 \operatorname{Law}\left(\sum_{i\ge1}3^{i-1}2^{-S_i}
                          \text{ in }\mathbb Z_3\right)
                       \text{ has an }L^2\text{ density}.        \tag{2}
$$
The reference is additive Haar probability. We do not claim a
positive essential infimum, equivalence to Haar on the units, or
absolute continuity near the entropy threshold for *geometric* gaps.

For one word write $c=\sum_{i=1}^b3^{i-1}2^{u-S_i}$, an integer.
These digits are distinct, by binary decoding as in [Cone §2](Cone.md).
Translate all digits by subtracting their minimum and divide by
the gcd of the differences to get a set $A$ containing zero, of gcd
one. The sum in (2) is an affine image of
$$
                   X=\sum_{j\ge1}P^{j-1}Q^{-j} A_j ,
$$
with $A_j$ independent, uniform on $A$. Multiplication by a nonzero
integer and translation preserve the existence of an $L^2$ density
on $\mathbb Z_3$ because the image is a coset of an open subgroup
of finite index. For **every** $d$, distinct digit words of length
$d$ give distinct integers
$$
                  \sum_{j=1}^d P^{j-1}Q^{d-j} A_j.              \tag{3}
$$
Indeed undoing the digit normalization recovers the numerator
for the concatenated gap word at fixed length and total. These
integers lie in $[0,C Q^d]$ since $Q>P$.

## 2. Fourier paths

Use $e(t)=\exp(2\pi i t)$ and $f(t)=M^{-1}\sum_{a\in A} e(a t)$.
Choose $\epsilon\in(0,1)$ so small that
$$
        \lambda=\epsilon+(1-\epsilon)/M<1/P,\qquad
        G(t)=\epsilon+(1-\epsilon)|f(t)|^2,\qquad F=-\log G .
$$
We use natural logarithms here and in Errors and Packing.
The function $F$ is smooth, nonnegative and periodic, $F(0)=0$.
There is $c_0>0$ with
$$
             |f(t)|^2\le G(t)\exp(-c_0\|t\|^2),                 \tag{4}
$$
where $\|t\|$ is the distance to an integer. Indeed $1-|f|^2$
vanishes only at integers by the gcd normalization and has a
strictly positive second derivative there since the digits vary.

A path of length $n$ with specified start $z_0$ in $\mathbb R/\mathbb Z$
has the successive constraints
$$
                     P z_j=Q z_{j-1}\pmod1 \quad (1\le j\le n).
$$
There are $P^n$ paths. Using any real lift of $z_0$, they are
parametrized once each by
$$
         z_j=Q^j(z_0+h)/P^j\pmod1,\qquad 0\le h<P^n,\ h\in\mathbb Z.
$$
For $z_0=0$ their products $\prod_{j=1}^n f(z_j)$ are the Fourier
coefficients of $X\bmod P^n$. Indeed a character with numerator
$l$ evaluates digit $i$ at $lQ^{-i}/P^{n+1-i}$ with inverses taken
modulo powers of $P$. Set $j=n+1-i$ and $h\equiv lQ^{-n-1}\pmod{P^n}$.
The new characters relative to level $n-1$ are exactly those with
$z_1\ne0$.

We first prove the following uniform estimate, including arbitrary
starts. For every $\xi>0$ there is a finite $C_\xi$ with
$$
          \sum_{\text{paths from }z_0} \prod_{j=1}^n G(z_j)
                       \le C_\xi\exp(\xi n).                     \tag{5}
$$
This will serve as input for [Packing](Packing.md).

## 3. Deleting digits independently

Use a random mask $D$ of length $n$, with independent deletions of
probability $\epsilon$. For fixed $D$ put zero at each deleted
digit, using independent uniform digits elsewhere. Write $\mu_D$
for the law of the first $n$ terms of $X$ projected modulo $P^n$.
Use counting measure in all finite norms. Put
$$
              E_D=\|\mu_D\|_2^2,\qquad E(n)=\mathbb E_D E_D .
$$
The left side of (5) is at most $P^n E(n)$. Expand the product
using the same mask on two independent digit samples. Summing
over $h$ gives zero unless
$\sum_{j=1}^n Q^j P^{n-j}(A_j-A'_j)\equiv0\bmod P^n$.
In that case the absolute value is $P^n$ even with the shift $z_0$.
Reverse the digits and the mask and cancel the common unit to get
the collision in (3) modulo $P^n$. Reversing the iid mask preserves
its law.

For a split into masks $D_1,D_2$ of lengths $d,m$,
$$
             E_{D_1D_2}\le E_{D_1}E_{D_2} .
$$
Given the first residue modulo $P^d$, the rest is a mixture of
translates of a fixed unit multiple of $\mu_{D_2}$. Take norms
over disjoint first residues. Thus $E(n)$ is submultiplicative.
Let $p=\lim_n(\log E(n))/n\in[-\log P,0]$. Suppose for contradiction
$p>-\log P$.

## 4. A convolution estimate averaged over the mask

For each $\alpha>0$ and all sufficiently large $m$, uniformly for
probabilities $\nu$ modulo $P^m$ with $\|\nu\|_\infty\le 3^{-\alpha m}$,
we claim that for some $c=c(\alpha)>0$,
$$
                \mathbb E_D\|\mu_D*\nu\|_2^2
                         \le e^{-cm} E(m).                       \tag{6}
$$
Unit multiples of $\mu_D$ give the same bound by change of
variables. The averaging here is important. A fixed mask need
not have this estimate.

For fixed $D$ of length $m$, use $R_D=\mu_D^2/E_D$. Read trits
least significant first. Fix $h$ and divide the $bm$ trits into
consecutive windows of length $bh$ with possibly shorter
end pieces. Use every offset modulo $bh$. At a prefix node,
write $v,r$ for the next-window conditional laws under $\mu_D,R_D$.
Call a full window flat if $\max r\le 2P^{-h}$. For any $\rho>0$
we can choose $h$ so large that paths with at least $\rho m/h$
flat windows at any one offset have
$$
                 \mathbb E_D [E_D R_D(\text{such paths})]
                                \le e^{-c' m}E(m)                \tag{7}
$$
for all large $m$, with $c'>0$.

To prove it, use the ratio $\mu_D[z]/R_D[z]^{1/2}$ of prefix
masses, starting at one and ending at $\sqrt{E_D}$ on sampled
paths. Under $R_D$ the expected factor of change at a node is
$\sum r^{1/2}v\le\|v\|_2$, and on flat nodes is at most
$\sqrt2 P^{-h/2}$. In a full window let $D'$ consist of the
complete base-$P$ digits inside, so $|D'|\in\{h-1,h\}$.
We have $\|v\|_2\le \sqrt{E_{D'}}$ by exposing previous digits,
including any crossing the left boundary, then projecting
through the end of these complete digits. The prefix was already
determined by the exposed digits. The projection is an injective
shifted embedding of a unit multiple of $\mu_{D'}$ for each
exposed choice. Projection cannot decrease the norm, and mixtures
preserve the upper bound. This is the complete-block estimate of
[Cone §4](Cone.md).

Choose a constant $t>0$ with $2t-\log P<p$. If $L$ counts the
flat windows at the chosen offset, successive conditioning gives
$$
 \sqrt{E_D}\,\mathbb E_{R_D} e^{thL}
          \le\prod_{\text{full windows}}
                     (\sqrt{E_{D'}}+e^{th}\sqrt2 P^{-h/2}).
$$
Use a factor one at incomplete ends. Square and average over $D$.
Independence of the disjoint interior masks bounds the result by
a product of factors at most $2 E(|D'|)+4 e^{2th}P^{-h}$, each
$\exp(ph+o(h))$. For fixed large $h$, Markov's bound for
$L\ge\rho m/h$, using the square of its exponential-moment
bound and $E(m)=e^{pm+o(m)}$, proves (7) after summing offsets.

Here are the remaining details to apply the tree estimate in
[Cone §4](Cone.md). Take $0<\alpha\le b$, as larger $\alpha$
is vacuous, and $\rho=\alpha/(16b)$. Except for exponentially
small $\nu$-mass, each $\nu$ path has at least $\alpha m/4$
trits where all conditional masses are at most $1-\delta$, for
small fixed $\delta>0$. This follows by the reciprocal square
root estimate there, using $bm$ trits and the bound
$\|\nu\|_\infty\le3^{-\alpha m}$. Assign each retained path to
an offset with at least $\alpha m/(8bh)$ full windows starting
at such a split. Discard the paths of (7) on the other side.
In every retained pair there are at least $\alpha m/(16bh)$
joint windows with such a split and $r$ nonflat. At each, the
norm of the convolution of $r^{1/2}$ with the $\nu$ conditional
window law is bounded by a fixed $\eta<1$. Equality would imply
invariance under a unit shift on the $bh$ trits, contradicting
$\max r\ge 2P^{-h}$. Compactness supplies the uniform gap.

Exactly the child-norm recursion of Cone with $q=2$ now bounds
each retained convolution norm by
$\eta^{\alpha m/(16bh)}\sqrt{E_D}$. It uses the original
conditional laws at interior nodes and deletes only at leaves,
so maximizing children always lead to a retained pair when the
norm is nonzero. Sum over the fixed offsets. By the convolution
triangle inequality the discarded parts cost at most
$\sqrt{E_D}$ times the discarded $\nu$ mass plus
$\sqrt{E_D R_D(\text{discarded})}$. Squaring and averaging proves
(6), by (7).

## 5. Contradiction

Cut at $d=\lfloor\delta n\rfloor$, $m=n-d$ with $\delta>0$
fixed so small that $CQ^d<P^n$ for large $n$. For a fixed prefix
mask, group words by first residue $z$ modulo $P^d$. Write $p_z$
for group mass. The conditional law of the remaining carry modulo
$P^m$ within each nonempty group has distinct atoms for distinct
prefix words, by (3) and the size bound. The continuation is the
convolution of this law with the independent suffix law multiplied
by $Q^{-d}$.

For groups of maximum conditional atom at most $3^{-\alpha m}$
use (6), contributing at most $e^{-cm} E(d)E(m)$ after averaging.
For the others use the trivial convolution estimate. Their total
prefix energy satisfies
$$
 \sum_{\rm others} p_z^2 \le
          3^{2\alpha m}\sum_{w\ \rm prefix}p(w)^2,
$$
where word probabilities are conditional on the prefix mask.
The expectation of the last sum is $\lambda^d$. Since
$\log\lambda<-\log P<p$, choose $\alpha>0$ sufficiently small
after $\delta$. Then $3^{2\alpha m}\lambda^d$ is exponentially
smaller than $E(d)$. We conclude that $E(n)$ is exponentially
smaller than $E(d)E(m)$, contradicting the limit defining $p$.
Thus $E(n)=P^{-n} e^{o(n)}$ and (5) follows.

## 6. Square summation

Use the centered lifts $z_j\in[-1/2,1/2)$ of a path from zero.
Put $k=\#\{0\le j<n:Pz_{j+1}-Qz_j\ne0\}$. Among paths with
$z_1\ne0$, [Errors §2](Errors.md) gives
$\min k/\log n\to\infty$. Also
$k\le 2(P+Q)^2\sum_{j=1}^n |z_j|^2$ by the triangle inequality
at a nonzero error. By [Packing (1)](Packing.md) applied to (5),
for any $t>0$ the sum of $\prod G(z_j)$ at fixed $k$ is at most
$C_t e^{tk}$. With $t<c_0/(2(P+Q)^2)$, (4) gives exponential
decay in $k$ of the sum of $\prod |f(z_j)|^2$.

Summing over $k$ bounds the square Fourier sum of the new
characters at level $n$ by $O_A(n^{-A})$ for every $A>0$.
The series in $n$ converges. By Parseval, the cylinder densities
of $X$ are bounded in $L^2$ and hence converge to an $L^2$
density. This proves (2), subject to Errors and Packing.

[cfmz]: https://arxiv.org/html/2612.33422v1
