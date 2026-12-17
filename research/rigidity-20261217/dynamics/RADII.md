# A natural boundary on every single escaping trajectory

**PROPOSED written theorem.** Let \(x_t\) be a positive integer trajectory of the shortcut \(T_c\) of [Triple](TRIPLE.md), for any fixed positive odd c. For every fixed nonzero rational power r the ordinary generating function
\[
                       F_r(z)=\sum_{t\ge0}x_t^r z^t
\]
has the following dichotomy.

* An eventual cycle gives a rational function.
* On an escape the circle of convergence is a **natural boundary**. There is no meromorphic continuation through any of its arcs.

This includes the heights themselves and their reciprocals. It needs no parity density limit or assumption of a particular rate of growth. The radius on an escape is
\[
 R_r=2^r\,3^{-\limsup_{t\to\infty}r q_t/t},
             \qquad q_t=\sum_{j<t}(x_j\bmod 2),                   \tag{1}
\]
where r is inside the limsup, in particular for negative r.

For the full circle question in [rStation post 175](https://rstation.ai/r/collatz/posts/175), see also [Three maps](THREE_MAPS.md), extending the proof to the unshortened and odd time conventions as well as arbitrary odd multipliers.

This concerns each single escaping path. For different analytic tests using sums over paths see [Boundary](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/BOUNDARY.md). The ideas behind our argument include the connection between continuation and two-sided coefficient limits in [Breuer and Simon](https://arxiv.org/abs/1002.0823) and the Hankel determinant argument of [Pólya and Carlson](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf). We supply the argument here, since the coefficients at issue can be unbounded, can approach zero, and after normalization can have irrational exponents. The theorem does not itself continue any height series.

## 1. An arithmetic theorem about unequal growth

Let \(a_n\in\mathbb Z\) have **bounded first differences**, \(b\ge1\) an integer, \(C>0\) a real constant, and \(g_n\to g>0\) positive reals. If the power series with coefficients
\[
                             g_n C^n 3^{a_n/b}                    \tag{2}
\]
continues holomorphically across any open arc of its circle of convergence, then the word of first differences \(a_{n+1}-a_n\) is eventually periodic. In particular the exponent has a rational limiting slope. The statement uses only the displayed convergence of the multiplier, with no rate. In the case of a meromorphic continuation simply take a smaller arc avoiding poles.

Here and below continuing across an arc means from the disk of convergence through a nonempty relatively open arc. Multiplying the argument by the radius of convergence, we can use the coefficients
\[
             d_n=g_n 3^{a_n/b-\alpha n},\qquad
             \alpha=\limsup_{n\to\infty}\frac{a_n}{bn}.
\]
Thus \(\limsup n^{-1}\ln d_n=0\). Suppose \(D(z)=\sum d_nz^n\) continues through an arc, and fix an open subarc I whose closure is in that arc.

We first prove two lemmas about two-sided limits, then choose the translates in §5. A gap on I for a bounded sequence \((y_k)_{k\in\mathbb Z}\) means that its Fourier series \(\sum y_k e^{ik\theta}\) is zero on I as a distribution. Equivalently its integral against every smooth test supported there is zero, using normalized circle measure and absolute convergence after testing.

## 2. A gap prevents exponential dips

Suppose y is bounded and strictly positive on the integers, its consecutive ratios are bounded above and bounded away from zero, and it has a gap on I. Then
\[
                            \ln y_k=o(|k|).                        \tag{3}
\]

Rotate the frequency variable so that the support of the Fourier distribution T lies in a closed subinterval of \((-\pi,\pi)\). The rotated Fourier coefficients have the same magnitudes \(y_k\). Choose a smooth cutoff \(\chi\) equal to one near the support and supported on \([-B,B]\), \(B<\pi\). The entire function
\[
                     f(z)=\langle T,\chi(\theta)e^{-iz\theta}\rangle
\]
satisfies \(|f(k)|=y_k\) and \(|f(z)|\le C_0(1+|z|)^2 e^{B|\operatorname{Im}z|}\). Indeed bounded Fourier coefficients act continuously on functions with two continuous derivatives by integration by parts.

It follows that
\[
             \int_{\mathbb R}\frac{\log^-|f(x)|}{1+x^2}\,dx<\infty ,
                  \qquad\log^-t=\max(0,-\ln t).                    \tag{4}
\]
For completeness \(e^{iBz}f(z)/(z+i)^2\) is bounded analytic on the upper half-plane and nonzero somewhere there, say at \(iH\), \(H>0\). Map the disk conformally onto that half-plane with center going to \(iH\). The sub-mean inequality for the logarithm of the modulus gives bounded means of its negative part on concentric circles, using boundedness above. Fatou's lemma gives the finite boundary integral with density \(H/(\pi(x^2+H^2))\). On the line the modulus of the divided function is at most \(|f(x)|\), giving (4).

If \(y_n\le e^{-\delta |n|}\) for infinitely many n at some fixed \(\delta>0\), the ratio bound gives \(y_j\le e^{-\delta |n|/2}\) whenever \(|j-n|\le \varepsilon |n|\) for some fixed \(0<\varepsilon<1/2\). We claim the same exponential smallness, with possibly a smaller rate, on the **real interval** \(|x-n|\le\varepsilon |n|/2\). Here are details of the sampling step.

Choose \(b_0>0\) so small that changes of argument by up to \(b_0\) keep the cutoff equal to one on a neighborhood of the support, and the \(b_0\)-enlargement of its support still lies in \((-\pi,\pi)\). Convolve \(\chi\) on the line with m copies of the uniform probability on \([-b_0/m,b_0/m]\), obtaining \(\chi_m\). The cutoff \(\chi_m\) can replace \(\chi\) in the formula for f. Expand \(\chi_m(\theta)e^{-ix\theta}\) in modes \(e^{-ij\theta}\). By the Fourier transform of the interval probability the coefficients satisfy
\[
          |c_j|\le C_1\min\left(1,\frac{m}{b_0|x-j|}\right)^m .
\]
The expansion may be paired with T by smoothness. Take \(m=\lfloor b_0\varepsilon |n|/8\rfloor\). Terms with \(|j-n|\le\varepsilon |n|\) give in total \(O(|n|e^{-\delta|n|/2})\). In the remaining terms \(|x-j|\ge\varepsilon |n|/2\) so the powered ratio is at most \(1/4\) before exponentiation. Summing the tail by retaining two factors for convergence gives \(O((1+|n|)^2 4^{2-m})\). This proves the claimed exponential bound on each real interval.

Take a subsequence with disjoint intervals. Each contributes at least a fixed positive amount to (4), a contradiction. This proves (3) in both directions.

## 3. Arithmetic rigidity of a two-sided limit

Suppose the bounded sequence y of §2 has \(y_0=1\) and
\[
                    y_k=3^{u_k/b-\alpha k},\qquad u_k\in\mathbb Z,
                \qquad u_{k+1}-u_k\ \text{bounded}.               \tag{5}
\]
Then y is periodic. We prove in §4 that its period divides an integer depending **only on the arc I**.

The series \(Y(z)=\sum_{k\ge0} y_k z^k\) continues through I by the gap. Indeed it is the pairing of the original Fourier distribution with \((1-ze^{-i\theta})^{-1}\), using a cutoff near the distribution support when continuing locally. On the exterior the same pairing is \(-\sum_{k<0} y_k z^k\).

For the Hankel determinants \(H_n=\det(y_{i+j})_{0\le i,j<n}\) one has
\[
              |H_n|\le \exp(-c_0 n^2)\quad(n\text{ large}) .       \tag{6}
\]
Here is a proof of the analytic estimate. We need a simple positive contour \(\Gamma\) about zero, lying with its interior in the continuation domain, and a monic polynomial P with \(|P(1/z)|\le q<1\) for \(z\in\Gamma\).

Take first a contour following the unit circle except for a small outward detour over a closed subarc of I, with both ends of the detour radial. For the reciprocal variable w, choose a real trigonometric polynomial of mean zero strictly positive on the unit circle outside the middle third of the corresponding reflected subarc. One minus a sufficiently concentrated Fejér kernel centered at that subarc's midpoint works, since the kernel tends uniformly to zero off any neighborhood of its center. Write the trigonometric polynomial as \(\operatorname{Re}Q(w^{-1})\) on the circle with Q a polynomial without constant term. For \(l=\deg Q\) take
\[
                        P(w)=w^l(1-\varepsilon Q(w^{-1})).
\]
On the unit portion and near the two radial edges the real part is bounded below by a positive constant when the detour is sufficiently shallow. Thus \(|1-\varepsilon Q(w^{-1})|<1\) there for sufficiently small \(\varepsilon>0\). On the remaining part of the detour \(|w|<1\) uniformly, giving the same strict bound for P by further reducing \(\varepsilon\). Now move the original unit portion slightly inward in z, adjusting the radial edges. Compactness preserves the strict bound on P and gives the required \(\Gamma\).

By Cauchy's coefficient formula and expansion of the two determinants under the integral, writing \(w_i=1/z_i\),
\[
 H_n=\frac{1}{n!(2\pi i)^n}\int_{\Gamma^n}
       \det(w_i^j)_{\substack{1\le i\le n\\0\le j<n}}^2
                       \prod_{i=1}^n Y(z_i)\frac{dz_i}{z_i}.
\]
In column \(j=al+r,\ 0\le r<l\), replace \(w^j\) by \(w^r P(w)^a\). These monic changes preserve the determinant. Each entry now has modulus \(O(q^a)\), with the implied constant independent of j. Since \(\sum_{j<n}\lfloor j/l\rfloor=n^2/(2l)+O(n)\), the determinant bound by permutations gives (6).

Conversely, by (3) and (5), if \(H_n\ne0\) then
\[
                            |H_n|\ge\exp(-o(n^2)).                \tag{7}
\]
In the determinant expansion take \(U=\min_\pi\sum_{i<n}u_{i+\pi(i)}\) over permutations. All the sums equal \(b\alpha n(n-1)+o(n^2)\) uniformly. Factor \(3^{U/b-\alpha n(n-1)}=\exp(o(n^2))\) out of the determinant. What remains is an algebraic integer in \(\mathbb Q(3^{1/b})\), a signed sum of \(n!\) nonnegative powers of \(3^{1/b}\) with exponents \(o(n^2)\). All conjugates are at most \(\exp(o(n^2))\) in absolute value. A nonzero norm has modulus at least one, proving (7).

Thus \(H_n=0\) eventually. To see the resulting recurrence, let l be the last index with \(H_l\ne0\). Solve \(y_{i+l}=\sum_{j<l}v_j y_{i+j}\) for \(0\le i<l\). If the first failure is at \(i=K\ge l\), apply these column subtractions to columns K down to l in \(H_{K+1}\). The upper right rectangle becomes zero and the lower right square has zero entries before its antidiagonal and the nonzero residual along the antidiagonal. This contradicts the choice of l.

The recurrence generates the next ratio from the previous \(l-1\) ratios, by dividing through by the last value. Those ratios range over a finite set, so they are eventually periodic. Over a ratio period the multiplier is positive and must be one by (3). The period of the positive tail extends across all of y. In fact the difference across that period has the same gap and vanishes on a positive tail. Its nonnegative-index series is a polynomial, which by the exterior formula above must continue to a function vanishing at infinity. Hence it is zero and so is the negative-index series.

## 4. The period is bounded in terms of the gap

For a periodic y of the type (5), \(\alpha\) is rational by \(y_0=y_p\) at a period p. The entries therefore lie in \(K=\mathbb Q(3^{1/N})\) for some positive integer N, possibly very large. Each nonzero Fourier coefficient of order D on this period gives a root of unity of order D at which Y has a pole. For example, expanding a mode \(c\omega^j\) gives \(c/(1-\omega z)\). The pole set is invariant under the automorphisms fixing K of the compositum with \(\mathbb Q(\zeta_D)\), separately for each D, by evaluating the numerator of the period sum.

Uniformity uses the fact that the intersection
\[
                   K\cap\mathbb Q(\zeta_D)\subseteq\mathbb Q(\sqrt3).
\]
Indeed the intersection is real and Galois over the rationals since the cyclotomic field is abelian. Hence all conjugates of each of its elements are real. Write such an element as \(\sum_{j<N}a_j3^{j/N}\) with rational \(a_j\). All N substitutions \(3^{1/N}\mapsto\zeta_N^k 3^{1/N}\) are embeddings by Eisenstein at three. Reality of all the resulting Fourier sums implies \(a_j3^{j/N}=a_{N-j}3^{(N-j)/N}\) for \(1\le j<N\). For \(2j\ne N\) this forces both coefficients to vanish, proving the intersection claim.

In particular an automorphism \(\zeta_D\mapsto\zeta_D^k\) with \(k\) prime to D and \(k\equiv1\bmod12\) fixes the intersection, since \(\sqrt3=\zeta_{12}+\zeta_{12}^{-1}\). It extends to the compositum fixing K. To see the last fact, the image of the restriction of the compositum's Galois group over K to the cyclotomic field has the intersection as fixed field, and we can apply Galois correspondence.

If \(\zeta_D^m\) is a primitive pole, this includes all primitive poles with numerators \(l\equiv m\bmod\gcd(D,12)\), by the Chinese remainder theorem. For large D some such pole lies in I. In fact choose a unit class modulo 12 lifting that congruence and an interval of numerators inside I of length \(\gg_I D\). Excluding the primes \(p\mid D\), \(p>3\), by inclusion-exclusion leaves a count at least
\[
             c_I D\prod_{\substack{p\mid D\\ p>3}}(1-1/p)
                           -O(2^{\omega(D)})>0
\]
for large D. The product is \(D^{-o(1)}\) by splitting off any fixed finite set of small primes and \(2^{\omega(D)}=D^{o(1)}\) by \(\omega(D)!\le D\). Since Y continues through I, all Fourier orders are thus bounded by a constant \(D_0(I)\). Take \(P=\operatorname{lcm}(1,\ldots,\lceil D_0(I)\rceil)\). **Every profile in §3 has period P**, independently of \(\alpha,b\) and its bounds on sizes and ratios.

## 5. Choosing translates and isolating the gap

Return to the one-sided series in §1. Use P from §4 and set
\[
            E=\{n\ge0:a_{n+P}-a_n\ne b\alpha P\}.
\]
This set must be finite. Suppose otherwise. On stretches outside E the numbers \(d_n/g_n\) repeat after P, and successive ratios of these numbers are bounded above and away from zero. Since \(g_n\) is bounded above and away from zero, the following comparison holds with a fixed \(C_1\). For any reference index \(N\in E\) and any \(l\ge0\), the nearest index j in E **between l and N**, starting at l and allowing either endpoint, satisfies
\[
                              d_l\le C_1 d_j .                    \tag{8}
\]
Indeed step through the stretch in jumps of P and absorb at most P adjacent ratios. One need not use a P-step **starting** at j.

There are arbitrarily large \(N\in E\) with \(\ln d_N=o(N)\) along a sequence. Otherwise \(d_j\le e^{-c j}\) on all large indices in E. Comparing any l to the next such index by (8) would contradict the limsup in §1.

For each N in this sequence let m maximize \(d_j\exp(-(j-N)^2/N)\) over \(j\in E\). The maximum exists by subexponential upper growth, and (8) bounds the same expression at every nonnegative index by \(C_1\) times this maximum, since moving toward N increases the Gaussian weight. We have
\[
             m=N+o(N),\quad \ln d_m=o(N),\quad
             \lambda_N=2(m-N)/N=o(1).
\]
Indeed the Gaussian loss at \(|m-N|\ge\varepsilon N\) defeats any \(o(m)\) positive logarithmic growth there, compared with the candidate N. In particular
\[
             \frac{d_{m+k}}{d_m}\le C_1
                     \exp(\lambda_N k+k^2/N),\qquad k\ge-m.        \tag{9}
\]
After passing to a subsequence, each integer \(a_{m+k}-a_m\) is fixed for every fixed k, by bounded first differences and a diagonal choice. Thus \(d_{m+k}/d_m\to y_k\) with y as in (5), \(y_0=1\) and \(0<y_k\le C_1\). Since \(m\in E\), we have \(y_P\ne1\).

We now show y has a gap on I. Consider the functions
\[
        G_N(\theta)=\sum_{k\ge-m}\frac{d_{m+k}}{d_m}
                    e^{-\lambda_N k-2k^2/N}e^{ik\theta}.
\]
By (9) their Fourier coefficients are uniformly bounded, and the functions converge as distributions to the Fourier series of y. We prove exponential decay of \(G_N\) uniformly on I.

Cauchy's formula on a contour \(\Gamma\) in the domain of D gives
\[
 G_N(\theta)=\frac1{2\pi i\,d_m}\int_\Gamma D(z)z^{-m}
       \sum_{k\in\mathbb Z}e^{-\lambda_N k-2k^2/N}
                     e^{ik\theta} z^{-k}\,\frac{dz}{z}.
\]
Terms with \(m+k<0\) integrate to zero. Write \(z=e^{u+i\phi}\). The absolute value of the inner sum is at most
\[
       C_2\sqrt N\,
       \exp\!\left(\frac N8\left((\lambda_N+u)^2-
                  \operatorname{dist}(\theta-\phi,2\pi\mathbb Z)^2\right)\right).
\]
This is Gaussian Poisson summation, obtained also by periodizing the Fourier transform of \(e^{-2x^2/N-(\lambda_N+u)x}\). The nearest translate bounds the sum of the absolute values up to a constant because the others decay as Gaussians.

Use the outer radius \(e^\eta\) on an arc strictly containing the closure of I and still inside the continuation arc. Use inner radius \(e^{-\eta}\) elsewhere, with two radial joins. For fixed sufficiently small \(\eta>0\) this gives an admissible contour. On its outer arc, \(e^{-mu}\) and the displayed bound together have negative exponential rate since \(-\eta+\eta^2/8<0\). Everywhere else the angular distance is bounded below by a fixed positive constant, so after choosing \(\eta\) sufficiently small the combined rate is again negative uniformly. The prefactor \(1/d_m\) has zero exponential rate and D stays bounded on the contour. This proves the decay.

Consequently y has the asserted gap. Sections 2–4 force \(y_P=y_0\), the desired contradiction. Thus E is finite. Subtracting the equalities at n and \(n+1\) outside E gives eventual P-periodicity of the first differences, proving §1.

## 6. Application to a single path

On an escape the states are pairwise distinct. As in the shell count of [Joint §3](JOINT.md), \(\sum_t1/x_t<\infty\). The proof there uses only distinctness of the states and injectivity of any fixed iterate on the given path, both valid on a simple infinite orbit. Hence
\[
                 x_t=2^{-t}3^{q_t}Z_t,\qquad
       Z_t=x_0\prod_{j<t,\;u_j=1}(1+c/(3x_j))\ \longrightarrow\ Z>0
\]
with finite Z. Formula (1) follows. For \(r=l/b\) apply §1 to \(a_t=l q_t,\ C=2^{-r},\ g_t=Z_t^r\). Continuation across an arc would make the parity word eventually periodic. Equal infinite parity words force equality of the corresponding integer states by divisibility of their difference by \(2^k\) for every k. This contradicts escape and proves the dichotomy.

More generally, sampling at \(t=an+j\) for fixed integers \(a>0,j\ge0\), continuation on an escape would force the successive a-step **counts** \(q_{a(n+1)+j}-q_{an+j}\) to be eventually periodic. In particular if \(q_t/t\) fails to converge or has irrational limit, every such sampled series has a natural boundary. This last condition includes any subexponential escape by the formula for \(x_t\).

The same arithmetic proof, with \(g_n=1\), gives a natural boundary for \(\sum_{n\ge0}2^n3^{-q_n}z^n\) for every binary word of cumulative counts \(q_n\) which is not eventually periodic. Thus the obstruction does not come from assuming a special distribution of orbit words. Every periodic example of [Triple](TRIPLE.md) lies instead on the rational side, as it must.
