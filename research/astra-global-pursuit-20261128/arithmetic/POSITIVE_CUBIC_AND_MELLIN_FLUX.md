# Pointwise positive parity flux and logarithmic resonances of an ordinary escape

Use the positive summable adjoint law and notation in [the parity-flux theorem](POSITIVE_WIENER_PARITY_FLUX.md). The two new conclusions are a signed lower bound at each real radial parameter and a restriction on the nonzero log-periodic frequencies of every individual escaping positive orbit.

## The positive cube at every scale

First normalize a stationary ordinary law by its total mass one. Its Laplace deficits are
\[
 U(s)=\sum_n w_n(1-e^{-sn}),\qquad V(s)=\sum_n(-1)^{n+1}w_n(1-e^{-sn}).
\]
The exact recurrence in the preceding theorem gives
\[
 V(s)=\frac{e^{-s}}3V(3s)+\frac13\sum_n w_n(1-e^{-sn})^3
       +(1-e^{-s})\left(\frac12-\frac13U(3s)\right).                 \tag{1}
\]
Indeed the unsigned combination \(U(s)-U(2s)+U(3s)/3\) is the displayed cube term by the binomial identity. Both forcing terms are nonnegative for every \(s>0\). Iteration uses the coefficient \(3^{-j}\exp[-(3^j-1)s/2]\) at scale \(3^js\). The final bounded remainder tends to zero, so in particular \(V(s)>0\) everywhere.

If \(\sum n^\epsilon w_n<\infty\) for some \(0<\epsilon\le1\), then, with an absolute \(c>0\),
\[
 V(s)\ \ge\ \frac{s\log(1/s)}{2\log3}+cU(s)-O_w(s),
                         \qquad 0<s<1/3.                             \tag{2}
\]
For the last term of (1), sum up to \(3^j s\le1\). Each scaled contribution is \(s/2+O_w(s(3^j s)^\epsilon)\), since \(U(3h)\ll_w h^\epsilon\). The error sums to \(O_w(s)\). For a single frequency \(n\) with \(sn<1\), choose \(j\) with \(1\le3^jsn<3\). Its iterated cube is at least \(e^{-3/2}(1-e^{-1})^3sn/9\). For \(sn\ge1\), use the initial cube to obtain at least \((1-e^{-1})^2(1-e^{-sn})/3\). Taking the smaller constant proves the claim. Without any fractional moment the same argument gives a forcing term \((1/(2\log3)+o_w(1))s\log(1/s)\) by Cesàro summation, retaining \(cU(s)\).

For one unnormalized forward orbit \(x_t=T^t x_0\), use \(w_{x_t}=1/H_t\), where \(H_t\) is its homogeneous escape amplitude. Its recurrence replaces the last term in (1) by
\[
  (1-e^{-s})\bigl(2O/3-U(3s)/3\bigr)
                         +w_{x_0}(1-e^{-2s x_0}),                   \tag{3}
\]
with \(O=\sum_{n\ {\rm odd}}w_n\). This too is nonnegative: the adjoint mass identity is \(O=3(M+w_{x_0})/4\) for total forward mass \(M\), and \(U(3s)\le M\). It is \(2s+O_w(s^{1+\epsilon})\) at zero by the exact initial-source identity in the preceding theorem. The omitted large scales are positive. Thus (2) holds with \(2/\log 3\) as the logarithmic coefficient for every such forward ray. The signed lower bound is pointwise in \(s\) in both cases.

There is also a coefficient-space identity. Write \(U[f]=\sum w_n f(n)\), \(V[f]=\sum(-1)^{n+1}w_n f(n)\), \(L(n)=3n+1\). For any bounded \(f\),
\[
 V[f]=\tfrac13V[f\circ L]+U[f(n)-f(2n)+f(3n+1)/3]+w_* f(2x_0),    \tag{4}
\]
where \(w_*=0\) for a stationary law and \(w_*=w_{x_0}\) for the forward ray. This follows by the adjoint identity tested at \(f(2n)\). If \(f\) on the nonnegative reals is nonnegative, increasing, bounded and has all translated forward third differences nonnegative, then \(V[f]\ge0\) even on the forward ray. In the iterated forcing, put \(a=3^j\), \(b=(a-1)/2\). Three times the unsigned integrand is
\[
 \Delta_{an}^3 f(b)+f(b)+f(b+3an+a)-f(b+3an)\ge0 .
\]
The additional initial source is also nonnegative. For example this tests the ordinary physical cutoff \(f_R(x)=R^2-(R-x)_+^2\) for every \(R>0\). Its second derivative increases from \(-2\) to zero at \(R\), giving the required third differences.

## The centered Mellin numerator

Now fix a **single forward escaping ray** with its unnormalized weights and \(w_*=1/H_0\). Put \(v_n=n+1/2\), and set
\[
 M(z)=\sum_n w_n v_n^z,\qquad S(z)=\sum_n(-1)^{n+1}w_n v_n^z .
\]
These are absolutely convergent for \(\Re z<\epsilon\), for an absolute positive fractional moment \(\epsilon\). Testing (4) at \(v_n^z\) gives
\[
 (1-3^{z-1})S(z)-(1+3^{z-1}-2^z)M(z)=B(z),                        \tag{5}
\]
\[
 B(z)=\sum_n w_n\big[(2n+1)^z-(2n+1/2)^z\big]
                              +w_*(2x_0+1/2)^z.                     \tag{6}
\]
The two coefficients in (5) follow because \(v_{3n+1}=3v_n\) and \(v_{2n}=2v_n-1/2\). The differences in (6) are integrals of \(z u^{z-1}\) over intervals of length one half. Consequently \(B\) extends holomorphically to \(\Re z<1+\epsilon\); no separate continuation of \(S\) or \(M\) to that line is asserted.

Let \(D=\log3\), \(\tau_k=2\pi k/D\), and use unnormalized Lebesgue measure \(d\theta\) on \(\mathbb R/D\mathbb Z\). At every integer \(k\),
\[
 \frac{B(1+i\tau_k)}{1+i\tau_k}=\int e^{i\tau_k\theta}p(\theta)\,d\theta,   \tag{7}
\]
where \(p\,d\theta\) is the pushforward under \(u\mapsto\log u\bmod D\) of the positive ordinary measure
\[
 w_*{\bf1}_{(0,2x_0+1/2)}(u)\,du
      +\sum_{t\ge0}H_t^{-1}{\bf1}_{(2x_t+1/2,2x_t+1)}(u)\,du.      \tag{8}
\]
This finite measure has mass exactly two. In fact, write \(a_t=2x_t+1/2\), \(b_t=2x_t+1\), and \(h_t=a_t/H_t\). Both native steps satisfy \(a_{t+1}=r_t b_t\), \(H_{t+1}=r_t H_t\), so \(h_{t+1}=b_t/H_t=h_t+1/(2H_t)\), increasing to two. The initial interval in (8) has mass \(h_0\), and the others have masses \(h_{t+1}-h_t\). In normalized coordinates they partition \((0,2)\). In particular \(B(1)=2\), including the initial source.

The density \(p\) belongs to \(L^1\), and its natural nonnegative interval-sum representative is **infinite on a dense countable intersection of open sets**. Its essential supremum is infinite on every nonempty open interval. To see this, on the interior of the logarithmic image of \((a_t,b_t)\) its own contribution is at least \(a_t/H_t=h_t\to2\) by the Jacobian \(du=u\,d\theta\). Its left endpoint \(\log a_t\) equals \(\log H_0-t\log2+\log h_t\bmod D\). The irrational rotation by \(-\log 2\) has dense tails on this circle, and \(\log h_t\to\log2\). The pulse interiors after every date therefore form an open dense union. Intersect these unions over the integer dates and apply Baire's theorem; each point of the intersection belongs to infinitely many pulses of height tending to two. Within any prescribed open interval, finitely many such pulse interiors have a nonempty open common subinterval for any desired number of terms. This gives the assertion about essential supremum. The average density is \(2/\log3\). Almost everywhere its value is finite by (8).

In particular the Fourier coefficients in (7) are not absolutely summable. Absolute summability would give a bounded continuous representative of the same finite measure by Fourier uniqueness. Hence infinitely many nonzero ternary resonances have nonzero numerator in (5). The meromorphic function \(B(z)/(1-3^{z-1})\) has a simple pole at each of these nonzero resonances and at one. This describes a combination of the two transforms; it does not assign poles to either transform separately.

There is a quantitative uniform statement when the initial date advances down the same ordinary ray. For the numerator \(B_t\) from that date, its initial term has modulus \(h_t\) on \(\Re z=1\); the remaining integrals have absolute sum at most \(|z|(2-h_t)\). Therefore
\[
 |B_t(1+i\tau_k)|\ \ge\ h_t-|1+i\tau_k|(2-h_t).                    \tag{9}
\]
Every sufficiently late date forces nonvanishing at all \(|k|\le c/(2-h_t)\), with an absolute sufficiently small positive \(c\). These simultaneous frequencies grow without bound. Translation and centering use the actual positive \(+1\) and the ordinary initial atom throughout.

The large local densities concern leading ternary digits of the ordinary integers \(4x_t+1\): after multiplying the pulse endpoints by two, each is a ternary significand cylinder \((4x_t+1,4x_t+2)\) scaled by an integral power of three. Dense visits persist on arbitrarily fine nested cylinders, compatible with their finite total logarithmic length. No independent local upper on these pulses, or genuine continuation of both ordinary Dirichlet transforms through all the required resonances, is available here. Additional cycles remain outside the escape adjoint law.

The [exact finite control](check_cubic_mellin_flux.py) retains both endpoints of 256 native paths, testing 1,536 centered moments, 768 cutoff identities, 666 rational cubes and the pulse partition. It runs with standard and optimized Python.
