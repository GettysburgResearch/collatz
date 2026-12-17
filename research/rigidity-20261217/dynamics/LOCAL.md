# Local Fourier regularity measures the speed of one escape

**PROPOSED written theorem.** On any single positive escape of the shortcut \(T_c\) with c positive and odd, fix \(a\ge1,j\ge0\) integers and r a positive rational. Set
\[
       d_n=x_{an+j}^{-r},\qquad D(z)=\sum_{n\ge0}d_nz^n .
\]
View the boundary series on the unit circle as a distribution, which is possible because the coefficients are bounded. It is continuous when \(r\ge1\), by [Radii §6](RADII.md).

* Suppose \(0<\beta<1\). On **any nonempty open arc** the boundary series is locally Gevrey of order \(1/\beta\) if and only if
  \[
                        \liminf_{n\to\infty}
                  \frac{\ln x_{an+j}}{n^\beta}>0 .                \tag{1}
  \]
  In that case it has this regularity on the entire circle. With holomorphic continuation across the arc, the same equivalence holds for \(\beta=1\).
* It is smooth on any open arc if and only if the sampled heights grow faster than every fixed power of n.
* More precisely, for a smooth function \(\psi\) on the circle that equals one on an open arc, any real s and \(0<p<\infty\),
  \[
    \boxed{\quad \sum_{n\in\mathbb Z}(1+|n|)^s
                      |\widehat{\psi D}(n)|^p<\infty
       \ \Longleftrightarrow\
           \sum_{n\ge0}(1+n)^s x_{an+j}^{-rp}<\infty .\quad}        \tag{2}
  \]
  One may localize inside any prescribed arc by choosing a smooth cutoff supported there. In particular the local Sobolev threshold is the same on every arc.

This gives quantitative obstructions even when the series converges absolutely on its circle of convergence. The equivalences do not assert a particular growth rate for an escape. Their proof uses only a single path. The main feature of this normalization is the **irrational** slope \(-ar\log_3 2\), irrespective of whether the parity density exists.

## 1. A local comparison

Extend \(d_n\) by zero at negative integers. Let v be either of
\[
       v(n)=(1+|n|)^B\quad(B>0),\qquad
       v(n)=\exp(A|n|^\beta)\quad(A>0,\ 0<\beta<1).
\]
For a bounded sequence f write
\[
                       M_v f(n)=\sup_{m\in\mathbb Z}
                                      \frac{|f_m|}{v(n-m)}.
\]
The weight is submultiplicative, \(v(i+j)\le v(i)v(j)\). In the first case use a smooth cutoff \(\psi\) equal to one on an open arc. In the second take such a cutoff Gevrey of order \(1/\gamma\), with \(\beta<\gamma<1\). Put \(c_n=\widehat{\psi D}(n)=\sum_j \widehat\psi(n-j)d_j\), using \(\widehat\psi(l)=\int\psi(\theta)e^{-il\theta}d\theta/(2\pi)\).

We prove
\[
                    M_v c(n)\asymp M_v d(n)                       \tag{3}
\]
uniformly in n, with constants allowed to depend on the orbit, cutoff and weight. The upper bound follows from \(\sum_j|\widehat\psi(j)|v(j)<\infty\), as justified below.

Suppose the reverse bound fails. Choose \(N\) with \(M_v c(N)/M_v d(N)\to0\) along a sequence, and for each such N take m realizing the supremum in \(M_v d(N)\). It is attained because d is bounded and v tends to infinity. For every k,
\[
         d_{m+k}/d_m\le v(k),\qquad
         |c_{m+k}|/d_m\le v(k)\,M_v c(N)/M_v d(N).
\]
If m stayed bounded on a subsequence, all c would vanish. This is impossible since a nonzero one-sided bounded sequence cannot have a Fourier distribution vanishing on an arc. Indeed the Cauchy formula of Radii §3 would continue its power series to the identically zero exterior function. Therefore \(m\to\infty\).

Pass to a subsequence where each \(q_{a(m+k)+j}-q_{am+j}\) is fixed for fixed k, using the bounded shortcut counts on fixed intervals. The formula \(x_t=2^{-t}3^{q_t}Z_t\), \(Z_t\to Z>0\), from Radii §6 yields two-sided limits \(y_k=\lim d_{m+k}/d_m\) with
\[
    y_0=1,\qquad 0<y_k\le v(k),\qquad
    y_k=3^{u_k/b-\alpha k},\qquad \alpha=-ar\log_3 2,             \tag{4}
\]
where b is a denominator of r and the \(u_k\) are integers of bounded first differences. The sign in (4) comes from \(d_{m+k}/d_m\) containing \(2^{ark}\). Dominated convergence in the preceding convolution gives
\[
                              \widehat\psi*y=0 .                   \tag{5}
\]
For polynomial v this already gives the gap used in Radii for a distribution of finite order. We include the proof for both weights, since the faster one permits coefficients growing beyond every polynomial.

## 2. Why (4) and (5) force a rational slope

We recall the cutoff estimates explicitly. Write \(G_\gamma\), \(0<\gamma<1\), for the derivative bounds
\[
            \sup |f^{(k)}|\le C H^k(k!)^{1/\gamma}\qquad(k\ge0).
\]
These are the Gevrey bounds of order \(1/\gamma\), required on compact subarcs for a local statement. Such cutoffs with an arbitrary prescribed small transition region exist. Convolve the indicator of a slightly enlarged interval with uniform interval probabilities on \([-b_l,b_l]\), \(b_l=c_0 l^{-1/\gamma}\), \(l\ge1\), taking \(c_0>0\) small. The infinite convolution is the law of the sum of independent bounded variables with summable bounds. To bound the k-th derivative differentiate the first k probabilities once each as measures, at cost \(\prod_{l\le k}1/b_l\) in total variation, keeping further interval convolutions for continuity. This gives the displayed estimates. Products preserve the bounds by Leibniz's rule. Integration by parts k times, choosing \(k\) proportional to \(|n|^\gamma\) with a small constant, gives Fourier decay \(C_1 e^{-c_1|n|^\gamma}\).

For polynomial v we may replace \(\psi\) in (5) by any such cutoff supported inside the arc where it is one, and take any \(0<\beta<\gamma<1\) in the rest of this argument. This replacement uses associativity of absolutely convergent convolution on the bounded-by-v sequences. In both cases we can now write
\[
        |y_k|\le C e^{A|k|^\beta},\qquad
        \widehat\psi*y=0,\qquad \psi\in G_\gamma,\quad\gamma>\beta .
\]
The functional \(T(f)=\sum_k y_k\widehat f(-k)\) is well defined on \(G_\gamma\). By (5) it vanishes on functions in that class supported inside the region where \(\psi=1\), since there \(f=\psi f\).

Cut the circle strictly inside that region and take coordinates \(\theta=C_*+t,\ -\pi<t<\pi\). Choose a \(G_\gamma\) cutoff \(\chi(t)\) supported in \([-B_0,B_0]\), \(B_0<\pi\), with \(1-\chi\) supported in the region where \(\psi=1\). Use some room for further small changes of the cutoff. As in Radii §2 define an interpolating entire function
\[
     f(z)=T\big(\chi(t)e^{-izt}\big)
           =\sum_{k\in\mathbb Z} y_k e^{ik C_*}\widehat\chi(z-k),
\]
where \(\widehat\chi\) is the integral in the variable t with complex frequency, normalized by \(2\pi\). By the same integration by parts as above,
\[
       |\widehat\chi(w)|\le C_2 e^{B_0|\operatorname{Im} w|-c_2|w|^\gamma}.
\]
Thus the series converges locally uniformly and
\[
             |f(z)|\le C_3 e^{B_0|\operatorname{Im}z|+
                                        A|\operatorname{Re}z|^\beta}.
\]
We have \(|f(n)|=y_n\). Also f is unchanged by small smoothings of \(\chi\) as used in Radii §2, because the cutoff difference multiplied by \(e^{-izt}\) is still in \(G_\gamma\) and supported in the vanishing region, away from the cut.

The logarithmic integral (4) of Radii holds here too. In its proof use the bounded analytic function in the upper half-plane
\[
                  e^{iB_0 z-C_4(1-iz)^\beta} f(z)
\]
with \(C_4\) sufficiently large, since the principal power has real part at least \(\cos(\beta\pi/2)|1-iz|^\beta\). On the line the multiplying factor has modulus at most one.

The ratio bounds in (4) again preclude exponential dips of the samples. To spell out the only change in Radii §2, replacing \(\chi\) by its convolution with m equal interval probabilities of radius \(b_0/m\) multiplies each real-frequency transform value \(\widehat\chi(x-k)\) by a factor of absolute value at most
\[
                \min(1,m/(b_0|x-k|))^m .
\]
If \(y_n\le e^{-\delta|n|}\) then all \(y_k\) within \(\varepsilon |n|\) are at most \(e^{-\delta|n|/2}\) for small fixed \(\varepsilon>0\). Use \(m=\lfloor b_0\varepsilon|n|/8\rfloor\) on \(|x-n|\le\varepsilon|n|/2\). In the terms outside the sample interval the extra factor is at most \(4^{-m}\), and the sum without that factor is at most \(C_3 e^{A|x|^\beta}\). The interpolant would be exponentially small on each such interval, contradicting the finite logarithmic integral if there were infinitely many. Hence \(\ln y_k=o(|k|)\).

Finally \(Y(z)=\sum_{k\ge0} y_k z^k\) continues through an arc at the cut. Pair T with \(\chi(t)/(1-ze^{-i\theta})\) for z near the cut on the unit circle, or anywhere inside. On compact subsets of this domain the analytic denominator on the cutoff support gives uniform \(G_\gamma\) estimates by the ordinary Cauchy derivative bounds and Leibniz's rule. The pairing thus converges locally uniformly and is holomorphic there. Inside the disk one can remove \(\chi\) in the pairing, giving Y.

The Hankel proof in Radii §3 now applies word for word from its analytic estimate (6) through periodicity of the positive tail. Those steps require only continuation on an arc, \(\ln y_k=o(k)\) at positive infinity, positivity and the arithmetic ratio description (4). A period P of that tail gives \(\alpha=(u_{k+P}-u_k)/(bP)\in\mathbb Q\), contradicting the irrationality of \(-ar\log_3 2\). This proves (3).

## 3. Consequences

For (2) choose \(B\) so large that \(Bp>|s|+1\). For either of our sequences h one has
\[
 \sum_n(1+|n|)^s|h_n|^p
 \ \le\ \sum_n(1+|n|)^s M_v h(n)^p
 \ \ll\ \sum_n(1+|n|)^s |h_n|^p.
\]
Indeed bound the p-th power of the supremum by the sum of the p-th powers, then use \((1+|n|)^s\le(1+|m|)^s(1+|n-m|)^{|s|}\). This gives (2) by (3). Smoothness is equivalent to decay of Fourier coefficients faster than every power, proving the second assertion as well.

For \(0<\beta<1\), if the boundary function is \(G_\beta\) on an arc, take \(\psi\) supported there in the smaller class \(G_\gamma\). Then \(\psi D\in G_\beta\) gives \(|c_n|\le C e^{-A|n|^\beta}\) for some \(A>0\). By submultiplicativity \(M_v c(n)\le C/v(n)\) for the corresponding exponential weight. Equation (3) gives \(d_n\ll 1/v(n)\), which is (1). Conversely this coefficient decay gives the global \(G_\beta\) bound by differentiating termwise and maximizing \(x^k e^{-A x^\beta/2}\), using the remaining exponential factor for summation.

If \(\beta=1\), condition (1) is exactly radius greater than one. Otherwise the radius is one. The block counts of [Progression](PROGRESSION.md) cannot then be eventually periodic, since the formula for \(x_t\) would require their rational mean to be \(a\log_3 2\). So the unit circle is a natural boundary by that note's first assertion.

No lower growth rate beyond (1) is deduced without the corresponding local regularity. In particular, absolute convergence of the reciprocal series alone is consistent with the obstructions here.
