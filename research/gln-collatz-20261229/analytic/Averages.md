# Consequence for weighted sampling

**Explore · PROPOSED · source-qualified.** Use [Products](Products.md)
and the notation, facts and inputs of [Shift](Shift.md), including
[PR 229, Meshes (12)][meshes]. This sharpens the error in
[Powers §3](../cutoff/Powers.md) for the single-offset
average. It does not concern adversarial varying offsets in
(P1). Fix $0<\delta<1$ and $A>0$.

## 1. Weighted positions

Let $\mu$ and $\nu$ be any of the two laws compared in
[Products (D1)](Products.md). Write $x_j=p/Q+j$ and use
the measure with weights
$f(x_j)\mathbf1_{p+jQ\ {\rm odd}}$ on $(p,j)$, $j\ge0$,
with the pointwise stationary real density f from Shift.
The two masses of
$$
      (p\bmod 3^m,\ j,\ t_h(x_j),\ A_h(x_j))
$$
differ in sum norm by $O_{A,\kappa}((1+d)^{-A})$.
In particular this works for the powers segment of size
$H\ge Q^\delta$ uniformly in the base point and segment.

To prove it, discard $j>d^K$ with $K>A+1$ by the
inverse-square bound. As in Shift §2 take
$$
       P_i(x)=2^i\Pr(x-2^{-i}<R\le x)
$$
for the random variable R with density f, but now use
$i=\lfloor d^{1/4}\rfloor$. This bounded function has
variation at most $2^{i+1}$ so that (D2) applies after
constant rescaling. On each of the remaining unit intervals,
the subset where $\lfloor2^i x\rfloor$ has fewer than
$i/3$ ones is contained in $O(2^{H_2(1/3)i})$ cells of
width $2^{-i}$. By Products §2 each cell costs
$O(2^{-i}+3^{-d}+(1+d)e^{-\kappa d})$ under both laws.
Their union has negligible mass, even after summing over
the retained j. Off this union the pointwise error between
f and $P_i$ is $O_N(i^{-N})$ for arbitrary N by
[Meshes (12)][meshes]. Taking N large proves the claim.

## 2. The deadline

For $Q=3^d$, $3\nmid b$ and $J\ge Q^\delta$, the argument
in [Shift §3](Shift.md) now gives
$$
   |B_{b/Q}(J)-U_d(J)|\ll_{A,\delta} J(1+\log J)^{-A}.
$$
Indeed in the range $d>(\log_3 J)/2$ all the deadlines
are still deterministic tests of §1 after odd restriction,
and the polynomial subdivision of $[1,3J]$ into intervals
of sizes differing by at most one retains exponent
$\delta/2$. The estimate from [PR 239, Rational (2)][rational]
handles the other range. Keeping the individual landing
labels in the comparison gives, as there,
$$
  \sup_{b\in U_d}\sum_Y\left|W_{d,J}(b,Y)
                   -\pi_*(Y)\frac{L_J(Y)}{2J}\right|
                   \ll_{A,\delta}(1+\log J)^{-A},
$$
including the replacement of the band mean via
[PR 239, Triadic (2)–(3)][triadic]. This gives the same
normalized error in [Uniform (U2)](../cutoff/Uniform.md).

No assertion on the sign of $U_d(J)-J$ follows from the
comparison. In particular (D1) cannot hold on a measure
supported only on multiples of three, even if one allows
all trit residues and compares to their uniform law.
The character $e(p/3)$ would be identically one. Thus
restriction to a much smaller reduced trit denominator
cannot use (D1) in the larger modulus.

[meshes]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Meshes.md
[rational]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RATIONAL.md
[triadic]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TRIADIC.md
