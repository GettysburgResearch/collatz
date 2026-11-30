# Sparse moving common targets and a decreasing integer on every consecutive central run

Let \(T\) be the positive shortcut map, \(U\) its odd-to-odd map, and \(\nu=\log2-\tfrac12\log3>0\). Say that \(v\) first lands at threshold \(y\) at the integer \(y\) if its first visit to \([1,y]\) is at \(y\) itself. All dates below count shortcut ticks, and \(g\) counts odd departures before the landing.

**Moving target obstruction.** Take any positive ordinary factors \(p,q\). Suppose \(p,q,pq\) first land at threshold \(y\) at that same integer, with individual dates \(t_1,t_2,t_3\le J\) and grades \(g_1,g_2,g_3\). Write
\[
 a=t_3-t_1-t_2,\qquad b=g_1+g_2-g_3 .
\]
For \(Y\le y\le2Y\) and \(0\le J\le Y/10\), the number of distinct targets permitting **any** such triple with \(|b+a/2|\le W\) is
\[
                          O((1+J)(1+W)).                             \tag{1}
\]
The factors, their sizes, and all their dates can vary with the target. In particular, for every \(J(Y)=o(Y^{2/3})\), the fraction of targets permitting any triple with a common uniform central allowance \(W\le K\sqrt{1+J}\) tends to zero. Without imposing any grade condition the fraction tends to zero whenever \(J=o(\sqrt Y)\). At \(J=K\log Y\), the counts in the octave are respectively \(O_K((\log Y)^{3/2})\) and \(O_K((\log Y)^2)\). These are exclusions even for unrestricted positive factors.

**On one actual trajectory.** For fixed \(K>0\), call a target eligible if it has such a triple with \(J\le K\log y\) and \(|b+a/2|\le K\sqrt{\log y}\). Individual central grades imply the combined condition after changing \(K\). Choose any witness at each eligible target and retain its integer \(a_y=a\). For any sufficiently large consecutive eligible odd states \(y,z=U(y)\), with \(e=v_2(3y+1)\), one has
\[
                            a_z\le a_y-e.                             \tag{2}
\]
The sufficiently large threshold depends only on \(K\) and all choices of witnesses are allowed independently. On an all-eligible stretch this charges **every actual raw tick** to the decreasing integer. In particular, a stretch of consecutive eligible odd states above a sufficiently large initial future minimum \(y\) spans at most \(O_K(\sqrt{\log y})\) complete raw ticks. Thus an escaping orbit must have infinitely many ineligible odd states. Its three-arm common-target assertion cannot be supplied uniformly on every late state, even if different factor pairs are allowed at each state. No lower bound on any single individual target's cone density is contradicted.

## Exact identity, small real error and counting

Write \(R_i=2^{t_i}y/(3^{g_i}v_i)\) for \(v_i=p,q,pq\). Along the three actual finite paths,
\[
  R_i=\prod_{j<t_i,\ T^j v_i\ {\rm odd}}
              \left(1+\frac1{3T^jv_i}\right),\qquad
              0\le\log R_i\le t_i/(3y).
\]
Substituting \(pq=p\cdot q\) gives exactly
\[
           y=2^a3^b R_1R_2/R_3,\qquad
           |\log y-a\log2-b\log3|\le J/y .                          \tag{3}
\]
The first-entry hypothesis bounds all three corrections, including at dates where the hit is immediate. Put \(c=b+a/2\). Equation (3) gives
\[
                         |\log y-\nu a-c\log3|\le J/y.              \tag{4}
\]
On the stated octave \(a\) lies in an interval of length \(O(1+W)\). For each integer \(a\), (3) and the octave width leave only \(O(1)\) integers \(b\). For each resulting \(2^a3^b\), (3) and \(J/y\le1/10\) put \(y\) within an interval of length \(O(J)\). Counting integers proves (1). The unrestricted estimate uses \(|b+a/2|\le O(J)\). The same argument applied to different thresholds \(y_1,y_2,y_3\in[Y,2Y]\), with each source first landing at its own threshold, has \(y_1y_2/y_3\) in place of \(y\) in (3)–(4). Hence for each fixed \(y_1,y_2\) only \(O((1+J)(1+W))\) different third targets work: taking the reciprocal on this octave changes interval widths by at most an absolute factor after rescaling by \(y_1y_2\).

## A clock that decreases across eligible edges

At each eligible target put \(u_y=2^{a_y}3^{b_y}\). Equations (3)–(4) give the uniform estimates
\[
 \begin{split}
 |y-u_y|&\ll_K\log y,\\
 a_y&=\nu^{-1}\log y+O_K(\sqrt{\log y}),\\
 b_y&=-a_y/2+O_K(\sqrt{\log y}).                                    \tag{5}
 \end{split}
\]
For an edge \(y\to z\), \(\log z\le\log y+O(1)\) and
\[
 a_z-a_y =
   (\log(3+1/y)-e\log2)/\nu +O_K(\sqrt{\log y}).
\]
If \(e>C_K\sqrt{\log y}\), choose \(C_K\) sufficiently large; because \(\log2>\nu\), this gives \(a_z-a_y\le-e\).

In the other case \(z\ge y\exp(-O_K(\sqrt{\log y}))\). At the two adjacent targets consider
\[
          D=\frac{2^e u_z}{3u_y}
           =2^{a_z-a_y+e}3^{b_z-b_y-1}.
\]
Both exponents have magnitude \(O_K(\sqrt{\log y})\) by (5) and \(\log z-\log y=O_K(\sqrt{\log y})\). On the other hand, (5) and \(2^ez=3y+1\) imply
\[
                     |D-1|\le y^{-1}\exp(O_K(\sqrt{\log y})).
\]
For example factor \(D=(u_z/z)(1+1/(3y))(y/u_y)\). If \(D\ne1\), its reduced rational denominator bounds \(|D-1|\) below by \(\exp(-O_K(\sqrt{\log y}))\), a contradiction for all sufficiently large \(y\). Hence \(D=1\); uniqueness of powers of two and three gives \(a_z=a_y-e\), \(b_z=b_y+1\). This proves (2) without a linear-forms estimate.

Consider a consecutive eligible stretch \(y=y_0,y_1,\ldots,y_m\) staying in the large domain, with total raw duration \(S=\sum_{j<m}v_2(3y_j+1)\). Then \(S\le a_y-a_{y_m}\) and \(a_{y_m}\le a_y\). By (5) the latter inequality implies \(\log y_m\ll_K 1+\log y\), and then
\[
                  \log y_m\le\log y-\nu S+O_K(\sqrt{\log y}).        \tag{6}
\]
This gives \(S\ll_K\log y\) for arbitrary high eligible stretches, and \(S\ll_K\sqrt{\log y}\) when \(y_m\ge y\). When \(y\) is a future minimum the second condition holds throughout. The last edge entering an ineligible state lies outside (2). At a future minimum its successor still exceeds or equals \(y\), while (6) gives \(y_m\le y\exp(O_K(\sqrt{\log y}))\) for the preceding eligible site. Its halving exponent is consequently at most \(O_K(\sqrt{\log y})\). Thus the first actual ineligible state itself is reached within \(O_K(\sqrt{\log y})\) raw ticks of an eligible high future minimum. Every escaping positive orbit eventually stays in the large domain, and an infinite eligible suffix would violate (2) and the eventual positivity of \(a_{y_j}\).

## Relation to the fixed-target theorems

The finite identity in (3) specializes the prior [three terminal-clock identity](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/PRODUCT_TERMINAL_CLOCK_SPECTRUM.md). It is the simultaneous moving lower floor on all three factors that gives (1), and the propagation on the **same consecutive ordinary source** that gives (2). The [three freely prescribed prime targets](../explorer_a/THREE_PRESCRIBED_TARGETS_ON_BALANCED_PRIMES.md) and [symmetric prime-product tables](../explorer_b/PRESCRIBED_SYMMETRIC_PRIME_PRODUCT_TABLES.md) keep their targets fixed before the prime scales grow. An individual moving target can still have a polynomial-clock supply in every appropriate progression. [Earlier one-target floor](https://github.com/GettysburgResearch/collatz/blob/effd0e1a71c3d34f39ef8698316e0d3778ad483b/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md). These results do not jointly provide the three moving first entrances resisted here. The ordinary convergence conjecture remains open.
