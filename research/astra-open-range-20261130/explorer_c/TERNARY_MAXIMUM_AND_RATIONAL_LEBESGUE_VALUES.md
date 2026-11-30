# The incoming maximum on the ternary space

**Source-qualified written theorem.** A possible way to bound the [incoming loss on one ordinary escape](INCOMING_EXTREMAL_HEIGHT_AND_CALIBRATED_SPINE.md) is to regard its numerator as a function on the compact ternary integers. This section determines its Haar integrability, rational poles, and differentiation at every rational nonpole. The ordinary moving-height bound needed for extinction remains open.

On \(G=\mathbb Z_3\) use \(I_e(z)=(2^ez-1)/3\), \(J_e=3/2^e\), and \(F_e(t)=(3t+1)/2^e\) for \(e\ge1\). Retain an inverse only from a unit target to a unit source. Starting at \(z\), a backwards word \(w=(e_1,\ldots,e_k)\) is legal when all these inverses exist. Put
\[
 J_w=\prod_{i\le k}J_{e_i},\quad
 B_w=\tfrac13\sum_{j=1}^k J_{(e_1,\ldots,e_j)},\quad
 B_k(z)=\sup_{|w|=k,\ {\rm legal}} B_w,\quad B=\sup_k B_k .
\]
Empty suprema are set to zero. All unit vertices have a unit child, so \(B_k\uparrow B\). The upper bound \(B_k\le(3/2)^k-1\) is uniform. At every positive ordinary odd unit \(y\), \(B(y)=y-a(y)\) with \(a\) defined in (1) of the preceding paper, since \(y=B_w+J_w I_w(y)\).

1. For every \(1<p<2\), \(B\in L^p(G)\) for ternary Haar probability.
2. For every rational \(r\in G\), \(B(r)=\infty\) exactly when \(r\) is a forward image under finitely many maps \(F_e\) of a negative periodic odd rational of the signed Syracuse map, allowing zero maps. Once off that physical cycle these forward maps may use an arbitrary exponent. At these poles \(B\) tends to \(+\infty\) in the lower-limit sense at the point.
3. Every rational nonpole is an \(L^p\) Lebesgue point of the displayed representative for every \(1<p<2\). In particular this includes every positive ordinary integer, even those on cycles. The zero function applies on the nonunit residue class.

The rational pole set coincides with the one [already identified for the *linear first-power trace*](https://github.com/GettysburgResearch/collatz/blob/e1ae70ed/research/critical-orbit-mellin/RATIONAL_PHASE_TRACE.md). We use its signed simple-path distortion argument and rational normalization. Here the observable is the maximum of cumulative real intercepts, and the local statement controls its actual conditional \(L^p\) oscillation. [Earlier positive-point Green bounds for a raw linear Riesz majorant](https://github.com/GettysburgResearch/collatz/blob/960b4252/research/astra-full-proof-20261128/parity/POSITIVE_SAMPLING.md)

## Haar estimate

For \(1<p<2\) put \(M_p=3^{p-1}/(2^p-1)<1\). The strict inequality follows from strict concavity of \(\log(2^p-1)-(p-1)\log3\) between its zeros at one and two. A specified word is legal on \(F_{e_1}\circ\cdots\circ F_{e_k}(G^\times)\), of Haar measure \(3^{-k}m(G^\times)\). Its intermediate images are automatically units. Therefore
\[
 \left\|\sup_{|w|=k,\ {\rm legal}}J_w\right\|_p^p
 \le m(G^\times)M_p^k .
\]
The triangle inequality applied to the sum of these maxima over all prefix depths proves (1). In particular the use of a supremum over words does not assume independent ternary digits after maximizing.

## Rational distortion and the complete pole list

For signed odd rational \(r=c/D\) with \(D>0\) odd and coprime to three, a legal unit path is physical on the numerator lattice, whose odd rule is \(b\mapsto(3b+D)/2^{v_2(3b+D)}\). On every simple path ending at \(c\), the signed distortion result cited above gives \(J_w\le C_D|c/b|\) for initial numerator \(b\). Different first-hit sources are distinct ordinary integers across all depths. Hence for \(p>1\)
\[
      \sum_{k\ge0}\sum_{\substack{|w|=k\\ {\rm first\ hit}}}J_w^p
                \ll_{D,p}|c|^p\sum_{b\ne0}|b|^{-p}<\infty .        \tag{1}
\]
The pointwise bound \(B_w=r-J_w b/D\ll_D|r|\) holds for all simple paths. If the target is not periodic they are all simple. At a positive periodic target, repeat visits only append laps of multiplier \(J_{\rm lap}<1\) to a first hit. Formula (1) still bounds the all-word sum after multiplication by \(1/(1-J_{\rm lap}^p)\); the displayed pointwise bound also remains uniform since the terminal is fixed by the lap. A negative odd cycle has multiplier \(J_{\rm lap}>1\), and its repeated inverse word gives \(B_w=|r|(J_{\rm lap}^m-1)\to\infty\).

At an even numerator \(r=2^d u\) with \(u\) odd and \(d>0\), words to \(r\) correspond to words to \(u\) with final forward exponent greater than \(d\), reduced by \(d\) in the word to \(r\). For example, \(I_e(r)=I_{e+d}(u)\). Both \(J_w\) and \(B_w\) are multiplied by \(2^d\). If \(u\) is negative cyclic and its incoming cycle exponent is at most \(d\), the cycle's last edge is removed and the retained words consist entirely of first hits. Otherwise that cycle supplies the stated pole. All nonpole cases retain (1) and bounded \(B_w\).

For \(r=2^{-d}u\), \(d>0\), split the inverse choices into \(e>d\) and \(e\le d\). The former is the full word family from \(u\) with the first backwards exponent increased by \(d\), scaling \(J_w,B_w\) by \(2^{-d}\). The latter is a finite sum of recursions at \(I_e(r)\), each with strictly smaller dyadic denominator exponent. At \(e=d\) the resulting odd-denominator rational can have even numerator, already covered above. This induction proves that bounded \(B_k(r)\) and the convergence of the all-word sum in (1) persist at every rational nonpole. A forward image of a pole is a pole by concatenation and positivity. Each \(B_k\) is constant on classes modulo \(3^{k+1}\), so its monotone divergence gives the asserted local lower limit at every pole.

## The rational differentiation bound

For a rational unit \(r\) write
\[
 G_{p,k}(r)=\sum_{|w|=k,\ {\rm legal\ at}\ r}J_w^p .
\]
Fix \(z\equiv r\bmod 3^{k+1}\). This fixes exactly the same set of depth-\(k\) words and their starting unit classes. The remaining inverse tail yields
\[
 0\le B(z)-B_k(r)\le\sup_{w\ {\rm legal}}J_w B(I_w z).
\]
For Haar \(z\) conditional on this ball, \(I_wz\) is Haar on the fixed residue class \(I_w r\bmod3\); the affine coefficient is a 3-adic unit times \(3^{-k}\). Bounding a supremum of \(p\)-powers by the sum gives
\[
    \fint_{z\equiv r\ (3^{k+1})}|B(z)-B_k(r)|^p\,dm(z)
                \le 3\|B\|_p^p G_{p,k}(r).                          \tag{2}
\]
At each rational nonpole the right sides are summable over \(k\) by (1) and the normalization steps. Since \(B_k(r)\to B(r)<\infty\), the conditional \(L^p\) oscillation from \(B(r)\) tends to zero. This proves (3).

The uniform small-height test is sharp in scope. Among nonperiodic positive odd unit targets,
\[
          B(y)/y\longrightarrow0\quad(y\to\infty)
          \quad\Longleftrightarrow\quad
          \text{there is no escaping positive orbit}.              \tag{3}
\]
If every positive orbit eventually cycles, each finite collection of small sources has finite forward image. Outside that image, reciprocal packing above the small-source floor bounds \(B(y)/y\) by its vanishing tail. In the opposite direction, equation (3) of the incoming-height paper gives a positive limit along each escaping ray. Neither pointwise differentiation at each fixed rational nor a global \(L^p(G)\) estimate supplies the uniform moving-target assertion in (3). At any putative peak with \(B(y)\ge c y\), the elementary bound on \(B_k\) already requires \(k\ge\log_{3/2}(1+c y/2)\) to make \(B_k(y)\ge B(y)/2\).
