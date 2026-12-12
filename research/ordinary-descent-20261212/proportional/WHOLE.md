# Whole smaller-orbit comparison at proportional delay

**Proposed written theorem.** All of the following hold, for some
absolute \(c>0\), uniformly over
\[
   k=\lfloor\log_2 M\rfloor,\quad n=k+s,\quad 0\le s\le ck
\]
with M a sufficiently large integer.

* The two-sided estimates (1)–(2) of
  [AVOIDANCE](../avoidance/AVOIDANCE.md) apply with \(m=n\), including
  the exact first-entrance atom and up to \(\lfloor Q(n)\rfloor\)
  extra complete orbits, where \(Q(n)=M\rho^n(n+1)^{-3/2}\).
* With no extra orbits the [PHASE](../avoidance/PHASE.md) asymptotic
  holds, with the **same** positive continuous nonconstant factor.
  In particular
  \[
    H_n(\mathcal D_M)
       = M^{-1}(n+1)^{-3/2}\rho^n
                 \big(\mathcal P(\alpha n)+o(1)\big).
  \]
  For the exact atom \(P_{n+1}\) replace the phase by
  \(\mathcal P(\alpha n)-\rho\mathcal P(\alpha(n+1))\).

This is an extension of those arguments. We give all replacements
for the shorter-window estimates, including their uses on rare
exceptional sets. We use [SOURCE](SOURCE.md) in place of the old
clock and valuation estimates, and derive the floor upper estimate
here. We use the notation of PHASE, writing
\(\lambda=\log_2 3,\ \alpha=1/\lambda,\ h=H_2(\alpha),\
\rho=2^{h-1},\ z_*=\alpha/(1-\alpha),\ \theta=\log_3 z_*<1\).
The sets being avoided include **all** later images of the smaller
starts. For the history of this question see
[Weaver, paper 176, §5.5](https://rstation.ai/problems/collatz/papers/176).

## 1. The transfer convention

For a word of length N use either of these exchange intervals
in block indices, rounding down:
\[
                  [N/2000,N/1000],\qquad [N/32,N/16].
\]
Call the associated records first and second. All uses of discrepancy
below concern **one record at a time**. Under the critical independent
law P, for any function F of one record, \(0\le F\le B\), the
total P-weight of an interval of lifts of normalized length R,
counting multiplicity over periods, is
\[
             R\,\mathbb E_P F+O(B R N^{-10})                    \tag{1}
\]
whenever \(R\ge2^{-\eta N}\) for a fixed sufficiently small
\(\eta>0\). Indeed apply SOURCE (5) and (4) with power 12,
and count complete periods exactly. This also treats the
fixed input progressions and fixed paddings of SOURCE. For
arbitrary R, including zero, one may add \(O(B2^{-2\eta N})\)
to the error, by decreasing \(\eta\) first. For instance we may
take \(\eta\) less than a tenth of the Fourier cutoff exponent.
We can choose \(\eta\) independently of all fixed shift lengths,
heights and progression moduli. Without loss take \(c<\eta/10\)
small enough that all \(N\le k+ck+O(1)\) occurring with
\(N\ge k-O(1)\) satisfy \(2^N/M\le2^{\eta N/2}\) eventually.
Fixed multiplicative changes to \(M/2^N\) are therefore harmless.

For a fixed bounded terminal displacement \(d_N=r-\alpha N\),
the mass in [BOUNDARY (2)](../avoidance/BOUNDARY.md) is consequently
\[
 \frac{|I|}{3^a} z_*^{-d_N}(N+1)^{3/2} P({\cal W}_N\cap L)
                              +O(N^{-8}),                       \tag{2}
\]
for either record above. Apply (1) with the indicated progression
step and multiply by \(2^{hN}z_*^{-d_N}\) to convert P-weight
to number of words. Integer interval rounding contributes only
\(O(1/M)\) to the normalized main term by the killed kernel.
If the interval is very short use the extra error after (1).
The running lower barrier and terminal count in \({\cal W}_N\)
are fixed by either record. All of BOUNDARY §3 now goes through
with unchanged cylinder limits.

## 2. Floor and tail bounds

Let x be any positive start with \(T^j x>M\) for \(0\le j\le N\).
In a shell \(2^i M<x\le2^{i+1}M,\ i\ge0\), each prefix satisfies
\[
               S_j> -U,\qquad U=\alpha(i+1)+1
\]
since the product of actual corrections is at most
\(\exp(N/(3M))\). In the following estimate the implied constant
is uniform in i. With \(z=z_*\), apply the killed kernel of
[BALLOT (3)](../path/BALLOT.md) at starting height U and ending
height \(v=U+S_N>0\), and sum over v. This gives
\[
   \mathbb E_P[1_{\{\min S_j>-U\}}z^{-S_N}]
                \ll z^U(1+U)(N+1)^{-3/2}
\]
since \(\sum_{v>0}(1+v)z^{-v}\) on any unit lattice is bounded.
Use (1) with \(B=z^U,\ R=2^i M/2^N\) on this same function of the
record, then multiply by \(2^{hN}\). The shell count is at most
\[
                       C Q(N)(1+i)2^{(1+\theta)i}.              \tag{3}
\]
This includes both parities. Weighting by \(x^{-2}\) yields
\(O(Q(N)/M^2)\) for the full floor upper bound. The normalized
tail after i tends to zero uniformly by the summability of
\((1+i)2^{-(1-\theta)i}\). This replaces PHASE (5) and every
use of the floor upper estimate there and in AVOIDANCE, including
at fixed shifts \(N=n+O(1)\).

With U fixed and an extra restriction \(S_N\ge E-1,\ E\ge0\),
replace the right side of the P-estimate by
\(C_U (1+E)z^{-E}(N+1)^{-3/2}\) and take \(B=z^{1-E}\).
In any interval of length \(O(M)\), enclosing it in one of
a fixed multiple of M if necessary, this gives the upper count
\[
                     O_U(Q(N)(1+E)z^{-E}).                     \tag{4}
\]
The bound includes unbounded E. For \(N\le k\), the elementary
complete-period upper bound gives (4) directly. This proves the
required compact terminal tail for PHASE §2. It also replaces
the entire argument for AVOIDANCE (6), with no additive error
to sum as j varies.

## 3. When a competing path uses almost the entire word

For [VETO](../avoidance/VETO.md) §§3–4 and
[LOCAL](../avoidance/LOCAL.md) §2 the following change to the
localization is important. An exceptional probability
\(\exp(-N^{1/12})\), subtracted in full, would be too large
compared with \(M/2^N\). We will cover the exceptions by events
visible to the **second** record.

Write the actual word u of length N with r ones, \(d=r-\alpha N\),
\(|d|\le D,\ \min S_j\ge-U\), with fixed D,U. Call the
competitor f of length l with b ones, \(b\le r\). Use either
the first crossing of VETO (2) or the bounded witnesses of LOCAL
(1) in its middle range. In both cases
\[
       |b-\alpha l|\le B,\qquad \min S_j(f)\ge-B,
\]
with fixed B. Write i for the date of the b-th actual one
from the end. For \(i>N/50\) the first record reveals the
entire needed suffix, including the count b and all its terminal
trits. Thus the original first-record test works without change.

For \(i\le N/50\) put \(a=N-l\). In both applications \(a\ge0\)
as in those notes, and
\[
        a=\lambda Q_i+O_{B,D}(1)\le\lambda N/50+O_{B,D}(1).
\]
Set \(L=\lfloor N/20\rfloor\), so all actual letters before
\(a+L\) lie before the second exchange interval. Omit the
record event that some block boundary has
\(|S_j|>N^{3/5}\), including the terminal leftover endpoint.
Its P-probability is \(O(e^{-c_1 N^{1/5}})\) by Hoeffding and a
union bound, and elsewhere all \(|S_j|\le N^{3/5}+4\).

At aligned times the competing start has the form
\[
 \begin{split}
 Z'&=3^{-q}X_a+B',\qquad X_a=T^a x,\\
 q&=b-(r-Q_a)=S_a+(b-\alpha l)-d,\\
 B'&=3^{-q}V(u_{[a,N)})-V(f),\qquad
 V(w)=\tfrac13\sum_{j<|w|} w_j3^{-S_j(w)} .                      \tag{5}
 \end{split}
\]
Here \(|q|\le O_{B,D}(N^{3/5})\) and
\[
             |B'|\le C_{B,D,U} N.                               \tag{6}
\]
Indeed resetting the actual word multiplies its remaining V sum
by \(3^{S_a}\), and \(S_a-q\) is bounded. The competitor uses
its fixed lower barrier.

The denominator \(3^{\max(q,0)}\) in (5) could be large. But for
given a and q the **fractional part of \(B'\) is fixed by the
actual prefix**. If \(q>0\), then \(q\le Q_a\), so \(X_a\bmod3^q\)
is known from this prefix by the affine equation. Use integrality
of \(Z'\). If \(q\le0\) the offset itself is integral. In either
case there are only \(O_{B,D,U}(N)\) candidates conditional on
that prefix, by (6).

For each a condition on the first a letters. Test every q in the
indicated range with \(q\le Q_a\), and every candidate offset.
The next L driver letters under P are fresh. Require two local
lower barriers \(-C_{B,D,U} N^{3/5}\) and failure of chart
identity by the end of those L steps. This is a test on the
first \(a+L\) actual letters alone. Every nonmerging witness
under consideration passes one such test, since the loss on
resetting the actual walk is bounded by \(U+S_a\). By
[CLUSTERS (7)](../path/CLUSTERS.md) each conditional probability
is \(O(e^{-c_2 L^{1/3}})\). Indeed the logarithm of the denominator,
logarithm of the size and floor loss together are \(O(N^{3/5})\),
which is \(o(L^{2/3})\), and \(|q|\le L\) eventually. Sum the
polynomial number of choices **after** conditioning on the
prefix at each time a and then average. The enlarged exception,
including the omitted block event, is a second-record event of
P-probability \(O(e^{-c_3 N^{1/5}})\).

For witnesses which do merge, retain exactly the checks in VETO
§3 and LOCAL §2. With (6) and the residue test above, enumerate
the candidate charts, compute the first L paired steps, and
append the actual suffix after \(a+L\) on identity. Test the
prescribed counts and crossing or lower barrier. The minimum
of the common suffix and its total are retained on the second
record, since the exchanges lie fully inside it. The residue
test makes the competing start integral, and its positive
endpoint forces it to be positive. Thus no spurious veto or
bounded witness is counted in the recognized events.

## 4. Putting these estimates into the two arguments

For VETO retain its bridge and Z tests, the unconditional
convolution (4) there and the same constants. Intersect the large-i
vetoes and the recognized small-i vetoes with the good Z event.
Under the uniform bridge law each costs at most \(1/8\), since
they are genuine vetoes. Bad Z costs at most \(1/8\). The
enlarged exception of §3 costs \(o(1)\) after division by the
P-probability of the bridge, which is \(\gg N^{-3/2}\).
Subtract each of these four events using (1) separately with
the bridge indicator. Hence for the normalized interval in
AVOIDANCE §1 at least \((1/2)R\) times the bridge cardinality
counts good lifts for large N. The fixed four ones and final
padding there are allowed by SOURCE §2. The constant \(1/2\)
is independent of D and g of that proof. The constants in
(3)–(4) are absolute for the last-exit applications. Consequently
the choice of D and then g, the geometric summation of short
exits, and the two-odd-step shift in AVOIDANCE §§1–3 give the
first assertion of this note.

For LOCAL retain its independent-word bound (3). Each of the
two recognized events is a subevent of the event bounded there.
Apply (2) to each and to the enlarged small-i exception, after
intersection with \({\cal W}_N\). The latter contributes \(o(1)\)
to normalized mass. This restores the \(O(K^{-1/2})\) middle
estimate. LOCAL §§1 and 3 require only (2) and the prefix
visibility in the second record, including when K and the
additional date cutoffs are arbitrarily large **fixed** numbers.
The uniformity over fixed upper cutoffs R in LOCAL is unchanged.
Thus PHASE §§3–5 apply using (2)–(4), proving the second assertion.

In particular the argument still handles a last exit with
arbitrarily long return time. Only the extra horizon at which
the **upper** floor bound is invoked needs to be a fixed shift.
None of these estimates rules out an individual orbit avoiding
the floor forever.
