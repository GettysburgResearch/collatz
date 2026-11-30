# Simultaneous clock and odd-count separation on one entire positive inverse tower

The earlier crest theorem studies the same points \(3^hA-1\), proves finiteness of each counted crest class, and already uses homogeneous height on escape and the lap determinant on cycles. Its fixed-anchor companion gives a cyclic logarithmic clock lower bound. The two arms below attach an actual one-odd predecessor of \(A\) and optimize their simultaneous clock and count discrepancy over all genuine meetings. [Prior finite crest classes](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/FINITE_CREST_CLASSES.md) · [Prior cyclic fixed-anchor clock](https://github.com/GettysburgResearch/collatz/blob/95c572c0af668be6ada185d35a7ff1041e4e7588/research/astra-sixhour-20261127/transport/FIXED_FLOOR.md).

Fix an ordinary \(A\ge1\) coprime to three. For all \(h\ge1\) of the permissible parity \(2^h A\equiv1\bmod3\), set
\[
     x_h=(2^hA-1)/3,\qquad z_h=3x_h=2^hA-1,\qquad Y_h=3^hA-1 .
\]
The first arm takes one odd departure and then \(h-1\) halvings to \(A\). The second takes \(h\) odd departures to \(Y_h\). These are unbounded positive triples in which the first arm is an actual one-odd-step predecessor of the fixed target's odd part.

**Source-qualified unconditional consequence.** At no sufficiently late member of this family can a common state \(T^u x_h=T^v z_h\) have both \(|u-v|\) and \(|Q_u(x_h)-Q_v(z_h)|\) bounded by a prescribed constant. Here \(Q\) counts actual odd departures. This includes counted tripling fusion with its usual initial count offset of one. The restriction applies even at arbitrarily late common states. It is compatible with generic binary fusion and with positive-density families of \(p,3p\) having a counted common future that subsequently reaches a prescribed root. The one-step inverse tower here is a particular sparse ordinary family. [Weaver 124, pair and block estimates](https://rstation.ai/problems/collatz/papers/124) · [Freelan 232, prescribed common target](https://rstation.ai/problems/collatz/papers/232).

## When the fixed positive source escapes

If \(A\) belongs to an escaping component \(C\), so does \(x_h\), at fixed absolute grade \(b(A)-1\). Along the \(h\)'s for which \(z_h\) belongs to \(C\), the reflected-tower theorem gives \(|b(z_h)|\to\infty\). At any actual common state,
\[
                       Q_u(x_h)-Q_v(z_h)=b(z_h)-b(x_h).
\]
Hence the absolute odd-count discrepancy tends to infinity, uniformly over all choices of common states. Also the ordinary positive simple-path correction \(\Lambda\,n/(T^s n)\), with slope \(\Lambda=3^{Q_s(n)}2^{-s}\), is in \([c,1]\) for both arms, with an absolute \(c>0\). Since \(z_h=3x_h\) and the terminal value is shared, taking the ratio gives
\[
            (u-v)\log 2-(Q_u(x_h)-Q_v(z_h))\log3 = O(1).
\]
Therefore the absolute raw-clock discrepancy tends to infinity as well. In particular there are no physical common states at equal raw times for large \(h\), regardless of the odd counts. Other components of \(z_h\) yield no common state. [Ordinary rank order and reflected-tower proof](WELL_ORDERED_ORDINARY_RANK_SPECTRUM.md) · [Simple-path uniform reciprocal packing](https://rstation.ai/problems/collatz/papers/28/v3).

## When the fixed positive source eventually cycles

Let the eventual positive cycle have raw length \(\ell\), with \(q\ge1\) odd departures per lap, and fix any one phase \(a\). The lap affine map at \(a\) has positive intercept, so \(3^q/2^\ell<1\). Suppose \(Y_h\) reaches \(a\), exactly the condition that the two arms have a common positive state. For any such meeting write \(d=u-v\) and \(g=Q_u(x_h)-Q_v(z_h)\). With \(\tau_a\) the first raw arrival at \(a\),
\[
          qd-\ell g=(\ell\log_3 2-q)\tau_a(Y_h)+O_A(1).               \tag{1}
\]
The value on the left is *exactly* the same at all possible meetings for that \(h\). The minimum joint discrepancy satisfies
\[
 \min_{T^u x_h=T^v z_h}\max(|u-v|,|Q_u(x_h)-Q_v(z_h)|)
      =\frac{\ell\log_3 2-q}{\ell+q}\,\tau_a(Y_h)+O_A(1).              \tag{2}
\]
In particular it grows at least linearly in \(h\) along these indices, since a positive shortcut decreases a value by at most a factor two at each date and \(\tau_a(Y_h)\ge\log_2(Y_h/a)\). If \(Y_h\) is in another component, the minimum is over no meeting and the preceding restriction holds vacuously. Under full Collatz convergence the formulas apply at every allowed \(h\), with \((\ell,q)=(2,1)\).

To prove the formulas, advance both arms identically from a common state to \(a\). The differences \(d,g\) persist. Any change of the selected visit of either arm to \(a\) changes \((d,g)\) by a multiple of \((\ell,q)\). Independent further laps realize every multiple. Thus \(I_h=qd-\ell g\) is independent of the meeting, and every point of the same lap translate realized at \(a\) is available even if the two visit clocks differ.

Let \(t_0,e_0\) be the first clock and odd count from \(A\) to \(a\), and \(t,e\) the corresponding data from \(Y_h\). Using the two specified \(h\)-step prefixes gives exactly
\[
 I_h=q(t_0-t)-\ell(1+e_0-h-e)
     =\ell h+\ell e-qt+O_A(1).
\]
The path before a first visit is simple; otherwise it could never make that first arrival. Its finite correction satisfies \(3^eY_h/(2^t a)\in[c,1]\) by the same reciprocal estimate, including any initial even tower. Consequently \(e=t\log_3 2-h+O_A(1)\), giving (1). The minimum sup norm on the real line \(qd-\ell g=I_h\) is \(|I_h|/(q+\ell)\), attained at \((I_h/(q+\ell),-I_h/(q+\ell))\). An available translate point at \(a\) lies within \(\max(\ell,q)/2\) in sup norm by rounding its lap parameter. This proves (2), using positivity of the leading coefficient at large \(h\).

The dichotomy uses no assumption of full Collatz convergence. It does use the source-qualified reciprocal packing bound, and for an escape uses the existing corrected positive height. The critical difference from a binary-Haar coupling is the unconditional quantifier in the fixed **ordinary** target \(A\).

[Exact finite examples and original clock discrepancies](../../../reports/astra-unbounded-20261130/explorer_c/anchored-tripling-check.json) · [Replay](check_anchored_tripling.py). The finite replay independently traverses the actual arms to their observed standard cycle, enumerates all common preperiodic states and the two complete cycle-visit lattices, and checks the exact invariant and its lattice rounding bound. Its terminal checks concern only the listed finite inputs.
