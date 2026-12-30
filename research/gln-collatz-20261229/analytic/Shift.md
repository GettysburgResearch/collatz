# Quantitative pointwise sampling of the shifted densities

**Explore · PROPOSED, SOURCE-QUALIFIED.** This uses
[Segments](Segments.md), the stationary density input of
[PR 229, Density][density], its approximation in
[PR 229, Meshes (12)][meshes], and the exact sampling
identities of [PR 239, Rational][rational] and
[Triadic][triadic], including their stated dependencies.
In particular the stronger size allowance for H here uses
a different argument from [Lifts](../cutoff/Lifts.md).
There is no estimate of the missing absolute mean.

## 1. The estimates

Use the notation of [Uniform](../cutoff/Uniform.md) for the
pointwise stationary densities $D_j$, their sums $B_a(J)$,
the elapsed times $L_j$ on odd inputs and the probability
$\pi_*$. We recall the observation. The shortcut is
$T(x)=(3^e x+e)/2$, $e=x\bmod 2$, including signed
integers and positive rationals of odd denominator.
Let f be the specified stationary real density, zero at
nonpositive arguments. For $z$ an odd signed integer, let
$Q_s(z)$ count odd departures through s steps. Put
$$
    B_a(J)=\sum_{j=1}^J D_j(a),\qquad
    D_j(a)=\sum_{s\ge j}\ \sum_{z\ {\rm odd}:\ Q_s(z)=j}
                              f(z+2^s a).
$$
Set $Q=3^d$, $d\ge1$, $a=b/Q$ with $3\nmid b$,
and let $U_d(J)$ be the average of $B_a(J)$ over the units b.
For every $\eta>0$ and $A>0$, uniformly when
$J\ge Q^{\delta_*+\eta}$, we obtain
$$
      \boxed{\displaystyle
            |B_{b/Q}(J)-U_d(J)|\ll_{A,\eta}
                                J(1+\log J)^{-A}.}                 \tag{S5}
$$
Here $\delta_*=0.8467132\ldots$ is as in Segments.
Consequently [Uniform (U2)](../cutoff/Uniform.md) holds with
that same order of error in this range. A corresponding
statement holds for the **whole vector** in Triadic (4)
as explained below.

For $1\le d\le (\delta_*^{-1}-\eta)\log_3 J$, for any
fixed $\eta>0$, (S5) applies with a possibly different
positive margin. Numerically $\delta_*^{-1}=1.1810374\ldots$.
Thus the mixed-denominator conclusion of Uniform also
extends to that range with dyadic exponent $o(J)$.
A single sequence there with $\limsup B_a(J)/J\ge1$
would prove ordinary convergence by the same comparison.
The new error bound does not supply that lower estimate.

## 2. Transferring the density weights

For p in the segment and cycle experiments of Segments
write $x_j=p/Q+j$, $j\ge0$. Use the possibly nonnormalized
weighted measure of the pair $(p,j)$, multiplying its p
probability by
$$
                   f(x_j)\mathbf 1_{p+jQ\ {\rm odd}}.
$$
Its mass is bounded by a constant, since
$f(x)\ll(1+x)^{-2}$ at $x>0$. We claim that the two induced
measures of $(t_h(x_j),A_h(x_j))$ have difference in
sum norm
$$
                        O_{A,\eta}((1+d)^{-A})                   \tag{S6}
$$
for every A, with $h$ as in Segments. This holds with j
also retained.

Use $p=z+D y$ as there. The parity restriction depends only
on $(z\bmod2^r,y)$ and j. For the density let
$I_{j,y}=j+[y/L,(y+1)/L]$. The argument $x_j$ lies in this
cell. We use the following bound for its oscillation,
$$
   \frac1L\sum_{0\le j\le d^K}\sum_{0\le y<L}
        \Big(\sup_{I_{j,y}} f-\inf_{I_{j,y}} f\Big)
                             \ll_{K,A,\eta} d^{-A}                 \tag{S7}
$$
for any fixed $K,A>0$. For clarity, the uniform pointwise
estimate [Meshes (12)][meshes] gives, at precision
$i=\lfloor(\log_2 L)/2\rfloor$,
$$
     |f(x)-P_i(x)|\ll_N i^{-N},\qquad
        P_i(x)=2^i\Pr(x-2^{-i}<R\le x),
$$
whenever $\lfloor 2^i x\rfloor$ has binary weight at least
$i/3$. Here R has density f. Among the first $d^K+2$
unit intervals there are at most
$O((d^K+2)2^{H_2(1/3)i})$ exceptional dyadic cells of
length $2^{-i}$ by counting their low bits. Each meets
$O(1+L2^{-i})$ cells of our mesh, negligible after division
by L and multiplication by the uniform bound on f. On
the other cells use the approximation with N arbitrarily
large and the variation bound $2^{i+1}$ for $P_i$ as a
difference of two scaled distribution functions. This
gives (S7), including any cells meeting boundary points
by enlarging the exceptional list by neighbors.

Now replace f by the infimum on each cell. On the cycle
the total error is bounded by (S7) since y is uniform.
On the segment use (S3) on each oscillation function of
y, after dividing by a fixed constant, and also the
discarded incomplete period from Segments §2. This adds
only an exponentially small error summed over the
polynomially many j. With the infimum weights, the joint
law transfer follows from the weighted version of (S2),
again summed over j. Finally discard $j>d^K$ in either
experiment with cost $O(d^{-K})$ and take K large.
This proves (S6).

The resolution in (S6) is already fine enough to observe
the complete landing label $Y=A_d(x_j)$ and the entire
elapsed time to this label. All future behavior after that
point is also a function of the observed pair. In particular
for $J\ge d$, (S6) applies to the joint observation of
$(Y,L_d(x_j),L_J(x_j))$, since the starting parity was
restricted to odd.

## 3. A varying deadline

By [Rational (3)][rational], putting $p_s=2^s b\bmod Q$
with the positive representative,
$$
       B_{b/Q}(J)=\sum_{s\ge1}
            \sum_{j:\ p_s+jQ\ {\rm odd}} f(p_s/Q+j)
                            \mathbf 1_{s\le L_J(p_s/Q+j)}.
$$
The unit average has the same expression with an independent
uniform p at each s, by multiplication by $2^s$. One may
retain the individual Y in both expressions and use sum norm
over these labels throughout.

For large d, $J\ge d$. Discard $j>d^K$ in either sum at cost
$O_{K,\eta}(J d^{-K})$. Indeed
$$
          L_J(x_j)\le2J+O(d^2+(d+1)\log(j+2)).
$$
The first d odd states remain below
$(3/2)^d(x_j+1)$ and have denominators dividing Q. Each odd
gap therefore costs $O(d+\log(j+2))$ by clearing the odd
denominator. The remaining integer steps cost at most
$2(J-d)+\log_2 Y$ by the odd recurrence. Sum the resulting
bound against $O((1+j)^{-2})$. On the retained part there
are no contributions past $3J$ for large d.

Partition $[1,3J]$ into $\lceil d^K\rceil$ consecutive
blocks of sizes differing by at most one. Each length
satisfies (S1) with margin $\eta/2$ for large d.
In a block use the first and the last s as constant
deadlines, bounding every term between these two tests.
Apply (S6) with the smaller margin to each endpoint and
any prescribed power. This replaces each block by cycle
averages with total sum-norm error $O(J d^{-K})$ over
all blocks. The difference between the two cycle bounds
has sum norm $O(J d^{-K})$ as well. Indeed the cycle tails
are nonincreasing in the deadline on each Y, with total
initial mass bounded. Their variations summed over disjoint
blocks cost at most that mass, multiplied by the largest
block size. The coordinatewise sandwich therefore gives
the sum-norm comparison claimed with error $O(J d^{-K})$,
including when the labels are retained.

For $d\le(\log_3 J)/2$, [Rational (2)][rational] already
gives error $O(\sqrt J)$. Its proof also works with labels
retained, since it bounds by one the discrepancy of a
single residue count for each fixed odd numerator and
then sums absolute errors. Otherwise $d\gg\log J$ and
the preceding bound with arbitrary K proves (S5).

Subtract the comparison at $J=d$ **as a short initial
sum of size $O(d^2)$**, by the elementary elapsed-time
bound, to obtain the same error at the band from $d+1$
through $d+J$ with $J\ge Q^{\delta_*+\eta}$. More precisely,
apply the comparison at $d+J$ with labels retained and
remove the initial d grades at this elementary cost.
[Triadic (2)–(3)][triadic] identify the resulting label
vector and its exact mean, giving
$$
  \sup_{b\in U_d}\sum_Y\left|W_{d,J}(b,Y)
                   -\pi_*(Y)\frac{L_J(Y)}{2J}\right|
                   \ll_{A,\eta}(1+\log J)^{-A}.
$$
Likewise for $B_a(J)$ remove the initial d grades and
replace the band length by $J-d$ in the mean. This proves
the asserted quantitative (U2). The mixed-denominator claim
follows by the dyadic sandwich and the downward-crossing
argument in [Uniform §3](../cutoff/Uniform.md), since the
smaller arguments used there are $J-o(J)$ and one can
shrink the fixed margin.

[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[meshes]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Meshes.md
[rational]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RATIONAL.md
[triadic]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TRIADIC.md
