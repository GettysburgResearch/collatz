# Simultaneous concentration of the jump counts

**Proposed written consequence** of [Chronology](CHRONOLOGY.md)
and [Islands](../sieve/ISLANDS.md). We use the lower-tail
argument of [Crossings §1](../sieve/CROSSINGS.md) with an
extra conditioning cost. This does not assume any power
bound on record weights. In particular the conditional
hypothesis in Crossings (1) is not used. Logs are binary.

For the single law of Chronology, put
\[
            J_s=1+\#\{0\le i<s:a_i\ne0\},
                         \qquad B_s=\mathbb E J_s .
\]
Take b as in Crossings, large enough for the bounds of
[Raw](../bands/RAW.md). For every \(0<\rho<1\) and
\(\eta>0\) there are constants \(c,C>0\) such that
at every maximal increment in Chronology, for
\(s\le n\) and \(\log^2(s+2)\ge C\log(N+2)\),
\[
 \Pr\{J_s\le s^{1-\rho}\}\le 2^{-c\log^2(s+2)},\qquad
 \Pr\{J_s\ge\eta s\}\le 2^{-cs}.                              \tag{1}
\]
In particular the same law simultaneously has
\(s^{1-\rho}<J_s<\eta s\) on **every prefix**
\(s_0\le s\le n\), except on an event of probability
\(O(2^{-c'\log^2(s_0+2)})\) for a smaller \(c'>0\),
if \(\log^2(s_0+2)\ge C\log(N+2)\). This uses only
summation of the two tails, for instance by dyadic
ranges. For every sequence with
\(\log^2(s+2)/\log(N+2)\to\infty\) one obtains
\[
                 B_s=o(s),\qquad
               \frac{\log B_s}{\log s}\longrightarrow 1 .
\]
If maximal increments do not exist for arbitrarily
large N the asymptotic statements are vacuous.

## 1. Dense prefixes

It suffices for the upper tail to assume
\(s\ge C\log(N+2)\), possibly with a different C.
If no uniform constants exist, there is a sequence with
\(s/\log(N+2)\to\infty\) and
\(z=\Pr\{J_s\ge\eta s\}=2^{-o(s)}\).
Condition on that event. The prefix probability inequalities
of Chronology §3 still hold with the extra
\(\log(1/z)=o(s)\) in the log costs. The empirical clock
tests of Chronology (10) still hold in probability on this
prefix by (9), since their exponential decay absorbs
the conditioning factor. Thus the argument for (4) of
that note applies to this conditioned sequence at s.
More explicitly, take the bin precision
\(g=\lfloor\gamma(bs+1)\rfloor\) in Chronology (2).
The residual entropy lost in the bin is at most one bit,
so for the conditional law one has
\[
                \tfrac56 H_s-D_s-V_s\ge-o(s).
\]
The limiting finite-tower contradiction of
[Real Packet §2](REAL_PACKET.md) excludes a positive
density of jumps. This contradicts the event used for
conditioning.

## 2. Sparse prefixes

Suppose instead that the claimed lower tail estimate
has no uniform constants. Take a sequence with
\(\log(N+2)=o(\log^2(s+2))\) on which the event
\(J_s\le s^{1-\rho}\) has probability
\(z=2^{-o(\log^2(s+2))}\). These counterexample
sequences in the two cases can be chosen by taking
\(C\to\infty\) and \(c\downarrow0\).
Condition on this event for the rest of the proof.
Write \(b_j=\mathbb E J_j\) under the conditioned law.

At every \(s/3\le j\le2s/3\) the last inequality
accompanying Chronology (3) holds in that law with
total error
\[
             O(\log(N+2))+\log(1/z)=o(\log^2(j+2)).
\]
Consequently the proof of Chronology (5), or the
argument leading to [Flood (10)](../sieve/FLOOD.md),
gives uniformly for these j
\[
 b_j\gg\log^2(s+2),\qquad
 K_j+V_j+\mathbb E\sum_{\text{items to }j}\log(2+h)
                                                        =O(b_j).
\]
Here \(K_j\) uses the causal clock divergences within
the conditioned law. The first estimate absorbs the
full conditioning error by telescoping as in
[Thermal (8a)](THERMAL.md).

Put \(\rho'=\rho/2\) and \(l=\lceil s^{1-\rho'/16}\rceil\).
For some j in the indicated range
\[
                 b_j-b_{j-l}\le b_j/\log^2(s+2).
\]
Otherwise the bounded increasing sequence \(1\le b_j\le s+1\)
would grow by at least the factor
\((1-1/\log^2(s+2))^{-1}\) on each of
\(\gg s/l\) successive steps, an impossibility.
As in Crossings §1 the last l labels have entropy
\(o(b_j)\), by the binary entropy bound on the
jump indicators and the fixed finite label alphabet.

There are at most \(j^{1-\rho'}\) jumps in the prefix
of length j on every sample, for large s. Apply Islands
§1 on that single interval with normalization \(b_j\),
supplying also the omitted labels and the initial sign.
The clock marginal divergence is at most \(K_j\).
All the side data have entropy \(o(b_j)\). Thus after
conditioning on the data there is no label entropy
in the chronological chain rule. The sum of the
conditional clock divergences can only increase, by
convexity. Before this further conditioning we therefore
have
\[
                        H_j-D_j\le -K_j+o(b_j).
\]
The prefix inequality above yields
\(K_j+V_j=o(b_j)\), contrary to Raw (16) on the
prefix. The initial phase is given by the sign, and
the incoming phases are nonzero by the ternary
denominator argument of Thermal. This proves (1).
