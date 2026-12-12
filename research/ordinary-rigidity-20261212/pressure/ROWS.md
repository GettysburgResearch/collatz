# The two edges and the interior of the critical clock range

**Proposed written theorem.** In [CLOCK](CLOCK.md) a common prefix
of fair colliding words has tilted gap law Q, of mean \(a=4/3\)
and variance \(v=4/9\). After they split, two fair clocks have
mean 2 and variance 2 each. Set \(\Delta=2-a=2/3\) and write
\(\phi_b(x)=(2\pi b)^{-1/2}e^{-x^2/(2b)}\) for the centered normal
density of variance b. For integer clock totals s,t put
\[
 A_n(s,t)=3^n\Pr_P(Z_n=Z'_n,S_n=s,S'_n=t),\qquad
 c=(s+t)/2,\quad d=t-s.
\]
Use the same \(\mathcal D\) as in CLOCK. The following limits hold
along all sequences satisfying their displayed hypotheses, with
all real parameters fixed.

* **Lower edge.** If \((c-an)/\sqrt n\to x\) and \(d/n^{1/4}\to y\),
  \[
     n^{1/4} A_n(s,t)\longrightarrow
         \mathcal D \int_0^\infty \phi_v(x-\Delta r)\phi_{4r}(y)\,dr. \tag{1}
  \]
* **Interior.** If \(c/n\to a+\Delta\lambda\) with \(0<\lambda<1\)
  and \(d/\sqrt n\to y\),
  \[
     \sqrt n A_n(s,t)\longrightarrow
                  (\mathcal D/\Delta)\phi_{4\lambda}(y).             \tag{2}
  \]
* **Upper edge.** If \((c-2n)/\sqrt n\to x\) and \(d/\sqrt n\to y\),
  \[
     \sqrt n A_n(s,t)\longrightarrow
        (\mathcal D/\Delta)\phi_4(y)\int_x^\infty\phi_1(u)\,du .      \tag{3}
  \]

## 1. A triangular array of clocks

Let \(\eta_m\) be the sum law of m iid Q gaps, and write
\(\eta_m^{\rm diag}\) for its pushforward by \(s\mapsto(s,s)\).
Peeling as in CLOCK gives
\[
 A_n=\eta_n^{\rm diag}+
       \sum_{k=1}^n \eta_{n-k}^{\rm diag}*\Gamma_k .
\]
Insert CLOCK (5) and rearrange the finite outer sums. Define
\[
 R_N=\sum_{l=0}^N\eta_{N-l}^{\rm diag}*(\pi_l\otimes\pi_l).
\]
The result is the particularly simple identity
\[
               A_n=\eta_n^{\rm diag}+\sum_{j=1}^n E_j*R_{n-j}.       \tag{4}
\]
The signed shifts have all polynomial moments by CLOCK (4).
The summand of \(R_N\) at l will be denoted by \(R_{N,l}\).

We need a uniform estimate for \(1\le l\le N\), with
\(V=v(N-l)+l\) and \(m=aN+\Delta l\),
\[
 \left|R_{N,l}(s,t)-\phi_V(c-m)\phi_{4l}(d)\right|
                    \ll \frac1{\sqrt N\, l}.                        \tag{5}
\]
Here is a Fourier proof including the lattice normalization.
On the square \([-\pi,\pi]^2\) use dual variables u,w to s,t,
then change to \(z=u+w,\ h=(w-u)/2\) with absolute Jacobian one.
Writing q,p for the characteristic functions of Q and P,
the integrand before the inverse phase is
\(q(z)^{N-l}p(u)^l p(w)^l\). For each law the absolute value
is bounded by \(\exp(-c_1\operatorname{dist}(\cdot,2\pi\mathbb Z)^2)\)
for an absolute \(c_1>0\), by the geometric formula. When
\(|z|\le\pi\) the product is bounded by
\(\exp(-c_2(Nz^2+l h^2))\). For \(\pi<|z|\le2\pi\), the p
factors supply \(e^{-c_3 l}\), and integrating the q bound gives
\(O(e^{-c_3 l}/\sqrt{1+N-l})\), within (5) whether or not
\(l>N/2\). The part of \(|z|\le\pi\) outside a small fixed box
in z,h has a similar bound by Gaussian integration. In that box
subtract the mean phase \(imz\). The log characteristic function is
\[
          -Vz^2/2-2l h^2+O(N|z|^3+l|h|^3).
\]
The difference of exponentials is bounded by that cubic error
times a Gaussian envelope, by integrating along their joining
segment in the exponent plane. Integrating gives
\(O((Nl)^{-1/2}(N^{-1/2}+l^{-1/2}))\), sufficient for (5).
The omitted Gaussian tails satisfy the same bound. No factor
of two occurs from the half-integral mean coordinate.

The l zero term is at most \(C/\sqrt N\) by the geometric
one-dimensional Fourier bound. Moreover, for a sufficiently
large absolute K, all terms with
\[
                 |c-m|>K\sqrt{N\log(N+1)}                            \tag{6}
\]
contribute \(O(N^{-3})\) in total, for both the actual and the
approximating kernels, including l zero for the actual law.
This follows by a Chernoff estimate for the centered mean with
log moment generating function \(O(Nr^2)\) for small real r
uniformly in l. Increase K to absorb the N terms.

## 2. Passing to limits

At the lower edge the sum of all errors of (5), including the
omitted l zero term, is \(O(\log(N+1)/\sqrt N)\). In the
Gaussian terms change variable to \(r=l/\sqrt N\), of mesh
\(1/\sqrt N\). After multiplying by \(N^{1/4}\), the integrand
is bounded by \(C r^{-1/2}\exp(-c_4(r-C')_+^2)\) for bounded
lower-edge mean parameters. Its sum over \(r<\delta\) costs
\(O(\sqrt\delta)\). Away from zero the rescaled Gaussian terms
converge locally uniformly to the integrand in (1). This proves
(1) for \(R_N\) with the factor \(\mathcal D\) omitted.

In the interior and at the upper edge the l satisfying
(6) can be dropped, and those retained are comparable to N.
In other words we retain exactly the central window
\(|c-m|\le K\sqrt{N\log(N+1)}\). Then the sum of the errors
in (5) is \(O(\sqrt{\log(N+1)}/N)\), and l zero is negligible.
In the interior use \(r=(l-(c-aN)/\Delta)/\sqrt N\).
The first Gaussian after rescaling has limiting variance
\(v(1-\lambda)+\lambda\) and argument \(-\Delta r\), integrating
to \(1/\Delta\). The other gives \(\phi_{4\lambda}(y)\).
At the upper edge take \(r=(N-l)/\sqrt N\ge0\). The first
Gaussian tends after scaling to \(\phi_1(x+\Delta r)\)
and the second to \(\phi_4(y)\). In each case a constant times
an integrable Gaussian with a bounded shift dominates the
rescaled sums. This proves (2)–(3) for \(R_N\) without
\(\mathcal D\).

In (4) drop all \(j+s'+t'>n^{1/8}\) in \(E_j(s',t')\).
Even the bound \(R_N\le N+1\) and CLOCK (4) give an error
smaller than any fixed negative power. All remaining shifts
preserve the corresponding limiting parameters, uniformly, by
the sequential forms just proved. The identical-word term
contributes \(O(1/\sqrt n)\) at the lower edge and is exponentially
small in the other two ranges. Summing the signed masses gives
\(\mathcal D\), proving the assertions.

## 3. What a typical total sees

Both Q and P conditioned on total s give the uniform law on
positive compositions of s into n parts. Its expected class size
is exactly
\[
         \mathbb E_Q(K_n\mid S_n=s)=A_n(s,s)/\eta_n(s).
\]
Thus at \((s-an)/\sqrt n\to x\),
\[
 n^{-1/4}\mathbb E_Q(K_n\mid S_n=s)\ \longrightarrow\
 \frac{\mathcal D}{\phi_v(x)}
             \int_0^\infty\frac{\phi_v(x-\Delta r)}{\sqrt{8\pi r}}\,dr .
\]
Here \(\sqrt n\,\eta_n(s)\to\phi_v(x)\) by the elementary
one-dimensional geometric local limit. In particular the order
on any fixed central Q window is \(n^{1/4}\), although the mean
without conditioning is of order \(\sqrt n\). In the interior,
(2) at y zero instead gives an exponentially large conditional
mean, since \(\eta_n(s)\) is exponentially small.

At the other edge the squared Haar norm of the P density
**conditioned on the total** is \(A_n(s,s)/\pi_n(s)^2\).
For \((s-2n)/\sqrt n\to x\), dividing that squared norm by
\(\sqrt n\) gives
\[
       \frac{\mathcal D\,\phi_4(0)}{\Delta\,\phi_2(x)^2}
                            \int_x^\infty\phi_1(u)\,du.
\]
These are averages over all ternary cells or all words in the
specified row. They do not bound a prescribed integer class.

