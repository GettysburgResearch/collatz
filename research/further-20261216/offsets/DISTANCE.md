# A linear distance between the valuations of any two prefix offsets

**Proposed written theorem.** Assume [rational abc](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/AbcConjecture.lean) and [EffectiveSubspace](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean) in degree at most two. These are external inputs, not proved in this packet. The second is used only for squares. The five coordinates and the local forms are shared with the [separate rational argument](../words/REFINEMENT.md) for exact repetitions. Here the quadratic field is allowed to vary, which gives a quantitative separation of classes in place of excluding equality alone.

In the [odd-path notation](CLASSES.md) let
\[
 M_k(j,l)=\prod_{\substack{p\ \mathrm{prime}\\
                v_p(C_j)\not\equiv v_p(C_l)\pmod k}}p .
\]
All logs below are binary. There is an absolute \(\delta>0\) such that for **every** ordinary positive odd launch X,
\[
  1\le j<l,\quad 1+\log X\le\delta l
    \quad\Longrightarrow\quad
  \log M_k(j,l)\ge\delta l\quad\text{for every integer }k\ge2.        \tag{1}
\]
The earlier date j need not be large. In particular even after deleting prime coordinates of total log weight \(o(l)\), the last offset cannot be in the same power class as any earlier one. The case \(k=2\) says that the squarefree part of \(C_j C_l\) has exponentially large size. No asymptotic restriction on the growth of \(x_l\) is imposed. The proof gives no usable numerical value of \(\delta\).

## 1. The two uses of abc

If (1) fails, take a sequence with \(l\to\infty\), \(\log X=o(l)\), \(\log M_k(j,l)=o(l)\), allowing both X and k to vary. Write
\[
 \gamma=\log 3,\quad s=A_j,\quad t=A_l,\quad h=l-j,\quad
 D=\gcd(C_j,C_l),\quad U=C_j/D,\quad V=C_l/D .
\]
Take limits on a subsequence
\[
       j/l\to p,\quad s/l\to a,\quad t/l\to b,\quad
       (\log D)/l\to d .
\]
Here \(p\le a\le b,\ 1\le b\le2\), since \(i\le A_i\le 2i+\log X\). All integer quantities to which abc is applied below have logs \(O(l)\). With any fixed abc error first and then sending it to zero, the total additive error in log form can be written \(o(l)\).

Pass to either \(k=2\) throughout, with \(r=2\), or \(k\ge3\) throughout, with \(r=3\). Every prime in UV except those of \(M_k\) has exponent at least r. Hence for \(W=U,V\)
\[
           \log\operatorname{rad} W\le r^{-1}\log W+o(l).        \tag{2}
\]
The first abc application, to \(3^l X+C_l=2^t x_l\), gives \(\log\operatorname{rad} C_l\ge t-o(l)\) as in [Classes §1](CLASSES.md). The second uses
\[
 \begin{split}
    V&=3^h U+2^s F/D,\qquad
    F=\sum_{j\le i<l}3^{l-i-1}2^{A_i-s}
        <2^{t-s-h}3^h .                                         \tag{3}
 \end{split}
\]
Indeed D is odd and divides F, and the triple in (3) is primitive by \(\gcd(U,V)=1\) and \(3\nmid V\). Since \(2^s F/D<V\),
\[
         s\le \log\operatorname{rad} U+
                 \log\operatorname{rad} V+o(l).                 \tag{4}
\]

If \(r=3\), use \(\log C_i\le\gamma A_i\). By (2) and the first application of abc,
\(d\ge (3-\gamma)b/2\), while \(d\le\gamma a\).
But (2) and (4) give
\(3a\le\gamma(a+b)-2d\), forcing
\(a/b\le(2\gamma-3)/(3-\gamma)<0.121\) and \(a/b>0.44\). This excludes all those exponents.

## 2. A restricted region for squares

Suppose \(r=2\). Necessarily \(\liminf(\log x_l)/l>0\). Otherwise on a subsequence \(\log C_l\le t+o(l)\), so (2) and the first abc application give \(d\ge b\). Yet \(D\mid C_j\) and \(D\mid F\) imply \(d\le\gamma\min(a,b-a)<b\).

Consequently the path up to l either is simple or has a period of length \(\gg l\). In the latter case \(x_l\) lies on that cycle and for its least period P,
\[
  x_l=\frac{C_{l,l+P}}{2^{A_{l+P}-A_l}-3^P}\le 3^{2P},
\]
by the positive integral denominator and the total cycle clock at most \(2P\). Thus each positive integer occurs \(O(1)\) times in this path, uniformly on the subsequence. For every \(1\le i\le l\)
\[
 Z_i=\frac{2^{A_i}x_i}{3^i X}
    =\prod_{u<i}(1+1/(3x_u)),\qquad
 0<\log Z_i=O(\log(l+1)),\qquad \log C_i=\gamma i+o(l).       \tag{5}
\]
Use the harmonic sum over distinct states for the upper bound, and \(C_i\ge3^{i-1}\) for the lower bound.

Apply (2) to \(C_l=DV\). Keeping \(F/D\) in the radical estimate for (3) gives
\[
  2b-\gamma\le d\le\gamma p,\qquad
  \gamma-d\le\frac{\gamma(1+p)-2d}{2}+b-a+(\gamma-1)(1-p)-d .
\]
Equivalently, writing \(c=1-\gamma/2\),
\[
 d+a+c(1-p)\le b,\qquad
 .261<\frac{2-\gamma}{\gamma}\le p\le a\le3-4/\gamma<.477,
 \qquad 2a<b<4a.                                                \tag{6}
\]
For the upper bound on a, use \(a+c(1-p)\le\gamma-b\) and \(p\le a\). For \(b<4a\), use \(a/b\ge(2b-\gamma)/(\gamma b)\). We use \(1.5849<\gamma<1.585\).

## 3. The varying field

Take the positive real root
\[
    T=\sqrt{\frac{V}{3^h U}},\qquad Z=Z_j,\qquad L=\mathbb Q(T).
\]
This field varies along the sequence. Its degree is at most two, and
\[
     |\operatorname{disc} L|\le 12 M_2(j,l)=2^{o(l)} .            \tag{7}
\]
Indeed adjoining T is the same as adjoining the square root of \(3^h UV\), whose squarefree part divides \(3 M_2\). The identity
\[
             Z_l=1+(Z-1)T^2                                     \tag{8}
\]
will impose precision at two.

We use the following direct consequence of the linked EffectiveSubspace statement. Use the places above infinity, 2 and 3 of degree at most two fields satisfying (7), and a single fixed finite list of rational linear forms. At each place choose a frame of r independent forms from that list. For vectors integral outside these places, of absolute projective log height between \(\epsilon_0 l\) and \(C_0 l\) for fixed positive constants, suppose
\[
 \sum_{v}\frac{[L_v:\mathbb Q_v]}{[L:\mathbb Q]}
         \sum_{i=1}^r \log |L_{vi}(Y)|_v \le -\epsilon_1 l .      \tag{9}
\]
Here the local norms extend the ordinary absolute values, \(|p|_p=p^{-1}\), and the outer sum is over the indicated places. There is then a nonzero annihilating row of **absolutely bounded projective height** over L. In fact division by the local supremum norms subtracts at least r times the absolute log height by integrality elsewhere. Choose one fixed theorem parameter n with \(1/(n+1)<\epsilon_1/C_0\). The threshold there is \(O(1+\ln|\operatorname{disc}L|)=o(l)\), since the forms are fixed and the sum of log ideal norms at the finite places is bounded. Its output bound is independent of the discriminant. These are the normalized forms of the product and height in the external statement, after division by the degree and conversion from natural logs. Scaling a row at a nonzero coefficient and using Northcott in bounded degree, only finitely many such rows are possible.

## 4. Five coordinates

Use
\[
                 Y=XU(1,T,Z,T^2,TZ).
\]
It is integral outside 2 and 3 since \(UT^2=V/3^h\) and \(XZ=2^s x_j/3^j\) are integral there, as is UT. Its projective log height is \(O(l)\) and at least the height of Z, which is \(\gamma j+o(l)\) since \(3\nmid x_j\). We specify the frames on the coordinates in parentheses, retaining the common scale. Use the valuation extending \(v_q(q)=1\) at every place over q.

* At three take the coordinates. We have \(v_3(T)=-h/2\) and \(v_3(Z)=-j-v_3(X)\). The total contribution before the common scale, divided by l, tends to \(2\gamma\).
* At each real embedding choose the sign in \(B=(1\pm T)/2\) making \(|B|=(T_{\rm pos}-1)/2\), where \(T_{\rm pos}>1\) is the positive real root. Use \(1,B,Z,B^2,BZ\). From \(T^2-1=2^sF/(3^h C_j)\), (3) and \(C_j\ge3^{j-1}\),
\[
            \log|B|\le t-l-(\gamma-1)j+O(1).
\]
Thus the normalized contribution is at most \(4(b-1-(\gamma-1)p)+o(1)\).
* At each place above two, \(v_2(T^2-1)=s\), since F is odd. The two factors \(1\pm T\) have orders 1 and \(s-1\) for large s, as their sum has order 1 and their product has order s. Choose \(B=(1\pm T)/2\) with \(v_2(B)=s-2\). Use
\[
          1,\quad B,\quad B^2,\quad B(Z+4B),\quad
                         3Z+12B+4B^2-8BZ .
\]
These five forms are independent, first in \(1,B,Z,B^2,BZ\) and hence in the original coordinates. After multiplication by the unit \((1-2B)^2\), the last form equals \((3-8B)Z_l+16B^4\). Also \((Z+4B)(1-2B)^2=Z_l-12B^2+16B^3\). Since \(v_2(Z_l)=t\) and \(2a<b<4a\), the total order is at least \(6s+t-O(1)\).

The common scale contributes at most \(5\log(XU)\) to the weighted sum. Using (5)–(6), the upper limit in (9), divided by l, is at most
\[
 \begin{split}
 5(\gamma p-d)+2\gamma+4(b-1-(\gamma-1)p)-6a-b
 &\le 7\gamma-4-7b-(2-\gamma)a\\
 &\le 7\gamma-11-(2-\gamma)a<-0.013 .
 \end{split}                                                     \tag{10}
\]
Thus (9) gives one fixed nontrivial relation on an infinite subsequence, of the form
\[
              A(T)+Z\,B_1(T)=0,\qquad \deg A\le2,\quad\deg B_1\le1.
\]
The coefficients are fixed algebraic numbers after choosing the embeddings into the algebraic closure.

## 5. Excluding the relation

The absolute log heights satisfy
\[
           h_{\rm abs}(T)\ge\gamma(l-j)/2,\qquad
           h_{\rm abs}(Z)=\gamma j+o(l)
\]
by the denominators at three and (5). In particular both coordinates vary. Hence the relation expresses Z as a fixed rational function of T. Its reduced degree is at least one, and cannot be two. Indeed a degree-two function gives \(h_{\rm abs}(Z)=2h_{\rm abs}(T)+O(1)\), contradicting \(p<1/2\). The height identity follows by homogenizing the coprime polynomials of the same maximum degree and using Bézout for the reverse inequality at all places.

A degree-one expression has no TZ term after clearing denominators. Otherwise that term has strictly smallest valuation at a place above three, since both negative orders grow linearly and the fixed nonzero coefficients have bounded local orders. We are left with \(Z=\alpha+\beta T\), \(\beta\ne0\). Above two, pass to one \(e\in\{-1,1\}\) for which \(v_2(T-e)=s-1\). As \(v_2(Z)=s\), we must have \(\alpha+\beta e=0\). Put \(H=T-e\) locally. Substitution into (8) gives
\[
       Z_l=(\beta-2e)H+(2e\beta-1)H^2+\beta H^3.
\]
If \(\beta\ne2e\), the order is \(s+O(1)\). If \(\beta=2e\), the quadratic coefficient is 3, giving order \(2s-2\). Both contradict \(t/l\to b>2a\). This proves (1).

**Open step.** The proof assigns a large cost to a multiplicative coincidence. It does not force any such coincidence. For example the offsets on the cycle of 1 satisfy (1), and a hypothetical extra cycle would also have to satisfy it. Additional input distinguishing the actual dynamics is essential.

[Frames.lean](Frames.lean) checks the real-variable contradiction for higher powers, the range and product deficit for squares, and the three polynomial identities in the last two sections. It does not check the derivation of the input inequalities, the number field argument or the whole theorem.
