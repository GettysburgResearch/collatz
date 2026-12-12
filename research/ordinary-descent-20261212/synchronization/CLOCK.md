# The physical clock up to first count equality

Use the ordered pair of [PAIR](PAIR.md) and let \(\tau\) be
the time to gap zero, starting at a positive integer gap h.
For every fixed \(C<\infty\), uniformly in the integer offset
and \(1\le h\le C\sqrt n\), as \(n\to\infty\),
\[
         \Pr(\tau>n)=(1+o(1))\,\mathrm{erf}(h/\sqrt n),
    \qquad \mathrm{erf}(v)=\frac2{\sqrt\pi}\int_0^v e^{-u^2}\,du.
                                                                    \tag{1}
\]
Here the error is **relative**, down to \(h=1\).
We give the details to specify the uniformity used in
[RANGE](RANGE.md). This is a version of the clock argument of
[Weaver, paper 13, Lemma 5, Theorem 6 and Lemma 7](https://rstation.ai/problems/collatz/papers/13)
and of Leen's earlier method cited there. We use a deterministic
cutoff within each block to treat both the last partial block
and an arbitrary initial gap. No asymptotic independence of
the two trajectories is assumed.

## 1. A block of jumps

Each mismatch of the parities is a jump. Use a fresh independent
fair sign at each jump, and separate independent fair bits while
waiting for each jump, as in PAIR. The signed increment is
predictably zero or a fair sign. At level k a wait, including
the jump, is dominated by
\(v_k+G,\ v_k=\nu_2(3^k-1)\le 2+\nu_2(k)\), for a fresh
positive geometric G of parameter \(1/2\).

Take \(m=\lfloor\sqrt n\rfloor\), starting a block at any
gap between 1 and \(3n\). Stop at death (gap 0), the m-th
jump, or \(B=\lceil m\log^2 n\rceil\) physical dates, whichever
comes first. Write L for this duration. The probability of
reaching the cutoff is \(O_A(n^{-A})\) for every A by the
geometric exponential moment, since all levels are at most
\(4n\). Let E be the event that m jumps are completed by the
cutoff, including possible death on jump m, and
\[
                             |L-2m|>\delta m
\]
for a fixed \(\delta>0\). We claim \(\Pr(E)=o(1)\) uniformly.
Otherwise one side of this deviation has probability \(\rho\)
bounded below on a sequence. Condition on that side. Write
\(\eta\) for the conditional expected occupation measure of
pre-step pairs \((k,c)\), divided by the conditional expected
time M. It is a probability, and
\[
                    \eta\{c\text{ odd}\}=m/M.
\]

Let P be the fair transition kernel of the ordered pair, with
any continuation after reaching zero. The conditional stopped
bit string has relative entropy \(\log(1/\rho)\) against the
original stopped law, since the event is decided at the stop.
By the chain rule this is the conditional expected sum of the
one-step relative entropies. Pinsker and Cauchy–Schwarz bound
the conditional expected sum of absolute differences in the
probability of a 1 from \(1/2\) by \(\sqrt{M\log(1/\rho)/2}\).
For a test with values in \([0,1]\), the cumulative conditional
drifts telescope up to bounded endpoints. Thus
\[
          \|\eta P-\eta\|_{\rm TV}
                \le M^{-1}+\sqrt{\log(1/\rho)/(2M)}=o(1).        \tag{2}
\]
The kernel transition from a positive level is the one in
PAIR, without reordering the coordinates on a step reaching zero.

For each fixed r and each class a, the limiting upper bound
on \(\eta\{k\equiv a\bmod 2^r\}\) is \(O_\rho((r+1)2^{-r})\).
Indeed before conditioning, the levels at the starts of the
successive waits are dominated in occurrence by the first m
positions of an unrestricted simple walk. For a progression
of step d, the probability of a visit at jump index j is at
most \(C(d^{-1}+(1+j)^{-1/2})\), by a binomial Gaussian
upper bound and summation along the progression. Multiply
each visit by the conditional mean bound \(4+\nu_2(k)\).
On a nonzero residue the latter is at most \(4+r\).
On the zero residue sum the bounds for \(2^i\mid k\) from
\(i=r+1\) through \(\lfloor\log_2(4n)\rfloor\), in addition
to the \(4+r\) bound. Only positive levels are counted.
After dividing by \(\rho M\ge\rho m\) the additional error
\(O_\rho((\log n)/\sqrt m)\) tends to zero. This proves
the assertion without conditioning on the final gap.

## 2. Entropy of the two parities

Independently of \((k,c)\sim\eta\), sample binary Haar X
and form \(Y=3^kX+c\). The law of the pair after applying T
in each coordinate is the same construction with parameters
distributed as \(\eta P\), since the first updated state is
fresh Haar conditional on the transition. Thus (2) implies
approximate stationarity. For every **fixed** b the joint
Shannon entropy in bits of the next b parity pairs is at most
\[
                       b(1+H_2(m/M))+o(1).
\]
Indeed the first pair has fair marginals and mismatch
probability \(m/M\), and the next finitely many have the
same law up to vanishing total variation. Here \(H_2\)
is binary entropy in bits.

On the other hand, draw two independent parameter samples.
For their two independent Haar inputs to agree modulo \(2^b\)
costs \(2^{-b}\). Given agreement the residue is uniform.
Agreement of the outputs costs at most
\(2^{-b}2^{\min(b,\nu_2(3^k-3^{k'}))}\) by the linear
congruence. For \(k\ne k'\) the valuation is at most
\(2+\nu_2(k-k')\), and we set \(\nu_2(0)=\infty\).
The class estimate in §1 and summation of the valuation
tails give a limiting upper bound
\(C_\rho(1+b)^2 4^{-b}\) for the collision probability.
Parity coding is bijective at this precision. Shannon entropy
dominates collision entropy, so
\[
                    b(1-H_2(m/M))\le
                      2\log_2(1+b)+O_\rho(1)+o(1).
\]
First take n to infinity and then b to infinity. This forces
\(m/M\to1/2\), contradicting the chosen one-sided deviation.
This proves the claim.

## 3. Stopping at a physical horizon

Successively attempt the blocks until death or physical
time n, letting the last attempted block run to its own stop
if necessary. There are at most \(1+\lfloor n/m\rfloor\)
attempts in the absence of a cutoff. The cutoff at any attempt
costs \(O_A(n^{-A})\) by §1. All entrance levels are at most
\(h+n\le3n\) for large n. For any fixed \(\delta>0\) the
number of complete deviating blocks exceeds \(\delta n/m\)
with probability \(O_A(n^{-A})\), by the uniform conditional
bound in §1 and the binomial exponential bound (one may pad
with zero indicators).

We also need control of the **total duration** of the bad
blocks. A geometric bound using only the worst possible
valuation at every jump would lose a logarithm. Here is a
uniform second moment argument that avoids this loss.
For a block, let R be the duration through death, m jumps
or cutoff, including an incomplete last wait. Then
\[
                              \mathbb E R^2\ll m^2 .              \tag{3}
\]
Indeed Cauchy–Schwarz bounds it by m times the sum of the
second moments of the individual waits, using zeros after
death. Conditional on reaching k the second moment is
\(O((4+\nu_2(k))^2)\). The progression estimate of §1,
summed with weights \(O(1+i)\) at depth i, bounds the sum
of the moments by \(O(m+\sqrt m\log^2 n)=O(m)\).
Hence the expected duration of a complete deviating block
times its indicator is \(o(m)\) uniformly. This variable
is bounded by B. After subtracting conditional means, Azuma's
inequality over the attempts shows that their total duration
exceeds \(\delta n\) with probability
\(O(\exp(-c_\delta n/(m\log^4 n)))\). Include the cutoff in
the stopping rule for the sequence of attempts. On the good
event the last partial block costs at most \(B=o(n)\).

Let H be the total number of jumps to death and let
\(p_j(h)=\Pr(H>j)\). It follows that, for any fixed
\(0<\epsilon<1/2\), taking \(\delta\) sufficiently small,
\[
 p_{\lceil (1/2+\epsilon)n\rceil}(h)-O_A(n^{-A})
 \ \le\ \Pr(\tau>n)\
 \le\ p_{\lfloor(1/2-\epsilon)n\rfloor}(h)+O_A(n^{-A}).
\]
Indeed through time \(\min(\tau,n)\) the physical duration
differs from twice the number of jumps by at most
\(O(\delta n)+o(n)\) off the exceptional set.
By reflection \(p_j(h)=\Pr(-h<S_j\le h)\) for a simple walk
from 0. Uniformly for \(1\le h\le C'\sqrt j\), this is
\((1+o(1))\mathrm{erf}(h/\sqrt{2j})\) by Stirling on the
parity lattice. The half-open interval contains exactly h
sites on that lattice, so the relative estimate holds also
for bounded h. The probabilities are \(\gg n^{-1/2}\) here.
Let \(\epsilon\downarrow0\), using concavity of the error
function on the positive axis. This gives (1).
