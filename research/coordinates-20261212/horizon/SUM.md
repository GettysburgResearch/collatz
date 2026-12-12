# Summable high Fourier moments for the two contracting orientations

**PROPOSED theorem and written proof.** Consider either law in
[PRESSURE.md](PRESSURE.md) on the d-adic integers. Assume
\[
 \begin{array}{c|c}
 d=2 & \log_3 2 < p < 1\\
 d=3 & 0<p<\log_3 2 .
 \end{array}                                                     \tag{1}
\]
For a character \(\xi\in\mathbb Z[1/d]/\mathbb Z\), write
\(\ell(\xi)=k\) if its additive order is \(d^k\). Use
\(\widehat\mu(\xi)=\int\exp(2\pi i\xi x)\,d\mu(x)\),
evaluating x modulo the character order. The proposed conclusion
is that for some fixed finite even r depending on p,
\[
 \boxed{\displaystyle
        \sum_{\ell(\xi)\ge k}|\widehat\mu(\xi)|^r
                        \ll_{p,A}(1+k)^{-A}\quad(A>0).}           \tag{2}
\]
This includes singular individual laws, for example all the
dyadic biases in (1). For these the entropy of the first n bits
is n times the binary entropy of p, strictly below \(n\log2\)
by the bijection with parity words. Singularity follows directly
from the different limiting shortcut parity frequencies of
\(-X\) for \(X\sim\mu\) and for Haar-distributed X.

A pointwise **multilinear** consequence is uniform at all
finite depths. For independent samples \(X_1,\ldots,X_s\)
and arbitrary d-adic units \(c_i\), there exist \(C,c>0\)
such that for every \(s\ge r\),
\[
 \sup_{n,y,c_i}\left|
 d^n\Pr\left(\sum_i c_i X_i\equiv y\pmod {d^n}\right)-1
                  \right|\le C e^{-cs}.                         \tag{3}
\]
Their sum has a continuous density, with projection errors in
supremum norm beating every inverse power of n. Indeed unit
multiplication permutes each frequency level, so apply Hölder
to the product of r Fourier factors and Fourier inversion.
Every nonconstant character has coefficient of modulus strictly
less than one since the first digit has two possible values,
and by (2) the supremum over all such characters is less than
one. Use this for the other \(s-r\) factors. The same bounds
hold for higher digits after conditioning on all individual
letter prefixes of a common length, up to the known translation
and unit changes of the independent tails.

The proof uses [SPARSE.md](SPARSE.md) and its stated Subspace
Theorem input. It is independent of the rate and real-target
estimates in [PRESSURE.md](PRESSURE.md) and [HIGH.md](HIGH.md).
The two-letter conditional mask idea and the entropy method
are related to [PR 231, AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md)
and [its lift pressure argument](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md).
Here large powers permit an argument by coding rare stretches
of inactive clocks, with no entropy surplus hypothesis for a
single copy.

## 1. The same mixed pair in either direction

Divide iid Bernoulli-p bits into consecutive pairs. Reveal
the number t of ones in each pair as the clock. Each map is
\((b+Q_t x)/M_t\), first pair outermost. In both orientations
the integer digit b is 0 at t=0, 5 at t=2, and uniform on
\(\{1,2\}\) at t=1, independently given all clocks. The
parameters are
\[
 \begin{array}{c|cc}
      & Q_t & M_t\\ \hline
 d=2  & 4 & 3^t\\
 d=3  & 3^t & 4 .
 \end{array}
\]
For d=2 this is direct composition of the two bit maps.
For d=3 the interarrival lengths of ones give the geometric
gaps, and a one at position j in the pair contributes
\(3^{\#\text{prior ones}}2^{2-j}\) to the digit, counting
positions from one. In both cases the mean of
\(\log M-\log Q\) is strictly positive by (1).
Write \(\pi_c\) for the clock law. Call t=1 active and put
\[
 f_t(x)=\begin{cases}\cos^2(\pi \|x\|/M_t),&t=1,\\
                       1,&t\ne1.\end{cases}
\]
Here \(\|x\|\) denotes distance to the nearest integer. At
a digit phase y use \(x=M_t y\bmod1\). Then \(f_t(x)\)
majorizes the squared modulus of the digit transform,
since \(\|y\|\ge\|x\|/M_t\) and the mixed pair gives
\(\cos^2(\pi y)\). The rescaling is important when M varies.

In the lift model of SPARSE §1, for fixed clocks of length n,
define
\[
           Z_n(m)=\sum_{\rm primitive\ paths}
                      \prod_{i<n} f_{t_i}(x_{i+1})^m .
\]
We will prove for some finite positive integers m and q
\[
           \mathbb E_{\pi_c^n} Z_n(m)^{1/q}
                               \ll_A (1+n)^{-A}\quad(A>0).       \tag{4}
\]

## 2. Entropy per jump

Use any joint law on primitive paths and clocks. As in SPARSE
write J for jump count, \(B=\mathbb E J\), and D for the
relative entropy of the clock marginal from \(\pi_c^n\).
Set
\[
 F_{m,q}=H(\mathbf a\mid\mathbf t)
          +m\mathbb E\sum_{i<n}\log f_{t_i}(x_{i+1})-qD .
\]
Zero weight gives log value minus infinity. We claim there are
fixed m, q and \(c,C_0>0\) such that
\[
        B\ge C_0\log(n+1)\quad\Longrightarrow\quad
                         F_{m,q}\le-c B .                       \tag{5}
\]
Otherwise take \(m=q\to\infty\), \(B/\log(n+1)\to\infty\)
and examples with \(F_{m,q}\ge-o(B)\).
The last bound of SPARSE §4 with any one fixed choice of its
constants gives \(H(\mathbf a\mid\mathbf t)\ll B+D\).
Consequently
\[
 D=o(B),\qquad
 \mathbb E\#\{i:t_i=1,\ |x_{i+1}|\ge\delta\}=o(B)
                                  \quad\text{for each }\delta>0. \tag{6}
\]
Call the displayed dates detections at threshold \(\delta\).

Here is the elementary local observation used twice below.
For any fixed H, if outputs at two active dates at most H
apart both tend to zero, all intervening phases tend to zero,
and all intervening labels eventually vanish. The same holds
starting with any phase tending to zero in place of the first
active output. Indeed pass to fixed clocks and labels and a
limit in the closed phase interval. Starting at zero every
phase has denominator a power of d. Returning to zero requires
every intermediate phase zero by coprimality of the multipliers
M to d, working backwards. The representatives in the closed
interval contain no nonzero integers. This proves the observation
also at boundary limits.

## 3. The labels reveal little about future clocks

Write
\[
 K=\sum_{i<n}\mathbb E D\big(
  \mathcal L(t_i\mid\mathbf t_{<i},\mathbf a_{<i})\Vert\pi_c\big).
\]
We prove \(K=o(B)\). Fix C arbitrarily large and A sufficiently
large for SPARSE §§3–4. Let Z and W be the messages there.
They have entropy \(O(B/C)+o_{C,A}(B)\) by (6). Constants in
O bounds on this scale do not grow with C or A.

It suffices to describe all retained labels by another message
of the same entropy bound. Indeed given W, this message and
the earlier clocks one recovers all earlier labels by causal
prediction on the marked pieces. If U denotes all messages,
the chain rule and data processing give
\[
 K-D=\sum_i I(t_i;\mathbf a_{<i}\mid\mathbf t_{<i})
                                          \le I(\mathbf t;U).
\]

Let \(\rho=\Pr_{\pi_c}(t\ne1)<1\). Choose
\(k=\lceil C_1\log A\rceil\) with fixed \(C_1\) large
enough that \(A\rho^{k/2}\le1/C\). Divide each retained
interval into successive full blocks of k dates with a possible
short remainder. Given Z the locations are known. For every
full block send a bit flagging the absence of any active clock.
Let L be the total number of full blocks and F the number
flagged. Under product clocks with Z treated as a fixed list,
these flags are independent with probability \(\rho^k\).
Apply the exponential entropy inequality of SPARSE §4 with
test \((k/2)\log(1/\rho)F\). As \(\mathbb E L\le AB/k\),
\[
 k\mathbb E F\ll D+H(Z)+\rho^{k/2}\mathbb E L
                                \ll B/C+o_{C,A}(B).
\]
The flags given Z have entropy at most their cross entropy
under those independent reference bits, bounded by
\(k\log(1/\rho)\mathbb E F+2\rho^k\mathbb E L\).

Give all labels in first and last blocks, remainders, flagged
blocks and the immediate neighbors of flagged blocks. Their
expected length is \(O(B/C)+o_{C,A}(B)\), since the number
of retained intervals is at most one plus the number of marked
pieces and SPARSE (5) applies. For every other full block
there is an active date in each neighboring block. A jump
in the middle block forces a detection in one of the neighbors
at a sufficiently small fixed threshold depending on k,
by the observation of §2 with \(H=3k\). Thus the expected
number of remaining jumps is at most \(2k\) times the expected
number of those detections, hence \(o_{C,A}(B)\).

To give the remaining labels, use the entropy bound for a
sparse string of expected length at most AB. Against a product
code assigning probability \(1-\epsilon\) to zero and sharing
the rest equally among nonzero labels, the cost is at most
\(2\epsilon AB+O_\epsilon(1)o_{C,A}(B)\) for
\(0<\epsilon<1/2\). The positions to fill are already known.
Let \(\epsilon\) tend to zero after the sequence limit for
fixed C,A. This proves the message claim. Hence
\(\limsup K/B\ll1/C\) for every large C, proving \(K=o(B)\).

## 4. A large phase cannot hide from active clocks

After the primitive first jump all phases are nonzero by
SPARSE §2. Set \(D_i=1+\log(1/|x_i|)\) for \(i\ge1\).
For every \(R\ge1\) we have
\[
        \mathbb E\#\{1\le i<n:D_i\le R\}
                                    \ll R(B+1)+K .              \tag{7}
\]
Indeed at a zero step \(D_{i+1}=D_i-b_i\) for
\(b_i=\log M_i-\log Q_i\). The decrease in
\(\min(D_i,R)\) is at least \(b_i1_{D_i\le R}\).
At a jump subtract an error \(O(R)\) from this bound.
Given the two past strings, the conditional mean of b is at
least half its positive reference mean minus a fixed constant
times the conditional clock divergence, by Pinsker and the
boundedness of b. The depth is known from those pasts.
Telescoping proves (7).

For any entrance test at date i known from the two pasts,
of expected total count N, the expected number passing the
test and followed by h inactive clocks starting at i is at
most
\[
                  \rho^h N+O(\sqrt{N h K}).                    \tag{8}
\]
Only include dates with h positions available. Indeed the
conditional divergence of the next h clocks from product,
averaged at each date and summed, is at most hK by the chain
rule and convexity, dropping intervening labels from the
conditioning. Apply Pinsker and Cauchy–Schwarz.

Choose \(\delta_0>0\) so small that a jump forces at least
one adjacent phase to have magnitude at least \(\delta_0\),
by (1) of SPARSE. Thus at least \(J/2\) dates have a
phase this large, including the last phase. Fix h and ignore
the first and last h+1 dates. At a large phase \(x_i\), either

* the following h clocks are all inactive,
* a detection at a threshold depending only on h occurs among
  the h preceding or h following dates, or
* the h preceding clocks are all inactive and
  \(D_{i-h}\le C_2(1+h)\) for a fixed \(C_2\).

For the last bound, if some following clock is active and no
such detection occurs, its output is arbitrarily small at
our choice of threshold. Two surrounding active clocks would
contradict §2. Also if \(|x_{i-h}|\) and that later output
are both at most \(c_2 L^{-2h}\), with L larger than the
maximum Q and M and \(c_2\) sufficiently small, multiplying
(1) of SPARSE along the interval gives an integer difference
of magnitude less than one. Hence the difference is zero.
All intermediate labels then vanish, by successive reduction
modulo Q from the first label whenever the current phase is
tiny. Explicitly the first label must be divisible by its Q
by coprimality, and has magnitude less than Q by the small
incoming phase. For Q=1 the same magnitude bound gives zero.
Continue from each new phase, still small since growth per
step is at most L. This contradicts the large middle phase.
Choose the detection threshold at most this small.

By (7)–(8) the first and third alternatives together have
expected count \(O((1+h)\rho^h B)+o_h(B)\), since
\(K=o(B)\). The second has expected count \(o_h(B)\)
by (6). Taking h large contradicts the lower bound \(B/2\).
This proves (5).

## 5. Summing the lifted weights

On any restriction to a set of clock strings the finite
variational formula gives
\[
             q\log\mathbb E_{\pi_c^n}[1_{\rm set}Z_n(m)^{1/q}]
                                           =\sup F_{m,q}.
\]
The supremum is over joint laws on the restriction. This
follows by normalizing the path weights at each clock string
and then tilting the clock law, or by two applications of
the entropy inequality. Empty support gives minus infinity.

Increase q from (5) by one. On strings regular at n, the
minimum jump count divided by \(\log(n+1)\) tends to
infinity by SPARSE §1, so (5) gives decay faster than every
inverse power. On exceptional strings the support restriction
alone gives \(D\gg n^{1/8}\). At large B use (5) and the
extra unit of q. At \(B\le C_0\log(n+1)\) the elementary
label entropy bound is \(O(\log^2(n+1))\), by using a
product code with probability \(1/(n+1)\) for a jump.
Thus the exceptional contribution has the required decay as
well. This proves (4).

## 6. Removing the clock conditioning

Condition on the infinite sequence of pair clocks in forward
order, leaving the independent digits, and denote the resulting
law by \(\mu_\omega\). Its first n blocks determine the
projection modulo \(P_n=\prod_{i<n}Q_i\). For a frequency
\(j/P_n\) the phase multiplying digit i is
\[
                \frac{j P_i}{P_n}R_{i+1}^{-1}\bmod1,
          \qquad R_{i+1}=\prod_{l\le i}M_l ,
\]
where the inverse is modular. Multiply each phase by its own \(M_i\),
so the rescaled phase is \(x_{n-i}=jP_i R_i^{-1}/P_n\bmod1\).
Reading these rescaled phases from \(i=n-1\) down to 0
gives exactly the lifts of SPARSE with reversed clocks, since
\(Q_i x_{n-i}=M_i x_{n-i-1}\bmod1\) with \(x_0=0\). They exhaust the lifts since the last phase
in this order distinguishes all j modulo \(P_n\). The
primitive ones are the frequencies of order dividing \(P_n\)
but not \(P_{n-1}\), since the first lifted phase vanishes
exactly for \(Q_{n-1}\mid j\). Consequently \(Z_n(m)\) with
reversed clocks majorizes the sum of \(|\widehat\mu_\omega|^{2m}\)
on that new band. Reversal preserves the product clock law.

Take an even integer \(r\ge\max(2m,q)\). For any positive
depth k, almost surely the level \(\ell(\xi)=k\) is contained
in one of the new bands with \(n\ge k/2\), by growth of the
clock products and the two-digit bound per block. Minkowski
and monotonicity of sequence norms give
\[
 \big\|\widehat\mu\big\|_{\ell^r(\ell(\xi)=k)}
 \le\mathbb E\big\|\widehat\mu_\omega\big\|_{\ell^r(\ell(\xi)=k)}
 \le\sum_{n\ge k/2}\mathbb E Z_n(m)^{1/r}.
\]
On a single band the r-th power is bounded by the sum of the
\(2m\)-th powers because coefficients have modulus at most
one. Jensen and (4) give decay faster than every inverse
power, proving (2) after summation over levels.

[check_sum.py](check_sum.py) checks the two-phase normalization,
the active mask bound, and the comparison of Fourier increments
with direct additive collisions through four pairs. It also
checks the two-path integer discrepancy in SPARSE §2 for all
two-clock continuations at three prescribed starting phases.
The trigonometric comparisons use floating point. These are
finite checks of the setup.

The method does not specify a usable numerical r. The
single-arm ordinary Collatz question remains open. A positive
integer can belong to an exceptional sequence of residues of
one copy even when every sufficiently high convolution power
has the bounds above.
