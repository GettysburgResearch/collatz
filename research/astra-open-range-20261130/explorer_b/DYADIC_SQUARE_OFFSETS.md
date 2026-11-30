# Uniform fractional-root probes from a directed square comparison

**Source-qualified conditional estimate.** Let \(T(2n)=n,\ T(2n+1)=3n+2\). Let \(f:\mathbb N_{>0}\to\{0,1\}\) be constant across each true edge above a fixed boundary \(B\). Suppose \(f(u)\le f(u^2)\) for every sufficiently large integer \(u\). For integers \(M\) large and \(1\le k\le (\log_2 M)/4\), every odd \(0<j<2^k\) satisfies
\[
 \frac1M\#\left\{M\le m<2M:\quad
 f(m)>f\left(\left\lfloor(m+j/2^k)^2\right\rfloor\right)\right\}
 \ \ll\ \min\!\left(1,\frac{k+1}{\sqrt{\log M}}\right).                 \tag{1}
\]
The same bound holds with both inequalities reversed. The bound is uniform over the numerators and the denominators in the specified range. It bounds the error for one probe, or the average over *any independently selected distribution* of the probes, provided the right side is averaged as well. The assertion makes no simultaneous pointwise claim for the entire mesh.

Write \(Q_h(x)\) for the number of odd inputs on the first \(h\) steps. The source input is the uniform counted collision tail for a fixed affine pair with fresh binary source \(x\):
\[
 \Pr_{x\in\mathbb Z_2}
 \bigl\{T^h x\ne T^h(3^g x+a)\bigr\}
 \le C_\eta(1+g+|3^{-g}a|^\eta)/\sqrt{1+h}.
                                                                    \tag{2}
\]
Here \(g\ge0\). For the stated upper bound one may use the event on the right side of the source's *counted* fusion formulation, since counted fusion implies actual coalescence at the same date and at every later date. This event is measurable modulo \(2^h\). See [Weaver 21 v2, §7, equation (23)](https://rstation.ai/problems/collatz/papers/21/v2) and [Leen's true affine-path theorem and verification scope](https://doi.org/10.5281/zenodo.23268751). In (2) the vertical bars around \(3^{-g}a\) denote the ordinary real magnitude.

Take \(h=\lfloor(\log_2 M)/3\rfloor\). For \(0\le v<2^s\), the \(s\)-step affine-slope identity gives
\[
 T^s(2^s w+v)=3^{Q_s(v)}w+T^s(v),\qquad
 0\le T^s(v)<3^{Q_s(v)}.                                           \tag{3}
\]
For the strict upper bound, extend the shortcut map to signed integers and take \(w=-1\): every negative integer has a negative successor. Thus the normalized offsets in every ensuing use of (2) are below one.

For \(u=2^k m+j\), the pair \(m,T^k u\) has form (2) with \(g\le k\). Uniform \(m\) on its octave projects to binary \(h\)-prefixes with density at most two relative to Haar once \(M\ge2^h\). Both paths exceed \(B\) until their fusion deadline for \(M\) sufficiently large, since every positive state is sent to at least half its value. The same applies to the first \(k\) steps of \(u\). It follows that \(f(u)=f(m)\) with failure cost \(O((k+1)/\sqrt{\log M})\).

Now put \(W=\lfloor u^2/4^k\rfloor\). Fix one class \(m=m_0+2^k v\), with \(0\le m_0<2^k\), and write \(c=2^k m_0+j\). The input \(u^2\) has the fixed residue \(r=c^2\bmod4^k\). By (3), \(T^{2k}(u^2)=3^{Q_{2k}(r)}W+T^{2k}(r)\). The ordinary range of \(v\) in its class contains at least \(2^h\) consecutive integers at these parameters for all sufficiently large \(M\). Furthermore
\[
 W=\left\lfloor c^2/4^k\right\rfloor+
 2\bigl[2^{2k-1}v^2+c v\bigr].
\]
The difference of the bracket at \(v,v'\) equals \((v-v')(2^{2k-1}(v+v')+c)\), with odd second factor. Hence it is a permutation modulo every \(2^a\). On a complete period \(W\) is Haar conditional on its one parity bit. The finite interval of \(v\)'s adds a density factor at most two, so (2) costs \(O((2k+1)/\sqrt{\log M})\) uniformly on *every* class \(m_0\). The first \(2k\) steps of \(u^2\) and the next \(h\) steps above are all above \(B\), by \(u^2\ge4^k M^2,\ W\ge M^2\). Consequently \(f(u^2)=f(W)\) outside the stated cost. The directed hypothesis on \(u\) proves (1).

Every even numerator reduces to a smaller denominator. At \(j=0\) the premise itself applies. Thus for \(k\le(\log M)^{1/2-\epsilon}\), one controls every individual member of a mesh with \(2^k\) points at error \(O((\log M)^{-\epsilon})\). This error is summable along geometrically growing logarithmic heights. At the two endpoints of a full square interval the change of root from \(m\) to \(m+1\) is also covered by (2) with \(g=0,a=1\).

**Remaining gap.** The [rounded-root discrepancy theorem](../explorer_c/ROUNDED_ROOT_COMPONENT_TRANSFER.md) tests all ordinary integers \(y\in[m^2,(m+1)^2)\). Distinct adjacent probes in (1) have spacing of order \(M2^{-k}\) in \(y\). The mesh estimate alone does not bound the discrepancy mass inside those gaps. Uniform angular weak convergence or exact Lebesgue measure of a limiting angular marginal does not settle the value of a mark on a growing distinguished mesh. The [local Lean equivalence](FULL_SQUARE_CRITERION.md) concerns *both* directions of the exact comparison; this note does not prove either direction for the actual basin of one.
