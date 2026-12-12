# A sharp obstruction for rough moduli

**Proposed written theorem.** The exponent 1 on the cofactor side of [ROUGH_FLOOR (1)](ROUGH_FLOOR.md) is sharp up to the endpoint. For every \(\kappa>0\), changing \(1-\kappa\) there to \(1+\kappa\) makes the uniform conclusion false already for \(e=0,\ r=0,\ y=1,\ \eta=1/10,\ \epsilon=1/4,\ C=2\) in [FLOOR](../arrival/FLOOR.md). In particular there is no extension from all odd moduli \(a\le Y^{1/2-\epsilon'}\) to all \(a\le Y^{1/2+\epsilon'}\), for any \(0<\epsilon'<1/2\). The same construction breaks the late comparison of [PAIR](PAIR.md) if the smoothness condition is replaced by \(a_{S'}\le V^{1+\kappa}\).

[PR225, Large smooth progression restarts, final section](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md#resonant-multipliers-see-the-original-ordinary-orbit) observes that \(2^H-1\) copies the parity bits of a negative integer, giving excess grade at time \(H\) when \(\log V<\nu H\). Here we arrange a **negative integer only after a positive preliminary grade**, allowing \(\log V\) arbitrarily close below \(H\log 2\). We then propagate the excess to the central arrival clock, which is later by a positive fraction of the total time. The propagation uses simultaneous short binary grids. No assertion about eventual behavior of signed trajectories is needed.

## 1. The negative integer

Write \(\nu=\log 2-\tfrac12\log 3\) and fix \(0<\delta<1/10\). Let \(m\to\infty\) be integral and take
\[
 \begin{split}
 V&=2^m,\quad H=\lceil(1+\delta)m\rceil,\quad
 \rho=\nu\delta/(4\log 3),\quad k=\lfloor(1/2-\rho)m\rfloor,\\
 2^H&<a<3\cdot 2^H,\qquad a3^k\equiv 2^H-1\pmod{2^{H+1}},\qquad
 D=(a3^k+1)/2^H .
 \end{split}                                                        \tag{1}
\]
The interval contains exactly one representative of this odd class and \(D\) is odd. Sample \(v\) uniformly on the integers in \([V/2,4V)\), put \(x=av\), and write \(g_i=Q_i(x)\) for its shortcut grade.

At \(i_0=\lfloor(1-\rho)m\rfloor\), the law of \(x\bmod 2^{i_0}\) is within \(O(2^{i_0}/V)\) of Haar by oddness of \(a\). Thus with probability \(1-o(1)\),
\[
           g_{i_0}\ge k,\qquad
           E_{i_0}=T^{i_0}x-3^{g_{i_0}}2^{-i_0}x\le m^3.
\]
Indeed the grade has fair mean \(i_0/2\) and variance \(i_0/4\), and the nonnegative remainder has fair mean \(i_0/4\). On this event, for \(i_0\le i\le H\) define the integers
\[
 z_i=T^i x-2^{H-i}D3^{g_i-k}v
         = E_i-3^{g_i-k}2^{-i}v.
\]
We have \(z_{i_0}<0\) since \(2^{-i_0}v\ge2^{\rho m-1}\). For \(i<H\) the subtracted integer is even. Hence \(z_{i+1}=T(z_i)\) for the signed extension of the shortcut map, which preserves strict negativity. Writing \(g=g_H\), we have proved
\[
 \begin{split}
 T^H x&=A_g v-b,\qquad A_g=D3^{g-k},\\
 1&\le b\le B_g:=4V3^{g-k}/2^H,\qquad
 \log B_g=(g-H/2-cm)\log 3+O(1),\qquad
 c=\nu\delta/\log 3-\rho>0.                                      \tag{2}
 \end{split}
\]
The upper bound follows from \(E_H\ge0\). In particular \(g-H/2\ge cm-O(1)\). Although the shift \(b\) need not be small, the rough part of the new odd slope \(A_g\) is at most \(D\le 3^{k+1}+1\le V^{0.8}\).

## 2. A first crossing controls both grade and remainder

Put
\[
         t_0=\lfloor\log(aV)/\nu\rfloor,\qquad U=t_0-H>0.
\]
For the path starting at \(x'=T^H x\) let
\[
 N_j=Q_j(x'),\qquad \omega_j=j\log 2-N_j\log 3,\qquad
 d_j=g+N_j-(H+j)/2 .
\]
Stop at the first \(0\le j\le U\) with \(\omega_j\ge\log B_g\). If there is no crossing, then
\[
 d_U=g-H/2+(\nu U-\omega_U)/\log 3\ge cm-O(1).
\]
At a crossing, \(\omega_j\le\log B_g+\log 2\), giving \(d_j\ge cm-O(1)\). At that same date the exact residual satisfies
\[
 \left|T^j x'-A_g 3^{N_j}2^{-j}v\right|\le 1+j/2.                 \tag{3}
\]
In fact the initial negative shift contributes \(-b e^{-\omega_j}\in[-1,0]\). The affine injection at each odd step ending at \(i\le j\) contributes \(\tfrac12 e^{\omega_i-\omega_j}\le1/2\), because \(\omega_j\) is a running maximum. This includes the possibility \(j=0\).

## 3. Uniform short grids beyond the crossing

We prove \(d_U\ge cm/2\) with probability tending to one. For all prospective triples \(k\le g\le H,\ 0\le j\le U,\ 0\le q\le j\) with \(g+q-(H+j)/2\ge cm/2\), write
\[
       F=A_g 3^q2^{-j},\qquad z=\lfloor Fv\rfloor .
\]
The condition gives
\[
       FV\ \ge\ aV3^{g+q}2^{-H-j}
              \ \ge\ \exp((c\log 3)m/2),                            \tag{4}
\]
using \(A_g=(a+3^{-k})3^g/2^H\) and \(H+j\le t_0\).

Take \(h=\lfloor\lambda m\rfloor\) with a sufficiently small fixed \(\lambda>0\). For each such triple, \(z\bmod 2^h\) is exponentially close to uniform in total variation, with one rate for all the triples. For \(j<(\log V)/5\), count complete periods of \(v\bmod 2^{j+h}\), using the odd numerator \(A_g3^q\). Otherwise use the arithmetic comparison of [ROUGH_FLOOR §1](ROUGH_FLOOR.md#1-a-translated-cell-estimate) with spacing \(A_g\), cut \(j\), grade \(q\) and \(\gamma=1/5\). More explicitly, for \(F\ge V^{-1/10}\) the estimate (5) of Large smooth progression restarts applies with \(j\ge(\log V)/5,\ j,q=O(\log V)\), \(A_g\) odd of size \(V^{O(1)}\) and rough part \(\le V^{0.8}\). The proof there does not use any centrality of \(q\). Take \(h\log2\le (1/5000)\log V\) and use the geometric sum bound. For \(F<V^{-1/10}\) use the monotone count with error \(O(2^h/(FV)+F+1/V)\), choosing also \(h\log 2\le(c\log 3)m/4\) in view of (4).

For each triple, set \(M=m^{12}\) and test all integer states
\[
                  y=(z-M)+w,\qquad 0\le w\le2M+1.
\]
These are positive for large \(m\) by (4). With probability \(1-o(1)\) the following hold simultaneously for every such state at every triple:
\[
 \begin{split}
      &\max_{0\le i\le h}|Q_i(y)-i/2|\le m^{2/3},\\
      &0\le T^h y-3^{Q_h(y)}2^{-h}(z-M)\le M .                      \tag{5}
 \end{split}
\]
For the first line use maximal Hoeffding on the fair bits of each translated arm, costing \(O(M e^{-c' m^{1/3}})\) per triple. For the second line use the same packing estimate as in ROUGH_FLOOR §1 with baseline \(z-M\), costing \(O(m^{-5})\) per triple. Both tests are functions of \(z\bmod 2^h\). Transfer them before selecting a triple and sum the errors over \(O(m^3)\) possibilities.

Starting at (3), advance in blocks of \(h\), shortening the final block if needed. At any block start with \(d_j\ge cm/2\) and absolute residual at most \(M\) relative to \(Fv\) for \(q=N_j\), the physical integer lies among the tested states. The first line of (5) bounds its change of centered grade by \(m^{2/3}\) through this block. At a complete block the absolute residual relative to \(Fv\,3^{Q_h(y)}2^{-h}\) is again at most \(M\). Indeed the second line gives a number in \([0,M]\) from which one subtracts
\[
        (Fv-z+M)3^{Q_h(y)}2^{-h}
             \le(M+1)\exp(-\nu h+m^{2/3}\log 3)<M .
\]
There are only \(O_\delta(1)\) blocks. As the crossing grade had \(d_j\ge cm-O(1)\), induction proves
\[
          \Pr\{Q_{t_0}(av)\ge t_0/2+cm/2\}\longrightarrow1 .         \tag{6}
\]

## 4. Contradiction to a uniform floor and to late comparison

For every integer \(t_0\le s\le t_0+\sqrt m\), choose
\[
 n_s=\left\lfloor\frac{s\log 2-\log(aV)}{\log 3}\right\rfloor,
 \qquad Y_s=2^s/3^{n_s}.
\]
Then \(aV\le Y_s<3aV,\ n_s\asymp m,\ |s-2n_s|\le 2\sqrt{n_s}\) for large \(m\). Every source prescribed by the asserted floor at \(y=1,r=0,\eta=1/10\) has \(x=av\) with \(V/2\le v<4V\). By grade monotonicity and (6) only \(o(V)\) of these parameters can hit **any** of the listed clock pairs. The strict first arrivals for distinct \(s\) are disjoint. A uniform lower bound \(\gg Y_s/(a\sqrt{n_s})\) would therefore supply \(\gg V\) parameters in their union, a contradiction.

Here \(\log a/\log V\to 1+\delta\) and \(\log a/\log Y_s\to(1+\delta)/(2+\delta)\) uniformly. Taking \(\delta\) small proves both negative assertions for the floor, even using the trivial \(a_{S'}\le a\). In fact \(\log a_{S'}/\log V\to1+\delta\). Otherwise apply the same rational \(S\)-adic Subspace Theorem as in Large smooth progression restarts to \(X=a3^k,\ Z=D2^H\), with the forms \(X-Z,Z\) at infinity and the coordinate forms at every finite place of \(S\). The local product is at most \(Z a_{S'}/(a3^k2^H)\le2a_{S'}/2^H\), a negative power of the height on a violating subsequence. No fixed rational line can contain infinitely many pairs since \(v_2(X/Z)=-H\).

Finally restrict \(v\) to \([V,2V)\) and take \(s=t_0-\lfloor cm/4\rfloor\). By (6) and the deterministic one-step bound the grade still has linear excess with probability tending to one. For the uniform integer in \([aV,2aV)\), [FLOW](FLOW.md) at unit spacing and strictly precritical time gives \(Q_s-s/2=o_{\Pr}(m)\). Thus the full pair distance tends to one despite \(s\ge(\log a)/\nu+\delta_1\log V\) for some fixed \(\delta_1>0\). This endpoint comparison uses FLOW only for the ordinary integer. Equivalently the ordinary bound follows by §3 with initial slope 1 and parameter of size \(aV\), starting at date zero with zero residual and stopping before any grade deviation of size \(\nu cm/(8\log 3)\). Up to that stop the projected width is at least \(\exp(\nu cm/8-O(1))\), and the finitely many blocks of (5) preclude the stop with high probability.

## Formal scope

[Sharp.lean](Sharp.lean) imports [Window](Window.lean). Its theorem
\(\mathrm{RoughObstruction.restart}\) checks the finite core of §§1–2 for
the actual iterates, with all denominators cleared. It takes the resonance
identity, \(g_{i_0}\ge k\), and \(E_{i_0}<2^{-i_0}v\) as hypotheses. It
uses the exact threshold \(\log b\le\log B_g\) in §2, which only improves
the excess bound. In the no-crossing case it proves
\(2^{H+U}\le3^{Q_{H+U}(x)-k}v\). Otherwise it proves
\(2^{H+j}\le2\cdot3^{Q_{H+j}(x)-k}v\) at some \(j\le U\), together
with the two-sided residual interval \([-1,j/2]\). The asymptotic,
probabilistic and Diophantine arguments remain written proofs.
