# The ten least ancestors at positive drift

**Proposed ordinary integer theorem.** Write
\(\gamma=\log_2 3,\ \alpha=1/\gamma,\ I(v)=1-H_2(v)\).
Let \(\alpha<u<1\) and
\[
           0<c<\frac{I(\alpha)}{I(u)} .
 \tag{1}
\]
Take \(X=2^k\), \(n=\lfloor ck\rfloor\), and any integer counts
\(q/n\to u\). Sample x in
\[
       [X,65X/64)\quad\text{with exactly q odd departures
                             in the first n shortcut steps.}
\]
**A proportion bounded away from zero** of these starts have
the following property. The complete set of positive ancestors
of \(y=T^n x\) that are strictly below \(4x\), in increasing
order, is
\[
 \boxed{\begin{gathered}
 x,\ Tx,\ 2x,\ 2x+1,\ T^2 x,\ 1+8x/3,\\
 2Tx,\ 2Tx+1,\ T^3 x,\ 1+32x/9 .
 \end{gathered}}                                                   \tag{2}
\]
An ancestor is any positive start reaching y at any nonnegative
time, without a bound on time or number of odd steps. The next
ancestor is \(4x\). In particular no orbit of a smaller positive
integer meets the trajectory through date n. The same list
applies at every date from the first one after the initial run
of ones and first zero, through date n, for the starts constructed
here. The terminal is exponentially high relative to the source,
\(y/x=2^{(\gamma u-1+o(1))n}\).

The number with (2) is therefore
\[
               \asymp X\,2^{-n}\binom nq .
 \tag{3}
\]
One may take \(c\uparrow1\) and \(u\downarrow\alpha\) along
a diagonal sequence of parameters to get
\(X^{H_2(\alpha)+o(1)}\) starts at
\(n=(1-o(1))\log_2 X\).

The aim here is the **ordered list and the conditional count at
each positive drift**. For a sharper unconditioned count of first
meetings, including dates beyond a bit length, see the proposed
[PR 231, MEETING](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/meeting/MEETING.md).
Its §3 also uses a last exit and a short drop after the terminal.
We use that argument with a different threshold. The proof below
needs no estimate beyond the binary period.

## 1. Finite words at an exact count

Use the notation of [ANCHORS](ANCHORS.md). Define K on a finite
word by ending its sum at the last one, and taking the maximal
same-count saving \(D_i\) on the full suffix after the i-th one.
This also bounds the saving on every prefix of that suffix by
common extension.

For a uniform word of length N and count Q with
\(Q/N\to u\), the quantities K are bounded in probability.
Here are details for uniformity with respect to the count.
Choose \(\alpha<a<u_0<u_1<u\). For a uniform word at any
one-fraction \(v\ge u_0\), every segment of length m has probability
at most \(C e^{-bm}\) of having fewer than am ones. Indeed the
probability of zeros at any specified l positions is at most
\((1-v)^l\). Expanding the product for the exponential moment
of the number of zeros bounds it by that for m independent
bits at v. The exponential estimate follows by taking a sufficiently
small positive parameter. Likewise when \(v\ge u_1\), every segment
of length m has probability \(O(e^{-b'm})\) of having fewer
than \(u_0m\) ones.

In particular, for \(v\ge u_0\), except with probability
\(O(e^{-b B})\) after adjusting b, every prefix satisfies
\(Q_t\ge at-B\). This gives \(C_w\le C_a3^B\) by summing the
geometric series. At the fixed count Q and length N, each rival
saving l from such a w admits at most \(1+C_a3^B\) possibilities
for w by [CLOCKS §3](CLOCKS.md). The relative cardinality of all
shorter words at this count is controlled by
\[
             \binom{N-l}Q\big/\binom NQ\le(1-v)^l.
\]
Summing for \(l\ge d\) and taking B a small multiple of d
gives \(\Pr(D_0\ge d)\le C'e^{-b''d}\) uniformly at
\(v\ge u_0\).

Return to \(Q/N\ge u_1\). Except with probability exponentially
small in B, every suffix of length at least B has one-fraction
at least \(u_0\). Conditional on the date of the i-th one the
following suffix is uniform at its own count. Thus for any
\(\eta>0\), except with probability \(O_\eta(e^{-b'''B})\),
\[
             t_i\le(i+B)/a,\qquad D_i\le B+\eta i
                         \quad(0\le i\le Q).
\]
Indeed short suffixes satisfy the second inequality automatically.
For the rest apply the bound on \(D_0\) at the conditional count
whenever its one-fraction is at least \(u_0\), and sum over i.
Take \(\eta<\gamma-1/a\). The defining sum for K is then
bounded by a constant depending only on B and the fixed parameters.
This proves the claim.

### Repair at fixed length and fixed count

Take \(K_0\ge7\) large enough for at least half the words to
satisfy \(K\le K_0\) at all sufficiently large N. Let
\(B_0=\lfloor\log_2 K_0\rfloor\). Replace such a word w by a
shortest shadow v saving \(l=D_0\le B_0\). Then
\[
                       K(v)=2^{-l}K(w).
\]
In fact the minimal shadow length of the suffix after i ones is
the same on both words, by the common terminal class at the
remaining count. Subtracting that minimal length from the full
word length gives \(t_i+D_i\), proving the formula.

Prepending a one preserves shortestness and changes K to
\(1+2K/3\). Choose L as in ANCHORS §1 for \(K_0\). Prepending
\(1^L\) to a shortest word of \(K\le K_0\) thus gives
\(K\le4\) and strict uniqueness of its equal-length shadow,
by the finite version of ANCHORS §2. Prepending 10 to a shortest
word with this strict uniqueness also preserves shortestness.
Indeed a shorter competitor, cut after its first one, could only
start with one and leave the unchanged suffix by the length and
uniqueness conditions. This would require the same trit input
class after 1 and 10, impossible modulo three. Under this
prepending K changes to \(1+4K/3\), since the tail starting
with the added zero has saving one. Thus the operation of
prepending \(10\,1^L\) sends shortest inputs of \(K\le K_0\)
to shortest outputs of \(K\le7\).

Put \(C=L+B_0(L+1)\) and start with length \(N=n-C\),
count \(Q=q-C\). After the repair, prepend \(10\,1^L\)
exactly l times and then \(C-l(L+1)\) ones. The result has
length n, count q, and satisfies (1) of ANCHORS, also after
removing the first four letters. Indeed its final prepending
adds at least L ones. Multiplicity is bounded. Once l is given,
the repaired v is determined by stripping the prescribed letters.
The possible w have bounded correction and are in one integer
bucket family at that saving, as in CLOCKS §3. This gives
\[
                 \gg_u \binom{n-C}{q-C}\gg_u \binom nq
 \tag{4}
\]
good words. These have at least two zeros for large n, so the
first zero is followed by a one by ANCHORS §4.

## 2. Ruling out a block of extra odd counts

Take \(J_0=400\). Restrict x to multiples of \(3^{J_0}\). We
first work on the trit space \(z=3^{J_0}h\) with h Haar.
Fix any good word w of (4). We claim that with probability at
least \(3/4\), every competitor with \(q+j\) ones,
\(j>J_0\), has gain less than \(\xi=6/25\).

Write a competitor as \(B S U\), cutting after the first
\(j-J_0\) ones and then after the first j ones. The final U
shadows w, with nonnegative delay d and offset
\[
          0\le\delta\le1.01\cdot 2^d-1
\]
by ANCHORS (3). The input to U is \(2^d z+\delta\), so S
can reach \(\delta\) from some positive ordinary \(b_0\) by
the trit argument of ANCHORS §3. S and \(\delta\) are fixed by
\(b_0\), being the path and endpoint through its \(J_0\)-th
odd departure. Now
\[
       F_S^{-1}(2^d z+\delta)
               =b_0+2^{d+|S|}h
\]
is Haar for fixed \(b_0,d\). For a gain at least \(\xi\),
B has multiplier at least \(\xi2^d/M_S\). The Haar probability
of any such B is at most \((M_S/(\xi2^d))^2\). Indeed stop
reading backwards at the first crossing of a threshold at
least one. The trit mass for a word times its squared multiplier
is exactly its probability under independent reversed letters of
one-probability \(3/4\), and the stopped words are prefix-free.
Use the trivial bound one for smaller thresholds.

Thus for each \(b_0\) the total cost after summing d is at most
\[
       \frac{4}{3}\left(\frac{1.01}{\xi b_0}\right)^2 ,
\]
since \(M_S\le\delta/b_0\) and
\(2^d\ge\delta/1.01\). This already controls \(b_0>200\)
at cost less than \(1/8\). All \(1\le b_0\le200\) hit 1 in at most
79 shortcut steps. This finite check is reproducible by replacing
every integer from 1 through 200 by its shortcut image 79 times,
retaining 1 once reached, and taking the maximum of the resulting
values, which is 1. After reaching 1, successive odd departures
alternate with divisions of 2. Hence
\[
         M_S\le (3/2)^{80}(3/4)^{320}<2^{-80}.
\]
Summing the original bound over \(d\ge0\) and these 200 inputs
costs less than \(1/8\). This proves the claim.

For any \(J>J_0\), the event with just \(J_0<j\le J\)
depends only on z modulo \(3^J\), so at least three quarters
of the multiples of \(3^{J_0}\) in this finite trit space pass.

## 3. Identifying the ten sources

For an ordinary lift x with \(3^{J_0}\mid x\) and initial word
w, we first classify competitors with at most \(q+J_0\) odd
departures whose positive starts are below \(4x\).

With \(q-i\) odd departures, \(i\ge0\), (2) and (5) of
ANCHORS rule out \(i\ge4\). For each \(0\le i\le3\)
the competing word shadows the suffix from \(T^i x\).
By the offset bound on that suffix the source is
\(2^d T^i x+\delta\) with \(d,\delta\ge0\). For \(d=0\)
it is exactly \(T^i x\). For \(d=1\) only i equal to zero
or one can work, and both offsets 0 and 1 occur, by ANCHORS §4.
Larger d cannot qualify. This gives eight entries.

With \(q+j\) ones and \(1\le j\le J_0\), use ANCHORS §3,
writing the source as \(b_0+x/G\) with \(G=M_A/2^d\).
We need \(G>1/4\), so \(b_0\le4\) by (3) there. The following
checks use \(\delta=F_A(b_0)\) and the fact that A stops just
after an odd departure.

* From 1 each such endpoint is 2. Thus \(d\ge2\), and
  \(M_A=(3/2)(3/4)^{j-1}\). Only \(d=2,\ j=1,2\) qualify.
  The offset 2 at delay 2 occurs by doubling the ancestor
  \(2x+1\). Both resulting sources \(1+8x/3\) and
  \(1+32x/9\) are integral and give valid paths.
* From 2 or 4 one again has \(d\ge2\) and now \(M_A\le3/4\).
* From 3 the first two odd endpoints are 5 and 8, requiring
  \(d\ge3\) and \(d\ge4\) respectively. The multipliers are
  \(3/2\) and \(9/4\). Later odd endpoints are 2, with
  \(M_A\le27/64\).

This gives exactly (2) within the indicated count range. The
ten values are strictly ordered as displayed for large x. All
ten reach the trajectory by the one immediately after its
first zero.

## 4. Ordinary lifts and arbitrarily long other trajectories

Choose \(\lambda>0\) with
\[
           c I(u)< (c+\gamma\lambda) I(\alpha),\qquad
           c+\gamma\lambda<1 .
\]
This is possible by (1). Set \(J=\lfloor\lambda k\rfloor\).
For each w of (4), the binary residue and the trit selection
of §2 give \(\gg X2^{-n}\) ordinary starts x in the stated
interval. Indeed the combined period \(2^n3^J\) is
\(o(X)\), and \(J_0\) is fixed. Impose also
\[
                 T^m y<X,\qquad m=k-6-n .
 \tag{5}
\]
Among all starts with the given w this removes a vanishing
fraction. The m following letters have the exact fair-bit law
on this full interval, before the trit selection. By strict
convexity of I on \([1/2,1)\) and (1),
\[
          c<\frac{\alpha-1/2}{u-1/2},\qquad
          (\gamma u-1)c<(1-\gamma/2)(1-c).
\]
The typical m-letter multiplier is
\(2^{-(1-\gamma/2+o(1))m}\), the m-letter correction is less
than \(2^m\), and \(y=2^{(\gamma u-1+o(1))n}x\).
These imply (5) with probability tending to one.

Suppose some ancestor strictly below \(4x\) is absent from (2).
On a shortest path from this extra start to y, take the **last**
state b below \(4x\) outside (2). Since \(y>4x\), this state
has a successor. All later states through y are at least x.
Consequently \(b\ge(2x-1)/3\). The path v from b to y is
simple. By reciprocal packing in [CLOCKS (5)](CLOCKS.md),
the accumulated affine correction relative to b is \(o(1)\),
uniformly in the possibly unbounded length of v. Thus
\[
           \frac{M_v}{M_w}=(1+o(1))\frac{x}{b}
                        \in[\xi,2]
\]
for all large X. By §§2–3 its excess odd count j exceeds J.
The gain is \(3^j2^{n-|v|}\), forcing
\[
                 |v|\ge N_*:=n+\lfloor\gamma J\rfloor-1.
\]
In the first \(N_*\) steps from b the multiplier is at least
\(1/5\), since the endpoint is at least x and \(b<4x\).
Such b have at least \(\alpha N_*-O(1)\) ones in those
positions. The parity bijection and the binomial entropy bound
therefore give at most
\[
                 O\big(X\,2^{-I(\alpha)N_*}\big)
\]
possible b in the whole interval \([1,5X]\), using \(N_*<k\).

Each b serves at most m retained endpoints. Indeed its path to
each stays above or at X after b, but from the earliest such
endpoint it goes below X within m steps by (5). Each y determines
at most one candidate x. The values n,q are fixed, so a repeated
y would give an equal-length shadow of the same count, which
must be identical by ANCHORS (3). The word then determines the
source from y. Thus the total cost of arbitrary extra ancestors
is at most
\[
       O\big(k X\,2^{-I(\alpha)N_*}\big)
               =o\big(X\,2^{-n}\tbinom nq\big)
\]
by the choice of \(\lambda\). This proves (3), since the right
side is also the order of the total sample by the parity
bijection. All earlier ancestor sets are contained in the final
one, proving the prefix claims.

**Limitation.** Each x here subsequently falls below X by (5).
The proof exhibits a long period of exact minimum ancestry
before an actual drop. It does not produce any infinite
ordinary survivor, or exclude one.

**Finite checks.** [Orbit12Low.lean](Orbit12Low.lean) checks
that prepending 10 preserves shortestness given strict uniqueness.
It also checks the 79-step bound on the first 200 trajectories
by kernel reduction and the numerical multiplier estimate after
entry to the standard cycle. The measure, lifting and counting
claims and the classification in §3 are written proofs.
