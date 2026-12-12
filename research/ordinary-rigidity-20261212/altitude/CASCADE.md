# Almost the whole leading binary expansion on any long high path

**PROPOSED written theorem.** This concerns the actual sequence of positive odd states. No upper bound on the peak, no periodicity, no hypothesis on the distribution of division counts and no averaging over starting integers are required. We follow one path. A repeated differencing argument moves a Fourier test from the interior of the binary expansion toward the leading end until ordinary rotation discrepancy becomes effective.

Fix any \(a>0\). Let \(n\to\infty\), \(P\ge 2^{an}\), and take any P successive positive odd states
\[
             2^{e_i}x_{i+1}=3x_i+1,\qquad e_i\ge1,\qquad x_i\ge2^n .
\]
Put
\[
       \alpha_i=\{\log_2 x_i\},\qquad Y_i=2^{n+\alpha_i}.
\]
Each \(\lfloor Y_i\rfloor\) consists of **the leading \(n+1\) actual bits** of \(x_i\). Write \(e(u)=\exp(2\pi i u)\), \(L_n=\log_2(n+2)\). There are constants \(C,c>0\) depending only on a such that for **every real** \(t\ne0\) with \(j=-\log_2|t|\in[0,n]\),
\[
 \boxed{\displaystyle
 F(t):=\left|P^{-1}\sum_{i=0}^{P-1}e(t Y_i)\right|
             \le C\left(2^{-c j/L_n}+2^{j-n}\right).}               \tag{1}
\]
On each fixed interior interval \(\epsilon n\le j\le(1-\epsilon)n\), one has the stronger bound \(O_{a,\epsilon}(2^{-c_{a,\epsilon} n})\).

In particular one can prescribe a moving cut j in these leading bits, counting positions from zero at the bottom of this prefix. Every fixed k-bit word occurs at the cut in a fraction \(2^{-k}+o(1)\) of the rows whenever
\[
                 j/L_n\to\infty,\qquad n-j\to\infty.               \tag{2}
\]
The cut uses positions \(j-1,\ldots,j-k\). No averaging over j is needed. This also holds jointly at any fixed number of such cuts whose pairwise distances go to infinity. Thus the fraction of rows whose leading \(n+1\) bits have a frequency of any given fixed word differing from \(2^{-k}\) by more than a fixed positive tolerance tends to zero. These consequences are proved below.

For comparison, [Paper 170](https://rstation.ai/problems/collatz/papers/170) studies binary-window limits and explains the difficulty with the parity boundary. [PR215, interior rigidity](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/cycles/phase10/INTERIOR_RIGIDITY.md) uses direct rotation discrepancy at individual levels in the top part of a periodic grid. Here we use small shifts with nearly equal rotation angles. At each shift the multiplicative main terms nearly cancel **before** we take a new Fourier average over the same P rows. The new frequency is roughly the square of the old one. Controlling the competition between frequency decrease and the loss from squaring the average is what gives the logarithmic scale in (1).

## 1. Rotation at small frequencies

Write \(\gamma=\log_2 3\). The classical [Baker–Wüstholz lower bound, Theorem 5.2.3](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf) gives constants \(c_0>0,B\ge1\) with
\[
                          \|q\gamma\|\ge c_0 q^{-B}\quad(q\ge1).      \tag{3}
\]
This applies since \(q\log3-p\log2\ne0\) and one takes p the nearest integer to \(q\gamma\). Throughout, \(\|\cdot\|\) is the distance to the nearest integer.

The angle sequence has interval discrepancy \(O_a(2^{-d n})\) for some \(0<d<\min(a/10,1/10)\). Indeed
\[
      \alpha_{i+h}=\{\alpha_i+h\gamma+E_{i,h}\},\qquad
                 0\le E_{i,h}\le h2^{-n},                           \tag{4}
\]
by summing \(\log_2(1+1/(3x_s))\), and the halving counts are integers. Partition into blocks of \(\lfloor 2^{\min(a,1)n/2}\rfloor\) dates and a remainder. Within a block of length M compare with the exact rotation from its first angle, at distance at most \(M2^{-n}\). A reduced pigeonhole approximant \(p/q\) with \(q\le\sqrt M\), \(|q\gamma-p|\ll M^{-1/2}\) has \(q\gg M^{1/(2B)}\). On every q consecutive rotation dates the comparison with the translated rational grid costs \(O(q^{-1}+M^{-1/2})\) in discrepancy. The remaining fewer than q dates in the block, and the unfinished final block, also have exponentially small relative weight. This proves the claimed discrepancy.

Integration by parts, or integration against the discrepancy function, now gives
\[
                   F(t)\ll 2^{j-n}+(1+2^{n-j})2^{-dn}.              \tag{5}
\]
Indeed the variation of \(e(t2^{n+u})\) on \(0\le u\le1\) is \(O(2^{n-j})\). For the integral itself substitute \(v=2^u\) and integrate \(e(t2^n v)/(v\log2)\) by parts. This proves (1) for \(j\ge (1-d/2)n\).

## 2. A finite shift inequality

Choose integers \(J\ge2,q\ge1\) and write \(\beta=q\gamma-\lfloor q\gamma\rceil\), using the nearest integer. Assume \(J|\beta|\le1/8,\ Jq\le P/4,\ Jq2^{-n}\le1/8\). Put \(\lambda_r=2^{r\beta}\) for \(0\le r<J\). Then
\[
 F(t)^2\le J^{-1}+
 \max_{0\le r<s<J}F(t(\lambda_s-\lambda_r))
 +C_a\left( Jq/P+J|\beta|+2^{-dn}+|t|Jq\right).                    \tag{6}
\]
The multipliers satisfy
\[
          c_1|\beta|\le|\lambda_s-\lambda_r|\le C_1 J|\beta|.        \tag{7}
\]
For the proof, translate the original average by rq dates with cyclic indexing and average over r. Apply Cauchy–Schwarz in the date variable. The diagonal terms contribute \(1/J\). Outside the last Jq dates, and outside the angles within \(J|\beta|+Jq2^{-n}\) of zero on the circle, (4) gives
\[
                Y_{i+rq}=\lambda_r Y_i+O(Jq)
                       \qquad(0\le r<J).
\]
All lift errors are bounded because \(2^{\alpha_i}\le2\). The exceptional fraction is \(O_a(Jq/P+J|\beta|+Jq2^{-n}+2^{-dn})\) by discrepancy, and \(Jq2^{-n}\le |t|Jq\) in our range. The phase error in each correlation is \(O(|t|Jq)\). This proves (6), and (7) follows by the mean value theorem. The averages on the right have the **original** horizon and the original states.

## 3. The middle range

For each fixed \(0<b<1-d/2\), we prove \(F(t)\ll_b 2^{-c_b n}\) for \(bn\le j\le(1-d/2)n\), suppressing dependence on a. Choose a fixed small \(u>0\) with
\[
                8u<\min(b,a,d),\qquad 5u<d/4 .
\]
By the rational grid argument used in Section 1, the first \(\lfloor 2^{4un}\rfloor\) pure rotation dates have discrepancy \(O(2^{-c_2 u n})\) for some \(c_2>0\) depending only on (3). Thus for fixed \(v>0\) sufficiently small in terms of u, with \(v<u\), we can choose \(1\le q\le2^{4un}\) with
\[
                        2^{-vn}\le |\beta|\le 2\cdot2^{-vn}.
\]
Use \(J=\lfloor2^{vn/2}\rfloor\). All error terms in (6), including \(1/J\), are \(O(2^{-c_3n})\). Every new j in (6) increases by at least \(vn/3\) and at most \(2vn\), by (7), for large n. Iterate until the first crossing of \((1-d/2)n\). The number of applications is bounded in terms of b and a, and there is no overshoot beyond \((1-d/4)n\). Estimate (5) at the exit gives a power saving there. The bounded number of square roots in (6) retains a power saving. This proves the middle estimate and the claimed interior sharpening.

## 4. Repeated squaring near the bottom of the prefix

Fix b positive and small enough that \(2b<\min(a,d,1)\) and \((B+2)b<1-d/2\). We record a consequence of (6). At \(0\le j<bn\) put \(p=F(t)>0,\ w=-\log_2 p\). There is a fixed constant \(C_4\) such that if \(j\ge C_4(1+w)\) and n is sufficiently large, there is a real \(t'\ne0\) with
\[
 \begin{split}
  j'=-\log_2|t'|&\ge2j-6w-C_4,\qquad j'\le (B+2)j,\\
  w'=-\log_2 F(t')&\le2w+1 .                                       \tag{8}
 \end{split}
\]
Indeed choose a large fixed K, \(J=\lceil Kp^{-2}\rceil\) and \(Q=\lfloor2^j p^4/K^2\rfloor\). Take \(q\le Q\) by pigeonhole with \(0<|\beta|\le1/Q\). For \(C_4\) sufficiently large all assumptions of (6) hold. More explicitly,
\[
   J^{-1}\le p^2/K,\quad |t|Jq\le2p^2/K,\quad
   J|\beta|\ll K^3 2^{-j+6w},\quad Jq/P\le2p^2\,2^{j-an}/K .
\]
First take K large compared with the constants in (6), then \(C_4\) large compared with \(1+\log K\). The total cost in (6) is at most \(p^2/2\). Choose an off-diagonal pair attaining the maximum. Its frequency satisfies (8) by (7), the bound on \(J|\beta|\), and (3) with \(Q\le2^j\).

For precision about the iteration, set \(W=w+1\), and increase a fixed constant D so (8) applies whenever \(j\ge D W\), with
\[
                   W'\le2W,\qquad j'\ge 2j-DW.                      \tag{9}
\]
Starting from \(j_0<bn\), suppose \(j_0\ge 8D L_n W_0\). Until the first crossing of \(bn\), for \(r\le \lceil L_n\rceil\) we have
\[
  W_r\le 2^r W_0,\qquad
  j_r\ge 2^r(j_0-rD W_0/2)\ge 2^{r-1}j_0 .
\]
These inequalities justify the hypotheses at every step by induction. They also force a crossing by that many steps. At the first crossing,
\[
     bn\le j_r\le (B+2)bn,\qquad
                    W_r\le 2 j_r W_0/j_0\le n/(4D L_n).
\]
This contradicts the exponential middle estimate for all sufficiently large n. Therefore \(j_0<8D L_n(w_0+1)\), proving (1) near the bottom as well.

## 5. Consequences for one ordinary trajectory

For any fixed nonzero integer m, the frequency \(m2^{-j}\) has the required decay under (2). Weyl's criterion gives the uniform law of \(\{Y_i/2^j\}\), and its first k fractional bits give exactly the k specified bits. For separated cuts and fixed nonzero Fourier vector, the term at the smallest cut with nonzero coefficient dominates the sum, so (1) applies to the combined frequency as well. This gives the joint assertion. All convergences are uniform under the displayed asymptotic requirements, as is seen by taking a countersequence.

To obtain the statement for individual rows, take two independent uniform cuts in the allowed range \(k,\ldots,n\) on the **same** uniformly sampled row. Outside a vanishing fraction of pairs, both cuts and their separation are at least \(\sqrt n\) from the relevant boundaries (for separation only its lower bound matters). The joint estimate and then the single estimate give convergence of the first and second moments of the empirical frequency to \(2^{-k}\) and \(2^{-2k}\), respectively. Chebyshev proves the assertion. For example, for all but \(o(P)\) rows the number of unequal adjacent bits among those leading \(n+1\) digits is \((1/2+o(1))n\).

### Cycles and escapes

For a hypothetical sequence of primitive positive integer cycles with minima \(m\to\infty\), the odd period p is at least a fixed positive power of m. In fact if A is the total number of halvings,
\[
          c_0 p^{-B}\le |A-p\gamma|
                  \le p/(3m\log2)
\]
by (3) and the product of the odd equations. Thus one may take \(n=\lfloor\log_2 m\rfloor\) and any fixed \(a<1/(B+1)\). No bound on the peak or on the ratio of peak to minimum is needed. If additionally the maximum has logarithm \((1+o(1))\log m\), the individual-row conclusion holds for the **whole** binary expansions at all but a vanishing fraction of the phases, since only \(o(n)\) digits were omitted.

On an escape, every sufficiently late block of \(\lceil2^{an}\rceil\) odd states lies above \(2^n\) for each fixed n. The above uniform error bounds apply to every such block for large n. A high block of only O(n) steps is a different regime, where the [triangle bound](../iris/TRIANGLES.md) and its [Lean version](../iris/CHANGE_BOARD.md) apply.

**Scope.** The cut in (2) can lie within a few powers of \(\log n\) positions of the bottom of the indicated prefix. It need not follow the units bit of a moving state, and it cannot be the final few positions under this proof. Normality of long leading parts is compatible with biased low bits and does not imply a mean division count or convergence.


## Lean check

[Cascade.lean](Cascade.lean) proves two finite parts with Mathlib v4.36.0. Its amplitudes use radians, so pass the parameter \(2\pi t\).

* `Altitude.phase_shifts` treats J permutations of a finite array, any real multipliers and an upper bound E on the clipped phase errors at each row. It proves the squared-amplitude inequality with cost \(1/J+4\operatorname{mean} E\) in addition to the off-diagonal amplitude bound. This is the Cauchy and error step in (6). Cyclic shifts are permutations. For the exceptional dates take E equal to one.
* `Altitude.barrier` treats any set of admissible pairs \((j,W)\) with the transition inequalities (9), an upper bound U on the next j, and a threshold T at most \(2^L\). If all pairs in the crossed band satisfy \(j<D L W\), it proves \(j<2D L W\) below the band. Use \(T=bn\), \(U=(B+2)bn\) and \(L=\lceil L_n\rceil\). The exponential middle estimate supplies the band hypothesis for sufficiently large n.

The angle identity, rotation discrepancy, parameter choices, logarithms and statistical corollaries are written mathematical arguments.
