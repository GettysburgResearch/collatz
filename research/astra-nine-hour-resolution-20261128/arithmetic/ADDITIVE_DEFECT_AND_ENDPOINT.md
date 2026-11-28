# Additive-defect counts and local mass near the zero-loss endpoint

**PROPOSED written results conditional on an escaping ordinary component \(C\).**
Use the odd map \(U(n)=(3n+1)/2^{v_2(3n+1)}\). For odd \(n\in C\) let
\[
 H(n)=n\prod_{j\ge0}\left(1+\frac1{3U^j n}\right),\qquad
 L(n)=\log(H(n)/n),\qquad d(n)=H(n)-n.
\]
Uniform reciprocal packing on every simple orbit gives convergence of the product. We use the established homogeneous transport of \(H\) and the external bounded-intercept predecessor count in the [physical moment note](HIGH_CORRECTED_HEIGHT_MOMENTS.md). The companion analytic packet independently proves the critical lower bound for the high moments by disjoint tributaries. The conclusions here count sublevels of the additive defect, localize mass in individual intervals of the loss variable, and distinguish fine and coarse meshes. [Freelan Paper200/v1, Input3.3, equation (3.4)](https://rstation.ai/problems/collatz/papers/200/v1) · [Paper207, corrected height](https://rstation.ai/problems/collatz/papers/207)

## The counting obstruction

For every fixed ternary class \(c\bmod 3^k\),
\[
 \lim_{B\to\infty}
 \frac1B\,\#\{n\in C:n\ {\rm odd},\ n=c\bmod3^k,\ d(n)\le B\}
   =+\infty.                                                     \tag{1}
\]
The count is allowed to be infinite at a finite \(B\). In particular any linear upper bound along an unbounded sequence of \(B\) in even one fixed class would rule out this component. The conclusion holds separately in every escaping component. It does not require an a priori bound on the maximum height of a tail or the number of states in a full corrected-height grade.

Fix an odd forward ray \(y_i=U^i(y_0)\), dropping an initial multiple of three if necessary, and write \(d_i=d(y_i)\). A finite quantitative version is
\[
 \#\{n\in C:n\ {\rm odd},\ n=c\bmod3^k,\ d(n)\le B\}
 \ \ge\ \frac{bB}{3^k}
     \sum_{\substack{i\ge0\\d_i\le b'Be^{-A k}}}\frac1{d_i}.    \tag{2}
\]
Here \(b,b',A>0\) are absolute. Each summand can be supplied by distinct sites with ordinary size \(n\le b'' B y_i/d_i\), for an absolute \(b''\). Thus any finite subset of the right hand side also gives a finite ordinary search window, by taking the largest of its cutoffs. An empty sum has value zero.

For a single odd edge of gap \(e\), the equations at \(y'=Uy\) are
\[
 H(y')=\frac3{2^e}H(y),\qquad
 d(y')=\frac{3d(y)-1}{2^e},\qquad
 \frac{d(y')}{H(y')}=\frac{d(y)}{H(y)}
                         \left(1-\frac1{3d(y)}\right).            \tag{3}
\]
One has \(d(y)>1\). Indeed repeated inverse substitution in the second equation, or the forward affine formula, gives
\[
 d(y)=\sum_{j\ge0}\frac{2^{S_j}}{3^{j+1}},\qquad
 S_0=0,\quad S_j=\sum_{u<j}v_2(3U^u y+1).
\]
To verify the identity, \(2^{S_j}U^j y/3^j=y\prod_{u<j}(1+1/(3U^u y))\) tends to \(H(y)\), and its successive differences are the terms of the displayed sum. Since \(S_j\ge j\), its value is at least one. Equality would require all future gaps equal to one, which gives \(2^j\mid y+1\) for all \(j\), impossible at positive \(y\).

As \(i\to\infty\), the remainder of the convergent odd-orbit product tends to one. Thus \(d_i/H(y_i)=1-e^{-L(y_i)}\to0\). Multiplication in (3) and the comparison \(-\log(1-1/(3d_i))\asymp1/d_i\) now give the exact qualitative constraint
\[
                              \sum_{i\ge0}d_i^{-1}=\infty.         \tag{4}
\]
The *ordinary* reciprocals on this very ray are summable. Equation (3) uses the real, reflected affine evolution along the binary decisions of the ordinary source. It does not assert that \(d_i\) is an ordinary integer orbit for a minus map.

Choose \(r_i\in\{1,2\}\) so that
\[
 s_i=4^{r_i}y_i+(4^{r_i}-1)/3
\]
is a ternary unit. The two candidates are \(y_i+1,y_i+2\bmod3\), so this is always possible. They are odd and \(3s_i+1=4^{r_i}(3y_i+1)\), hence \(U(s_i)=y_{i+1}\). Each \(s_i\) lies off the fixed ray. The full predecessor sets of distinct \(s_i\) are disjoint, since the next step lands on the fixed ray, which never visits a sibling. Also
\[
 H(s_i)=4^{r_i}H(y_i),\qquad
 d(s_i)=4^{r_i}d_i-(4^{r_i}-1)/3,\qquad 4y_i\le s_i\le21y_i.    \tag{5}
\]

At any such sibling \(s=s_i\), the bounded-intercept construction in the physical moment note yields a fixed predecessor set \(G_s\). Its members \(x\) have an inverse-path offset \(0\le\beta\le1/32\) at \(s\), with
\[
 x=a^{-1}(s-\beta),\qquad H(x)=a^{-1}H(s).
\]
For every \(X\ge C s e^{A k}\) and \(c\bmod3^k\), there are at least \(b_0X/(3^k s)\) odd \(x\le X\) in \(G_s\) in that class. This is the moving-extra-trit count with its first gap taken a sufficiently large *absolute* constant. The initial inverse target is then large enough for the bounded-real-intercept source floor, uniformly in \(s\). This step imports the cited written fixed-total mixing and count, without a local formal rebuild.

Consequently
\[
 d(x)=x\,\frac{d(s)+\beta}{s-\beta}
       \le C_1 x\,\frac{d_i}{y_i} .                               \tag{6}
\]
Take \(X_i=B y_i/(2C_1d_i)\). The cutoff condition in (2), with \(b'\) small enough, ensures \(X_i\ge C s_i e^{A k}\). Equations (5) and (6) give the required count \(\gg B/(3^k d_i)\) in the physical sublevel. Sum over finite selections of the disjoint sets \(G_{s_i}\) and then exhaust. For fixed \(k\), the sum in (2) tends to infinity by (4). This proves (1).

For a fixed full homogeneous grade, all its sites have one common value of \(H\), so their distinct defects have positive integer spacing. That gives at most \(1+\lfloor B\rfloor\) sites of that grade in (1). Equation (1) requires increasingly many contributing grades. It gives no lower bound for the spacing between different grades. Writing the grades as \(\alpha 2^a3^b\), their translation by the unknown real \(\alpha>0\) also has to be retained.

## Source mass inside individual intervals of loss

Let \(t_i=L(y_i)\) and \(\ell_i=t_i-t_{i+1}=\log(1+1/(3y_i))\). These positive consecutive lengths partition \((0,t_0]\), up to endpoints. There are absolute \(0<u<v<1\) such that every source in \(G_{s_i}\) satisfies
\[
                            t_{i+1}+u\ell_i
            \le L(x)\le t_{i+1}+v\ell_i.                          \tag{7}
\]
Indeed
\[
 L(x)-t_{i+1}=\log(1+1/(3s_i))-\log(1-\beta/s_i).
\]
Its lower bound is at least \(1/(4s_i)\), while its upper bound is at most \(1/(3s_i)+1/(16s_i)\), using \(\beta\le1/32\). Now \(4y_i\le s_i\le21y_i\), \(1/(4y_i)\le\ell_i\le1/(3y_i)\). For example \(u=1/30\) and \(v=1/2\) work.

For a nonnegative bounded function \(f\) define the unnormalized lower source mean
\[
 \underline D_{C,c,k}(f)=\liminf_{X\to\infty} X^{-1}
        \sum_{\substack{x\le X,\ x\in C,\ x\ {\rm odd}\\x=c\bmod3^k}} f(L(x)).
\]
For every such \(f\),
\[
 \underline D_{C,c,k}(f)\ge b_1\,3^{-k}
       \sum_i\ell_i\inf_{z\in[t_{i+1}+u\ell_i,\ t_{i+1}+v\ell_i]} f(z). \tag{8}
\]
Use each finite set of siblings before taking the lower limit. Their lower source means in the stated class are \(\gg3^{-k}/s_i\gg3^{-k}\ell_i\). This proves (8). The two endpoints in the infimum are deliberately bounded away from the endpoints of the full edge interval.

For example at every sufficiently small \(w>0\),
\[
        \underline D_{C,c,k}(\mathbf1_{[w,4w]})\ge b_2\,3^{-k}w . \tag{9}
\]
To see this, \(y_i\to\infty\) and \(L(y_i)\ge\log(1+1/y_i)\), whence \(\ell_i/t_i\le1/3+o(1)\). Eventually \(t_{i+1}/t_i\ge3/5\). The first partition endpoint at most \(4w\) is at least \(12w/5\). The last one at least \(w\) is at most \(5w/3\). Whole intervening cells have length at least \((12/5-5/3)w\) in sum. Apply (8). This recovers a uniform order-\(1/p\) lower for the high moment \(f(L)=e^{-pL}\), even from a fixed-ratio annulus and in each prescribed ternary class. The independent [analytic endpoint packet](../analysis/ESCAPE_ENDPOINT_MASS.md) gives the original telescoping proof of the full high-moment lower.

There is a stronger conclusion if \(d_i\to\infty\) on the chosen ray. For every continuous nonnegative \(f\) compactly supported in \((0,\infty)\),
\[
 \liminf_{w\downarrow0}\frac{\underline D_{C,c,k}(f(\,\cdot\,/w))}{w}
       \ \ge\ b_1\,3^{-k}\int_0^\infty f(z)\,dz .                 \tag{10}
\]
Indeed \(d_i/y_i\to0\), so \(t_i\sim d_i/y_i\) and \(\ell_i/t_i\sim1/(3d_i)\to0\). On each fixed compact subinterval in the scaled positive axis, the partition by \(t_i/w\) therefore has mesh tending to zero. The lower Riemann sums in (8) give (10). Existence of a normalized tangent probability, or an upper bound on these source means divided by \(w\), is unnecessary here.

The alternative to \(d_i\to\infty\) is already strong on the ordinary side: infinitely many distinct actual sites have defect bounded by a fixed \(B\). In this case (2) forces infinite defect-sublevel counts in each fixed prescribed class after increasing \(B\) by a constant depending on the class modulus.

## Remaining global step

The compact null supports of fixed-root pre-hit correction laws do not alone contradict (9) or (10). A singular measure can give a linear lower on shrinking annuli at one exceptional endpoint, and its rescalings there can dominate Lebesgue measure in a limit. Here each finite source reaches a later ancestor on the same ray, while the root witnessing the small loss moves to infinity. A global sublevel bound in (1), or a uniform singularity obstruction at those moving scales in the \(d_i\to\infty\) case, has not been established. Additional positive finite cycles are outside these deductions.
