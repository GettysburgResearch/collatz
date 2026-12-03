# A second minimum and physical descent in two surviving crossing families

Write \(T(n)=n/2\) for even \(n\), and \(T(n)=(3n+1)/2\) for odd \(n\). A good positive integer reaches 1. Suppose a bad positive integer exists and let \(u\) be the least core of a bad integer, with \(\operatorname{core}\) removing all factors 2 and 3. At a singleton launch \(2^ma-1\), \(a\) odd, \(m\ge2\) and \(a<u\), the odd parameter \(R=3^m a\) has \(R-1\) bad and all positive integral \(3^i a\) good. The [smooth-arm result](SMOOTH_ARMS_AT_THE_CROSSING.md) leaves \(R\equiv11\bmod16\) and \(H=v_2(R+5)\in\{4,5,6\}\); each has one possible class of the odd remainder modulo 4.

## Two simultaneous ordinary minima

If such a launch exists, let
\[
 v=\min_{z\ {\rm bad}}\operatorname{core}(z+1).
\]
Then \(v\le\operatorname{core}(a)<u\). Pick a bad \(z\) attaining \(v\), write \(z+1=2^\ell3^t v\), and follow its initial \(\ell\) odd steps to \(3^{t+\ell}v-1\). This formula also covers even \(z\), when \(\ell=0\). There is a least \(j\ge1\) such that \(R-1=3^jv-1\) is positive and bad. Indeed \(v-1\) is zero or is less than \(u\) and good. Every bare \(3^i v\) is good and every positive earlier \(3^i v-1\), \(i<j\), is good. More generally, if \(\operatorname{core}(b)<v\), every positive \(2^\ell3^i b-1\) is good. These comparisons all hold at one selected parameter.

If \(R\equiv1\bmod4\), take \(K=R/3\equiv3\bmod4\). The states \(K-1\) and \(3K-1\) share their second iterate. For \(K=1\) we have \(R=3\), whose crest 2 is good; in all other cases the earlier \(K-1\) is positive and good. Thus \(R\equiv3\bmod4\). The smooth-arm argument applies without a distinguished initial launch because it uses only the marked integers \(R-1,R/3,3R\) for its two full-cylinder exclusions. Also \(R\equiv3\bmod16\) is impossible because \(y=(R-1)/2\equiv1\bmod8\) has a singleton exit and meets the good \(2y+1=R\). When \(j\ge2\) the fourth bare arm \(R/9\) supplies the positive remainder \(B=(R+5)/2^H\) as in the smooth-arm result. There is no requirement that this second minimum coincide with the original least-core bad source.

## Every survivor produces a smaller bad integer with another good neighbor

Write
\[
 R=24b+3,\quad M=3b,\quad y=12b+1,\quad t=(3b-1)/2=(R-11)/16 .
\]
Here \(b\) is positive odd and \(M\) is odd. The bad \(y\) has good upper neighbor \(2y+1=R\). By the two [physical run exits](../coordinator/LEAST_CORE_CROSSING.md), \((y-1)/2=6b\) is bad and so is \(M\). The good \(R/3=8b+1\) reaches \(6b+1=2M+1\) in two steps. Applying the two exits again at \(M\) makes \(t\) bad. Each application uses the upper neighbor of the current bad integer. In particular \(u\le\operatorname{core}(M)\le b\), and the original crossing entry satisfies **\(y\ge12u+1\)**. At the shifted minimum, the earlier \(R/3-1=8b\) is good and therefore \(b\) is good, while \(3b\) is bad and \(6b+1\) good.

## Exact depth four gives four earlier ternary levels

In the surviving depth-four branch \(R+5=16B\), \(B\equiv3\bmod4\). Assume \(9\mid R\), so the bare \(R/9\) supplies the good \(B\). Here \(t=B-1=2c_0\), so \(c_0\) is odd and bad and \(2c_0+1=B\) is good. Thus \(c=(c_0-1)/2=(R-43)/64\) is bad. Its residue \(2\bmod3\) supplies the positive odd predecessor \(w=(2c-1)/3=(R/3-25)/32\). Writing \(q=R/9\), we have \(q\equiv19\bmod64\). The following actual positive integers have common descendants; entries are used when the indicated power of three divides \(R\).
\[
 T^5(q-9)=T^5(q-11)=w,\qquad
 T^3(R/27-4)=T^3(R/27-5)=T^3(q-11),\qquad
 T(R/81-2)=(R/27-5)/2 .
\]
Indeed the two five-step words have a single odd input at positions 1 and 3 respectively (starting at zero). The three-step words have one odd input at positions 0 and 2 respectively, whereas \(q-11\) takes three even steps. The last equality uses \(R/81\) odd. The quantities on the left are thus bad. The first step already gives \(R/3-25\) bad, by doubling \(w\). If \(81\mid R\), then \(R/81-2\ge u\). The smallest positive \(R\) in this branch is already \(171\) for \(9\mid R\), and for \(81\mid R\) the quotient \(R/81\equiv59\bmod64\) ensures positivity. At the shifted minimum \(R=3^j v\), \(j\ge4\), the earlier \(R/81-1\) is nevertheless good.

There is also a direct bare cofactor. Since \(B\equiv2\bmod3\), the odd bad \(c_0=(B-1)/2\) is \(2\bmod3\). Its positive odd predecessor
\[
 (2c_0-1)/3=(B-2)/3=(R-27)/48
\]
is bad. If \(27\mid R\), this is \(9D\) for the odd positive \(D=(R/27-1)/16\). Thus **\(R\ge432u+27\)**. The known good \(16D+1=R/27\) reaches \(12D+1=4(3D)+1\) in two steps and this shares the future of \(3D\). Consequently \(3D\) is good while \(9D\) is bad. At the shifted minimum \(D\) itself is good as well, since \(16D=R/27-1\) is an earlier positive crest.

## Exact depth five gives an unbounded dyadic reduction

In the surviving depth-five branch \(R+5=32B\), \(B\equiv1\bmod4\). With \(9\mid R\), \(B\) is good and \(2B-1=t\) is bad. For \(B=1\) the native integer 26 reaches 1. Otherwise set \(e=v_2(B-1)\ge2\), \(C=(B-1)/2^e\), so
\[
 R=27+2^{e+5}C .
\]
Whenever \(L\equiv1\bmod4\), two physical steps carry \(L\) to \(L'=(3L+1)/4\) and \(2L-1\) to \(2L'-1\). Iterate \(\ell=\lfloor e/2\rfloor\) times. Then \(L_\ell=2^{e\bmod2}3^\ell C+1\) is good and \(2L_\ell-1\) is bad.

If \(e\) is odd, put \(V=3^\ell C\). The bad integer \(4V+1\) and \(V\) share a future, because \(T^3(4V+1)=(3V+1)/2=T(V)\) for odd \(V\). Thus **\(V\) is bad**. Its upper neighbor \(2V+1=L_\ell\) is good, so \((V-1)/2\) is bad too. If \(27\mid R\), then \(27\mid C\), and
\[
 D=\frac{R/27-1}{2^{v_2(R-27)}}=\frac C{27},\qquad
 u\le\operatorname{core}(V)=\operatorname{core}(D)\le D .
\]
This excludes all sufficiently close positive dyadic continuations to 27 of this valuation parity, specifically \(R/27-1<2^{v_2(R-27)}u\). At the shifted minimum with \(j\ge3\), \(D\) itself is good because \(R/27-1\) is good, yet a bare power of three times \(D\) is bad. The denominator in this transfer is unbounded. When \(e\) is even, the recurrence instead gives \(V+1\) good and \(2V+1\) bad. If \(27\mid R\) and \(e\ge8\), the bare arm \(R/3=9+2^{e+5}C/3\) supplies \(3V+1\) good at clock \(e+5\): the pilot 9 reaches 1 in 13 steps with six odd inputs, and then traverses \(1,2\). Hence \(V\) is good. The good \(V+1\) likewise implies \(V/3\) good. The bad odd \(2V+1\) now has its lower neighbor \(V\) good, forcing its upper neighbor \(4V+3\) bad. In other words,
\[
                  P=4V/3+1\ {\rm is\ good},\qquad 3P\ {\rm is\ bad},
\]
since \(4(V/3)+1\) shares the future of the odd \(V/3\). This is an actual tripling disagreement at a smaller physical scale in the opposite phase. Here \(P=1+(R-27)(\sqrt3/2)^e/24\) is odd and \(1\bmod3\), so \(u\le P\). The argument to force the bare \(V\) bad uses the odd valuation phase; in this even phase the marked \(V\) is good. Depth six and the general post-crossing closure are open.

The fixed positive-cycle lifting principle occurs in [upper-bit-mergers](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/MERSENNE_EXPONENT_DESCENT.md). Here the two input component labels come from an actual crest and its supplied bare smooth visitor. The output is a bad ordinary cofactor bound. [Exact replay](check_shifted_core_residual.py).
