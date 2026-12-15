# A local limit retaining the entire initial inverse segment and the last minimum

**Proposed written theorem with research inputs.** Count all ordinary inverse paths at one central odd count in one arbitrarily specified sparse progression. There is no barrier restriction. The resulting probability on an initial segment of the inverse path has an explicit change of measure. In particular a single such count at a positive integer recovers its full ternary density, including at 1, 2 and every point of any extra cycle. When the integer moves, the delay that matters here is on the **square-root** time scale. The mask in [DELAY_WINDOW](DELAY_WINDOW.md) has a different transition on the linear scale.

Use [TRIT_FIBRES](TRIT_FIBRES.md), [WINDOWS §3](WINDOWS.md), [BLOCKLAW §1](../trits/BLOCKLAW.md), [LOCAL_WINDOW](LOCAL_WINDOW.md), [THIN_PEAKS §2](THIN_PEAKS.md) and their dependencies. We do not infer that any particular forward trajectory escapes or that every trajectory converges.

## 1. Ordinary counts

Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $K(t,k)=2^{-t}\binom tk$ with zero outside valid grades, and $R=2^n/3^q$. Use $T(2x)=x,\ T(2x+1)=3x+2$. From any positive integer y prime to three, read inverse bits in order from y, $X_0=y$, $X_i=(2X_{i-1}-E_i)/3^{E_i}$, requiring integrality. Put $I_a=(E_1,\ldots,E_a)$, $Q_i=\sum_{k\le i}E_k$ and $D_i=22i-35Q_i$. Write $L_n$ for the **last** minimum date of D through n, including date zero. Use $P_y^Z$ from TRIT_FIBRES (1), the infinite inverse law with cylinder probabilities $3^{Q_i}2^{-i}H(X_i)/H(y)$, and let L be its almost surely finite last minimum date. Here $H$ is the pointwise ternary density of [PR 231, TERNARY_TRACE][T].

With fixed $\epsilon,C>0$ take
$$
 |q-n/2|\le C\sqrt n,\quad
 \log_2 M\le\mu(n-a)-\epsilon n,\quad
 M=3^l .
$$
Any class b modulo M is allowed. One may use the other odd moduli of THIN_PEAKS under the same size bound. Write $N_y(I,j)$ for the number of **positive integers** x in that class with $T^n x=y$, $Q_n=q$, $I_a=I$ and $L_n=j$. Each legal inverse word corresponds to exactly one such x before the class test, since its reversed bits are forced by x under T. Then uniformly,
$$
 \boxed{\displaystyle
 \sum_{I,j}\left|
  \frac{M N_y(I,j)}{R H(y)}
  -\mathbb E_y\left[
       {\bf1}_{I_a=I,L=j}\, K(n-r,q-Q_r)\right]\right|=o(n^{-1/2}),
       \qquad r=\max(a,j).}                                        \tag{1}
$$
Here the kernel is zero if $r>n$. There is no size restriction on y, even relative to H. No smoothness of the distribution of L is required.

For a **fixed** y, summing gives
$$
 \#\{x\equiv b\bmod M:T^nx=y,\ Q_n=q\}
    =(1+o(1))\,\frac{\binom nq}{3^q M}H(y).                        \tag{2}
$$
When $a=o(n)$, uniform sampling from the set on the left gives $(I_a,L_n)$ within $o(1)$ in total variation of $(I_a,L)$ under $P_y^Z$. For general a the factor $K(n-r,q-Q_r)$ in (1) must be retained. Equation (2) includes $b=0\bmod3$ at the source, even though a nonunit has zero H. The finite path count has **no continuation weight** at x.

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md

## 2. A uniform strict prefix estimate without arithmetic restrictions

For any trit unit z use the strict row $U_z(s,k,I)$ of LOCAL_WINDOW, with $|I|=b'$ and $d=s-b'$. Let $P_z^+$ be the strict probability law of TRIT_FIBRES and $\Lambda(z)$ its normalizing constant. Then, uniformly even when d is very small relative to s,
$$
 \sum_I\left|U_z(s,k,I)-\Lambda(z)P_z^+(I) K(d,k-Q(I))\right|
                           \ll(1+d)^{-1}.                           \tag{3}
$$
Here and below $Q(I)$ counts ones. This estimate is for all k and has no growth condition on either date.

Indeed, cut the d letters after I at their last relative minimum J. Use W for the J letters ending at that minimum, $A_v=3^{Q(v)}2^{-|v|}$, and $z_v$ for the address reached by v. The conditions on IW are legality, strictness of IW, and $D_J(W)\le D_i(W)$ for $0\le i\le J$. The exact finite count for I is the sum of
$$
     A_{IW}\,U_{z_{IW}}(d-J,k-Q(IW))
$$
over these cuts with $J\le d$, now using a strict row without the prefix test. By [WINDOWS §3](WINDOWS.md) the limiting mass $\Lambda(z)P_z^+(I)$ is the sum of $A_{IW}\Lambda(z_{IW})$ over the same conditions with all J allowed. These latter terms, summed over I, have tails decreasing faster than every inverse power of J, uniformly in z and $b'$.

The same tail statement holds **before** multiplication by $\Lambda(z_{IW})$. For terminal units use the uniform lower bound for $\Lambda$. For J positive the last bit of W must be one since a zero increases the score. Delete this bit. The parent is a unit because the odd inverse step was legal. The raw weight of each parent is bounded by a constant times its strict cylinder probability by TRIT_FIBRES (6), and the extension multiplies it by $3/2$. The J-letter block has at least $22J/35$ ones. Hence its first $J-1$ bits have at least $22J/35-1$ ones. Under $P_z^+$ this has probability $O_A((1+J)^{-A})$ at any starting date, by the global count coupling of TRIT_FIBRES §5 and a binomial tail as in WINDOWS §3. Each parent has at most one such last bit. For $J=0$ use the bounded total strict row. This proves the claimed bound even for a terminal nonunit.

Discard $J>d/2$ in both sums using this bound and bounded strict rows. For the remainder replace each strict row by $\Lambda(z_{IW})K(d-J,k-Q(IW))$ with error $O((1+d)^{-1})$ by BLOCKLAW (3) and its summable convolution. The difference from using $K(d,k-Q(I))$ is $O(J/(1+d))$ by the uniform adjacent binomial difference bound and one-step averaging. The bounded first moment of the raw weights proves (3).

## 3. Removing the barrier

Cut the full n-letter path at its last minimum j. The initial word W of length j ends at a weak minimum, and its remaining path is strict. Under $P_y^Z$ the weight of W with $L=j$ is $A_W\Lambda(X_j)/H(y)$ and the continuation has law $P^+_{X_j}$, by TRIT_FIBRES and [T, §2][T]. In the finite row the same cut has weight $A_W/H(y)$ times the strict row of length $s=n-j$ and grade $k=q-Q_j$. The progression restricts the **last** ordinary source of this strict row, with multiplier M. Nonunits at the cut admit only the all-zero strict continuation. In particular they never contribute to the infinite law.

Choose a small fixed $\delta>0$ in terms of $\epsilon$. For $j\le\delta n$ keep $b'=(a-j)_+$ additional inverse letters. The remaining length $s-b'=n-\max(a,j)$ preserves linear slack in the modulus bound, and $|k-s/2|\le C\sqrt n+j/2$. Use LOCAL_WINDOW (1) with the absolute-error extension of THIN_PEAKS §2. The proof of that extension also applies for growing $b'$ here. The LP comparison retains all $b'$ bits in sum norm, its piece exponent is chosen from the linear margin after $b'$, and the earlier score comparison keeps a linear margin when $\delta$ is sufficiently small. Thus the restriction multiplied by M can be removed in sum norm with error $o(n^{-1/2})$ per strict row, uniformly. Nonunits are impossible for these small j since $k>0$. The sum of $A_W/H(y)$ over unit cuts is bounded by the positive lower bound on $\Lambda$ and the probability identity above. Applying (3) on each remaining row proves (1) on these cuts, since $Q_j+Q(I_{\rm additional})=Q_r$. When $j>a$ the full W is retained in the proof and only its first a bits are reported.

For $j>\delta n$ the kernel on the right contributes a rapidly small amount on $L=j\le n$. Indeed if $j>a$ then $Q_j\ge22j/35$ and the remaining grade has a linear deficit. If $j\le a$ the letters from j to a are a strict sample under the infinite law. Except with error $O_A(n^{-A})$ they have centered count of magnitude below $(22/35-1/2)\delta n/2$ by the uniform count coupling. Thus the remaining kernel again has a linear deficit. This reasoning bounds the **sum** of errors under the probability law.

**A second cut at the largest multiplier.** A bound by counting candidates throughout $[1,Ry]$ would lose a factor $y/H(y)$. To avoid that loss, on the finite path also take the last date h of the maximum of $A_i=3^{Q_i}2^{-i}$ through n. Then $h\le j$ because for $i>j$ the score relative to j is strictly positive and hence $A_i<A_j$. The h-letter word V ends at a weak minimum of D. Indeed for each $i<h$ the segment from i to h has odd proportion at least $1/\gamma>22/35$, by maximality. Thus
$$
            \sum_{V\ {\rm possible}}\frac{A_V}{H(y)}\ll1
$$
by [T, (5)–(6)][T], even including nonunit endpoints. Each distinct V enters this sum once, independently of j.

Given V, all multipliers relative to h are at most one. The inverse suffix intercept is therefore between zero and $n/2$. Consequently x belongs to the interval
$$
          R'\,[X_h-n/2,X_h],\qquad
          R'=2^{n-h}3^{-(q-Q_h)}=R A_V\ge R .
$$
Here $R'\le 2^n$ since $Q_h\le q$. The forward grade from x at $n-j\le(1-\delta)n$ has a linear deficit, as above. Apply LOCAL_WINDOW (6) to this interval or to a partition into pieces of width comparable to $R'$, extending across a boundary if necessary. The width exceeds $2^{\mu(1-\delta)n}$ and M by exponential factors. The precritical estimate for the maximum deviation thus bounds all such candidates together by $O_A(n^{-A}R'/M)$ for any A, absorbing the polynomial number of pieces. Restricting the candidate interval to positive integers if necessary causes no problem since one can cover it by whole positive intervals. Multiply by $M/(R H(y))$ and sum over V. This proves the remaining bound in (1) uniformly even for very large y.

## 4. The square-root window

Put $S_j=2Q_j-j$ for an inverse word and $z=(2q-n)/\sqrt n$. Summing (1) with $a=0$ gives
$$
  \boxed{\displaystyle
    \frac{M\,\#\{x\equiv b\bmod M:T^nx=y,\ Q_n=q\}}
         {R H(y) K(n,q)}
       =\mathbb E_y\exp\left(\frac{z S_L}{\sqrt n}
                              -\frac{S_L^2}{2n}\right)+o(1).}       \tag{4}
$$
Indeed $S_L\ge9L/35$. For $L\le A\sqrt n$ apply the uniform local binomial estimate. For $L>A\sqrt n$ the exponential is uniformly small as A grows. The same holds for the kernel ratio by a Gaussian upper bound, since a nonzero term forces $n-L\gg n$ by the final score. This proves (4), hence (2) by tightness of L at fixed y. If $a=o(n)$ at fixed y then $S_r=o_{\Pr}(\sqrt n)$ by tightness of L and the count coupling after L. The kernel divided by $K(n,q)$ is bounded when $a=o(n)$, by the score argument if $r=L$ and the central binomial bound otherwise. It tends to one in probability and thus in mean absolute error, proving the assertion on the law of $(I_a,L_n)$.

At $q=n/2$ for n even, (4) converges to one **if and only if** $L/\sqrt n\to0$ in probability, even for moving y in the stated range. In fact $9L/35\le S_L\le L$. At an escaping address $y_j=T^j v$, v a fixed positive unit, [DELAY_WINDOW (4)](DELAY_WINDOW.md) gives $y_j/H(y_j)\ll_v1$ and
$$
               S_L=2Q_j(v)-j+O_{\Pr,v}(1).
$$
For the count identity use the proof of that estimate. With arbitrarily high probability the initial forward point $X_L$ belongs to a fixed finite set. On each such path meeting the ray from v the time and odd counts differ from those of v by constants past the first common point. Bounded continuous kernels in (4) therefore give, uniformly in j,
$$
    \frac{M\,\#\{x\equiv b\bmod M:T^nx=y_j,\ Q_n=q\}}
         {R H(y_j) K(n,q)}
     =\exp\left(z\,\frac{2Q_j(v)-j}{\sqrt n}
                   -\frac{(2Q_j(v)-j)^2}{2n}\right)+o(1).         \tag{5}
$$
In particular the ratio of the two **normalized** counts for $q=n/2\pm\lfloor\sqrt n/2\rfloor$ cancels the unknown H. For $j=O(\sqrt n)$ its natural logarithm is $2(2Q_j(v)-j)/\sqrt n+o(1)$, since both sides of (5) stay bounded away from zero. This remains true if the two counts use unrelated allowed residue classes. A growing delay is thus visible directly in ordinary counts. One cannot presume the fixed-y asymptotic on all positive y in order to rule out escape.

[bridge_check.py](bridge_check.py) checks the two last-minimum cuts, the class and the full prefix jointly by exact finite enumeration.

## 5. All ternary addresses

For $M=3^l$ and $0<H(y)<\infty$ the same formulae (1), (2) and (4) apply at arbitrary ternary units y, counting legal words with $X_n\equiv b\bmod M$. Use a large positive integer lift modulo $3^{q+l+1}$ in the finite candidate calculation. This preserves every word of grade q with the specified class. Retain the original ternary address in every harmonic weight and in the strict estimates.

There is even an absolute estimate when H is infinite. In (1) replace H by
$$
       H_q(y)=\sum_{W\ {\rm legal\ weak\ minimum},\,Q(W)\le q}
                         A_W\Lambda(X_{|W|}).
$$
The empty word is included. On the right choose W from these terms with their normalized weights, put $L=|W|$, and continue by the strict law at its endpoint. This is a finite mixture since $|W|\le35q/22$. In §3 the small cuts all obey the grade bound and the V sum uses (6) of [T][T] through grade q. Thus the same proof applies with $H_q$ and this law, including (4) with these substitutions. This normalization may be very large. An additive error $o(n^{-1/2})$ in (1) does not assert small relative error when the delayed kernel itself is much smaller than $n^{-1/2}$.

