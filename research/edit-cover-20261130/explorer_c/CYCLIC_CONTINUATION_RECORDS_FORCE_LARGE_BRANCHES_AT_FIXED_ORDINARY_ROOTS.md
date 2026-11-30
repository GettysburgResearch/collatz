# Fixed positive inputs force large continuation intervals in every nonstandard alternative

Let \(U(n)=(3n+1)/2^{e(n)}\), \(e(n)=v_2(3n+1)\), on odd positive integers. At odd depth \(q\ge1\) there is one all-odd maximum-offset word \(W_q(r)\) for each unit terminal residue \(r\bmod3^q\), written **in forward order**. Its value \(B_q(r)\) is the inverse offset \(\sum_{i=1}^q3^{i-1}2^{-E_i}\), where \(E_i\) are partial totals in the reverse, outward order. Congruence modulo \(3^q\) exactly specifies which positive exponent words are legal. All such words give genuine positive integer trajectories at a positive odd representative of the residue. Ties are impossible: at that representative equal rewards give odd leaves differing by a power of two, hence the same leaf and word. [Exact physical optimizer](POLYNOMIAL_PHYSICAL_OFFSET_OPTIMIZER.md) · [Prefix closure and word counts](../explorer_b/LINEAR_CLOCK_OFFSET_WITNESSES.md).

**Continuation theorem.** The forward exponents that may be appended to \(W_q(r)\) while remaining optimal at depth \(q+1\) are precisely \(1,\ldots,2d_q(r)\), possibly an empty set. The integer \(d_q(r)\) has an exact one-dimensional cyclic record formula below. The following assertions refer to the **canonical** word \(W_q(U^q x)\) at the native root, even if the history of the supplied \(x\) did not itself maximize.

- If \(x\) enters the standard cycle, then \(d_q(U^q x)=2\) for every sufficiently large \(q\).
- If any other positive cycle exists, one fixed odd source on such a cycle satisfies \(d_q(U^q x)\ge3\) infinitely often, with a stronger lower bound depending on the least nonstandard cycle state.
- Assume there are at most finitely many positive cycles. If any positive orbit escapes, then some one fixed escaping odd \(x\) and an absolute \(c>0\) satisfy
  \[
                   d_q(U^q x)>c\log(U^q x)
  \]
  infinitely often. The constant depends only on an ordinary simple-orbit sparsity exponent. These roots are literal small positive representatives: \(U^q x+1\le(3/2)^q(x+1)\), so \(U^q x<3^q\) for all sufficiently large \(q\).

Consequently the Collatz conjecture is equivalent to the assertion that **every fixed ordinary odd positive** \(x\) eventually has at most four allowed next exponents on this native diagonal. The cycle conclusion first excludes every additional cycle under the asserted upper bound, so the finite-cycle qualification in the escape theorem leaves no gap in the equivalence. Establishing that upper bound is open.

## One full ternary cycle computes every continuation

At depth \(q\) put \(V(r)=1+3B_q(r)\) on units and \(V(r)=0\) on nonunits modulo \(M=3^q\). Write \(R(r)=4r+1\) on these residues. This permutation is one full cycle: \(3R^j(r)+1=4^j(3r+1)\), and \(4\) has order \(3^q\) modulo \(3^{q+1}\), for example by \(v_3(4^{3^t}-1)=t+1\). The positive score of the proposed extension by \(e\) at its new terminal is \(2^{-e}V(r)\). Every other first outward gap there has the form \(e+2j\ge1\); the corresponding next root is \(R^j(r)\bmod M\), and after maximizing the remaining \(q\) positions its score is \(2^{-e}4^{-j}V(R^j r)\). Nonunits represent an absent branch.

Writing \(r_i=R^i(r_0)\), \(i\in\mathbb Z\), mark index \(i\) when \(V(r_i)>0\) and \(4^{-i}V(r_i)\) is larger than every future value \(4^{-k}V(r_k)\), \(k>i\). The future supremum is attained. Comparisons tying at a positive maximum would give distinct maximizing words at one positive terminal and are impossible. The marks repeat with period \(M\). An unmarked residue has no continuations. At a marked residue \(r_i\), \(d_q(r_i)=i-i_-\) where \(i_-\) is the preceding mark. Indeed, permission for \(e=2b+1\) or \(2b+2\) asks that index \(i\) win on the entire half-line from \(i-b\). This holds exactly when \(i-b>i_-\). Consequently there are exactly \(2M\) children over the whole previous level, with their actual next exponents retained.

For a whole-table algorithm set \(P(r)=\max_{j\ge0}4^{-j}V(R^j r)\). Start at any global maximum of \(V\), whose own value wins, and scan one tour backwards using \(P(r)=\max(V(r),P(Rr)/4)\). For \(a=1,2\), the new unit \(s=(3r+1)2^{-a}\bmod3^{q+1}\) has \(B_{q+1}(s)=2^{-a}P(r)\). The pairs \((r,a)\) give each new unit exactly once. One can store the maximizing previous residue and appended exponent by tracking the distance to its winning mark. Thus all levels through \(q\) take \(O(3^q)\) arithmetic operations in total. The [linear optimal-clock bound](LINEAR_OPTIMIZER_CLOCKS_AND_A_FIXED_ORDINARY_CORE.md) bounds dyadic bit lengths by \(O(q)\). At a supplied single positive root the [polynomial optimizer](POLYNOMIAL_PHYSICAL_OFFSET_OPTIMIZER.md) avoids this whole-table cost.

Large intervals are rare under uniform ternary residues. For \(1<p<2\) let \(G_i(r)\) be the largest gain \(3^i2^{-S}\) among its legal depth-\(i\) words, zero if absent. Each positive exponent tuple occupies one of \(3^i\) terminal classes, giving
\[
 \mathbb E G_i^p\le [3^{p-1}/(2^p-1)]^i.
\]
The bracket is strictly below one since \(\log(2^p-1)\) is strictly concave and equals \((p-1)\log3\) at both endpoints. Each word has offset at most \(\sum_{i\le q}G_i/3\). Minkowski gives a uniform \(L^p\) bound on \(V\). For \(d\ge D\ge3\), one of the two residues \(R^{-(D-1)}r,R^{-(D-2)}r\) is a unit and has value at least one. Its discounted backward comparison gives \(V(r)\ge4^{D-2}\). Thus \(\Pr(d_q\ge D)\ll_p 4^{-pD}\), putting \(d_q=0\) off the units. This is a ternary counting statement. The fixed positive source results below use actual trajectories instead.

## Removing an artificial final division

Consider a late native odd state \(r=U^{q-1}x\), the next odd valuation \(e=e(r)\), and any intermediate positive raw state
\[
                   S=(3r+1)/2^p,\qquad 1\le p\le e .
\]
For all large \(q\), the canonical winner at the next odd root is obtained by appending \(e\) to \(W_{q-1}(r)\). Indeed the winning physical source on the native diagonal has stabilized, and its actual tail agrees with the native tail. The interval formula then gives the same assertion for every \(p\le e\) at the unit residue of \(S\), including even integer \(S\). Denote this score by \(B_q(S)\). At a positive even terminal a legal outward gap still gives a positive odd source and a true shortcut path ending at that even terminal, with its last valuation partly traversed. Equivalently, any better word at this intermediate state could append the actual remaining $e-p$ zero bits. Its score would be multiplied by $2^{-(e-p)}$, strictly beating the winner at the next odd endpoint. This directly authenticates the use of the complete residue-table maximum at the even state. [Native diagonal stabilization](NATIVE_DIAGONAL_STABILIZATION_AND_A_POSITIVE_RATIONAL_CONTROL.md).

Choose \(L>v_2(S)\) with \(L<q\) and \(p+L>2d_{q-1}(r)\). Appending \(p+L\) fails, so some ternary-legal word at the virtual dyadic terminal \(S/2^L\) has strictly larger score than \(2^{-L}B_q(S)\). The maximum itself is calculated at the unit residue modulo \(3^q\) of this rational terminal. Read its last \(L\) raw letters in forward order as \(v\), with \(t\) odd letters and usual affine numerator \(C_v\), \(0\le C_v\le3^L-2^L\). Its preceding state is
\[
                       u=(S-C_v)/3^t.                                  \tag{1}
\]
It is an ordinary integer. The true ternary congruences ensure every reverse intermediate state belongs to \(\mathbb Z[1/2]\); each reverse raw step removes one power of two from the denominator until it is integral, and further reverse steps stay integral. Only the last \(L\) letters may have been applied at invalid physical parities. If \(S>3^L\), then \(u>0\), so reversing the remaining letters from \(u\) gives a genuine positive ordinary path. Its forward start is odd and its normalized intercept is some \(b\ge0\). The full virtual score is \(2^{-L}(3^t b+C_v)\). In particular
\[
                     \frac bu>\frac{B_q(S)-C_v}{S-C_v}.                 \tag{2}
\]
One must have \(t\ge1\): otherwise \(u=S\) and the actual preceding word of unchanged odd depth would strictly beat the actual maximum at \(S\). Its last prefix has at least one odd edge since \(q>L\), and is an allowable positive-gap word. This gives a physical descent by a power of three with controlled additive error even though the tested extension itself has a nonintegral terminal.

## Standard and other cycles

At root \(1\) one has \(B_q(1)=1-(3/4)^q\). The repeated cycle attains this value; the [standard residue minimum](PROTECTED_DYADIC_TOWERS_CLASSIFY_ALL_POSITIVE_FATES.md) proves optimality. The root is marked because its true exponent-two continuation wins. Since \(R^{-1}(1)=0\) is a nonunit and \(R^{-2}(1)=-1/4\) is a unit, its continuations include 3 and 4, but 5 fails: the backward comparison at distance two is at least 16, while \(V(1)<4\). This proves \(d_q(1)=2\).

If a nonstandard cycle exists, let \(h\) be the least raw state among all such cycles. It is odd; write \(r\) for its preceding odd cycle state and \(e=e(r)\). Fix \(L\) with \(3^{L+1}<h\). At successive native visits to \(h\) from the fixed cycle source \(r\), the canonical offsets \(B_q(h)\to h\) by the genuine repeated positive cycle, whose homogeneous multiplier per lap is strictly below one. If the continuation \(e+L\) fails infinitely often, (1)–(2) give on a subsequence a fixed \(t\ge1,C_v,u\) where \(2<u<h\), and positive paths to \(u\) with \(b/u\to1\). By minimality \(u\) lies on no positive cycle. Every path into a noncyclic \(u\) has distinct states. Its true correction product \(1-b/u\) is bounded below by an absolute positive constant by the ordinary simple-path estimate. This contradiction proves \(2d_{q-1}(r)\ge e+L\) at all sufficiently late such visits. The finite checks through 243 alone permit \(L=4\) and yield \(d_{q-1}(r)\ge3\). [Simple-path reciprocal estimate](../explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md) · [Finite check](check_continuation_records.py).

## A finite closed family of actual escaping spines

In an escaping component \(C\), write \(F(n)=n/H(n)\) using the finite ordinary corrected height. For a true path from \(y\) to \(u\) with forward intercept \(b\) one has \(1-b/u=F(y)/F(u)\), and \(F(n)\to1\) along each escaping forward orbit. Define
\[
                         \alpha_C=1-\inf_{n\in C}F(n)>0.                \tag{3}
\]
Here the infimum includes nonunit positive sources. For each \(\eta_0>0\) only finitely many escaping components have \(\alpha_C\ge\eta_0\). In each such component there is a source with \(F<1-\eta_0/2\). Its entire future cannot avoid every sufficiently large, effectively bounded finite initial interval: simple positive trajectories have uniformly vanishing reciprocal correction above a large physical cutoff. Hence each component contains a member of the same fixed finite interval. [Finite physical-core argument](LINEAR_OPTIMIZER_CLOCKS_AND_A_FIXED_ORDINARY_CORE.md).

Assume at least one component escapes. Choose \(\eta>0\) such that at least one escaping component has \(\alpha_C>\eta\) and none has \(\alpha_C=\eta\), using this local finiteness. In each of the finitely many components with \(\alpha_C>\eta\), select one fixed odd \(x_C\) with \(1-F(x_C)>\eta\). A finite positive margin works simultaneously for these choices. Let \(\mathcal S\) be the union of their full forward **raw** trajectories. The native forward intercept divided by its terminal \(S\) tends to \(1-F(x_C)\), and the maximum \(B_q(S)/S\) is at least the native value.

Suppose at every selected \(x_C\), for every sufficiently late odd root \(r=U^{q-1}x_C\), one had \(d_{q-1}(r)\le c\log r\). Take an absolute \(0<\theta<1\) for which any distinct-state positive orbit has \(O(X^\theta)\) members up to \(X\). The elementary dyadic-octave packing suffices. Choose \(c=(1-\theta)/(16\log3)\). At any late raw state \(S=(3r+1)/2^p\) of the selected spines, \(p\le e(r)\le 2d_{q-1}(r)\). Set \(L=2\lfloor c\log r\rfloor+2\). Then \(L>v_2(S)\), \(p+L>2d_{q-1}(r)\), and \(L<q\) for large \(q\) since \(r+1\le(3/2)^{q-1}(x_C+1)\). Moreover \(\log S\ge(1-2c\log2)\log r\). Hence, eventually uniformly over the finite family,
\[
          3^L\le S^\gamma,\qquad \gamma=(1-\theta)/2<1-\theta.
\]
The strict numerical slack follows from \(2c\log3/(1-2c\log2)<\gamma\). Equations (1)–(2) now give an ordinary path into \(u\) with relative intercept \(b/u>\eta\) by a fixed margin, and
\[
     S=3^t u+C_v,\qquad t\ge1,\quad 0\le C_v\le S^\gamma,\quad
                         u\ge\tfrac12 S^{1-\gamma}.                     \tag{4}
\]
If there are only finitely many positive cycles, \(u\to\infty\) excludes their states. Therefore the actual prefix to \(u\) is simple. Its correction gives some bounded physical state on that prefix, uniformly by the same simple-path estimate. Thus \(u\) lies on one of finitely many fixed ordinary forward orbits. Fixed cyclic-basin sources among those have finite forward sets and may be discarded at large \(u\). For any other such prefix in escaping \(C'\), (3) and \(F(u)\le1\) give \(\alpha_{C'}\ge b/u>\eta\). Its component belongs to the selected family. Each of the finitely many bounded sources in that family coalesces at a finite ordinary date with its selected spine; all sufficiently large states on these finitely many paths therefore lie in \(\mathcal S\). This proves (4) with \(u\in\mathcal S\) for every sufficiently large \(S\in\mathcal S\). The finite-cycle hypothesis matters at exactly this step, since a long repeated lap need not meet the simple-path cutoff.

## Sparse integer orbits cannot sustain this division rule

Fix an arbitrarily large physical cutoff \(X\). Repeatedly apply (4) to a member \(S>X\) until the first member \(u\le X\). Each reduction divides the state by at least three. At a step from \(w>X\), the circular base-three logarithm changes by at most \(O(w^{\gamma-1})\): factor \(3^t\) in (4) and use \(C_v/w\le w^{\gamma-1}\). Reading the previous states backward they grow by at least three, so the cumulative circular discrepancy is \(O(X^{\gamma-1})\), uniformly in the original state. There are only \(O(X^\theta)\) terminal members of \(\mathcal S\) up to \(X\), since this is a fixed finite union of simple positive trajectories. All the base-three significands of the unbounded tails would consequently be contained in a finite union of closed circle intervals of total length \(O(X^{\theta+\gamma-1})<1\) for sufficiently large \(X\).

On a genuine raw escaping spine,
\[
 \log_3 T^N(x)=\log_3 x-N\log_3 2+q_N+
             \sum_{i<N:\ T^i x\text{ odd}}\log_3(1+1/(3T^i x)).
\]
The last term converges, by the simple-path reciprocal sum. Modulo one this is an irrational rotation plus a convergent perturbation, so every tail is dense on the circle. This contradicts the finite interval cover. The significand density itself is an earlier ordinary-orbit result; the extraction here uses it after authenticating the smaller states on a fixed finite union of physical spines. [Leading digits and prior base-two/base-three results, Weaver 203 §2](https://rstation.ai/problems/collatz/papers/203).

Thus some one fixed \(x_C\) violates the proposed logarithmic bound infinitely often. This proof does not convert those many eligible valuations into many futures of the same integer: the supplied integer still has exactly one native next valuation. The remaining pointwise assertion is that the four-exponent bound eventually holds for every positive source.


## Exact finite replay

The [whole-table implementation](continuation_records.py) computes the marks and maximizing words using integer residues and exact rational scores. Its [replay](check_continuation_records.py) compares every unit residue through depth seven with the separately implemented polynomial physical optimizer, including the actual maximizing words. It also replays the integral prefix of each extracted path, checks every raw parity, and verifies (2) at both odd and even intermediate terminals. The [run receipt](../../../reports/edit-cover-20261130/explorer_c/continuation-records.txt) reports 2,186 table comparisons and 3,309 physical extractions. These checks cover finite instances of the two constructions. The all-fates theorem above uses the stated ordinary simple-path estimates and the written compactness and significand arguments.
