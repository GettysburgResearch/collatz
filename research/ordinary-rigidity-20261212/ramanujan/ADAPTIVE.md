# Reading a second progression after a first orbit label

**Proposed written consequence of [FLOW](FLOW.md) and [PAIR](PAIR.md).** A single cofactor can be reused after observing a deep terminal label, including the label of a signed trajectory. A short counted merger allows us to freeze the first label on small real intervals. The second progression parameters can be arbitrary functions of that label.

Take \(v\) uniform on the integers \([V,2V)\), \(L=\log V\). Write \(C_j(x)=(Q_j(x),T^j x)\) for the shortcut grade and state. For this note extend \(T\) to the integers by the same branches \(x/2,(3x+1)/2\) for even and odd \(x\) respectively. Let
\[
     M=M(v)=F_V(C_{H_1}(\epsilon_1 v),\ldots,C_{H_d}(\epsilon_d v)),
             \qquad \epsilon_i\in\{1,-1\},\qquad H_i\ge cL
\]
with fixed \(d,c>0\). There is no upper bound on these dates. For every possible \(m\), prescribe an odd \(1\le a_m\le V^C\) with \((a_m)_{S'}\le V^{o(1)}\) uniformly, for fixed finite \(S\supset\{2,3\}\). Prescribe integers \(B_m,r_m\) with \(B_m+a_m V\ge1,\ 0\le r_m<a_m\). Set
\[
        X_m=B_m+a_m v+r_m,\qquad X_{m,*}=B_m+a_m v+u_m,
\]
with \(u_m\) uniform on \([0,a_m)\), independent of \(v\).

* At arbitrary integer dates \(j_m\ge(\log a_m)/\nu+\delta L\) with fixed \(\delta>0\),
\[
  d_{\rm TV}\left(\mathcal L(M,C_{j_M}(X_M)),
                    \mathcal L(M,C_{j_M}(X_{M,*}))\right)=o(1).      \tag{1}
\]
* At a fixed number of nonnegative integer dates \(j_{i,m}\) satisfying
\(\max_{i,m}(\nu j_{i,m}-\log a_m)\le o(L)\), the conditional law given \(M\) of
\[
                 ((Q_{j_{i,M}}(X_M)-j_{i,M}/2)/\sqrt L)_i
\]
is within \(o(1)\) in **mean bounded-Lipschitz distance** of
\((\mathcal B(j_{i,M}/L)/2)_i\), where \(\mathcal B\) is an independent standard Brownian motion. Both conclusions allow the exponent of \(a_m\) to vary with \(m\).

## Freezing the label

Fix \(0<\alpha<1\) and partition \([V,2V)\) into complete intervals of \(U=\lfloor V^\alpha\rfloor\) consecutive integers with an incomplete interval of negligible probability. Given a complete interval, choose \(v'\) independently uniform on the same interval. We have
\[
                        \Pr(M(v')\ne M(v))\ll_{d,c}\sqrt\alpha+o(1).  \tag{2}
\]
Use the [PR146 counted merger estimate](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) at \(t=\lfloor\min(c L,\tfrac13\log_2V)\rfloor\). For a specified difference \(h=v'-v\) of absolute value less than \(U\), failure to have the same state and grade at \(t\) costs \(O(\sqrt{(1+\log(2+|h|))/t})\) on the binary period for either sign. This comparison also holds on negative integers. At equal grades the difference of the endpoints is unchanged by a common multiple of \(2^t\) added to the starts, by the exact affine formula. The success event is thus periodic on the whole integer line. Extend the sum over \(v\) for each \(h\) to the whole interval, paying \(O(2^t/V)\) for an incomplete period. Each admissible pair had weight \(1/(VU)\), so summation over \(|h|<U\) costs a factor at most two. Agreement persists through every later date, proving (2).

Replace \(M(v)\) by \(M(v')\) in both experiments of (1). Conditional on the block and \(v'\), the variables and the time are now fixed functions of \(v\) with deterministic parameters and a free interval of length \(U\). The positive translation condition holds on every block. The spacing is a fixed power at most of \(U\) and its rough factor \(U^{o(1)}\) for each fixed \(\alpha\). Apply PAIR uniformly. For the Brownian statement, the clocks are strictly precritical relative to \(U\), since
\(\log(a_m U)-\nu j_{i,m}\ge(\alpha+o(1))L\). Apply FLOW, scaling from \(\sqrt{\log U}\) to \(\sqrt L\), uniformly on the blocks. Uniformity follows by taking a subsequence of any putative violations with convergent \((\log a_m)/L,j_{i,m}/L\). The mean conditional metric is the supremum over tests that may depend arbitrarily on the discrete label and have norm at most one on each fiber. Its change on replacing the label in the sample and the Brownian comparison costs \(O(\Pr(M(v')\ne M(v)))\). Use (2), let \(V\to\infty\), then let \(\alpha\downarrow0\).

## Signed residues inside positive sources

For \(2V\le2^H,\ H=O(L)\), set \(g=Q_H(\pm v),\ b=T^H(\pm v)\). Then
\[
               T^H((2^H\pm1)v)=3^g v+b,\qquad
               Q_H((2^H\pm1)v)=g .
\]
The signed endpoints satisfy \(|b|\le3^g\) by translating by \(2^H\) to the other side of zero. Use \(M=(g,b), a_M=3^g\), reducing \(b\) modulo \(3^g\) and assigning the remaining multiple to \(B_M\). For example at \(j=\lfloor g\log 3/\nu\rfloor\), the excess
\[
      \frac{Q_{H+j}((2^H\pm1)v)-(H+j)/2-(g-H/2)}{\sqrt L}
\]
therefore has conditional Gaussian approximation with variance \(j/(4L)\) in the preceding metric. At every further date with at least \(\delta L\) additional ticks, (1) allows replacement of the exact post-\(H\) residue by a uniform one, retaining the label. This comparison alone does not determine the original signed grade.
