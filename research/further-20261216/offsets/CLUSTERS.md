# A short interval of dates against a later offset

**Proposed written result.** Assume the rational-point Vojta inequality of [Triples](TRIPLES.md). Work with positive odd trajectories having distinct states. One may vary the launch X if \(\log X=o(N)\). Use binary logs and \(\gamma=\log_2 3\). Take a fixed number \(r\ge2\) of dates
\[
        1\le n=n_1<\cdots<n_r<N,\qquad
        A_{n_r}-A_n=o(N).
\]
Thus also \(n_r-n=o(N)\). Put \(P=C_N\prod_{j=1}^r C_{n_j}\) and \(E(P)=\log(P/\operatorname{rad}P)\).

If \(\log x_n\gg N\), then
\[
 \boxed{ E(P)\le \gamma n+\log x_N+o(N). }                        \tag{1}
\]
In particular the primes occurring exactly once in P have log weight at least
\[
                 (r-2)\gamma n+(2-\gamma)N-o(N).
\]
There is no algebraic genericity hypothesis on these dates.

For \(2\le r\le4\), assuming the terminal pairs are generic in the plane, the simple primes have weight \(\gg N\) even **without** the restriction on \(\log x_n\). Thus (1) and its supplement also apply to a possible five-date obstruction of rank two when the four earlier dates lie in one short interval of the clock.

## 1. Two different poles

Consider
\[
       t=\frac{C_n}{2^{A_n}},\qquad
       y=\frac{2^{A_N}x_N}{3^N},\qquad
       c_j=\frac{C_{n,n_j}}{3^{n_j-n}},\quad c_1=0 .
\]
The \(c_j\) are distinct and have heights \(o(N)\) by the offset bound in Triples §2. We have
\[
       t+c_j=\frac{C_{n_j}}{2^{A_n}3^{n_j-n}},\qquad
       y-X=\frac{C_N}{3^N}.
\]
Both t and y are integral outside two and three. The convergence estimate of [Regular §2](REGULAR.md) gives \(X< y\ll X\) with an absolute constant. Also
\[
 \begin{array}{lll}
  v_2(t)=-A_n,&v_3(t)=0,&\log t=\log x_n+o(N),\\
  v_2(y)=A_N,&v_3(y)=-N,&\log y=o(N).
 \end{array}
\]
Indeed \(t/x_n=1-X/(X+C_n/3^n)\) lies between \(1/(3X+1)\) and 1. Finally
\[
             h(t)=\gamma n+o(N),\qquad h(y)=\gamma N+o(N).
\]

Assume \(\log x_n\gg N\) for now. Write \(\theta=(X,c_1,\ldots,c_r)\) and restrict to a sequence generic in a minimal irreducible locus of \((\theta,t,y)\). Denote the base locus of \(\theta\) by B. **The generic fiber over B has dimension two.**

Here are details of the assertion. Relative dimension zero is excluded by the height bound for a root of an equation over \(\mathbb Q(B)\), since all specialized coefficients have height \(o(N)\). In relative dimension one the argument of [Moving](../states/MOVING.md) applies with \(\{2,3,\infty\}\) included in the omitted places and with \(\mathbb P^1\times\mathbb P^1\) as compactification. The boundary is the reduced union of the poles of t and y. If every geometric component has at least three points in this boundary on its smooth proper model, then its log canonical degree is positive, which is impossible by Moving §§2–3. Over the geometric generic point the components are conjugate by integrality over \(\mathbb Q(B)\), so it suffices to count the boundary over the original generic fiber.

There would be at least three different points:
\[
          (t,y)=(\infty,0),\qquad (\infty,\text{finite nonzero}),
                   \qquad (\text{finite},\infty).               \tag{2}
\]
To see this, take a bihomogeneous defining polynomial over the base for the curve in the two lines. Its coefficients specialize with log heights \(o(N)\), and any nonzero generic coefficient remains nonzero eventually. Write it on the affine chart as \(\sum a_{ij}t^i y^j\), with separate degrees u and v. The coefficient \(a_{u0}\) must vanish by the orders at two, since otherwise that term has strictly largest absolute value there. The leading coefficient polynomial in y has at least two terms in t, since otherwise a unique term would have strictly largest absolute value at three by \(v_3(t)=0\) and \(v_3(y)=-N\). It therefore has a finite nonzero root. At the real place, the polynomial of leading coefficients in t cannot be a monomial in y, since \(\log t\gg N\), \(\log y=o(N)\). It therefore has a finite nonzero root. This proves (2), and each of the three distinct image points lifts to the normalization. The dimension assertion follows.

## 2. A single count for all targets

In relative dimension two work over a smooth projective model of B. On its product with the two lines take the inverse targets
\[
   t=-c_1,\ldots,-c_r,\infty,\qquad y=0,X,\infty ,
\]
and resolve the boundary. Over the generic point of the base the targets are disjoint on each line and the product boundary is already normal crossing. Take the resolution unchanged there. The log canonical line bundle restricts on this generic fiber to \(\mathcal O(r-1,1)\). Its height along the sequence is thus at least
\[
                 (r-1)h(t)+h(y)-o(N).                          \tag{3}
\]
Indeed the difference from the indicated pullback has a rational section nowhere vanishing on the generic fiber. Its poles lie over a proper closed subset of B and can be cleared by pulling back a fixed hypersurface, exactly as in Moving §2. All base heights in this operation are \(o(N)\), by expressing the birational lift on a dense open with fixed forms. A big polarization of height \(O(N)\) comes from the original product.

In the truncated count, primes over the exceptional base set, including nonintegrality of the \(c_j\) and collisions of targets, cost \(o(N)\). Indeed each is a prime of evaluation of one of finitely many fixed nonvanishing rational functions or equations on a suitable base chart. Outside these primes and a fixed omitted set of places the only possible contacts are primes of P and the y-zero. The latter contributes at most \(\log x_N\). Applying the rational-point Vojta inequality gives
\[
      (r-1)\gamma n+\gamma N
                     \le \log\operatorname{rad}P+\log x_N+o(N).
\]
Since \(\log P=r\gamma n+\gamma N+o(N)\), this proves (1). The simple-prime bound uses \(\log P-2E(P)\) and \(\log x_N\le(\gamma-1)N+o(N)\).

## 3. A supplement for up to four earlier dates

Suppose instead that the weight of simple primes is \(o(N)\) and all terminal pairs are generic. Take a subsequence on which \(\log x_n=o(N)\), by the first result. Use the normalized weights of [Torus](../words/TORUS.md) with \(d=3691/10000\), and put \(L=\lim n/N\). The normalized state heights at the earlier dates are zero, and \(K_j=L\) there. The joint excess on each earlier pair is zero by the offset gcd bound and the single-coordinate forest estimate of Triples. More explicitly each earlier excess is at most its state height, and every earlier gcd has weight at most \(L-L=0\).

Let D be the normalized excess of \(C_N\). Except for weight zero, every earlier prime thus occurs once among the earlier labels, and must be absorbed by the terminal offset. In particular the excess on each terminal pair is \(D+L\). By the pair estimate of Torus (2) and \(H_N\le d(1-L)\),
\[
                   D+L\le d(1-L),\qquad 1\le rL+2D .             \tag{4}
\]
The second inequality counts the prime powers in the terminal offset by those occurring earlier and those of exponent at least two.

Put \(M_i=1-2^{A_i}x_i/(3^i X)\) and \(R=(\prod_{j=1}^r M_{n_j})/M_N\). Its nonzero prime orders have weight at most D, by the same counting. But \(v_2(R-1)=A_n\) by strict increase of the clock, so the one-variable toric estimate of Torus §3 gives \(L\le D\). This uses \(h(R)=O(N)\) and holds also when X varies as above. Thus \(L\le d/(2+d)\), and for \(r\le4\),
\[
           1\le rL+2D\le 2d+(2-2d)\frac{d}{2+d}<1,
\]
a contradiction. This proves the supplement.
