# Exact first-upward common-clock rows at a fixed or moving barrier

Let \(C\) be an escaping ordinary component, \(y_i\) the strict
raw gain records of a fixed positive seed in \(C\), and \(P_i=\xi(y_i)\).
Use \(F(v)=v/\xi(v)\), \(D=\log(4/3)\), \(X=y_i/H\), \(H>1\).
For a raw date \(t\) and odd grade \(q\) put \(A=3^q2^{-t}\)
and \(p=P_i/A\). Let \(\mathcal N_C(p)\) count every positive integer
in \(C\) at corrected height \(p\), including all initial powers
of two. Let \(p_H\) be the ever-crossing probability of the raw
fair parity walk for threshold \(H\), including equality.

Uniformly in \(H,t,q\) as \(i,X\to\infty\), for
\(H\le A<3H/2\) the actual first-crossing common row satisfies
\[
 M_H(y_i;t,q)=
 {\bf1}_{P_{i-1}<Hp\le P_i}(1-p_H)\,\mathcal N_C(p)
                     +o_C(X/\sqrt{\log X}).                          \tag{1}
\]
Outside the indicated overshoot range the true row is empty.
The error is additive. Formula (1) applies to individual rows
in arbitrarily narrow record gaps, whose lattice points can be absent.

In particular for *every single prescribed* \(H>1\),
\[
 \limsup_{i\to\infty}\frac{\sqrt{\log(y_i/H)}}{y_i/H}M_H(y_i)
       =(1-p_H)H_C\sqrt{D/\pi}.                                      \tag{2}
\]
Equality also holds as an ordinary limit along any subsequence
with \(\log(P_i/P_{i-1})\ge\delta>0\). Combining (2) with
[finite-ray localization](CRITICAL_ROWS_ON_FINITE_RECORD_RAYS.md)
gives the global version
\[
 \limsup_{y\to\infty}
      \frac{\sqrt{\log(y/H)}}{y/H}M_H(y)
  =(1-p_H)\sqrt{D/\pi}\ \sup_{C\ {\rm escaping}}H_C,                 \tag{3}
\]
where the empty supremum is zero. Thus even a single fixed value such
as \(H=2\) tests all escape. The constant is positive on each
escaping component by \(p_H\le1/H\), and
\(H_C=(D/2)\int F\,d\mu_C\) in ordinary all-integer natural sampling.
The [sharp tuned-barrier proof](SHARP_ESCAPING_RECORD_ROWS.md)
gives this normalization and the all-integer scalar cell count.

## A remote inverse event in a specified positive root and clock row

Fix a nonperiodic odd unit \(r\). Its root depth \(n\) and total raw
clock \(s\) have nominal source size \(p_r=r2^s3^{-n}\). Take the
central regime \(|s-2n|\le K\sqrt n\) for a fixed \(K\), and let
\(L=\log p_r\asymp n\). Write \(W_{n,s}(r)\) for the count of
these odd predecessors times \(3^n2^{-s}\), and \(W_{n,s}(r;E)\)
for the same sum restricted to an event \(E\) on the outward inverse
word. For sufficiently small fixed \(c>0\), put \(k=\lfloor cL\rfloor\).
There is a fixed large \(B\) such that every event \(E\) determined
by the first \(i_0=n-(B+1)k\) *inverse* gaps, starting at \(r\),
satisfies
\[
 W_{n,s}(r;E)\ \ll_{r,c}\ n^{-1/2}\Pr_{h,r}(E)+O_{r}(n^{-2}).
                                                                         \tag{4}
\]
The constants are uniform over these events and central cells.
Here \(\Pr_{h,r}\) is the canonical inverse law at the same positive
point. In particular its almost-sure inverse growth law is available
inside (4) without a quantitative exceptional-event rate.

Here are the details of the tag and the clock gain. Write \(m=n-k\).
At depth \(m\) let \(W^E_{m,s',\rho}\) be the weight ending at the
odd \(z=\rho\bmod3^k\). On totals with
\(p_z=r2^{s'}3^{-m}\in[p_r^{1/2},p_r^2]\), the error
\[
 \sum_{s',\rho}\big|W^E_{m,s',\rho}-3^{-k}W^E_{m,s'}\big|
                      \ll_{r,N} n^{-N}                               \tag{5}
\]
holds for every *prespecified* power \(N\), by choosing \(B\)
large and then \(c\) small depending on that power. We use only a
fixed sufficiently large power below. This is the actual multi-trit
source transfer in [the prefix-bridge proof, (2)–(4)](../dynamics/CONDITIONED_ORDINARY_PREFIX_BRIDGES.md),
with the following retained tag and restrictions. Each such \(z\)
is in \([c_*p_r^{1/2},p_r^2]\) by simple-orbit packing. In each
of its \(O(L)\) possible source octaves run
\(t_0=\lfloor Bk/2\rfloor\) odd gap steps. Choose \(B\) so \(k\)
is at most the allowed small fraction of \(t_0\) in
[Weaver–Wren 48, Theorem 6, (65)–(66)](https://rstation.ai/problems/collatz/papers/48).
Next choose \(c\) small enough that \(t_0\le(\log_2 z)/32\) on those
octaves. The physical cancellation is in the joint sum norm over
*all* \(3^k\) starting trits and the true endpoint and clock at \(t_0\),
with the octave rounding error \(O(2^{4t_0}/z)\) at that scale.
Its source weight is \(f_{t_0}(z)/z\), the product of the first
\(t_0\) departure corrections divided by the start.

The actual remaining path from the transported endpoint to \(r\)
recovers \(m-t_0\), the remaining total, and \(E\), since
\(m-t_0\ge i_0\). Discarding endpoints at the wrong depth and
multiplying by the remaining correction times \(r\), bounded by
\(r\), produces exactly \(3^m2^{-s'}\) per original path.
Indeed \(r f_m(z)/z=3^m2^{-s'}\). The nonperiodicity of \(r\)
ensures the required depth and tag are unambiguous. A path passing
\(r\) before this transport cannot be a retained path at depth \(m\)
and then meet \(r\) again. Selecting totals and
\(p_z\in[p_r^{1/2},p_r^2]\) after transport is another contraction.
These operations prove (5), with the extra \(O(L)\) octave sum
paid by increasing the starting power. The true physical-source
transfer here is the one in the cited prefix-bridge proof; retaining
\(E\) consumes the separate \(Bk\) buffer.

Now sum over the first \(k\) *forward* gaps \(w\) of the source
at depth \(n\). Use the prefix-bridge truncations
\(e(w)\le4k,\ A_w=3^k2^{-e(w)}\le n^d,\ \beta_w\le n^d\),
where \(\beta_w\) is its affine offset and \(d\) a sufficiently
large fixed power. The discarded *ordinary* sources across the
whole physical range \([c_*p_r,p_r]\) have weight \(O_r(n^{-3})\)
in this row, by native binary coding and the geometric fractional
moments as in that proof. The exponent \(d\) can be fixed first,
then \(N>d+5\) in (5), then the clock constants. On retained words
\(A_wp_r\in[p_r^{1/2},p_r^2]\), and all candidates in the future
cell greatly exceed \(\beta_w\). Thus exact positive legality is
precisely the one residue modulo \(3^k\). For each common total \(e\)
the affine offsets have spacing at least \(A_w\) within one ternary
residue, so \(A_w\) times the number of retained words in that
residue is at most \(2n^d\). Equation (5) therefore allows replacement
of the actual ternary restriction by \(3^{-k}\), at total cost
\(O_r(n^{-3})\) after summing the \(4k\) possible totals.
Since \(A_w3^{-k}=2^{-e(w)}\), extending the resulting nonnegative
sum to all words yields
\[
 W_{n,s}(r;E)
 \le \sum_e g_k(e)W^E_{m,s-e}+O_r(n^{-3})
 \ll k^{-1/2}\sum_{s'}W^E_{m,s'}+O_r(n^{-3}).
\]
Finally drop the last inverse edge of each depth-\(m\) word.
Its possible gains sum to at most \(3\), and its parent \(z'\)
at depth \(m-1\) must be a ternary unit. The tag is already
determined there. The unit floor \(h(z')\ge\alpha>0\) and the
positive-cylinder probability \(A h(z')/h(r)\) give
\(\sum_{s'}W^E_{m,s'}\le3h(r)\Pr_{h,r}(E)/\alpha\).
This proves (4), including the sources at depth \(m\) that are
themselves nonunits.

An independent marked-heat route to remote conditional estimates,
including a functional bridge limit from the same fixed positive
root, is developed in the dynamics lane.

## Survival to the merger within a central source cell

Consider an arbitrary sequence of nonempty word cells with
\(\frac23(1+o(1))X<p\le(1+o(1))X\). Split initial powers \(v=2^b u\).
The dyadic tails and all off-central cells have negligible normalized
weight in the successive-limit sense of
[the sharp scalar count, (2)–(3)](SHARP_ESCAPING_RECORD_ROWS.md):
first restrict to \(b\le B_0\) and \(|l-2d|\le K\sqrt d\) at
\(p=P_0 3^{-d}2^l\), then increase \(B_0,K\). It suffices to prove
the result on each fixed central window.

Take a late fixed nonperiodic odd unit \(r\) on the forward orbit of the
record seed. The population in the whole central cell missing \(r\)
is at most \(\epsilon p/\sqrt{\log p}\) for any prescribed \(\epsilon\)
at sufficiently late \(r\) and large \(p\), by the fixed-root
subtraction in [the finite-ray classification](CRITICAL_ROWS_ON_FINITE_RECORD_RAYS.md).
For each fixed split \(b\le B_0\) the populations reaching \(r\) belong
to a single odd root row with \(n=d+O_r(1)\), \(s=l-b+O_r(1)\),
and \(p_r=rp/(2^b P(r))\). This is central at the same scale.

Test the first \((B+1)k\) odd gaps of each initial odd \(u\), including
the \(b\) preceding raw even steps. Decrease \(c\) in (4) sufficiently
for this entire initial portion to be inside the central-cell native
prefix bridge at height \(p/2^b\). For a uniform odd member of the
entire component cell, its word tends in total variation to this
prefix of \(d\) independent geometric gaps conditioned on total \(l-b\).
This is [the true-cell bridge, (5)](../dynamics/CONDITIONED_ORDINARY_PREFIX_BRIDGES.md);
shortening its fixed clock fraction is permitted by restriction.
At any fixed initial raw date \(J\), the conditional probabilities
tend to their iid values by the fixed-shift ratio of geometric kernels,
with the first \(b\) even steps followed by an odd fixed. The conditional
law of the entire tested portion is bounded above by a constant
depending only on \(K\) and its clock fraction times the iid law:
the ratio of the remaining maximum geometric atom to the central
conditioning atom is bounded. Under the iid law the probability of
any \(A_t\ge1\) after raw date \(J\) is \(O_b(e^{-c'J})\) by the fair
negative-log-drift Chernoff bound. The code from an odd initial state
is exactly fair raw parity conditioned on an initial odd bit.
These estimates hold uniformly in varying \(H>1\), since at a fixed
\(J\) the number of threshold-induced binary events is finite.
As \(J\to\infty\) the first \((B+1)k\) odd gaps therefore decide
the initial crossing fraction from this split up to \(o(1)\):
it is the fair ever-crossing probability conditional on \(b\) initial
even bits then an odd bit. The choice \(k=\lfloor c\log p_r\rfloor\)
may depend on \(r,b\); changing it by bounded amounts is harmless.

At any split the sources hitting \(r\) cannot cross much later before
\(r\) except on a negligible part of that *same exact row*.
Indeed the requisite remote event is contained in
\[
 E=\left\{\max_{0\le j\le n-(B+1)k}
          P(r)\,2^{S_j}3^{-j}\ge\tfrac23 p\right\},                  \tag{5}
\]
where \(S_j\) is the actual inverse total from \(r\).
The displayed expression is the exact corrected height of the earlier
odd vertex. A raw state inside its outgoing odd gap has corrected
height at most \(3/2\) times that odd vertex's, so (5) includes every
remaining possible pre-\(r\) crossing, uniformly in \(H\).
Under the fixed-root canonical inverse law \(S_j=2j+o(j)\) almost
surely by [ordinary inverse shells](../dynamics/ORDINARY_INVERSE_SHELLS.md).
Thus the log of that maximum is bounded by
\(D(n-(B+1)k)+o(n)\) almost surely, whereas
\(\log p=Dn+O_{K,r,B_0}(\sqrt n)\). Consequently
\(\Pr_{h,r}(E)=o(1)\). Equation (4) shows that its physical count
is \(o_{r,K,B_0}(p/\sqrt{\log p})\) in the exact selected central
root row. The canonical convergence needs no quantitative rate.

For each fixed \(b\) the split has fraction \(2^{-b-1}+o_{K,b}(1)\)
of the whole central all-integer cell by its scalar local law.
Summing the initial fair conditional probabilities over these weights
gives \(p_H\): this is precisely the distribution of the first odd
bit in an unconditioned raw fair sequence. The geometric tail is
uniform, including at moving barrier atoms. Removing sources missing
\(r\) changes this count by at most the chosen \(\epsilon\) term.
The remaining row portion which survives to \(r\) consequently has
size \((1-p_H)\mathcal N_C(p)+o_C(p/\sqrt{\log p})\) in the
successive-limit sense \(p\to\infty\) followed by \(r\) late and
the cutoffs increasing. For such sources \(r\) is reached after
the tested gaps, since \(n\ge(B+1)k\). Their arrival at \(y_i\)
necessarily follows \(r\), as \(C\) escapes and cannot revisit
a state. On this fixed spine their first crossing is at \(y_i\)
exactly when \(P_{i-1}<Hp\le P_i\), for all sufficiently high \(i\)
after the fixed merger. A source of height \(p\) reaching \(y_i\)
does so at the indicated \((t,q)\) by uniqueness of the prime
exponents. This proves (1), first on fixed central windows.
The uniform scalar off-central and dyadic tails complete it
for unrestricted dates and grades.

## Selecting optimal clocks at a prescribed barrier

The upper in (2) follows from (1) and the sharp peak for the entire
source cell, since \(p/X\le P_i/y_i=1+o(1)\). Suppose first that
a subsequence has record gaps bounded below. At each of its indices
write \(Y=P_i/H\). There is a cell height \(p\le Y\) with
\(p/Y\to1\) and \(|l-2d|=o(\sqrt d)\). In fact choose integer \(d\)
in a window of width \((\log Y)^{1/4}\) around
\(\log(Y/P_0)/D\), and choose \(l=\lfloor\log_2(Y/P_0)+d\log_2 3\rfloor\).
The fractional parts of \(\log_2(Y/P_0)+d\log_2 3\) in these consecutive
windows have maximal gap tending to zero, uniformly in the translate,
by irrationality. Select one approaching zero from above, including
zero itself if present. The lower bound on record gap ensures
\(P_{i-1}<Hp\). The scalar atom satisfies
\(g_d(l)\sim1/\sqrt{4\pi d}\). The cell has actual members reaching
the fixed \(r\) for large \(i\) by local-limit exhaustion, so the
multiplier \(P_i/p\) has a true nonnegative date and grade, and it
lies in the first-up range. Indeed \(P_i/P_{i-1}\le3/2\), while
\(Hp>P_{i-1}\). Equation (1) gives the matching lower bound.
This holds along every such macroscopic-gap subsequence.

If record gaps tend to zero, take the exact central heights
\(p_d=P_0(4/3)^d\) and for each \(d\) choose the first record
\(P_i\ge Hp_d\). Then \(P_{i-1}<Hp_d\) and \(P_i/(Hp_d)\to1\).
The same calculation gives equality along these records. Every
infinite record sequence has either an infinite subsequence of
macroscopic gaps or gaps tending to zero on its entire tail;
these alternatives establish the full-sequence limsup in (2).
Finally the global finite-ray classification says that, for any
fixed positive normalized threshold, its eventual attainments lie
on the record rays of finitely many escaping seeds. Their limsups
are given by (2), and every component supplies its own lower bound.
Let the threshold decrease to zero to prove (3).
