# Two reference phases at one ordinary Collatz state

**Source-qualified written theorem.** Let a true shortcut trajectory have the state \(x=p/q\) in lowest terms, \(q>0\) coprime to six. Compare its future with a trajectory starting at \(a/b\) and its past with a trajectory ending at \(c/d\), using reduced fractions with positive denominators coprime to six. All paths use the actual rational shortcut branches, and all states have denominator units at two and three. Ordinary positive sources with an ordinary positive path on both sides of the observed state are included.

Suppose the two futures have the same first \(F\) raw parity decisions. Suppose the two incoming segments have the same raw word, containing \(K\) odd decisions. Their clocks, reference phases, initial values, and the observed state can all vary. Put
\[
 X=d(bp-aq),\qquad Y=b(dp-cq),\qquad M=\max(|X|,|Y|).
\]
If the two reference phases differ, and neither is the observed state, then for every fixed \(\epsilon>0\),
\[
 \boxed{\quad 2^F3^K \ll_\epsilon M^{1+\epsilon}\,q\,|bc-ad|. \quad}       \tag{1}
\]
The constant is independent of the periods, heights, denominators, and the trajectory. The two reference segments need not meet or be periodic. If both anchors are the same \(a/b\ne p/q\), the elementary replacement is \(2^F3^K\le|bp-aq|\). Exact equality to an anchor requires separate treatment.

The binary future and ternary past give, respectively, \(2^F\mid X\) and \(3^K\mid Y\). For the first, the two terminal 2-integral states differ by \(3^u/2^F\) times the initial difference. For the second, the two incoming terminal states differ by \(3^K/2^h\) times the initial difference, which is 3-integral. This uses identity of the entire incoming parity word. Now \(X-Y=q(bc-ad)\). No real comparability hypothesis on the references is needed.

## The number-theoretic input

For all nonzero distinct integers \(X,Y\) put \(M=\max(|X|,|Y|)\). Then
\[
           2^{v_2 X}3^{v_3Y}\ll_\epsilon |X-Y|M^{1+\epsilon}.             \tag{2}
\]
Use the two coordinate forms at each of the places two and three, and the independent real forms \(X-Y,Y\). Their total absolute-value product is at most \(|X-Y|M/(2^{v_2 X}3^{v_3Y})\). If the proposed inequality with constant one fails, this product is less than \(M^{-\epsilon}\). Division by the common gcd \(g\) does not increase the product, since \(\prod_{v\in\{\infty,2,3\}} |g|_v\ge1\), and the primitive height is at most \(M\). The rational \(p\)-adic Subspace Theorem therefore puts all these pairs on finitely many lines depending only on \(\epsilon\). On a line write \((X,Y)=h(u,v)\) in primitive fixed coordinates. The left side is at most \(2^{v_2u}3^{v_3v}|h|\). The right side before its constant is at least \(|h|^{2+\epsilon}\) on each retained line. This proves (2) globally, including small inputs and every rational line. Equation (1) follows.

This is a classical two-dimensional \(S\)-part argument. Bugeaud, Evertse and Győry's squarefree quadratic polynomial theorem already implies the fixed integral-anchor version. Evertse's lecture states the fixed-form theorem used above. Prior repository work treats consecutive windows with moving affine fixed centers and bounds elapsed raw time using the first endpoint. Its fixed-number-of-windows estimate already gives qualitative restrictions at junctions of prescribed repeated pieces. The mixed-reference formulation above permits two independently supplied true segments and pays the actual determinant of the centers. Translating a configuration of three integers preserves the differences in (1). The number-theoretic theorem is external and was not formally rebuilt here.
[Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) · [Bugeaud–Evertse–Győry, Theorem 2.1](https://arxiv.org/abs/1708.08290) · [Earlier moving-center window estimate, §1](https://github.com/GettysburgResearch/collatz/blob/4bec21d9257348588710a3c635af14f4486e72e8/research/astra-closure-attack-20261124/CYCLE_EXTENSION.md)

## An all-height exclusion at a swap-cell minimum

In the two actual sorted-pair cells of [the consecutive-phase construction](../explorer_b/CONSECUTIVE_PHASES_CANCEL_THE_WHOLE_PLUS_FACTOR.md), put \(t=(z-1)/3\) at a lower boundary \(z\). The maps become
\[
       I(t)=3t/4,\qquad E(t)=(6561t+5153)/4096.
\]
For a positive periodic order containing an \(E\) and with product of slopes less than one, every \(t\) is positive, by the nonnegative affine offsets in this coordinate. The true reduced common denominator \(q\) of the original cycle also works in lowest terms for \(t\). Either original cell sends a 3-integral input to \(1\bmod3\). Thus division by three in \(t=(z-1)/3\) introduces no denominator, and it cancels no factor of \(q\).

At **any** \(I^i|E^e\) junction write \(t=p/q>0\). The incoming \(I\) run gives \(3^i\mid p\). Since \(2465 E(t)+5153=(6561/4096)(2465t+5153)\), the outgoing \(E\) run gives \(2^{12e}\mid 2465p+5153q\). Use (2) with \(X=2465p+5153q,\ Y=2465p\). This gives one bound uniform over every order and both run lengths,
\[
            3^i2^{12e}\ll_\epsilon q^{2+\epsilon}(1+t)^{1+\epsilon}.    \tag{3}
\]
The two separate elementary bounds only test \(3^i\le p\) and \(2^{12e}\le2465p+5153q\). For a positive ordinary integer \(t\), the exponent one in the joint bound is sharp along every fixed asymptotic division of its two logarithmic precisions. For any \(i,e\ge1\) the two congruences have a solution \(t\in[D,2D)\), \(D=3^i2^{12e}\), by CRT. It has the full true incoming run starting at \(4^it/3^i\) and full true outgoing run, and all lifted sorted pairs are positive integers. The intermediate steps are integral by the same congruences and affine identities. These varying ordinary sources supply no periodic return. The earlier [two-ended ordinary controls](https://github.com/GettysburgResearch/collatz/blob/2346db2d49030ef385b73e1ee3e27dcbff86d2d9/research/six-hour-20261127/cycles/TWO_ENDED_LOCAL_INTEGER_CONTROLS.md) likewise implement positive CRT realizations for native gap words.

Take the near-critical count rows of the cited construction. Let \(a,b\) be the counts of \(I,E\), let \(s=2a+12b\), and write \(\delta=s\log2-(a+8b)\log3\asymp 1/s\). Constants for the row choice may depend on its fixed finite initial prime set. At a minimum \(m\) of the lower \(t\)-boundaries, multiplication around the lap gives
\[
 \delta=\sum_{E\ \mathrm{entrances}\ t}\log(1+5153/(6561t)),
 \qquad m\le5153b/(6561\delta)\ll s^2.                                \tag{4}
\]
Consequently there is no large ordinary member with \(3^i2^{12e}>s^{2+\eta}\) at such a minimum, for any fixed \(\eta>0\). The existing [long-run minimum argument](../explorer_c/GUARDED_SWAP_MINIMUM.md) already gives a stronger exponential bound for its own guarded ensemble.

### Logarithmic runs, exponentially many orders

Take the same primitive count rows and let
\[
 e=\left\lfloor\frac{3\log s}{2\log4096}\right\rfloor,\qquad
 i=\left\lfloor\frac{3\log s}{2\log3}\right\rfloor .
\]
Use cyclic orders \(E^e P I^i\). In the middle \(P\) take the lower mechanical word with exactly \(b-e\) expanding cells in its \(N=a+b-i-e\) positions: the number through position \(j\) is \(\lfloor j(b-e)/N\rfloor\). Its expanding-cell fraction tends to \(1/(1+\gamma)\in(1/3,1/2)\), with \(\gamma=\log(6561/4096)/\log(4/3)\). Every expanding letter except possibly the last is followed by a contracting letter. Independently interchange any of these disjoint \(EI\) pairs. This makes exponentially many orders, and the discrepancy of every middle prefix from linear interpolation is at most two expanding cells. In particular the uninterrupted runs in the middle have uniformly bounded length. The outer runs have only logarithmic length.

Put \(h=\log(6561/4096)>0,\ j_0=\log(4/3)>0\). The log homogeneous gain from the initial seam to a middle cut lies, within an absolute bounded error, on the line segment from \(eh\) to \(ij_0-\delta\). Both ends tend to infinity. Every cut through the expanding guard or the middle therefore has actual \(t\) at least its initial value, by nonnegative offsets. The last \(I\) run decreases to the initial value. Hence the initial seam is a minimum. All prefix gains are at most \(C s^\lambda\) where
\[
 \lambda=\max\{3h/(2\log4096),3j_0/(2\log3)\}<0.4 .
\]
The latter inequality follows from \((4/3)^{15}<3^4\) and \((6561/4096)^{15}<4096^4\). The positive inhomogeneous log correction on every prefix is at most \(\delta\). Hence the maximum boundary satisfies \(t_{\max}\le C e^\delta s^\lambda m\). On the other hand, (4) bounds \(\delta\) below by \(b\log(1+5153/(6561t_{\max}))\), so \(t_{\max}\gg s^2\). It follows that
\[
 c s^{1.6}\le m\le C s^2,\qquad 3^i,\ 2^{12e}\le s^{1.5},
 \qquad 3^i 2^{12e}\gg s^3 .
\]
Both one-sided real size checks admit denominator one, including at this actual minimum. Formula (3) together with (4) nevertheless gives
\[
             \liminf_{s\to\infty}\frac{\log q}{\log s}\ge\tfrac12
\]
uniformly over the indicated choices. The qualitative exclusion of \(q=1\) in this ensemble also follows from equation (2) of the earlier moving-center window estimate cited above: the incoming lower arm uses repetitions of its \(I\) word and the \(E\) arm uses repetitions of its two-cell word, with at most one residual cell. These are boundedly many windows of fixed center height. At the start of the \(I\) guard the physical size is \(O(s^{2+(3/2)\log(4/3)/\log3})\), whereas the full two-guard raw length times \(\log2\) is \((3+(3/2)\log(4/3)/\log3)\log s+O(1)\). The earlier theorem bounds that length by \(1+\epsilon\) times the logarithm of the initial height, up to an additive constant for \(q=1\), giving a contradiction for small \(\epsilon\). The explicit coefficient \(1/2\) here follows from (3) and (4) by taking each fixed \(\epsilon>0\) first. The cited construction gives primitivity of the full \(2s\)-tick arm word on these counts: the gcd of total clocks is four and the two equal halves have opposite first parities. Its cell decoding is injective from a pointed smaller arm. Dividing by at most \(2s\) choices of phase preserves the exponential count. Equation (3) applies to an unrestricted order. The minimum and the last denominator lower bound use the stated middle-prefix control.

**First unresolved incidence.** Equation (1) excludes excessive mixed shadowing at every ordinary state. The CRT construction attains the critical line with actual positive arms. An arbitrary hypothetical ordinary cycle or escaping ray has not been shown to produce two references with small enough determinant and height and long enough combined shadowing to violate (1). In particular a short or frequently alternating \(I/E\) junction need not do so. There is no full Collatz proof in this argument.

## The fixed-source limit of a linear absorber

A counted pair is absorbed when its states and accumulated odd counts agree at the same shortcut date. Weaver's linear absorber theorem constructs a label word of length \(O(g+\log(2+|D|))\) from each live row \((g,D)\). The word specifies one residue of the canonical base modulo a power of two. After a native prefix of length \(L\) at a given ordinary source \(a\), replacing \(a\) by \(a+2^L u\) changes each arm's endpoint by a power of three times \(u\) for the usual adjacent pair. Hence a prescribed absorber class at that boundary imposes one class on \(u\). The given source has \(u=0\). [Weaver, v2, Theorem 1 and §3](https://rstation.ai/problems/collatz/papers/81)

The obstruction persists with a **three-tick** absorber, an ordinary positive limiting source, and arbitrarily long exact prefixes from that very source. Take \(L=2r\) for \(r\ge1\), choose \(u_r=1\) for odd \(r\) and \(3\) for even \(r\), and put \(a_r=1+2^L u_r\). The pair \((a_r,a_r+1)\) has the first \(L\) native parities of \((1,2)\) on the respective arms. Both counts are \(r\) at that date, and the exact endpoints are
\[
             x_r=1+3^r u_r,\qquad x_r+1=2+3^r u_r .
\]
Here \(x_r=8v+4\) for an integer \(v\ge0\). The two paths from \(8v+4,8v+5\) go through \(4v+2,12v+8\), then \(2v+1,6v+4\), then both reach \(3v+2\) with one additional odd step each. All clocks have the same three-step extension. Yet \(a_r\to1\) in \(\mathbb Z_2\), and the literal pair \((1,2)\) interchanges at each step forever. It never has equal states at a common date. In particular even this constant-cost supply on positive lifts gives no synchronized contact on its own ordinary limit. Both limiting states belong to the standard cycle. The example addresses the fixed-source inference only.

For (1) on a hypothetical bad source \(a\), one still needs the matching past and future at the **same actual phase** \(T^j(a)\), with the required determinant and height. Merger of different ordinary lifts at later dates gives neither these incoming and outgoing words nor the needed bound at that phase. No such incidence is established for an unrestricted bad source.

[Exact finite control](check_mixed_contacts.py) · [Execution report](../../../reports/astra-closure-20261130/explorer_e/mixed_contacts.json)

Normal and optimized Python produced identical receipts for 2,464 anchored rational comparisons, 644 positive CRT pairs through 222,824 native arm ticks, three full rational cell laps, and 128 positive lifts of the fixed pair through native prefix lengths up to 256. The numerical count row has only one initial expanding cell at the specified rounding. Its seam lies above its least boundary in all three samples, illustrating why the minimum proof requires sufficiently late rows. These replays check the identities and the construction; the asymptotic estimates have written proofs.
