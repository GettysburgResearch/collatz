# A strict fourfold gap for cycles with sparse large valuations

**Proposed result, written proof and partial Lean certificate.** Consider a
positive odd Collatz cycle
\[
   2^{a_i}x_{i+1}=3x_i+1,\quad x_i\text{ odd},\quad a_i\ge1
\]
of least odd period \(p\) and minimum \(s\). Along any sequence of
distinct cycles with
\[
    \#\{0\le i<p:x_i\ge4s\ \text{or}\ a_i\ge3\}=o(p),
                                                                  \tag{1}
\]
one has
\[
     \limsup\frac{\log p}{\log s}\le\frac{133}{400}
                       =0.3325<\frac13.                            \tag{2}
\]
This estimate uses the classical two-dimensional p-adic Subspace Theorem.

**Consequence using a further input.** With the homogeneous two-logarithm
bound of [G. Chudnovsky, Corollary 1.2](https://arxiv.org/pdf/2611.30820#page=2),
there are absolute \(\delta>0\) and \(s_0\) such that for every such
primitive cycle of minimum \(s\ge s_0\),
\[
    \#\{0\le i<p:x_i>(4+\delta)s\ \text{or}\ a_i\ge3\}\ge \delta p.
                                                                  \tag{3}
\]
The preprint is an external input. Its reported Lean proof has not been
rebuilt here. The constants in (3) are ineffective. The conclusion permits
cycles spending a positive proportion of their time at high states or
using a positive proportion of large valuations. This leaves the general
cycle problem and divergence open.

This uses the rotation and geometric-mean framework of
[DIRECTIONS](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/DIRECTIONS.md)
and the zero-segment case of the arithmetic estimate in
[AXES](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/returns/AXES.md).
For the earlier binary-valuation treatment see
[FOUR_COPY_TAILS](https://github.com/GettysburgResearch/collatz/blob/dac732467c6ed5307d1b78eaa8534653aeeb7a4c/research/six-hour-20261127/arithmetic/FOUR_COPY_TAILS.md).
The change here is to **recurse on arbitrary subalphabets of long legal
words**. The size of the restricted alphabet is exactly a signed difference
multiplicity. Its square sums to the ordinary additive energy of the
alphabet. The energy of the full legal words can be evaluated directly,
while every subsequent restricted alphabet is controlled by a cube bound.

## 1. The counting statement

Write \(\gamma=\log_2 3\), \(N=\lfloor\log_3 s\rfloor\). All unmarked
logs below are binary. Consider a family of \(M\ge1\) trajectories on
an interval \(I\) of \(LN\) departure dates, with a final state at the
next date. Here \(L\) is a fixed positive integer. At each date the states
are distinct integers across the family, bounded in absolute value by
\(8s\). Each path has a bit \(w_i\) at each departure. All paths have
the same calendar \(b_i\in\{1,2\}\), with
\[
     B_J:=\sum_{i\in J}b_i=\gamma |J|+O(1)
\]
on every interval, for a fixed discrepancy bound. All pairs obey
\[
   2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)+w_i(X)-w_i(Y).                \tag{4}
\]
Partition the dates into consecutive blocks of lengths bounded by a fixed
\(K\). For each block the bit word lies in a prescribed nonempty subset
\(B\) of its binary cube. There are no independence assumptions. Define
\[
  F_B(d)=\#\{(x,y)\in B^2:x-y=d\},\qquad E(B)=\sum_d F_B(d)^2
\]
using ordinary componentwise integers. Charge \(u=\log |B|\) and
\(e=\log E(B)\) on the first date of the block, zero on the other dates.
Write \(\bar u(I)\), \(\bar e(I)\) for date averages. At interval cuts
we may project each cut block to its retained coordinates. This changes
any cost sum by \(O_K(1)\).

For any \(\eta>0\), all sufficiently large **fixed** \(L\) and
\(s\to\infty\), uniformly over these families, we claim both
\[
  \frac{\log M}N\le c\bar u(I)+\eta+o(1),\qquad
  \frac{\log M}N\le\frac{7\bar u(I)+5\bar e(I)}{24}+\eta+o(1),
  \quad c=\frac56.                                                  \tag{5}
\]
The two length fractions are \(\lambda=7/12\), \(\tau=5/12\), so
\(\lambda+\tau=1\) and \(2\tau=c\).

### A cube inequality

For every \(B\subseteq\{0,1\}^k\),
\[
                 E(B)\le |B|^{13/5}.                               \tag{6}
\]
This is slightly weaker than the sharp cube estimate used in
[TERNARY_PAST_ENTROPY](https://github.com/GettysburgResearch/collatz/blob/dac732467c6ed5307d1b78eaa8534653aeeb7a4c/research/six-hour-20261127/arithmetic/TERNARY_PAST_ENTROPY.md).
Here is a self-contained verification. Split on the first bit, obtaining
slices \(A,C\). On first-coordinate difference zero, the multiplicity
function is \(F_A+F_C\). On either other first-coordinate difference,
the sum of squares is \(\sum_d F_A(d)F_C(d)\), by rearranging the four
entries of an equal-difference quadruple. Cauchy gives
\[
        E(B)\le E(A)+4\sqrt{E(A)E(C)}+E(C).
\]
Induct from dimension zero with the scalar inequality
\[
    x^{13/5}+4(xy)^{13/10}+y^{13/5}\le (x+y)^{13/5}\quad(x,y\ge0).
\]
For \(x=u^{10}\ge y=v^{10}\), raise to the fifth power and subtract.
Every coefficient of
\((u^{10}+v^{10})^{13}-(u^{26}+4u^{13}v^{13}+v^{26})^5\)
in \(u-v,v\) is nonnegative. This finite integer check is the first
function of [test_fourfold.py](test_fourfold.py).

### One past window distinguishes all the differences

At a date \(t\) group paths by their common bit prefix of length
\(k=\lfloor\lambda N\rfloor\) starting at \(t\). Take all ordered
pairs within the groups, including diagonal pairs. By (4) their
differences satisfy
\[
 H=X_t-Y_t=Qz,\qquad Q=2^{B_{[t,t+k)}}\asymp 3^{\lambda N},
 \qquad |z|\ll 3^{\tau N}.                                         \tag{7}
\]
Indeed \(Q\mid3^k H\). Each \(H\) determines its entire past string of
signed bit differences, by successive reduction of (4) modulo three.
Write this string as \(d(H)\).

For any fixed \(0<\epsilon<\lambda\) and all sufficiently large \(s\),
the reverse also holds on **any** past interval \(J\) of length
\(n=\lceil(\tau+\epsilon)N\rceil\) at bounded multiples of \(N\)
from \(t\). Its string \(d_J(H)\) determines \(H\).

To see this, suppose two differences have the same such string. At the
right endpoint of \(J\) their difference is divisible by \(3^n\)
by (4), since the powers of two are coprime to three. Let \(G\) be the
gap of length \(T\ge0\) from that endpoint to \(t\). Thus for an integer
\(v\),
\[
    V=2^{B_G}Q(z-z'),\quad W=3^{T+n}v,\qquad
                     |V-W|\ll (T+1)3^T.
\]
The last bound follows by expanding (4), with each digit term bounded by
twice a power of three times the preceding power of two, hence
\(O(3^T)\) by discrepancy. If \(z\ne z'\), then
\(W/V\to1\), yet \(V\ne W\) as \(3^{T+n}\nmid z-z'\).
Use the forms \(V,V-W\) at infinity and the two coordinate forms at
both 2 and 3. The product of their local absolute values is at most
\[
     |V|\,|V-W|\,2^{-B_G}Q^{-1}3^{-T-n}
                  \ll (T+1)3^{\tau N-n}.
\]
It decreases or stays fixed on dividing by the common gcd, by the
product formula. The height is at most exponential in \(N\) for fixed
maximum gap ratio. The product therefore satisfies a fixed negative
power bound in the primitive height. The
[p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
puts all these pairs on finitely many fixed rational lines, impossible
for ratios tending to one while different from one. This proves the
assertion, uniformly by contradiction along any sequence of failures.

### Iterating on the restricted alphabets

The first inequality of (5) holds initially with \(\eta=2\) by counting
states. Suppose it holds with some \(\eta\) for every large fixed \(L\).
Fix one such \(L>10\) and take a longer family on \(L'N\) dates,
\(L'>2L\). For \(LN\le t\le L'N-k\) let \(I_t=[t-LN,t)\).

For each represented \(H\) let \(m_H\) count all its ordered
representations in the prefix groups. First members are distinct, since
at \(t\) the first member and \(H\) determine the second. Their bits
on a block of \(I_t\) lie in
\[
     B[d]=\{x\in B:x-d\in B\},\qquad |B[d]|=F_B(d),
                     \qquad d=d_B(H).
\]
Here block subscripts on \(d\) denote restriction to its dates.
Project the original alphabets at cuts of \(I_t\) before this operation.
The subfamily satisfies exactly the same hypotheses. The induction
assumption gives
\[
     \log m_H\le (\eta+o(1))N+\frac cL
                  \sum_{B\text{ in }I_t}\log F_B(d_B(H)).
                                                                  \tag{8}
\]
For each of the length-\(n\) windows \(J\subset I_t\) use the product
\[
       W_J(H)=\prod_{B\text{ in }J} F_B(d_B(H))^2.
\]
At the window edges project the **original** alphabets again, independently
of \(H\). This includes all coordinates of the window. By the arithmetic
injection and expansion over all possible signed strings,
\[
             \sum_H W_J(H)\le \prod_{B\text{ in }J}E(B).             \tag{9}
\]
Average over the windows uniformly. Each block away from the two end
margins of length \(n+K\) is wholly included in at least \(n-K\)
windows, out of \(LN-n+1\). Since \(2\tau=c\) and the remaining
logarithms are nonnegative and bounded per block, the last term of (8)
is at most
\[
                  \mathbb E_J\log W_J(H)+O_K(N/L)+O_K(1).
\]
Apply Hölder to sum these geometric means over \(H\), then (9). Each
date is covered by at most \(n\) windows. With the bounded cost of
cut blocks this yields
\[
  \frac1N\log\sum_H m_H
       \le \eta+\tau\bar e(I_t)+O_K(\epsilon+1/L)+o(1).             \tag{10}
\]
All estimates for fixed lengths are uniform, including (8), since we
allow arbitrary families in (5).

There are at most \(2^{\sum_{i=t}^{t+k-1}u_i+O_K(1)}\) different prefixes.
Cauchy bounds \(M^2\) by this quantity times \(\sum_H m_H\).
Average the logarithm over \(t\). The end margins change the normalized
averages by \(O_K(L/L')\), so with bars on the full longer family
\[
  \frac{2\log M}N\le\eta+\lambda\bar u+\tau\bar e+
                  O_K(\epsilon+1/L+L/L')+o(1).
\]
By (6), \(\lambda\bar u+\tau\bar e\le 2c\bar u\). Choose
\(\epsilon\) small, \(L\) large and then all large fixed \(L'\).
This proves the first inequality with any \(\eta'>\eta/2\). A finite
number of iterations and one final application retaining \(\bar e\)
prove (5).

## 2. The cost of legal words

On a block of \(k\) bits, impose a nondecreasing transition on each
winding-one edge and a nonincreasing transition on each winding-two edge.
For this alphabet \(B\) use counts \((A,D)\) of words ending in 0 and 1
and counts \((X,Y,Z)\) of quadruples of words with equal pair sums,
classified by their common last sum 0, 1 or 2. Begin with
\((1,1)\) and \((1,4,1)\). Counting extensions gives the updates
\[
\begin{array}{c|c|c}
 b & (A,D)&(X,Y,Z)\\ \hline
 1&(A,A+D)&(X,4X+Y,X+Y+Z)\\
 2&(A+D,D)&(X+Y+Z,Y+4Z,Z).
\end{array}
\]
Then \(|B|=A+D\), \(E(B)=X+Y+Z\), since equal differences and
equal sums agree after permuting the four entries.

For a rotation word
\(b_j=\lfloor u+(j+1)\gamma\rfloor-\lfloor u+j\gamma\rfloor\)
the uniform bound is
\[
     7\log|B|+5\log E(B)\le (399/50) k\gamma+O(1).                  \tag{11}
\]
Here are two ways to check the rate.

* [FourfoldRates.lean](FourfoldRates.lean) uses two return words.
  Set \(r=12\gamma-19>0\), \(q=65-41\gamma>0\),
  \(U=1-r-q=29\gamma-45>0\), \(V=1-r=20-12\gamma\).
  Starting in \([U,V)\) the next twelve edges are the file's
  `shortWord`, and after them the phase is translated by \(r\) into
  \([U,1)\). Starting in \([V,1)\) the next 41 edges are `longWord`,
  and the phase is translated by \(-q\) into \([U,1)\).
  The theorem `endpoints` checks prefix sums at the lower endpoints
  and the upper limits by powers of two and three. The only interior
  shared endpoint where an integer must be treated one-sidedly is
  \(V+12\gamma=20\). Monotonicity of every prefix floor suffices.
  Every phase reaches \([U,1)\) in bounded time by taking twelve steps
  repeatedly until it reaches \(U\), since \(U+r<1\).
  For the two positive vectors \((6202,10000)\) and
  \((1722,10000,5358)\), the componentwise multipliers on the short
  word are bounded by \(257,576475\), on the long word by
  \(168024400,45793553245325027051\). For either length \(j\)
  these bounds \(m,e\) satisfy \((m^7e^5)^{50}\le3^{399j}\).
  The theorem `concatenate` checks the bound for all concatenations.
  Bounded initial and final fragments cost only a constant, giving (11).
* For application in (5) one can simply take \(K=1024\).
  [test_fourfold.py](test_fourfold.py) verifies the strictly stronger
  bound without an additive error for every rotation word of that block
  length. It replaces the slope by \(15849625/10^7\), checking the
  floors of its first 1023 positive multiples and nonintegrality against
  exact powers. This preserves the order of all cuts \(\{-j\gamma\}\)
  since each pair comparison is fixed by the corresponding floors and
  the floor for their index difference. Testing the left endpoint of
  each resulting half-open interval covers every calendar.

## 3. Passing to cycles

In a sequence of distinct cycles \(s\to\infty\) by disjointness.
Fold each state to \(Z_i=2^{g_i}x_i\in[4s,8s)\) for an integer
\(g_i\), and write \(v_i=\log_2(Z_i/(4s))\). Then
\[
  2^{b_i}Z_{i+1}=3Z_i+2^{g_i},\qquad
  a_i=b_i+g_{i+1}-g_i,\qquad
  v_{i+1}=v_i+\gamma+\log_2(1+1/(3x_i))-b_i .
\]
Thus \(b_i\in\{1,2\}\) for large \(s\), with bounded discrepancy
on \(LN\) dates for each fixed \(L\).

Only \(2^{o(N)}\) calendars are possible there. Indeed split into
\(O(L)\) pieces of at most \(\lfloor N/2\rfloor\) edges. On a piece
the cumulative positive phase errors are \(O(N/s)\). The unperturbed
cuts are separated on the circle by \(\gg3^{-N/2}\), since for
\(1\le j\le N/2\) the distance of \(j\gamma\) to the nearest integer
is \(\gg 3^{-j}\) by the difference of two distinct integer powers.
At most one cut can be crossed by the perturbation, counting the cut
at zero. The piece therefore has an ordinary rotation calendar, by
increasing its starting phase just enough to cross the cut if necessary.
The cut at zero cannot require a wrap of the starting phase, since
the initial error is zero. Each piece has \(O(N)\) possibilities.

Under (1) mark high states \(x_i\ge4s\) and separately mark departures
with \(a_i\ge3\). By averaging, for at least half the \(p\) launches on
\(LN\) dates both endpoints are low and the total number of marks is
\(o(N)\). This follows, for example, from Markov's inequality at the
square root of the marked fraction. The two masks have \(2^{o(N)}\)
possibilities by the binomial bound. Fix also all grades at the high
dates. A run of \(h\) high dates has nonpositive grades starting at zero,
since a low grade is 1 or 2 and each grade drops by at most one. For each
internal step record the nonnegative integer \(1+g_{i+1}-g_i\).
Their sum is at most \(h-1\), giving at most \(4^h\) choices by weak
compositions. So retaining one common calendar, masks and high grades
gives a family of size \(M\ge p2^{-o(N)}\).

At low dates put \(w_i=2^{g_i-1}-1\in\{0,1\}\), and at high dates put
\(w_i=0\). Take a reference path and set
\(X_i=(Z_i-Z_i^{\rm ref})/2\). These dyadic numbers satisfy (4)
since the high grades are fixed. They are integers at the final low
endpoint and hence backwards throughout, as a dyadic number whose
triple is integral is an integer. Primitivity and uniqueness of the odd
part on a dyadic ray give distinct states at each date.

Partition into blocks of fixed length \(K\) with a possible remainder.
Use the whole cube on blocks meeting a mark or a calendar piece cut,
and on the remainder. These account for \(o(N)\) dates. On the other
blocks both endpoint grades of every internal edge are 1 or 2 and
\(1\le a_i\le2\). The grade relation imposes exactly the transition
restrictions used in (11). Applying (5) with the second rate gives
\[
   \limsup\frac{\log p}{\log s}
       \le \frac{399}{50\cdot24}+O(1/K)+\eta/\gamma.
\]
Take \(K\) arbitrarily large and \(\eta\) arbitrarily small, choosing
\(L\) after both, or use the direct fixed-block certificate to omit
\(O(1/K)\). This proves (2).

Finally set \(A=\sum_i a_i\). Telescoping logarithms gives
\[
   0<A\ln2-p\ln3=\sum_i\ln(1+1/(3x_i))\le p/(3s).
\]
The cited two-logarithm bound with \(A=O(p)\) implies
\(\liminf \log p/\log s\ge1/3\), contradicting (2) under (1).
To obtain (3), a failure would yield distinct cycles with minima tending
to infinity and a sequence \(\delta\downarrow0\) with the indicated
union of density less than \(\delta\). The empirical phases \(v_i\)
tend to Haar measure on the circle. Indeed for each fixed nonzero integer
\(h\), cyclic shifting multiplies their mean exponential at frequency
\(h\) by \(\exp(2\pi i h\gamma)\ne1\) up to \(O_h(1/s)\).
This proves the claim by the Fourier criterion. States in
\([4s,(4+\delta)s]\) therefore also have density tending to zero, as
their phases lie in a shrinking interval at zero. This gives (1), a
contradiction.

## Reproduction and scope

Run `lean -DwarningAsError=true FourfoldRates.lean` with Lean 4.36.0
and `python3 test_fourfold.py`. The Lean file uses Std only. The integer
endpoint and one-word rate theorems use no axioms, and the concatenation
proof uses only standard Lean axioms. The real rotation interpretation,
the Subspace Theorem argument, the counting induction and the passage to
cycles are written proofs. No full cycle exclusion or full formalization
is asserted.
