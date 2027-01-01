# Every failure forces a natural boundary on one quartic graph

**Explore · PROPOSED, source-qualified.** This uses the actual lattice-sum machinery in the new OpenAI preprints. It gives a sufficient continuation test. Whether the graph continues through even one boundary point is **OPEN**.

Use $T(2u)=u$ and $T(2u+1)=3u+2$ on positive inputs. Let $M(x)$ be the smallest positive start whose orbit intersects that of $x$. Put
$$
 r_x=2(M(x)-1)+\mathbf1_{x\text{ escapes}} .
$$
Escape means never repeating, hence tending to infinity. Thus $r_x=0$ exactly on success.

On the inputs below, a single smooth quartic hypersurface $S$ over $\mathbb Z$, isomorphic to affine space, has the following property. Count all positive integer points, each once, by largest coordinate $H$. For fixed integers $D,b$, $b\ge2$,
$$
 Z(s)=\sum_{P\in S(\mathbb Z)_{>0}}H(P)^{-D-s}-\zeta(s-b)
$$
continues meromorphically from the right to $\Re s>0$. Its only poles there are simple, given by
$$
 s=1/(4x)+ij/x,\qquad x\ge1,\quad |j|\le x^2,\quad r_x>0,
 \qquad \operatorname{Res}_s Z=(x^2+1-|j|)r_x .
$$
If any start fails, all its doubles $2^k x$ fail. Their poles accumulate at every point on $\Re s=0$. Meromorphic continuation across **any one point** of this line would therefore prove Collatz.

**Construction.** Apply the [single-fold theorem][fold] to the three recursively enumerable relations $y=2^x$, repetition of $x$, and meeting between $x$ and some positive start at most $h$. Truncate each unique complete witness to a box $[0,m]^d$, using the appropriate fixed dimension for each relation. Write $G_m(x)$ for the count for the first relation summed over $1\le y\le m$, $C_m(x)$ for the second and $J_m(x,h)$ for the third. They are bits, eventually exact for each fixed input. Set
$$
 r_{x,m}=2\left(x-1-\sum_{h=1}^{x-1}J_m(x,h)\right)+1-C_m(x).
$$
It lies between zero and $2x$ and eventually equals $r_x$ since meeting is true precisely for $h\ge M(x)$. Use the real coefficients
$$
 c_m=m^{-1}\sum_{x=1}^m G_m(x)r_{x,m}
       \sum_{j=-x^2}^{x^2}(x^2+1-|j|)m^{1/(4x)+ij/x}.
$$
The inner sum is $m^{1/(4x)}|\sum_{j=0}^{x^2}m^{ij/x}|^2$. The bits are bounded sums of polynomial tests. On $G_m(x)=1$ we have $x\le\log_2 m$, so the complex exponent is an input of size $O(\log m)$ and the power is power bounded. Thus the [powers theorem][powers] and [sum rules][rules], including extension by zero, give $c_m\in\Lambda$ in the notation of [Paper XX §2][count]. Its integral quartic graph theorem with accuracy two gives $Z(s)=\sum c_m m^{-s}+E(s)$ with $E$ holomorphic for $\Re s>-1$.

For each fixed $x$ the gate $G_m(x)$ eventually equals one. Its contribution is a finite sum of shifted zeta functions with the displayed coefficients, up to a Dirichlet polynomial. On $\Re s\ge\epsilon>0$, terms with $x>1/(2\epsilon)$ contribute at most $O((1+\log m)^6m^{-1-\epsilon/2})$ in absolute value at height $m$, including the factor $m^{-s}$. This proves the continuation and residues. The real parts distinguish $x$ and the imaginary parts distinguish $j$. The summability argument stops at zero. No bound on how soon the witnesses appear follows from single-foldness. Universal convergence alone has not been shown here to give continuation through the line.

[fold]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Single-fold-Diophantine-representations-September-24-2026/build/main.tex#L57
[count]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex#L551
[rules]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex#L1199
[powers]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex#L2248
