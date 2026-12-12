# What a positive entropy shortcut limit must look like at the other primes

**PROPOSED written theorems.** We prove full marginal entropy
dimension at arbitrary auxiliary moduli. Under a condition on the
erasure of finite parity blocks we also prove an exact conditional
Haar law above a fixed modulus. The proofs use
[ALTERNATING](ALTERNATING.md) and a gap calculation given below.
They require no geometric distribution assumption on the gaps and
no inverse multiplicity estimate.

## 1. Statements

Use the compact additive group
\[
       R=\varprojlim_{(M,6)=1}\mathbb Z/M\mathbb Z
         =\prod_{\ell\ {\rm prime},\ \ell\ge5}\mathbb Z_\ell .
\]
For \(X\in R\) write \([X]_M\) for the residue modulo M.
Both two and three are units of R.

Let \((E_i,X_i)_{i\in\mathbb Z}\) be a stationary ergodic process
on \(\{0,1\}\times R\) with
\[
                   2X_{i+1}=3^{E_i}X_i+E_i .                  \tag{1}
\]
Use natural logarithms. Suppose the parity tape E has entropy
rate \(h>0\). Then

\[
 \boxed{\displaystyle H([X_0]_M)=\log M-o(\log M)
                \quad\text{as } M\to\infty,\quad(M,6)=1 .}      \tag{2}
\]

This has no restriction on the prime factorization of M.
For instance, a set in R projecting into
\(O(M^{1-\epsilon})\) residues for infinitely many such M
has measure zero for the law of \(X_0\), by splitting the
entropy by the indicator of the set.

There is a second conclusion. Call a stationary tape **bilaterally
deterministic** if for every n the block from 0 through \(n-1\)
is a measurable function almost surely of the exterior bits,
those at \(i<0\) or \(i\ge n\). If E is not bilaterally
deterministic then there exists a **fixed** positive integer d
prime to six such that
\[
  \boxed{\quad \mathcal L(X_0\mid (E_i)_{i\in\mathbb Z})
       \ \text{is invariant under translations by }dR
                                                \text{ a.s.}\quad}        \tag{3}
\]
Equivalently, given the tape and the residue modulo d, the
conditional law on that coset is Haar. For iid parity of any
bias strictly between zero and one, one can take \(d=1\).

These statements apply to ergodic components of empirical
limits of any ordinary shortcut trajectory, using for \(E_i\)
its bit and for \(X_i\) its simultaneous residues. One can
take a two-sided limit by arbitrarily completing entries
before the start, since the fraction of affected windows of
any fixed length tends to zero. The local relation (1) is
closed and passes to the limits.

In (2), the entropy is taken **after passing to a stationary
law**. We prove no equidistribution at moduli increasing with
the length of the original empirical sample. We do not know
that a hypothetical nonrepeating trajectory has a limit
with positive parity entropy, or how to contradict such
a trajectory using (2) or (3).

## 2. The conditional law at a cut

For fixed M the update (1) is invertible on the residues
for each bit. By the entropy argument of
[ALTERNATING §3](ALTERNATING.md), for every n, with
\(W=E_0\ldots E_{n-1}\),
\[
          H(W\mid[X_0]_M)=H(W\mid[X_n]_M)\ge nh.               \tag{4}
\]
The same proof works for a stationary word process with
a countable one-letter alphabet of finite entropy and
a finite state updated by permutations indexed by letters.

Write \(\mathcal P_i=\sigma(E_j:j<i)\),
\(\mathcal F_i=\sigma(E_j:j\ge i)\). In fact \(X_i\)
and \(\mathcal F_i\) are conditionally independent given
\(\mathcal P_i\). To see this for a fixed modulus, the
decreasing one-letter conditional entropies in the proof
of (4) tend to h. By stationarity and martingale convergence
this gives
\[
      H(E_i\mid\mathcal P_i,[X_i]_M)=h=H(E_i\mid\mathcal P_i).
\]
Given a prefix of the future, the updated residue and
the initial residue determine each other. The chain rule
therefore gives conditional independence of every future
block. Passing to increasing moduli divisible eventually
by each fixed modulus proves the assertion for \(X_i\).
Time reversal gives the version with past and future
interchanged. In particular
\[
 \lambda_i=\mathcal L(X_i\mid (E_j)_{j\in\mathbb Z})
         =\mathcal L(X_i\mid\mathcal P_i)
         =\mathcal L(X_i\mid\mathcal F_i) \qquad\text{a.s.}       \tag{5}
\]
The process of these conditional laws can be chosen
stationary and is an ergodic factor. With
\(F_e(x)=(3^e x+e)/2\) it satisfies
\(\lambda_{i+1}=(F_{E_i})_*\lambda_i\).

## 3. The stabilizer and erased words

We prove (3). For any fixed positive integer d, invariance
under translation by d is equivalent by continuity to
invariance under the closure \(dR\) of integer multiples
of d. As \(F_e\) has unit slope in R, the event that
\(\lambda_i\) has period d is invariant in time. If any
such event has positive probability, it has probability
one and (3) follows, with factors of two and three removed
from d.

Suppose there is no such period. Use the countable group
of affine maps
\[
             x\longmapsto 2^a3^b x+c,\quad a,b\in\mathbb Z,
                                      \quad c\in\mathbb Z[1/6].
\]
Almost surely the stabilizer of \(\lambda_i\) in this group
contains no nonzero translation, since one could clear its
denominator by iteration. Thus the stabilizer is abelian,
as all commutators are translations. The stabilizers at
successive dates are conjugate by \(F_{E_i}\). If one is
nontrivial with positive probability, they are almost
surely all nontrivial. Viewed as rational affine maps, all
its nonidentity elements must have the same unique fixed
point \(r_i\in\mathbb Q\), because they commute. This
point is measurable by enumerating the group. We have a
stationary rational process
\[
                          r_{i+1}=F_{E_i}(r_i).
\]
Almost surely every \(r_i\) is dyadically integral.
Indeed on \(v_2(r_i)<0\) the valuation decreases by one
at each step. Stationarity then forces that event to have
probability zero, by taking arbitrarily negative thresholds.
Use \(v_2(0)=+\infty\). Now the bit is forced by the
parity of \(r_i\), so that this is a deterministic
stationary evolution on a countable set. Every atom of
positive mass lies on a cycle by recurrence. Ergodicity
then gives a single cycle, contradicting positive h.

Thus the stabilizer is trivial. For fixed n the two
laws \(\lambda_0,\lambda_n\) are determined by the
exterior of the n-bit block by (5). At most one group
element sends the former to the latter. Distinct n-bit
words give distinct affine maps. Indeed the slope
recovers the number q of ones and the translation is
\(B/2^n\) with
\[
       B=\sum_{i=0}^{n-1} E_i\,2^i3^{q-Q_{i+1}},\qquad
                       Q_j=\sum_{i<j,\,i\ge0}E_i .              \tag{6}
\]
The least index with a one is read from the binary
valuation, its coefficient is known and one subtracts
and repeats. Thus the exterior determines the omitted
block and the tape is bilaterally deterministic. This
proves (3).

If the bits are iid, (5) makes \(\lambda_i\) deterministic
since past and future are independent. Both words 01 and
10 send this law to itself. They have identical slope and
translations differing by \(1/4\), a unit in R. Thus the
common law is Haar on R and independent of the tape.

## 4. Two estimates for alternating transitions

The rest of the proof establishes (2) without the erasure
hypothesis. We specify two useful estimates to handle
variable times and variable numbers of odd steps.

Let a stationary letter process of finite one-letter
entropy drive a finite state by permutations as in §2.
Take a word W of length n, and a statistic L of W of
entropy \(o(n)\). First draw L. Use the joint law of a
start state, W and an end state conditional on this L.
Alternate transitions from the initial to the terminal
side and back as in [ALTERNATING §3](ALTERNATING.md),
starting with a draw \(A_0\) of the conditional initial
marginal. The two conditional end marginals may differ.
The same L is retained in every transition. Write
\(A_0,\ldots,A_r\) for the successive states and
\(W_1,\ldots,W_r\) for the redrawn words with r fixed
and even.

For either endpoint of a transition the average conditional
word entropy given the endpoint and L is at least
\(n h_*-H(L)\) by (4), where \(h_*\) is the letter entropy
rate. Each recorded word unconditionally has the law of W.
Writing \(\mathcal C=(A_0,L)\), this gives
\[
 \mathbb E D_{\rm KL}\big(\mathcal L((W_j)_{j=1}^r\mid\mathcal C)
                     \ \Vert\ \mathcal L(W)^{\otimes r}\big)
       =rH(W)-H(W_1,\ldots,W_r\mid\mathcal C)=o(n).             \tag{7}
\]
Indeed the state at a transition is determined by
\(\mathcal C\) and the preceding words. The bounds hold
also for state spaces depending on n because (4) holds
for every finite state space and n.

We use the following consequence of
[ALTERNATING §§4–5](ALTERNATING.md), with \(b=2\) or 3.
Associate to each W a string of n base-b digits scanned
from least to most significant. For a single unconditioned
W, require that the expected maximum atom of any next
q digits given the preceding digits tends to zero as
\(q\to\infty\), uniformly in the positions and n for
which they fit. Use the strings of the r words as
integers \(U_j\bmod b^n\). Then, given \(\epsilon>0\),
for some fixed even r,
\[
    H\left(\sum_{j=1}^r(-1)^{j-1}U_j\bmod b^n
                                   \ \bigg|\ \mathcal C\right)
                          \ge n(\log b-\epsilon)-o(n).          \tag{8}
\]
Indeed (7) passes to the strings by data processing.
Group the digits in k-blocks with \(q/k\) small and
k fixed. In the comparison product at each block, on
average all but a small fraction of the r distributions
have maximum atom modulo \(b^q\) at most \(1/2\).
Except for a small probability, at least half are
such laws, giving arbitrarily small Fourier moduli at
characters of order \(>b^q\) for large r. Their signed
sum then has entropy at least \((k-q)\log b-o_r(1)\)
on that event. The KL chain rule over blocks, Pinsker
and finite entropy continuity transfer this to the
jointly conditional sum with \(o(n)\) loss as in the
cited proof. The same estimate holds if, for fixed
\(\mathcal C\), the digit string of each word is
transformed by bijections on prefixes of every length.
Use the same transformation in the product comparison
law at that \(\mathcal C\). The maximum conditional
atoms on the realized individual prefixes are unchanged
and the Fourier bound is uniform over the good laws.

In our two uses the signed sum in (8), up to a unit
depending on L, is the reduction of an integer S which
satisfies
\[
    S\bmod M=\Psi_L(A_0,A_r),\qquad
                  \mathbb E(\log(1+|S|)-n\log b)_+=o(n).
\]
Choose \(n=\lfloor\log_b M\rfloor\). The left side of
(8) is then at most
\[
                           H(A_r)+o(n).                         \tag{9}
\]
For the lift from \(S\bmod M\), record
\(J=\lceil\log(1+|S|)\rceil\). Its mean is \(O(n)\)
and entropy \(O(\log(n+1))\) by comparison to a geometric
law. The remaining cost is bounded by the expectation of
\(\log(1+2e^J/M)\), which is \(o(n)\). Since r is even,
\(A_r\) has the unconditional initial marginal.

## 5. Binary blocks when the odd frequency is small

Put \(p=\Pr(E_0=1)\). Suppose first that
\(p\le\alpha=\log_3 2\). Use W as in (4), \(L=Q_n\),
\(b=2\), and the states \([X_i]_M\).
The affine equality
\[
                  2^n X_n=3^L X_0+B
\]
with B from (6) gives for the alternating signed sum S
of the B values
\[
                    S\equiv3^L(A_r-A_0)\pmod M.                 \tag{10}
\]
By the ergodic theorem
\(\max_{j\le n}|Q_j-pj|=o(n)\) almost surely and in
mean. Thus each nonzero term of B has logarithm at
most \(n\log2+o(n)\), with the error bounded in mean
as well. The same positive-part bound in §4 follows
for S by the fixed number of terms and the word
marginals.

Use the bits of W in chronological order as low-to-high
digits. They meet the maximum-atom requirement by the
positive entropy argument of
[ALTERNATING §4](ALTERNATING.md), now conditioning on
past bits. For fixed L the conversion to
\(U=B\bmod2^n\) is bijective at every prefix. In (6)
use the same formula modulo \(2^n\) even on words with
a different number of ones, interpreting negative
exponents of three as units. With a preceding prefix
known, the next bit changes the next digit of B by an
odd multiple of one. This gives the prefix bijections
for (8). Applying (8)–(10) and letting \(\epsilon\)
decrease proves (2) in this case.

## 6. Ternary uncertainty from arbitrary positive-entropy gaps

We need a property of any stationary ergodic sequence
of positive integers \((G_i)_{i\in\mathbb Z}\) of finite
mean and positive entropy rate. Define
\[
 C_i=\sum_{j\ge0}3^j2^{-(G_i+\cdots+G_{i+j})}\in\mathbb Z_3,
       \qquad   2^{G_i}C_i=1+3C_{i+1}.
\]
Write \(\mathcal D_i=\sigma(G_j:j<i)\). Then the law of
\(C_i\) conditional on \(\mathcal D_i\) is almost surely
nonatomic. The following direct argument uses the reverse
representation of
[PR 231, ERGODIC §3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md).
We include the proof to avoid needing the full dimension
result there.

At the realized \(C_i\), the event of being an atom of
its conditional law is shift invariant modulo null sets.
Indeed this law is a countable mixture over the next gap,
each component an injective affine image of the conditional
law of \(C_{i+1}\) given \(\mathcal D_{i+1}\).
Within a sampled component, every atom is an atom of the
mixture. Conversely a draw from the component hits the
countable set of mixture atoms only at atoms of its own
law almost surely. This proves the claim.

If the conditional laws were almost surely purely atomic,
we would have
\[
             H(C_0\bmod3^m\mid\mathcal D_0)=o(m).
\]
For each such law retain a finite set of atoms carrying
arbitrarily high probability. This gives the pointwise
limit after division by m, and bounded convergence gives
the displayed estimate. Removing \(\mathcal D_0\) costs
at most the mutual information of the first m gaps
with their past, which is \(o(m)\) by the entropy rate
identity. Finite one-gap entropy follows from the mean
bound. Therefore also \(H(C_0\bmod3^m)=o(m)\).

Take \(W=(G_0,\ldots,G_{n-1})\), let
\(T_i=\sum_{j=0}^{i-1}G_j\), \(L=T_n\), and set
\[
              B=\sum_{i=0}^{n-1}3^i2^{L-T_{i+1}}
                      =2^L C_0-3^n C_n.                         \tag{11}
\]
The integer L has entropy \(O(\log(n+1))\). For any
fixed large integer K the residue \(B\bmod3^{Kn}\)
given L has entropy \(o(n)\), by the displayed identity
and stationarity. Fix \(D>\mathbb E G_0\). On \(L\le Dn\)
take K so large that \(B<3^{Kn}\), using
\(B\le 3^n2^L\). Given B and L the word W is recovered
by reading the strictly increasing binary exponents in
reverse index order, using the known odd coefficients
in (11). On \(L>Dn\) the entropy cost given L is at
most \((\log2)\mathbb E[L;L>Dn]=o(n)\) after averaging,
by counting compositions and using \(L/n\to\mathbb E G_0\)
in \(L^1\). This convergence follows from the ergodic
theorem and truncation. We would obtain \(H(W)=o(n)\),
contrary to positive entropy. By ergodicity this excludes
any atoms almost surely.

It follows that \(U=C_0\bmod3^n\), a function of W, meets
the maximum-atom requirement in §4. Indeed the first j
trits are fixed given \(\mathcal D_j\). Given that field,
the next q trits are an invertible affine transformation
of \(C_j\bmod3^q\) by the recurrence. The expected largest
atom of this conditional distribution tends to zero as
q tends to infinity by nonatomicity, compactness and
bounded convergence. Conditioning on just the first j
trits can only decrease this expectation. The estimate
is uniform in j by stationarity.

## 7. Large odd frequencies and the gap clock

Now suppose \(p>\log_3 2\). Condition on \(E_0=1\), and
use as successive cuts the times of odd departures, in
**backwards** order. Let \(Y_i\in R\) be the auxiliary
state at cut i, \(G_i\) the number of steps to the
next cut in this order. This induced process is stationary
ergodic with \(\mathbb E G_i=1/p\). Indeed the translates
between consecutive marked dates form a disjoint tower
covering almost surely. Pairing the two ends proves
invariance of the conditional law, and the tower over
an invariant set would be invariant for the original
ergodic process. Summing the tower levels gives the
mean formula. The update is
\[
                          2^{G_i}Y_i=3Y_{i+1}+1 .               \tag{12}
\]
The gap entropy rate is positive. Otherwise a list of n
successive gaps in either direction would have entropy
\(o(n)\). In the original process split according to the
first future odd date \(j\ge0\), retaining the events
\(0\le j\le D\) and one tail event. On each retained
positive-probability class, n forward gaps starting at
that date determine the first n parity bits given j.
Their conditional entropy is \(o(n)\), since the class
has fixed positive probability under conditioning on
a marked date j. The tail contributes at most its
probability times \(n\log2\). Letting D tend to
infinity would give \(h=0\).

Use the law of this induced process in §4, with
\(b=3\), \(W=(G_0,\ldots,G_{n-1})\), \(L=T_n\) as
in §6, states \([Y_i]_M\) and the integer B of (11).
By (12),
\[
                         2^L Y_0=3^n Y_n+B .
\]
Thus the alternating sum S of B satisfies
\[
                         S\equiv2^L(A_0-A_r)\pmod M,            \tag{13}
\]
where \(A_0,A_r\) are the transition states of §4.
The signed sum of the strings \(U=C_0\bmod3^n\) of §6
is just \(2^{-L} S\bmod3^n\), a unit times the integer
sum in (13).

Because \((\log2)/p<\log3\), we have
\[
    \log B\le n\log3+O(\log(n+1))
        +2(\log2)\max_{j\le n}|T_j-j/p|
\]
using the partial gap times of (11). The last term
is \(o(n)\) in mean by the ergodic theorem, first for
truncated gaps and then by the finite mean bound on
the sum of the tails. This gives the required estimate
for S. Applying (8)–(9) yields
\[
                    H([Y_0]_M)=\log M-o(\log M).
\]

Finally, this same entropy estimate holds after any
further conditioning on a fixed positive-probability
event under the induced law. Indeed splitting by the
event costs at most \(\log2\), and the entropy on the
complement is at most \(\log M\). Return to the original
process and again split by the first future odd date
\(j\ge0\). On any fixed positive-probability class,
the state at that date therefore has full entropy
dimension. Its residue determines the initial residue
bijectively by multiplication by \(2^j\). Retaining
arbitrarily many such classes proves (2) for \(X_0\)
and completes the proof.

## 8. Consequence for finite parity samples

One exact instance of (3) requires only convergence
of the parity statistics. Suppose along a sequence of
finite trajectory segments tending to infinite length
the empirical frequencies of every finite bit block
converge to the iid frequencies of some \(0<p<1\).
Then at a uniformly chosen interior date the joint
law of the residue modulo any fixed M prime to six
and the bits in any fixed surrounding window tends to
the **product** of the uniform residue and that iid
block law. This follows by passing to any stationary
limit. The iid base is ergodic, so every ergodic
component outside a null set has the same base and
the independence conclusion of §3. Equivalently
one may use (5) directly for the full limit. This
conclusion also permits the segments to be drawn from
different ordinary trajectories.

For instance one can impose these additional empirical
congruence tests in the concentration statements of
[WIDTH](WIDTH.md) when their hypotheses hold. For a
fixed tolerance it suffices to impose finitely many
parity tests at a sufficiently small tolerance and
take sufficiently long segments, by compactness and
the preceding implication. This supplies no converse
from auxiliary congruences to parity statistics.
