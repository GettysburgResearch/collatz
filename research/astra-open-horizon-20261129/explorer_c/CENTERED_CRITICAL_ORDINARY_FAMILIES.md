# The ordinary families carrying infinite centered scale

Keep a genuine escaping component \(C\) and suppose a [raw critical thermal limit](CRITICAL_THERMAL_DIAGONAL.md), at a fixed \(p>1\), gives positive mass to the signed integer \(-1\). Then \(s_*(p)=p\), the raw critical mass there has \(d=1\), every fixed bounded-defect sublevel has \(X^{o(1)}\) positive sources up to \(X\), and infinitely many distinct sources satisfy \(d(n)\to1\). Write
\[
 m=n+1,\quad D(n)=d(n)-1>0,\quad
 \widetilde L(n)=\log[H(n)/(n+1)],\quad
 \gamma=\limsup_{\substack{n\in C,\ n\to\infty\\d(n)\le2}}
             \frac{-\log D(n)}{\log n}.
\]
The centered Mellin abscissa \(\widetilde s_*(p)\) is defined with \(m^{-p}\widetilde L^{-s}\). The following statements refer to actual positive sources and full-component normalizations. [Earlier centered transport and fixed-temperature change of scale](GIBBS_REAL_STRESS_AND_SIGN.md)

## An exact abscissa from the physical additive error

One has
\[
       0\le\gamma\le\log_2(3/2),\qquad
       \boxed{\ \widetilde s_*(p)=p/(1+\gamma)\ }.                     \tag{1}
\]
In fact for \(h=v_2(n+1)\), the first \(h\) shortcut steps are odd. At their even endpoint \(y=(3/2)^h(n+1)-1\) one has
\[
       D(n)=(2/3)^h(d(y)-1)\ge(2/3)^h,                                \tag{2}
\]
because \(d(y)\ge2\), including \(h=0\). Since \(h\le\log_2(n+1)\), this bounds \(\gamma\). On \(d\le2\), the centered sum is comparable at fixed \(s>0\) to \(\sum n^{s-p}D(n)^{-s}\). Its summands vanish with a power of \(n\) when \(s(1+\gamma)<p\), uniformly outside finitely many starts. Their sum then converges by the subpolynomial counting bound. When \(s(1+\gamma)>p\), an infinite subsequence has summands growing as a positive power. On \(d\ge2\), the ratio \(L/\widetilde L\) is bounded absolutely: \(\widetilde L=\log(1+(d-1)/(n+1))\) and \(L=\log(1+d/n)\), with \(d/n\) bounded in the component. This part thus converges at every \(s<p\). These facts give (1), including \(\gamma=0\).

The centered abscissa admits the arithmetic description, at each fixed \(s>0\),
\[
 \sum_{n\in C} (n+1)^{-p}\widetilde L(n)^{-s}
   \ \asymp_{p,s,C}\
 \sum_{x\in C} x^{-p}L(x)^{-s}(3/2)^{p v_3(2x+1)}.                    \tag{3}
\]
Every centered ladder \(m=2^{t-j}3^j u\), \(0\le j\le t,\ (u,6)=1\), belongs entirely to \(C\) in the \(n=m-1\) variable if any member belongs to it. On the ladder \(\widetilde L\) is constant. The top odd \(m'=3^t u\) corresponds to the even source \(2x=m'-1\), with \(x\in C\). The raw source zero is absent, and the degenerate \(m'=1\) is never used. Conversely every \(x\in C\) yields one such top. At the top \(\widetilde L=\log[H(x)/(x+1/2)]\asymp L(x)\) by \(d(x)\ge1\). The sum of \(m^{-p}\) is comparable to \((2x+1)^{-p}(3/2)^{pt}\) by the geometric sum. This proves (3). The arithmetic weight on the right detects a ternary neighborhood of the nonintegral rational \(-1/2\).

## Concentration, binary depth and the exact ternary distribution

If \(\gamma>0\), take any critical Patterson weight for the centered abscissa. As \(s\uparrow\widetilde s_*\), its full centered source probability concentrates on
\[
 D(n)\to0,\qquad -\frac{\log D(n)}{\log n}\to\gamma,\qquad
 \frac{v_2(n+1)}{\log_2 n}
       \ \ge\ \frac{\gamma}{\log_2(3/2)}-o_{\mathbb P}(1).             \tag{4}
\]
Indeed \(\widetilde s_*<p\), so the part \(d\ge2\) has a finite moment at a strictly larger exponent, and absorbs any slowly varying factor at the smaller one. For \(d\le2\) with \(-\log D/\log n\le\gamma-\epsilon\), the inequality \(\widetilde s_*(1+\gamma-\epsilon)<p\) gives the same strict room in the subpolynomial counting proof. Its contribution stays bounded as the full normalization diverges. The opposite inequality follows from the definition of \(\gamma\), and (2) gives the last comparison. In particular a power drop in (1) forces genuine rising segments occupying a positive fraction of the full source bit length.

If \(\gamma=0\), use the same slowly varying weight \(h\) and sequence \(s\uparrow p\) that produced the raw \(-1\) mass. The centered normalization with \(h(1/\widetilde L)\) divided by the raw one with \(h(1/L)\) tends to infinity. The pointwise ratio is
\[
 \left(\frac n{n+1}\right)^p
 \left(\frac L{\widetilde L}\right)^s
 \frac{h(1/\widetilde L)}{h(1/L)}.
\]
The last factor is at least one. The middle one becomes arbitrarily large on \(d\le1+\epsilon\), \(n\to\infty\), as \(\epsilon\downarrow0\); the critical raw laws give these neighborhoods mass bounded below. On each \(d\ge1+\epsilon\) the ratio is uniformly bounded, including the last factor by the uniform log-slope bound on \(h\). Consequently the centered probability again concentrates on \(D(n)\to0\). Its exponent \(-\log D/\log n\) tends to zero by the definition of \(\gamma\).

In both cases the true centered temperature mixture can equivalently use \(h(q)q^{s-1}\widetilde Z(q)\,dq\), by the same gamma comparison proved for the raw variables. It has independent limiting \(q\widetilde L\sim\operatorname{Gamma}(\widetilde s_*,1)\), and \(q/(n+1)\to\infty\) in probability. Formula (2) forces \(v_2(n+1)\to\infty\) in probability. The preceding full ladder or the [exact centered valuation identity](GIBBS_REAL_STRESS_AND_SIGN.md) gives at every fixed \(k\ge0\)
\[
    \lim\Pr\{v_3(n+1)\ge k\}=(2/3)^{pk},\qquad
    \lim\Pr\{v_3(n+1)=k\}=[1-(2/3)^p](2/3)^{pk}.                    \tag{5}
\]
Indeed the centered loss and either slow factor stay fixed under the first \(k\) rises, and the weight ratio is exactly \((2/3)^{pk}\). Thus the infinite centered scale is carried by actual positive starts approaching \(-1\) at the binary place and having the explicit tight geometric ternary valuations in (5). Their forward endpoints in (2) have \(v_3(y+1)=h+v_3(n+1)\); in the power-drop case those endpoints acquire a number of matched ternary digits proportional to the logarithm of their physical heights.

## A Diophantine restriction when the exponent drops

Fix one height \(\alpha=H(n_0)\) in \(C\). Each \(H(n)=\alpha U_n\) with \(U_n=2^{u_n}3^{v_n}\) rational; uniqueness of the exponents follows from prime factorization. If \(\alpha\) is algebraic, then on every infinite sequence with \(D(n)\le n^{-\rho}\) for fixed \(\rho>0\),
\[
          \frac{|u_n|+|v_n|}{\log n}\longrightarrow\infty .            \tag{6}
\]
To prove this, a bounded subsequence of the ratio would give multiplicative Weil height \(\mathcal H(U_n)\le n^C\) for some \(C\). Then \(0<\|\alpha U_n\|=D(n)<\mathcal H(U_n)^{-\rho/(2C)}\) eventually, because the nearest integer is \(n+1\). The Main Theorem of Corvaja and Zannier with their integer \(q=1\) and group \(\langle2,3\rangle\) implies that all but finitely many \(\alpha U_n\) are pseudo-Pisot. For nonrational \(\alpha\), every distinct conjugate of \(\alpha\) is nonzero and its multiple by \(U_n\to+\infty\) has growing magnitude, which excludes pseudo-Pisot. For rational \(\alpha\) the trace condition would make \(\alpha U_n\) an integer, excluded by \(0<D(n)<1\). This proves (6). The source is external written Diophantine approximation, used with its full multiplicative height, which can greatly exceed the real size \(U_n\). [Corvaja–Zannier, 2004, Main Theorem and definition on p. 2 of the preprint](https://arxiv.org/pdf/math/0403522)

No algebraicity of a true escaping height, bound on its signed clock exponents, or positive value of \(\gamma\) is known here. These alternatives do not exclude the underlying component. All limiting and Diophantine deductions in this note are written proofs.
