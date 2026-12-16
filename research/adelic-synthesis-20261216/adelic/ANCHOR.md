# How much does adding the ordinary anchor cost?

Use the exact determinant profile of [Windows](WINDOWS.md). The following estimate is for a single launch, all auxiliary primes at once, including after a common prime pool is removed. Natural logarithms are used. A conditional refinement brings the required local reading down to a single residue digit.

## Statement

Suppose $X=x_0\to\infty$, $H=\log X$, and $2^{a_i}x_{i+1}=3x_i+1$ with all $x_i$ odd and $x_i\ge X$ through the first $m$ departures. Use the dates $S=\{1,\ldots,m\}$. Put
$$
  b=\log(9/2),\qquad c=\sqrt{2/b},\qquad m=\lfloor c\sqrt H\rfloor,
  \qquad C=2c/3 .
$$
For a prime $p>3$ let
$$
 \Delta_p(s)=D_{p,S\cup\{O\}}(s\log p)-D_{p,S}(s\log p),\qquad s>0,
$$
where $D$ denotes the local defect in [Windows §Full profile](WINDOWS.md). Both the number of rows and the degree in the Vandermonde array increase by one. The change in the defect is computed exactly by the optimization below.

**Unconditional.** Let $s=(2+\delta)H/\log H$ with $\delta>0$ fixed. Then
$$
 \boxed{\quad
   \log\operatorname{lcm}(x_1,\ldots,x_m)\ \ge\ (C-o(1))H^{3/2},
   \qquad \sum_{p>3}\Delta_p(s)\ \ge\ (C-o(1))H^{3/2}. \quad}         \tag{1}
$$
One can simultaneously discard any $o(\sqrt H)$ primes in the second sum.

**Conditional.** Assume the rational moving binary forms theorem of the December 11 abc manuscript, specified below. Then already
$$
 \boxed{\quad
   \sum_{p>3}\Delta_p(1)=\log\operatorname{rad}\left(\prod_{i=1}^m x_i\right)
                           \ \ge\ (C-o(1))H^{3/2}. \quad}             \tag{2}
$$
One can discard any pool of primes of total log weight $o(H^{3/2})$ in this sum. This bound counts a prime only once across the growing set of dates. For $m=o(\sqrt H)$ tending to infinity the right sides in (1) for the lcm and (2) for the radical can be replaced by $(1-o(1))mH$ before any deletion.

## 1. Local change

Divide all costs by $\log p$ and write $v_i=v_p(x_i)$. By (2)–(3) of Windows, the defect divided by $\log p$ for a set $U$ equals
$$
 F(U)=\min_{R\subset U}\left(s|U\setminus R|+
                     \sum_{\{i,j\}\subset R}v_p(D_{ij})\right).
$$
We claim
$$
  \max_i\min(s,v_i)\le F(S\cup\{O\})-F(S)
                             \le\min\left(s,\sum_{i\in S}v_i\right).     \tag{3}
$$
For the upper bound, take an optimizer for S and choose whether or not to insert O. For the lower bound let $v_h=\max_i v_i$. If an optimizer for the enlarged set omits O it spends s for this omission. If it includes O and any date with valuation $v_h$, removing O saves at least $v_h$ in comparison with the cost of the remaining dates as a candidate for S. Otherwise replace O by h. For every retained date i one has $v_i<v_h$, so $v_p(D_{ih})=v_i$ by the unequal valuations of the slopes (their denominators are units). The replacement preserves pair costs and saves an omission of price s in the smaller problem. This proves (3). In particular $s=1$ measures exactly whether the prime occurs anywhere.

## 2. Cost of overlap

Both for lcm and for radical the loss in replacing a product by the union of its prime contributions is bounded by
$$
                  E=\sum_{1\le i<j\le m}\log\gcd(x_i,x_j).
$$
Indeed at each prime the sum of all multiplicities except the largest is at most the sum of the pairwise minima. All $x_i$ for $i\ge1$ are prime to six. A common factor divides $C_{ij}$ by (1) of Windows. By the floor, $2^{T_k}\le 3^k e^{m/(3X)}$, while $T_i\ge i$. Hence
$$
 C_{ij}\le(j-i)3^{j-1}2^{-i}e^{m/(3X)},\quad
 E\le\frac{2\log 3-\log 2}{6}m^3+O(m^2\log(m+1)).
$$
The leading term follows by summing $j\log3-i\log2$ over pairs. Thus the lcm has log at least $mH-E\ge(C-o(1))H^{3/2}$, by the choice of c.

To truncate at depth s, choose $1/(2+\delta)<\nu<1/2$. Every prime $p>H^\nu$ has $v_i<s$ since $\log x_i\le H+O(m)$. The first inequality in (3) therefore still counts the full lcm outside the discarded pool and the first $O(H^\nu)$ small primes. Each discarded prime costs at most $H+O(m)$ in the lcm. This proves (1).

## 3. A single residue digit

We use the rational case of [OpenAI, The abc conjecture, Moving binary forms](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L201) as an external hypothesis. The needed fixed-size application is the one from [PR 235, Marks](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/MARKS.md). For any fixed $d\ge2$ and any d selected dates apply that theorem with tolerance $1/2$ to
$$
                   V\prod_i(3^i U+C_{0i}V)
$$
at $(X:1)$. The roots are distinct by the increasing slopes. The form has coefficient log height $O_d(m+1)=o(H)$ since $T_m=O(m)$. The counted primes divide $2\prod_i x_i$. Consequently the log radical of the selected product is at least $(d-3/2-o(1))H$, uniformly for the selection. For each fixed $\eta>0$, taking $d\eta>2$ gives at most $d-1$ dates with $\log\operatorname{rad}(x_i)<(1-\eta)H$. First letting X grow and then sending $\eta$ to zero gives
$$
                      \sum_i\log\operatorname{rad}(x_i)\ge(1-o(1))mH.
$$
Subtract E to get (2). The moving theorem is used only at fixed degree. It is the elementary overlap estimate that permits growth in the number of dates.

These lower bounds spend height from the entire orbit segment. The trivial upper scale $mH+O(m^2)$ still leaves room for both. In particular (1) does not bound these primes in terms of the factorization of the launch.
