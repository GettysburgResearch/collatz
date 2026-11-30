# Transporting the actual rounded cofactor along a product orbit

Let \(T(n)=(3^e n+e)/2\) where \(e=n\bmod2\), and let \(J_t\)
be its odd count. Fix an arbitrary positive odd integer \(p\) and a
residue \(0\le r<p\). Write the ordinary source as \(n=pq+r\).
At each date \(k\), consider the genuine integer
\[
                       y_k=\lfloor T^k(n)/p\rfloor .
\]
When \(p\mid T^k(n)\), this is an exact cofactor of a physical point of
the starting orbit. A rounded quotient can also be defined on binary
prefixes: work on all ordinary positive lifts of the prefix, and take
the unique integer affine function agreeing with the indicated floors
there. Lifts differ by multiples of \(p2^k\) at the original source,
so the remainders modulo \(p\) of the physical states at date \(k\)
are fixed. This construction avoids an order or a floor on \(\mathbb Z_2\).

**Simultaneous quotient theorem, written.** For Haar cofactor digits
\(q\), fixed \(0\le K\le N\), the identities
\[
 \begin{split}
 T^{N-k}y_k&=T^N q,\\
 J_k(n)+J_{N-k}(y_k)&=J_N(q)
 \end{split}                                                         \tag{1}
\]
hold simultaneously for all \(0\le k\le K\), apart from probability
\[
 \ll\min\!\left(1,\,
 {1+\sqrt{K\log(K+2)}+\log(K+2)\over\sqrt{N-K+1}}\right).              \tag{2}
\]
All successful prefixes give physical identities on every positive
ordinary lift, and the constant is uniform in \(p,r\). Ordinary-octave
transfer uses \(N\le\log_2 Q\) for \(Q<q\le2Q\); if cofactor \(q\)
is prime the Brun–Titchmarsh transfer permits
\(N\le(1-\epsilon)\log_2 Q\), with an \(\epsilon\)-dependent constant.
No RH input is needed. For arbitrarily large fixed \(K\), (1)
eventually holds almost surely, so by countable intersection every
fixed-date quotient row eventually count-fuses almost surely. The
cofactor digit budget is measured by \(Q\), even when \(p\) is much larger.

**Proof.** On the timeline, follow the original physical numerator up
to the switch date \(k\), divide by \(p\) with floor there, then
follow the actual integer quotient by \(T\). Accrue every true parity
of the arm being followed. At any fixed date \(s\), on a cofactor
cylinder \(q=d+2^s z\), the post-switch state has odd high-digit
coefficient \(3^{A_s}\), where \(A_s\) is its accrued grade. Before
the switch use the numerator divided by \(p\) as a symbolic real
quantity on ordinary lifts. It also has coefficient \(3^{A_s}\) in
the free digit, while its physical numerator has the odd coefficient
\(p3^{A_s}\). Thus every next bit is conditionally fair and every
individual \(A_s\) has the \({\rm Bin}(s,1/2)\) law. An explicit
numerator proof uses \(2^kT^k(n)=3^{J_k(n)}n+B_k\), with the
nonnegative native word numerator \(B_k\). Since \(2\) is invertible
modulo \(p\), the current remainder is uniquely determined by
\(r\) and the exposed word.

Use the common center \(q+r/p\). For every arm at date \(s\) its
centered symbolic term is \(3^{A_s}2^{-s}(q+r/p)\). The remaining
residual starts at zero and updates by
\((3^e R+e/p)/2\) before the switch, then drops by the fractional
part of \(T^k(n)/p\) at the switch, then updates by \((3^eR+e)/2\).
For \(0<\eta<1\), conditional fairness and
\(\chi=(2^{-\eta}+(3/2)^\eta)/2<1\) show
\(\sup_s\mathbb E|R_s|^\eta\ll1\) uniformly in the scheduled date,
\(p,r\). There is only one rounding loss of magnitude below one.
Hence at \(K\) the expected sum of residual moments is \(O(K+1)\).
The expected initial grade span is
\(O(\sqrt{K\log(K+2)})\) by the marginal binomial union tail.

Apply PR222’s integer-spacing contraction for sparse affine families on the
fresh digits at \(K\). The shared formal center here may be rational;
differences of residuals for equal grade, and canonical offset
differences at unequal grades, are integers by ordinary evaluation.
Burn \(s=\lceil C\log(K+2)\rceil\) steps to erase the initial sum.
The expected surviving count, residual moment and grade span are then
\(O(1+\sqrt{K\log(K+2)}+\log(K+2))\). Compare adjacent grades with
the scalar counted-fusion bound and sum their grade gaps as in [PR222’s general theorem](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) and the
[sparse affine proof](SPARSE_AFFINE_PRODUCT_SCHEDULES.md). This proves
(2), including the trivial regime \(N-K<2s\).

One may keep at a stopping date \(\tau\le L\) only a selected set of
already switched arms chosen from \(m\) prescribed rows, with their
accrued grades in a band of width \(B\). For any \(u\) fresh steps,
the probability of making such a selection and failing to fuse is
\[
 \ll {1+B+\sqrt{\ell[\ell+\log(L+2)]}\over\sqrt{u+1}},
 \qquad \ell=\log(2m).                                                \tag{3}
\]
At fixed \(\tau\) drop \(\log(L+2)\). Indeed the preceding uniform
moment bounds give an expected initial sum \(O(m(L+1))\), or \(O(m)\)
at a fixed date. The stopped-cylinder proof of the sparse theorem
then applies verbatim. This bound pays for the entire pool inspected.
It does not assert a prescribed terminal quotient lies in the chosen
band.

## Infinitely many genuine divisibility returns close to grade balance

Take \(p>1\) coprime to six. At every balanced-grade stopping date of
the two original arms \(n=pq+r\) and \(q\), the residue
\(T^t(n)\bmod p\) is fixed on that prefix. The finite modular maps
\(E:x\mapsto x/2\) and \(O:x\mapsto(3x+1)/2\) are permutations
modulo \(p\). Their finite semigroup is a group. The two products
\(O\circ E\) and \(E\circ O\) have equal slope and differ by the
translation \(1/4\); composing one with the other's inverse shows
that all translations belong to the group. The directed graph is
therefore strongly connected. From every residue there is a word of
length at most \(p-1\) reaching zero, by removing loops in a shortest
path. On the fresh digits its probability is at least \(2^{1-p}\).

The genuine grade difference of \(n,q\) returns to zero infinitely
often almost surely by the recurrent-grade theorem for nonresonant
multipliers. Start disjoint trials at successive such visits separated
by at least \(p\) steps. Conditional failure of the modular steering
word is at most \(1-2^{1-p}\) each time, giving infinitely many
successes by iterated conditional probability. Thus there are
infinitely many actual dates with \(p\mid T^t(n)\) and
\(|J_t(n)-J_t(q)|\le p-1\). At every one, the positive ordinary
lifts satisfying the subsequent counted-fusion prefix have a genuine
cofactor merger by (1). The complete Haar statement holds
simultaneously for all these dates. [Prior grade recurrence and fixed-slope sections](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/RECURRENT_PRODUCT_SECTIONS.md)

## The ordinary terminal test

At a true date with \(p\le T^k(n)<2p\), the rounded quotient is
exactly 1. A simultaneous ordinary instance of the first identity in
(1) at this date would certify convergence of \(q\). Every such date
satisfies \(k>\log_2(n/(2p))\), by \(T^k(n)\ge n/2^k\);
the available cofactor digits alone therefore cannot place this test
in the high-probability range of (2) when \(q\) grows. Moreover once
\(T^k(n)<p\), the quotient is zero, which is fixed by \(T\) and can
never merge with a positive ordinary cofactor. This gives a direct
check on any attempted transport across an actual landing. Selecting
a positive-density family of true landings in \([p,2p)\) with a
verified ordinary merger or sufficient post-landing grade control
remains open.
