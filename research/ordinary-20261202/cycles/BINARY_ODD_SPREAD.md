# Every nontrivial cycle with valuations one and two has odd spread greater than 3.034

Let \(s\) and \(X\) be the least and greatest odd states on a nontrivial positive ordinary cycle all of whose valuations belong to \(\{1,2\}\). Then
\[
                         X>(1517/500)s.
\]
This is an all-height result, conditional on the two specified external inputs, Bařina's verified convergence interval and the explicit all-height lower bound for a linear form in \(\log 2,\log 3\). It applies regardless of the period. It leaves the possibility of a wider binary cycle open. [Bařina's verification](https://doi.org/10.1007/s11227-025-07337-0) · [Linear forms, Theorem 1.6](https://doi.org/10.5281/zenodo.24706337)

## Height and rank bounds

Suppose \(X\le(1517/500)s\). Verification below \(2^{71}\) excludes smaller minima. The two finite certificates cover \(2^{71}\le s\le2^{65536}\). Their word and clock tests need only distinct odd cycle states in \([s,(16s+7)/3]\), valuations one or two, and a ceiling of \(4s+2\) on the terminal state of each valuation-two edge. These hold here. In particular a valuation-two edge from \(x\) lands at \((3x+1)/4\le4s+2\) whenever \(x\le(16s+7)/3\). Thus their deductions apply to this cycle without the least-tripling-disagreement hypothesis used to obtain the physical bounds in PR205. [Mixed finite window](../coordinator/MIXED_MINIMUM_WINDOW.md) · [Upper finite interval](../coordinator/BOUNDED_MINIMUM_INTERVAL.md)

For the rest assume \(s\ge2^{65536}\). Let \(p\) count distinct odd states, \(A\) be their total valuation, \(\rho=A/p\), \(\gamma=\log_2 3\), \(\alpha=\rho-1\), and \(e=1-\alpha\). The clock satisfies \(0<\rho-\gamma<1/(2s)\) by its true product formula. The all-height logarithm bound and absence of three consecutive even raw inputs give
\[
                     s<2p^{5.055},\qquad p<28s^{15/16}.
\]
The first follows from \(\ln(4/3)p^{-4.054323765}\le A\ln2-p\ln3<p/(3s)\). For the second, every raw prefix of length \(3\lceil\log_8(4s)\rceil\) has at most seven choices on each disjoint group of three bits. The prefix specifies its source modulo the enclosing power of eight, larger than \(X\), and \(7^{16}<8^{15}\).

Put \(v=1/8\), \(L=2^{1-v}s\). Fold each odd state into \([L,2L)\) as \(Z_r=c_r x_r\) and number the resulting labels in increasing order. All tags \(c_r\) are one or two since \(s>L/2\) and \(X<2L\). Extend labels and tags by doubling every \(p\) ranks. The lift \(Z_r\mapsto3Z_r+c_r\) preserves strict order. In the fundamental octave, distinct integer inputs differ by at least one while tags differ by at most one. At the seam the next tag is at least two. The lift permutes the ordered dyadic rays and commutes with doubling. Hence it translates ranks, by \(A\) because the sum of all octave windings counts the actual valuations plus a telescoping change of tags. The native cycle acts transitively on rays, so \(\gcd(A,p)=1\) and \(Z_{r+A}=3Z_r+c_r\). Also
\[
 \left|\log_2(Z_r/L)-r/p\right|<2^{-17}\qquad(0\le r<p).
\]
Indeed the change of this periodic difference in one true transition is \(\log_2(1+1/(3x_r))-(\rho-\gamma)\), of absolute value below \(1/(2s)\). Its value at rank zero is nonnegative and at rank \(p-1\) it is below \(1/p\). The two period bounds give \(p/(2s)+1/p<2^{-17}\). [Quantitative rank chart](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) · [Source for the all-height form in equation (1)](https://rstation.ai/problems/collatz/papers/259/v1)

## The two native valuations prevent all triple-sum departures from zero

Use offsets \(0\le j\le J=\lfloor p/8192\rfloor\). Put
\[
 b_0=1/8-1/7000,\qquad \beta=\{-40\rho\}=64-40\rho,\qquad
 I=[b_0,b_0+\beta).
\]
All unwrapped tags on a row \(r+j\), \(0\le r<p\), belong to \(\{1,2\}\). Indeed a wrapped fundamental rank is at most \(1/8192\) of a turn, where its label is below \(2s\), and so its fundamental tag is one. Below \(I\) all tags are one because the unwrapped labels are below \(2s\). Above \(I\) they are two because the nonwrapped labels exceed \(X\) and wrapped tags are two. The margins are strict, including at the right endpoint. These statements use \(1/8192+2^{-17}<1/7000\), \(\log_2(1517/1000)<0.6013\), and the exact brackets for \(\beta\) in the replay.

Take distinct multisets of three offsets each. Denote their difference polynomial by \(P\), and put \(H=P(E)Z,\ D=P(E)c\), with \(E\) the one-rank spatial shift. At the next fundamental rank \(r'=(r+A)\bmod p\), let \(b=\lfloor(r+A)/p\rfloor\). We have
\[
                     2^b H_{r'}=3H_r+D_r,\qquad |D_r|\le3.
\]
If a zero has a nonzero successor, exchanging the two triples if needed gives \(b=1,\ D_0=2,\ H_1=1\), where subscripts now count consecutive chronological dates. The departure and arrival must both have variable tags. At a row with one common tag, an equal-length difference of label sums is even. Writing \(f=r/p\), it follows that \(f,f+\alpha\in I\). The following rank fractions are \(f+\alpha,\ f+2\alpha-1,\ f+3\alpha-1\), with departure windings \(1,2,1\) from dates zero through two. The third arrival is strictly above \(I\) and below one. For example \(f\in[b_0,b_0+\beta-\alpha)\); substituting the rational rotation brackets in the replay gives these three windings and the stated strict containment. All six labels at date three are twice odd integers, so \(4\mid H_3\).

Let \(u_t,w_t\) count the tags equal to two on the positive and negative triples, respectively, with multiplicity. Then \(D_t=u_t-w_t\). At a winding one, tags cannot decrease. At a winding two, tags cannot increase. Both assertions follow from the actual valuation \(b+\log_2(c_{\rm next}/c_{\rm current})\in\{1,2\}\). Since \(u_0-w_0=2\), we have \(u_1\ge u_0\ge2\). The integer equation \(4H_2=3+D_1\) allows only \(H_2=0,\ D_1=-3\), or \(H_2=1,\ D_1=1\). The first would give \(u_1=0\). In the second \(w_1\le2\), so \(w_2\le2\) by winding two. The next equation has \(|2H_3|\le6\), whence \(H_3=0\) by divisibility by four. This would require \(D_2=-3\) and \(w_2=3\), another contradiction.

Therefore a zero propagates around the entire rank circuit. But \(\xi=2^{1/p}\) gives the identity \(\sum_{r<p}\xi^{-r}H_r=P(\xi)\sum_{r<p}\xi^{-r}Z_r\ne0\). It follows by reindexing each shift using exact doubling, and \(P(\xi)\ne0\) by Eisenstein for \(T^p-2\). Thus distinct triples give distinct sums of labels. The restricted-winding count above treats the short signed excursions permitted by the scalar recurrence alone. The earlier triple-order proof handles general valuations asymptotically using a sparse-rank recurrence on a fixed arc. [Prior triple-order theorem](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/THREE_SUM_RANK_ORDER.md)

## Matched pairs of tags and the finite coding bound

Write \(z=\log_2s\), \(n=\lceil(z+4)/\gamma\rceil+1\). Observe the \(J+1\) columns of tags at the \(n\) chronological bases starting at rank zero. Keep every date with rank fraction in \(I\), whether or not the tags actually vary. Write \(k\) for this count. Match each eligible consecutive pair whose first fraction lies in \([b_0+e,b_0+\beta)\), using starts only at dates zero through \(n-2\). Its winding is two and its successor fraction is \(f-e\in I\). These pairs are disjoint since \(\beta<2e\). Write \(t\) for their number. A matched pair of tags minus one can have just the three values \((0,0),(1,0),(1,1)\). Each of the other \(k-2t\) positions is binary.

Equal coordinatewise three-column sums imply equal aggregate tags throughout all \(n\) dates. The affine recurrence then gives \(2^{\lfloor n\rho\rfloor}\mid H_0\), since \(3^n\) is odd. The initial labels lie in \([L,2L)\), so \(|H_0|<3L<8s<2^{\lfloor n\rho\rfloor}\). Thus \(H_0=0\) and the triples coincide. The \(M=J+1\) columns are in particular distinct.

For three independent samples on each side the collision probability of their sums is therefore at most \(6/M^3\). As for the binary cube, the collision probability for an arbitrary probability measure on a product of binary and triangular alphabets is the sixth power of the torus \(L^6\) norm of its Fourier polynomial. It is convex in the measure. Every permutation of the three triangular symbols preserves all equalities of triple sums, because the coordinates and total count determine the three multiplicities. The same holds for binary flips. Averaging over independent symbol permutations in every factor gives the uniform product and can only decrease collision probability. The one-binary-factor probability is \(20/64=5/16\). The triangle gives \(93/729=31/243\), by summing the squares of the multinomial counts of the three symbols. Consequently
\[
            3\log_2M\le\log_2 6+r k-\delta t,\quad
      r=\log_2(16/5),\quad \delta=2r-\log_2(243/31).
\]
[Binary collision symmetrization, Proposition 3.8](https://arxiv.org/abs/1809.07364)

## Two explicit rotation discrepancies and the contradiction

The potential and matched arc lengths are respectively \(\{-40\rho\}\) and \(\{-39\rho\}=\beta-e\). For \(u=\{-j\rho\}\), the number of visits to any half-open arc of length \(u\) in \(N\) steps differs from \(uN\) by at most the oscillation of \(S_j(x)=\sum_{i=0}^{j-1}\{x+i\rho\}\). This follows by summing \(1_{[1-u,1)}(x)-u=\{x\}-\{x+u\}\) and cancelling the two shifted time ranges. Translation gives every half-open arc.

The oscillations for \(j=39,40\) are both below three. For a direct check sort the breakpoints \(0=b_0'<b_1'<\cdots<b_{j-1}'\) given by \(\{-i\rho\}\). At \(b_a'\), the right-continuous sawtooth sum differs from its value at zero by \(j b_a'-a\); its left limit exceeds its right value by one. Hence its oscillation is one plus the range of these offsets. Rational brackets for all breakpoints certify the strict ordering and both bounds. This applies to the true rational \(\rho\), as the verifier ranges over the enclosing interval \([\gamma_{\rm low},\gamma_{\rm high}+2^{-128}]\).

In particular \(k\le0.60151n+3\), \(t\ge0.18645(n-1)-3\), \(r<1.6781\) and \(\delta>0.3855\). Since \(p<8192M\), the preceding bounds would give
\[
 \frac{z-1}{5.055}
 <\log_2p
 <14+\frac{
  1.6781(0.60151 N+3)-0.3855(0.18645(N-1)-3)}3,
 \qquad N=(z+4)/1.58496+2 .
\]
The replacement of \(n\) by \(N\) uses a positive combined coefficient. At \(z=65536\) the left side already exceeds the right side by more than 25 bits, and its slope is larger. This excludes the entire remaining tail. [Exact arithmetic, circle, triangle and birth-pattern replay](check_binary_spread.py)
