# A positive fraction of native valuations change at every shift below eightfold spread

**Proposed, written proof with a finite Lean certificate.** Let
\[
    2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1
\]
be a cycle of positive odd integers of least period \(p\), with minimum
\(s\). Use indices modulo \(p\). Assume \(x_i<8s\) throughout.
Using the two-logarithm input below, there is an absolute \(\delta>0\)
such that for every sufficiently large \(s\),
\[
      \min_{0<h<p}\#\{i:a_i\ne a_{i+h}\}\ge \delta p.               \tag{1}
\]
The letters here are the **native valuations**, including every
valuation allowed by the width. Neither a restriction to two possible
valuations nor a lower bound on the order of the shift is used.

The arithmetic input is the bound \(\mu(\log_2 3)\le 3\) in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079),
also implied by [Corollary 1.2 here](https://arxiv.org/pdf/2611.30820#page=2).
These are external preprint results. The reported formalizations have
not been replayed here. The proof is ineffective.

**Comparison added during integration.** A related simultaneous
argument, already posted in [PR 233, DENSITY](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/returns/DENSITY.md),
uses the entropy of several integer differences at their own scales.
It gives the conclusion for all shifts through ratio 6.5 and
shifts of order at least 51,200 through ratio 12, with local
and multiple-track statements as well. The gain in (1) concerns
the remaining small orders between ratios 6.5 and 8.

For earlier estimates based on the lifted *band* coloring in a restricted
cycle family see
[EXTENDED_SHIFTS](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-global-closure-20261124/round10/arithmetic/EXTENDED_SHIFTS.md).
The rank calculation below uses the eightfold observation in
[ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
The principal steps here are an entropy lower bound at the **local
size of an integer difference**, and a simultaneous count of the possible
grades of several translates. In particular no distinctness assumption
on the integer differences across a full lap is required.

## 1. An entropy bound at a varying height

Put \(\gamma=\log_2 3\) and take binary entropies and logarithms. The
arithmetic input implies that for each \(\eta>0\)
\[
                 \|k\gamma\|\gg_\eta k^{-2-\eta}
                   \qquad(k\ge1),                                \tag{2}
\]
where the norm means distance to the nearest integer. With
\(A=\sum a_i\), the cycle identity gives
\[
    0<A-p\gamma=\sum_i\log_2(1+1/(3x_i))\le p/(3s\ln2).
\]
Thus \(p\ge s^{1/3-o(1)}\).

The following lemma will be used for several projections separately.
On a cyclic list of length \(p\) suppose there are nonzero integers
\(D_i\) and letters \((b_i,f_i)\) from a fixed finite alphabet with
\[
 2^{b_i}D_{i+1}=3D_i+f_i,\quad b_i\in\{1,2\},\quad
 |D_i|\le C s,\quad
 \left|\sum_{i\in I} b_i-|I|\gamma\right|\le C
                                                               \tag{3}
\]
for every interval of at most one lap. Assume \(s\to\infty\),
\(p\ge s^{1/3-o(1)}\), and for every fixed \(B\) only \(o(p)\)
dates have \(|D_i|\le B\). For the empirical law of the length-\(l\)
word of \((b,f)\) at a uniformly chosen cyclic start, write \(H_l\)
for its entropy. Then for every fixed \(l\ge1\)
\[
                     \liminf H_l/l\ge\gamma/3.                    \tag{4}
\]

**Proof.** Fix \(0<\alpha<1/3\) and a date with \(H=|D_i|\) large.
Use the next \(T=\lfloor H^\alpha\rfloor\) dates. In this interval
all magnitudes are comparable to \(H\). Indeed, after \(j\) steps the
state is \(3^j 2^{-\sum b}D_i+O(j)\) by expansion and discrepancy.
The \(T\) states are **distinct**. A repeat at distance \(k<T\)
would imply for the intervening sum \(B_k\) that
\[
              |3^k2^{-B_k}-1|\ll k/H,\qquad
                      \|k\gamma\|\ll k/H.
\]
This violates (2) for sufficiently large \(H\), choosing
\(\eta>0\) with \(\alpha(3+\eta)<1\).

Choose \(n=\lceil\log_3 H\rceil+C_0\) for a sufficiently large
fixed integer \(C_0\). The \(T-n+1\) length-\(n\) words wholly
inside the interval are different. Otherwise the initial difference
would be divisible by \(2^{\sum b}\gg3^n\), by (3) and coprimality
with three. Its size excludes this.

For clarity, let \(I\) be uniform among these \(T-n+1\) positions,
and write \(B_j^l\) for the length-\(l\) word starting at \(j\).
Subadditivity for a partition of the \(n\)-word into length-\(l\)
blocks and two end fragments, summed over the \(l\) starting offsets,
gives
\[
   l\log(T-n+1)\le \sum_{j=0}^{n-l} H(B_{I+j}^l)+2l^2\log |\mathcal A|,
\]
where \(\mathcal A\) is the fixed alphabet. By concavity the sum is
at most \((n-l+1)\) times the entropy of the mixture over \(j\).
The full law on the \(T\) starts contains this mixture with weight at
least \((T-n+1)/T\), since each starting position in the mixture has
mass at most \(1/(T-n+1)\). Concavity again gives entropy at least
\(l\alpha\gamma-o_{H\to\infty}(1)\) for the full law on that interval.

Partition a lap greedily into these intervals when the initial magnitude
is at least a fixed large threshold. At smaller starts take one date.
These singleton dates are \(o(p)\). An incomplete last interval also
has length \(o(p)\) since \((Cs)^\alpha=o(p)\). Use entropy concavity
on the partition, then take the threshold arbitrarily large and
\(\alpha\uparrow1/3\). This proves (4).

**A useful check on the small values.** The small-state hypothesis holds
if the dates split into \(o(p)\) consecutive pieces on each of which
\(f_i\) is always zero, always positive, or always negative.
For constant strict sign, normalize the recurrence by the cumulative
multiplier \(3^j2^{-\sum b}\) starting at the piece's left endpoint.
It stays bounded above and below by positive constants, and the
normalized increments all have that sign and magnitude bounded below.
There are only \(O_B(1)\) dates with \(|D_i|\le B\). For a zero piece
the number of remaining steps from any such date is bounded in terms
of \(B\), by divisibility by the corresponding power of two and
\(D_i\ne0\). Sum over the pieces.

## 2. Several translates of one orbit

Represent the odd states by \(Y=cx\in[4s,8s)\) with \(c\in\{1,2,4\}\).
Sort the labels as \(Y_0<\cdots<Y_{p-1}\), with tags \(c_r\), and
extend by \(Y_{r+p}=2Y_r,\ c_{r+p}=2c_r\). The odd parts distinguish
the labels. The numerators \(3Y_r+c_r\) are weakly increasing on the
fundamental ranks, and a tie would violate successor injectivity.
The last numerator is less than twice the first. Each fundamental
successor is obtained by dividing by two or four. The divisions by
four occur in a final segment and give the lowest output ranks, with
the order inside each segment preserved. Thus the rank shift is
\(e=A-p\), the number of divisions by four, since the changes of
tag exponent telescope. We have \(\gcd(e,p)=1\) by primitivity.
In lifted notation \(2Y_{r+e}=3Y_r+c_r\).

Suppose (1) fails along a sequence of cycles with \(s\to\infty\).
There is a nonzero temporal shift with \(o(p)\) disagreements. In
the constructions below choose such a shift \(h\), possibly after
taking a signed multiple. Its spatial rank shift \(H\) satisfies
\(H\equiv he\pmod p,\ 0<H<p\). Put \(\beta_p=H/p\).
At chronological date \(i\) let \(r_i\) be the fundamental rank of
\(x_i\), and \(u_i=r_i/p\). The base winding is
\[
 b_i=1+\lfloor u_i+e/p\rfloor,\qquad u_{i+1}=\{u_i+e/p\}.
\]
This calendar meets (3) with a fixed discrepancy bound since
\(p\le8s\) and \(A/p-\gamma=O(1/s)\).

For a fixed number of copies set
\[
 Z_{i,j}=Y_{r_i+jH}=2^{g_{i,j}}x_{i+jh},\qquad
      R_j(i)=g_{i,j}-g_{i,0},\qquad R_0(i)=0.
\]
Each lifted column obeys the same winding,
\[
 2^{b_i}Z_{i+1,j}=3Z_{i,j}+2^{g_{i,j}},\qquad
 R_j(i+1)-R_j(i)=a_{i+jh}-a_i .
\]
Hence the finite vector \(R(i)\) changes only \(o(p)\) times, by
the triangle inequality for shifts. Pass to a subsequence so its
frequencies converge to a distribution \(\pi\) and
\(\beta_p\to\beta\). Conditional on any vector of positive limiting
mass, the phases \(u_i\) tend to uniform measure. Indeed the normalized
sum of \(1_{R(i)=R}\exp(2\pi i k u_i)\), multiplied by
\(1-\exp(2\pi i k e/p)\), is \(o(1)\) for any fixed nonzero integer
\(k\). The multiplier tends to a nonzero number. The circle Fourier
criterion proves the assertion.

For any two distinct translates in the list, compare
\[
     D_i=Z_{i,j}-2^J Z_{i,k},\qquad
     f_i=2^{g_{i,j}}-2^J2^{g_{i,k}}                               \tag{5}
\]
with fixed \(J\in\{0,1\}\). The odd states differ, so \(D_i\ne0\).
The sign of \(f_i\), including zero, is fixed by \(R\), and all
heights and letters satisfy (3). Thus (4) holds for **each** comparison.

## 3. The upper bound conditional on the relative grades

For a fixed \(R\) write
\[
      d_j=j\beta-R_j,\qquad w=\max_j d_j-\min_j d_j .
\]
The canonical exponent in each column belongs to \(\{0,1,2\}\).
Consequently at phase \(u\) the base grade \(g_0\) must lie between
\(\lfloor u+\max d_j\rfloor\) and
\(2+\lfloor u+\min d_j\rfloor\), inclusively. This is the limiting
rule, since for each fixed-length word all changed floor boundaries
have negligible frequency by the preceding uniformity. In particular
\(w\le2\) for positive-mass vectors.

With \(v=\{u+\max d_j\}\), the number of choices is
\(\lfloor 3-w+v\rfloor\). The logarithm of this number has mean
\[
 C(w)=\begin{cases}
       1+(1-w)(\gamma-1)&0\le w\le1,\\
       2-w&1\le w\le2.
       \end{cases}                                                  \tag{6}
\]
We may use the sharper bound \(C_*(1/2)=\log_2(1995981)/20<2\gamma/3\)
and \(C_*(w)=C(w)\) elsewhere. The finite check for the special value is
given below.

For each comparison (5),
\[
        \frac{\gamma}{3}\le
        \sum_R \pi(R)\,C_*(w)\,1_{R_j-R_k\ne J}.                    \tag{7}
\]
To see this, code fixed length-\(l\) words of \((b,f)\). The probability
of a change of \(R\) in the word is \(o(1)\) for fixed \(l\), with
bounded entropy cost for fixed \(l\). On the other words specifying
\(R\) and the pattern of floor cuts along the orbit costs
\(O(1+\log l)\) bits. For a fixed vector this pattern comes from
\(O(l)\) cuts in the initial phase, also specifying the windings.
On \(R_j-R_k=J\) no more information is needed. Else specifying the
base grades suffices. The expected log cardinality per date is at most
(6) by phase uniformity, or the length-20 count in the special case
up to a bounded end cost. Take a limsup for fixed \(l\), then let
\(l\to\infty\) and use (4). This proves (7).

**The length-20 count.** Subtract \(\lfloor u+\max d_j\rfloor\)
from \(g_0\), obtaining \(q\in\{0,\ldots,\lfloor 3-w+v\rfloor-1\}\).
The next value satisfies \(q'\ge q+1-b'\), where
\(b'=\lfloor v+\gamma\rfloor\), by \(a_i\ge1\).
At \(w=1/2\) let \((A,B,C)\) count words ending at \(0,1,2\),
beginning with \((1,1,1_{v\ge1/2})\). Put \(T=A+B+C\).
The next counts are
\[
    (A,A+B,1_{v'\ge1/2}T)\ \text{if } b'=1,\qquad
    (A+B,T,1_{v'\ge1/2}T)\ \text{if } b'=2,
    \qquad v'=\{v+\gamma\}.
\]
The cuts in the initial phase are \(\{-j\gamma+t/2\}\) for
\(0\le j<20,\ t=0,1\). Their order is preserved on replacing
\(\gamma\) by \(485/306\), since the floors and nonintegrality
of \(2j\gamma\) agree for \(1\le j<20\), checked by integer powers.
Indeed these comparisons determine each half-turn and every ordering
of two cuts by taking differences. Checking all 40 left endpoints
gives at most 1995981 words and \(1995981^3<3^{40}\). This justifies
the stated strict improvement.

## 4. No distribution can satisfy all projections

The order of the shift is the same in time and rank.

**Unbounded orders.** Pass to orders tending to infinity. We can
replace the shift by one with \(\beta_p\to0\) still having \(o(p)\)
disagreements and order tending to infinity. Choose \(m\to\infty\)
slowly with \(m\) times the original disagreement fraction tending
to zero and \(m\) at most the square root of the original order.
Among the first \(m\) positive multiples of the original rank shift
one has circular distance at most \(p/m\) from zero. Choose its sign,
and take the same signed multiple in time. The Hamming triangle
inequality and the order bound give the claim.

Now use 32 copies \(j=0,\ldots,31\), averaging (7) over all pairs
with \(J=0\). Since \(\beta=0\), the width \(w\) is an integer.
At zero width every indicator vanishes. At width two the cost is
zero. At width one there are only two relative grades. At most
\(16^2\) of the \(\binom{32}{2}\) pairs differ, so the averaged
right side is at most \(16/31<19/36<\gamma/3\). This is impossible.

**Bounded orders.** Pass to a fixed order. If it is even, take a
fixed multiple of order two. Otherwise keep its odd order \(d\).
In either case take another bounded multiple to arrange rank shift
\(H=p/d\), writing \(d=2\) in the even case. The disagreement
count remains \(o(p)\). Use all \(d\) copies and close the list by
\(R_d=1\), since \(Z_{i,d}=2Z_{i,0}\). Include the closing edge in
(5) and (7) by comparing the final copy to this doubled first one.
Those two odd states still differ. In the notation of §3 we have
\(d_d=d_0\). The first \(d\) numbers \(d_j\) are distinct modulo
one, with fractions \(j/d\). Put \(k_j=R_{j+1}-R_j\).
Then \(d_{j+1}-d_j=1/d-k_j\) and \(\sum k_j=1\).
Average (7) on these directed edges, always taking the next column
as the first term in (5).

* If \(d=2\), then \(w=1/2\) or \(3/2\). For \(J=0\) the first
  case costs at most \(C_*(1/2)/2<\gamma/3\), since precisely one
  step has \(k_j=1\). The second costs at most \(1/2\).
* If \(d=3\), use \(J=0\) with weight \(17/25\) and \(J=1\) with
  weight \(8/25\). At \(w=2/3\) the steps are \(0,0,1\) in some
  order, giving at most \(11(2+\gamma)/75\). At \(w=4/3\)
  the three values measured from their minimum are \(0,2/3,4/3\),
  so the steps are \(-1,1,1\) in some order. This costs at most
  \(118/225\). The only other possibility is \(w=5/3\), costing
  at most \(1/3\). All three bounds are below \(19/36\), using
  \(\gamma<65/41\).
* If \(d\ge5\), use \(J=0\). At \(w<1\) just one step is nonzero,
  costing at most \(\gamma/d\). At \(1\le w\le2\) put
  \(a=\min d_j\). Every nonzero step starts at a fraction in the
  projection modulo one of \([a-1/d,a+w-1]\). In fact a negative
  \(k_j\) requires \(d_j\le a+w-1-1/d\), and a positive one
  requires \(d_j\ge a+1-1/d\). Hence the fraction of nonzero steps
  is at most \(w-1+2/d\) by the uniform grid. Their cost is at most
  \((w-1+2/d)(2-w)\le (1+2/d)^2/4\le49/100\).
  Again both bounds are strictly below \(19/36\).

Every case contradicts (7). This proves (1).

## Scope and replay

The argument excludes asymptotically almost repeating valuation words
under the stated spread bound. It allows words of linear Hamming
distance at every shift, and gives no universal bound on cycle spread.

Run `lean -DwarningAsError=true EightRates.lean` with Lean 4.36.0
and `python3 test_eight.py`. The Std-only Lean file verifies the exact
cut and strict transfer comparisons, the 32-copy split and rational
margins. The Python check computes the maximum independently via
strictly increasing grade indices, and enumerates the grid bounds
for order two and odd orders through 15. The entropy, rotation,
adaptive-height and general grid arguments are written proofs.
