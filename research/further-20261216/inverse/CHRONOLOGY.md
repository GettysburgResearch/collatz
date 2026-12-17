# One lift law for all prefix tests

**Proposed written theorem.** This uses the estimates in
[Real Packet](REAL_PACKET.md) with their stated inputs.
The additional selection is by finite convex separation.
It provides one clock marginal with a physical word law,
while retaining frequency inequalities at every prefix.
No growth hypothesis on the record masses is imposed.
We use binary logs.

## 1. Statement

Take a maximal increment N as in Real Packet §2,
writing \(U=U_{N+1}\). Keep the same split \(N=m+bn\),
the retained inverse measure \(\nu\), the terminal y,
and the clocks C with reference law \(\pi^n\) of
[Thermal §§1–2](THERMAL.md). For full clock strings c
write
\[
  A(c)=\int(g^+_c+g^-_c)\,d\nu,\qquad
  J(c)=\int(g^+_c-g^-_c)\,d\nu,\qquad
  Z=\left|\sum_c \pi^n(c)J(c)\right|
                              \ge U/(2(N+2)^2).
\]
Let the labels be \(a_{-1}=\pm1\), then \(a_0,\ldots,a_{n-1}\)
with the equations of Thermal and \(x_0=a_{-1}/3\).
There is a single joint probability of the clocks
and these labels with the following properties.

* Its full clock marginal P satisfies
\[
                     P(c)\le 2\pi^n(c) A(c)/Z .                   \tag{1}
\]
* For \(0\le s\le n\) let
\[
 \begin{split}
  H_s&=H(a_{[-1,s)}\mid C_{[0,s)}),\qquad
  D_s=D(\mathcal L(C_{[0,s)})\Vert\pi^s),\\
  V_s&=-\mathbb E\sum_{0\le i<s}\log|\Phi_{C_i}(x_{i+1})|,
                     \qquad \Theta_s=M x_s\bmod1 .
 \end{split}
\]
Then simultaneously for every s and
\(1\le g\le\gamma(bn+1)\), g integral,
\[
 \boxed{\displaystyle
   H_s-D_s-V_s-\tfrac16 H([\Theta_s]_g\mid C_{[0,s)})
                             \ge-o(g)-O(\log(N+2)).}              \tag{2}
\]
The real bin is the one in Real Packet (2). The error
\(o(g)\) is a single function of g alone. The coefficient
of the entropy term can also be replaced by \(1/d\)
for any \(d\ge6\).
* At the final date the unbinned inequality
\[
  H_n-D_n-V_n+\mathbb E\log(|\widehat\nu(\Theta_n)|/U)
                                             \ge-O(\log(N+2))    \tag{3}
\]
holds too. At all dates one has
\(H_s-D_s-V_s\ge-O(\log(N+2))\).

Here are consequences valid along any sequence of such N
tending to infinity. Write \(B_s\) for the expected number
of jumps in \([-1,s)\). For every sequence of prefix lengths
\(s\le n\) with \(s/\log(N+2)\to\infty\), the empirical
distribution of every fixed clock cylinder in that prefix
converges in probability to its iid value, and
\[
                         B_s=o(s).                              \tag{4}
\]
There is also the lower bound
\[
          B_s\gg\log^2(s+2)\qquad
               \text{if }\log^2(s+2)/\log(N+2)\to\infty .        \tag{5}
\]
No conclusion eliminating this range of jump counts is
asserted here.

## 2. A sampler on a prescribed set

First take any subset \(\Omega\) of clock strings on
which
\[
            \left|\sum_{c\in\Omega}\pi^n(c)J(c)\right|
                                                        \ge Z/2.
\]
We construct one law supported on this set of clocks and
satisfying (2)–(3), without imposing (1) for now.

The operator for a fixed block clock t is
\[
  (\mathcal K_t f)(z)=
     \mathbb E_{w\mid t}
        Q_t\mathbf 1_{Q_t\mid Mz-D(w)}
                       f((Mz-D(w))/Q_t),
\]
where \(D(w)\) is the block digit in Thermal §2.
For \(e_\theta(z)=\exp(2\pi\mathrm i\theta z)\) one has
\[
     (\mathcal K_t e_\theta)(z)=
        \sum_{Q_t x=\theta\bmod1}
                       \overline{\Phi_t(x)}e_{Mx}(z).             \tag{6}
\]
This follows by expanding the indicator on the Q-grid.
The initial signed density is
\(K1-1=1_{z\equiv2\bmod3}-1/3\).
Its two nonzero Fourier terms have coefficients of modulus
\(1/3\), and indices \(M(\pm1/3)\bmod1\), since M is a
power of two.

Use positive measures on the integers. For a clock
prefix \(c_{<s}\) define
\[
 \nu_s(c_{<s})=
    \sum_{c_{[s,n)}}\pi^{n-s}(c_{[s,n)})\,
        1_{c\in\Omega}
       (\mathcal K_{c_{n-1}}\cdots\mathcal K_{c_s})^*\nu .
\]
The adjoint notation means integration of the indicated
operator against \(\nu\). Thus at \(s=n\) the measure
is \(1_{c\in\Omega}\nu\). At earlier s this is a
weighted family of records of length \(m+b(n-s)\) ending
at y, with the ordinary record weights. In fact each
accepted word determines its own suffix clocks and the
probabilities restore the Bernoulli weights, with one
factor three per odd departure on a legal branch.
Every word is a record by Thermal (3). Its scale is
at least
\[
                      \gamma(bn+1)-(\gamma-1)b(n-s).             \tag{7}
\]
In particular every \(\nu_s\) has mass at most U.

Write \(L_s(c_{<s},x)=|\int e_{Mx}\,d\nu_s(c_{<s})|\).
The initial sum \(\sum_{x=\pm1/3} L_0(x)/3\) is at least
\(Z/2\) by (6) and the choice of \(\Omega\). Sample the
initial label proportionally to \(L_0(x_0)\).
At each subsequent step use probabilities proportional
to
\[
       \pi(t)|\Phi_t(x_{i+1})| L_{i+1}(c_{<i}t,x_{i+1})
\]
on choices of next clock t and compatible centered
next phase, equivalently next label. The normalizer
is at least \(L_i(c_{<i},x_i)\) by (6). All visited
states have positive L, by construction. The final
clock string belongs to \(\Omega\).

For each s the log of the joint probability of an
initial label and the s following clock-label pairs
is at most
\[
  \log(2/Z)+\log\pi^s(c_{<s})
        +\sum_{i<s}\log|\Phi_{c_i}(x_{i+1})|
           +\log L_s(c_{<s},x_s),
\]
by cancellation of successive L factors. Consequently
\[
        H_s-D_s-V_s+\mathbb E\log(L_s/U)
                                      \ge-O(\log(N+2)).         \tag{8}
\]
This also gives the last assertion accompanying (3),
and yields (3) at the endpoint.

There is a minor scale issue if using Real Packet (2)
for \(\nu_s\) with g larger than the lower bound in (7).
We handle it by discarding the records of scale below
\(\gamma(bn+1)\) **in the Fourier upper bound only**.
For each fixed grade and length \(l=m+b(n-s)\), these
records have at most \(O((l+1)2^{\gamma(bn+1)})\)
origins, and each has weight at most
\(2^{-\lambda(1-1/\gamma)l}\), by Ladders §1.
Take the small constant in \(bn\le c m\) of Thermal
small enough that even after multiplying the sixth
power of their total mass by \(2^{\gamma(bn+1)}\)
the result decreases exponentially in m. This choice
is uniform in the prefix and s. Hence the bin-supremum
bound proving Real Packet (2), with normalizer U,
holds for the whole \(\nu_s\) for all indicated g, by
the triangle inequality. Applying it conditionally on
the prefix clocks to (8) gives (2).

## 3. Simultaneous physical domination

The finite convex hull of the constructed laws for the
various \(\Omega\) still satisfies (2)–(3). In fact
average the **pointwise** prefix probability bounds
before (8) over the mixture, with weights independent of
the observed prefix. This replaces \(L_s\) by its mixture
with the same weights. At each fixed prefix of clocks
the bin-supremum sixth norm used after (8) is preserved
as an upper bound by the triangle inequality. For this
argument one can regard \(L_s\) as a function of the
frequency \(Mx\), defined by the same integral on the whole
circle. The endpoint measure \(\nu\) is common on all
supported strings, so at date n the mixture is bounded
above by \(|\widehat\nu(\Theta_n)|\). This proves (2)–(3)
and the last assertion accompanying them. Moreover,
**all these prefix and endpoint inequalities persist
under conditioning on any event of probability z>0**,
with an extra \(\log(1/z)\) in the error. Indeed the
prefix probability bounds increase by at most the
factor \(1/z\), without any restriction on what the
event tests.

Project this compact convex hull to the full clock
marginals. It intersects the coordinate box
\(0\le p(c)\le R(c)=2\pi^n(c)A(c)/Z\).
Otherwise strict separation gives a linear test f
whose minimum on the projected hull exceeds its
maximum on the box. Replacing f by its positive part
preserves this property. Write
\(L=\sum_c f(c)R(c)\) and take
\(\Omega=\{c:f(c)\le L\}\). The removed strings have
total \(\pi^n A\) mass at most \(Z/2\), directly
also if \(L=0\). Since \(|J|\le A\), the selected
set meets the signed lower bound in §2. Its sampler
has expectation of f at most L, a contradiction.
This proves the existence of a law satisfying (1)–(3).

With this marginal, sample W conditionally on the clocks
as in Thermal §4, from the actual positive word weights
in A. In addition to the entropy bound of Real Packet
(3), the law of each full word with branch satisfies
\[
                        \Pr(W=w)\le 2 a^{e(w)}/Z,               \tag{9}
\]
where e counts even departures. This follows from (1)
since the contribution of w to A is
\(a^{e(w)}/\pi^n(c)\).

## 4. Prefix implications

For a fixed clock cylinder and tolerance, the total
physical weight of words violating the empirical test
on a prefix of s clocks is at most
\[
                      C U\,2^{-c' s},                            \tag{10}
\]
for positive constants independent of s and N.
Split at the last strict record up to the end of the
prefix, counting the optional initial bit as part of
that prefix if present. If the boundary itself is a
record, use the empty crossing piece. Otherwise remove
the whole piece between successive records crossing the
boundary. There are at most l possible placements of a
piece of length l and its weighted mass is exponentially
decreasing in l, as in Thermal §3. The suffix after the
piece has weight at most U. For a sufficiently short
crossing piece the preceding record still violates a
fixed tolerance. Apply the first assertion of Thermal
§3 on this preceding record, which needs no polynomial
hypothesis. For longer crossing pieces use the uniform
subexponential bound for preceding records from that same
argument and absorb it in the exponential decay in l.
The alignment can discard the optional initial bit,
and the clock cylinder test follows from the Bernoulli
overlapping-pattern test as in Real Packet §2. This
proves (10) after summing the lengths. By (9) the
claimed empirical convergence follows whenever
\(s/\log(N+2)\to\infty\).

For (4), if \(B_s\gg s\) on such a sequence, take
\(g=\lfloor\gamma(bs+1)\rfloor\) in (2). The possible
frequencies form a trit grid of order at most
\(3^{bs+1}\), with distinct terminal residues for
distinct label lists at the given clocks. Thus the bin
retains all but at most one bit of \(H_s\).
The finite-tower argument of Real Packet (6) applies
on this prefix with the empirical convergence just
proved. It gives a contradiction, proving (4).

For (5), the last bound accompanying (3), the causal
chain rule and Gaps (11) from Thermal §4 show that
the causal clock divergence through s is
\(O(B_s+\log(N+2))\). Telescope the increasing
\(\log^2\) function as in Thermal (8a) to obtain
\(\log^2(s+2)\ll B_s+\log(N+2)\). This proves (5).


## 5. Using the sparse prediction estimate

With the additional inputs
[Shadow](../sieve/SHADOW.md) and [Raw (16)](../bands/RAW.md),
choose b large enough also for the latter with error
parameter one. Then (5) can be strengthened as follows.
On every sequence in (5),
\[
                 \liminf \frac{\log B_s}{\log s}>0 .             \tag{11}
\]
This uses the proof of [Flood §3](../sieve/FLOOD.md),
with the full horizon N in the logarithmic errors.
We detail this adjustment.

If \(B_s=s^{o(1)}\) on a subsequence, condition on the
event that there are at most \(2B_s\) jumps through s,
of probability at least one half. For every
\(s/3\le j\le2s/3\) the modified law still satisfies
the last bound accompanying (3) at j, with one extra
bit in the error. Thus (5) still holds at j for its
modified expected jump count \(B'_j\), uniformly in j.
The causal clock divergence and mask costs through
j are \(O(B'_j)\), as is the expected sum of log item
lengths through j, by Gaps (3),(11) and
\(\log(N+2)=o(B'_j)\).

As in Flood §3 choose j by averaging so that the last
\(\lceil j^{3/4}\rceil\) dates before j have expected
jump count \(O(s^{-1/4+o(1)})\). The entropy of those
labels is \(o(1)\) by the finite alphabet and binary
entropy bound for the jump set. The entire prefix to
j now has at most \(j^{o(1)}\) jumps on every sample.
Use Shadow on this single prefix with its terminal
omission, supplying the omitted labels and the extra
initial sign separately. The necessary side information
has entropy \(o(B'_j)\). The labels are then causally
determined, so the chronological chain rule and the
prefix inequality give
\[
                 K'_j+V'_j\le o(B'_j)+O(\log(N+2))
                                            =o(B'_j),
\]
where the prime denotes the quantities in the modified
law. This contradicts Raw (16), proving (11).
