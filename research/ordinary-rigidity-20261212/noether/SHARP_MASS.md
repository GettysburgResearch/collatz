# A sharp local mass comparison for rare meetings

**Proposed written estimates.** Use the two ordinary inverse roots
a,b, the laws \(Q_a,Q_b\) and the residuals of
[NONRESONANCE](NONRESONANCE.md). Use natural logs. We give matching
constants in two estimates used in [SHIFTS](SHIFTS.md). A low-bit
test with grade width D at the first root gives at least
\((1-o(1))D/\nu\) times interval length in unnormalized local
mass, with arbitrarily small fixed relative loss allowed. At the
second root, a clock confined to an interval of **length** D in
raw centered-count units gives at most the same factor. The
distinction between width and radius matters.

## 1. Parameters and tests

As in [IRRATIONAL](IRRATIONAL.md) take sparse scales
\[
 n=n_i,\quad n_{i+1}\ge R n_i,\qquad
 H=e^n,\quad m=\lfloor\lambda n\rfloor,\quad
 D=\lfloor\kappa\sqrt{n\log i}\rfloor,\quad
 \sqrt\lambda/2\le\kappa\le\sqrt\lambda.
\]
The ratio R and the small fixed \(\lambda<10^{-4}\) satisfy the earlier
bounds. Use \(\nu=\log2-(\log3)/2,\ D_0=2\nu,\ a_0=\nu/\log2\),
and \(n_-=n-C_2\sqrt{n\log i},\ H_-=e^{n_-}\), with \(C_2\)
large as before. Write \(z_*=D^2/m\). At either root write
\(x_B\) for the last odd state through B and \(k(B)\) for its
odd depth. Use the prescribed clock conditions at \(2H\) and
\(H_-\) of IRRATIONAL §1.

For \(0<\epsilon<1/100\), put \(\alpha=d(a){\cal L}(\log L_a)\).
At the first root use the intervals
\[
        I_x=[\log(3^k2^{-t}x)-10/H,\ \log(3^k2^{-t}x)+10/H],
\]
with x an odd unit in \([H,2H)\) visiting a at clocks t,k
satisfying the prescribed conditions. Impose the meeting and
prefix tests of [BRACKET §2](BRACKET.md), and one additional
condition described in §2 below. Write \(F_i\) for their union.
With parameters as there, making \(\eta\) sufficiently small also
in terms of \(\epsilon\), and \((1+\rho)\kappa^2/\lambda<1\),
we have
\[
 \alpha(\limsup F_i)=d(a),\qquad
       \alpha(V)\ \ge\ (1-\epsilon)(D/\nu)|V|-O(n^{-3})             \tag{1}
\]
for **any disjoint union V** of such intervals in a fixed interval
of length less than \(\log2\). Here and below \(|V|\) means length.
We retain also the individual lower bound \(\alpha(I_x)\gg D/H\)
of NONRESONANCE §3. It has no additive error.

At the second root, for fixed \(0<c\le1\), consider the central
condition
\[
                 |k(H_-)-n_-/D_0|\le cD/(2a_0).                    \tag{2}
\]
There are regularity conditions \(G_i\) holding almost surely
eventually, including the prescribed conditions at \(H_-\),
such that for any finite collection of intervals J of lengths
between \(C^{-1}/H\) and \(C/H\), at fixed C,
\[
 d(b)Q_b\left(\log L_b\in\bigcup J,\ G_i,\ (2)\right)
          \le (c+\epsilon)(D/\nu)\sum_J |J|+O(n^{-3}+i^{-3}).        \tag{3}
\]
The constants in the errors can depend on the fixed parameters.
The main estimates are uniform over these choices of intervals.
The tests may be imposed on any further sparse subsequence, always
using the new index i in D.

## 2. Requiring all the interior grades after a short burn

Put \(r=\lfloor m^{3/4}\rfloor\). On the odd Haar input x take
all the integer arms
\[
         3^g x+c',\qquad 0\le g\le D,\quad |c'|\le e^{3D} .
\]
Require that every arm whose effective grade at r lies between the
grades of x and \(3^D x\) there joins x in state and grade by m.
This is the additional test in (1). The probability of all tests
combined, before the restrictions to visiting a and the prescribed
clocks, is still at least \(\exp(-(1+\rho)z_*)\) for large i.

Indeed use BRACKET §2 with a little room in \(\rho\), obtaining
extreme **resonance** by \((1-\delta)m\) for sufficiently small
fixed \(\delta>0\). The prefix restriction there precludes earlier
resonance through r. At r the expected number of surviving labels
is \(O(1+D/\sqrt r)\) by the adjacent-pair estimate of BRACKET §3
with the PR222 packing argument. Restricting Haar x to be odd costs
at most a factor two. The log initial weight is \(O(D)\), and the
packing burn \(O(D)\) is \(o(r)\). At all dates from r through m
the residuals of the labels relative to the common affine center
are bounded by \(m^{12}\) outside \(O(m^{-3})\), by the same
packing weight and Markov argument as there. At the first subsequent
tie of any representative with either extreme, including a tie at r,
the two endpoints therefore differ by at most \(2m^{12}\) on the
retained prefixes. Use the scalar delay estimate cited in
[MEETING](../fiber/MEETING.md) on those stopped prefixes. The
cost of failing to join by m for ties by \((1-\delta)m\) is
\[
     O_\delta((1+D/\sqrt r)\sqrt{\log m/m})+O(m^{-3}).
\]
This accounts also for the extremes. The representatives at r
can be selected before any future steps are seen. By the integer
ordering of their grades all those in the interior must tie one
of the extremes by the extreme resonance. This proves the added
test with only a polynomial failure cost, negligible here. The
other tests and the first and individual assertions of (1) now
follow exactly as in NONRESONANCE §3. For that argument all these
additional requirements are tests on the m low bits.

## 3. A smooth source with exact phase mass

Take a small fixed \(\xi>0\), \(M=H^{1+\xi}\) and
\(B=H^{1+\xi/2}\). We use the same smooth odd-source passage
comparison as NONRESONANCE §1, at B. Take the source U on positive
odd integers u with weights
\[
        (1+O(1/M))\,2\psi(\log(u/M))/u ,
\]
where \(\psi\ge0\) is fixed smooth of integral one, supported
on an interval of length less than one, and
\[
             \sum_{j\in\mathbb Z}\psi(t+j\log2)=1/\log2 .
\]
For instance smooth the uniform law on \([0,\log2]\) by a short
smooth compactly supported probability. The weight is a smooth
profile at a fixed multiple of M. As in [EXACT §1](../fiber/EXACT.md),
if the admissible source profiles have a prescribed plateau, use
the difference of two unnormalized profiles with the added bump
supported inside a free interval of log length one, then normalize.
The ratio of their normalizations to the bump mass stays bounded.

For a **fixed integer grade q**, the event
\[
             \log(3^q2^{-s}U)\in J\quad
                        \text{for some integer }s
\]
has probability \(|J|/\log2+O(1/M)\) for any interval J of
length less than \(\log2\). This is periodization and ordinary
odd-grid quadrature. There are boundedly many relevant s, and
the sum-integral error on each interval is \(O(1/M)\) by bounded
variation. The event does not yet impose any trajectory condition.

We recall two truncation details. For a ray at either fixed root
the error in the log residual on replacing it by its truncation
at \(x_B\) is \(O(n/B)\) outside probability \(O(n^{-5})\).
Indeed apply PR222 shell estimate (2) cited in NONRESONANCE,
at all adjacent shells above B with fixed ratio \(1.001\) of
log heights, taking its u-parameter a small constant times the
lower log height. Except with the stated probability, each block
has length \(O(\log B_j)\) for \(B_j=B^{1.001^j}\). All its
outward vertices exceed \(B_j\), so the reciprocal sum beyond
\(x_B\) is \(O(\log B/B)\). Use the product formula. For U, up
to the first odd landing through B the same log error is \(O(n/B)\)
outside exponentially small probability. The crossing takes
\(O(\xi n)\) odd steps with total exponent \(O(\xi n)\), by the
short geometric tape estimate of NONRESONANCE §2. These two
estimates concern the **log** error, without multiplying by the
landing state.

## 4. Upper bound on the second mass

Require on \(G_i\) the prescribed conditions at \(H_-\), the
truncation estimate at B, and
\[
  |k(B)-k(H_-)-(\log B-n_-)/D_0|\le \epsilon D/20 .
\]
The last holds eventually by the short annulus comparison (6)
of NONRESONANCE, taking \(\xi\) sufficiently small. The odd count
from U to the B-landing differs from \(\log(M/B)/D_0\) by at
most \(\epsilon D/20\) except for \(O(i^{-4})\) probability, by
the same geometric maximal bound and a small enough \(\xi\).
Thus on (2) the finite test at B may be transferred to U by the
smooth comparison with error \(O(n^{-5})\). The test includes
visiting b. The total grade to b on the retained population is
confined to at most \(cD/a_0+\epsilon D/5+O(1)\) integers, and
the source log residual lies in the test intervals enlarged by
\(O(n/B)\) at either end. This uses the actual clocks from the
first landing on both sides of the comparison. Drop the hit
condition and sum the periodized bound of §3 over those integers.
Since \(n/B+1/M=o(1/H)\), this proves (3).

## 5. Uniform clock concentration just before a local interval shrinks

We need one elementary variant of
[WINDOW](../ramanujan/WINDOW.md). Let an arbitrary interval of U
consecutive positive integers have \(\log U=\xi n+O(D)\).
For an integer d with
\[
                 \log U-\nu d\ge c_0 D,\qquad 0\le d=O(n)
\]
and fixed \(c_0>0\), the fraction with
\(|Q_d-d/2|>c' D\) is \(o(1)\) for any fixed \(c'>0\),
uniformly in the location and in d. One may restrict to odd starts
by doubling the bound. The statement uses \(D^2/n\to\infty\),
however slowly.

For a direct justification keep just the grade at d. At an unrestricted
interval of length W split by the first parity. On the odd branch
the image has the trit restriction \(2\bmod3\). At any step with
at least \(R_0=\lfloor\sqrt n\rfloor\) dates **after** the step,
erase this restriction in the remaining grade test by the PR225
comparison, at cost \(O(n^{-4})\), provided
\(\log W\ge c_0D/2\). Namely split the image into consecutive
blocks of length \(2^{2R_0}\) and a final remainder. The comparison
at precision eight on each block occurs within \(R_0\) dates.
The ratio of remainder length to interval length and rounding
errors are exponentially small in \(D\) for large i since
\(R_0=o(D)\). Drop the odd affine translation \(1/2\) at
\(O(1/W)\) cost on the unrestricted image and keep the ideal
width factors \(1/2,3/2\), as in WINDOW. Parity probabilities
differ from halves by \(O(1/W)\). All comparisons are for the
whole remaining grade test with the count accumulated so far.

Iterate until \(R_0\) dates remain, or stop early when
\(\log W<c_0D/2\), using the real interval widths. In the
comparison process the log width at date t is
\(\log U-\nu t+(Q_t-t/2)\log3\) with fresh fair bits.
The early stop has probability \(O(\exp(-c D^2/n))=o(1)\)
by the maximal binomial inequality. The same bound controls the
terminal deviation after allowing \(R_0=o(D)\) arbitrary final
letters. The sum of the comparison errors is \(o(1)\). This
also proves the assertion if fewer than \(R_0\) dates were
initially available. This localized calculation avoids paying for
a large number of candidate grades on the exceptional sources.

## 6. Lower mass for a disjoint collection

Take the same smooth source as §3 for the first root. Let
\(0<\omega<\epsilon/100\), and shrink each \(I_x\) about its
center by the factor \(1-\omega\), obtaining \(I'_x\).
For each x and each integer q such that
\[
       2\omega D\le g_*=
          \frac{\xi n-(q-k)D_0}{2\log2}\le(1-2\omega)D ,
\]
take the source intervals with
\[
                       \log(3^q2^{-s}u)\in I'_x.                   \tag{4}
\]
There are \((1-4\omega)D/a_0+O(1)\) choices of q for x.
Use the whole bounded support interval of the profile when defining
the real intervals. Put \(d=s-t\). Then
\[
 \begin{split}
      d\log2&=\xi n+(q-k)\log3+O(1),\\
        d/2+k-q&=g_*+O(1),\qquad
          \xi n-\nu d=g_*\log3+O(1).                               \tag{5}
 \end{split}
\]
The first identity uses \(x\in[H,2H)\) and \(u\asymp M\).
In particular \(d>0\) and \(d=O(\xi n)\) for large i.

The total weight in (4) at fixed x,q is
\(|I'_x|/\log2+O(1/M)\). Ignore any clipped interval shorter than
\(\exp(\xi n-\omega D)\), costing \(O(e^{-\omega D}/H)\).
Each other interval has length \(O(M/H)\). By (5) it meets the
margin in §5 with \(c_0=\omega\) for all large i. Thus outside
weight \(o(1/H)\) at each x,q, uniformly, one has
\[
                          |Q_d(u)-d/2|\le\omega D/4 .              \tag{6}
\]
Here we used the \(O(1/M)\) pointwise weight bound.

There are two more restrictions, for which we can instead discard
sources globally. Require for all the possible integer dates d in
\(0\le d\le C\xi n\),
\[
      E_d(u)\le e^D,\qquad
           |Q_{d+r}(u)-Q_d(u)-r/2|\le\omega D/4 .
\]
Here \(E_d=T^du-3^{Q_d(u)}2^{-d}u\) and \(r=\lfloor m^{3/4}\rfloor\).
Choose \(\xi\) small so this uses fewer than \(n/2\) bits.
On the unconditioned smooth source, the failure probability is
\(O(n^{-10})\) by the fair parity tape up to a negligible period
error, the bounded square-root moment of \(E_d\), and the binomial
bound \(O(\exp(-c_\omega D^2/r))\) for each date. In the entire
sum over x,q,s a given source is counted at most \(O(D)\) times
before restrictions. Indeed q ranges over \(O(D)\) integers by
the prescribed k window. For each q there is at most one s and
one x by disjointness in an interval of length less than \(\log2\).
Thus the global exclusions cost \(O(n^{-5})\) in that sum.

On every retained entry of the sum, (4) gives
\[
              T^d u=3^g x+c',\qquad g=Q_d(u)+k-q,\quad
                    |c'|\ll 3^g+e^D\le e^{3D}/2 ,
\]
for large i, since the log aperture has size \(O(1/H)\).
By (5)–(6), g is in \([0,D]\). At r dates of this arm its
effective grade is within \(\omega D\) of \(r/2+g_*\). It lies
between the two extremes of §2, since the BRACKET prefix condition
holds with \(\eta<\omega/2\). Consequently the actual source
reaches a at clocks \(s,q\). The arm joins x by m with equal
effective grade, and both the source through \(d+m\) and x through
m are above a by the halving bound. Nonperiodicity and disjointness
of the intervals now make **all retained source sets disjoint**.

Use the B-landing to transfer this lower bound. On the source,
truncating there moves the log residual by \(O(n/B)\) except for
the exponentially small crossing failure. The event of visiting a
with that truncated value in the slightly enlarged union of
\(I'_x\)'s is a test of the landing and its forward continuation.
After the smooth-source comparison apply the ray truncation bound
of §3, at cost \(O(n^{-5})\). The two enlargements fit inside
the original \(I_x\)'s. Summing the preceding weights gives
\[
    \alpha(V)\ge
        (1-4\omega-o(1))(1-\omega)(D/\nu)|V|-O(n^{-5}),
\]
which proves (1) with room to spare. These estimates use the
cited written analytic inputs; they are not formal certificates.
