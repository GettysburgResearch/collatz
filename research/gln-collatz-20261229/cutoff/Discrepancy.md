# Uniform mean on both sides of the full-halving measure

**Explore · PROPOSED · source-qualified.** For $\sigma_n$ and
$p_n$ of [Halving](Halving.md) we prove, for every $B>0$,
all $X\ge2$, and every interval $I\subset[-X,X]$,
$$
       \left|\sigma_n(I)-p_n\operatorname{length}(I)\right|\ll_B X(1+\log X)^{-B}                 \tag{D1}
$$
where the left means the absolute difference between the
mass and $p_n$ times the length. The constants are uniform in
$n\ge1$. We use the uniform convergence of the strict row in
[PR 266, Representatives (1)][rep], with its PR 246 inputs.
In the unrestricted comparison there one removes exceptional
addresses. Here the restriction to a full halving leaves
**no exceptional addresses**. In particular (D1) is for
the unbounded mass itself. The permitted interval is inside
a box at zero. We make no translation-uniform claim far from
the origin.

## 1. The signed side

At each integer y the inverse word contributes at $u=y-Z_n$
with weight $A_n$ exactly when $Z_n\equiv y\bmod3^n$ and the
word is retained. Indeed its start $x=(y-Z_n)/A_n$ is the
corresponding integer of the binary class, and $u=A_nx$.
The trit residue is a unit, so $y\ne0$. Before applying the
full-halving condition each x and grade can have a partial
last gap, counted separately.

There is an absolute constant C such that every retained path
has
$$
       C^{-1}|y|\le |u|\le C|y|,\qquad
       A_n\le C|y|/|x|.                                          \tag{D2}
$$
This holds also for any nonempty inverse prefix of the path.
For positive y this follows from Halving §1 with the correction
bound along a simple path. For negative y every nonempty
suffix has multiplier at most $1/2$, so every earlier state
has absolute value at least $2|y|$. In particular there is no
repetition, as a repetition would make y periodic with a
complete final lap of multiplier **greater** than one by the
negative sign of y and positivity of its lap intercept.

Here is a short justification of the negative correction bound.
Use the calculation of [Packing §§1–2](../critique/Packing.md)
on a finite simple negative trajectory with $u_i=1/|x_i|$
and $c=7$ there. The normalized inverse height ratio at an
odd step is $2/(3-u_i)$, so the dominating forward update
of (C55) can use $3(z+1)/2$ without a floor assumption.
Even steps are unchanged. The positive part at a nonterminal
date stays below c, by the one-step test. Integrate the
survival upper as in (C54)–(C55), now with horizon k on the
octave $[2^k,2^{k+1})$ of magnitudes, $k\ge1$. Every k-bit
parity word occurs exactly once on that signed octave, with
weight $u_i\le2^{-k}$. Dropping the trit restriction, the
contribution to the charges from dates with k further steps
is at most the integrated fair survival $Z_k$ there. We have
$\sum_{k\ge1} Z_k<\infty$ by the log drift in Packing §3,
since the first value above seven is at most twelve.
At an omitted date with r remaining steps, $k>r$, so
$u_i\le2^{-r-1}$. These omitted charges are summable. The
single possible state of magnitude one costs at most eight.
Hence $\sum_{\rm odd}1/|x_i|=O(1)$, giving the lower bound
on $\prod_{\rm odd}(1-1/(3|x_i|))$ and therefore (D2).

We need one more consequence of the full halving. On **one**
forward path, for a fixed $Y\ge1$, only $O(1)$ dates ending at
$Y\le |y|<2Y$ can have a full halving. For any two such dates
the later one has magnitude less than the earlier one divided
by $1.04$, by the last observation in Halving §1.

## 2. Splitting at a minimum with an initial offset

Let $\lambda=7/4$, $\gamma=\log_2 3$. Let $H_j(y)$ and
$\mathcal H_j^y$ be the mass and the measure of intercepts
from words of length j legal at y with $s_i\ge\lambda i$
on all prefixes, weighted by $A_j$. At zero length use
mass one at zero. The measures have uniformly bounded support
since $3/2^\lambda<1$. We use from Representatives
$$
        \sup_{j,y}H_j(y)<\infty,\qquad
        \|H_j-H_k\|_\infty\ll_B (1+k)^{-B}\quad(j\ge k).
                                                                    \tag{D3}
$$

Cut at the **first** minimum on $0\le i\le n$ of
$$
                s_i-\lambda i-\mathbf1_{i>0}.
$$
At cut zero the first gap can be decreased by one. The
resulting word is exactly a strict-row word as in (D3) at
$2y$, and conversely. This contributes $H_n(2y)/2$ to the
mass at address y, with bounded intercepts. The initial
offset in the minimum makes this exact despite the extra
one in the full-halving condition.

At a positive cut d take precisely the inverse prefixes
with
$$
 \begin{aligned}
   &s_i\ge1+\gamma i \quad(1\le i\le d),\\
   &s_d<1+\lambda d,\qquad s_d-s_i<\lambda(d-i)
                                             \quad(1\le i<d).
 \end{aligned}                                                    \tag{D4}
$$
Given such a prefix legal at y, write $z=(y-Z_d)/A_d$. Its
contribution to the total mass over this address is
$A_d H_{n-d}(z)$, and the intercepts are $Z_d+A_d B'$
for $B'$ in the strict tail. These statements follow by
concatenating the two words. Note $Z_d\le d/6$. The tail's
ordinary prefix test suffices regardless of slack at the
cut, since $\lambda>\gamma$.

## 3. A uniform estimate on long cuts

For either sign, on $Y\le |y|<2Y$, and for any fixed
$\epsilon>0$, we have
$$
    \sum_{y}\ \sum_{\substack{d\ge1,\ d\ge\epsilon\log_2 Y\\
                        \text{prefix (D4) legal at }y}}
                             A_d \ll_\epsilon Y^{1-c_\epsilon}  \tag{D5}
$$
for some $c_\epsilon>0$. This estimate does not restrict n.
By (D2), $A_d\ll Y/|z|$ and $|z|>1.04Y$.
For any z, its word and target are determined by the
elapsed date $s_d$, and only boundedly many dates contribute
by §1. Thus repeated visits from the same small launch
cannot inflate (D5).

Split z into octaves $X\le |z|<2X$ with $X=2^j$.
By (D4), $A_d^{-1}\le 2^{1+(\lambda-\gamma)d}$, whence
$X\ll Y2^{(\lambda-\gamma)d}$ by (D2). Combining this with
$d\ge\epsilon\log_2 Y$ gives $d\gg_\epsilon j$ for large j.
For the first $k=\lfloor c'_\epsilon j\rfloor$ shortcut bits
of z, with $c'_\epsilon$ sufficiently small, we have $k<d$
and $k\le j$. The first r gaps in forward order have total
less than $\lambda r$ for each $1\le r<d$ by (D4). Hence the
first k bits have at least $\lfloor k/\lambda\rfloor$ ones.
The parity bijection on k binary bits and the binomial tail
bound allow only $O(X^{1-c_\epsilon})$ such z, since
$1/\lambda>1/2$. Their total charge is
$O(Y X^{-c_\epsilon})$. Summing over $X>Y/2$ proves (D5),
enlarging constants for the small octaves. By (D3) the
same order bounds long cuts after adding the strict tails.

## 4. Short cuts are periodic to adequate accuracy

Given X in (D1), let $L=\lfloor(\log_3 X)/8\rfloor$. Take X
large. Restrict to $d<L$ and replace the terminal strict row
of length $n-d$ by its truncation to $\min(n-d,L)$, also
doing so for the zero cut. Let $P(y)$ be this total mass per
address before any real displacements. Its period divides
$3^{2L}$, by prefix legality and projection. At a positive
cut one more trit needed at z costs one more at y past
depth d. The period includes both signed sides.

The sum of prefix weights at depth d on all addresses is
periodic and nonnegative, of mean at most one. Each prefix
word selects exactly one class modulo $3^d$ and contributes
$A_d$ there, with $3^{-d}A_d=2^{-s_d}$. Thus its sum over
$|y|\le CX$ is $O_C(X)$ for $d<L$. By (D3), replacing the
short-cut terminal rows costs $O_{B,C}(X L^{-B})$ in sum
norm on that range, using (D3) with exponent $B+1$ or higher.
The same holds in the mean per address with X removed.

Before discarding the long cuts the exact mean per address
is $p_n$, by trit projection. The mean at cuts $d\ge L$
is exponentially small in L, since such a cut requires
$s_d<1+\lambda d$ for some $d\ge L$ and fair gaps have
mean two and exponential lower tails for that deviation.
Thus $P$ is nonnegative of mean $p_n+O_B(L^{-B})$.

For contributions in I we need only $|y|\le CX$ for some
fixed C by (D2). The total of long cuts on that whole
range is $O(X^{1-c})$ for some $c>0$ by summing (D5)
over dyadic octaves with sufficiently small fixed $\epsilon$,
using $L\ge\epsilon\log_2 Y$. At short cuts the real shifts
are all $O(1+L)$. The endpoint ambiguity on either side,
after replacement by P, costs $O(1+L+3^{2L})$ by the bounded
mean and periodicity. On I itself the sum of P equals its
mean times the length up to $O(3^{2L})$ by the same argument.
This proves (D1), with no dependence on the relative sizes
of n and X.

[rep]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-escape/Representatives.md
