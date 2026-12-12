# A sharp count of competitors over all meeting dates

**PROPOSED.** Use positive odd states with
\(2^{g_i}x_{i+1}=3x_i+1\), the odd clock of the shortcut map.
We count paths to the same target after the **same number of odd
departures**, allowing any number of ordinary halvings. The following
bound removes the number of odd departures from the estimate entirely.

Take any finite reference list \(g_0,\ldots,g_{N-1}\) of 1's and 2's.
Append 1's for convenience and set
\[
 B_N=1,\qquad B_i=(1+2^{g_i}B_{i+1})/3.
\]
Require \(B_i\le7\) everywhere. This includes every list with no
adjacent 2's, in particular every uninterrupted run of the two
uphill rules in [GRAPH](GRAPH.md) read on odd states. A reference
list has an ordinary odd realization, since one may choose the final
odd target in the required class modulo \(3^N\), sufficiently large,
and invert.

At a date \(1\le q\le N\), consider positive odd paths from z to
\(x_q\) in q odd steps with actual gap list \(h_0,\ldots,h_{q-1}\).
The absolute cost is \(\sum h_i\), and its **excess** d is
\(\sum_{i<q}(h_i-g_i)\). Count only first meetings, that is
\(h_{q-1}\ne g_{q-1}\). Let \(M_d\) count these competitors over
**all** q. The numbers depend only on the reference list since the
target residue modulo \(3^q\) determines legality and a legal inverse
from a positive integer is positive.

## Results

Apart from the reference itself all excesses are strictly positive.
Put
\[
          s_* = 0.86013445\ldots,\qquad
                  2^{3s_*/2}=3(2^{s_*}-1),\quad 0<s_*<1 .
\]
Then uniformly in N and the list,
\[
 \boxed{\quad M_d\le 2^{s_* d+o(d)}.\quad}                        \tag{1}
\]
This exponent is optimal, attained in upper exponential rate on
alternating lists. In particular for every \(s>s_*\) the sum
\(\sum_{d\ge1} M_d 2^{-sd}\) is uniformly bounded, with an
exponential tail. At \(s=1\) this bounds all inverse weights
relative to the reference slope, and the part with excess at
least D is \(O_\epsilon(2^{-(1-s_*-\epsilon)D})\).

For an infinite ordinary reference satisfying the hypotheses at
every length, the odd integers z synchronizing with it have
\[
 \#\{z\le X:\exists q,\ S^q z=S^q x_0\}
        \ll_\epsilon (1+X/x_0)^{s_*+\epsilon},                   \tag{2}
\]
where S here denotes the next-odd map. Such an infinite positive
reference has not been shown to exist. The sharpness proof is about
finite lists of unbounded length. It uses no fixed infinite
positive input.

The upper proof uses the finite comparison in
[InverseMinimum.lean](../coordinates/InverseMinimum.lean) and
the stationary entropy input in [MOVING_PRESSURE](MOVING_PRESSURE.md).
Section 4 gives a separate bound \(M_d\ll 2^{0.97d}\) without any
entropy theorem on the trits. The sharpness proof additionally uses
PR 231's uniform lower bound. All asymptotic arguments here are
written. Earlier estimates for a *random* positive-drift driver and
a likelihood comparison appear in
[PR 231, BRIDGE_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/BRIDGE_TRACE.md).
The point of (1) is a sharp deterministic rate in the cost difference
for an entire specified family, including adversarial references.

## 1. Exponential growth on every interval

For \(i<j\), write \(G_{ij}=\sum_{i\le l<j}g_l\).
Since \(1\le B_i\le7\),
\[
      \frac{2^{g_i}}3=\frac{B_i}{B_{i+1}}
                              \left(1-\frac1{3B_i}\right).
\]
Every neighboring pair of B's includes a value at most five.
Indeed \(B_i>5\) forces \(g_i=2\), then \(B_{i+1}\le5\).
The product of the two parenthetical factors is therefore at most
\((20/21)(14/15)=8/9\). Put \(\gamma=\log_2 3\) and
\(\delta=\gamma-3/2>0\). Pairing disjointly gives
\[
         2^{G_{ij}}3^{-(j-i)}\le 8\,2^{-\delta(j-i)}.            \tag{3}
\]
In particular (1) of MOVING_PRESSURE holds with \(b=3/2,C=3\),
also after reversing any segment.

## 2. A cut at cost at most 32d

For a competitor define
\(d_i=\sum_{i\le l<q}(h_l-g_l)\), and \(z_i=S^iz\). Use the
finite comparison theorem on every suffix through q. The reference
list truncated at q is still admissible, since replacing \(B_q\)
by 1 only decreases the earlier B's. We obtain
\[
       d_0=d,\quad d_q=0,\quad d_i>0\ (i<q),\qquad
       z_i=2^{d_i}x_i+c_i,\quad c_i\ge0,\quad c_q=0 .
\]
Use the **original** values of B in the following definition,
including at q. Put \(a_i=2^{d_i}B_i-c_i\). The two path equations
give exactly
\[
       3c_i=2^{d_i}-1+2^{h_i}c_{i+1},\qquad
       3a_i=1+2^{h_i}a_{i+1},\qquad a_q=B_q.                     \tag{4}
\]

Choose any i minimizing \(d_i+i/32\) over \(0\le i\le q\).
Thus \(i\le32d\), \(d_i\le d\), and for all \(i\le j\le q\)
\[
      \sum_{i\le l<j}h_l=G_{ij}+d_i-d_j\le G_{ij}+(j-i)/32.
\]
By (3) and iteration of (4),
\[
              0<a_i\le 256/3 .                                   \tag{5}
\]
Indeed the normalized products of length k from i are at most
\(8(31/32)^k\) since \(2^{49}32^{32}\le93^{32}\). Thus
the nonterminal terms are bounded by the corresponding initial
segment of a geometric series summing to \(256/3\). The terminal
term is at most \(56(31/32)^{q-i}\), absorbed in the tail.
For **fixed** \(i,d_i\), this puts the integer \(c_i\) in an
interval of bounded length, since \(B_i\) is common to all
competitors, even ones with different meeting dates q.
This is what permits an arbitrarily late first meeting to be
counted at bounded depth.

[MeetingCut.lean](MeetingCut.lean) proves the interval bound
\(2^{2G_{ij}}\le64\cdot 8^{j-i}\) by a quadratic potential in B.
Its theorem `cut` proves (5), the bounds on i and lag, and
strictness before i used below. It assumes the recurrences for
the two offsets, the terminal and reference bounds, and the
nonnegative lags with their one-step balances. The offsets use
one common positive denominator. One may use \(3^N\) by (4).
Connecting these hypotheses to the separate path comparison, and
the subsequent counting arguments, are written steps.

## 3. Using the prefix before the cut

At any fixed \(i,d_i,c_i\), the target \(z_i\) is fixed.
Read the first i actual gaps in reverse. For \(0\le j<i\),
\[
              \sum_{j\le l<i}(h_l-g_l)=d_j-d_i\ge(i-j)/32>0 .
\]
The total excess on this part is \(d-d_i\). By MOVING_PRESSURE
(2), the number of possible initial lists is at most
\[
                   2^{s_*(d-d_i)+o(i)} .
\]
Use one for the empty list. For all \(i\le32d\) the error is
\(o(d)\) uniformly, allowing bounded i as well. Each list and
target give just one starting integer z. A fixed z can have only
one first meeting with the given reference, since the forward
orbits are deterministic. Summing over \(O((1+d)^2)\) choices
and the bounded number from (5) proves (1). The proof covers an
infinite formal reference by taking the supremum over all truncations.
For the ordinary consequence use \(z\ge2^d x_0\).

## 4. An elementary rate

Here only (3), (4) and the finite inverse comparison are needed.
Let \(m=\lfloor 0.96d\rfloor\) and \(l=\lfloor 0.36d\rfloor\).
First count z with at most l odd departures in its first m raw
shortcut steps. By (4), \(0<c_0<7\cdot2^d\), so z is restricted
to an interval of length \(7\cdot2^d\). Each full period of
\(2^m\) contains at most \(2^{m H_2(l/m)}\) such residues for d
large, giving an exponent
\[
                 1-0.96(1-H_2(3/8))<0.957 .
\]

On every other path, the first l odd gaps are complete by raw
date m, since there are at least \(l+1\) odd departures by then.
The first meeting occurs after at least d raw ticks on the actual
path, so \(q>l\). Write \(H_j=\sum_{i<j}h_i\). From (4),
\[
 \frac{a_0}{2^d}
     =\frac13\sum_{j<l}2^{H_j-d}3^{-j}
                  +2^{H_l-d}3^{-l}a_l
     \le \tfrac12 2^{m-d}+56\cdot 2^{-\delta l}.
\]
For the last term use \(a_l\le7\cdot2^{d_l}\),
\(H_l-d+d_l=G_{0l}\) and (3).
Since \(0.36\delta>0.0305\), there are \(O(2^{0.97d})\)
possible integers \(c_0=2^d B_0-a_0\).
This proves the elementary estimate.

## 5. Sharpness

Use alternating 1's and 2's through an even length q, so the
reference cost is \(3q/2\). Put
\(\mu=(1-2^{-s_*})^{-1}>2\). At the common trit unit \(x_q\),
[PR 231, MULTIPLICITY (1) and its exact-cost version](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md)
gives at least
\[
  2^{q(B(\mu)-\gamma)-o(q)},\qquad
  B(\mu)=\mu\log_2\mu-(\mu-1)\log_2(\mu-1),
\]
legal inverse paths with cost \(\lfloor\mu q\rfloor\).
The geometric law \(2^{-s_*(j-3/2)}/3\), \(j\ge1\),
has mean \(\mu\) and entropy
\(B(\mu)=\gamma+s_*(\mu-3/2)\).
Each inverse path is positive and ordinary at the chosen
positive target, and distinct paths give distinct sources.
Shorten each to its first meeting. The removed suffix agrees
with the reference and so preserves excess
\(d=\lfloor\mu q\rfloor-3q/2\).
This gives \(M_d\ge2^{s_*d-o(d)}\) along a sequence tending to
infinity, proving sharpness.
