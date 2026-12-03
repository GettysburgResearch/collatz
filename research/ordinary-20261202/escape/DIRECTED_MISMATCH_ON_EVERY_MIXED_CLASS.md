# Both directions of a tripling disagreement occur on every eligible mixed class

Suppose a positive orbit misses 1 and write \(b(n)=1\) if \(n\) reaches 1, \(b(n)=0\) otherwise. Fix \(K\ge1,\ D\ge0\), any odd class \(q\equiv q_0\bmod 2^K\), and **any** residue \(q\equiv r\bmod 3^D\). The residue \(r\) may be zero. Suppose the two affine functions \(T^K(q),T^K(3q)\) of the unread binary quotient are different. In this precise class there exist ordinary \(q\) with \(b(q)=1,\ b(3q)=0\), and also ordinary \(q\) with the reverse two labels. In fact their counting functions \(N_{10}(X),N_{01}(X)\) up to \(X\) each satisfy, for a finite constant \(B\) depending on the class,
\[
 \limsup_{X\to\infty}\frac{(\log X)^B}{X}N_{10}(X)
 =\limsup_{X\to\infty}\frac{(\log X)^B}{X}N_{01}(X)=\infty .
\]
When the two functions are equal the entire binary class already gives an ordinary merger. Thus adding any number of prescribed ternary digits, including exact divisibility requirements, does not remove the directed supply on any remaining binary class. This is a deduction from the general affine-comparison theorem of [paper 225](https://rstation.ai/problems/collatz/papers/225/v1). It does not select a least disagreement or place the two orders at the same rank.

## Converting a ternary-unit progression to a binary progression

We use the earlier theorem in the following form. On a prescribed binary class of depth \(k\), if \(F(w)=3^\alpha w+\delta\) is positive on the tested positive inputs and \(T^k w,T^k F(w)\) are different affine functions, both directed lower estimates hold for every nonconstant invariant binary coloring. The proof of that theorem handles the general supplied affine comparator, not just two adjacent low prefixes.

First let \(x\equiv x_0\bmod 2^J3^d\) with \(d\ge1,\ 3\nmid x_0,\ J\ge0\), and choose \(e\ge1\) satisfying \(2^e x_0\equiv-1\bmod3^d\). Such an \(e\) exists because 2 is a primitive root modulo all powers of three. Write
\[
 t=d+e,\qquad a=(2^e x+1)/3^d,\qquad w=2^d a-1 .
\]
Here \(a\) is odd and the first \(d\) steps of \(w\) are odd, reaching \(3^d a-1=2^e x\). The next \(e\) steps are even. Thus \(T^t w=x\). As \(x\) advances by \(2^J3^d\), \(w\) advances by **exactly \(2^{J+t}\)**. Up to a finite initial segment the positive \(w\) form one complete binary class.

For any fixed comparison \(F(x)=3^\alpha x+\delta\) positive on the inputs considered, use the comparator
\[
 G(w)=3^{\alpha+d}(w+1)-3^\alpha 2^d+2^t\delta .
\]
On the constructed class \(G(w)=2^t F(x)\), so its first \(t\) steps are even and end at \(F(x)\). At clock \(t+J\), the two functions are precisely \(T^J x,T^J F(x)\) on the mixed progression. When these are distinct, the earlier theorem applies on the binary class for \(w,G(w)\). Invariance identifies the colors with those of \(x,F(x)\). The fixed positive affine relation between the two ranks preserves the quantitative limsup lower estimates. This proves the same directed bounds on any ternary-unit progression.

## An ordinary first step handles all other ternary residues

For odd \(q\), take
\[
 x=T(q)=(3q+1)/2,\qquad T(3q)=(9q+1)/2=3x-1 .
\]
Here \(x\) is always a unit modulo three. As \(q\) advances by \(2^K3^D\), \(x\) advances by \(2^{K-1}3^{D+1}\). Apply the unit argument with \(J=K-1,\ d=D+1,\ F(x)=3x-1\). Its distinctness condition is exactly the original test after \(K\) steps. Its proof also deals with \(J=0\), since the binary depth on which the earlier theorem is applied is \(t+J\ge1\). The two colors at the compared sites are \(b(q),b(3q)\). This proves the statement, including arbitrarily high prescribed ternary valuation on actual disagreeing cofactors.

For example, a proof that \(q\) and \(3q\) have the same convergence status throughout even a single nonfused mixed class would force convergence for all positive integers by contraposition. The numerical ranks arising from the two directed estimates may be arbitrarily large, and the bound supplies no upper limit on the least witness. All constants may depend on both prescribed precisions. [Exact replay](check_mixed_disagreement_lift.py).
