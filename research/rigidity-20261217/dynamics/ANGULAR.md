# A fixed arc and a quantitative obstruction on escapes

**PROPOSED written theorem.** Consider the ordinary positive shortcut \(T_1\) and
\[
 G(z)=\sum_{n\ge0} x_n z^n,\qquad
 I_*=\{e^{2\pi i t}:|t-1/4|\le1/2000\}.
\]
The arc has length \(0.36^\circ\) and is centered at i. For each start the following three statements are equivalent.

1. The trajectory reaches one.
2. The series converges in the open unit disk and
   \[
          \liminf_{\rho\uparrow1}\int_{e^{i\theta}\in I_*}
                             |G(\rho e^{i\theta})|\,d\theta <\infty.
                                                                    \tag{1}
   \]
3. G continues holomorphically from zero along every closed radial segment from zero to \(I_*\), endpoints included.

The cycle part uses the full-power tests of [Triple](TRIPLE.md) and a short exact integer check. The escape part uses [Radii](RADII.md) and a quantitative strengthening below. In particular one cannot evade the test by having unbounded heights of subexponential growth with cancellations on that arc. We have no independent proof that all starts pass (1).

## 1. Quantitative sector mass on a single escape

Here c may be any fixed positive odd integer. On an escape fix nonzero rational r and any real s, and let \(R_r\) be the convergence radius of the r-th height power series as in Radii. Set
\[
        a_n=(1+n)^s R_r^n x_n^r,\quad F(z)=\sum_{n\ge0}a_nz^n,
        \qquad M(\rho)=\max_n a_n\rho^n\quad(0<\rho<1).
\]
For **every** nonempty open arc I, if \(a_n\) is unbounded then
\[
              \boxed{\qquad
                \int_{e^{i\theta}\in I}|F(\rho e^{i\theta})|\,d\theta
                          \gg_I M(\rho)\quad(\rho\uparrow1).
                     \qquad}                                      \tag{2}
\]
The constant may depend on the orbit and r,s. In particular the integral tends to infinity. More generally if \(a_n\) does not tend to zero, the unit circle is a strong natural boundary for F in the sense of [Progression](PROGRESSION.md). When \(r=1,s=0\) on a subexponential escape, \(R_r=1\) and the unbounded case always applies.

For the proof write \(a_n=(n+1)^s g_n 3^{r q_n-\alpha n}\) with \(g_n\to g>0\), \(\alpha=\limsup r q_n/n\), as in Radii §6. Fix a smaller open subarc of I and take P for that subarc from Radii §4. Set
\[
                 E=\{n\ge0:r(q_{n+P}-q_n)\ne\alpha P\}.
\]
It is infinite by nonperiodicity of the parities. At any large n let m be the last index of E up to and including n. We have
\[
                   n+1\ll m+1,\qquad a_n\ll a_m .                 \tag{3}
\]
Indeed, subtract the equal counts on successive P-windows starting at \(m+1,\ldots,n\). If \(n>m\), the two paths starting at \(m+1\) and \(m+1+P\) have the same next \(n-m-1\) parities. Their starting difference is nonzero and divisible by \(2^{n-m-1}\). Also \(x_t\le (3/2)^t(x_0+c)\), so \(n-m\le (m+1+P)\log_2(3/2)+O(1)\). This proves the first bound. The powers \(3^{r q_j-\alpha j}\) repeat in jumps of P from indices in \((m,n]\) and have bounded adjacent ratios, giving the second bound including the polynomial weight by the first.

Suppose (2) fails on a sequence \(\rho\uparrow1\) with integral \(o(M(\rho))\). Pick m in E for which \(a_m\rho^m\gg M(\rho)\), possible by (3) since \(M(\rho)\to\infty\). Necessarily \(m\to\infty\). Divide \(e^{-im\theta}F(\rho e^{i\theta})\) by \(a_m\rho^m\). Its two-sided Fourier coefficients are bounded uniformly. On a subsequence they converge pointwise to
\[
               y_k=3^{r u_k-\alpha k},\quad
               u_k=\lim(q_{m+k}-q_m)\in\mathbb Z .
\]
This uses fixed k, the quotient of the polynomial weights tending to one, and a diagonal choice of the count differences. In particular \(y_0=1,\ y_P\ne1\). The normalized integral tends to zero on I, so the distributional limit has a gap there. But Radii §§2–4 force \(y_P=1\), a contradiction.

If \(a_n\) is bounded with positive limsup, use (3) to choose \(m\to\infty\) in E with \(a_m\) tending to a positive number. The same coefficient limit after normalization is a constant multiple of a two-sided right limit of \(a_n\). Were the radial integrals uniformly bounded on I, [Breuer and Simon, Theorem 1.4](https://web.ma.utexas.edu/mp_arc/c/10/10-29.pdf) would make every such right limit reflectionless there, meaning that the nonnegative series and the negative of the negative-index series are analytic continuations of one another across I. This gives the same distributional gap by taking radial limits from the two sides on compact subarcs. The preceding contradiction proves the strong-boundary claim.

## 2. Every nontrivial positive cycle has a pole strictly inside the short arc

Return to \(c=1\). A cycle of least period M gives a rational series whose poles are the reciprocals of the characters occurring in its Fourier expansion, read as roots of unity. A finite initial segment before the cycle does not alter this pole set. Since the heights are rational, one mode of order D implies all primitive D-th roots are poles. Suppose there is no pole in the interior of \(I_*\).

Every \(D>4000\) has a primitive numerator within 2 of \(D/4\), hence a primitive root strictly inside the specified arc. For \(D=4000\) take numerator 1001. For odd D use \((D\pm1)/4\) choosing the integral one. For \(D\equiv2\bmod4\) choose the odd member of \((D\pm2)/4\). For \(D=4l\) take \(l+1\) if l is even and \(l+2\) otherwise. The indicated numerators are coprime to D. For \(D<4000\) it suffices to test the five integers centered at \(\lfloor D/4\rfloor\), since a qualifying numerator is at distance strictly below \(D/2000<2\) from \(D/4\). This leaves 1,249 possible orders.

Use the [pair bound](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/CYCLE.md) and Triple (1) as follows.

1. List the full powers in the factorizations of the remaining orders. Every full power in M must occur on that list by primitivity. Form all choices of at most one power per prime for which **each pair** occurs as full powers of the same remaining order. This leaves 35,911 candidate values of M, including one.
2. For each candidate, whenever a triple of its chosen powers never occurs jointly as full powers in that list of orders, mark all three primes. Their product divides H, the number of odd departures. Taking the union of the marked primes gives a product B dividing both H and M.
3. There are only 1,632 distinct values of \(q=M/B\), all at most 65,520. Write \(k=H/B\). If s is now the cycle minimum, the cycle product gives
   \[
      0<q\ln2-k\ln3\le k/(3s),\quad
      s\le\frac{k\,2^q}{3(2^q-3^k)}
   \]
   by \(\ln t\ge1-1/t\) for \(t\ge1\). Use the largest k with \(3^k<2^q\) to bound the right side. The maximum integral upper bound is 137,313.

All integer checks, including descent for every start from 2 to 137,313, are in [check_arc.py](check_arc.py). The longest first drop takes 135 shortcut steps. A cycle satisfying those restrictions must therefore reach one. This proves the pole claim.

## 3. Equivalence

The cycle \(1,2\) has poles only at \(1,-1\), giving assertions 2 and 3 of the introduction after any finite initial path. On any other cycle, a pole in the stated arc from §2 is simple with nonzero residue. It causes logarithmic divergence of the integral, even at an endpoint, and obstructs assertion 3.

On an escape, if G has radius less than one then assertion 2 fails immediately and the natural boundary of Radii excludes assertion 3. If its radius is one, (2) with \(r=1,s=0\) excludes (1), and Radii again excludes assertion 3. These exhaust the possibilities for positive integer paths.
