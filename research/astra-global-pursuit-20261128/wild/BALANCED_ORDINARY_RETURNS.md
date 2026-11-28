# Many exact ordinary transports on one balanced clock lattice

Let \(T\) be the shortcut map, \(Q_t(n)\) the odd count and
\(V_t=T^t(n)=A_t n+B_t\), \(A_t=3^{Q_t(n)}2^{-t}\), the affine
description on a native binary word. On a left unit interval write
\(x=n-u\), \(n=\lceil x\rceil\), \(0\le u<1\), and put
\(Z^+(x)=x/\xi(n)\) on escaping components and zero elsewhere.
A *balanced* date has \(2Q_t=t\). At such a date the homogeneous
continuous image is \(y=(3/4)^{t/2}x\). If \(B_t+A_tu<1\), then
\[
                      \lceil y\rceil=T^t(n),\qquad Z^+(y)=Z^+(x).     \tag{1}
\]
Indeed \(y=V_t-B_t-A_tu\) and the displacement lies in \([0,1)\).
Thus the new integer is on the original physical orbit.

Fix \(0<\alpha<1\) and any \(\epsilon>0\). There is
\(\eta=\eta(\alpha,\epsilon)>0\) such that, for all large integer
\(N\), outside a fraction
\[
                       O_{\alpha,\epsilon}(N^{-\eta}+2^N/X)          \tag{2}
\]
of ordinary integers in the octave \([X,2X)\), there are at least
\(N^{1/2-\epsilon}\) different balanced dates
\(N^{1-\alpha}\le t\le N\) at which (1) holds on the **entire**
left unit interval. One may take \(N\) a fixed fraction below
\(\log_2 X\). Normalized logarithmic measure on an octave satisfies
the same estimate, allowing its two partial unit intervals.

Here is a direct proof. On a full binary residue system the successive
parities have the law of fair bits. The walk \(W_t=2Q_t-t\) is simple
symmetric. Its number of returns to zero by \(N\), including the
initial visit, is below \(5m\) with probability \(O(m/\sqrt N)\).
In fact the ordinary first-return time \(\tau\) has
\(\mathbb P(\tau>N)\ll N^{-1/2}\) by reflection or the central binomial
formula. Thus \(\mathbb E[\tau\,1_{\tau\le N}]\ll\sqrt N\).
For \(5m\) independent return times, bound the probability of one
exceeding \(N\) by the union bound and use Markov on the truncated
sum. The expected number of visits up to \(H\) is \(O(\sqrt{1+H})\)
by the central binomial bound.

At any fixed balanced date \(t>0\), exactly half the raw multipliers
are \(1/2\) and half are \(3/2\), in uniformly random order. For fixed
\(0<s<1\) the expected \(s\)-power of a product of any \(j\) terminal
multipliers is at most \(\chi^j\), where
\(\chi=(2^{-s}+(3/2)^s)/2<1\). This is the elementary symmetric mean
inequality for sampling the indicated positive numbers without
replacement. The affine intercept is bounded by one half times the
sum of all terminal products of lengths \(0,\ldots,t-1\). Subadditivity
therefore gives
\[
                 \mathbb E(B_t^s\mid W_t=0)\le C_s                 \tag{3}
\]
uniformly in \(t\).

Take \(s=1/2\), a sufficiently small \(d>0\), \(m=\lfloor
N^{1/2-d}\rfloor\), \(H=\lceil N^{1-\alpha}\rceil\),
\(M=N^{6d}\), and \(h=\lceil\log(2(M+1))/\log(4/3)\rceil\).
The probability that more than \(m\) zero visits precede \(H\) is
\(O(N^{d-\alpha/2})\). By (3) the expected number of zero visits
with \(B_t>M\) is \(O(\sqrt N M^{-s})\). More than \(m\) of these
thus cost \(O(N^{-2d})\). At most \(2h+1=o(m)\) dates are too near
the end to append \(2h\) bits. Except on the union of these events and
the small total-visit event, at least \(m\) zero visits in
\([H,N-2h]\) have \(B_t\le M\).

At such a visit attempt the next word \(1^h0^h\). It preserves balance
and replaces an initial intercept \(B\) by
\[
                     (3/4)^h(B+1)-2^{-h}\le1/2 .
\]
Greedily choose eligible starts, waiting until the end of each attempt
before seeking the next. The eligibility is known at the starting
date. On the event with \(m\) eligible dates this gives at least
\(k=\lfloor m/(2h+1)\rfloor\) disjoint trials. Each has success
probability \(p=4^{-h}\gg N^{-6d\log4/\log(4/3)}\) given its past.
For clarity, the probability that at least \(k\) trials are made but
fewer than \(kp/2\) succeed is at most the usual binomial lower-tail
bound \(e^{-c kp}\). One can pad a stopped trial sequence by independent
Bernoulli variables of the same parameter after the finite horizon.
Successes give distinct balanced terminal dates, each with
\(A_t\le(3/4)^{H/2}<1/2\). Choose \(d<\alpha/4\) small enough that
\(kp/2\ge N^{1/2-\epsilon}\). This proves the fair-word estimate with
a positive exponent in (2). The event only uses the \(N\) original
parity bits, accounting for the finite-octave term.

The root reviewer noted a simpler deterministic sufficient condition
on a whole word. If \(W_s\ge0\) at every date and \(W_t=0\), its affine
map takes \(1\) to at most \(1\). Every such Dyck word is obtained from
the alternating word \((10)^{t/2}\) by moving ones leftward past zeros.
The swap \(01\mapsto10\) lowers the two-step intercept, with the same
slope, and subsequent positive slopes preserve the comparison. The
alternating word fixes \(1\). This gives \(B_t\le1-A_t\) and (1) for
every \(u<1\). The proof of (2) permits arbitrary signs of all earlier
partial sums.

## What survives a source-dependent choice of date

Write the log coordinate as \(\theta+j\log(4/3)\). Every successful
balanced step preserves \(\theta\) exactly even when its selected raw
date depends on the physical source. The initial unnormalized log
measure on one octave has total fibre density at most
\(\lceil\log2/\log(4/3)\rceil=3\). If the source has at least \(D\)
successful dates, choose uniformly among them and discard other
sources. These distinct dates send one input to distinct grades on
the same fibre. The selected output then has ambient log-density at
most \(3/D\) and total fibre density at most 3. This holds for
submeasures with the same input fibre bound, irrespective of the
distribution over their physical grades. Estimate (2) controls losses
for the full ordinary reference octave.

On a fixed escaping component choose a base amplitude \(a_0\) and
write \(\xi(n)=a_0\,2^{k(n)}3^{g(n)}\), with integer exponents
determined uniquely after fixing the base. The integer
\(I(n)=k(n)+2g(n)\) is preserved at every balanced transport,
regardless of the date choice. A target comparison using this extra
index would need both sufficient transported source mass and control
of the selected target's atypical indices. The admissible raw dates
here spread over \(O(N)\) possible physical log bands. The terminal
density gain in this theorem is only \(N^{-1/2+\epsilon}\);
this one-block estimate does not justify indefinite iteration or
prove bounded-height capture.
