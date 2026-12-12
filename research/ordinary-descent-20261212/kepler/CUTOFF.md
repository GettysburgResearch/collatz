# The finite-depth upper tail has a Gaussian transition

**Status.** Proposed written result. We use [COLLISION](COLLISION.md)
and [TRANSVERSE](TRANSVERSE.md), with their dependencies. The limiting
tail constant and the scalar renewal identity come from
[Weaver, paper 146, §8](https://rstation.ai/problems/collatz/papers/146).
The claim below concerns the full moving finite-depth tail.

Use the notation there. In particular \(m\) is probability Haar
measure on \(\mathbb Z_3\), \(W_n=K^n1\), W is the limiting density,
\(D=\int C\,dm\) is the limiting collision increment and
\(\sigma_2\) is the address law with independent gap probabilities
\(3/4^g\). Put
\[
 \mu=\log3-\tfrac43\log2,\qquad
 s=\tfrac23\log2,\qquad \kappa=D/(2\mu).
\]
Write \(\Phi\) for the standard normal distribution function.

For every continuous f, as both n and x tend to infinity with
no restriction on their relative rates,
\[
  e^{2x}\int_{W_n>e^x} f\,dm
    =\kappa\,\Phi\!\left(\frac{\mu n-x}{s\sqrt n}\right)
                         \int f\,d\sigma_2+o_f(1).             \tag{1}
\]
The error is additive on the displayed scale. In particular (1) is
not a relative estimate in the region far above the transition.
The fixed-depth trit of a high-density point has the tilted law in the
limit whenever the normal factor stays bounded away from zero.

## 1. A summable defect estimate

Define
\[
 F_n(x)=e^{2x}m\{W_n>e^x\},\qquad
 \nu=\sum_{g\ge1}3\,4^{-g}\delta_{\log L_g},\qquad
 G_n=F_{n+1}-\nu*F_n.
\]
The mean and standard deviation of \(\nu\) are \(\mu,s\).
Define F and G by replacing all the finite densities by W.
We have
\[
       \int G=D/2,\qquad \|G_n-G\|_1\ll_A(n+1)^{-A}
                                                \quad(A>0).   \tag{2}
\]

For verification, at each y write \(u_g=b_g(W_n)(y)\), let
\(u=\sum u_g\) and put
\[
         J(t)=1_{u>t}-\sum_g1_{u_g>t}.
\]
Then \(G_n(x)=e^{2x}\int J(e^x)\,dm\) by the Haar change of
variables. Direct integration, splitting at the largest term, gives
\[
   \int_0^\infty t J(t)\,dt=C_n(y)/2,\qquad
   \int_0^\infty t |J(t)|\,dt\le C_n(y).
\]
The same holds at the limit, as in paper 146 (23). Hence G is
integrable with the stated integral. Above \(x=\log T\), the
\(L^1\) mass of \(G_n\) is bounded by
\(\int_{W_{n+1}>T} C_n\,dm\), uniformly a negative power of T
by TRANSVERSE (1) and unit mass of \(W_{n+1}\), and likewise at
the limit. Up to \(x=\log T\), the integrated absolute difference
is bounded by
\[
 T\bigl(\|W_{n+1}-W\|_1+\sum_g\|b_g(W_n)-b_g(W)\|_1\bigr)
                      \le 2T\|W_n-W\|_1 .
\]
This follows by integrating each indicator difference for
\(0<t\le T\). Choose T a sufficiently large power of \(n+1\)
and apply Tao's fine-scale estimate. This proves (2).

## 2. The truncated renewal sum

For any continuous real h satisfying
\(\sum_{k\in\mathbb Z}\sup_{[k,k+1]} |h|<\infty\),
\[
  \sum_{j=0}^{n-1}(\nu^{*j}*h)(x)
       =\frac{\int h}{\mu}
              \Phi\!\left(\frac{\mu n-x}{s\sqrt n}\right)+o(1)
                                           \quad(x,n\to\infty). \tag{3}
\]
We include a proof because the fixed-length law has a lattice, while
the length-summed law uses irrational rotations.

Write \(a=\log3, b=\log2\). The j-th sum has form \(ja-bD_j\)
for a sum \(D_j\) of j independent geometric variables of success
probability \(3/4\). The unit-span lattice local central limit theorem
gives a uniform local error \(o(j^{-1/2})\) in the Gaussian
approximation to the mass at an integer. Its maximal mass is
\(O(j^{-1/2})\). We use also
\[
 \Pr(D_j=d)\ll j^{-1/2}
          \exp\big(-c\min(v^2/j,|v|)\big),\qquad v=d-4j/3.
\]
Indeed, splitting the letters into two nearly equal halves, one
centered half deviates by at least \(|v|/2\). Apply its Chernoff
bound and the maximal mass bound on the other half, with a separate
geometric estimate for \(j=1\).

Take h compactly supported first, and write \(q=x/\mu\). The
contribution of \(|j-q|>M\sqrt q\) tends uniformly to zero as
\(M\to\infty\) after \(x\to\infty\). In \([q/2,2q]\) the preceding
bound sums a Gaussian tail up to fixed constants, and outside that
range gives exponentially small tails. In the central range the
j-th term equals
\[
 \frac{b}{s\sqrt{2\pi q}}\exp\!\left(-\frac{\mu^2(j-q)^2}{2s^2q}\right)
               \sum_{d\in\mathbb Z}h(x-ja+bd)+o_M(q^{-1/2}).
\]
The periodized function in this expression is continuous with period b
and mean \(b^{-1}\int h\). Its average along successive j converges to
that mean uniformly in the starting phase, since \(a/b\) is irrational.
More explicitly, approximate uniformly by a trigonometric polynomial.
Each nonconstant mode has bounded partial sums, so summation by parts
against the displayed Gaussian weights gives \(o(1)\), uniformly
also in the cutoff \(j<n\). The approximation error costs at most
a constant times the uniform error. The remaining Riemann sum gives
(3) with \(\sqrt q\) in place of \(\sqrt n\). The two normal factors
differ by \(o(1)\), as follows directly if \(n/q\to1\) and by
saturation on either side otherwise, using subsequences.

The full renewal mass of every unit interval is uniformly bounded.
After first entrance, the expected number of later visits is at most
\(\sum_{j\ge1}\Pr(|ja-bD_j|\le1)<\infty\) by positive drift and
Chernoff. Thus uniform truncation in the sum of unit-interval suprema
extends the result to the stated h.

## 3. Smoothing and the trit mark

Fix a continuous nonnegative compactly supported function k on the
line with integral one. Iteration of the exact definition gives
\[
   k*F_n=\nu^{*n}*k*F_0+
              \sum_{j=0}^{n-1}\nu^{*j}*k*G_{n-1-j}.
\]
The first term is uniformly \(O(n^{-1/2})\), since
\(F_0(x)=e^{2x}1_{x<0}\) is integrable and
\(\|\nu^{*n}*k\|_\infty\ll_k n^{-1/2}\) by the lattice maximal
mass bound. Replacing each G term by G costs \(o(1)\) uniformly.
Indeed for fixed \(l=n-1-j\), \(\|\nu^{*j}*k\|_\infty\to0\);
the sum over l is dominated by (2) times \(\|k\|_\infty\).
Apply (3) to \(h=k*G\), which has summable unit-interval suprema
by compact support of k and integrability of G. This gives the
smoothed form of (1) at \(f=1\). To remove smoothing take k supported
on \([0,\epsilon]\), then on \([-\epsilon,0]\).
Monotonicity of \(m\{W_n>e^x\}\) bounds \(F_n(x)\) above by
\(e^{2\epsilon}\) times the first smoothed value and below by
\(e^{-2\epsilon}\) times the second. Let \(\epsilon\downarrow0\).

Now let A be a cylinder of fixed depth l. Here \(F_w\) denotes
the affine word map, as distinct from the tail function \(F_n\). For \(n\ge l\) write
\[
       W_n=\sum_{|w|=l} L_w 1_{A_w} W_{n-l}(F_w^{-1}y).
\]
The interaction between different words, defined by the square of
the sum minus the sum of squares, is bounded in \(L^{1+\delta}\)
uniformly in n. Indeed, grouping ordered pairs at the length of their
longest common prefix gives
\[
        \sum_{j=0}^{l-1}\ \sum_{|v|=j}
              L_v^2 1_{A_v} C_{n-j-1}(F_v^{-1}y).
\]
Use TRANSVERSE (1), the triangle inequality and the finite sum
\(\sum_{|v|=j}L_v^2=3^j\). The same J calculation as in §1 shows
that the smoothed tail restricted to A differs from
\[
       \sum_{w:\, |w|=l,\ A_w=A}
               \pi_2(w)(k*F_{n-l})(x-\log L_w)
\]
by \(o(1)\) as \(x\to\infty\), uniformly in \(n\ge l\).
For clarity the error is at most \(\|k\|_\infty\) times the integral
of the interaction over \(W_n>\exp(x-R)\), where
\(\operatorname{supp} k\subset[-R,R]\). This tends to zero by
Hölder and unit mass of \(W_n\).
For fixed w the shifts in the normal factor are negligible.
The \(F_j\) are uniformly bounded by paper 146 §7, so dominated
convergence gives the factor \(\sigma_2(A)\). Remove smoothing as
above, then approximate f by cylinder functions. This proves (1).
