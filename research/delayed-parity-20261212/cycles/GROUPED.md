# A period bound below 0.390 by grouping the disjoint differences

**PROPOSED written theorem with an integer certificate.** On any sequence of distinct positive ordinary Collatz cycles with minimum \(s\), least odd period \(p\), and \(o(p)\) of the odd states at or above \(4s\),
\[
               \limsup\frac{\log p}{\log s}<0.38997.                \tag{1}
\]
This includes the condition with threshold \((4+o(1))s\) by phase equidistribution. We impose no extra condition on the valuations. This refines \(0.393\) in [PR 233, AXES](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md). We use the written proof there, including its use of the classical rational Subspace Theorem at \(\infty,2,3\). There is still a gap to \(1/3\).

## 1. A substitution in the joint estimate

Use AXES §§1–3, including its rational parameters and binary logarithms. Here are the details of what changes. The odd cycle is reduced in AXES §4 to a family of \(M\) paths of bounded integers with common windings \(b_i=\lfloor u+(i+1)\gamma\rfloor-\lfloor u+i\gamma\rfloor\), \(\gamma=\log_2 3\), on \(LN\) dates for large fixed L and \(N=\lfloor\log_3 s\rfloor\). Across two paths the differences satisfy
\[
 2^{b_i}\Delta X_{i+1}=3\Delta X_i+\Delta w_i
\]
with binary w. We have \(\log M\ge\log p-o(N)\). Apart from \(o(N)\) marked dates and boundary fragments, the letters are R (the triangle \(00,01,11\) with windings \(12\)) or T (one free bit with winding \(2\)). Their signed carry sets are \(\{0,\pm2,\pm3,\pm5\}\) and \(\{0,\pm1\}\), respectively. Each nonzero carry uniquely specifies both letters in an ordered pair. This lets AXES form up to four successive difference coordinates by pairing among representations of earlier differences. At each letter at most one coordinate has nonzero carry.

Fix any partition of the original free letters into consecutive groups of bounded length, keeping exceptional letters separate. This partition stays fixed across tuples. For \(1\le j\le4\), the letter in the joint moment is a vector in \(\mathbb Z^j\). It is zero with weight \(w_{j,0}\) or a nonzero signed carry on axis r with weight \(w_{j,r}\), with the weights of AXES §3 for this letter. For a group W of h dates, write i for a letter's first date within W, \(l_i\) for its length, \(B_i\) for the sum of earlier windings in W, and \(d_i\) for its vector. Form
\[
           C=\sum_i 3^{h-i-l_i}2^{B_i}d_i
                              \pmod {3^h}.
\]
Let \(\mathcal M_j(W)\) be the sum of product weights of four independent choices of these vector strings for which the four values of C sum to zero in \((\mathbb Z/3^h)^j\).

In AXES (5) at stage j we may replace the sum of separate log moments by the sum over groups of \(E_j(W)=\log_2\mathcal M_j(W)\). In fact in the proof of AXES (6) the arithmetic list bound has already fixed a vector of signed fourfold sums of the segment carries. Remove the newest complete group by reducing modulo \(3^h\) in every coordinate. Its sum of four C's is prescribed, since the common power of two is a unit. By symmetry under negation the two-copy histogram H is symmetric. The weight of solutions for prescribed residue v is \((H*H)(v)\le\sum H^2=(H*H)(0)\) by Cauchy. Given any choice, subtract and divide by \(3^h\), then repeat. This groups the carry conditions without permitting each letter separately to take its worst residue. Boundedly many cut groups per window can be charged at a bounded cost. Thus both the segment bound and the geometric-mean step give exactly the asserted replacement.

## 2. Why the terminal estimate survives

Use the **original** AXES (3) as the terminal estimate at dimension four. It works with arbitrary masks, including the extra letters frozen by the four nonzero axes. Therefore \(w_{4,0}=v_a\) on the free letters unused by those axes is still available. No uniform grouped bound on all these extra masks is needed.

More precisely, assign each \(E_j(W)\) to the first date of W, and zero to its other dates. Retain the original separate charges for exceptional letters, including zero for originally frozen letters. Within AXES (10)–(11) keep the same weights and \(\psi_j\), and set
\[
 d_4=\sigma E_4/4,\qquad d_j=\sigma E_j/8+d_{j+1}/2
             \quad (j=3,2,1),\qquad \sigma=7/15.
\]
The terminal estimate and the modified joint estimate give (10) for \(j=4\). The same Cauchy step (11) then gives it for \(j=3,2,1\). Indeed the factor containing the prefix count and weight ratio still uses exactly the pointwise inequality \(2\psi_j(r)+\lambda u_a1_{r=0}-\psi_{j+1}(r)\le\sigma\log_2 w_{j,r}\) on each originally free letter, \(\lambda=13/20\), \(u_a=\log_2 a\). Only the subsequent sum over tuples uses the grouped moments. All new costs are bounded functions on dates and restricting to a subinterval affects at most two boundary groups. Thus the averaging and margin errors are unchanged in order.

At stage zero use the initial Cauchy step of AXES, retaining the new cost instead of bounding it by \(c_a\). The cost per group is
\[
 \begin{split}
 c(W)&=\tfrac12\lambda\sum_{i\in W}u_{a_i}
                  +\tfrac{\sigma}{64}(4E_1(W)+2E_2(W)+E_3(W)+E_4(W)),\\
 \frac{\log_2 M}{N}&\le\frac1{LN}\sum_W c(W)+\eta+o(1)
 \end{split}                                                       \tag{2}
\]
for arbitrarily small fixed \(\eta>0\) and sufficiently large fixed L. Here \(u_a\) is charged once per letter. The \(o(N)\) exceptional letters disappear in \(o(1)\).

## 3. Return groups

Use the blocks RTR and RTRR of [RECIPROCITY §2](RECIPROCITY.md#2-a-complete-first-moment-at-either-prime). Group seven consecutive blocks at a time. Keep only intact groups, discarding into exceptional letters any group meeting a mark or an endpoint. The phase at a T lies in \([2-\gamma,\gamma-1)\) since this is the second two in a double two. Between consecutive T's the phase moves by \(5\gamma-8\) for the five-date block and \(7\gamma-11\) for the seven-date block. These are the only representatives of the increments modulo one in \((-(2\gamma-3),2\gamma-3)\). Thus the eight partial sums, starting with zero and ending after the seventh block, have range less than \(2\gamma-3\). A final incomplete return can be discarded.

The integer check below allows eight words of seven blocks. Seven have three long blocks, one has four. Their costs from (2) satisfy
\[
 \begin{array}{c|cc}
      \#\{\text{long blocks}\}&3&4\\ \hline
      c(W)\text{ less than}&25.3473&26.5166.
 \end{array}
\]
There are \(2\gamma-3\) singleton twos and \(8-5\gamma\) long blocks per date up to vanishing error. Therefore writing \(\tau=(2\gamma-3)/7\) and \(\delta=8-5\gamma-3\tau\), there are \(\tau-\delta\) and \(\delta\) groups of the two types per date. The ratio in (1) has limsup at most
\[
           \frac{25.3473(\tau-\delta)+26.5166\delta}{\gamma}
                         < 0.38997
\]
by (2) and \(\log_2 s=\gamma N+O(1)\).

## 4. Integer check

Run the accompanying Python script check_grouped.py with Python 3 and assertions enabled. For each letter and j, clear the weight denominators and convolve the vector histogram four times on the **integers**. For each group work backwards, starting with the zero carry v. A fourfold vector digit sum d contributes the new carry
\[
                            v'=(Bv+d)/A
\]
only if integral in every coordinate, with \((B,A)=(8,9)\) for R or \((4,3)\) for T. This follows by factoring out the common preceding power of two and dividing by the modulus of the newest letter. After all letters the final carry is unrestricted because the target is zero modulo \(3^h\). The script stores absolute coordinate values because every independent sign flip preserves the transition weights. Summing the final histogram and dividing by all the cleared denominators gives the grouped moment exactly.

To bound \(\log_2 x\), round up to integer n and take \(h=\max(0,\operatorname{bitlength}(n)-30)\). The returned upper bound is \(h+\operatorname{bitlength}((\lfloor n/2^h\rfloor+1)^{1000})/1000\). Interval checks use \(1.584962<\gamma<1.584963\) by integer powers. The last strict inequality is linear after clearing \(\gamma\), so it suffices to check both endpoints.
