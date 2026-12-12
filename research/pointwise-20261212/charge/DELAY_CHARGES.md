# Three bounds for odd values counted once

**Proposed computer-assisted theorem.** Assume that each positive start through \(D=28\,019\,077\,177\,231\,758\,495\) reaches 1 in at most 2456 ordinary Collatz steps. This is [Roosendaal's delay record](https://www.ericr.nl/wondrous/delrecs.html) in the form of [Nikzad, Frinkle and Bagherzadeh, equation (34)](https://hexagonmath.org/pdf/2611.00033v1#page=34). It is an external finite computation. We use no imported record for residue maxima.

For any positive trajectory take the distinct odd values \(x>1\), each once. With limits of increasing finite products or sums in the infinite case,
\[
 \boxed{\quad
 \rho=\prod_x(1+1/(3x))<51/40,\qquad
 R=\sum_x1/x<741/1000,\qquad
 \Pi=\prod_x\frac{2x+1}{2x-1}<21/10 .
 \quad}
\]
The same bounds hold through first arrival at 1 for any terminating start, and on every simple positive segment whose input states exceed 1. No factor arising from an odd departure at 1 is included.

This strengthens the \(4/3\) and 1 bounds on \(\rho\) and \(R\) in [Nikzad, Frinkle and Bagherzadeh](https://hexagonmath.org/pdf/2611.00033v1). [Weaver's signed-segment paper](https://rstation.ai/problems/collatz/papers/196) treats the different sharp extremum when an odd departure at 1 is allowed. Conjecture 3.22 of Nikzad, Frinkle and Bagherzadeh asks for the smaller bounds \(2^{1/3},\log 2,2\). Those and the conjectured maximum at 993 remain open in this argument.

## The high part with a floor on all ancestors

Use the notation and proof of [TERNARY_CHARGE](TERNARY_CHARGE.md). Now assume every vertex and every positive integer ancestor of every vertex is at least \(F\). Use ten ternary digits, so \(M=3^{10}\), and use grid levels \(0\le k<21\) with 512 entries per level. All other recurrence parameters are unchanged. The potential reaches \(359651328/S\), and the checker still verifies the even inequality.

Set \(G_0=1\) on the sole class modulo 1. At depth \(j\), for a residue \(r\) modulo \(3^j\) take the maximum of 1 and
\[
 3\cdot2^{-t} G_{j-1}(\lfloor v/3\rfloor),\qquad
 v=2^t r\bmod 3^j,\qquad
 1\le t\le 8,\quad v\equiv1\pmod 3 .
\]
Round down in units of \(1/S\). By induction the floor at \(x\) of residue \(r\) improves to \(FG_j(r)\). Indeed, a legal trial has odd predecessor \(z=(2^tx-1)/3\) at distance \(t\) shortcut steps. It is a positive integer with residue \(\lfloor v/3\rfloor\bmod 3^{j-1}\), and all its ancestors satisfy the same floor. Thus \(x>3\cdot2^{-t} z\ge 3\cdot2^{-t}F G_{j-1}(\lfloor v/3\rfloor)\). This uses the inverse-gain principle in [Faulconer's cycle paper](https://github.com/mathMatthew/collatz-total-gap/blob/main/paper/total-gap.md).

Use the binary cover separately for each residue \(r\), starting at \(FG_{10}(r)\). Any half-open interval of length \(M2^m\), including one with fractional endpoints, still has one representative of each residue and parity word. The units digit and remaining fragment cost at most \(2K\) per residue, giving the previous total \(2MK\). The integral errors and tail from the earlier proof are unchanged. In the main term group the summands of \(t_m\) by \(g=S G_{10}(r)\) at the **source** residue, obtaining \(t_{m,g}\). Replace \(c_m t_m\) by
\[
  \sum_g c\left(\frac{Fg}{M S 2^m}\right)t_{m,g},
  \qquad c(a)=\sum_{j\ge0}\frac1{(a+2j+1)(a+2j+2)}.
\]
The adjusted checker has 192686 cells on the first step and 28 distinct gains among them. All 128-bit sums still fit by the previous estimate. The resulting bounds for the high part include the same errors and are rounded upward.

| Floor | Odd reciprocal sum | One third of that sum |
|---:|---:|---:|
| \(D+1\) | 0.051340560543 | 0.017113520181 |
| \(2^{71}\) | 0.038170457616 | 0.012723485872 |
| \(2^{73}\) | 0.034832572677 | 0.011610857559 |

In particular the joint logarithmic loss of escaping components and extra cycles from [TERNARY_CHARGE](TERNARY_CHARGE.md) is below \(0.012724\) under the separate verification hypothesis through \(2^{71}-1\). Every ancestor belongs to the same component, which justifies the strengthened floor there. No verification up to \(2^{73}\) is assumed in either application.

## Cutting at the remaining delay

Let \(F=D+1\) and \(N=2^{26}\). For a terminating start with \(h\) shortcut steps to first arrival at 1, retain the first \(\max(h-2456,0)\) input vertices. Each has more than 2456 shortcut steps remaining. None can have any positive ancestor at most \(D\), since that ancestor reaches 1 within 2456 shortcut steps, after which it only visits 1 and 2. Apply the high bound to this simple prefix. Then run to the first vertex \(z<N\), allowing \(z=1\). These additional inputs have odd reciprocal sum at most \(2456/N\). Write \(J\) for this allowance plus the high reciprocal bound. Up to \(z\) the upper costs for \((\log\rho,R,\log\Pi)\) are respectively
\[
 (J/3,\ J,\ J\,2N/(2N-1)),
\]
using \(\log(1+t)\le t\). If \(z\) is a multiple of 3, every preceding step is even and all three costs before \(z\) vanish. Otherwise we may use the smaller terminal bounds for units. [DelayCut.lean](DelayCut.lean) checks this first-arrival decomposition for any additive cost zero on even inputs, conditional on the high-path bound, delay premise and terminal estimates.

On a nonterminating orbit all vertices and their positive ancestors exceed \(D\). The entire set of distinct states forms a simple ray or a finite transient path disjoint from a cycle. The high bound alone applies and is stronger than the stated conclusion.

## Terminal check

For the small suffix discard any initial even steps. [EndCharges.cpp](EndCharges.cpp) visits odd starts below \(N\) in increasing order. From each \(n>1\) it adds the three odd costs until the next odd value below \(n\), then adds the stored upper sums for that value. It checks the loop length and the input range for arithmetic safety. With \(P=2^{40}\), round \(1/x\) up in units of \(1/P\). For the two logarithms use respectively \(a=6x+1\) and \(a=2x\) in
\[
 \log\frac{a+1}{a-1}
 =2\sum_{j\ge0}\frac{1}{(2j+1)a^{2j+1}}
 \le \frac2a+\frac{2}{3a(a^2-1)} .
\]
Round both summands up in the same units. For \(a\ge2^{20}\) the rounded second summand costs one unit. The componentwise upper maxima in units of \(1/P\) are

| Starts | \(\log\rho\) | \(R\) | \(\log\Pi\) |
|---|---:|---:|---:|
| All | 248109333429 | 758512894070 | 759655311346 |
| Units modulo 3 | 247977521093 | 758117290127 | 759259707352 |

Take the larger of each all-start bound and the corresponding unit bound plus its earlier allowance. This gives upper bounds \((0.242659960858,0.740880816488,0.741919839284)\). The rational checker compares the two logarithm bounds to lower bounds obtained with the first eleven terms of the positive series above, taking \(1/a=(p-q)/(p+q)\) for a target \(p/q\).

## Reproduction

Run with assertions enabled. The ten-digit recurrence uses about 3.4 GB of tables. The finite recurrences and end checks use integer code outside Lean. The stated Lean file was checked in version 4.36 with Mathlib.

```sh
g++ -O3 -march=native -std=c++17 -DTERNARY_ANCESTORS TernaryCharge.cpp -o high-charges
g++ -O3 -std=c++17 EndCharges.cpp -o end-charges
./high-charges > high-table.txt
./end-charges > end-table.txt
python3 DelayCharges.py high-table.txt end-table.txt
lean DelayCut.lean
```
