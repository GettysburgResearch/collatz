# A second long agreement costs a binomial atom

**PROPOSED.** This strengthens [Overlap (1), (9) and (10)](OVERLAP.md)
simultaneously. For an absolute $c_1>0$ and all sufficiently large T,
$$
 \int_T^\infty L(u)\,du+L(T)
   +\sup_{t\in\mathbb R}
      \mathbb E\!\sum_{\substack{j\ge0\\t+W_j\ge T}}L(t+W_j)
 \ll\exp\!\left(-c_1\frac{(\log T)^2}{\log\log T}\right).           \tag{1}
$$
Here L is the positive branch loss of [Law](../dual/LAW.md) on
the nonnegative half-line and W the random walk of Overlap §5.
The key additional observation concerns matching runs that start
at exponent zero in [Overlap (4)](OVERLAP.md). Their durations are
known before reading their bits. A later long run puts a congruence
on the number of ones read during the first run.

## 1. Reduce to a bounded number of mismatches

We use Overlap §§1–3 up to and including (6). It suffices to bound
the integral over $[T,2T]$. Fix a small absolute $\eta>0$ to be
chosen below, and set
$$
       B=\left\lceil\eta(\log T)^2/\log\log T\right\rceil,\qquad
       M=\lfloor T\rfloor .
$$
Use $A=B$ as the cutoff on $R_w$ for both words. The cost of
discarding other histories is $O(T e^{-B/4})$ by Overlap (2).
Discard $\ell>B$ or more than B mismatches, at cost
$$
       O\left(B(0.966^B+(\sqrt3/2)^B)\right)
$$
by Overlap (3), (5), (6) and the prefix-free charge. All these
costs are $O(\exp(-c_2 B))$ for an absolute $c_2>0$, since
$B/\log T\to\infty$.

Fix $\ell,v,k$ in the remaining range. A witnessing suffix has
length at least $T/\log(3/2)-B>M$. Use independent forward first
bits $u_j$ of mean $3/4$ in Overlap (4). Up to M one has
$|e_j|\le 2B$ on a witness, and the identity $(e_j,c_j)=(0,0)$
has not been reached. As in Overlap §4, the probability of any
run of B matches starting at nonzero exponent with at most B
previous mismatches, inside the first M positions, is at most
$$
            M(3/4)^{B-O(\log B)}\ll\exp(-c_3 B).
$$
Indeed the initial congruence in that argument determines at
least $B-2-\log_2(2B)$ first bits. Discard this event as well.

## 2. A necessary supply of long matching runs

Partition the first M positions into mismatches and maximal
nonempty matching runs, clipping the last run at M. There are at
most $B+1$ runs. A run of length $\ge B$ now starts at exponent
zero, so its initial translation is nonzero. At a start j of
this kind, the full matching duration equals $v_2(c_j)$. Each
match at exponent zero sends $c$ to $3^{u}c/2$. This keeps the
bits equal until the translation becomes odd, independently of
the bits exposed during the run.

For a witness the denominator of $c_j$ divides $3^{2B}$ and
$|c_0|\le3B$. The affine recursion has multiplier at most $3/2$
and additive term bounded in magnitude by $3^{2B}$.
Consequently $|c_j|\le(3B+2\cdot3^{2B})(3/2)^j$. For the length
r of a run of at least B matches started at j, clipped or full,
$$
           r\le v_2(c_j)\le j\log_2(3/2)+O(B).                   \tag{2}
$$

Let J count runs with $r\ge\sqrt M$, all of which have $r\ge B$
for large T. Passing any one of these multiplies the elapsed time
by at most $\lambda=\log_2 3$ and adds $O(B)$ by (2). All other
runs and mismatches contribute at most $(B+1)\sqrt M+B$ in
additive increments. Thus
$$
           M\ll\lambda^J(B^2+(B+1)\sqrt M).
$$
As $\log\lambda<1$ and $\log B=O(\log\log T)$, this implies
$J\ge(\log T)/3$ for large T. In particular at least
$(\log T)/4$ of these runs are followed by a further run of
length at least B. That next run need only have length B.

## 3. Conditional probability for one transition

Consider a run starting at j of exponent zero with $c_j\ne0$
and full length $r=v_2(c_j)\ge\sqrt M$. Require that another
run of at least B matches at exponent zero start h steps after
the end of this run, within the first M positions. Fix in advance
h and the subset of mismatches in those h intervening positions.
Condition on the history before j. In particular r is fixed.
We seek an upper bound for the **joint** event that the proposed
gap is realized and the next long run starts as required.

The count Q of first ones during the r matches has law
$\operatorname{Bin}(r,3/4)$. At their end the translation equals
$3^Q U$ with $U=c_j/2^r$ a unit at two. Reveal also the first bits
of the h-step gap, which are independent of Q. The proposed
mismatch subset now specifies the second bits of the gap. For
this proposal the successive exponents are fixed, since the gap
starts at exponent zero. Iterating Overlap (4) through the gap
gives
$$
              2^h c_{j+r+h}=3^{q'}3^Q U+C
$$
with $q'$ the number of second ones in the gap and
$C\in\mathbb Z[1/3]$ independent of Q. For an inconsistent
mismatch subset the desired event is impossible, so we can
ignore all intermediate parity restrictions when imposing this
necessary condition. The next B matches at zero exponent require
$$
                3^Q\equiv-C(3^{q'}U)^{-1}\pmod{2^{h+B}} .         \tag{3}
$$
For $a\ge3$, 3 has order $2^{a-2}$ modulo $2^a$ by
$v_2(3^{2^i}-1)=i+2$ for $i\ge1$. Since $2^{B-2}>M$, (3)
selects at most one $0\le Q\le r\le M$. The conditional probability
is therefore at most
$$
                C_0/\sqrt r\le C_0 M^{-1/4}                     \tag{4}
$$
by the binomial atom bound, uniformly in the revealed gap bits.
If the proposed timing would go beyond M, the event was already
impossible.

The test at the next run uses only the translation and exponent
at its start. Thus the bits of that next run remain unexposed.
This is essential to repeated use of (4).

## 4. Enumerate gaps, leaving the run lengths random

Mark **all** runs of length at least B. For a witness, the
initial position of the first mark and all gaps between
successive marked runs have length at most
$D_0=(B+1)(B+1)+B$, since only short runs and individual
mismatches intervene. A schedule records the following data.

* The number $g\le B+1$ of marks and the first start position.
* The $g-1$ gap lengths and a subset of at most B mismatch
  positions **in total** in those gaps.
* Which of the first $g-1$ marks have duration at least $\sqrt M$.

The number of schedules is at most
$$
 (B+2)(D_0+1)^{B+1}
       (B+1)(1+(B+1)D_0)^B\,2^{B+1}
                      \le\exp(C_4 B\log B)
$$
for an absolute $C_4$. In particular the large durations themselves
are not enumerated.

For a fixed schedule, expose the bits before the first start.
At each marked start require zero exponent and nonzero translation
of binary order at least B. Unless it is the final mark its full
duration is now known and must fit the schedule, including the flag
for duration at least $\sqrt M$. Reveal that run and the next gap.
Require the prescribed mismatch subset and the state restriction
at the next marked start. If a check fails, stop. The successive
start times in this procedure are stopping times for the revealed
first bits. Their increments are determined at the earlier start
from its state and the recorded gap length. At each flagged
transition the conditional probability of success is bounded by
(4). At other transitions use the bound one. Iterated conditioning
therefore bounds the probability for any schedule occurring in §2
by
$$
              (C_0 M^{-1/4})^{(\log T)/4}.
$$
A clipped run can be the final mark and is never charged in (4).

Since $B\log B\sim 2\eta(\log T)^2$, choosing $\eta$ small enough
makes the sum over schedules $O(\exp(-c_5(\log T)^2))$.
For each initial prefix v there are $O(B)$ choices of k, and
the probabilities of v sum to one at each of the $B+1$ possible
lengths. The prefix-free charge of Overlap §3 now gives an integral
bound $O(\exp(-c_6 B))$ on $[T,2T]$, absorbing all polynomial
factors in B and all discarded cases.

Summing over dyadic intervals gives the same form of estimate
above T with a possibly smaller constant. Indeed
$x^2/\log x$ has derivative tending to infinity for
$x=\log T\to\infty$, so successive bounds decrease at least
geometrically. [Overlap §5](OVERLAP.md) gives the other two terms
of (1). In particular all polynomial moments of the positive
loss are finite. This argument gives no rate for the scalar
renewal problem beyond the arithmetic smoothing in [Rates](RATES.md),
and no pointwise descent test for an individual launch.
