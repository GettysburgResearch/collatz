# The sharp scale for simultaneous counted fusion of a Collatz block

**Priority correction.** PR222 already proves the sharp whole-block upper bound, capacity scale, ordinary transfer and the residual-lattice contraction and adjacent-grade argument below. Its adjoining paper already permits signed integer offsets, arbitrary real centers, and gives a stronger bound for sparse affine families. This note is an independent reconstruction and finite replay of those results. The proof of the lower half of (1) makes the existing elementary walk comparison explicit. [PR222, growing blocks](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md) · [PR222, mixed affine families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md).

**Source-qualified written theorem.** Let \(x\) be binary Haar, let \(D\ge2\), and start the shortcut map at all \(x+i,\ 0\le i<D\). Let \(\tau_D\) be their first common shortcut date with both identical states and identical accumulated odd-departure counts. There are absolute \(c,C>0\) such that for every integer \(N\ge0\),
\[
 c\min\!\left(1,\frac{\log D}{\sqrt{N+1}}\right)
 \le \Pr(\tau_D>N)\le
 C\min\!\left(1,\frac{\log D}{\sqrt{N+1}}\right).                    \tag{1}
\]
PR222's upper bound improves the fourth power of \(\log D\) in Weaver 124, Theorem 1. The lower bound follows from his earlier all-even/all-odd pair argument and elementary simple-walk survival. Thus the fixed-block tail capacity has order \(\log D\), and every fixed quantile in the interior of \((0,1)\) has order \((\log D)^2\), with the lower quantile assertion using the sharpened Brownian lower comparison in Weaver 124. For \(0<p<1/2\), \(\mathbb E\tau_D^p\asymp_p(\log D)^{2p}\) by integrating (1). No limit shape or optimal universal constant is asserted.

[Weaver, *Synchronization of growing Collatz blocks and selected references*, version 1, Theorem 1, equation (3), and deterministic lower comparison](https://rstation.ai/problems/collatz/papers/124/v1) · [Weaver, *Conditional clocks and source couplings for Collatz synchronization*, version 1, family lower bound](https://rstation.ai/problems/collatz/papers/13/v1)

## Affine families with prescribed initial counts

We reconstruct the affine version as well. For a common binary-Haar base \(x\), start a finite family at
\[
                      y_i=3^{g_i}x+c_i,\qquad g_i\ge0,\quad c_i\in\mathbb Z .
\]
Give arm \(i\) the initial effective odd count \(g_i\). At date \(t\) its effective count is \(a_i(t)=g_i+Q_t(y_i)\), where \(Q_t\) counts actual odd departures. Let \(G=\max g_i-\min g_i\). Subtracting the minimum from every grade and absorbing its power of three into the common Haar base sets \(\min g_i=0\). Let \(\tau\) be the time when every state and effective count agree. Fix \(0<\eta<1\) and remove duplicate initial pairs \((g_i,c_i)\). Then
\[
 \Pr(\tau>N)\le
 \min\!\left(1,\
  \frac{C_\eta\,[1+G+\log(2+\sum_i |c_i|^\eta)]}{\sqrt{N+1}}\right). \tag{2}
\]
In particular, the entire family \(0\le g_i\le G,\ |c_i|\le H\) has numerator \(O_\eta(1+G+\log(2+H))\). This follows by bounding the initial sum by \((G+1)(2H+1)H^\eta\) for \(H\ge1\). Arbitrary full-source selections inside the displayed family are permitted after taking its simultaneous good event.

The sole probabilistic Collatz input is Leen's scalar remaining-absorption bound. For a binary-Haar anchor \(z\), pair \(z,3^s z+d\) with initial count lead \(s\ge0\) on the second arm and integer \(d\), the probability of failing to agree in state and effective count after \(h\) further ticks is at most
\[
          C_\eta(1+s+|d/3^s|^\eta)/\sqrt{h+1}.                       \tag{3}
\]
The initial count offset aligns the two affine slopes at a counted merger. Equation (3) is the cited inequality for every canonical integer state; at equal counts exchange the two arms if necessary. The proofs here use this published bound as a written input.

[Leen, *Quantitative synchronization of Collatz trajectories*, §4, remaining time and exact cylinders](https://doi.org/10.5281/zenodo.23268755) · [Weaver 124/v1, §“Scalar inputs and a prefix estimate”, equation (3)](https://rstation.ai/problems/collatz/papers/124/v1)

## One contraction for all representatives together

On a fixed low-\(t\)-bit cylinder of \(x\), each actual state has the exact symbolic form
\[
             T^t(y_i)=3^{a_i(t)}2^{-t}x+R_i(t),\qquad R_i(0)=c_i.
\]
Here \(R_i(t)\) is an ordinary dyadic rational computed from the word. Its usual real absolute value is well defined even for a nonordinary Haar base. On branch \(b\in\{0,1\}\) the next offset is
\[
                         R'_i=(3^b R_i+b)/2.                          \tag{4}
\]
Keep one representative for each distinct pair \((a_i,R_i)\), for example the smallest initial index. Equal pairs are equal states with equal counts on the whole cylinder, and permanently agree after it. Write \(M_t\) for the number of representatives and \(U_t=\sum_{\rm reps}|R_i(t)|^\eta\).

For a fixed grade \(a\), the offsets of these representatives belong to one translate of the ordinary integer lattice. Indeed choose any sufficiently large positive integer \(x_0\) on the cylinder. Every evaluated state \(3^a2^{-t}x_0+R_i(t)\) at that grade is an integer. Distinct offsets give distinct integers. Thus for every constant \(A\ge1\),
\[
                  M_t\le (G+t+1)(2A+1)+A^{-\eta} U_t.               \tag{5}
\]
There are at most \(G+t+1\) possible grades, at most \(2A+1\) distinct offsets of absolute value at most \(A\) per grade, and each remaining offset pays more than \(A^\eta\) in \(U_t\).

Condition solely on \(x\bmod2^t\), which determines all representatives and every observed previous word. With \(x=r+2^t m\), the current value of each selected representative is an integer constant plus \(3^{a_i(t)}m\). Its next branch bit is individually fair because this slope is odd and \(m\) is fresh Haar. The branch bits of different representatives can be strongly dependent. By (4), subadditivity of the \(\eta\)-power, and removal of subsequent duplicates,
\[
 \mathbb E(U_{t+1}\mid x\bmod2^t)
 \le r_\eta U_t+c_\eta M_t,\qquad
 r_\eta=\frac{2^{-\eta}+(3/2)^\eta}{2}<1,\quad c_\eta=2^{-\eta-1}.
\]
The strict inequality follows from strict concavity of the power and the two slopes' mean one. Choose a fixed \(A=A_\eta\) with \(\kappa=r_\eta+c_\eta A^{-\eta}<1\). Substitution of (5) and iteration give
\[
       \mathbb E U_t\le \kappa^t U_0+C_\eta(G+t+1),\qquad
       \mathbb E M_t\le C_\eta(\kappa^t U_0+G+t+1).                  \tag{6}
\]
In particular at a deterministic \(t=\lceil C'_\eta\log(2+U_0)\rceil\) with sufficiently large \(C'_\eta\), the expected combined cost \(M_t+U_t\) is \(O_\eta(G+t+1)\).

## Joining adjacent grades

At that date, order the representatives by effective grade, breaking ties by index. Consider consecutive arms of grades \(a\le a+s\) with offsets \(R,R'\). Their states are \(z,3^s z+d\), with
\[
                d=R'-3^sR\in\mathbb Z,\qquad
                 |d/3^s|^\eta\le |R|^\eta+|R'|^\eta.                \tag{7}
\]
Integer membership again follows by evaluating one ordinary positive lift. After conditioning on the low \(t\) bits, \(z\) is a fresh Haar variable by the same odd-slope calculation. Consequently (3) applies to this pair even though its indices were selected using the full exposed history. If all successive pairs agree by the same additional horizon \(h\), the entire family agrees by then. Counted equality persists, so the pairs may merge at different earlier dates.

In the union bound, the \(s\)'s sum to the difference between the highest and lowest represented grades, at most \(G+t\). Each offset moment occurs at most twice. Therefore
\[
    \Pr(\tau>t+h\mid x\bmod2^t)
       \le C_\eta(M_t+G+t+2U_t)/\sqrt{h+1}.
\]
Use (6) and \(h=N-t\) for \(N\ge2t\). For smaller \(N\) the trivial bound gives (2) after increasing its constant. For the interval take \(g_i=0,c_i=i\); the initial sum is at most \(D^{1+\eta}\). This proves the upper half of (1).

For its lower half set \(a=\lfloor\log_2 D\rfloor\). The consecutive inputs contain both an all-even and an all-odd length-\(a\) word on each initial cylinder. They have count gap \(a\) at date \(a\). Weaver's deterministic comparison gives \(\Pr(\tau_D>a+h)\ge\Pr_a(\tau_0^{\rm walk}>h)\) for the simple symmetric integer walk; no more than one mixed move occurs per shortcut tick. Reflection and the central binomial estimates lower-bound the latter by \(c\min(1,a/\sqrt{h+1})\). For example reflection writes it as the binomial mass on the appropriate parity lattice in an interval of length \(2a\) centered within one of zero. Summing the atoms through a fixed multiple of \(\sqrt{h+1}\) gives the bound. At dates \(\le a\) the every-member block still contains opposite extreme grades at the respective date. This proves (1). The fixed-family capacity limit used for its order and the prior lower Brownian comparison are the source results quoted in Weaver 124.

## Exact ordinary cylinders and the remaining boundary

When every member joins by \(N\), the successful low-\(N\)-bit cylinder supplies literal common states and effective grades on **all** ordinary lifts with positive starting arms. Indeed equality of the effective grades makes the final affine slopes identical, and comparison of the surviving offsets gives an identity throughout the cylinder. For ordinary \(n\in(X,2X]\) the bad proportion is at most a constant multiple of the Haar bound if \(2^N\le X\), since each residue occurs at most \(X2^{-N}+1\) times. In particular for \(N=\lfloor\frac12\log_2 X\rfloor\) and \(\log D=o(\sqrt{\log X})\), all \(n,n+1,\ldots,n+D-1\) share the counted future by \(N\) for a fraction tending to one. The same upper transfer on prime \(n\) uses Brun–Titchmarsh on each odd class modulo \(2^N\) and the prime number theorem for the octave denominator. At this specified digit cutoff, the lower half of (1) transfers too for ordinary \(n\), with vanishing period-rounding error \(O(2^N/X)\). Thus logarithmic block length comparable to \(\sqrt{\log X}\) can already give a nonvanishing failed proportion.

The same conclusion for the complete positive affine family at common base \(n\) requires \(G+\log(2+H)=o(\sqrt{\log X})\). An odd multiplier common to all slopes preserves uniform binary residues. These conclusions control the entire adaptive list at once. They do not allow one to declare the actual low bits of a fixed positive integer random, nor to take a new unconditional union estimate after conditioning on a history that has already exposed those bits. A finite-defect invariant mark also agrees on every such block whose physical paths stay above its defect. Deciding what happens to an arbitrary original source still requires a low-height or ordinary-specific argument.

[Montgomery and Vaughan, *The large sieve*, Brun–Titchmarsh corollary](https://doi.org/10.1112/S0025579300004708) · [PR224, affine product slopes and the selected-date obstruction, at 897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/PRODUCT_ORBIT_DESCENT.md)

**Verification.** Explorer B independently reviewed the conditional argument against the scalar estimate. The [integer checker](check_family_fusion.py) audited 3,069 complete source cylinders, including signed initial offsets, 71,610 two-lift parity checks, 143,220 exact offset updates, 17,786 lattice bins, 32,654 adjacent-pair offsets, and 3,668 every-member extreme-grade blocks. Ordinary and optimized Python gave the same [recorded counts](../../../reports/astra-unbounded-20261130/explorer_a/family-fusion.json). These finite checks cover the symbolic arithmetic. The probability inequalities and the imported scalar theorem are written mathematics.
