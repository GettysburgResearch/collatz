# Two more extreme positions fail the common end-tag tests

Under the ordinary-cycle hypotheses and effective two-logarithm input of the [fourth-difference code](../creative/FOURTH_DIFFERENCE_CODE.md), a cycle with odd extrema \(s,M\) and \(M<3s\) has maximum displacement \(k\le5\). The new cases are \(k=6,7\). The finite endpoint-tag calculation uses the same physical bits for every stencil width. The code argument below also applies to the separate tests of longer native segments.

## Which stencils require exits in both directions

Let \(Q(T)=\prod_{i=1}^h(T^{b_i}-1)\), with \(h=5\) or \(6\), \(1\le b_1\le\cdots\le b_h\), and \(W=\sum b_i\le30\). Require that the positive and the negative coefficient masses are each at most six. Write \(m=b_1,\ g=\gcd_i b_i,\ L=\operatorname{lcm}_i b_i\). Among all 30 qualifying stencils the largest \(L\) is 2,310, and every sixth-order stencil has \(m=1\).

Write \(p\) for the primitive period, \(l=\log_2p>2^{25}\), and \(q=A-p\) for the reduced rank rotation. The established estimates give \(p^2<s<2p^{5.055}\). In the octave cut \(W\) ranks before \(2s\), let \(Z,c\) be the fundamental labels and tags and let \(V_r=Z_r+4c_{r-q}\) on the high arc. If either sign is unable to exit \([-3,3]\) at the compressed exceptional steps, the [one-sided sign-run argument](../coordinator/EXTREME_RANK_MASKS.md) gives one weak sign for \(G=Q(E)V\) on \(.80<r/p<.90\). Indeed the mass bound controls the tag differences by six. The \(W-k+1\) possibly exceptional starts are exactly those whose stencil crosses both physical endpoints. In the strict-sign alternative for \(Q(E)Z\), the two forced high rows \(4u,4v\) on this arc have the same strict sign. In the other alternative, \(u\le1\) holds throughout or \(u\ge-1\) holds throughout. In all cases \(8v=9u+d\), \(|d|\le6\) and \(G=36(v-u)\) give the asserted sign.

This sign is nonnegative. At \(r=\lceil.8102p\rceil\) take \(t=\lfloor p/10000\rfloor\). Convolution by the \(h\) positive geometric sums of length \(t\) and strides \(b_i\) evaluates to \(\prod_i(E^{tb_i}-1)V_r\), with support in the sign arc. Its exponential main term is at least \(s(t/(2p))^h\) by the [anchored rank estimate](../creative/ANCHORED_SIXTH_DIFFERENCE.md). Its total error in absolute value is at most \(3p\,2^h\). Since \(s>p^2,\ h\le6,\ l>2^{25}\), the convolution is strictly positive.

There is no segment of consecutive points of an arithmetic progression of step \(g\) in \((.810p,.811p)\), spanning at least \(100L\) ranks, on which \(G\) vanishes. On that progression \(Q(E)\) acts as the polynomial with strides \(b_i/g\) in the step-\(g\) shift. It divides \((T^{L/g}-1)^h\), so along physical stride \(L\) the corrected labels agree, throughout the interior, with a polynomial of degree at most \(h-1\le5\). More explicitly the divided recurrence uses at most \(hL\) consecutive physical ranks of zero rows to produce one vanishing \(h\)-th difference of step \(L\). The segment provides at least 80 successive evaluations. The polynomial is nonconstant because
\[
 Z_{u+L}/Z_u\ \ge\ 2^{L/p-p/(2s)},\qquad Z_u>s>p^2,
\]
so the true increase exceeds four, while the correction takes just the values four and eight. The [nine ternary lifts](../creative/SIXTEEN_RESIDUAL_RANKS.md) use only polynomial indices through \(4+9\cdot8=76\). All involved true labels lie in the same auxiliary octave as in that proof, and the first \(100L+W<2^{19}\) auxiliary ranks lie below \(2s\). Thus their hereditary two-child restriction and the two possible translates exclude these nine lifts. The shift from the original cutoff is at most 30 ranks.

For order six, smooth again at \(r=\lceil.8102p\rceil\), \(t=\lfloor p/10000\rfloor\). At offsets from \(t/2\) through \(3t/4\) each coefficient is at least \((t/64)^5\). Choose the five other indices up to \(\lfloor t/64\rfloor\) and complete with the first unit stride, using \(W\le30\). Here \(g=1\), so at least \(t/(1000L)\) entries are positive by the zero obstruction. The convolution has absolute value at most \(320s\), since the corrected labels in the octave are below \(5s\). This forces \(p^6<2^{200}p^{5.055}\), impossible at the period floor.

## Decoding a fifth-order obstruction

For order five take \(K=(T-1)(T^2-1)(T^3-1)(T^5-1)\). Independently of the rank, draw \(a\) from the [spectral averaging law](../coordinator/DILATED_FOURTH_DIFFERENCE.md) multiplied by \(1024L\). Its squared Fourier bound is unchanged by precomposing the angle with this integer. Then \(\log_2 a_{\max}<28822,\ \mathbb E\log_2 a<14422\), every \(a\) is divisible by \(L\), and \(a>W^2\).

Put \(B=m2^{19}\). The quotient
\[
                   U(T)=(T^B-1)K(T^a)/Q(T)
\]
is a product of five nonnegative geometric sums. Match \(m\) with \(B\), and the other four strides with \(a,2a,3a,5a\) in order. The support of the last four factors contains a representative \(e\le W^2\) of each class in \(g\mathbb Z/m\mathbb Z\). Indeed the four strides generate that finite group under addition. A shortest directed path to a class has length at most \(m/g-1\), and the number of copies available from each factor is at least \(m/g-1\). The first geometric sum supplies the shifts \(0,m,\ldots,B-m\). Therefore the support of \(U\) contains **every multiple of \(g\)** from \(W^2\) to \(B-m\). This includes a segment of physical span \(100L\), since \(30^2+100\cdot2310+30<2^{19}\).

At each tested rank \(j\), the support for \(G\) stays in its sign arc. The short continuous progression just found lies in its zero-obstruction interval \((.810p,.811p)\). Hence
\[
                K(E^a)V_{j+B}-K(E^a)V_j=U(E)G_j>0 .
\]
Use the \(N=\lfloor p/2^{25}\rfloor\) starting ranks from \(r=\lceil.8102p\rceil\) as before. The bounds on \(a,B,N\) place all required labels on their respective arcs. Within each residue modulo \(B\) the fourth difference of \(V\) is strictly increasing. Its correction from the true integer \(X_a(j)=K(E^a)Z_j\) has absolute value at most 16. A value of \(X_a\) therefore has multiplicity at most \(33B<2^{30}\). In particular \(H(X_a)>l-56\) under uniform choice of the \(N\) ranks.

The diameter of \(X_a\) is below \(a^4D\) with \(D=512p^{1.055}\), since the anchored exponential and its error give \(|X_a|\le120s(a/p)^4+16p\) and \(s<2p^{5.055}\). The [common calendar and residue decoder](../creative/FOURTH_DIFFERENCE_CODE.md) now apply, replacing its cutoff by \(N+11a_{\max}+W+20\) ranks below \(2s\). This has the same first \(N+11a_{\max}\) odd labels and the same added arc length \(<.000059p\); the starting labels on the high arc are unchanged. Use \(n=\lceil\log_3(2D)\rceil+1\), so \(n\le(1.055l+10)/\log_23+2\). The average cost for the residual integer is at most \(1+4\mathbb E\log_2a\). The fraction of active dates, finite-row variance and [integer entropy estimate](INTEGER_ROW_ENTROPY.md) give
\[
 l-56 < 1+4\cdot14422+2.556\,(\,.585028n+2\,).
\]
Even using \(\log_23>1.584\), the right-hand slope is below 1 and the contradiction has over 78,000 bits of margin at \(l=2^{25}\). Thus every fifth-order stencil in the catalogue, like each sixth-order stencil, requires both signs of exit.

## Common endpoint masks

For a stencil of width \(W\) and exceptional cut \(k\le d\le W\), the departure stencil has baseline tag one up to index \(d-1\), tag two at \(d\) (the actual \(2s\)), and unknown upper bits thereafter. The arrival has baseline two, tag one at \(d-k\) (the actual \(M\)), and possible lower odd bits before that. The successive upper and lower unknown bits count outwards from these very same labels for every width. From their signed stencil sums \(z,y\) the compressed step sends an integer \(h\in[-3,3]\) to \((9h+3z+2y)/8\). For each stencil retain a mask only if some exceptional cut permits a positive exit and some cut permits a negative exit.

The [standard-library replay](check_joint_fifth_masks.py) starts with no unknowns and extends by the four possible settings of the newly visible pair of bits at each width. It scans every partition of that width into five or six strides with both masses at most six. At \(k=7\) the widths 10, 11, 12 leave respectively 4, 4, 0 masks. At \(k=6\) the widths 24 through 30 leave respectively 352, 233, 140, 30, 16, 32, 0 masks. Since every necessary exit is tested on common physical bits, neither displacement can occur.
