# A joint loss bound from a ternary potential and binary interval covers

**Status.** A proposed computer-assisted bound with an exact integer recurrence. The interval cover is checked in Lean. The rest of the proof and the recurrence are outside the Lean kernel. The result permits both extra cycles and escaping components.

Write \(T(x)=x/2\) for even \(x\) and \(T(x)=(3x+1)/2\) for odd \(x\). Let \(A\) consist of disjoint positive shortcut cycles, disjoint simple infinite forward paths and at most one finite simple forward path. Require disjointness across all these pieces. The finite path only has to obey the map between successive listed vertices. Assume every vertex in \(A\) is at least \(F\). Then

\[
 \sum_{x\in A,\ x\text{ odd}}\log(1+1/(3x))
 \le \frac13\sum_{x\in A,\ x\text{ odd}}\frac1x
 < \begin{cases}
  0.020989 & F=2^{64},\\
  0.015126 & F=2^{71},\\
  0.013791 & F=2^{73}.
 \end{cases}
\]

There is **no floor requirement on ancestors**. Each row is a theorem for paths above the specified floor, independently of verification up to that floor.

For example, under [Bařina's verification below \(2^{71}\)](https://doi.org/10.1007/s11227-025-07337-0), sum \(p\log 2-q\log 3\) over every extra positive cycle of shortcut period \(p\) with \(q\) odd inputs. Add, for each escaping component, the supremum of the logarithmic loss along a full forward path starting anywhere in that component. The **combined** upper bound is \(0.015126\). Indeed, the cycle identity follows by multiplying step ratios, and we may take arbitrary forward starts in distinct escaping components before taking suprema over starts and finite families. The bound excludes a shortcut period \(p\) whenever \(p\log 2-\lfloor p\log_3 2\rfloor\log 3\ge0.015126\). It leaves periods whose gap is arbitrarily close to zero.

## Context

[Nikzad, Frinkle and Bagherzadeh](https://hexagonmath.org/pdf/2611.00033v1) bound reciprocal sums on simple high paths. [Faulconer's cycle-union argument](https://github.com/mathMatthew/collatz-total-gap/blob/main/paper/total-gap.md) introduced the potential with future minima and the prefix survival calculation used here. His [second proof](https://github.com/mathMatthew/collatz-total-gap#second-proof) gives a cycle bound below \(0.0198431643\) at \(2^{71}\). The [joint argument in this project](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/JOINT_ESCAPE_AND_CYCLE_LOSS_BUDGET.md) extends his first bound \(0.023835\) to extra cycles together with all escaping components. Here the changes are an inverse-branch construction on eight ternary digits, integration over the first charge, and an interval estimate which prices each complete binary block once. No canonical endpoint debit or pairing condition is used.

## Potential and future minima

Set \(M=3^8\), \(S=2^{20}\), \(L=800\), \(\eta=2^{-36}\). On residues modulo 3 start with the vector \((0,6,6)\). To pass from modulus \(3^{j-1}\) to \(3^j\), keep multiples of three at zero. For each other residue \(r\), take the largest of 6 and
\[
 3\,2^{-t}(1+B_{j-1}(\lfloor v/3\rfloor)),\qquad
 v=2^t r\bmod 3^j,\quad 1\le t\le8,\quad v\equiv1\pmod 3,\quad v\not\equiv1\pmod9 .
\]
Round the maximum up to a multiple of \(1/S\). These trials mimic incoming odd unit branches. Only the resulting finite vector \(B=B_8\) matters. With \(E(r)=r/2\bmod M\) and \(O(r)=(3r+1)/2\bmod M\) using modular division, the checker verifies
\[
  B(r)\le2B(E(r)),\qquad B_{\max}=158097408/S.
\]
Write \(K=1+B_{\max}\).

Along a path use \(P_0=0\) and
\[
 P_{i+1}-P_i=\frac{p_i+B(x_i)}{x_i}-\frac{B(x_{i+1})}{x_{i+1}},
 \qquad p_i=\mathbf1_{x_i\text{ odd}}.
\]
Use the same formula on a cycle repeated indefinitely. The future infima \(m_i=\inf_{j\ge i}P_j\) are finite by telescoping. Write \(D_i=m_{i+1}-m_i\ge0\) where a successor is present. If positive then \(m_i=P_i\) and \(D_i\le P_{i+t}-P_i\) for every available \(t\ge1\). In particular \(D_i\le K/x_i\). Even vertices never charge by the checked inequality. An odd multiple of three has successor potential at least 6 and cannot charge either.

The sum of \(D_i\) around a cycle equals the sum of odd reciprocals by translation after a lap. On a ray the former dominates the latter since \(m_0\le0\) and
\[
 m_N\ge\sum_{i<N}p_i/x_i - B_{\max}/\min_{j\ge N}x_j
\]
with the last term tending to zero by simplicity. On the finite path stop at its last vertex, where \(m_i=P_i\). The terminal potential and last reciprocal cost at most \(K/F\) in total. Discard also the charges at the last \(L\) vertices of this path, at cost at most \(LK/F\). All remaining charges have at least \(L\) future steps. Set the discarded charges to zero.

## Prefix probabilities

Suppose a retained source \(x=x_0\) has \(xD_0>u\ge0\). Write \(q_t=\sum_{j<t}p_j\), \(a_t=2^t/3^{q_t}\). The step ratios give, for \(t\le L\),
\[
 (1-L/(3F))a_t\le x/x_t\le a_t.
\]
Indeed each odd correction contributes a factor \(1/(1+1/(3x_j))\) in this formula. Consequently
\[
 V_t=\frac{B(x)-u+\sum_{j<t}p_j a_j}{a_t}
 > B(x_t)-\eta\qquad (1\le t\le L),
\]
using the prefix bound on \(D_0\) and \(LK/(3F)<\eta\). The updates of \(V\) are \(V/2\) and \(3(V+1)/2\).

Use the increasing grid \(4\cdot2^k(1+j/512)\) for \(0\le k<25,\ 0\le j<512\), followed by an always surviving overflow state. For each unit residue and each grid entry store an upper survival probability for the next \(n\) fair bits, scaled by \(A_0=2^{31}-1\). Initially every entry is \(A_0\). A child updates the residue by \(E\) or \(O\), applies the raw update to the parent grid value and rejects below the child potential. Otherwise round up to the grid and read the previous table at that child. Store half the sum of the two children rounded up. This gives upper bounds by monotonicity. The raw updates are exact multiples of \(1/S\), so an upper value strictly above \(B-\eta\) must be at least \(B\). Overflow stays at \(A_0\).

The first bit at a positive charge is forced odd. At unit residue \(r\) integrate \(V_1=3(B(r)+1-u)/2\) between \(B(O(r))\) and \(3(B(r)+1)/2\), using zero for an empty interval. The omitted part below the lower endpoint has \(u\)-width at most \(\eta\). For each grid cell \((g_{i-1},g_i]\), let \(w_{r,i}\) be \(2S\) times its intersection length with this interval. Its \(u\)-width is \(w_{r,i}/(3S)\). Let \(t_m\) be the sum of \(w_{r,i}\) times the table entry after \(m-1\) bits at \((O(r),g_i)\).

On **any** block of \(M2^m\) consecutive integers there is exactly one representative of each pair of a residue modulo \(M\) and an \(m\)-bit parity word. For the binary part, splitting \(2a+p\) by parity gives successor \(a\) or \(3a+2\), each a bijection modulo \(2^{m-1}\). Induction and the Chinese remainder theorem give the claim. Summing the integrated tests over these pairs, the total mass \(xD_x\) of retained starts on a block is bounded by
\[
 C_m=2^m\left(\frac{t_m}{6 S A_0}+\frac{M\eta}{2}\right),\qquad 1\le m\le L.
\]
The half is the forced first bit.

## Binary cover and summation

Put \(X_*=2^L\). For \(F\le X\le X_*\) bound the mass \(xD_x\) on \([F,X)\) by writing \(\lfloor (X-F)/M\rfloor\) in binary. Each set digit \(m\ge1\) costs \(C_m\), independently of where its block starts. The units digit and remaining fragment together cost at most \(2MK\). [BinaryChargeCover.lean](BinaryChargeCover.lean) proves the interval estimate and the digit criterion, with real weights and natural lengths. For a real upper endpoint the last partial block contains at most \(M\) integers.

Integrate this cumulative bound against \(dX/X^2\). Every start below \(X_*\) contributes \(D_x-xD_x/X_*\). For digit \(m\) extend the integral of its indicator to infinity and multiply by \(M2^m\). Its coefficient is
\[
 c_m=\sum_{j\ge0}\frac1{(a+2j+1)(a+2j+2)},\qquad a=F/(M2^m),
\]
because this digit is on when \((X-F)/(M2^m)\) lies in \([2j+1,2j+2)\). In particular \(c_m\le1\). This integral avoids paying for a partially covered congruence class at every scale.

For completeness the occupation tail also works with the single finite path. Let \(U=A\cap[1,2^l)\), \(l\ge L\). Remove the last \(l\) vertices of the finite path from \(U\), where present, leaving \(n\) vertices. Their \(T^l\) images are distinct in \(A\). Since \(U\) is an initial segment in increasing order, the product of these images divided by the product of the \(n\) inputs is at least \(2^{-l^2}\). Indeed at most \(l\) of the inputs could differ from the \(n\) smallest elements. If \(n\ge l^3\), the mean length-\(l\) odd count is at least
\[
 l\frac{(1-1/l^2)\log 2-1/(3F)}{\log3} > 0.63 l
\]
by the upper step gain, using \(\log2>0.693,\ \log3<1.099\). The distinct parity words and AM–GM at weight \(17/10\) give \(n(17/10)^{0.63l}\le(27/10)^l\), hence \(n\le(31/16)^l\). The latter bound holds also for \(n<l^3\) since \(l^3\le(31/16)^l\) for \(l\ge800\). Thus \(|U|\le2(31/16)^l\). The missing term at \(X_*\) costs at most \(2K(31/32)^L\). Summing the octave bounds for \(x\ge X_*\) costs at most \(128K(31/32)^L\).

Combining the estimates gives
\[
 \sum_{x\in A,\ x\text{ odd}}\!\frac1x
 \le \sum_{m=1}^L \frac{c_m t_m}{6MSA_0}
     +\frac{L\eta}{2}+\frac{(2M+L+2)K}{F}
     +130K(31/32)^L.
\]

## Checking the computation

Run in this directory with GCC or Clang supporting unsigned 128-bit integers, Python 3 and Lean 4.36 with Mathlib.

```sh
g++ -O3 -std=c++17 -march=native TernaryCharge.cpp -o ternary-charge
./ternary-charge | python3 TernaryCharge.py
lean BinaryChargeCover.lean
```

The C++ recurrence uses two tables of 32-bit scaled probabilities. A sum before halving including the rounding unit is at most \(2^{32}-1\). Grid coordinates in units of \(1/S\) and their raw updates fit in 64 bits. The \(35{,}308\) weighted terms have widths below \(2^{32}\) and probabilities below \(2^{31}\), so their sum fits in 128 bits. The checker uses rational arithmetic for every decision in the final bound. When \(a>2^{18}\) use \(c_m\le1/a\). When \(a<2^{-20}\) set \(a=0\) for an upper bound. Otherwise keep \(a\) as given. For the series evaluation round terms \(0\) through \(1024\) up in units of \(2^{-45}\) and bound the remaining series by \(1/(2(a+2049))\) via the decreasing integral. The resulting upper bounds after division by three are displayed rounded upward.

| Floor exponent | Main term | Total with errors |
|---:|---:|---:|
| 64 | 0.020988467903 | 0.020988531133 |
| 71 | 0.015125594243 | 0.015125657473 |
| 73 | 0.013790345247 | 0.013790408478 |

The floor verification is external. The claim for a specified path above its own floor neither assumes nor verifies any finite initial segment of Collatz.
