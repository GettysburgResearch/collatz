# A convex lattice bound lowers the full valuation-two period exponent

In the bounded PR205 alternative let \(3q\) be the least bad multiple and \(s=(3q-1)/2\) its selected cycle minimum. Suppose every positive ancestor has smooth core at least \(q/3\), as on the full selected valuation-two branch. The primitive odd period \(p\) satisfies, writing \(z=\log_2 s\),
\[
   \log_2p<3970+.243z+6\log_2 z .
\]
The finite exclusion for this entire branch now reaches **\(s\le 2^{137,900,000}\)**. The all-height asymptotic exponent is at most \(\frac67\frac{1034}{2304\log_2 3}<.243\). This uses the ordinary source certificate and the actual ordered integer chart. The new bound on equal-gap multiplicity is elementary. [Full source certificate](CREST_CORE_DESCENT.md) · [Synchronized physical pairs](../creative/SYNCHRONIZED_ORDINARY_GAPS.md)

The preceding finite exclusion leaves \(z>108,237,616\). Write \(l=\log_2p\), \(W=\lfloor p/l^6\rfloor\). The already proved upper bound \(l<2310+.284z\) gives \(p^3/s<2^{-40}\). On the first \(W+1\) ordered rays retain one common tag \(c\), leaving \(K\ge(W+1)/3\) distinct ordinary values. In the physical octave the labels satisfy \(Z_r=c_rx_r\), \(15s/4\le Z_0<15s/2\) and \(|\log_2(Z_r/Z_0)-r/p|<p/(2s)\). On the retained ranks, with \(A=Z_0/c\), this gives
\[
         |x_r-A2^{r/p}|<8p,\qquad s/2<A<8s.
\]
[Anchored rank geometry](ISOLATED_ONES_EXCLUSION.md)

## A fixed integer difference has few representations

Fix any positive difference \(D=x_{r+h}-x_r\) among retained ranks. Both endpoints lie in \([0,W]\). The ray labels increase with rank at fixed tag. For all such pairs,
\[
        |D-A2^{r/p}(2^{h/p}-1)|<16p,\qquad
        sh/(4p)<D<17sh/p.
\]
Indeed \((\ln2)x\le2^x-1\le x\) for \(0\le x\le1\), and \(p^2/s\) is tiny. Thus \((h,r)\) is within vertical distance \(\delta=50p^2/D\) of the curve
\[
 f(h)=p\log_2\!\frac{D}{A(2^{h/p}-1)} .
\]
This distance follows by taking the logarithm of \(1+O(16p/D)\); here \(D>s/(4p)\). In particular \(\delta<200p^3/s<1/4\), so distinct representations have distinct \(h\). The derivative is below \(-1\), and the second derivative is
\[
 f''(h)=\frac{\ln2}{p}\frac{2^{h/p}}{(2^{h/p}-1)^2}>
             \frac{p}{2h^2}\ge \kappa:=\frac{s^2}{32D^2p}.
\]
The last inequality holds on the entire interval between the smallest and largest observed \(h\). Since \(D<8s\), \(\delta/\kappa<12800p^3/s<1/4\).

Order the points by \(h\). Their integer ordinates strictly decrease. For three consecutive abscissae with positive integer spacings \(d,e\), the successive secant slopes of \(f\) increase by at least \(\kappa(d+e)/2\). Replacing the three ordinates by the integer ranks costs at most \(2\delta(1/d+1/e)\), strictly less. Hence the integer chain has strictly increasing edge slopes. Its edge vectors are all different, and the sum of their Manhattan lengths is at most \(2W\). For \(m\ge16\) vectors at most \(m/4\) have length at most \(\lfloor\sqrt m/2\rfloor\), since both coordinate magnitudes are positive integers. The sum is at least \(m^{3/2}/5\) (use that an integer longer than the floor is at least \(\sqrt m/2\)). Including shorter chains, the number of representations of any one \(D\) is at most \(10W^{2/3}\) at these heights.

## Adaptive prefix length and the finite join

Put \(a=1034/2304\), \(n=\lceil(z+4)/\log_2 3\rceil+1\), and choose
\[
 m=\min\{n,\lfloor(\log_2K-2309)/a\rfloor\}.
\]
The clock \(l>(z-400)/5.0564\) gives \(m>0\). By the synchronized-pair argument there are at most \(U=2^{2306+am}\) prefixes and \(V=2^{2306+a(n-m)}\) suffixes, including their starting tags. Since \(U\le K/8\), the choice \(m=n\) is impossible: a complete common length-\(n\) word from the fixed initial tag determines the initial integer label by the common dyadic modulus exceeding \(8s\). Thus \(am>\log_2K-2310\). The same-prefix count followed by fixing both suffixes gives at least \(K^2/(4UV^2)\) pairs with a single common positive ordinary gap \(D\). This counts all such pairs before extracting any matching. The lattice bound and \(W<3K\) yield
\[
      K^{7/3}<2^{9235+2an},\qquad
      l<\tfrac37(9235+2an)+2+6\log_2 z .
\]
This proves both period estimates. At \(108,237,616<z\le137,900,000\) the bound is below \(2^{25}\) on \(l\), using \(\log_2z<28\). The [checked continued fractions](LONG_CLOCK_EXCLUSIONS.md) give \(|A'/p-\log_2 3|>1/(14,465,969p^2)\) for the total valuation \(A'\). Since \(24+2l<1+z\) throughout this interval, this contradicts the positive product clock. The [rational replay](check_convex_gap_period.py) checks the constants and finite join.
