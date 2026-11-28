# A uniform floor on cyclic atoms and a finite test for both failure types

Let \(U(x)=(3x+1)/2^{e(x)}\), \(e(x)=v_2(3x+1)\), on positive odd
integers. Let \(W_m(y)=3^m\mathbb P(\beta_m=y\bmod 3^m)\) be the physical
geometric Syracuse atom, and put \(u_m(y)=W_m(y)/y\), with \(W_0=1\).
The ordinary inverse formula and the absolute floor
\(W_m(v)\ge\alpha>0\) for every odd ternary unit and every \(m\ge0\)
are the published inputs used in [the grade-profile theorem](GRADE_ENTRANCE_PROFILE.md).
The floor follows by adding the fixed-total lower estimates across a
central interval of order \(\sqrt m\) consecutive totals, and decreasing
\(\alpha\) to include the finitely many early depths. Write
\(c(x)=3x/(3x+1)\) and \(a=5\alpha/21\).
[Weaver 176/v1, (5)](https://rstation.ai/problems/collatz/papers/176/v1) ·
[Paper 200/v1, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1).

For every odd \(x\), depth \(m\ge0\), and \(r\ge1\),
\[
 u_{m+r}(U^r x)\ \ge\ f_r(x)u_m(x)+a(1-f_r(x)),\qquad
 f_r(x)=\prod_{i=0}^{r-1}c(U^i x).                                  \tag{1}
\]
Indeed \(y=Ux\) has the positive odd parents
\(s_j=4^jx+(4^j-1)/3\), \(j\ge0\), with exponents \(e(x)+2j\).
The physical weight of \(x\), divided by \(y\), is exactly
\(c(x)/x\). The later parents that are units have total unnormalized
geometric weight at least \((3/2^{e(x)})5/63\), since
\(s_j=x+j\bmod3\) and, whichever residue is dropped,
\[
 \sum_{j\ge1,\;3\nmid s_j}4^{-j}\ge (4^{-2}+4^{-3})/(1-4^{-3})=5/63.
\]
Each such parent has \(W_m(s_j)\ge\alpha\). Dividing by \(y\) gives
\((5\alpha/63)3/(3x+1)=a(1-c(x))\). Dropping every other nonnegative
term in the physical recursion proves (1) for \(r=1\). Iteration gives
all \(r\).

If \(y\) belongs to a positive odd cycle with maximum \(V\), start
(1) at the cycle phase \(m\) steps before \(y\) and at depth zero.
Then
\[
       u_m(y)\ge a\left[1-\left(\frac{3V}{3V+1}\right)^m\right],
       \qquad L(y)/y\ge a,\quad L(y)=\lim_m W_m(y).                  \tag{2}
\]
The constant in the limiting bound is independent of both the period
and the height. The same argument on an eventually periodic orbit gives
(1), while (2) applies to the actual cyclic phases.
[Weaver 176/v1, finite-target scalar convergence](https://rstation.ai/problems/collatz/papers/176/v1).

Define the finite rational maximum
\[
 C_m=\max\bigl(\{0\}\cup\{u_m(y):1\le y\le2^m,\ y\text{ odd},
                     \ U^i y\ne1\ (0\le i\le m)\}\bigr).
\]
Finite computation of the quotient atom is given in the grade-profile
note. If every positive integer reaches 1, then \(C_m\to0\). If any
positive orbit escapes, \(\liminf_m C_m\ge D_C>0\) for each escaping
component's canonical row mass \(D_C\). If a nontrivial positive cycle
exists, \(\liminf_m C_m\ge a\).

For the first assertion every admissible \(y\) is nonperiodic. Equations
(8)–(9) of the [grade-profile note](GRADE_ENTRANCE_PROFILE.md) imply
\(u_m(y)\ll d(y)\) uniformly in \(m\). Off the forward orbits from
\([1,R]\), the upper landing bound gives \(d(y)\ll_A(\log R)^{-A}\).
Under the stated assumption those finitely many origins have finitely many
forward states, each hitting 1 after a finite time. For all sufficiently
large \(m\) every one fails the test. Now let \(R\to\infty\).
[Weaver 12, Theorem 11](https://rstation.ai/problems/collatz/papers/12).

For escape fix an ordinary origin \(n\) in that component, write
\(y_k=U^kn\), and take \(k=\lfloor m/2\rfloor\). Then
\(y_k\le(n+1)(3/2)^k\le2^m\) eventually. The uniform moving row theorem
and \(\xi(y_k)/y_k\to1\) give \(u_m(y_k)-P^C_{k-m}\to0\), while
\(P^C_{k-m}\to D_C\). For a cycle different from the fixed point 1,
any one phase eventually falls in the capped range for every \(m\),
its forward orbit always passes the test, and (2) applies. An upper
estimate proving \(C_m\to0\) is still missing.

## Physical normalization of the escape alternative

Set \(D=\log(4/3)\) and let \(\langle\cdot\rangle\) be odd-relative
logarithmic mean. The fixed-grade canonical measure satisfies
\[
 \frac{L(y)}{\xi(y)}=\frac D2\langle f_\infty(v)\mathbf1_{v\to y}\rangle,
 \qquad D_C=\frac D2\langle f_\infty\mathbf1_C\rangle,
 \qquad \sum_{C\ {\rm escaping}}D_C=\frac D2\langle f_\infty\rangle .
\]
Here \(y\) is any odd member of an escaping component, and
\(f_\infty(v)=v/\xi(v)\) there. To see the first identity take the
stopping-location formula in Weaver 176, Theorem 2. On the event of
visiting \(y\), that visit has a unique index \(t\), with probability
\(f_t(v)/(3y+1)\) of stopping exactly there. Multiplying the resulting
formula for \(L(y)/y\) by \(f_\infty(y)\) gives the identity. On a fixed
forward ray \(y_k\), every start in \(C\) whose orbit meets \([1,R]\)
eventually reaches \(y_k\) for all large \(k\), uniformly over the
finitely many possible meeting states in that interval. The complementary
sources have logarithmic mass tending to zero with \(R\), by the minimum
law. The canonical mass at \(y_k\) tends to \(D_C\). This proves the
second identity. The last one is the countable component normalization
in Weaver 176, §§1–2.
[Weaver 176/v1](https://rstation.ai/problems/collatz/papers/176/v1).
