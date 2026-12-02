# A common binary and ternary rank interval at physical width three

Suppose a positive ordinary cycle has odd minimum \(s>1\), odd maximum \(M\le3s\), \(p\) odd sites and \(A\) raw shortcut sites. Put \(L=(3s+1)/2\). Raw means the shortcut which sends an odd \(x\) to \((3x+1)/2\) and an even \(x\) to \(x/2\). Its states lie between \(s\) and \((3M+1)/2<3L\). Every raw state is prime to three, as an odd edge outputs a ternary unit and an even edge preserves that property on a cycle. Distinct raw states therefore generate distinct rays under scaling by three. An earlier [native inversion argument](https://github.com/GettysburgResearch/collatz/blob/e082b95a503d622bbbd121801f6bcadcab50df05/research/astra-infinite-descent-20261127/cycles/NATIVE_INVERSIONS.md) uses this ray property.

Fold each raw state \(y\) to \(X=dy\in[L,3L)\) with \(d=1\) or \(3\). Let \(e_y=1\) when the true raw predecessor is odd and zero otherwise. If \(d=3\), then \(y<L\) and its predecessor must be even because \(L\) is the least successor of an odd state. Thus \(c=de_y\in\{0,1\}\). The inverse raw edge advances the lifted ray to \(2X-c\). This map strictly increases on fundamental labels. It is increasing across the seam as well. The least label is \(L\) and has correction one, so the first label and correction in the next period are \(3L,3\). Because \(3L-1\) is congruent to two modulo three, it could be fundamental only as a raw state. But the greatest raw state is at most \((9s+1)/2=3L-1\), and equality would require \(M=3s\), impossible for a ternary unit. Hence the last label is at most \(3L-2\). Its image is at most \(6L-4<6L-3\), the image of the first label in the next period. Extending commutes with multiplication by three and the true predecessors permute the rays. If \(X_t\) are the ordered labels, then
\[
 X_{t+A}=3X_t,\qquad X_{t+p}=2X_t-c_t.
\]
Indeed the rank translation counts the sum of ternary windings, which is the number \(p\) of odd raw predecessors, plus a telescoping change in the fold exponents.

The first \(p\) ternary labels are exactly the binary labels \(S_r\) of the odd states in \([L,2L)\), in the same order. Every binary label is either an odd state or twice an odd state \(y<L\). In the second case \(2y\) is a true raw predecessor. Every raw state in this interval is either odd or twice an odd state, since a raw multiple of four would be at least \(4s>2L\). The only invented ternary lift below \(2L\) is \(3s=2L-1\), which follows all the binary labels since \(M<3s\). Thus \(X_r=S_r\) for \(0\le r<p\) and \(X_p=3s=2S_0-1\).

The least binary label is \(S_0=L\), an odd state since a further immediate halving would leave the strip. The label \(2s\) maps one odd step later to the ray of \(L\) with binary winding two, so its rank is precisely \(2p-A\). In this chart the lower \(2p-A\) labels have common tag one and winding one. The remaining \(A-p\) labels have winding two. The forward binary update is exactly
\[
 S' = \left\lceil\frac{3S}{2^b}\right\rceil ,
\quad S=\left\lfloor\frac{2^b S'}3\right\rfloor.
\]
On winding-one rows \(S\) is odd. On winding-two rows \(S\) is one or two modulo four. For either winding the forward ceiling also carries \(S+1\) to \(S'+1\). These are identities for a purported cycle at or below width three. They impose no conclusion on the existence of that cycle by themselves.
