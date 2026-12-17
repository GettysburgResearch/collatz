# A rotation with few mismatches must have order dividing both clocks

**PROPOSED written result.** Let a primitive cycle of positive integers have
least period N under the shortcut map
\[
       2x_{i+1}=3^{b_i}x_i+b_i,\qquad b_i=x_i\bmod 2 .
\]
Write p for its number of odd departures. For any nonzero rotation h modulo N put
\[
       s(h)=\#\{i\bmod N:b_i\ne b_{i+h}\},\qquad
       m(h)=N/\gcd(h,N).
\]
Then, for every fixed C, on all sufficiently large primitive cycles
\[
       s(h)\le C\log N\quad\Longrightarrow\quad
       m(h)\text{ is bounded in terms of C, and }
       (m(h)=2\text{ or }m(h)\mid p).                           \tag{1}
\]
In particular on cycles with coprime clocks every shift apart from
a possible half period costs more than any fixed multiple of the
logarithm. There is no spread bound on the states.

The new ingredient is a comparison of **three** integers at once.
For two trajectories the scale argument pays for two directions
but gets only one difference per gap. With three trajectories the
cost is three directions and the gain can be two differences per
gap. Chronological order at three and reverse order at two let us
retain this gain even in the presence of arbitrary dependencies
between the differences. The proof uses only the classical rational
Subspace Theorem and the classical finite irrationality measure of
\(\log_2 3\).

For comparison see the December 12 delayed-parity packet,
[Pair basis](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/PAIR_BASIS.md)
and [Effective rotations](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/EFFECTIVE_ROTATIONS.md). The bounded
order conclusion alone is already in that work, with an effective
quantitative bound. The argument here for it is included to isolate
the inputs. We leave open whether a primitive extra cycle exists.

## 1. A block of three paths

Put \(\gamma=\log_2 3\), \(c=\gamma-1\). Fix a positive integer B.
Consider a sequence of three positive integer paths over \(T\to\infty\)
steps, with initial logarithms \(\log_2(x_{u,0}+1)\le H\) for
\(u=1,2,3\). Suppose \(H=O(T)\), and the three departure bits are
not unanimous at at most B dates. Assume that at the start of any
unanimous stretch of length comparable to T, the three states have
no fixed rational affine dependence, in the following precise sense.
No subsequence of such starts admits
\[
              \sum_{u=1}^3 r_u x_{u,t}=0,\qquad \sum_u r_u=0
                                                                    \tag{2}
\]
for a single nonzero rational triple r. Then
\[
                           2T\le 3(H+cT)+o(T).                   \tag{3}
\]

Take a subsequence on which the number of unanimous stretches is
constant and their lengths divided by T have limits. Keep the stretches
with positive limit, indexed in order by i, starting at \(t_i\) and of
length \(l_i\). Together they cover \(T-o(T)\) steps. Put
\[
    P_t=3^{Q_t}2^{-t},\qquad A_{u,t}=3^{B_{u,t}},
\]
where Q counts earlier unanimous odd departures and \(B_{u,t}\)
counts earlier odd departures of path u at nonunanimous dates. The
actual multiplier through t is \(P_t A_{u,t}\). Pass to a subsequence
fixing every \(A_{u,t_i}\). Use the finite list of observations
\[
     Y_{i,uv}=(x_{u,t_i}-x_{v,t_i})/P_{t_i},\qquad u<v .
\]
They are integral away from two and three. Since a common parity
word of length l forces congruence modulo \(2^l\), we have
\[
    v_2(Y_{i,uv})\ge t_i+l_i,\qquad v_3(Y_{i,uv})\ge -Q_{t_i}.
                                                                    \tag{4}
\]

By a diagonal subsequence, decide every fixed rational linear
relation among this finite list as eventually true or eventually
false. Work in its rational span modulo eventual equality.
Let \(e_i\) be the number of new basis elements from stretch i when
taking a basis greedily in chronological order, and \(f_i\) the
corresponding numbers with the order reversed. At three use the
chronological basis, at two the reverse basis, as rational forms on
the chronological coordinates. If \(U_{\le i},U_{\ge i}\) are the
respective spans through i, then
\[
    \sum_{j\le i}e_j+\sum_{j\ge i}f_j-\sum_j e_j
        =\dim(U_{\le i}\cap U_{\ge i})\ge 2                      \tag{5}
\]
by (2). Between stretches the corresponding intersection has
nonnegative dimension. Integrating these piecewise constant
dimensions on the whole block gives
\[
     \sum_i f_i(t_i+l_i)-\sum_i e_i t_i
                                  \ge 2\sum_i l_i .              \tag{6}
\]

For the real place process the chronological basis in order,
including separate entries from a single stretch. The row
\(Y_{i,uv}\) has leading vector
\(v=A_{u,t_i}\mathbf e_u-A_{v,t_i}\mathbf e_v\) on the three
initial values. Retain an independent set J of leading vectors
with their observation times. If v is independent of J use the
observation itself as real form L and insert v in J. Its cost obeys
\[
             \log_2(P_{t_i}|L|)\le V(t_i),\qquad V(t)=H+ct,
\]
since \(x_t+1\le(3/2)^t(x_0+1)\) for every path.

Otherwise express v using J and subtract that combination of the
corresponding observations from the new one, obtaining L. Let r
be the earliest observation time used with nonzero coefficient
from J. Replace that member of J by v. The basis remains independent,
and
\[
                    \log_2(P_{t_i}|L|)\le V(t_i)-V(r)+O_B(1).
\]
Indeed, expanding from time r cancels the leading terms on
\(x_{u,r}/(P_r A_{u,r})\). The affine translation through j steps
has absolute value at most \((3/2)^j\), by comparison with all odd
steps. Also \(P_t/P_s\le(3/2)^{t-s}\) for \(t\ge s\). The coefficients
in the subtraction are bounded since the leading vectors come
from a fixed finite list. The real forms are triangular and invertible.
Their costs telescope to the total V-weight of the final set J,
at most \(3(H+cT)\), plus a bounded error.

Combining these bounds with (4) gives an upper bound on the binary
logarithm of the product of the form values at the three places of
\[
     3(H+cT)+\sum_i e_i t_i-\sum_i f_i(t_i+l_i)+O_B(1).
\]
Multiplying the coordinates by a common power of three makes them
integers without changing this product, and their logarithmic
heights are \(O_B(T)\). If (3) failed by a fixed proportion on a
subsequence, (6) would give a negative fixed power of the height
in the rational Subspace Theorem. Thus a fixed nontrivial rational
relation would recur in the chronological basis, a contradiction.
For bounded integer vectors the same contradiction follows by
repetition. This proves (3).

## 2. From few mismatches to bounded order

We use cycles with \(N\to\infty\) and \(s(h)=O(\log N)\), starting
at their minima S. First \(\log S=O(\log N)\) by the finite
irrationality measure of \(\gamma\), since
\[
       0<N-p\gamma=\sum_{b_i=1}\log_2(1+1/(3x_i))\ll p/S .
\]
We will also use \(N-p\gamma=o(1)\). Here S tends to infinity
because a minimum determines the whole primitive cycle. For
completeness, in \([2^l,2^{l+1})\) the first l bits distinguish the
states by congruence. The words with more than \(3l/5\) ones
number \(O(2^{H_2(3/5)l})\) by the binomial bound with binary
entropy \(H_2\). All others have distinct l-step images below
\(3\cdot3^{3l/5}\) by expanding the recurrence. Thus the reciprocal
sum over each shell decays geometrically.

For a rotation h, the differences
\(\log_2 x_{i+h}-\log_2 x_i\) sum to zero and have total variation
at most \(\gamma s(h)+2(N-p\gamma)\), by the recurrence. Hence the
log heights at any fixed number of multiples of h from the minimum
are \(O(\log N)\). Starting two compared paths at log heights at
most U, their common initial bit stretch has length at most U
when the two states are distinct. The growth bound in §1 then
shows that an interval of length L containing r mismatches has
\[
                   L\ll (U+1)\gamma^r .                          \tag{7}
\]
Indeed each matching run and the next mismatch take at most
\(U+1\) steps and replace \(U+1\) by at most \(\gamma(U+1)\).
Here take U bounding \(\log_2(x+1)\) for both starts.

A shift \(h=o(N)\) would therefore have \(h=N^{o(1)}\).
Otherwise arbitrarily many disjoint intervals of length h from
successive multiples each cost a fixed positive multiple of
\(\log N\), by (7). There is a common bit stretch of length
\(\gg N/\log N\) somewhere in the cycle, so the maximum of
\(\log_2 x_i\) is at least \(N^{9/10}\). For each dyadic n in
\([N^{1/3},N^{2/3}]\) take the first arrival above log height
\(2n\), and start just after the last date below log height n before
it. Take \(T=\lfloor3n/2\rfloor\) steps from there. This is possible
since \(c<2/3\). The intervals are disjoint, and some interval has
boundedly many mismatches. There the word is a concatenation of
boundedly many pieces of period at most h and boundedly many single
bits. Its starting log height is \(n+O(1)\), and its final log
height at least n. This is impossible by the following application
of the rational Subspace Theorem.

On a block of length T that is a concatenation of boundedly many
pieces with periods \(o(T)\), any positive integer realization
without repeated states and with final log height \(\Omega(T)\)
has starting log height at least
\(T-o(T)\). To see it assume this fails by a fixed proportion.
Keep the pieces of positive limiting relative length and treat all
other bits as short bridges, after subsequences fixing the limits.
In each long piece use complete periods, putting residual bits in
the bridges. A period acts by \(x\mapsto a(x-r)+r\), with
\(a=3^q2^{-l}\) for l steps and q ones and with rational fixed point
r of log height \(O(l+1)=o(T)\). After normalizing the final state
by the inverse full multiplier, expansion gives a sum
\[
     \frac{2^T x_T}{3^{q_T}}
        = \sum_j 2^{u_j}3^{-q_{u_j}} c_j .
\]
Here \(q_t\) counts all preceding ones, the cuts \(u_j\) are the
ends of the complete-period pieces together with the initial cut
zero, and consecutive cuts are separated by \(\Omega(T)\). The
contribution of a long piece is its fixed point times the difference
of inverse multipliers at end and start. A bridge is evaluated with
its actual affine constant at a cost \(o(T)\) in log height. Thus
all coefficients have log height \(o(T)\) except the initial one,
which has log height at most \(\log_2(x_0+1)+o(T)\). This first
coefficient is nonzero, being the first inverse bridge multiplier
times the difference of its endpoint from the first periodic fixed
point. Equality would repeat a state. No estimate on that first
2-order is needed.

Use the
nonzero summands as coordinates, with coordinate forms at three
and infinity, replacing the **initial** coordinate at two by the
sum. Clear powers of two and three at net cost one, and other
denominators at log cost \(o(T)\). The product has binary log at
most \(\log_2(x_0+1)-T+o(T)\). The other summands have mutually
separated 2-orders. If a fixed rational relation recurs, it must
therefore involve the initial coordinate. Eliminate it in the total
sum using the relation. The remaining linear combination of later
summands has 2-order at least T. Any term surviving with
\(u_j\le T-\Omega(T)\) is impossible by separated orders. Hence
only a last coefficient at \(T-o(T)\) can remain, so undoing the
normalization gives an endpoint of log height \(o(T)\).
This contradicts the hypothesis. As a fixed relation must recur by
the rational Subspace Theorem, this proves the claim and excludes
\(h=o(N)\).

Finally pass to a limit of \(h/N\). If irrational, an arbitrary
fixed number J of multiples of h have cyclic spacing at least
\(\delta_J N\) with \(\delta_J>0\). By (7) the J disjoint arcs
between them each cost \(\log_\gamma N-O_J(\log\log N)\)
mismatches, impossible for large J. If the limit is rational a/m,
then \(k=|mh-aN|=o(N)\) and \(s(k)\le m s(h)\) by the triangle
inequality. Hence k must vanish eventually, proving bounded order
by subsequence contradiction.

## 3. The two clocks

Suppose (1) fails along a sequence of cycles. By §2 we may fix
\(m=m(h)\ge3\), fix the residue of p modulo m, and suppose
\[
                        d=m/\gcd(m,p)>1.
\]
Write \(D=N/m\). Since D is a bounded multiple of h modulo N,
\(s(D)=O(\log N)\). Compare the m paths starting at
\(0,D,\ldots,(m-1)D\), again numbering from a minimum. Only
\(O_m(\log N)\) departure dates in the first D steps have bits
which are not all equal. The initial log heights are
\(O_m(\log N)\) by §2. Among the disjoint intervals
\([L,32L)\) from powers of 32 between \(N^{1/3}\) and
\(N^{2/3}\), one therefore has boundedly many nonunanimous dates.
On this interval we have
\[
           T=31L,\qquad H\le cL+O_m(\log N).
\]

Take as path 1 one with largest value at date L. If \(d\ge3\),
take the two paths a further D and \(2D\) steps around the cycle.
If \(d=2\), then \(m\ge4\), and we take those a further D and
\(3D\) steps around the cycle. Throughout the block the ratios of
these two paths to path 1 remain bounded. Indeed the relative
multipliers change only at the bounded set of nonunanimous dates,
and the total logarithmic correction on a lap tends to zero.

At any start in §1, the ratio for lag \(jD\) equals
\[
          3^{q-jp/m}(1+o(1)),
\]
where q counts the odd departures on that lag, since
\(N-p\gamma=o(1)\). After taking a subsequence its limit is
either zero or a rational multiple of \(3^{a/d}\) with
\(1\le a<d\). Neither chosen lag gives class zero modulo d.
An affine dependence (2) must have all coefficients nonzero by
distinctness. Dividing by path 1 and taking limits is impossible,
since 1 is independent over the rationals of the span of these
nonconstant powers by Eisenstein at three. Thus (3) applies.
It implies \(2\cdot31\le 3\cdot32c+o(1)\), which is false.
This proves (1).
