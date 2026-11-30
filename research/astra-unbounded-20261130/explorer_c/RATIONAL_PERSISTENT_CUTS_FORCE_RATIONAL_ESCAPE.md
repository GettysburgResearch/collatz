# A rational persistent cut forces a positive rational escape

PR182 already proves the central two-sided rational control criterion, including the case of different cycles, the asynchronous balancing of their grades, the ternary coset, and the subsequent ordinary merger. Its proof also excludes all higher pure triadic denominators. The proof here independently reconstructs that result. The eventual positive-escape formulation uses the elementary monotonicity of a signed control while it lies strictly between −1 and zero. The accompanying finite census verifies specific controls for 745 primitive necklaces through period 24. [Earlier proof, §§1–3](https://github.com/GettysburgResearch/collatz/blob/4f226f3b278ffe4559110a6ca952ff4a7c56ceba/research/high-variance-closure-20261124/ordinary-arithmetic/PERIODIC_BOUNDARIES.md). A second earlier pass also obtained the whole-side positive rational-escape consequence and checked 31,041 necklaces through raw period 36, excluding every possible nonexceptional rational address in that range. The present 745-necklace calculation supplies independent certificates from two explicit cycles for each class it covers. Its exclusion range is contained in the earlier range. [Earlier complete period-36 census and rational-escape consequence](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md).

Let \(T(x)=x/2\) at a binary even value and \(T(x)=(3x+1)/2\) at a binary odd value. On ordinary rationals of odd denominator the binary parity is the parity of the reduced numerator. Let \(f\) be any binary \(T\)-invariant coloring of **positive ordinary integers**. Above an edge with different endpoint colors the doubled endpoints keep their colors. Exactly one of its two dyadic children is unlike, with the original orientation. Iterating selects a positive real address and a specified system of brackets at each binary depth. An initial finite prefix rescales the address by a power of two when the current integer brackets are used as coordinates.

**Theorem.** Suppose such an address is rational. After removing the binary factors of its denominator write it as \(p/q>0\), in lowest terms with \(q\) odd. If \(q\notin\{1,3\}\), a positive rational of odd denominator has a raw shortcut orbit tending to \(+\infty\). More precisely, \(q\) must have a prime factor other than three. For at least one of the two sides, **every** signed control in the following finite list has an eventually positive orbit tending to \(+\infty\):
\[
 \mathcal L=\{-s/q:s\in p\langle2\rangle\bmod q\},\qquad
 \mathcal R=\{(q-s)/q:s\in p\langle2\rangle\bmod q\}.                 \tag{1}
\]
Here \(1\le s<q\) is the least positive representative. A factor of \(q\) prime to six remains in every reduced denominator. A rational escape would consequently be an auxiliary mathematical consequence of the ordinary integer cut. No rational boundedness conjecture is assumed. Independently, a finite certificate below excludes all primitive binary periods from three through 24. The shorter periodic possibilities are precisely the nonterminating denominator-three case and the two specified expansions of a dyadic endpoint.

## Positive integer lifts of the two sides

For \(q>1\), the brackets at depth \(n\) have integer endpoints
\[
 x_n=2^np/q-s_n/q,\qquad y_n=2^np/q+(q-s_n)/q,\qquad s_n=2^np\bmod q .
\]
For all sufficiently large \(n\), \(f(x_n)\) is the left color and \(f(y_n)\) is the opposite right color. Each residue in (1) occurs on a fixed progression of times. The two progressions we use may be different. For its own control \(c\), the corresponding **positive integer** \(z_n=2^np/q+c\) has the first \(n\) binary branches of \(c\), since their initial difference has binary valuation at least \(n\). The affine formula at that exact clock is
\[
 T^n(z_n)=3^{Q_n(c)}p/q+T^n(c),                                      \tag{2}
\]
where \(Q_n\) counts odd departures. The right side is a positive integer with the specified color. The possibly signed rational \(T^n(c)\) alone receives no ordinary color.

Suppose one control from **each** side eventually reaches a nonzero cycle. Choose \(n_i\) on its corresponding progression after cycle entry. Choose \(\ell_i\) divisible by its raw period and by the period of \(2\bmod q\). In each additional \(\ell_i\) ticks the recurrent phase stays fixed and the odd count increases by \(A_i>0\). A cycle with only halvings is zero. Replace the two strides by \(A_2\ell_1,A_1\ell_2\), respectively. Both odd counts then increase by \(E=A_1A_2\) for each unit increment of a common parameter \(k\ge0\).

Choose the row with smaller initial odd count \(b\) as the first. Formula (2) gives opposite-colored integer sequences
\[
       X_k=(3^{b+Ek}p+u)/q,\qquad Y_k=3^dX_k+D,\qquad d\ge0.          \tag{3}
\]
Here \(d\) is the difference of the two initial odd counts and \(u/q\) is the first recurrent phase. The constant \(D\) is integral since \(Y_0,X_0\) are integers. This balances different periods, different odd counts, different signs of recurrent controls and different starting dates.

Restrict to \(k=2j\). Write \(a=3^{2E}\), \(v=v_2(a-1)\ge3\). For every \(m\ge0\), \(v_2(a^{2^m}-1)=v+m\), by factoring successive differences of squares. Thus modulo \(2^h\) the nonnegative powers of \(a\) exhaust the subgroup of units \(1\bmod 2^v\). Multiplication by \(3^b p/q\) and translation by \(u/q\) show that \(X_{2j}\) visits every binary cylinder inside
\[
                         X_0+2^{v+v_2(p)}\mathbb Z_2.                 \tag{4}
\]
Every prescribed finite residue there is realized by arbitrarily large **ordinary** \(j\). The construction below gives a cylinder inside (4) where \(X,3^dX+D\) reach the same integer. Applying it in (3) contradicts their colors.

For example, the pair word \(\mathtt{10|11}\) represents \(11/15\). Its lower control \(-11/15\) reaches \(3/15\) after four ticks, on a three-tick loop with one odd departure. Its upper control \(4/15\) reaches \(57/15\) after eight ticks, on a five-tick loop with three odd departures. Both correspond to \(n=0\bmod4\). Strides 12 and 20 have odd counts 4 and 12, respectively. One can take actual strides 36 and 20, both contributing 12 odd steps. The two cycles are disjoint.

## A merger cylinder inside every prescribed prefix

This controlled suffix is the deterministic merger construction of Weaver 81, Theorem 1, which also proves an explicit budget. We include the finite algorithm to avoid a probabilistic hypothesis. After any binary prefix of length \(h\) of an input \(x\), the two endpoints after \(h\) steps are affine in the remaining variable with slopes \(3^{Q_h(x)}\) and \(3^{d+Q_h(3^d x+D)}\). Their intercepts are integers on ordinary residue representatives. Choose as base \(X\) the endpoint of smaller current slope, swapping arms as necessary. Then the pair is \(X,3^sX+C\), \(s\ge0\), \(C\in\mathbb Z\). Since the slope of the base in the fresh variable is an odd unit, at every later step either base parity is available. A choice consumes one fresh bit. The following updates use the actual raw map on both arms.

- While \(s>0\), an even nonzero \(C\) permits even/even steps reducing \(C\) to its odd part at fixed \(s\). If \(C=0\), choose odd/odd to create \((1-3^s)/2\ne0\). At odd \(C\), take the base odd and the high arm even. The new pair has lead \(s-1\) and offset \((C-3^{s-1})/2\). Finitely many such reductions bring \(s\) to zero.
- At \(s=0\), swap to \(C\ge0\). Zero gives identical current values and equal effective grades. Strip an even nonzero offset by even/even. For an odd positive \(C\), take the base even, which makes the other odd. The new pair has lead 1 and offset \(C_1=(3C+1)/2>0\). Strip its factors of two and take the base odd and the high arm even. Now the two grades again agree and their difference is \((\operatorname{oddpart}(C_1)-1)/2<C\). Strict descent terminates.

This proves dense open counted fusion for every integral row \(x,3^d x+D\). Weaver's bound from a state \((s,C)\) is \(2s+3\lfloor s/2\rfloor-\operatorname{popcount}(\lfloor s/2\rfloor)+7\operatorname{bitlen}(|C|+3^s)+3\) further ticks. [Weaver 81, Theorem 1](https://rstation.ai/problems/collatz/papers/81).

## Extracting genuine positive rational divergence

The only rational predecessors of a rational \(y\) are \(2y\) and, when valid, \((2y-1)/3\). Thus every rational eventually hitting zero has reduced denominator a power of three. Under forward steps on denominator \(q\), only factors of three can cancel, since \(\gcd(3p+q,q)=\gcd(3,q)\) when \(\gcd(p,q)=1\). If \(q\) has a prime other than three, none of (1) can hit zero. If some control on each side were bounded, finiteness of the intersection of \(q^{-1}\mathbb Z\) with a bounded interval would give a nonzero cycle on each side, contradicting (3)–(4). Indeed a nonperiodic path in that lattice visits any bounded interval only finitely often. A negative initial control here lies in \((-1,0)\). While nonpositive its images stay in \((-1,0]\). Once positive it stays positive. This proves the signed-to-positive and divergence assertions in (1).

Finally, every nonconstant eventually periodic binary address has, after a phase choice, a period tiled by \(\mathtt{10},\mathtt{11}\). In particular its binary period is even and \(\mathtt{00}\) never occurs in its recurrent word. This is the prior forbidden-factor lemma, which follows from exact finite counted mergers. Hence every binary fractional part \(\{2^n p/q\}\) of the eventual rational cycle is at least \(1/4\). If \(q=3^a\), \(a\ge2\), its residue orbit contains 1. Indeed \(2\) has order \(2\cdot3^{a-1}\bmod 3^a\), since \(v_3(4^{3^h}-1)=h+1\) by cubing. The residue 1 gives fractional part \(1/q<1/4\), a contradiction. For denominator three the left controls \(-1/3,-2/3\) hit zero, while \(1/3,2/3\) eventually reach the positive 1 cycle. At a dyadic address one of the two lifts is itself exactly the scaled center with control zero. In both cases its odd count never increases, so the two-row balancing argument has no positive stride \(E\). [Earlier forbidden binary factors](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md).

## Finite period certificate

A primitive periodic string in the pair alphabet \(\mathtt 0\mapsto\mathtt{10}\), \(\mathtt 1\mapsto\mathtt{11}\) of length \(m\ge2\) has raw binary period \(2m\). The presence of at least one zero and the fixed parity of every zero force any period to be even, and primitivity of the pair word gives the rest. Cyclic rotations of these pairs exhaust the possible phase-normalized equivalences. Finite preperiods and integer shifts only choose a representative of the same orbit when the binary denominator has been removed. For each representative the certificate contains the reduced positive fraction for the periodic tail, the two chosen initial signed numerators, and the exact entry, nonzero recurrent numerator, raw period and number of odd steps in each rational cycle. An independent verifier enumerates every binary pair string of each length, constructs its rotations and minimal period, computes its exact reduced fraction, then replays the claimed cycles with reduced signed fractions. It checks that each entry is the first recurrent phase and each stated period the first return.

All 745 primitive necklaces of pair lengths 2 through 12 pass, covering every primitive binary period from three through 24 allowed by the prior language. The 1,490 witnesses have first entry at most 1,589 raw steps and cycle length at most 5,698. [Certificate constructor](check_rational_boundary_cycles.py) · [Independent exhaustive replay](verify_rational_boundary_cycles.py) · [Complete rational witnesses](../../../reports/astra-unbounded-20261130/explorer_c/rational-boundary-certificates.json) · [Replay summary](../../../reports/astra-unbounded-20261130/explorer_c/rational-boundary-replay.json).
