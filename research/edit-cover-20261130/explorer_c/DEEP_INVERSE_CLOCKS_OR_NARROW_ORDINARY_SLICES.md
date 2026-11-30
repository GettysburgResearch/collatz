# Deep inverse clocks or narrow ordinary grade slices

Assume a positive escaping forward component exists. Write its corrected height as \(H(n)=h_*2^{p(n)}3^{g(n)}\), with signed integer exponents and a fixed reference height. Within this component equal corrected heights are precisely equal-clock, equal-odd-count common-future classes. We use \(n\le H(n)\le K n\), finiteness of bounded height sublevels and \(H(2n)=2H(n)\). At integer grade \(g\) let \(h_g=h_*2^{p_g}3^g\) be the least represented height. Every grade occurs, and its occupied heights are exactly \(2^j h_g\) for integers \(j\ge0\). Write \(C_{g,j}\) for the finite ordinary class of that height. Its members may have either parity when \(j>0\). [Height foundations](../explorer_a/DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md) and [one-extra-odd frontier](../explorer_a/ONE_EXTRA_ODD_AT_THE_NATIVE_DEADLINE.md).

**Written dichotomy.** At least one of the following holds in each such component.

1. For every integer \(L\ge1\), arbitrarily high positive grades have an actual odd source \(n\) with no larger counted sibling, such that at *every* positive or zero raw date \(t\), with \(z=T^t n\) after \(q\) odd departures, every positive inverse path of length \(s\) and odd count \(r\le q+L\) from \(z\) satisfies
   \[
                         2^{s-t}3^{q-r}\ge1.                 \tag{1}
   \]
   Every nonempty native prefix from every counted sibling of \(n\) has homogeneous gain strictly greater than one.
2. Constants \(c,\lambda,B>0\) and a grade \(g_0\) exist such that for every \(g\ge g_0,k,j\ge0\),
   \[
       h_{g+k}\ge c e^{\lambda k}h_g,\qquad
       C_{g,j}\subseteq [2^j(h_g-B),\,2^jh_g].              \tag{2}
   \]
   Under the translated-interval first-passage theorem cited below, absolute physical occupancy also obeys
   \[
                         |C_{g,j}|\le C 2^{(1-\delta)j}        \tag{3}
   \]
   with component-dependent \(C,\delta>0\), uniformly in both grade and dyadic excess.

The integer sources in the first alternative may depend on \(L\). For comparison, Paper 1 v3, Theorem 6 and Lemma 8 construct finite-window inverse-depth exclusions on changing positive sources using prescribed ternary congruences. Here (1) is uniform over all future dates on each supplied ordinary source, using its minimum-height property. [Paper 1 v3](https://rstation.ai/problems/collatz/papers/1/v3).

## Grade increments and suffix minima

Let \(d_i=p_{i-1}-p_i\), so \(h_i/h_{i-1}=3/2^{d_i}\). The first odd shortcut from a representative of \(h_{i-1}\) gives \(d_i\ge1\), since minimum classes consist of odd sources. Every odd unit \(u\) admits an odd unit inverse \(I_e(u)=(2^e u-1)/3\) with \(1\le e\le4\). The two matching-parity exponents in this range give distinct residues modulo nine before division and at most one yields a multiple of three. If an odd representative \(v\) at height \(h_i\) is a multiple of three, then \(4v+1\) is an odd unit of height \(4h_i\) because the two have the same next odd state with valuation gap two. Hence \(h_{i-1}\le 2^6h_i/3\), giving \(d_i\le6\).

The heights tend to infinity in both grade directions by properness. Distinct grades have unequal minima. Define \(k(G)\) as the unique index minimizing \(h_i\) for \(i\ge G\). If \(k(G)-G\) is unbounded as \(G\to\infty\), choose \(g=k(G)\) with \(g-G\ge L\) and take the largest member of \(C_{g,0}\) as \(n\). Any common-future inverse arm in (1) ends at a source \(y\) of grade \(g+q-r\ge g-L\ge G\), so \(H(y)=2^{s-t}3^{q-r}h_g\ge h_g\). At any nonempty native date the new grade is at least \(g\) and the homogeneous factor differs from one by unique factorization. This gives Alternative 1.

Otherwise choose an integer \(L\) bounding all sufficiently late waits. Call \(a\) a suffix record when \(k(a)=a\). Consecutive late records \(a<b\) satisfy \(b=k(a+1)\le a+L+1\), and \(h_b>h_a\). Thus their logarithmic gap is at least
\[
  \Delta=\min_{1\le l\le L+1}\operatorname{dist}(l\ln 3,\,\ln 2\,\mathbb Z)>0.
\]
Every grade is within \(L+1\) of a record and the logarithmic change per grade is uniformly bounded by \(1\le d_i\le6\). This gives the first estimate of (2), for example with \(\lambda=\Delta/(L+1)\) and a sufficiently small positive prefactor.

## Absolute widths

Put \(F(n)=n/H(n)\). Removing factors of two preserves \(F\). At odd departures, the odd map \(U(n)=(3n+1)/2^{v_2(3n+1)}\) gives
\[
                         F(U n)-F(n)=\frac1{3H(n)}.
\]
Along the forward orbit \(F\to1\) by the definition of corrected height as the limit of the normalized forward state. For an odd source of grade \(g\), the \(k\)-th future odd state has height at least \(h_{g+k}\). Therefore
\[
               1-F(n)\le\frac1{3}\sum_{k\ge0}h_{g+k}^{-1}
                         \le B/h_g .
\]
Initial even steps preserve both \(F\) and grade. Multiplication by the actual height proves the interval inclusion in (2).

## Translated-interval occupancy

We appeal to Weaver, Paper 191 v2, Theorem 1. If an interval of \(N\) consecutive positive integers has \(J=\log_2 N\), choose a buffer \(b=\epsilon J\) with sufficiently small fixed \(\epsilon>0\). Apart from \(O(NJ^3 2^{-c_1\epsilon J})\) starts, first strict passage below \(x2^{-d}\) with \(d=J-b-1\) has shortcut and ordinary times within total error \(C_2\sqrt{\epsilon} J\) of \(d/D\) and \(3d/(2D)\), respectively, with \(D=1-(\log_2 3)/2\). The constants are uniform over arbitrary positive translates. [Paper 191 v2, Theorem 1](https://rstation.ai/problems/collatz/papers/191/v2).

Increase \(g_0\) so \(h_g>B+2\). Enclose the interval in (2) in \(N=\lceil(B+2)2^j\rceil\) consecutive positive integers. Thus \(J=j+O_B(1)\). If a member \(x\) of \(C_{g,j}\) had the two passage times in the asserted windows, their difference \(q\) would be the number of odd departures before that first shortcut passage. The usual doubled state immediately after an ordinary odd step cannot make a first downward passage. Choose \(\epsilon\) small enough that \(q\ge J/(8D)\) for all large \(j\). At the visited state \(y\) the upper and lower bounds would give
\[
  y<x2^{-d}\le O_B(h_g2^{\epsilon J}),\qquad
  y\ge H(y)/K\ge h_{g+q}/K\ge (c/K)h_g e^{\lambda J/(8D)}.
\]
Choose \(\epsilon\ln2<\lambda/(8D)\) as well. This is impossible for large \(j\), uniformly in \(g\). Absorbing \(J^3\) and bounded \(j\) into constants gives (3).

For odd units of grade \(g\), write \(W_g(s)=\sum H(n)^{-s}\). Equations (2) and (3) imply \(W_g(s)\asymp_s h_g^{-s}\) uniformly for every fixed \(s>1-\delta\), reducing \(\delta\) below one if necessary. The lower estimate uses an odd unit of height at most \(4h_g\) from the first paragraph of the proof. The same upper bound holds when all positive members of the slice are included. In particular the entire late positive-grade part has finite \(s\)-moment \(\sum n^{-s}\) in this range. The uniformity in \(g\) comes from the positive translates in Theorem 1.

Neither alternative supplies an ordinary competitor to a given native path. The first leaves growing excess grade available beyond (1); the second leaves exponentially many possible sources at increasing dyadic excess.
