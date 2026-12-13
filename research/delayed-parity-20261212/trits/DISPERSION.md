# Linear smoothing and dispersion of the Gram summands

**PROPOSED written estimates.** Use the setup and inputs of
[GRAM](GRAM.md), [WEAK §3](WEAK.md) and
[the progression comparison (4)](../local/PROGRESSIONS.md).
Only the fair law and ternary conductors are needed here.
In particular the linear number of extra trits in that comparison
can also be obtained from
[Weaver–Wren, Paper 48 v2, §8](https://rstation.ai/problems/collatz/papers/48/v2)
as in [PR 225][P]. We will estimate an operator norm at two.
Our inputs include the distinct-branch estimate of
[MIXED (2)](MIXED.md).

## 1. Results

On the ternary integers with Haar probability m let P be the
adjoint of the fair gap transfer K. Use $V_j$ for j-trit
functions and $V_j^\circ$ for its mean-zero subspace. Recall
$$
       W_r=K^r1,\qquad Q=P K-I,\qquad B_r=P^r Q K^r .
$$
For every $N>0$ there is $C_N$ such that
$$
 \boxed{\displaystyle
      \|B_r|_{V_j^\circ}\|_{2\to2}\ll_N (1+r)^{-N}
                             \quad(r\ge C_N j).}                  \tag{1}
$$
Also in the basis of the $3^j$ cell indicators, for absolute
constants $c,C>0$, on the **whole** space $V_j$,
$$
 \boxed{\displaystyle
             0\le B_r(x,y)\le C\exp(-c\min(j,r))
                                   \quad(j,r\ge0) .}              \tag{2}
$$
Here $(B_r f)(x)=\sum_y B_r(x,y) f(y)$. This bound controls
the cost of returning to a single cell even when that cell is
selected adversarially. The two estimates will be used jointly
in [SPECTRUM](SPECTRUM.md).

## 2. Affine words and a small exceptional mass

For a word w of l gaps write $S_w$ for its total length in
bits. The composition of its maps, in chronological order, is
$$
     F_w(x)=2^{-S_w}(3^l x+d_w),\qquad
     d_w=\sum_{i=1}^l3^{l-i}2^{g_1+\cdots+g_{i-1}},
         \quad 0\le d_w<3^l 2^{S_w}.
$$
At fixed l and S the numerators are distinct, by successively
subtracting the first term and using the valuation of the
remainder. The word contributes probability $2^{-S_w}$ to
$P^l$, acting by composition, and weight $3^l 2^{-S_w}$ to
$K^l$, acting by inverse composition on the cylinder
$F_w\mathbb Z_3$.

Each $B_r$ acts by a positive combination of affine
isometries $U=F_v^{-1}F_w$ on $\mathbb Z_3$. Here v and w
have $r+1$ gaps, distinct last gaps, and the same image
cylinder. The coefficient for the pair is
$3^{r+1} 2^{-S_w-S_v}$. Its translations are dyadic, since
the cylinder coincidence cancels the power of three.
The sum of the weights equals $b_r=\int(W_{r+1}-W_r)^2\,dm$
and $b_r\to\kappa>0$ by GRAM. The coefficients are invariant
under interchanging the two words.

We recall from [WEAK §3](WEAK.md) that for a union B of
r-trit cells,
$$
    \int_B W_r QW_r\ll m(B)^\eta,\qquad
    \|P^r Q\mathbf1_B K^r\|_{2\to2}
                         \le\int_B W_r QW_r                       \tag{3}
$$
for some $\eta>0$. An inserted indicator denotes pointwise
multiplication. The assertion about the operator follows from
its representation as a positive sum of affine isometries
with this total weight. All conditions imposed on the r-trit
argument are constant on each contributing pair.

In particular if we require a condition on the **first r**
gaps of v, of fair probability $\delta$, the total retained
weight in $B_r$ is $O(\delta^\alpha)$ for some $\alpha>0$.
Indeed it equals $\int W_r' QW_r$ for the restricted
$0\le W_r'\le W_r$ of integral $\delta$. Use (3) on
$\{Q W_r>\delta^{-1/2}\}$, of measure $O(\sqrt\delta)$,
and the integral bound on $W_r'$ elsewhere. By symmetry the
same conclusion holds for w.

Consequently the total weight in $B_r$ with either
$S_v>D(r+1)$ or $S_w>D(r+1)$ is $O(e^{-c(r+1)})$ for
some fixed large D. For the initial r gaps this is immediate
by the fair geometric tail and a Chernoff bound. For the
last gap use the proof of (3) in WEAK. In detail, for
$g>H$ on the v side the restricted weight is the integral of
$$
         \sum_{g>H,\ h\ne g} C_g W_r\, C_h W_r ,
     \qquad C_g f=3\cdot 2^{-g}\mathbf1_{F_g\mathbb Z_3}
                                         f(F_g^{-1}\cdot).
$$
The square root has integral at most $2^{-H/2}$ by
Cauchy–Schwarz. The whole sum has bounded $L^{1+\epsilon}$
norm by MIXED (2) and the fair comparison there, also for
$r=0$ directly. Interpolate to get an exponentially small
integral.

## 3. Dispersion on individual cells

Fix $1\le l\le r$. Restrict to the first l gaps of w having
total s in $[1.8l,4l]$. The omitted mass is $O(e^{-cl})$ by
§2. Use $B_r=P^l B_{r-l} K^l$ and fix an affine term of
$B_{r-l}$ and the l gaps on the $K^l$ side. For a given x
and desired y modulo $3^j$, this requires
$$
            F_{w[:l]}(x)\equiv z\pmod{3^{j+l}}
$$
for a prescribed z. Indeed the intervening map is an
isometry, and the inverse on the $K^l$ side divides by
$3^l$. Here $w[:l]$ is the chronological l-gap prefix.
This congruence and s determine its numerator modulo
$3^{j+l}$. If $l\le j/4$, the bound on the numerator in §2
gives at most one possibility at each s. In summing the
weights we can now pay $3^l$ for the inverse, $O(l2^{-1.8l})$
for the prefix choices, sum over the other l-gap word with
mass one, and use $b_{r-l}=O(1)$. The bound is exponentially
small in l since $2^{1.8}>3$. Take
$l=\min(r,\lfloor j/4\rfloor)$ to get (2), using the row
sum bound also for $l=0$.

## 4. An operator norm on the mean-zero part

First, for every H and some $C_H'$,
$$
       \|K^r f\|_1\ll_H r^{-H}\|f\|_1
               \qquad(f\in V_j^\circ,\ r\ge\max(1,C_H' j)).      \tag{4}
$$
Indeed [PROGRESSIONS (4)](../local/PROGRESSIONS.md) with
$M=3^j$ and no additional marks beyond total time gives a
sum norm error this small on $r+j$ trits on randomizing
the last j, after taking $C_H'$ large. Its argument
$E(r,1+j\log3)$ in the exponential is then at least an
arbitrarily large constant times $\log r$ for large r.
As in [MIXED §1](MIXED.md), a uniform source cell of depth j
adds to the random intercept a multiple of $3^r$ depending
only on its representative and the retained total time.
This leaves the randomized law unchanged. The original
output is uniform within the $r+j$ trit cells, so combining
the source-cell errors proves (4).

Normalize $\|f\|_2=1$. Split the r-gap words of $K^r f$
into good and bad. The good ones satisfy
$$
         1.8r\le S_w\le4r,\qquad
                  2^{-S_w}d_w\le(1+r)^D
$$
with D a large fixed number. The probability of the bad
words is $O((1+r)^{-D/2})$. The clock bound follows from
the geometric law. For the last condition, the square-root
moment of the real intercept is uniformly bounded by the
affine recursion since
$\mathbb E_g\sqrt{3/2^g}=\sqrt3/(2^{3/2}-1)<1$.
Write $K^r f=G f+U f$ for this decomposition.

If $r\ge 10j$ then
$$
                 \|G f\|_\infty\ll(1+r)^{D+1}\|f\|_1 .           \tag{5}
$$
For a given output y, source x modulo $3^j$ and clock s,
the numerator must occupy one prescribed residue modulo
$3^{r+j}$. Thus there are at most
$1+2^s(1+r)^D/3^{r+j}$ words at these data. Weight by
$3^r2^{-s}$ and sum over x and s. We used
$3^{r+j}2^{-1.8r}\le1$ here.

Let $b=(1+r)^M$ and $E=\{W_r\le b,\ QW_r\le b\}$.
The part of $B_r f$ on which the argument of $K^r f$
is in $E^c$ has 2-norm $O(b^{-\eta})$ by (3) and
$m(E^c)\ll1/b$. For the remaining term,
$$
      \|P^r Q(\mathbf1_E K^r f)\|_2^2
                          \ll b\int_E |K^r f|^2\,dm .
$$
Use Cauchy–Schwarz for the positive kernel, whose row sum
is bounded, with the column bound on E. On this set
$|U f|^2\le b U|f|^2$. Also
$|K^r f|^2\le2|G f|\,|K^r f|+|U f|^2$ identically.
Combining with (4) and (5) gives
$$
       b\int_E |K^r f|^2\,dm
          \ll_{D,H} b(1+r)^{D+1-H}+b^2(1+r)^{-D/2}.
$$
Choose M, then D, then H large for the requested power N.
This proves (1).

[P]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
