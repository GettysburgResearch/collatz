# A uniform two-date radical budget

**Proposed written theorem.** Assume the rational-point Vojta inequality of [Triples](TRIPLES.md) and rational abc. Use the positive odd trajectory, offsets, and notation of [Private](PRIVATE.md), with binary logs and \(\gamma=\log 3\). Put \(E(P)=\log(P/\operatorname{rad}P)\).

For every \(\epsilon>0\), apart from finitely many positive odd launches X, the following holds on any trajectory of distinct states. For all sufficiently large N depending on X and \(\epsilon\), and every \(1\le i<N\),
\[
             \boxed{ E(C_i C_N)\le(\gamma-1+\epsilon)N . }         \tag{1}
\]
In particular, outside a finite set of launches and on distinct trajectories, at every sufficiently large N the private primes of \(C_N\) against **any two earlier dates** have log weight at least
\[
                             (2-\gamma-\epsilon)N .               \tag{2}
\]
Here a private prime does not divide \(6X\), occurs exactly once in \(C_N\), and divides neither of the earlier offsets. The same conclusion holds against one earlier date or none. On eventually periodic trajectories, Private §2 already gives private weight \(\gg N\) against any fixed number of earlier dates. We make no claim of (1) on such trajectories.

## 1. A bound on two orders

Suppose (1) fails on infinitely many pairs for some fixed launch with distinct states. Work along a subsequence as in Triples §§1–3. If \(i=o(N)\), then \(E(C_i C_N)\le \log C_i+E(C_N)\), where
\[
     \log C_i=o(N),\qquad
     E(C_N)\le \log x_N+o(N)\le(\gamma-1)N+o(N)
\]
by Private §2 and \(A_N\ge N\). Thus we can take \(i\gg N\). The generic plane case is excluded by (4) of Triples. On a curve write
\[
   z_i/X=U(t),\quad z_N/X=V(t),\quad U(0)=V(0)=0,\quad
   H=h(t)=\gamma N/b+o(N)
\]
with rational polynomials of degrees \(a,b\), orders \(m,n\) at zero, and \(a\le b\). Let
\[
  e=a-m,\quad f=b-n,\quad k=\lim v_2(t)/H,\quad r=1-k,\quad
  \alpha=1/\gamma,\quad K=1-\alpha .
\]
By [Coefficients §2](../words/COEFFICIENTS.md), \(k\in[\alpha,1]\), \(km\ge\alpha a\), \(kn\ge\alpha b\). The real parameters approach a nonzero common point \(\tau\) where
\(U(\tau)=V(\tau)=B_X=\xi_X/X>1\), by the elementary convergence argument recalled in [Curve4 §1](../words/CURVE4.md). Denote the multiplicity of this zero of \(V-U\) by s. The estimate just before (6) of Coefficients, divided by \(\gamma\), gives
\[
            kf+rb-K(b-a)\le rs\le r(e+f+1).                       \tag{3}
\]
For the second inequality, \(V-U\ne0\) has at most \(e+f+2\) monomials. At any nonzero point a polynomial with l nonzero terms has multiplicity at most \(l-1\) by applying \((T\,d/dT)^j\) for \(0\le j<l\) and using a Vandermonde determinant.

We claim
\[
                       e+f+r\le Kb.                              \tag{4}
\]
In fact adding \(ke\le(K-r)a\) to the rearranged (3) gives
\[
              (1-2r)(e+f)\le Kb-r(b+a-1).
\]
Since \(1-2r>0\), this yields (4) whenever \(a+(1-2K)b+2r\ge2\), in particular for \(b\ge4\) as \(K<3/8\). For \(b\le2\), \(e=f=0\) by the order bounds. For \(b=3\) the rearranged estimate gives \(e+f\le Kb\) when \(a\ge2\), and (4) already holds by the same criterion. If \(a=1,b=3\) we have \(e=0,f\le1\). In the only remaining case \(f=1\), \(k\ge3\alpha/2\), so \(1+r\le2-3\alpha/2<3K\). This proves (4).

## 2. Two uses of the truncated count

Let L be the degree of the polynomial radical of \((1-U)(1-V)\), and \(D=a+b-L\). Apply (3) of Triples on the parameter line with reduced boundary at zero, infinity and the L roots of this radical. The t-zero contributes at most \(rH+o(N)\) and infinity has no count outside a fixed set of places. All remaining contacts away from those places are primes of \(C_i C_N\). Since \(\log(C_i C_N)=(a+b)H+o(N)\), we obtain
\[
       E(C_i C_N)\le (D+r)H+o(N).
\]
A failing sequence thus requires
\[
         D+r\ge(K+\epsilon/\gamma)b,\qquad
         D\ge e+f+(\epsilon/\gamma)b                              \tag{5}
\]
by (4).

Now vary the launch. Suppose infinitely many distinct plane image curves arose from these failures. Apply [Uniform §2](UNIFORM.md) with both fixed target polynomials equal to \(1-T\), along a sequence of distinct curves. Its proof uses the same rational-point Vojta inequality, now on a product of two lines at auxiliary points \((U(2^s),V(2^s))\). It yields \(D\le e+f+o(b)\), contradicting (5). Thus only finitely many plane curves are possible. Each cuts the diagonal in finitely many points since \(U\ne V\). This gives a finite list of values \(B_X>1\). The argument in Uniform §4 gives only finitely many such launches X. This proves (1). The argument uses no degree bound on the curves, no effective exceptional set, and no square condition.

Finally choose any earlier dates \(i,j\), repeating one if needed. For a prime with terminal order \(h\ge2\), the sum \(E(C_i C_N)+E(C_j C_N)\) counts at least \(2(h-1)\ge h\) copies of its log. If \(h=1\) and it divides an earlier offset the sum counts at least one copy. Thus the private weight is at least
\[
        \log C_N-E(C_i C_N)-E(C_j C_N)-\log(6X).
\]
Using (1) with \(\epsilon/3\) proves (2).
