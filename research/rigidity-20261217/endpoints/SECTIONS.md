# Large powers of the survival and their date and grade sections

**Conditional structure theorem for a positive escaping component.** The inputs are the written results in
[PR 231, RECORD_CONES §§1, 6, 8](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and their dependencies. The estimate for a single section is elementary. An escaping component has not been shown to exist or to be impossible.

Use the shortcut \(Tx=(3^b x+b)/2\), where \(b=x\bmod2\), and let \(Q_t\) count its first t odd departures. In a component C with no repeats put
\[
 U(x)=\prod_{i\ge0,\ T^ix\ {\rm odd}}\frac{3T^ix}{3T^ix+1},
 \qquad P(x)=x/U(x),\qquad D_C(q)=d(1_C U^q).
\]
Here d is the ordinary mean on positive integers. All logarithms are natural except in binary entropy \(H_2\). Define
\[
 E=\{x\ge3:35Q_t(x)\ge22t\text{ for every }t\ge1\},\qquad
 \rho=H_2(22/35),\qquad \delta=1-\rho.
\]
We use the following consequences of RECORD_CONES, with uniform constants. We have \(c\le U<1\) on every escaping component. For \(q\ge2\), \(D_C(q)\) exists and
\[
 D_C(q)\asymp\sum_{x\in C\cap E} U(x)^q/x.                         \tag{1}
\]
Indeed the lower comparison is (18) there, and (19) with (1) there gives the upper. Both hold also for any union of escaping components.

Fix \(y\in C\). Assign two integer coordinates to x by choosing any meeting \(T^nx=T^my\) and setting
\[
 a(x)=m-n,\qquad b(x)=Q_m(y)-Q_n(x).
\]
The lack of repeats gives independence of the date a from the meeting. Extending to the later of two meetings gives the same b as well. These coordinates advance by \((1,x\bmod2)\) under T. We have
\[
 P(Tx)=3^{x\bmod2}P(x)/2,\qquad P(x)=P(y)2^{-a(x)}3^{b(x)}.        \tag{2}
\]

## 1. One section

For every lattice line L of primitive integer direction \((u,v)\) and \(q\ge2\),
\[
 q\sum_{\substack{x\in C\cap E\\(a(x),b(x))\in L}}
                   U(x)^q/x\ll 1+|u\log2-v\log3|^{-1}.            \tag{3}
\]
The constant holds for every component and anchor. In particular each date, each grade, and each fixed difference of date and grade cost \(O(1/q)\) in (1).

In a translated interval of length \(W\ge1\), the number of sites in E is \(O(W^\rho)\). Indeed set \(r=\lfloor\log_2 W\rfloor\). The initial parity words of length r biject with residues modulo \(2^r\) by successive lifting. Each word occurs at most three times and only words with at least \(22r/35\) ones are allowed. Apply the binomial entropy estimate.

Also \(P(x)-x\ge1\). Iterating (2), at the j-th odd departure counted from one, with date offset \(s_j\ge j-1\), the contribution to \(P(x)-x\) is \(2^{s_j}/3^j\), with a nonnegative remainder at every truncation. Sum \(2^{j-1}/3^j\). This works at even sites as well.

For \(P(x)=R\), write \(U(x)^q/x=R^{-1}(x/R)^{q-1}\). If \(R\ge q\), divide the range below R into strips of width \(R/q\) and use translated sparsity with exponential decay in the strip index. For \(R<q\), use strips of width one and \(R-x\ge1\), absorbing \(q/R\) by weakening exponential decay. This gives
\[
 q\sum_{\substack{x\in C\cap E\\P(x)=R}}U(x)^q/x
   \ll e^{-c q/R}\min\{1,(q/R)^\delta\}.                            \tag{4}
\]
The values of \(\log R\) on L are separated by \(|u\log2-v\log3|\), a nonzero number. Sum (4) on unit intervals of \(\log(R/q)\).

## 2. A spine lower bound

Uniformly for each nonempty escaping C,
\[
                       D_C(q)\gg 1/q                                \tag{5}
\]
for all sufficiently large q depending on C. In particular infinitely many escaping components would imply \(q\,d(U^q)\to\infty\), where U is zero on all bounded components. This follows by summing over an arbitrary finite list.

Take consecutive odd sites \(y_i\) of one trajectory, dropping the first so they are units modulo three. Write \(w_i=-\log U(y_i)\), decreasing to zero. Then
\[
 w_{i-1}-w_i=\log(1+1/(3y_{i-1})),\qquad
 w_i\ge\log(1+1/(3y_i)),\qquad y_i\le2y_{i-1}.
\]
At the first i with \(w_i\le1/q\), for q sufficiently large, \(w_i\gg1/q\) and \(y_j\gg q\) for every \(j\ge i\).

For each such j choose an exponent e in a fixed sufficiently large interval of twelve consecutive integers such that \(z_j=(2^e y_j-1)/3\) is an odd unit and differs from the actual preceding odd site \(y_{j-1}\). This is possible by the order six of 2 modulo nine. Take the full strict record cone of RECORD_CONES at \(z_j\), of ordinary density \(\gg1/z_j\gg1/y_j\). By (7) there, its paths have intercept at most an absolute \(C_0\) at \(z_j\). Following by e steps to \(y_j\) makes the intercept at most \((3C_0+1)2^{-e}\le1/2\). Consequently each such start n satisfies
\[
          U(n)\ge U(y_j)(1-1/(2y_j)),\qquad U(n)^q\gg1.
\]
The cones for different j are disjoint. A path through the earlier \(y_j\) must use the original odd predecessor on every later arrival along the trajectory, since all states are distinct. Compare to the mean first for a finite collection of cones, then exhaust. This gives \(D_C(q)\gg\sum_{j\ge i}1/y_j\gg w_i\).

## 3. Counting separated witnesses

A single component satisfies
\[
 D_C(q)\ll q^{-\delta},\qquad
  \sum_{x\in C\cap E,\ x>X}U(x)^q/x\ll X^{-\delta}.                \tag{6}
\]
The same bounds apply to all escaping components together. For the first, use \(U(x)\le x/(x+1)\) and translated sparsity on dyadic intervals. The second follows without U.

Fix \(K>1/\delta\) and an integer \(h\ge1\). For all sufficiently large q, there is a set of
\[
                        \gg qD_C(q)/(1+h)
\]
terminal roots \(x\in E\cap C\), \(x\le q^K\), whose first h steps, including both endpoints, are pairwise disjoint. Indeed (1), (5), (6) leave mass \(\gg D_C(q)\) below that cutoff. Greedily retain one root while deleting the dates within h of its date. Each deletion costs \(O((1+h)/q)\) by (3). Two paths meeting in the stated time would have dates differing by at most h. One may enforce the same separation in grade and date minus grade simultaneously by deleting the corresponding additional strips. The loss is still \(O((1+h)/q)\) per retained point.

There is also a growth test involving only the sequence of minima
\[
 m_j=\min_{x\in C,\ a(x)=j} P(x),\qquad
 A(X)=\#\{j:m_j\le X\},\qquad
 \alpha=\limsup_{X\to\infty}\frac{\log A(X)}{\log X}.
\]
Every integer date occurs by forward iteration and taking even predecessors. The minima exist since \(P(x)\ge x\). If
\(\log m_j\gg |j|^\beta\) at both ends with some \(\beta>0\), the cutoff and (3) give
\[
             D_C(q)\ll_C (\log q)^{1/\beta}/q.                       \tag{7}
\]
Here \(P(x)\ll x\). More generally, \(0\le\alpha\le\rho\) and
\[
 D_C(q)\le q^{-\omega(\alpha)+o(1)},\qquad
 \omega(t)=\begin{cases}
    1-t&0\le t\le\delta,\\
    \rho\delta/t&\delta\le t\le\rho .
 \end{cases}                                                       \tag{8}
\]
To see \(\alpha\le\rho\), a site with \(P(x)\le X\) reaches a terminal root by a strict record path by RECORD_CONES §6. On a path of length t to root z we have \(P(x)=2^t3^{-Q_t}P(z)\ge\exp((\log2-(22/35)\log3)t)P(z)\). Thus \(z\le X\) and \(t=O(\log X)\). Each z contributes \(O(1+\log X)\) possible dates. Apply translated sparsity.

For (8), the portion \(P(x)<q\) costs \(O(A(q)/q)\) by (3). In \([R,2R)\), \(R\ge q\), there is at most one grade per date, so (4) bounds the contribution to \(qD_C(q)\) by \(O(A(2R)(q/R)^\delta)\). The support also lies in \([cR,2R]\) in x, giving the other bound \(O(q R^{-\delta})\). On dyadic scales up to \(q^{2/\delta}\), where all larger scales cost \(O(1/q)\) together, the maximum of
\[
              R^{-\delta}\min(R^\alpha q^\delta,q)
\]
is at q if \(\alpha\le\delta\), and at \(R=q^{\rho/\alpha}\) otherwise. This proves (8) since the number of scales and the error from \(A(2R)\) are \(q^{o(1)}\).

These estimates permit a component with \(D_C(q)\asymp 1/q\) and exponentially growing minima. They do not by themselves rule out a positive escaping trajectory.
