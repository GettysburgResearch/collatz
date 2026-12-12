# Centering both counts without a logarithmic loss

**PROPOSED written refinement, source-qualified.** For the shortcut
\(T(2x)=x,\ T(2x+1)=3x+2\), use Haar binary \(X\), \(Y=3^h X+c\)
with \(h\) a nonnegative integer and \(c\) an ordinary signed
integer. Write
\[
 I_t=Q_t(X),\quad J_t=h+Q_t(Y),\quad D_t=J_t-I_t,\quad
 S_t=I_t+J_t-h-t,\qquad H_t=\mathbb E|D_t|.
\]
Here \(Q_t\) counts odd departures through \(t\) steps.

**G5.** Uniformly in \(h,c,t\),
\[
                 \boxed{\quad \mathbb E(|D_t|\,|S_t|)
                                   \ll H_t\sqrt t .\quad}        \tag{1}
\]
In particular the **full** count-and-word lattice estimate (1)
of [FUSION](../probe/FUSION.md) holds with the logarithmic factor
removed, with the same assumptions and a possibly different
implied constant. At this strength the proof uses a number-theoretic
input with ineffective constants. The version with the logarithm
does not require it.

The proof uses [G1–G2](DEFECT_CAPACITY.md), including their cited
inputs and notations in the translated case \(h=0\). In particular
the lower bound there uses the PR 230 slice theorem and the p-adic
Subspace Theorem. We also use **PR 231**, commit
**a73ba2968d8a53010349ba275ee7034a74fad55d**,
`research/ordinary-descent-20261212/synchronization/PAIR.md` (1)–(4) and §2.
The first-tie restart below does not assume that either arm is a
given positive integer.

## 1. A tail estimate beyond one carry

Work first at \(h=0,\ c>0\), with \(c\) the displacement called
\(h\) in G1–G2. Use its carries \(j\in\mathcal D\), next carry
\(j'\) or \(+\infty\), and \(B_j=\sqrt{1+j}\). Let \(a_s\) be
the probability of a launch at \(s\), meaning a mismatch departing
from equal counts. We claim for \(R\ge C(1+j)\), with \(C\)
a sufficiently large absolute constant,
\[
               \sum_{R\le s<2j'}a_s
                         \ll ((1+j)/R)^{1/4}.                     \tag{2}
\]

For use after restarting, in a translated experiment of displacement
\(d\in\mathbb Z\) the expected count of launches after \(v\ge1\)
steps satisfies
\[
     H_\infty(|d|)-H_v(|d|)
                     \ll (1+|d|^{1/2})v^{-1/4}.                 \tag{3}
\]
Here \(H_\infty(u)\) means the limiting mean absolute gap for
displacement \(u\), i.e. \(H(u)\) in G1. In fact PAIR (1) gives
probability \(O((1+|d|^{1/2})/\sqrt v)\) of not yet fusing.
At date \(v\) let \(U_v\) be the normalized absolute offset with
the lower grade first. PAIR (3) gives
\(\mathbb E U_v^{1/2}\ll1+|d|^{1/2}\). The expected number of
further visits to zero before fusion, given the prefix, is
\(O(1+U_v^{1/4})\) and vanishes on fusion. This is PAIR (4)
and the finite-set argument of its §2 at exponent \(1/4\).
Cauchy–Schwarz proves (3).

For (2), take \(b=C_1(1+j)\) with \(C_1\) a large fixed integer,
\(C\ge8C_1\). As in G2 let \(\sigma\ge b\) be the first date with
\(Q_\sigma(X)\ge j+1\) and \(\tau\ge\sigma\) the first tie.
We have \(\Pr(\sigma>u)\ll e^{-c_1u}\) for \(u\ge b\) by the
binomial lower tail. In particular \(\mathbb E(\sigma-b)\ll1\).
Then
\[
               \Pr(\tau>R/2)\ll \sqrt{(1+j)/R}.
\]
Indeed discard \(\sigma>R/4\) and use PAIR (2) conditionally at
\(\sigma\), with \(\mathbb E|D_\sigma|\le\sqrt{\mathbb E\sigma}\)
by the stopped second moment.

At \(\tau<2j'\) use the integer replacement shift of G2
\[
     \widetilde d=3^{Q_\tau(X)}2^{-\tau}(c-C_*)+I'_\tau-I_\tau,
           \qquad |c-C_*|\le(4/3)^{j+1}/2 .
\]
In this display alone the \(I\)'s are the affine intercepts
of G2. Their expected square roots are uniformly bounded by its
proof, since \(\mathbb E(\sigma-b)\ll1\). The square-root moment
of the first term is at most
\((4/3)^{(j+1)/2}\sum_{s\ge b}\rho^s\) for the \(\rho<1\) of
G1–G2 (12), so
\(\mathbb E[|\widetilde d|^{1/2}\mathbf1_{\{\tau<2j'\}}]\ll1\).

On \(\tau\le R/2,\ \tau<2j'\) the expected cost from \(R\)
through the gap is \(O(R^{-1/4})\) after averaging (3).
For \(R/2<\tau<2j'\) use the full future cost
\(H_\infty(|\widetilde d|)\ll\sqrt{\log(2+|\widetilde d|)}\)
by G1–G2 (13). Its restricted second moment is bounded, so
Cauchy–Schwarz and the bound on \(\Pr(\tau>R/2)\) suffice.
Finally any launch at \(s\ge R\) strictly before \(\tau\)
must have \(s<\sigma\), costing exponentially little after summing.
This proves (2).

## 2. Grades at launch dates

Let \(a_s^u\) be the probability of a launch with
\(|Q_s(X)-s/2|\ge u\sqrt{1+s}\), for \(u\ge0\). We claim
\[
               \sum_{s<t}a_s^u\ll e^{-c_2u^2}H_t               \tag{4}
\]
for an absolute \(c_2>0\), uniformly in the horizon and shift.
First the weighted mass in the whole interval \([2j,2j')\) is
\[
                \ll \sqrt{B_j}\exp(-c_3u^2).                     \tag{5}
\]
For \(u\le K\sqrt{\log(2+j)}\) with \(K\) a large fixed constant,
apply G1–G2 (9) to the first \(\lceil(1+u) B_j\rceil\) dates
of that gap (or to all of them if shorter). This costs
\(O(\sqrt{(1+u)B_j}\,e^{-c_4u^2})\). Beyond them, use G2 (14)
at \(A=1+u\). Its additive constant is absorbed by the right side
of (5) with \(c_3\) sufficiently small in terms of \(K\).

For \(u>K\sqrt{\log(2+j)}\), put
\(R=\lceil C(1+j)e^{c_4u^2/2}\rceil\). Up to \(R\), G1–G2 (9)
gives \(O(\sqrt R\,e^{-c_4 u^2})\). This satisfies (5) for \(K\)
large enough. Beyond \(R\) use (2), yielding (5) also in this case.

For the finite horizon, the same bound holds with \(\sqrt{B_j}\)
replaced by \(\sqrt{W_j(t)}\) if \(T_j<t\). In the truncated case
use G1–G2 (9) at \(t-1\), since \(t-2j\le2W_j(t)\) there.
Now repeat the energy argument following (15) of G1–G2, spreading
each gap mass on its truncated interval. With \(M\) the total
mass spread, the diagonal cost is \(O(M e^{-c_3u^2})\) by (5)
and its finite variant, and the off-diagonal cost is
\(O(M e^{-c_4u^2})\) by the weighted version of (9).
Consequently \(M\ll e^{-c_2u^2}C(E_t)\).
The possible one extra date when \(T_j=t\) costs at most
\(O(e^{-c_4u^2})\) by (9). If \(H_t=0\) there are no launches,
and otherwise \(H_t\ge1\). The lower bound of G1 proves (4).

## 3. The centered moment

At \(h=0\), \(S_s=2Q_s(X)-s\) on a launch. The conditional drift
of \(|D_s| S_s^2\) is \(|D_s|\) on matches, \(S_s^2\) on launches,
and zero otherwise. Indeed exactly one of \(D,S\) takes a fresh
unit step and the choice is predictable. Integrating (4) against
\(2u\,du\) gives
\[
  \mathbb E |D_t| S_t^2
    \le t H_t+
       \sum_{s<t}\mathbb E[S_s^2\mathbf1_{\{\text{launch at }s\}}]
        \ll t H_t .
\]
Cauchy–Schwarz proves (1). Translation exchanges \(c<0\) for
\(-c\). The zero displacement is immediate.

For \(h>0\), let \(\tau\) now denote the first tie, not fusion.
Before that time the same drift calculation, without any launch
term, gives
\[
        \mathbb E[D_t S_t^2\mathbf1_{\{\tau>t\}}]\le ht
\]
since \(D\) stopped at the first tie is a nonnegative martingale.
Thus the contribution from \(\tau>t\) to (1) is \(O(h\sqrt t)\).

On \(\tau\le t\) write \(P=H_{t-\tau}(|d_\tau|)\) for the fresh
translated mean at its remaining horizon, with \(d_\tau\) the
ordinary signed state gap. Put \(P=0\) otherwise. Applying the
translated estimate conditionally to \(S_t-S_\tau\) costs
\(O(\sqrt t\,\mathbb E P)\), where \(\mathbb E P\le H_t\).
For the other term note that \(P\le\sqrt t\), by the second
moment in the translated experiment. Also
\(\mathbb E S_{\tau\wedge t}^2\le\mathbb E(\tau\wedge t)\ll h\sqrt t\)
by PAIR (2). Consequently
\[
       \mathbb E[P|S_{\tau\wedge t}|]
       \le(\sqrt t\,H_t)^{1/2}(C h\sqrt t)^{1/2}
       \ll H_t\sqrt t ,
\]
since \(H_t\ge h\). This proves (1) for every initial gap.

In FUSION §3 write \(d=|D_t|\), \(A=\min(I_t,J_t)\). Then
\(2(A-t/2)=S_t+h-d\). At its chosen time \(t\ge h^2\), (1)
and FUSION (4) give
\[
            \mathbb E[d|A-t/2|]\ll H\sqrt t,\qquad
                         H=\lim_{l\to\infty}H_l.
\]
The error incurred in translating the unit bracket is now
\(O(H\sqrt t/n)\), as required. This changes neither the other
errors nor the range of terminal word lengths. The refinement
still compares subprobabilities in sum norm, without relative
control of each individual lattice atom.
