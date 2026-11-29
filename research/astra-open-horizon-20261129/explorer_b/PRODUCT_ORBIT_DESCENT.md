# Native product descent along the other factor's trajectory

**Written theorem with a physical common-clock merger.** Use the ordinary shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\), and let \(a_t(x)\) count its odd departures before time \(t\). Fix \(0<a<b<1\). For a large integer \(Q\), set \(B=\lfloor\frac12\log_2 Q\rfloor\). For each dyadic prime interval \(P<p\le2P\) with
\[
    \exp((\log Q)^a)\le P\le\exp((\log Q)^b),
\]
remove a proportion \(O(B^{-2})\) of its primes. For every remaining \(p\) and every fixed sufficiently small \(0<\epsilon<1/8\), except for a proportion \(O(\epsilon^{1/3})+o(1)\) of ordinary integer \(q\in(Q,2Q]\), there are clocks \(s,j\) such that
\[
 \begin{gathered}
  \lfloor\epsilon B\rfloor\le s\le\lfloor B/2\rfloor,\qquad
            0\le j\le\lfloor B/4\rfloor,\qquad a_s(pq)=a_s(q),\\
  \boxed{\quad T^{s+j}(pq)=T^j\big(p\,T^s(q)\big),\qquad
      T^s(q)\le q\exp(-c\epsilon B).\quad}                         \tag{1}
 \end{gathered}
\]
The same exception bound holds among primes \(q\in(Q,2Q]\). The constants \(c>0\) and that in \(O(\epsilon^{1/3})\) are absolute. The \(o(1)\) is uniform in these prime intervals and in retained \(p\), with \(a,b,\epsilon\) fixed. The argument also applies with \(\epsilon\downarrow0\) sufficiently slowly. In particular almost every ordinary product presentation in the specified dyadic ranges admits (1) with a growing multiplicative reduction \(\exp(c\epsilon B)\) in its large factor. For fixed small \(\epsilon\) the savings is a fixed positive power of \(Q\) on the stated proportion.

Both products in (1) are positive integers. Their larger factors lie on the **same actual orbit of \(q\)**, their smaller prime \(p\) is unchanged, and the equality supplies the exact two forward routes proving that the product component is unchanged. The factor reached after \(s\) ticks can be composite. PR220 gives first-passage and low-height bounds for the different comparison between \(pq\) and \(q\) itself. An ordinary fall of \(pq\) below a prescribed height on its own path does not, by itself, retain the specified factor in a companion source. [PR220, factor passage and fixed-factor meeting](https://github.com/GettysburgResearch/collatz/tree/330dc8f7/research/semiprime-factor-clocks-20261128)

## 1. The two physical branches and their embedded fair walk

Start with a uniformly random binary residue of \(q\) or, temporarily, a Haar variable in \(\mathbb Z_2\). All the probabilities used for (1) after truncation concern fewer than \(B\) revealed input bits. At date \(t\), condition on the exposed low bits and write \(q=2^t m+r\). The two states \(T^t(q)\) and \(T^t(pq)\) are affine in \(m\), with odd slopes \(3^{a_t(q)}\) and \(p3^{a_t(pq)}\). In particular their next parities are each fair. Whether their parities differ is determined *before* the new bit of \(m\) is exposed. Therefore
\[
                         D_t=a_t(pq)-a_t(q)
\]
is a martingale. Its jumps, after deleting the holding times, are independent fair signs. Indeed at the first impending jump the event specifying its date and all preceding revealed bits leaves its next sign fair. Repeat at successive jumps. In particular \(\mathbb E D_t^2\le t\).

Here is a uniform physical-time bound on those jumps. For \(|d|\le2B\), set
\[
 V_p(d)=\begin{cases}v_2(p3^d-1),&d\ge0,\\
                        v_2(p-3^{-d}),&d<0.
         \end{cases}
\]
The arguments of \(v_2\) are nonzero for primes \(p>3\). At level \(d\) the two odd affine slopes differ by a number of valuation \(V_p(d)\). The next \(u\) parity bits of the two arms agree iff the two present states agree modulo \(2^u\). This is the ordinary bijection between a length-\(u\) word and a unique binary class. Conditional on the exposed data, the event is one linear congruence in the free Haar \(m\), hence its probability is at most
\(\min(1,2^{V_p(d)-u})\). Thus the conditional expected number of physical steps to the next jump is at most \(V_p(d)+2\). This estimate also guarantees eventual jumps for an unrestricted Haar future at every level, so the embedded walk is defined without adding artificial jump signs.

Set \(m_B=\lceil4\log_2(B+2)\rceil\). Exclude primes for which \(V_p(d)\ge m_B\) at some \(|d|\le2B\). For each \(d\) this specifies one odd prime class modulo \(2^{m_B}\). Brun–Titchmarsh on \((P,2P]\) and the ordinary prime number theorem for its total count show that the excluded proportion is \(O(B/2^{m_B})=O(B^{-3})\); polynomial moduli here are negligible beside \(P\). This is stronger than the bound in the theorem. [Montgomery–Vaughan, *The large sieve*, Brun–Titchmarsh corollary](https://doi.org/10.1112/S0025579300004708)

For a retained \(p\), any starting level \(|d_0|\le B\), and \(1\le J\le B\), the expected physical time needed for the next \(J\) jumps is
\[
                          O(J+m_B\sqrt J).                         \tag{2}
\]
To see this, let \(S_i\) be the ordinary simple walk after \(i\) embedded jumps. Conditional on the initial history its law is the usual binomial sign law, as proved above, and the level is \(d_0+S_i\). For \(\ell\ge3\), the residues \(d\) satisfying \(V_p(d)\ge\ell\) form either no class or one class modulo \(2^{\ell-2}\), since \(\operatorname{ord}_{2^\ell}(3)=2^{\ell-2}\). The order follows from \(v_2(3^{2^k}-1)=k+2\) for \(k\ge1\), by doubling and \(3^{2^k}+1\equiv2\bmod8\). For any dyadic \(M\ge2\) and residue \(c\),
\[
                  \Pr(S_i=c\bmod M)\ll M^{-1}+(i+1)^{-1/2}.
\]
On its parity lattice the binomial mass is unimodal, with largest atom \(O((i+1)^{-1/2})\), by the central binomial bound. On each side of a mode, sum over every \(M/2\)-th term and compare with the total of the intervening disjoint blocks, paying at most one maximal atom per side. Summing the divisibility probabilities through \(m_B\) gives
\(\mathbb E V_p(d_0+S_i)\ll1+m_B/\sqrt{i+1}\).
The maximal level visited before these \(J\) jumps is at most \(2B\). Sum the conditional waiting estimates in physical time to get (2). This calculation does not assume independent waiting times.

## 2. The first balanced grade after a macroscopic delay

Write \(t_0=\lfloor\epsilon B\rfloor,\ t_1=\lfloor B/2\rfloor\). Let \(\sigma\) be the first \(t\ge t_0\) with \(D_t=0\). This is a stopping time. If \(\sigma>t_1\), then either the embedded walk misses zero during its first \(J\) jumps after \(t_0\), or those \(J\) jumps take more than \(t_1-t_0\) physical steps. From level \(r\), the first probability is \(O(\min(1,|r|/\sqrt J))\), with zero cost if \(r=0\), by reflection and the bound for a single binomial atom. Average over \(D_{t_0}\), using \(\mathbb E|D_{t_0}|\le\sqrt{t_0}\). Markov's inequality and (2) handle the second event. For \(J=\lceil\epsilon^{1/3}B\rceil\),
\[
 \Pr(\sigma>t_1)\ll
 \sqrt{t_0/J}+\frac{J+m_B\sqrt{J}}{t_1-t_0}
 \ll\epsilon^{1/3}+O((1+\log B)/\sqrt B).                         \tag{3}
\]
The left event only involves the first \(t_1\) input digits. Infinite Haar extension was used to estimate the auxiliary \(J\)-jump time, not to assert source realization of an infinite word.

## 3. Stopped physical fusion

For an ordinary source \(x\) define \(E_t(x)\ge0\) by
\[
           T^t x=2^{-t}3^{a_t(x)}x+E_t(x).
\]
The error depends only on the length-\(t\) parity word, and \(E_{t+1}=(3^v E_t+v)/2\) when \(v\) is the next parity. Under Haar, \(q\) and \(pq\) each have iid fair parity words separately. As
\(\rho=(\sqrt{1/2}+\sqrt{3/2})/2<1\),
\(\mathbb E\sqrt{E_{t+1}}\le\rho\,\mathbb E\sqrt{E_t}+1\).
Both marginal square-root moments are uniformly bounded. The union bound gives
\[
 \Pr\!\left(\max_{0\le t\le t_1}\max(E_t(q),E_t(pq))> B^6\right)\ll B^{-2}. \tag{4}
\]
At \(\sigma\le t_1\) the two slopes in the product comparison coincide exactly, so
\[
                T^\sigma(pq)-pT^\sigma(q)=E_\sigma(pq)-pE_\sigma(q).
\]
The right side is an **integer** \(d\) fixed already by the exposed residue. Except on (4), \(|d|\le(p+1)B^6\). For applying conditional fusion, discard only histories for which the bound fails at the stopping date; this discard is contained in (4) and does not condition the fresh digits on a future maximum.

Given such a stopped history, the binary digits of \(m\) in \(q=2^\sigma m+r\) are fresh Haar. Since the slope of \(pT^\sigma q\) in \(m\) is odd, that base has uniform binary classes of every finite precision. The counted-fusion theorem for additive gaps gives an actual same-date meeting of the pair of states with offset \(d\) by \(h=\lfloor B/4\rfloor\), except with conditional probability
\[
                  O\!\left(\sqrt{\frac{1+\log p+\log B}{B}}\right)=o(1).
\]
Use its Haar-prefix proof rather than an interval of base states, since the odd slope permutes the full binary classes. A symbolic absorption on these classes is equality of the two ordinary iterates for every positive lift, not just equality modulo a power of two. This proves the finite-clock equality in (1). [PR146, counted additive fusion and its Haar-prefix bound](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

For \(q\in(Q,2Q]\) and \(t\le t_1\), every departed state is at least \(Q2^{-t}\). The log correction in the exact multiplicative product for \(T^t q\) is at most \(2^t/(3Q)\). Outside an event of probability \(O(e^{-c'\epsilon B})\), the fair input marginal satisfies \(a_t(q)\le[1/2+\nu/(2\log3)]t\) simultaneously for \(t_0\le t\le t_1\), by summing exponential binomial tails, where \(\nu=\log2-\tfrac12\log3>0\). Thus \(\log(T^\sigma q/q)\le-\nu\sigma/2+2^{t_1}/(3Q)\), giving (1) after decreasing \(c\).

The exceptional events are contained in a union of binary input classes modulo \(2^B\) of the estimated Haar measure; use (3), the stopped-history part of (4), the conditional failure count, and the binomial prefix condition. In the ordinary interval the rounding loss is \(O(2^B/Q)\). For prime \(q\), Brun–Titchmarsh bounds the count on every odd class by \(O(Q/(2^B\log Q))\), since \(2^B\le\sqrt Q\), and PNT bounds the total from below. This transfers the upper failure estimates without a distribution theorem for individual primes in these moduli.

## 4. Consequence for the global product question

Among retained \(p\) the construction is a computable descent rule: inspect finite dates and follow both paths to check the displayed equality and the strict factor drop; otherwise retain \(q\). For all sufficiently large \(Q\) the selector's expected decrease in \(\log q\), for ordinary initial \(q\) or prime initial \(q\), is at least \(c_1\log Q\), by fixing one sufficiently small \(\epsilon\) and using zero decrease on failure. All its successful updates preserve the actual ordered pair of component identities
\[
                 \big(\mathcal C(pq),\mathcal C(q)\big).
\]
The same statements apply to any integer multiplier meeting the displayed valuation cap and \(\log p=o(B)\); primality was used for the abundance of multipliers and for the optional prime-\(q\) source.

Iteration to the first global minimum cannot use the original interval law afresh after observing selected stopping times. Once the large factor becomes comparable to \(p\), the residual additive-fusion bound also ceases to vanish. At a single nonrepeating low departure, a finite-defect label may change, whereas the *physical component* is preserved at every displayed merger at all heights. Neither the expected decrease on uniform inputs nor a density-one one-block certificate establishes termination of the selector on every source, or that the two factors' orbits meet under unrestricted iteration.

**Verification scope.** The estimates and the macro-scale theorem are written mathematics. The [finite ordinary control](check_product_orbit.py) checked 635 two-lift martingale prefixes and 19,050 binary holding-congruence lifts. Among 1,920 separately specified large-integer trials it checked 410 physical mergers, including 382 strict factor decreases. Ordinary and optimized Python produced the same ledger. Local Lean 4.36.0 compiled four roots in [ProductOrbit.lean](ProductOrbit.lean), including the native affine formula, its balanced-grade offset identity, and the preservation of any ordinary invariant mark across a supplied synchronous merger. The latter root is axiom-free. The union of axioms for the other three roots is `propext`, `Classical.choice`, and `Quot.sound`. The probability estimates and the existence of the controlled merger have written proofs.
