# Sparse reciprocal sums and necessary cycle lengths

**Proposed written theorem with a finite input.** On the [two-branch map](SEARCH.md), take a positive simple H cycle, and suppose all its states are at least \(2^K\). Each word in U and V has binary and ternary lengths \(i=2\#U+3\#V\), \(j=\#U+2\#V\). Write S and R for the full-cycle lengths i and j, respectively. R is the number of odd states in the corresponding Syracuse cycle. Group the cyclic word into M circuits \(V^u U^v\) with both exponents positive. Both letters must occur by strict growth on V and strict decrease on U.

With the computational input \(K=190\) we obtain
\[
 \boxed{\begin{aligned}
   R&\ge 22431534635635487631007267235817836787,\\
   S&\ge 35553141231110051426342531401001981297,\\
   M&\ge 2645.
 \end{aligned}}
\]
The R and S bounds use no external transcendence estimate. The M bound uses Rhin via Simons–de Weger for large minima. No verification range for unrestricted Collatz is assumed. A cycle meeting all three bounds has not been excluded.

## 1. Finite coding and a first bound

At a V departure, the logarithmic change in Q is
\(\log(9/8)+\log(1+1/(9Q))\). The U logarithmic change is exactly \(\log(3/4)\). Thus
\[
     0<\Lambda=S\log 2-R\log3
        =\sum_{x\ {\rm starts\ V}}\log(1+1/(9x))
        <Z/9,\qquad Z=\sum_{x\ {\rm starts\ V}}1/x.               \tag{1}
\]
For each such x follow H until the first time \(2^i>x\), at endpoint y. Then
\[
                 2^{i-3}\le x<2^i,\qquad 2^K\le y<3^j.
\]
By [the affine code](Code.lean), the resulting finite word determines x. No bound on the number of laps needed is used.

For all words of trit length j let \(A_j\) be the sum of \(2^{-i}\). We have \(A_0=1,\ A_1=1/4\), and \(A_j=A_{j-1}/4+A_{j-2}/8\) for \(j\ge2\). Hence \(A_j\le2^{-j}\). Words starting with V contribute at most \(2^{-j-1}\), since they contribute \(A_{j-2}/8\). With \(J=\min\{j:3^j>2^K\}\), this gives
\[
                  Z\le8\sum_{j\ge J}2^{-j-1}=8\cdot 2^{-J}.        \tag{2}
\]

## 2. Charging to a different state

**The endpoints y are distinct.** The two image classes are disjoint modulo three and each branch is injective. Hence two finite paths with the same endpoint agree backwards until one ends. If the paths have the same number of letters the starts agree. Otherwise let the longer start be \(x'\) and the shorter x. The extra prefix from \(x'\) to x has binary length d. Its first step V increases the state strictly. At every remaining step the inverse ratio is at most two to the binary length of that step. Consequently
\[
                x'<2^{d-3} x < 2^{i+d-3}\le x',
\]
where i is the binary length of the shorter path. This proves distinctness even if the paths wrap around the cycle.

The sum of reciprocals over **all** states is at most \(4Z\). Charge each U run to the next V start, using the geometric series with weights \((3/4)^j,\ j\ge1\). For \(c>4\) the V starts with \(y<x/c\) therefore contribute at most \(4Z/c\). It remains to count words with \(y\ge x/c\).

Set \(B=K+64\). For each \(K<k\le B\), count all words starting with V through the first time \(i\ge k\), merging counts with the same pair of clocks. For a start \(2^{k-1}\le x<2^k\), every prefix satisfies
\[
                     3^j2^{\max(k-i,0)}>2^K .
\]
Indeed its progression parameter t is below \(2^{\max(k-i,0)}\), and its image is \(d+3^jt\) with \(d<3^j\). Discard prefixes violating this inequality. At the endpoint also require \(c3^j>2^{k-1}\). Write \(N_k(c)\) for the resulting word count. Each word at a given k accounts for at most one start, by the power-of-two bound on x.

For \(x\ge 2^B\) and \(y\ge x/c\) use (2) with \(J_c=\min\{j:c3^j>2^B\}\). This proves, for every such c,
\[
 \boxed{\displaystyle
 \Lambda<\frac{c}{9(c-4)}
       \left(\sum_{k=K+1}^{B}2^{1-k}N_k(c)+8\cdot 2^{-J_c}\right).}       \tag{3}
\]
The program [survival.py](survival.py) takes the best of these valid bounds for integers c from 5 to 32. The logarithms are compared by rational enclosures as described below.

## 3. Several low circuit starts

Let \(Q_l\) be the states at the beginnings of the M circuits, \(h_l=\log_2(Q_l+1)\), \(h=\min h_l\). The minimum Q on the cycle is attained at a circuit start. The V run from Q sends \(Q+1=8^u a\) to \(9^u a-1\) in Q coordinates. The following U run satisfies \(4^v Q'=3^v(9^u a-1)\). Thus \(3^v\le Q'\), \(8^u\le Q+1\), and in our range \(9^u a-1>8^u a\). It follows that
\[
 h_{l+1}\le\mu h_l,\quad h_l<\nu h_{l+1},\quad
 3u_l+2v_l\le h_l+\nu h_{l+1},
 \qquad \mu=\log_8 9,\quad \nu=\log_3 4.
\]
These are the bidirectional estimates of [Wren, paper 71, Lemma 3](https://rstation.ai/problems/collatz/papers/71), which credits cassian_mahler for the use of several troughs. We use the low-start count also in the bound on \(\Lambda\). Telescoping a V run, its total excess over \(u\log(9/8)\) is
\[
                 \log\big(1+(1-(8/9)^u)/Q_l\big)<1/Q_l .
\]
There is one excess term per circuit.

For any segment of m circuits with both end heights below H, the sum of the m heights including the first and omitting the last is at most
\[
                H W_m,\quad W_m=\sum_{i=0}^{m-1}\min(\mu^i,\nu^{m-i}).
\]
The summands of \(W_m\) are the m smallest elements, with multiplicities, in the union of \((\mu^i)_{i\ge0}\) and \((\nu^j)_{j\ge1}\). Indeed the first sequence wins for a prefix of indices i and the second for the remaining suffix. At the switch, both omitted next terms are at least the largest selected term from the opposite sequence. The same holds at an endpoint switch. Thus the increments of \(W_m\) are nondecreasing. Among r positive lengths summing to M the sum of their W values is at most \(W_{M-r+1}+r-1\), by transferring a unit from a smaller length above one to a largest one.

Suppose \(M\le m\le3000\) and \(z\le h<w\). Call a circuit start low if \(h_l<w+14\), and let r be the number of low starts. It is at least one. Cutting there and using the excess bound gives
\[
  S\le (1+\nu)(w+14)(W_{m-r+1}+r-1),\qquad
  \Lambda<\frac{r+3000\cdot 2^{-14}}{2^z-1}.                  \tag{4}
\]
For the non-low starts use \(Q_l\ge 2^{w+14}-1\ge 2^{14}(2^z-1)\). This links near-minimum visits to the available height range even when the other circuit lengths are highly unequal.

## 4. Rational verification

For \(h<4096\) split at \(K,K+1,K+4,K+16,4096\). In [lengths.py](lengths.py) the table uses upper bounds \(1.05667,\ 1.262\) for \(\mu,\nu\), rounding each power up in units of \(10^{-15}\). The bounds on the constants are checked by logarithm intervals. For each r from 1 to m the program checks that the lower S bound from the second inequality in (4) exceeds the first one's upper bound. The test is monotone in m since each old r stays available and its upper bound cannot decrease.

For \(h\ge4096\), the estimate \(S\le(1+\nu)h W_M\) follows by taking the minimum as a single cut. The same table verifies \((1+\nu) W_{3000}<2^{200}\). By [Rhin as stated in Simons–de Weger, Lemma 12](https://www.impan.pl/shop/publication/transaction/download/product/82263?download.pdf=#page=11),
\[
          \Lambda>\exp[-13.3(0.46057+\log R)].
\]
But \(\Lambda<M/(2^h-1)\) and \(R<S\), so \(h-1-12 <13.3(201+\log_2 h)\), false at 4096 and thereafter by differentiation.

For a required \(0<S\log 2-R\log 3<e\), the function first returns a pair of adjacent fractions \(p/q<\log_2 3<a/b\) with \(aq-pb=1\), \(a\log2-b\log3>e\), and mediant error strictly between zero and e. Any solution has both coordinates in the basis \((p,q),(a,b)\) strictly positive. The second coefficient must be positive by the slope. A nonpositive first coefficient would give error at least that of the upper fraction. Unimodularity makes the coefficients integers. Thus \(S\ge p+a,\ R\ge q+b\). The program verifies these bracket properties at each call using the first 300 terms of the power series for \(2\operatorname{atanh}((n-1)/(n+1))\) and a geometric remainder. Selecting a bracket quickly is only an optimization.

~~~sh
python -B lengths.py 190
python -B survival.py 190
~~~

The first command reports (2) and (4), the second reports the stronger (3). These are arithmetic certificates conditional on the input K. The [separate search](SEARCH.md) supplies that input. The full cycle argument is a written proof. Only the affine code, its small-start consequence and basic map facts used here are covered by the indicated Lean files.
