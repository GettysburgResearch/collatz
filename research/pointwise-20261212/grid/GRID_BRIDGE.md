# Coverage at a prescribed grade, including the critical number of seeds

**PROPOSED written theorem, conditional on the clock estimate in PR 231.**
Let \(F_0(x)=x/2,\ F_1(x)=(3x+1)/2\) without parity restrictions.
For a word w of length k with q ones (its grade), write
\[
         F_w(v)=(3^q v+C_w)/2^k .
\]
Use the **outermost letter first** when writing a word here, so
\(C_w=\sum_{i:w_i=1}3^{Q_{i-1}}2^{k-i}\), with \(Q_j\) the count
in its first j positions, positions starting at one.
Fix \(I=[a,b)\subset(0,\infty)\), \(a<b\). Consider the targets
\[
        \mathcal T_k=\{y=c/2^k\in I:c\text{ odd}\}.
\]
Keep positive integer seeds. For fixed k and q, distinct words
have distinct numerators \(C_w\). This follows by inspecting the
least binary exponent where the words differ, whose coefficient
in the difference is odd because the total grade is fixed.
Thus for a given y each admissible word gives a different seed.

Write h for binary entropy in bits and \(\gamma=\log_2 3\).
Take
\[
 1/2\le\beta<\theta_*,\qquad h(\theta_*)=\gamma\theta_*,
 \qquad q=\beta k+O(\sqrt{k\log k}),\qquad F=\binom kq .
\]
Here \(\theta_*=0.6090897\ldots\) is the positive root.
Sample each integer \(1\le v\le V\) independently with probability
p, where \(V\ge b2^k/3^q\) and \(p F/3^q\to\lambda\in[0,\infty]\).
Let Z count distinct targets hit at this grade by the sampled
seeds. Then in probability
\[
 \boxed{\displaystyle
  2^{-k} Z \longrightarrow
      \frac12\int_I\int_{\mathbb Z_3}
         (1-\exp(-\lambda G_y(z)))\,dz\,dy.}                       \tag{1}
\]
The trit measure dz is probability Haar. The function \(G_y\) is
defined in §1. For \(\lambda>0\) the limit is positive,
and for \(\lambda=\infty\) it is \(|I|/3\), the density of the
targets with \(3\nmid c\). No other targets are possible at
positive grade. For \(1/2<\beta<\theta_*\) convergence is also
almost sure for any joint construction of the samples across k.

### The critical polynomial factors

Consider the parametrization of [THRESHOLD](THRESHOLD.md), now
strictly inside \(1/2<\beta<\theta_*\). Put
\[
 s=\log_3(\beta/(1-\beta)),\qquad
 V=\left\lfloor2^{(1-\gamma\beta)k} k^v\right\rfloor,\qquad
 M=\left\lfloor2^{(1-h(\beta))k}k^m\right\rfloor .
\]
With at most M seeds from \([1,V]\), a positive fraction of the
grid can be covered for \(m+s v=1/2\), and an asymptotically full
fraction of its ternary units for \(m+s v>1/2\). Indeed choose
\(q=\lceil\log_3(b\,2^k/V)\rceil=\beta k-v\log_3 k+O(1)\).
Stirling gives
\[
        F\asymp 2^{h(\beta)k} k^{s v-1/2},
        \qquad \frac{M}{V}\frac{F}{3^q}\asymp k^{m+s v-1/2}.
\]
Taking \(p=M/(2V)\), the probability that more than M seeds are
selected tends to zero. At equality use monotonicity in p with
a fixed smaller value of \(p F/3^q\), to avoid any rounding
oscillation. This proves the assertions by (1). The sparse
upper bound below that line is treated in THRESHOLD.
These are existence statements for sets of seeds. An ordinary
trajectory is a much more restricted set.

## 1. The conditional trit density

For infinite independent Bernoulli-\(\beta\) outer letters,
let \(R,Z_3\) be the sums of the same series
\[
                      \sum_{i:w_i=1}3^{Q_{i-1}}2^{-i}
\]
in the real and ternary completions respectively. The strong
law gives almost sure convergence since \(3^\beta<2\).
Write g for the density of \(Z_3\) on \(\mathbb Z_3\) and define
\[
                  G_y(z)\,dz=\Pr(R<y,\ Z_3\in dz).
\]
Use versions increasing in y, for example via the conditional law
of R given \(Z_3\). No density on the product space is assumed.

For a uniform word of length k and grade q, let \(g_{k,q}\)
be the density of \(2^{-k}C_w\bmod3^q\), spread uniformly on the
corresponding cylinders. We claim
\[
            \|g_{k,q}-g\|_{1+\epsilon}=o(1)
              \quad\text{for some }\epsilon=\epsilon(\beta)>0.    \tag{2}
\]
We specify the precise input for this assertion.
Use [PR 231, AC §2 (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md)
and its interpolation immediately after (4). In that argument the
iid letters are split into blocks of a fixed large length l.
The clocks record the count of ones in each block and the count
in its first two positions. For the conditional density \(g_{\omega,n}\)
through n blocks at the trit depth equal to their total grade, the
proposed estimate there yields, for \(p_1=1+\epsilon>1\),
\[
     \mathbb E\|g_{\omega,n}-g_{\omega,n-1}\|_{p_1}\ll_A n^{-A}
                              \quad\text{for every fixed A}.       \tag{3}
\]
In particular \(\|\mathbb E g_{\omega,n}-g\|_{p_1}\ll_A n^{-A}\)
and \(\sup_n\mathbb E\|g_{\omega,n}\|_{p_1}<\infty\).
This argument relies on the proposed conditional estimate in that
paper. Absolute continuity of the infinite series alone does not
justify conditioning on a prescribed grade.

First take \(k=nl\) and condition on the event E of total grade q.
Its probability is at least \(k^{-C}\) by Stirling and the stated
range of q. The event is determined by the clocks, so the desired
density is exactly \(\mathbb E(g_{\omega,n}\mid E)\).
Use \(j=\lfloor k^{1/4}\rfloor\) and sum (3) from \(j+1\) to n,
paying \(\Pr(E)^{-1}\) once. This gives
\[
  \|g_{k,q}-\mathbb E(g_{\omega,j}\mid E)\|_{p_1}=o(1).
\]
The density of the first jl letters under E relative to their
original law is \(1+o(1)\) uniformly. Indeed for any specified
prefix of length \(d=jl\) and weight r the ratio is
\[
      \frac{(q)_r (k-q)_{d-r}}
       {(k)_d\,\beta^r(1-\beta)^{d-r}},
\]
using falling factorials. Its logarithm is
\(O(d^2/k+d|q/k-\beta|)=o(1)\). This comparison passes to the
prefix clocks. The uniform first moment of the density norm
therefore gives (2). For general k expose fewer than l initial
letters to leave a multiple of l. Their law tends to the iid law.
For each choice the remaining word has an admissible prescribed
grade, and the ternary affine map for the exposed letters acts on
densities by a bounded \(L^{p_1}\) operator. For r ones its norm is
\(3^{r(1-1/p_1)}\) by change of variables. Mixing gives (2).

## 2. A real cutoff and positivity on units

Define the subprobability density
\[
 G_{k,q,y}(z)=3^q\,\Pr\{2^{-k}C_w<y\text{ in }\mathbb R,\
                      2^{-k}C_w\equiv z\bmod3^q\}.
\]
For each \(y>0\),
\[
                        \|G_{k,q,y}-G_y\|_1\to0 .                 \tag{4}
\]
To see this, truncate just the real test after d fixed initial
letters. The assertion with the truncated tests follows by (2)
on the suffixes and by the prefix probability comparison above.
For \(0<\alpha<1\) sufficiently small,
\[
  \mathbb E|2^{-k}C_w-R_d|^\alpha
        \le\sum_{i>d}2^{-\alpha i}
          (1+(q/k)(3^\alpha-1))^{i-1}\ll e^{-c d},
\]
where \(R_d\) is the real partial sum of the word. The displayed
factor bounds \(\mathbb E 3^{\alpha Q_{i-1}}\) by expanding
\(\prod_{j<i}(1+(3^\alpha-1)w_j)\) and using
\((q)_u/(k)_u\le(q/k)^u\) on each u-fold product. The geometric
ratio is below one since \(\beta\log3<\log2\).
The same tail bound holds in the iid law. The real law has
no atoms. A largest positive atom would force another atom of
equal mass at twice its location, by the two-branch invariance,
and hence infinitely many such atoms. Zero has no mass either.
Thus the probability of disagreement between the real tests and
their truncations tends to zero as d grows, uniformly in the
limit over k, by first omitting a small neighborhood of y. This
bounds the \(L^1\) costs of removing the truncations and proves (4).

The density g is positive almost everywhere on the ternary units.
Indeed prepending a zero shows that its positive set is forward
invariant modulo null sets under multiplication by \(1/2\).
This multiplication is ergodic on the units. Its action on each
finite quotient is transitive by the order \(2\cdot3^{j-1}\)
of 2 modulo \(3^j\), and the finite cylinder partitions generate.
The measure is supported on the units by inspection at the first one.

In fact \(G_y>0\) almost everywhere on units for each \(y>0\).
For every d, prepending d zeros gives
\[
                G_y(z)\ge (1-\beta)^d G_{2^d y}(2^d z)
                                 \quad\text{almost everywhere}.
\]
As d increases, \(G_{2^d y}\uparrow g\) almost everywhere. Thus
the measure of the zero set on units is at most that for
\(G_{2^d y}\), which tends to zero. This proves the assertion.

## 3. From trit densities to actual dyadic targets

For \(y=c/2^k\in\mathcal T_k\) let \(A_y\) be the set of
admissible seeds at this grade. The exact count is
\[
                |A_y|=(F/3^q)G_{k,q,y}(y).                      \tag{5}
\]
The argument y on the right is the dyadic rational interpreted
in \(\mathbb Z_3\). Indeed \(C_w<c\) and
\(C_w\equiv c\bmod3^q\) are exactly the conditions for
\(v=(c-C_w)/3^q\) to be a positive integer at most V, and the
seeds are distinct. Exact denominator of y already enforces a
wrong first chronological branch.

For every bounded increasing Lipschitz function \(\phi\) on
\([0,\infty)\),
\[
  2^{-k}\!\sum_{y\in\mathcal T_k}\phi(G_{k,q,y}(y))
      \longrightarrow\frac12\int_I\int_{\mathbb Z_3}
                                  \phi(G_y(z))\,dz\,dy.            \tag{6}
\]
Partition I into finitely many intervals, freezing the first y
in \(G_{k,q,y}(y)\) at each left or right endpoint for lower and
upper bounds. In any such interval the arguments y as trit
residues modulo \(3^q\) have equal counts up to one, since their
odd numerators progress by two. The cost after normalization is
\(O_\phi(3^q/2^k)=o(1)\) per interval. Pass to the limit by (4)
and refine the partition, using monotonicity. This argument also
works for \(\phi(t)=t\) since the trit integrals of these densities
are at most one.

For each y the hit probability is \(1-(1-p)^{|A_y|}\).
Since \(F/3^q\) tends to infinity exponentially by strict entropy
surplus, when \(\lambda<\infty\) the coefficient
\(-\log(1-p)F/3^q\) tends to \(\lambda\). Equation (6), with the
linear version controlling the change of coefficient, gives (1)
in mean. For \(\lambda=\infty\), first bound below with any fixed
finite coefficient and then use positivity in §2. The upper bound
is the count of unit targets, since \(C_w\not\equiv0\bmod3\) for
positive q.

## 4. Concentration

For two targets the covariance of their hit indicators equals
that of their miss indicators. More generally let seed j have
probability \(p_j\). By independence the common miss probability
is the product of \(1-p_j\) over the union of their candidate
sets, and the product of the two marginal miss probabilities
multiplies this quantity by the analogous product over the
intersection. Thus the covariance is at most the sum of \(p_j\)
over that intersection. Each seed is in at most F lists. Hence
\[
              \operatorname{Var}(Z)\le F^2\sum_j p_j,             \tag{7}
\]
where one need only sum over seeds in the candidate lists.
[SeedHitVariance.lean](SeedHitVariance.lean) verifies the finite
covariance calculation and seed extraction.

For bounded \(pF/3^q\), the relevant sum in (7) is
\(O(p 2^k/3^q)\). The variance of \(2^{-k}Z\) is thus
\(O(F/2^k)\), which tends to zero, and decays exponentially
for \(\beta>1/2\). This gives convergence in probability and
the stated almost sure conclusion by Chebyshev and
Borel–Cantelli. For unbounded limiting coefficient use a
coupling by thinning to countably many smaller, fixed limiting
coefficients and take their supremum, using the deterministic
unit-target bound for the other direction.

For a **fixed** finite intensity \(\lambda\), the formula concerns
one grade only. Allowing other grades may add targets, and a
deterministic seed set is not asserted to satisfy that formula.
