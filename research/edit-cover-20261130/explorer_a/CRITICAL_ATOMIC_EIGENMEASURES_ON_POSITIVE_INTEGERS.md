# Critical atomic eigenmeasures on positive integers and exponential growth of the grade minima

Let \(U(n)=(3n+1)/2^{e(n)}\) on the positive odd integers, where \(e(n)=v_2(3n+1)\). Consider the positive operator on bounded functions on this countable set given by

$$
 Kf(z)=\sum_{e\ge1:\ 2^e z\equiv1\pmod3}(3/2^e)f((2^e z-1)/3).
$$

**Written equivalence.** A nonzero finite positive measure on the ordinary positive odd integers satisfies \(K^*\mu=\lambda\mu\) for some \(\lambda>1\) if and only if some escaping ordinary component has
\[
                         \liminf_{g\to+\infty}g^{-1}\log h_g>0.       \tag{1}
\]
Here \(h_g\) is the least homogeneous height in signed odd grade \(g\), defined below. In that case every sufficiently small \(s>0\) gives such a measure with eigenvalue \(e^s\). For each of those \(s\) the measure has a positive physical moment \(\sum_n n^{\eta_s}\mu(n)<\infty\).

The power on the branch multiplier in \(K\) is **one**. PR223 already constructs finite positive ordinary atomic measures for powers greater than one when a component escapes. PR224 constructs a continuum of absolutely continuous eigenmeasures for the tilted ternary operator using the actual negative basin of \(-1\). Here both the power and ordinary positive support matter. The conclusion addresses the exponential alternative, and supplies no exclusion of such a component. [PR223, ordinary tilted Green measures](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md) · [PR224, ternary left measures and the ordinary series](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/ORDINARY_HARDY_AND_TERNARY_RIESZ.md).

## Ordinary transport

An escaping component consists of the positive integers whose orbits meet a fixed nonrepeating positive orbit. It has a finite homogeneous height \(n\le H(n)\le K_0 n\), with \(H(2n)=2H(n)\) and \(H(Un)=3H(n)/2^{e(n)}\) on odd \(n\). Fix a represented \(h_*\). Each state has \(H(n)=2^{p(n)}3^{g(n)}h_*\) with unique integer exponents. An odd shortcut increments \(g\) once, and an even shortcut preserves it. Each integer grade occurs. The height minimum \(h_g\) in the entire grade is attained at an odd state. The grade origin is arbitrary. [Height properties](DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md) · [Grade minima](ONE_EXTRA_ODD_AT_THE_NATIVE_DEADLINE.md).

Every odd \(n\) in the full state space is precisely one of the incoming terms at its parent \(Un\). Thus a positive atomic eigenmeasure has the exact singleton relation
\[
                    \lambda\mu(n)=(3/2^{e(n)})\mu(Un).               \tag{2}
\]
Its support is a union of whole forward components on odd integers. Around any positive cycle with \(q\) odd steps and total exponent \(D\), (2) requires \(\lambda^q=3^q/2^D<1\). The strict inequality follows by composing the positive affine corrections over the lap. Hence a component carrying positive mass at \(\lambda>1\) escapes. On each such component (2) gives, for a constant \(A>0\),
\[
                  \mu(n)=A\,\lambda^{g(n)}/H(n).                      \tag{3}
\]
Indeed the product \(\mu(n)H(n)\lambda^{-g(n)}\) is constant on every edge and hence through every ordinary merger. Evaluating at a grade minimizer and summing over all positive grades gives \(\sum_{g\ge0}\lambda^g/h_g<\infty\). This implies (1), with \(\liminf g^{-1}\log h_g\ge\log\lambda\).

## Physical sparsity of all nonnegative grades together

Assume (1). Fix \(a>0\) and \(c>0\) such that \(h_g\ge ce^{ag}\) for \(g\ge0\). There are absolute-in-\(X\) constants \(\delta>0\) and \(C<\infty\), depending on this bound, such that
\[
 \#\{n\in[X,2X):n\text{ in the component},\ g(n)\ge0\}
                    \le C X^{1-\delta}\qquad(X\ge2).                 \tag{4}
\]

Use the joint shortcut and ordinary-clock first passage estimate on the full integer interval \([X,2X)\). Write \(L=\log_2 X\) and \(D_0=1-(\log_2 3)/2\). Take a fixed small \(\epsilon>0\), \(B=\epsilon L\), and \(d=(1-2\epsilon)L\). For all sufficiently large integer \(X\), \(d\le L-B-1\). Outside \(O(X L^3 2^{-c_0 B})\) exceptions, the first strict shortcut passage below \(n2^{-d}\le2X^{2\epsilon}\) occurs at a finite date \(t\). Its ordinary clock is exactly \(t+q\), with \(q\) its number of odd departures. The intermediate value \(3u+1\) introduced by an odd departure is above its preceding shortcut source and cannot make a new first descent. The two estimates in Weaver 191 give
\[
        \left|q-\frac{d}{2D_0}\right|\le C_0\sqrt{\epsilon}\,L .
\]
Choose \(\epsilon\) sufficiently small to ensure \(q\ge L\) and \(2\epsilon\log2<a\). A nonnegative-grade source in our component then has endpoint at least \(h_{g(n)+q}/K_0\ge ce^{aL}/K_0>2X^{2\epsilon}\), a contradiction. Absorbing the logarithm into a smaller exponent proves (4). This uses the absolute exponential floor on all sufficiently positive grades. No uniform bound on the gaps between consecutive future-minimizing grades enters. [Weaver 191/v2, Theorem 1](https://rstation.ai/problems/collatz/papers/191/v2) · [Companion treatment under bounded waiting, with sharper bounds on the individual dyadic slices](../explorer_c/DEEP_INVERSE_CLOCKS_OR_NARROW_ORDINARY_SLICES.md).

## Normalization and a positive physical moment

For odd states set \(V_g(p)=\sum_{g(n)=g}H(n)^{-p}\). At \(p=1\), these sums are uniformly bounded over every signed grade. This is the unit-ancestor antichain packing estimate, with the nonunit sources charged to their next odd state. Distinct units of one grade have disjoint predecessor sets, each with density at least a constant times its reciprocal size. At any fixed unit parent the multiplier weights of its nonunit children sum to at most \(32/21\). [Grade-slice packing](../explorer_c/CRITICAL_MASS_COLLAPSE_IN_ACTUAL_GRADE_SLICES.md) · [Weaver 12/v1, §7](https://rstation.ai/problems/collatz/papers/12/v1).

All physical states of grades \(g\ge G\ge0\) satisfy \(n\ge c e^{aG}/K_0\). Summing (4) over physical dyadic octaves therefore gives, for every \(0\le\eta<\delta\),
\[
                 \sum_{g\ge G}V_g(1-\eta)
                  \ll_\eta e^{-a(\delta-\eta)G}.                    \tag{5}
\]
Decrease \(\delta\) below one if necessary. For \(p_*=1-\delta/2\) we have \(V_0(p_*)<\infty\). The exact parent partition and the one-step geometric series give
\[
 V_{g-1}(p_*)\le M V_g(p_*),\qquad
                    M=\frac{(3/2)^{p_*}}{1-4^{-p_*}} .
\]
Consequently Hölder interpolation with the bounded \(V_g(1)\) yields
\[
                 V_{-k}(1-\eta)\ll
                       M^{k\eta/(1-p_*)},\quad
                         0\le\eta\le1-p_*,\ k\ge0.                  \tag{6}
\]
For \(0<s<a\delta/2\), choose \(\eta>0\) small enough that \(\eta<\delta/2\) and \(\eta\log M/(1-p_*)<s\). Equations (5)–(6) give \(\sum_{g\in\mathbb Z}e^{sg}V_g(1-\eta)<\infty\). Formula (3) with \(A=1\) and \(\lambda=e^s\), extended by zero on other components, thus gives a nonzero finite measure with finite \(\eta\)-moment because \(n\le H(n)\). Its exact edge identities prove \(K^*\mu=e^s\mu\) by nonnegative summation. The signed-grade interpolation is due to explorer C.

## The uniform small-power profile bound fails

Let \(\rho_m=K^m1\). Against the measures constructed above, \(\int\rho_m\,d\mu=e^{sm}\mu(\mathbb N)\). A uniform estimate \(\rho_m(z)\le C_\epsilon z^\epsilon\exp(o_\epsilon(m))\) at all positive odd roots would exclude them by taking a finite moment exponent. Actual positive integers refute this estimate for every \(0<\epsilon<\log(3/2)/\log3\).

Indeed for every even \(k\) take the positive odd unit \(y=2^{k+1}-1\). Its first \(k\) odd steps all have exponent one and lead to \(z=2\cdot3^k-1\), as follows from \(U^j y+1=3^j2^{k+1-j}\) for \(j\le k\). Appending this genuine path to the entire \((m-k)\)-step inverse law at \(y\) gives \(\rho_m(z)\ge\alpha(3/2)^k\) for every \(m\ge k\), with \(\alpha>0\) the unit floor. Taking \(k\) even and asymptotic to \(b m\), where \(0<b<\log(3/2)/\log3\), disproves the proposed bound even under \(z\le(3/2)^m\). The Mersenne sources change with \(k\). Such positive representatives of the negative ternary anchor have appeared in the earlier trace analysis. [Weaver 12/v1, §§7, 8 and 11](https://rstation.ai/problems/collatz/papers/12/v1) · [PR226, a positive spine at fine ternary depth](https://github.com/GettysburgResearch/collatz/blob/5ae5e18d3f4056c878953afe1aea5c5820d71eb3/research/astra-closure-20261130/explorer_a/TERNARY_SPIKES_FROM_A_POSITIVE_SPINE.md).

The available fixed-root upper bound with a full power of \(z\) cannot be integrated either. On a single escaping odd spine \(z_g\), the product \(\mu(z_g)H(z_g)\) is proportional to \(e^{sg}\), so its first physical moment diverges. An exclusion by averaged profiles must use the eigenmeasure's distribution over the actual positive high-profile roots. Exclusion of the exponential alternative and the original edit cover remain open.
