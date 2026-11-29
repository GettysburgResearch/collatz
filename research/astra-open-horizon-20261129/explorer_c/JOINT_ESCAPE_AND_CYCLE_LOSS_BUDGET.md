# One numerical loss budget for all escaping components and all additional cycles

Use the shortcut map \(T(n)=n/2\) at even \(n\), \(T(n)=(3n+1)/2\) at odd \(n\), and the odd Syracuse map \(U\). For an ordinary escaping component \(C\), put
\[
 L_C=\sup_{v\in C,\ v\ {\rm odd}}\
       \sum_{i\ge0}\log\left(1+\frac1{3U^iv}\right)
     =-\log\inf_{v\in C,\ v\ {\rm odd}} f_\infty(v).
\]
For each additional positive cycle \(P\), write \(g_P\) for the sum of the same logarithms over its distinct odd phases in one lap. Under the published verification below \(F=2^{71}\),
\[
 \boxed{\qquad \sum_{C\ {\rm escaping}}L_C+\sum_{P\ {\rm extra\ cycle}}g_P
 \ \le\ G=\frac{10580237664102933069824}{443902449389746650087423}
 =0.0238346007746703\ldots.\qquad}                                   \tag{1}
\]
In particular every actual positive escaping source has \(f_\infty(v)\ge e^{-G}=0.9764472000128170\ldots\). The reciprocal corrected-height factor satisfies \(H(v)/v\le e^G=1.0241209150754631\ldots\). At a canonical inverse ray at any escaping odd unit \(y\), its residual satisfies
\[
          B_y/H(y)\in[e^{-L_C},1],\qquad B_y/y\ge e^{-L_C}/f_\infty(y).
                                                                         \tag{2}
\]
The interval applies to the full support, including exceptional legal inverse paths by their finite-prefix products. It applies in particular to the singular [moving component laws](MOVING_REAL_FIBRE_LIMITS.md). Thus the losses of their lower endpoints are summable even after charging every additional cycle gap. No bound on the number of nonstandard components follows from a budget allowing arbitrarily small positive summands.

Faulconer proved the cycle term in (1), including the exact same constant, recurrence and cycle-union method. Nikzad, Frinkle and Bagherzadeh earlier proved a one-path reciprocal bound below \(9/50\) for every high finite simple path, giving one-path logarithmic loss below \(0.06\) at their floor. The extension here charges the **largest full escaping loss in each component**, all at once with every cycle, using precisely the existing finite certificate. The verification floor is an external published computation. [Bařina, 2025](https://doi.org/10.1007/s11227-025-07337-0) · [Faulconer 217/v1](https://rstation.ai/problems/collatz/papers/217) · [Nikzad–Frinkle–Bagherzadeh, Lemma 2.20](https://hexagonmath.org/pdf/2611.00033v1)

## The admissible union

Select finitely many additional cycles and one arbitrary true forward ray in each of finitely many distinct escaping components. Let \(A\) be the union of their raw shortcut states, without multiplicity. Every state of \(A\) and every positive ordinary ancestor of each such state is at least \(F\). The set is forward closed and \(T\) acts injectively on it. Each selected ray is simple and tends to infinity. These statements also allow a ray beginning at an odd multiple of three. No surjectivity on the rays is needed below.

The sums of reciprocals on \(A\) are finite. One way to see this without using the bound to be proved is the distinct-path sparsity estimate for each of our finitely many paths. Alternatively the following argument gives the *same uniform tail* as the finite-cycle certificate. For \(S=A\cap[1,2^L)\) the set \(T^L(S)\) has \(|S|\) distinct members of \(A\). Their product is at least the product of \(S\), since \(S\) contains the \(|S|\) smallest members. Thus the comparison with all binary parity words, including the lower mean odd count \(0.63L\), goes through exactly as in the source and yields \(|S|\le(31/16)^L\). In detail, along each length-\(L\) path its log gain is at most \(k_L\log3-L(\log2-1/(3F))\), with \(k_L\) its odd count. The product inequality bounds the mean of \(k_L\) below by \(0.63L\). The sources in \(S\) have distinct length-\(L\) parity words, so AM–GM at \(w=17/10\) gives \(|S|w^{0.63L}\le(1+w)^L\). The same octave sum as the source gives the published tail allowance. This requires only closure and injectivity.

For each odd source \(x\in A\) choose the same adaptive time \(m\) with \(27\le\lfloor x/2^m\rfloor<54\), and put \(y=T^m x\). The number \(s\) of odd steps is recovered from \(y\), since \(y\in[27\cdot3^s,54\cdot3^s)\) and these intervals are disjoint. This uses the exact quotient identity \(\lfloor x/2^m\rfloor=\lfloor y/3^s\rfloor\). Given \(s\ge1\), the \(s\)-th preceding odd input of \(y\) along its selected path is uniquely defined wherever such a source exists. Closure and injectivity prevent two different such histories even on a path with a first vertex. Thus each endpoint debit \(1/(64y)\) is paid at most once. The converse assertion that every selected range point has enough prehistory is unnecessary.

## The two boundary signs and the initial nonunit

On the units retain the original potentials \(b_r=12\) at \(r=2,8\bmod 9\), and \(b_r=447/64\) at the other four unit classes. Set \(b_r=0\) at the three nonunit classes. Along a shortcut path let
\[
 Q_i=\frac{{\bf1}_{x_i\ {\rm odd}}+b_{x_i}}{x_i}
                  -\frac{b_{x_{i+1}}}{x_{i+1}},\qquad S_{i+1}-S_i=Q_i.
\]
At an even nonunit its successor is again a ternary nonunit, so \(Q_i=0\). At an odd nonunit the successor has residue 5 modulo 9 and \(Q_i=1/x_i-894/[64(3x_i+1)]\le0\). All positive contributions therefore can start only in the permitted high-weight odd unit classes. Along a cyclic lap use Faulconer's original future minima. Along an escaping forward path let \(m_i=\inf_{j\ge i}S_j\), and \(D_i=m_{i+1}-m_i\ge0\). Absolute summability gives finite \(S_\infty=\lim S_i\) and \(m_i\to S_\infty\). Whenever \(D_i>0\), one has \(m_i=S_i\) and \(D_i\le S_{i+t}-S_i\) for every \(t\ge1\). Telescoping gives
\[
 \sum_{i\ge0}D_i=S_\infty-m_0\ge S_\infty-S_0
              =\sum_{i:x_i\ {\rm odd}}\frac1{x_i}+b_{x_0}/x_0.
\]
Thus dropping the initial potential keeps the needed inequality. On every selected cycle the two sums of charges agree as before. Write \(R=\sum_{x\in A,\ x\ {\rm odd}}1/x\). Then \(R\le\sum_A D\).

The other missing endpoint term also has favorable sign. The sum of \(1/x-1/T x\) over \(A\) is nonnegative: it vanishes around each cycle and equals \(1/x_0\) on each forward ray. The same pointwise identity for even and odd steps therefore gives
\[
              \sum_{x\in A}1/x\le(4/3+1/(3F))R.
\]
No nonunit assumptions enter this reciprocal inequality.

## Substitution into the existing finite certificate

At any positively charged \(x\), all later states are ternary units. Both \(x\) and its adaptive endpoint have all ordinary positive ancestors above \(F\). The local inequalities on \(D_i\) just proved are exactly the bounds used to compare the residual \((D_i-1/(64y))_+\) to the sum of the 24 finite layer payments when \(m\le525\). On these states every potential equals the original unit potential. The literal Lean definition of Faulconer's **FiniteCertificate** quantifies over *all finite sets of eligible starts*. Eligibility is the shell clock at most 525, odd source with residue 2 or 8 modulo 9, and the two ancestor-floor tests. Cyclicity is absent from that definition. For \(m\le525\) the starts automatically form a finite set because \(x<54\cdot2^{525}\). The certificate gives the unchanged finite allowance. At larger clocks \(D_i\le(321/64)/x_i\), so the proved occupation tail gives the unchanged large-clock allowance. [Exact source and certificate definition, tag v0.1.0, commit 6318ca06](https://github.com/mathMatthew/collatz-total-gap/blob/6318ca06059862e13d8ca0ce14e4aa5b77bef101/lean/GapSum.lean#L568-L585)

Consequently
\[
 R\le\frac{9601633043}{137438953472}+\frac{321}{2097152}
                        +\frac1{64}\left(\frac43+\frac1{3F}\right)R.
\]
Rearranging gives \(R/3\le G\). At odd \(x\) the true logarithmic loss is at most \(1/(3x)\). For each finite family choose its independent ray starts within any prescribed accuracy of their respective suprema. Supremizing over starts and finite families gives (1), with no factor for the number of selected components. For (2), a finite inverse prefix from \(x\) to \(y\) has normalized residual \(B_{y,k}/H(y)=f_\infty(x)\). Pass to the infinite-prefix limit.

There is also a floor-independent uniform tail over the whole family. For every \(\eta>H_2(\log_3 2)\) with \(\eta<1\), the sum over components of the supremum of each path's loss from states \(x\ge M\), plus the cyclic losses at such states, is \(O_\eta(M^{\eta-1})\). The translated-interval compression theorem at its common clock bounds the number of distinct images from a length-\(X\) interval by \(O_\eta(X^\eta)\). Injectivity on this entire selected union bounds \(\#(A\cap[X,2X])\) by that same quantity with an absolute constant independent of the number of components. Sum octaves then supremize exactly as above. The stronger ineffective exponent of Weaver's Theorem A can replace \(\eta\). [Weaver 28/v3, Theorems 1 and A](https://rstation.ai/problems/collatz/papers/28)

## Verification

The [finite future-minimum kernel](ForwardChargeKernel.lean) was compiled locally under Lean 4.36.0 with Std. It proves the prefix constraint and favorable endpoint inequality after clearing a common rational denominator and checks the initial nonunit residue and charge. Faulconer's tagged exact NumPy/Python inverse-gain, ten-step local-control and full recurrence functions were run locally with assertions enabled. The resulting rational numbers and the exact commands are in the [replay receipt](../../../reports/astra-open-horizon-20261129/explorer_c/forward-charge-replay.txt). The source's separate full Lean 4.35.0 development and native evaluation were reported by its author. This work does not claim a local rebuild of that development, a kernel reduction of its recurrence, a replay of Bařina's floor computation, or a formal proof of the new infinite-ray argument.
