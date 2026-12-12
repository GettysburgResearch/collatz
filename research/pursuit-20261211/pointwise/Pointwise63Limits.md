# Consequences of omitted fixed bands for an escaping integer

**Superseded by [the sliding argument](Pointwise63Slide.md).**
The later proof rules out unbounded widths of omitted bands on an
escape and gives recurrence for every fixed bit position. The earlier
conditional implications below are retained to record the signed
cycle and entropy analysis.

**PROPOSED written results.** Use the shortcut map, number bits from
the least significant end, and count an occurrence only at an **odd**
state. All observations of a word are from high to low bits. Call a
band *omitted* for a word if there are only finitely many occurrences
wholly in that band on the trajectory. The last occurrence may depend
on the band.

**Consequence for each escape.** For every fixed nonempty word \(W\)
there is a finite \(C\) such that the set of starting positions \(A\)
with infinitely many occurrences in \([A,A+C]\) has upper natural
density one. Here \(C\) may depend on the trajectory and \(W\).
In particular there are arbitrarily large scales \(N\) for which
all but \(o(N)\) of the starting positions below \(N\) work.
This is a statement about which fixed bands recur, not the frequency
of visits. The case of adjacent ones has a stronger explicit result
in [Pointwise63Sparse.md](Pointwise63Sparse.md).

If the omitted bands for \(W\) have unbounded widths, a more restrictive
alternative is necessary. Put \(\gamma=\log_2 3,\theta=1/\gamma\).

* The ordinary odd rate tends to \(\theta\), which is also the
  limiting maximal rate on long subintervals of the orbit. Every
  sufficiently long piece must have at most
  \((\theta+o(1))\) times its length in odd steps, uniformly in
  its starting time.
* The parity tail limit set has no periodic point except the all-even
  point. In the 2-adic representation, every rational point of this
  set reaches zero. Parity words in the limit set with odd rate
  tending to \(\theta\) have subexponential count.
* For one fixed odd denominator \(D\) depending only on \(W\), there
  are infinitely many different **negative** rational cycles with
  denominators dividing \(D\). Whole laps occur repeatedly in the
  physical parity sequence, with unbounded numbers of consecutive
  laps as the cycles vary. If \(M\) and \(m\) are the largest and
  smallest absolute numerators over denominator \(D\), and \(P\)
  is the least period, these cycles can be chosen with
  \[
              \log P=o(\log M),\qquad \log m=o(\log M).
  \]
  For each such cycle with \(M\) large, **every** fixed-width band
  of a certain width between \(\log_2 m+O_W(1)\) and
  \(\log_2 M-O_W(1)\) has infinitely many physical occurrences.
  Thus earlier omitted bands severely restrict the available ranges
  of the cycles.

The proof uses the finite circle test and signed lift of
[Pointwise63Window.md](Pointwise63Window.md), the sparse estimate
(3) in [Pointwise63Sparse.md](Pointwise63Sparse.md), and the
[uniform signed occupation estimate](../arithmetic/OCCUPATION.md).
The last step uses a polynomial lower bound for a linear form in
\(\log 2,\log 3\), with a source below. These results do not exclude
the alternative above and do not show Collatz convergence.

## 1. Regular odd dates and low numerators

Assume throughout that an escape has omitted bands of unbounded width.
Choose bands \([A_i,B_i]\) with both \(A_i\to\infty\) and
\(B_i-A_i\to\infty\), trimming the lower end if needed. For each
fixed band take the physical tail on which there are no occurrences.
We may discard more of this tail when working with any finite list
of conditions.

Fix \(D,c,M_0\) from the finite circle test for \(W\), using
\(M_0>v_3(D)\). One may replace \(D\) by any fixed odd multiple,
choosing the test constants again. Fix a sufficiently large integer
\(R\), with \(L=\lceil\log_2(3+D)\rceil\) and
\(R\ge 4L(M_0+1)\). Call an odd date regular if at least \(M_0+1\)
odd departures occur in its next \(R\) clocks, including that date.
Set
\[
 a_i=A_i+R+M_0+|W|,\qquad b_i=B_i-c,\qquad d_i=b_i-a_i .
\]
At every regular physical date on the indicated tail, after the
height has passed \(2^{B_i+1}\), the fixed-band test in Section 1
of [the absolute-position note](Pointwise63Absolute.md) gives
\[
            D x=2^{b_i} U+r,\qquad U>0,\quad 0<|r|\le 2^{a_i}.
                                                                 \tag{1}
\]
Only the regularity horizon, the affine comparison and the rounding
are used here. The rounding works for these parameters since the test
positions are between \(A_i\) and \(B_i\) and its affine comparison
error is \(O_W(2^{-A_i})\). The remainder is odd.

Any interval of \(s\) departures among nonregular dates contains
at most \(M_0(1+s/R)\) odd dates, by splitting into blocks of at
most \(R\) clocks. Thus on **any subinterval** of a gap from one
regular date to the next, the odd count satisfies
\[
          q\le (M_0+1)+M_0 s/R,\qquad Lq\le L(M_0+1)+s/4 .
                                                                 \tag{2}
\]
In particular the sparse lemma applies with constants independent
of the band. For readability write \(S=\gamma q-s\) on an interval,
and \(h=\log_2|r|\) at a regular date. Equation (3) of that lemma
says that in a change,
\[
                   h'-h>S+d_i-E,                               \tag{3}
\]
where \(E\) depends only on the fixed test parameters. Also a change
has \(s>d_i-E\), since \(h'\le a_i\) and the first inequality
of that lemma gives \(h'>b_i+S-E\).

On every stretch of consecutive regular dates without a change,
the signed map \(S_D\) follows the physical parities, from one
remainder to the next. More precisely \(2^s U'=3^q U\) on a gap
without a change. Hence \(2^s\mid U\), which keeps the high part
divisible by \(2^{b_i}\) at **every** intermediate date.
If a stretch has length \(n\), its initial \(U\) is divisible by
\(2^n\). The signed states on the stretch are nonzero, since a
zero would persist to its regular endpoint, and have magnitude at
most \(2^{a_i+L(M_0+1)}\) by (2) applied to the prefix of each
gap and the signed estimate (7) of the window note.

These regularity and rounding statements apart from positivity of
the high part also make sense on 2-adic integers. Interpret binary
digits by least nonnegative residues. For a finite application of
the test one may choose an ordinary positive representative agreeing
with all required bits of the input and of the finitely many iterates,
using the binary lift. Thus the low congruence in (1) holds also
for an odd-denominator rational input whose orbit avoids the band.

## 2. Rational points in the limit set

Let \(X\) be the set of limits of parity tails at times tending to
infinity, with agreement on each finite initial block as the topology.
It is compact and forward invariant. We also regard \(X\) as a
subset of the 2-adic integers. Indeed the first \(n\) parities are
equivalent to the residue modulo \(2^n\), by the inverse branches
\(z\mapsto2z\) and \(z\mapsto(2z-1)/3\) on the 2-adics. Each
successive inverse composition specifies one residue, and compatible
residues specify a unique point. Every point in \(X\) avoids all
the omitted bands at all its odd dates, because any particular hit
is a finite-bit condition.

First \(X\) contains no periodic point with a nonzero parity bit.
Such a point would be rational by solving the period's affine
equation. Enlarge \(D\) by its odd denominator and enlarge \(R\)
to handle all the odd gaps of that cycle, so that all its odd dates
are regular. Take one omitted band so high and wide that its \(a_i\)
bounds the bit lengths of the finitely many signed numerators over
the enlarged \(D\), and \(b_i-a_i\) exceeds the period plus two.
Also require \(b_i\) greater than \(R\) plus the period. There are
arbitrarily late physical visits to an odd phase modulo \(2^{b_i}\).
At such a visit (1) has the cycle's signed numerator as its unique
small remainder. The next odd date occurs within the period and is
regular, by the parity agreement. The transported cycle numerator and
the new low remainder agree modulo at least \(2^{b_i-\mathrm{period}}\).
Their size forces equality, so there is no change. This repeats
forever, contradicting divisibility of the positive initial high part
by every power of two.

Next a nonperiodic rational trajectory with no repetition has signed
numerators tending to infinity in magnitude. Enlarge \(D\) again
if necessary. At its regular dates the magnitude of the numerator
cannot lie strictly between \(2^{a_i}\) and \(2^{b_i}-2^{a_i}\),
by (1). But any interval with at most an initial regular date,
followed by nonregular dates, increases log magnitude by at most
\(L(M_0+1)\), by (2). Consequently a path starting below the
forbidden range cannot cross a sufficiently wide such range upward.
Indeed take the first date above the range and the last preceding
regular date, or the initial date if there is none. For a large
enough band the original rational starts below and must ultimately
be above, a contradiction. Every rational in \(X\) therefore
eventually reaches zero.

In fact the all-even point belongs to \(X\). If not, the physical
gaps between odd departures would be bounded on a late tail, by
compactness. Enlarge \(R\) so every late odd date is regular.
For a sufficiently wide omitted band, each gap would be shorter
than \(d_i-E\), and hence no changes could occur by (3).
The high-part divisibility again contradicts positivity.

Return now to the original fixed \(D,R\). For all regular dates
in \(X\), the minimum possible \(|r|\) in (1) tends to infinity
as \(i\to\infty\), with an empty minimum interpreted as infinity.
Otherwise pass to a fixed bounded signed remainder \(r\) along
a subsequence of points. Their limit would be \(r/D\), a regular
point of \(X\). It cannot reach zero, since that would force
\(3^q\mid D\) for the total number \(q\) of its odd departures,
whereas the first \(R\) clocks already give more than \(v_3(D)\).
The same lower bounds, truncated if necessary to finite bounds tending
to infinity, hold on sufficiently late physical tails for each fixed
band. This follows by compactness, as regularity and the low residue
are finite-bit conditions.

## 3. Uniform critical upper rate

On every stretch without changes, intermediate signed states also
have magnitude tending uniformly to infinity with \(i\).
Indeed in the rest of their current gap, up to the next regular
endpoint, their magnitude can increase by at most a factor
\(2^{L(M_0+1)}\), by (2). At a nonzero odd signed step the
logarithmic correction is
\(\log_2|1+D/(3r)|\), which tends to zero as the magnitude tends to
infinity. There is no correction on even steps. On a gap without
a change,
\[
                 S\le h'-h+\epsilon_i s,\qquad\epsilon_i\to0.
\]
Equation (3) gives at least as good an upper bound on changes, for
all sufficiently large \(i\). On an interval starting or ending
between regular dates one pays only a constant at the ends by (2).
Thus for every interval of \(n\) departures on the specified late
tail,
\[
                  S\le a_i+O_W(1)+\epsilon_i n.                 \tag{4}
\]
With \(i\) fixed let \(n\to\infty\), then let \(i\to\infty\).
Each finite prefix discarded for a fixed \(i\) is harmless to this
bound on long intervals. This proves the uniform upper rate
\(\theta\). The escape has lower rate at least \(\theta\) on
prefixes by the ordinary log identity and the vanishing per-step
correction. In particular the prefix rate tends to \(\theta\).

## 4. Subexponential count for nearly critical words

For any sequence \(\eta_n\to0\), the number of different length-\(n\)
parity words occurring in \(X\) with \(S\ge-\eta_n n\) is at most
\(2^{o(n)}\). The conclusion is only asserted for this range of
odd counts.

Each such word occurs arbitrarily late on the physical path. Fix
a sufficiently large band and work at a late occurrence. Separate
off the initial interval before the first regular date, the tail
from the last regular date, and every change gap between them.
Call their total length \(l\). With no regular date take the whole
interval. A change gap has length at least \(d_i-E\) and has
\(S\le-s/2\) for large \(i\), by (2). The initial and final
parts satisfy this bound up to an additive constant. By the uniform
upper rate, for every fixed \(\lambda>0\) there is a constant
\(C_\lambda\) such that any remaining interval satisfies
\(S\le\lambda s+C_\lambda\). Summation gives
\[
 -\eta_n n\le -l/2+O_W(1)+\lambda n+
                        C_\lambda(1+l/(d_i-E)).
\]
One can therefore make \(l/n\) arbitrarily small by first choosing
\(\lambda\) small, then \(i\) large, and finally \(n\) large.

To count the words, specify the \(l\) separated positions as a subset
of the \(n\) clocks, with a bounded number of bits per separated
position for its parity, interval type and boundary marks. The first
and last regular dates may also be given in \(O(\log(n+2))\) bits.
Give the initial regular remainder using \(O(a_i+1)\) bits. Between
changes all parities follow deterministically from this signed
numerator. At a change of \(s\) clocks, given its parities and
the preceding remainder, the new remainder is fixed modulo
\(2^{b_i-s}\) if \(s<b_i\), by the affine congruence. There are
at most \(1+2^{a_i+1+s-b_i}\le2^{s+1}\) choices within the allowed
bounds. For \(s\ge b_i\) one may simply give the whole signed
remainder in \(O(s+1)\) bits. This costs \(O(l)\) extra bits
altogether, even for consecutive changes. With \(i\) fixed the
total count for \(l\le\tau n\) is at most
\[
 2^{O(a_i+1)+O(\log(n+2))+O(\tau n)}
                    \sum_{j\le\tau n}\binom nj .
\]
Taking \(\tau\) arbitrarily small proves the claim. In particular
no entropy bound for arbitrary subcritical components was needed.

## 5. Negative cycles forced by the changes

Work on the physical tail for a fixed sufficiently large band.
Regular dates occur infinitely often, since otherwise (2) would
contradict the prefix odd rate. Infinitely many changes occur,
since otherwise the high part at a late regular date would be
divisible by every power of two.

Partition the regular dates into stretches without changes, from
the first regular date or the endpoint of a change up to the
starting date of the next change, allowing a stretch of length
zero. For a stretch with initial and final log remainders \(h,h'\)
let \(e=h'-h-S\). Infinitely many stretches have \(e<-d_i/2\).
Indeed, otherwise combining each stretch with its following change
in (3) makes the homogeneous log increment from a fixed late regular
date to successive change endpoints tend to minus infinity. The
log remainders are bounded by \(a_i\). But the physical orbit is
a simple escape, whose total logarithmic correction stays bounded by
the signed occupation estimate at denominator one. Its homogeneous
log increment must tend to plus infinity.

Use \(C_D\) for the uniform absolute log correction on a simple
signed segment, including a full least lap with distinct departures.
The initial part of a stretch up to a cycle and a final partial lap
cost at most \(2C_D\) in absolute correction. Full laps on a positive
cycle have positive correction. On a negative cycle of period \(P\)
and odd count \(q\), a full lap has negative correction
\(-g\), where
\[
                       0<g=\gamma q-P\le C_D .
\]
Consequently every stretch with \(e<-d_i/2\) contains at least
\(d_i/(2C_D)-2\) consecutive complete laps of a negative signed
cycle. Only finitely many cycles occur for this band by the signed
bound in Section 1. Choose one, denoted by \(\mathcal C_i\), realized
in this manner arbitrarily late.

Let \(m_i,M_i\) be its minimum and maximum absolute numerator over
\(D\), and let \(P_i\) be its period. The cycles escape every
finite list as \(i\to\infty\). Otherwise the increasingly long
repeated laps would give a nonzero periodic point of \(X\).
Thus \(M_i\to\infty\), and also \(m_i\to\infty\) since a
fixed bounded numerator determines at most one cycle. The periods
tend to infinity, since a fixed parity word can define at most one
periodic point. The physical states in these repeated stretches match
the signed rational cycle modulo \(2^{b_i}\), including at dates
between regular dates, by Section 1.

## 6. The range of the forced cycles

A standard two-logarithm bound gives
\(g_i=\gamma q_i-P_i\gg P_i^{-K}\) for some absolute \(K\).
For example, see [Lagarias, proof of the estimate (2.4), p. 11](https://arxiv.org/pdf/math/0512006#page=11),
which gives the lower bound of Simons and de Weger from Rhin for
\(|P_i\log 2-q_i\log 3|\). Here \(1\le q_i\le P_i\).
The exact signed correction also gives
\(g_i\ll_D P_i/m_i\) for large \(i\), by summing
\(-\log_2(1-D/(3|r|))\) over odd departures. Therefore
\[
                           \log m_i=O_D(\log P_i).              \tag{5}
\]
In particular \(n_i=\lceil\log_2(M_i+1)\rceil=O_D(P_i)\),
since a cycle starting at its minimum has magnitude growth bounded
by \(2^{L P_i}\). The repeated laps from Section 5 ensure that
all cyclic words of length \(n_i\), from every phase of
\(\mathcal C_i\), occur in \(X\) for large \(i\). Here at least
\((k_i-1)P_i\) clocks are available from each phase of a stretch
of \(k_i\to\infty\) consecutive laps, and the stretch occurs
arbitrarily late.

The \(P_i\) words of length \(n_i\) from the different phases are
pairwise distinct. Their signed numerators are different negative
integers of absolute value less than \(2^{n_i}\). Equal words would
give equal residues modulo \(2^{n_i}\) after multiplication by the
fixed odd denominator, which is impossible. The average of \(S\)
over these words is \(n_i g_i/P_i>0\). By Section 3, all have
\(S\le\epsilon'_i n_i\) with \(\epsilon'_i\to0\). At least half
must therefore satisfy \(S\ge-\epsilon'_i n_i\). Section 4 gives
\[
             P_i\le2^{o(n_i)},\qquad
             \log m_i= o(\log M_i),                            \tag{6}
\]
using (5) for the second conclusion. One can apply the count along
this sequence even if lengths repeat, by taking the supremum of the
vanishing tolerances at each length.

## 7. Returning from signed cycles to ordinary band occurrences

Choose a fixed integer \(C\) so large that the regular-date test
in Section 1 for a band \([A,A+C]\) gives low remainders with
\[
          a=A+R+M_0+|W|,\qquad b=A+C-c,\qquad
          b-a>L(M_0+1)+3.
\]
For all sufficiently large \(A\) the affine comparison error of
this test is small enough, uniformly in \(A\).
A signed rational cycle over \(D\) whose minimum numerator
magnitude is below \(2^a\) and whose maximum exceeds \(2^b\)
must have an odd input exhibiting \(W\) in the band. Otherwise
the same upward crossing argument as in Section 2 would prohibit
the cycle, starting at its minimum, from reaching its maximum.
This test concerns binary digits of the rational interpreted in
the 2-adics.

For \(\mathcal C_i\) put
\[
             N_i=\min(\lfloor\log_2 M_i\rfloor,b_i)-C-2 .
\]
Then \(N_i=\log_2 M_i+O_W(1)\to\infty\), by the signed magnitude
bound of Section 1. For every sufficiently large \(i\), all
integer positions
\[
           \lceil\log_2 m_i\rceil+1\le A\le N_i
\]
satisfy the preceding crossing conditions and \(A+C<b_i\).
The physical repeated laps agree modulo \(2^{b_i}\) and occur
arbitrarily late. Consequently the word occurs infinitely often
in every one of these bands on the original escape. Equation (6)
makes the number of positions lost at the lower end \(o(N_i)\).

This proves the upper-density conclusion in the case of unbounded
omitted widths. If their widths are bounded, taking \(C\) larger
than the bound already works at every starting position. The
argument does not give a bound for that case independent of the
trajectory.

## Verification boundary

This note is a written argument. It uses the general written
sparse-interval inequality, the signed affine lift, the signed
occupation estimate and the cited two-logarithm estimate. The Lean
files linked by the companion notes check selected arithmetic
steps. The entropy count, the cycle consequences and the asymptotic
conclusion here have not been formalized.
