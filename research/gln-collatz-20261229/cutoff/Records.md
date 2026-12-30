# Allowing every positive drop of the running minimum

**Explore · PROPOSED · source-qualified.** We extend
[Annulus](Annulus.md) to the record increments, including
arbitrarily small ones. The weights allow repeated laps
without needing a lower bound on the drop per lap.
[Crossings](Crossings.md) uses this to separate the missing
density into two explicitly different sums.

## 1. A marked measure

Use the inverse words, period $M=3^n$, intercept $Z_n$,
multipliers $A_i$, and binary representative v of
[Halving](Halving.md). Set $a=\log2,\ b=\log3$ and
$$
 r=r_n=\left(\min\big(\{a\}\cup
          \{a s_i-b i:1\le i\le n\}\big)\right)_+ .
$$
Thus on any signed launch x of the word, $r>0$ means
$|A_n x|$ is a strict new running minimum of the nominal
magnitude $|x|3^{Q_j}2^{-j}$. On a record, r is exactly the
logarithmic decrease from the previous minimum, including
date zero as a candidate. Indeed the minimum among all suffix
log drops is obtained at an odd departure or the last step.
The case r equal to a is the full halving.

Take any bounded mark h on $[0,a]$ with $|h(r)|\le r$.
Set
$$
   \rho_{n,h}=M\,\mathbb E\left[h(r)
                          \sum_{k\in\mathbb Z}\delta_{A_n v+kM}\right],
      \qquad c_{n,h}=\mathbb E h(r).
$$
Then uniformly for intervals $I\subset[-X,X]$, $X\ge2$, $n\ge1$,
and **all such marks**, for each $B>0$,
$$
   \left|\rho_{n,h}(I)-c_{n,h}\operatorname{length}(I)\right|
                      \ll_B X(1+\log X)^{-B}.                  \tag{R1}
$$
This includes arbitrary restrictions on the sizes of drops.
We use [Discrepancy (D3)](Discrepancy.md) with its source inputs.
The proof here does not require the path correction checks or
an input about the abundance of cycles.

## 2. Cutting and charging

Put $\lambda=7/4$. Take the first minimum of
$s_i-\lambda i-\mathbf1_{i>0}$ on $0\le i\le n$, with the offset
of Discrepancy. At a positive cut d the inverse prefix satisfies
$$
          s_d<1+\lambda d,\quad s_d-s_i<\lambda(d-i)\quad(1\le i<d).                  \tag{R2}
$$
The remaining part is a strict-row tail as in (D3), so its
intercept $B'$ lies in $[0,C]$ for an absolute C. Its contribution
to $s_i a-i b$ past the cut is strictly positive. Therefore r
is already determined at d. If a prefix has positive r, then
$A_d<1$ and $Z_d\le d/3$. Given an integer endpoint y where
this prefix is legal, put $z=(y-Z_d)/A_d$. The nominal site
of the full word is
$$
     u=y-Z_d-A_dB'=A_d(z-B').
$$
The weight is $h(r)A_d$ times the strict-row weight at z.
Thus $|u|\le X$ implies $A_d |z|\le X+C$, **even for an
arbitrarily large y**. Each z is a nonzero odd integer.

Fix z and follow its ordinary signed forward path. The
prefixes above from z are indexed by their distinct endpoint
dates $s_d$. Consecutive record intervals
$[A_d,e^r A_d]$ with r positive have disjoint interiors,
even across different grades and different endpoints. Since
$r A_d\le(e^r-1)A_d$, it follows that
$$
 \sum_{\substack{\text{such prefixes from }z\\ A_d|z|\le X+C}}
       r A_d \ \le\ \min(1,2(X+C)/|z|).                        \tag{R3}
$$
In particular the contribution for fixed z from $d\ge D$
tends to zero as $D\to\infty$, uniformly in n after the
bounded row mass of the tail is included. The word at an
endpoint date is unique including the possibly unfinished
last gap.

Two consequences will be useful.

1. Fix $\epsilon>0$. The total variation from $d\ge
   \epsilon\log X$ on $[-X,X]$ is $O_\epsilon(X^{1-c})$
   for some $c>0$.
2. For each fixed X the variation there from $d\ge D$
   tends to zero as D increases, uniformly in n.

Indeed, take octaves $W\le |z|<2W$, $W=2^j$, with
$W\ge\sqrt X$. By (R2),
$W\le2(X+C)2^{(\lambda-\log_2 3)d}$, so $d\gg_\epsilon j$
for the indicated cuts and large j. Choose $k\asymp_\epsilon j$
with $k<d$, $k\le j$. As in (D5) of Discrepancy the first
k shortcut bits have at least $\lfloor k/\lambda\rfloor$
ones. Only $O(W^{1-c})$ such signed integers occur by
parity and the binomial tail. Multiply by the bound in
(R3) and sum the octaves. Those below $\sqrt X$ cost
$O(\sqrt X)$ directly. This gives 1. For 2 use the same
summable bound over large W at fixed X, then apply (R3)
to finitely many z.

## 3. Short cuts

At the zero cut r is always a, so the change of first gap
of Discrepancy §2 gives the mass $h(a)H_n(2y)/2$. This is
the reason to retain the offset. At any other cut keep r
unchanged when truncating the strict row. Now use
Discrepancy §4 with $L=\lfloor(\log_3 X)/8\rfloor$.
At $d<L$ the shifts are $O(1+L)$, the truncated masses
have period dividing $3^{2L}$ and their mean absolute value
is bounded by using the nonnegative mark $r$. The mean loss
from larger cuts is exponentially small in L by the same
fair-gap estimate. All errors in truncating the rows are
bounded as there, since the absolute marks are at most one.
For the actual mass from $d\ge L$ use consequence 1 of §2,
which counts **nominal sites** in the box and requires no
control on the integer addresses of large cuts. This proves
(R1). In addition, consequence 2 shows that at each fixed X,
$$
  \lim_{Y\to\infty}\sup_{n,h}
  \big\|\rho_{n,h}\text{ from }|y|>Y\big\|_{\mathrm{TV}([-X,X])}
            =0,                                                 \tag{R4}
$$
since bounded cuts have bounded shifts. Here the assertion
holds even summing absolute weights before grouping by site.

## 4. Frequency form

Let $F_r(u)$ be measurable in r and smooth in u with fixed
compact support in u and every u-derivative bounded by
$C_j r$ (include order zero). Put
$$
 \mathcal I_n(F)=M\,\mathbb E\sum_{k\in\mathbb Z}F_r(A_n v+kM),
 \qquad \mathcal J_n(F)=\mathbb E\int_{\mathbb R} F_r(u)\,du .
$$
Write $\chi$ as in Annulus, $e(t)=\exp(2\pi i t)$, and
$$
 \mathcal K_n(F,R)=\sum_{l\in\mathbb Z}
   \big(\chi(l/(MR))-\chi(Rl/M)\big)
   \mathbb E\!\left[\widehat F_r(l/M)e(lv/2^{s_n})\right].
$$
Then, uniformly over n and $R\ge2$,
$$
  \mathcal K_n(F,R)=\mathcal I_n(F)-\mathcal J_n(F)
                           +O_{B,F}((1+\log R)^{-B}).            \tag{R5}
$$

Indeed the high-frequency remainder is bounded by
$O_{B,F}(r R^{-B}(1+|u|)^{-3})$ and (R1) with mark r
integrates this uniformly. In the low-frequency argument
of Annulus, take primitives separately for each possible r
at the given n. At each real point x their absolute values
**weighted by r** sum to
$O_B((1+|x|)/(1+\log(1+|x|))^B)$ by (R1), choosing the
mark at each r to match the sign there. The primitive here
is for the unmarked measure restricted to that value of r
minus its constant mean, and the variation sum is over a
countable set. The low-frequency derivatives used in Annulus
cost $O_F(r R^{-2}(1+|x|/R)^{-4})$, proving (R5). Equivalently,
one can decompose $F_r$ into a rapidly convergent smooth series
with bounded marks. For $R_n=\log(n+7)$ one may again
truncate to $s_n\le8n$ at exponentially small cost.
