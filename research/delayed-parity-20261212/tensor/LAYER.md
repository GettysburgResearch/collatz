# Sorting binary differences within each valuation

**PROPOSED written improvement with an integer certificate.**
For the shortcut map $T(2u)=u$, $T(2u+1)=3u+2$ we obtain
$$
  \#\{1\le x\le X:\min_{j\ge0} T^j x\ge m\}
                                   \ll X m^{-0.08947}.
$$
Any simple path visits an interval of length Y at most
$O(Y^{0.91053})$ times for $Y\ge1$. These are the
deductions of [FLOOR §1](../slopes/FLOOR.md), replacing
its finite barrier by [GAPS (1)](GAPS.md) with the parameters
below. The same inputs apply, including the S-adic Subspace
Theorem in the separation argument and Tao's Proposition 7.3
in the transfer to minima. This improves [DEEP](DEEP.md).
The bound remains ineffective and allows isolated failures.

## 1. A smaller upper bound on the moment increment

Use [SORTED §1](SORTED.md) with $r=26$ and $p=.622$.
Write $H=A_{r-1}$, $D=A_r-H$ as there. Partition the
residues modulo $2^{r-1}$ by the exponent of two dividing
each nonzero residue, and take a singleton for zero.
Each has two lifts modulo $2^r$. The functions H and
$|D|$ take the same values on both lifts by their
frequency parities.

Sort H and $|D|$ separately **within each part**, writing
$b_{v,i},a_{v,i}$ for the two increasing lists with part
index v. We can replace SORTED (2) by
$$
  C'_{r,k}=2^{-r}\sum_{v,i}
      \left((b_{v,i}+a_{v,i})^k+(b_{v,i}-a_{v,i})^k
                          -2b_{v,i}^k\right).
$$
Indeed at the rearrangement step in SORTED every
multiplier is odd. Each of the new parts, including
both its lifts, is invariant under every such multiplier.
The product estimate for the h odd frequencies can
therefore use the layer-cake argument on each part
individually. Summing the two identical lifted contributions
cancels the denominator two from the even-h binomial
sum. The same bound holds for both factors in the
Cauchy–Schwarz estimate there. Thus
$$
          B_{n,k}-B_{n-1,k}\le C'_{r,k}B_{n-r,k}
                            \qquad(n\ge r).
$$
Global sorting can only increase the bound by the same
rearrangement inequality. This proof uses no statistical
model for the odd multipliers.

## 2. Parameters for the barrier

Take $k=10,\ \lambda=1.00821,\ C=300$, still with
$\epsilon=10^{-7}$ in GAPS (1). The certificate gives
$$
       C'_{26,10}\le 0.010071803
               <(\lambda-1)\lambda^{25}.
$$
Induction in the increment inequality gives SORTED (1)
with this k and $\lambda$. With binary logarithms put
$$
 \rho=\frac{20}{11},\quad d=\log_3(622/378),\qquad
 B_*=-\log_2(.378)+\frac1{20}\log_2\lambda-d .
$$
Then
$$
   d<1,\qquad d(1-\rho/300)>9/20,\qquad
        \rho(1-B_*)-2\cdot10^{-7}>0.08947.
$$
These are exactly GAPS (2). Thus the barrier from that
argument holds on $300L$ dates in any interval of $2^L$
consecutive positive integers, and the transfer in
FLOOR uses only a fixed multiple of L with slack.
The longer horizon here pays for the smaller excess over
the required slope $9/20$. The [obstruction](CEILING.md)
to savings beyond about 0.095319 in the two collision
counts still applies.

## 3. Controlling the finite arithmetic

Run `python3 -B check_layer.py` in this directory with a
C++17 compiler supporting 128-bit integers and about 3 GiB
of free memory. The [wrapper](check_layer.py) compiles
[the integer code](check_sorted.cpp) with `-DLAYER_MOMENT`.
The wide array is indexed by residues modulo $2^{25}$.
Tagging the two upper entries by their part number before
sorting makes both arrays use identical part boundaries.
The code checks that the tag cannot overlap the value,
that the tags agree, and that all 26 counts are correct.
The denominator for the integer power sum is $2^{26}10^{5k}$.

Here are the bounds needed in place of SORTED §3.
Use $M=2^{26}, B=2^{62}, S=2^{45}$. The first root
angle uses a right shift by 19. The Taylor remainders
are below $1/B$. In the root recurrence each real
coordinate has magnitude at most $2B$ by the same
induction as SORTED, and in fact less than $3B/2$
since $18M/B<1/2$. A sum or difference of two
products then has magnitude at most $9B^2/2<2^{127}$.
Both $2B$ and $6B$ are formed in signed 128-bit
arithmetic. At scale S the earlier bounds still apply.
With $u=263/10^{12}$ we have
$$
  18M/B+2/S<u,\quad v=26(2u+4/S)<137/10^{10},
  \qquad (1+.244^2)^{26}<6,\qquad\sqrt{6M}<20100.
$$
The second transform therefore has final error at most
$$
   (2v\cdot20100+M(v^2+3/S))(1+u)^{26}
                          +6((1+u)^{26}-1)<69\cdot10^{-5}.
$$
The bound applies also to each half-sum and half-difference.
After truncating their absolute values in units of $10^{-5}$,
adding 70 units gives upper bounds. The even-power expansion
has nonnegative coefficients, so substitution and sorting
preserve the direction of the bound.
