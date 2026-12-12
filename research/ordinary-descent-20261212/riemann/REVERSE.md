# Relative source comparison for Bernoulli bits below criticality

**Proposed written theorem.** We give a reverse-time version of
[RUN_COST](../proportional/RUN_COST.md), with the counting and
source consequences of [FREQUENCIES](../proportional/FREQUENCIES.md)
and [SOURCE](../proportional/SOURCE.md). The p-adic Subspace
Theorem input to FREQUENCIES is retained. The time reversal below
exchanges a random crossing of a ternary count with a deterministic
crossing of a binary precision. The **seed** at that deterministic
date is still random, via the number of ones already removed.
The estimates are uniform up to the critical parameter. Capping
the duration of a side test by the inverse fourth power of the
drift also applies to a scan with positive drift in forward time.

## 1. Result

Put \(\lambda=\log_2 3,\ \alpha=1/\lambda\). Let P be the law
of independent Bernoulli-p bits with
\[
                              0<\epsilon_0\le p\le\alpha .
\]
Here \(\epsilon_0\) is fixed and all constants may depend on it.
In SOURCE, §§2–3, the Fourier sum (4), the relative discrepancy
bound (6) and its assertions for record events hold for this P
with constants uniform in p. More explicitly, use n free letters
and the exchange \(1101\leftrightarrow1110\) in a deterministic
interval of four-block indices
\[
                  0\le J\le V\le n/8,\qquad V-J\ge c_0 n
\]
with \(c_0>0\) fixed, retaining the other letters in full.
Call this record \(\mathcal R\). Use the normalized source residue
Y of SOURCE (2), allowing a prescribed prefix with at most n ones,
an odd progression step up to \(2^{c n}\), and a prescribed endpoint
class modulo \(2^b\), \(0\le b\le n/2\), as there. For every fixed
\(D>0\) one can take \(c>0\), depending only on \(\epsilon_0\), D and \(c_0\), such that
\[
 {\mathbb E}_P\sup_{|I|\ge2^{-cn}}
       \left|\Pr_P(Y\in I\mid\mathcal R)/|I|-1\right|
                       \ll_{D,c_0} n^{-D}.                        \tag{1}
\]
Intervals are on the circle. Whole periods may be added exactly.
The comparison remains valid after a record-measurable conditioning
of polynomial probability, by paying the reciprocal probability.
This is a statement about source comparison, without a claim
that an ordinary trajectory has biased independent bits.

## 2. Reverse scan

Use the notation of RUN_COST, except write P's Bernoulli parameter
as p and use the letter q for a fixed odd progression step.
To avoid confusion with the endpoint precision b in §1, let b'
be a fixed integer numerator in the Fourier walk. For
\(n/2\le m\le2n,\ d_t=m-2-4t\ge n/10\), put
\[
  A_t=a+Q_{4t},\qquad H_t=\lambda A_t-4t,\qquad
  r_t=\operatorname{center}_{2^{d_t}}
              (b'q^{-1}3^{-A_t-3}),\qquad 0\le a\le n.
\]
The numerator can be any odd representative modulo \(2^m\).
Use the same threshold, black if \(|r_t|\le2^{d_t-12}\),
good otherwise. Write G for the good count over \([J,V]\).
Let \(\mathcal B\) be the maximal black runs in
\[
                       I=[\lceil(J+V)/2\rceil,V].
\]
We show that for every fixed \(\xi>0\) there are
\(\epsilon>0,C<\infty\), uniform in p, such that
\[
 \mathbb E_P\exp\left(\epsilon\sum_{B\in\mathcal B}\log(1+|B|)
                              -\xi G\right)\ll (1+n)^C .         \tag{2}
\]

Sum over at most \(2n+1\) possible values of \(A_V\).
For each, take independent reversed blocks with
\(A_{t-1}=A_t-k\), k the number of ones removed. Discard the
constraint that the chosen terminal value agree with the original
prefix through J. This only increases the nonnegative expectation.
Indeed for a fixed terminal value the whole expression on the
consistent event is a function of the reversed blocks alone.
To keep all counts nonnegative after discarding the constraint,
increase every count by \(4n\) and multiply \(b'\) by \(3^{4n}\).
Residues are unchanged and H is translated by a fixed amount.
In this section \(A,H,b'\) include these changes.
The reverse height increments \(4-\lambda k\) are independent
with absolute value at most four, second moment bounded below by
a positive constant, and mean
\[
                           \mu=4(1-\lambda p)\ge0 .
\]

At each black vertex use the label \(K=3^{A_t+3}r_t\) and put
\[
 L_K=\log_2|K|+12-(m-2)-3\lambda,\qquad
 v_K=\min(\nu_2(qK-b'),\,d_J+8n),
\]
with the order of zero taken infinite. Adjacent black vertices
have a common label by the centered carry calculation in RUN_COST.
As we go backwards, \(A_t\) decreases and \(d_t\) increases by
four per block. Thus at any subsequent reverse date with
\(d_t\le v_K\), K is still divisible by \(3^{A_t+3}\) and
\(qK\equiv b'\bmod2^{d_t}\). Testing the centered residue gives
the same two rules as in RUN_COST:
\[
 H_t\ge L_K\implies\text{black with label K},\qquad
 L_K-10<H_t<L_K\implies\text{good}.
\]
The cap on \(v_K\) is beyond every observed precision. A black run
exits by the binary clock if \(d_t>v_K\) at the next vertex,
and otherwise by the side, in which case
\(L_K-4\le H_t<L_K\). An exit in I is good. We reserve the
rest of \([J,V]\) for observations after such exits.

## 3. The binary clock

Start at any revealed black vertex in I, with
\(s=v_K-d_t\ge0\). The clock crosses after exactly
\[
                        l=\lfloor s/4\rfloor+1
\]
more blocks. Consider only the event that this crossing lies in I
and is the **first** exit. For
\[
        h=\lfloor\log_2(l+2)/3\rfloor,\qquad
        P_*=\max(0,\lfloor(h-4)/4\rfloor)
\]
let \(G_*\) count good vertices from the crossing through
\(P_*\) further reverse blocks. For large n these observations
fit in the reserved interval. For every \(\beta>0\),
\[
  \mathbb E_P[e^{-\beta G_*};
       \text{first exit by clock in I}\mid\text{past}]
                        \ll_\beta (1+l)^{-c_\beta}               \tag{3}
\]
for a uniform \(c_\beta>0\).

Indeed, at such a crossing the height is at least \(L_K-4\).
The probability that it lies below \(L_K+4P_*\) as well is
\(O((1+P_*)/\sqrt l)\), by the maximal binomial atom bound.
Otherwise it stays at least \(L_K\) during all observations.
The cap on \(v_K\) is inactive for this crossing, so write
\(qK-b'=2^{v_K}u\), u odd. Write A for the count at the crossing
and \(k_i\) for the number of ones removed in the next i blocks.
The seed is
\[
                      z=-u q^{-1}3^{-A-3}\bmod 2^h .
\]
For each observation, including \(i=0\), the excess precision
\(h_i=d-v_K\) lies between 1 and h for large l and increases
by four. The centered residue there satisfies
\[
        r/2^d= K/(3^{A-k_i+3}2^d) + z_i/2^{h_i},
                    \qquad z_i\equiv 3^{k_i}z\bmod 2^{h_i}.
\]
This follows by subtracting K from the new label
\(3^{A-k_i+3}r\) in the congruence at precision d. Its difference
from K is divisible by \(2^{v_K}3^{A-k_i+3}\).
The first term on the right has size at most \(2^{-12}\).
Hence distance of \(3^{k_i}z/2^{h_i}\) from the integers at
least \(1/4\) guarantees a good vertex.

For \(h\ge3\), the powers of three modulo \(2^h\) have order
\(2^{h-2}\), from \(\nu_2(3^{2^j}-1)=j+2\) for \(j\ge1\).
Their subgroup consists of the classes 1 and 3 modulo eight.
The number of ones removed up to the crossing is binomial on
\(4l\) bits. Outside a window of \(O(\sqrt{l\log(l+2)})\)
consecutive values its probability is \(O((1+l)^{-2})\) by
Hoeffding. Inside, each seed uses only one class modulo
\(2^{h-2}\). Since \(2^h\le(l+2)^{1/3}\), its restricted
subprobability is \(O(\sqrt{\log(l+2)})\) times the uniform
law on a coset of the subgroup. Drop all earlier restrictions
when applying this bound.

Condition on the fresh blocks after the crossing. Under that
uniform seed law, first expose the bottom three bits. At each
subsequent test with \(h_i\ge5\) at least two new upper bits
are available, and after the first such test four new bits
are available. Multiplication by the odd \(3^{k_i}\) permutes
the lifts of the already revealed residue. At least a fixed
positive fraction give distance at least \(1/4\). Iterating
the conditional discount gives \(O_\beta(e^{-c_\beta P_*})\).
This proves (3) after absorbing the logarithmic cost and treating
bounded l by a constant.

## 4. Side exits and repeated labels

Use the product argument of RUN_COST §3 on the first occurrence
of each label within I that exits by the side. At such an exit
let \(r=v_K-d_t\), and take
\[
                T=\left\lfloor c_*\min(r,\mu^{-4})\right\rfloor ,
\]
interpreting the second term as infinity when \(\mu=0\).
Choose \(c_*>0\) small enough that \(1000T\le r\) and the next T
dates fit in the reserved interval. As there, use
\(f_K(x)=16+|x-(L_K-5)|\) from the exit until T dates later or
its first value at least \(24T^{1/4}\), whichever occurs first.
Ignore \(T=0\). For simultaneous active labels i,j with
\(T_i\ge T_j\), the difference of labels is divisible by
\[
                    2^{d_t+996T_j} 3^{A_t+3},
\]
since q is odd. Consequently
\(\max(L_i-H_t,L_j-H_t)\ge996T_j+11\).
As \(L_j-H_t\le4+4T_j\), this proves the same separation as in
RUN_COST (4). For \(z_i=1/f_i(H_t)\) we have
\[
              (\sum z_i)^2\le4\sum z_i^2,\qquad \sum z_i\le1/8.
\]

The one-step product estimate (5) of RUN_COST still holds.
At a good vertex use exactly its size estimate. At a black vertex
there is no corner, and for
\(P(x)=\prod_i(1+x a_i)^\eta,\ a_i=\pm z_i\),
the same logarithmic derivative calculation gives
\(P''(x)\le-\eta\sum z_i^2/8\) for \(|x|\le4\) and sufficiently
small fixed \(\eta>0\). The new first derivative term in the
conditional expectation is at most
\[
      \eta\mu\sum z_i\le 24\eta c_*^{1/4}\sum z_i^2
\]
by the stopping rule. Taking \(c_*\) sufficiently small absorbs
it in the negative second moment term, uniformly in p.
Telescoping as in RUN_COST (6) pays a positive power of \(1+T\)
up to a constant per label. Since there are at most \(G+1\)
labels, Jensen gives, for any fixed \(\beta>0\) and some
\(\eta_\beta>0\),
\[
 \mathbb E_P\exp\left(\eta_\beta
          \sum_{\rm first\ side}\log(1+T)-\beta G\right)
                                                    \ll_\beta1.  \tag{4}
\]

For any revealed black entrance, the probability of a side exit
after exactly l more steps with \(l>\mu^{-4}\) is bounded by
\(e^{-c\sqrt l}\), since the height must have decreased from its
entrance value and \(\mu^2 l>\sqrt l\). This uses Hoeffding and
does not impose any future conditioning. A repeated black run
begins with \(0\le H_t-L_K\le4\) by the persistence rules.
The chance it lasts l vertices, for \(l\le\mu^{-4}\), is
\(O(l^{-1/8})\). Indeed use just the first
\(\lfloor\sqrt l\rfloor-1\) transitions. Under the centered law
at \(\alpha\), surviving above \(L_K\) costs \(O(l^{-1/4})\) by
the block survival estimate in RUN_COST §4. The second moment
of the likelihood ratio changing these bits to parameter p is
bounded by \(\exp(O(\mu^2\sqrt l))=O(1)\), since the one-bit
second moment is \(1+(p-\alpha)^2/(\alpha(1-\alpha))\).
Cauchy–Schwarz proves the claim. In particular the conditional
expectation of \((1+l)^{1/16}\) on completed **side** exits of
repeated runs is uniformly bounded, by summing the tail for
short runs and the preceding Hoeffding estimate for long ones.
Iterating at the actual repeated-run entrances and paying a
constant per run, then applying Jensen, proves (4) also with
the sum replaced by \(\sum_{\rm repeated\ side}\log(1+l)\).
No repeated clock exit was charged in this argument.

## 5. End of the estimate

Scan I in reverse, beginning a test at the first black vertex
encountered, even if the scan enters partway through a run.
As in RUN_COST §4, after a clock exit observe the next \(P_*\)
blocks and resume one vertex beyond these observations.
After a side exit resume one vertex later. Stop on a run not
exiting within I. For each completed run, let l be its length
from scan entrance through its last black vertex.

* Charge \(\log(1+l)\) at clock exits by (3), including those of
  repeated labels. The length equals the deterministic clock.
* Charge \(\log(1+l)\) at all side exits with \(l>\mu^{-4}\)
  using the exponential tail above.
* Charge it also at side exits with \(r\le (1+l)^{1/4}\).
  Here \(r=s-4l\), so for large s there are \(O(s^{1/4})\)
  possible lengths, all comparable to s. At each the height
  lies in \([L_K-4,L_K)\), at cost \(O(s^{-1/2})\) by the
  binomial atom bound.

The sum W of these charges, counting a run at most once, obeys
\(\mathbb E_P\exp(\eta_\beta W-\beta G)\ll_\beta1\) for some
\(\eta_\beta>0\). Indeed a small fixed power of \(1+l\),
discounted on the clock exits by \(e^{-G_*}\), has bounded
conditional expectation at entrance by the three estimates.
The observation intervals are disjoint and there are at most
\(G+1\) stages. Dividing by the uniform bound per stage, iterating
conditional expectation and applying Jensen proves the assertion.

Every remaining processed side exit is either repeated, covered
by the repeated-label estimate, or has
\(\log(1+l)\le 4\log(1+T)+O(1)\) by the cap and residual tests.
The latter applies also if the scan skipped part of a first run,
since the exit and residual are unchanged. The number of skipped
vertices is \(O(W+G+1)\), and the unfinished run costs at most
\(\log(1+n)\). Combining the three exponential estimates by
Hölder as in RUN_COST proves (2), including the polynomial loss
for the discarded terminal count.

For the sum over frequencies use FREQUENCIES §§1–3 on the
**original forward** counts, partitioning I here instead of the
first half of the interval. The same Subspace Theorem identification
of a numerator from a cheap subinterval holds. The needed count
increases have the same exponentially small lower-tail exception,
uniformly since \(p\ge\epsilon_0\). Finally the conditional exponential
identity in FREQUENCIES §4 for the good exchange count uses the
original **forward** independent bits with swap probability
\(2p^3(1-p)\), bounded below uniformly. Combine it with (2) by
Cauchy–Schwarz before summation just as there. This proves the
analogue of FREQUENCIES (1) and its odd-progression extension.
The Fourier sum and relative comparison follow by SOURCE §§2–3,
proving (1).
