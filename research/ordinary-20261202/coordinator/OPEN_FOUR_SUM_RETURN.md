# Four-sum uniqueness on one progression of a nonperiodic ordinary path

Let \(T\) consecutive positive odd states of the actual shortcut orbit lie in \([S,3.15S]\), with \(S\to\infty\). Let \(b\le T<b'\) be consecutive continued-fraction denominators of \(\gamma=\log_23\), let \(h/b\) be the first convergent, and set \(\tau=b\gamma-h,\ K=\lfloor T/b\rfloor\). There is an absolute constant \(c>0\) such that
\[
       K>S^{.185}\quad\Longrightarrow\quad
                 b'\ge c\,(T/b)(S/T)^{1/7}.
\]
No upper bound on the irrationality measure is used. The individual arithmetic-progression conclusion below applies on shorter runs as well. Every ordinary orbit actually exits this strip: repetition would yield a positive cycle of spread at most 3.15, excluded by the [all-height cycle theorem](../edits/FOUR_SUM_CORRECTION.md) when \(S>1\). Hence the estimates apply without a separate distinctness assumption. In particular the previously established residence bounds for distinct runs in this strip also bound the time to physical exit. The earlier [open convergent-gap theorem](https://github.com/GettysburgResearch/collatz/blob/2f9aaed4/research/astra-critical-rigidity-20261128/cycles/CONFINED_CONVERGENT_GAPS.md) bounds pair-sum collisions; the [open matched-width theorem](https://github.com/GettysburgResearch/collatz/blob/2f9aaed4/research/astra-critical-rigidity-20261128/cycles/OPEN_MATCHED_WIDTH_RATES.md) also specifies stronger residence exponents under additional arithmetic inputs.

## One common normalization for real columns

All constants below can be chosen independent of the orbit. We may assume \(K\ge(\log_2 S)^8\). In particular \(b\to\infty\), and \(K|\tau|<1/b=o(1)\). The crude bound \(T=O(S^{.9})\) suffices here. Indeed, let \(m=\lceil\log_{16}(4S)\rceil\) and discard the last \(4m\) possible starts. Each remaining \(4m\)-bit raw parity string determines a different input modulo \(16^m\) by the shortcut parity bijection. Throughout the strip four consecutive odd decisions would give odd spread at least \((3/2)^3\), and three consecutive even decisions between odd inputs would require an odd valuation of at least four. The latter would send a state below \(S\). Therefore each disjoint four-bit block avoids 0000, 0001, 1000 and 1111, and \(T\le12^m+4m\).

Use \(v=1/32768\), \(L=2^{1-v}S\). Let \(E_t\) be the total true division exponent up to odd site \(x_t\), \(V_t=2^{E_t}x_t\), and put
\[
 F_t=\lfloor\log_2(x_0/L)+t\gamma\rfloor,\qquad
 f_t=\{\log_2(x_0/L)+t\gamma\}.
\]
For \(0\le i\le W=\lfloor K/(\log_2S)^6\rfloor\) define
\[
       Z_{t,i}=2^{-F_t-ih}V_{t+ib},\qquad c_{t,i}=Z_{t,i}/x_{t+ib}.
\]
Only use true dates inside the given segment. The product identity shows
\(\log_2(Z_{t,i}/L)=f_t+i\tau+O(T/S)\) uniformly. Since \(W|\tau|+T/S=o(1)\), every tag is one or two: \(Z\) lies strictly above \(3.15S/2\) and strictly below \(4S\), and its ratio to the actual odd state is a power of two. Rows above \(U=.65951\) have all tags two. Each true edge satisfies
\[
             2^{F_{t+1}-F_t} Z_{t+1,i}=3Z_{t,i}+c_{t,i}.
\]
The ideal winding is common, including when a column's own angular position passes the octave endpoint.

Take \(t_*=\lfloor T/2\rfloor\). If two distinct four-multisets of offsets have equal integer sums at that date, let \(P\) be their difference polynomial in the progression index. Apply the [five-interval reverse comparison and modulo-36 correction](../edits/FOUR_SUM_CORRECTION.md) backwards from \(t_*\) using the exact windings for \(a=\gamma-1\). The proof is pointwise at each preceding date and requires no cycle closure in this direction. At every preceding base with \(.82946<f_t<.83006\), both outer rows of the two-step comparison are forced two; the signed sum across the columns of \(Z_{t,i}+4c_{t-1,i}\) is zero. All these common windings concern true positive states.

## Actual geometric spacing on the progression

Choose \(t_0\ge3\) with \(f_{t_0}\) in the middle third of that fixed arc and \(t_0<T/8\). A sufficiently long fixed initial block of the irrational rotation meets this open interval for every starting angle. Since \(K|\tau|=o(1)\), all bases \(t_j=t_0+jb\) for \(0\le j\le N=\lfloor K/4\rfloor\) lie inside the arc, including room for the selected offsets. Their preceding phases stay away from the seam as well. Hence \(F_{t_j+ib}=F_{t_j}+ih\) and \(F_{t_j-1+ib}=F_{t_j-1}+ih\) throughout the relevant block. With
\[
                Y_j=Z_{t_j,0}+4c_{t_j-1,0}
\]
we obtain \(P(E)Y_j=0\) on every translate inside the string of \(N\) consecutive indices. The \(Y_j\) are integers of size \(O(S)\). Uniformly throughout the string,
\[
              Y_j/Z_{t_0,0}=2^{j\tau}+O(T/S)
\]
by summing the actual positive logarithmic errors, since \(K|\tau|=o(1)\).

For completeness, the sparse generating-series argument still has its full force at this open length. Its boundary coefficient norms and derivatives are at most \(S^{O(1)}\), since \(W\le T\ll S\), the integer labels are \(O(S)\), and there are at most eight monomials. For each denominator root the bound on degree times logarithmic height is \(O(W\log S/(N-W))=O((\log S)^{-5})\). Voutier's lower bound for a nontorsion root of degree at most \(W\) is \(\gg(\log S)^{-3}\), with the small degrees treated in the [effective recurrence proof](EFFECTIVE_RANK_RECURRENCE.md). The [seven-factor pivot lemma](SHRINKING_FOUR_SUM_ARC.md) therefore covers the denominator by at most seven torsion strides. Amplify them to strides in \([N/8192,N/4096]\) as there. The interior product coefficient vanishes. For the comparison sequence \(2^{j\tau}\) its absolute value is \(\gg (K|\tau|)^7\): both signs of \(\tau\) give \(|1-2^{-b_*\tau}|\gg b_*|\tau|\) for each amplified stride \(b_*\), and the common exponential prefactor is bounded away from zero. The replacement error is \(O(T/S)\). Thus for some absolute \(C\), whenever
\[
                      (K|\tau|)^7>C T/S
\]
all true four-sums of the \(W+1\) columns at the middle date are distinct. This assertion applies already under the polylogarithmic lower bound on \(K\) used above.

Record the future \(n=\lceil\log_3(64S)\rceil+2\) tags in these columns. They are distinct labels, because the original odd states are distinct. Equal vector four-sums force equal initial integer four-sums by the true recurrence and the common winding sum \(n\gamma+O(1)\). Fixed-interval equidistribution of the irrational rotation, uniformly in the translate, leaves at most \((\log_2(3.15/2)+o(1))n\) mixed dates. To see this directly, enclose the possible mixed phases between \(v-o(1)\) and \(v+\log_2(3.15/2)+o(1)\); first give the interval fixed slack and then take the slack to zero. The finite [binary four-sum code bound](../creative/BINARY_FOUR_SUM_PATH_BOUND.md) now gives
\[
   W+1\le S^{.44464\log_2(3.15/2)/\log_2 3+o(1)}
                  < S^{.1845}
\]
for sufficiently large \(S\). This contradicts \(K>S^{.185}\) because \(W\) loses only a polylogarithmic factor. In that case \(K|\tau|\ll(T/S)^{1/7}\), and \(1/(b+b')<|\tau|\) gives the stated lower bound on the next denominator.
