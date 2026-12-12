# Only bounded temporal shifts and their halves can have zero relative entropy

**Proposed written theorem.** Consider primitive positive odd cycles
\[
 2^{a_i}x_{i+1}=3x_i+1,\qquad
 s=\min x_i,\qquad x_i<4s ,
\]
with p distinct odd states, \(p\to\infty\). Use \(c_i=2\) for
\(x_i<2s\), 1 otherwise. Take an arbitrary lag \(l\bmod p\), possibly
different on every cycle. With a uniform random date I, suppose the
joint laws
\[
                  (c_{I+t},c_{I+l+t})_{t\in\mathbb Z}
\]
have a limit on all fixed finite windows. Write \(h_0\) for the
entropy rate of the first tape in the limit and \(h_{01}\) for
the joint entropy rate. Then
\[
            \boxed{\quad h_{01}=h_0\quad\Longrightarrow\quad
                 \min_{j\in\mathbb Z}|2l-jp|=O(1).\quad}           \tag{1}
\]
The same assertion holds with the native valuations \(a_i\) in
place of \(c_i\). In particular at any sequence of lags with
\(2l\bmod p\) escaping every bounded neighborhood of zero,
**every** limiting joint law gains strictly positive entropy per
date from the second tape. The gain can depend on the law.
Equation (1) concerns the limit on fixed windows. We do not
claim the same conclusion for just one moving word length.

This uses [RankPacking](RankPacking.md), including the bound
\(s\le p^{3+o(1)}\) obtained there from
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
The preprint reports a formal proof of the irrationality-exponent
bound. We have not replayed that external formalization.

The extra argument is about **growth of entropy into the past**.
The short algebraic approximants in RankPacking make matching
future words at a row of spatial positions impose a linear
recurrence on the integer differences. Their 3-adic leading
digits read earlier tags. If the spatial angle is irrational,
a leading discrepancy would hit a forbidden residue. At a
rational limiting angle one instead predicts signed differences
of tags. Two distinct 3-adic rates can occur in a quadratic
recurrence. There a larger set of positions predicts a fixed
central set. After learning the central tags, all but a bounded
edge of the larger set is recovered at no further cost.

## 1. Calendar and entropy conventions

Write \(\gamma=\log_2 3,\ e=\sum_i a_i-p,\ \delta_p=e/p\),
and \(\delta=\gamma-1\). Use binary logs in entropies.
By [RankPacking §§1–2](RankPacking.md), with \(r_i\) the increasing
rank of \(c_ix_i=Y_{r_i}\in[2s,4s)\),
\[
 \begin{gathered}
 r_{i+1}=r_i+e\bmod p,\qquad \gcd(e,p)=1,\qquad
 b_i=1+\lfloor(r_i+e)/p\rfloor,\qquad
 2^{b_i}Y_{r_{i+1}}=3Y_{r_i}+c_i,\\
             a_i=b_i+c_{i+1}-c_i,\qquad
 \delta_p=\delta+O(1/s),\qquad p^2\ll s\le p^{3+o(1)}.             \tag{2}
 \end{gathered}
\]
The rank array is strictly increasing with strictly increasing
first differences. Extend \(Y_{r+p}=2Y_r,\ C_{r+p}=2C_r\), where
\(C_{r_i}=c_i\), allowing dyadic rationals at negative ranks.
Then \(Y_{r+p+e}=3Y_r+C_r\), and for \(0\le r<p\)
\[
                 Y_r=2s\,2^{r/p}+O(p).                             \tag{3}
\]
The winding word b on any n consecutive dates has at most \(n+1\)
possibilities by cutting the rank phase at its thresholds.
There are no adjacent ones and no three consecutive twos for
large p. On a pair \(1,2\) of b's the tag pair belongs to
\(11,12,22\). The numbers of paired letters and remaining singles
per date tend to \(2-\gamma\) and \(2\gamma-3\), respectively.
Thus
\[
                     h_0\le (2-\gamma)\gamma+2\gamma-3<0.829.       \tag{4}
\]
Given the winding and one endpoint tag, the n tags can be read
from n native valuations or conversely, paying at most one
additional tag. Thus the marginal and joint rates are unchanged
on passing between the tapes along a common convergent subsequence.

Assume \(h_{01}=h_0\) and, for contradiction, pass to a sequence
with \(\min_j|2l-jp|\to\infty\). Use additional subsequences
throughout so that all the finitely or countably many fixed
window laws used below converge. We will replace l by
\[
                    k=Dl-u\pmod p,\qquad
                       D\ne0,\quad u\in\mathbb Z                  \tag{5}
\]
for fixed integers D,u. Every finite list of tapes at shifts
\(j k\), for fixed integers j, has joint rate \(h_0\).
Indeed, for each word length the conditional entropy between
two shifted words of that length is symmetric in the shift and
subadditive in it, by stationarity and the chain rule. A fixed
temporal translate costs only \(O(1)\) symbols. The hypothesis
makes every such conditional entropy divided by the word length
tend to zero in the limiting laws. Apply the chain rule once more.

For a finite alphabet stationary sequence P write \(P[a,b)\)
for its symbols at integer times in that interval. If its limiting
fixed-window rate is h, then for any \(n\to\infty\) the actual
cycles have
\[
                  \limsup H(P[0,n))/n\le h .                     \tag{6}
\]
Here P can depend on the cycle, with a common finite alphabet.
Tile by words of any fixed length and then let that length grow.
The same argument applies to conditional entropies of aligned
pairs of words. In particular the quantity \(d(l)\) of RankPacking
tends to zero on this sequence.

## 2. An approximant and its temporal translates

Put \(h_l=le\bmod p\) in \([0,p)\). By RankPacking B there are
positive real algebraic numbers \(\alpha_l\) of degree at most
two and height \(p^{o(1)}\) with
\[
       |\alpha_l-2^{h_l/p}|\le
         \begin{cases}p^{-0.85+o(1)}&\text{in degree one},\\
                       p^{-1.70+o(1)}&\text{in degree two}.
         \end{cases}                                               \tag{7}
\]
Use the maximum absolute coefficient of the primitive minimal
polynomial as height. We can take the degree constant.
For (5) let \(H=D h_l-u e-wp\) be any representative of the
rank displacement of size \(O(p)\), with w bounded. Put
\[
           \lambda=2^{H/p},\qquad
           \alpha=\alpha_l^D(3/2)^{-u}2^{-w}.
\]
This gives (7) also for \((\alpha,\lambda)\), with the exponent
according to the new degree, by (2). Heights remain \(p^{o(1)}\)
by elementary rational or quadratic arithmetic. For example
one can use the sum and product of the two conjugates and the
power recurrence for their sums of powers.

No fixed nonzero multiple of l can be a bounded temporal shift
on a subsequence. Indeed if \(Dl=u\bmod p\), put
\(D h_l-u e=wp\) and pass to fixed w. Then (7) implies
\[
                     \alpha_l^D=(3/2)^u 2^w+O(p^{-0.85+o(1)}).
\]
The equality must be exact. A different algebraic number of
degree at most two and height \(p^{o(1)}\) is at distance at
least \(p^{-o(1)}\) from this fixed nonzero rational, by evaluating
its primitive polynomial. If \(\alpha_l\) is quadratic, its
conjugate is real and has the same D-th power, so equals
\(-\alpha_l\). Hence \(\alpha_l^2\) is rational in both cases.
Taking the 2- and 3-adic valuations of its D-th power gives
\(D\mid2u,\ D\mid2w\). Now \(2h_l=(2u/D)e+(2w/D)p\);
coprimality in (2) contradicts the assumption on \(2l\).
In particular every fixed nonzero multiple of each k in (5)
is nonzero modulo p eventually.

## 3. Future words impose a linear recurrence

Choose a k as in (5), with H, \(\alpha,\lambda\) as above. Pass
to a fixed degree. For a packet of m columns \(0\le j<m\),
at date t from launch I observe
\[
         P_t=\left(b_{I+t},
            \left(c_{I+t+j k},
                \left\lfloor (r_{I+t}+jH)/p\right\rfloor
                                      \right)_{0\le j<m}\right).
\]
For fixed m these observables have rate \(h_0\). The additional
calendar data on L dates have \(O(m(L+1))\) possible words,
by the cuts of the initial phase on the circle. This count
is uniform in m, since each floor applied to the moving phase
has at most one extra cut besides the wrap.

Use \(N=\lceil\log_3 p\rceil\) and
\[
 \begin{array}{c|c|c}
     \deg\alpha& \rho& F(T)\\ \hline
        1&11/10 &(T-\alpha)^3\\
        2&3/2 & T^2-BT+A
 \end{array}
\]
where the quadratic is the monic minimal polynomial. Put
\(n=\lceil\rho N\rceil\). Suppose two launches i and \(i'\)
have identical \(P[0,n)\). Form their differences
\[
                 D_j=Y_{r_i+jH}-Y_{r_{i'}+jH}.
\]
Use E for unit shift in j. We claim
\[
                            F(E)D=0                               \tag{8}
\]
on all available groups of columns, for sufficiently large p
depending on m. Indeed, in each column the unwrapped recurrence
has the base windings \(b_{i+t}\) and the tag multiplied by
\(2^{\lfloor(r_{i+t}+jH)/p\rfloor}\). Thus
\(3^n D_j=2^{\sum b_{i+t}}D_j(n)\), where \(D_j(n)\) denotes
the same difference at time n. The exponent sum is over
\(0\le t<n\). Up to a fixed power of two depending only on m
and the bound on \(|H|/p\), these are integers. In particular
each \(D_j\), after the fixed clearing, is divisible by
\(Q=2^{\sum b_{i+t}}\asymp3^n\). But (3) gives
\(D_j=D_0\lambda^j+O_m(p)\). After multiplying (8) by the fixed
clearing and by the coefficient denominators \(p^{o(1)}\), the
left side is a multiple of Q of magnitude at most
\[
        p^{o(1)}(p+s|F(\lambda)|)
        \le\begin{cases}
              p^{1+o(1)} &\text{in degree one},\\
              p^{1.30+o(1)} &\text{in degree two}.
            \end{cases}
\]
Use (7) and the height bound for B in degree two. This proves (8).

There is positive entropy to be learned on extending this
packet into the past. For fixed \(L,m\ge1\) set
\[
             G_{m,L}=H(P[-L,0)\mid P[0,n)).
\]
Let \(J=\max(n+1,\lceil\log_3(32s)\rceil+4)\), so
\(J\le (3+o(1))N\). The single base column with windings on
J dates identifies its starting rank, by divisibility by
\(2^{\sum b}\ge3^J/2\). Hence \(H(P[0,J))=\log_2 p\).
By stationarity the information per symbol on adjoining L
symbols before the given n is at least the average on adjoining
\(J-n\) more symbols after it. Indeed the entropy increments
of consecutive blocks are nonincreasing, and \(J-n\to\infty\)
by \(p^2\ll s\). Equations (4) and (6) give
\[
 \liminf G_{m,L}/L\ \ge\
    \frac{\gamma-0.829\rho}{3-\rho}
    >\begin{cases}
          0.35 &\text{in degree one},\\
          0.22 &\text{in degree two}.
       \end{cases}                                                 \tag{9}
\]
We may choose a different m for each L, always taking the
cycle limit first.

## 4. Significant entropy in three signed differences

Let \(q=11232\), a common multiple of the orders of
\(\operatorname{GL}_d(\mathbb F_3)\) for \(1\le d\le3\).
In this section assume \(H/p\to0\). We will predict a fixed
central group of signed differences
\[
        M(t)=\left(c_{I+t+(j+q)k}-c_{I+t+j k}\right)_{0\le j\le2}.
\]
Let \(h_M\) be its temporal entropy rate in the limiting law.
We claim
\[
          h_M\ge
              \begin{cases}\gamma/3&\text{in degree one},\\
                             \gamma/2&\text{in degree two}.
               \end{cases}                                        \tag{10}
\]
The starting column 0 can be changed to any fixed index by
stationarity. With \(Z_r=Y_{r+qH}-Y_r\), replace the three
coordinates of M by
\[
              C_{r_{I+t}+(j+q)H}-C_{r_{I+t}+jH}.
\]
Their fixed-window limiting laws are unchanged, since the
proportion of ranks crossing the seam is \(o(1)\).
Also \(Z_r\) is strictly monotone in r by (2) and convexity,
since \(qH\ne0\) eventually. The unwrapped first coordinate
and b on J dates identify \(Z_{r_I}\) by the same divisibility
as in §3. If necessary increase J by a fixed constant to clear
a factor 2 for a negative shift. Thus (6) yields the first
bound.

In degree two suppose \(h_M<\gamma/2\). By (6) we can choose
\(0<\epsilon<1/4\) so that the unwrapped differences and b
on \(n'=\lceil(2+\epsilon)N\rceil\) dates have entropy below
\(\log_2 p\). Take two distinct launches with identical words.
Then, with \(Q'=2^{\sum b}\asymp3^{n'}\), the numbers
\[
             u_j=2(Z_{r_i+jH}-Z_{r_{i'}+jH})/Q',
                       \qquad j=0,1,2 ,
\]
are integers by divisibility. Here 2 suffices since all the
fixed shifts are \(o(p)\). We have \(u_0\ne0\), and by (3)
\[
         |u_j|\le p^{1-\epsilon+o(1)},\qquad
           u_j=u_0\lambda^j+O(p^{-1-\epsilon}).
\]
Consequently \(u_0u_2=u_1^2\) by integrality. The rational
\(u_1/u_0\) has reduced denominator at most \(\sqrt{|u_0|}\),
since its square times \(u_0\) is integral. It is within
\(p^{-1-\epsilon+o(1)}\) of the quadratic irrational \(\alpha\)
by (7). But evaluation of the primitive quadratic at this
bounded rational gives separation at least
\(p^{-1+\epsilon-o(1)}\), a contradiction. This proves (10).


## 5. Two tests on preceding trits

Here and below \(v\) is the 3-adic valuation normalized by
\(v(3)=1\), with \(v(0)=+\infty\). Dyadic rationals are
3-adic integers. We will also use the tests for sequences
represented in \(\mathbb Z_3\) to a finite precision.
For the matched launches of §3 we now require the b's and
the floor data in P also to agree over a specified preceding
interval. These data cost \(O(\log(m(L+1)))\) bits over
\(L+O(1)\) dates.

**Reading the first discrepancy.** In a column j define
\[
   f_j(t)=c_{i+t+j k}-c_{i'+t+j k},\qquad
   g_j(t)=\lfloor r_{i+t}/p+jH/p\rfloor.
\]
For the unwrapped differences at each time the recurrence is
\[
          2^{b_{i+t}} D_j(t+1)=3D_j(t)+2^{g_j(t)}f_j(t).
                                                                    \tag{11}
\]
Since \(f_j\in\{-1,0,1\}\), the last h signed digits of
the column are determined by \(D_j\bmod3^h\) and the stated
calendar data. In particular if \(v(D_j)\ge h\) they all
vanish. For \(a=v(D_j)\) finite, the folded difference at
time \(-a\) equals
\[
          W_j=2^{\,a-\lfloor z-a\delta_p+jH/p\rfloor}
                     D_j/3^a,\qquad z=r_i/p .                     \tag{12}
\]
Indeed the a newest differences vanish, the base sum of the a
windings is \(a-\lfloor z-a\delta_p\rfloor\), and we divide the
unwrapped result by \(2^{g_j(-a)}\). If the folded phase
\(\{z-a\delta_p+jH/p\}\) belongs to \([2\delta_p-1,\delta_p)\),
the two preceding windings in this column are \(1,2\).
They agree for the two launches by the matched floor and base
winding data. The permitted pair of tags then gives
\[
                   8W_j\bmod9\ \in\ \{0,\pm2,\pm3,\pm5\},         \tag{13}
\]
as in [PolynomialPackets §1](PolynomialPackets.md).
The residues \(1,-1\) are absent.

**Irrational angle test.** Suppose \(H/p\to\beta\) and fix
an integer r with \(\beta-r\delta\) irrational. There is a
fixed K such that there cannot be a list of columns
\(j=j_0+6q u,\ 0\le u<K\), with
\[
  a_j=v(D_j)=a_0+r(j-j_0)\ge0,\qquad
                  D_j/3^{a_j}=\text{a common unit}\pmod9,          \tag{14}
\]
provided the preceding calendar data are available through
\(-\max_j a_j-2\). In fact
\(z-a_j\delta_p+jH/p\), reduced modulo 6, visits every
prescribed interval of a sufficiently small fixed positive
length on the circle of circumference 6. Here we need only
the six integer translates of a fixed closed subinterval of
\((2\delta-1,\delta)\) of positive length. This follows
uniformly in the starting point by density of the limiting
irrational rotation, compactness and convergence of the step.
The \(a_j\) are constant modulo 6. As 2 generates the units
modulo 9, one of those six choices makes \(8W_j=1\bmod9\)
in (12) while (13) applies. This proves the test.

**Unit recurrence test.** Suppose \(D_j\) on a contiguous
interval of columns agrees modulo \(3^{L+4}\) with a sequence
\(z_j\) of 3-adic integers satisfying a monic recurrence of
order \(d\le3\) with coefficients in \(\mathbb Z_3\) and unit
constant term. We may continue that recurrence indefinitely
in both directions. Suppose the preceding data are available
on \(L+4\) dates.

* If \(\beta\) is irrational, then \(v(D_j)\ge L\) throughout
  the interval provided its length is at least a fixed
  constant depending on the angle. Otherwise take the smallest
  valuation a, which occurs in the first d entries by the
  recurrence. Divide the sequence by \(3^a\). The companion
  matrix to power q is the identity modulo 3, by the order
  of the general linear group. Its \(3q\)-th power is then
  the identity modulo 9 by cubing. Thus the indicated first
  unit repeats modulo 9 at step \(6q\) long enough for (14)
  with \(r=0\), a contradiction.
* Suppose \(H/p\to0\), and require that the shifted ranks
  \(r_{i+t}+jH,\ r_{i'+t}+jH\) remain fundamental on all
  the indicated columns and all \(L+4\) preceding dates,
  including the endpoint at time zero. For fixed m,L this
  omits \(o(p)\) launches. If the interval has length
  at least \(3+64q\), then
  \[
                          D_{j+q}=D_j\bmod3^L                     \tag{15}
  \]
  for all such pairs in the interval.

For the second assertion translate the interval to start at
zero. Let A be the recurrence matrix, so \(A^q\equiv1\bmod3\).
If (15) fails, take \(a<L\) the minimum valuation of
\(z_{j+q}-z_j\), attained at \(0\le j_0<d\). The vector of
d consecutive such differences divided by \(3^a\) is integral
everywhere by the recurrence. Replacing q by \(3q\) and
dividing the differences by one more 3 multiplies this
vector by
\[
        (1+A^q+(A^q)^2)/3\equiv1\pmod3
\]
with integral entries, as is seen by writing \(A^q=1+3B\).
Iterating gives
\[
  \frac{z_{j+3^h q}-z_j}{3^{a+h}}
     \equiv\frac{z_{j+q}-z_j}{3^a}\pmod3
                              \qquad(h\ge0).
\]
The right side is constant and nonzero at \(j\equiv j_0\bmod q\).
Choose \(0\le h\le2\) so that the two windings ending
at \(-(a+h)\) are \(1,2\). Such a pair exists in the four
departures ending at \(-a\) by the winding restrictions.
Put \(b=a+h\). Among the eight indices
\[
                         j_0+u3^h q,\qquad 0\le u<8 ,
\]
the values of \(D_j\) agree modulo \(3^b\) and are distinct
modulo \(3^{b+2}\). For differences of indices with
\(3\nmid u-u'\) use the displayed congruence, and for the
remaining differences use it with \(h+1\). The length and
precision hypotheses cover these indices and powers.

This is impossible. The eight columns have common winding data
and no wrap. Reading the b newest signed digits using (11),
these digits agree in all eight columns. At \(-b\) the
differences are therefore distinct modulo nine, since the
subtractions are common and multiplication by powers of two
preserves distinctness. But the numerator at the preceding
pair of windings must satisfy (13), with only seven choices.
This proves (15), by the same finite obstruction as in
PolynomialPackets.

## 6. Two ways to contradict the entropy increment

We describe the consequences needed from the trit tests.
In each use, every fixed large L admits a packet length m
with \(m=O(L+1)\), and at most \(L+C\) preceding calendar dates
are used, for a fixed C. First condition on the future packet
of length n, then on the extra calendar data and a good-launch
indicator when used. The extra entropy cost is \(O(\log(L+1))\).
Any exceptional fraction tending to zero for fixed m,L has
vanishing effect in that limit.

1. Suppose the matched launches always have \(v(D_j)\ge L\)
   on all except a bounded number of boundary columns. Then
   the preceding L tags of all those columns are determined
   by (11). Each remaining column can be read from a neighboring
   recovered one for conditional entropy \(o(L)\) in the limiting
   laws, by §1. This last bound is the unconditional two-tape
   conditional entropy, which bounds the cost from above by
   the chain rule. The unsupplied columns are bounded in number
   and distance from the supplied ones. This contradicts (9)
   by letting L tend to infinity.
2. Suppose \(H/p\to0\) and for a fixed number of consecutive
   central columns, including \(j_*,\ldots,j_*+q+2\), we can
   predict the preceding L signed M symbols based at \(j_*\).
   The index \(j_*\) may depend on L. It suffices to prove (15)
   on these columns, with no wrap. Indeed (11) then gives
   identical signed digit lists in columns j and \(j+q\)
   of the **difference between the two launches**. This means
   the launches have the same M. Supply the preceding L tags
   of the central columns as extra information. Their entropy
   cost conditioned on the packet and calendars is at most
   \[
          H(\text{central tag block})-H(M[-L,0)) + o_p(1).         \tag{16}
   \]
   Here M is taken at the appropriate origin. It is a function
   both of the central block and, except on the omitted launches,
   of the previous information. The error tends to zero for
   fixed L by the finite alphabet on that block. The difference
   in (16) is unchanged by translating the whole central block
   by any number of columns, by stationarity.

   If these supplied tags force \(v(D_j)\ge L\) everywhere
   except at a bounded edge when comparing any two remaining
   launches, the rest again costs \(o(L)\) after the cycle
   limit. Thus
   \[
         \limsup_{L\to\infty}\limsup_{p\to\infty}G_{m,L}/L
                              \le h_0-h_M.
   \]
   By (4) and (10) this is at most \(0.829-\gamma/3<0.31\)
   in degree one or \(0.829-\gamma/2<0.04\) in degree two.
   Both are strictly below (9).

All costs for unsupplied boundary columns remain valid if
their indices vary with L, since they are bounded translates
of supplied columns and only the differences of the indices
enter the two-tape conditional entropies.

## 7. The 3-adic cases

We now choose the temporal translate (5) and apply §6.
Pass to subsequences so that the real displacement divided
by p has a limit, and each integer or half-integer valuation
used in the choice is fixed or tends to one of the two
infinities. On replacing l by (5), 3-adic root valuations
transform by
\[
                             r\longmapsto Dr-u,                    \tag{17}
\]
since the extra power of two is a unit. At the same time the
limiting rank angle transforms by
\(\beta\mapsto D\beta-u\delta\) modulo one. When the
limiting angle is rational we can make it zero by a fixed
positive power, taking a signed representative H with
\(H/p\to0\). When a transformed quadratic becomes rational
we use the degree-one case on that translate. The conclusions
of §§1–4 still apply, including that every fixed nonzero
multiple of the new lag is nonzero.

**Rational root.** Start at k equal to l. If \(v(\alpha)\)
tends to positive infinity, (8) for \((T-\alpha)^3\) directly
gives \(v(D_j)\ge L\) for all \(j\ge3\) in a fixed packet
when p is sufficiently large, since all preceding entries
are 3-adic integers. At negative infinity use the reversed
recurrence with reciprocal root. These are case 1 of §6.
Otherwise translate temporally by \(u=v(\alpha)\) to make
the root a unit, and take the indicated power if the new
angle is rational. Now (8) is a unit recurrence. At an
irrational angle §5 gives case 1 of §6. At zero angle it
gives (15) throughout a sufficiently large fixed packet.
Use the whole packet as the fixed central group in case 2.

**Quadratic with equal root valuations.** Write the monic
polynomial for \(\alpha_l\) as \(T^2-BT+A\). This case is
\(2v(B)\ge v(A)\), using \(v(0)=+\infty\). If \(v(A)\to+\infty\),
both A and B tend to zero 3-adically, and (8) recovers all
columns except the first two as in case 1. For \(v(A)\to-\infty\)
use the reciprocal polynomial with coefficients \(B/A,1/A\).
Otherwise first square and multiply by the unit-adjusted
factor in (5) with \(D=2,\ u=v(A)\). The new polynomial has
3-integral trace and unit norm, since before the scaling
the trace and norm of the squared roots are \(B^2-2A,A^2\).
Taking any further positive fixed power preserves these
properties by the recurrence for sums of powers. Thus after
the angular choice we again have the unit recurrence test,
or have reduced to a rational root.

**Quadratic with distinct root valuations.** Suppose
\(2v(B)<v(A)\). The roots are in \(\mathbb Q_3\), of valuations
\[
                      r_1=v(B)<r_2=v(A)-v(B).
\]
For example \(\tau=A/B^2\in3\mathbb Z_3\), and iterating
\(z\mapsto z^2+\tau\) from zero converges in \(3\mathbb Z_3\)
by contraction. The limit has valuation \(v(\tau)\), and
the two roots are \(Bz,B(1-z)\). The distinct valuations
are preserved under each change (17), so the transformed
algebraic number cannot become rational.

If both valuations tend to the same infinity, the coefficient
argument of the preceding case or its reversal applies. If
\(r_1\to-\infty,\ r_2\to+\infty\), take a packet of at least
three columns. Write
\[
                       D_j=Xu_1^j+Yu_2^j                          \tag{18}
\]
for the two 3-adic roots of valuations \(r_1,r_2\), using (8).
Since \(D_0,D_{m-1}\) are 3-integral,
\(v(X)\ge -(m-1)r_1\) and \(v(Y)\ge0\). Indeed solve using
\(u_1^{m-1}-u_2^{m-1}\) as denominator, of valuation
\((m-1)r_1\). Every interior column now has valuation at
least L for sufficiently large p. Use case 1 of §6.

Suppose at least one valuation is bounded. For each bounded
\(r_i\), consider the limiting angle after the temporal
translate by \(r_i\). If both valuations are bounded, at
most one of the two resulting angles is rational, since their
difference modulo one is a nonzero integer times \(\delta\).
Prefer the rational angle if there is one. Put the chosen
root first by inverting the lag if necessary, so the other
valuation is larger. Indeed inversion negates both valuations
and negates the corresponding translated angles. Perform the
temporal translate and, for a rational angle, the positive
power already described. We now have
\[
        v(u_1)=0,\qquad v(u_2)=r>0,\qquad H/p\to\beta ,
\]
where \(\beta\) is zero or irrational. If r is fixed,
\(\beta-r\delta\) is irrational by the choice just made.
If r tends to infinity no second angle test will be needed.
Equation (18) still applies with the new roots, and both X
and Y are 3-integral by solving at \(j=0,1\) with unit
denominator \(u_1-u_2\).

For a given L take a fixed-width group of columns starting at
\[
         j_*=\lceil(L+4)/r\rceil
                \ \text{for fixed r},\qquad
         j_*=1\ \text{if }r\to\infty .
\]
Make its width at least \(3+64q\) and large enough for the
unit recurrence test if \(\beta\) is irrational. Take the
full packet to run from zero through the end of this group.
On the group, \(D_j=Xu_1^j\bmod 3^{L+4}\) for large p.
Thus if \(\beta\) is irrational, \(v(X)\ge L\) by §5.
At angle zero we predict the signed M symbols by (15), then
supply the central tags as in case 2 of §6. When comparing
two launches still together after this supply, (11) gives
\(v(D_{j_*})\ge L\), hence also \(v(X)\ge L\).

In either event only a bounded number of columns can now be
unrecovered. If \(r\to\infty\), column zero alone can remain
unknown. For fixed r use K from (14) at angle \(\beta-r\delta\),
and put \(C=6qr(K-1)+2\). If \(b=v(Y)< L-C\), then at the
columns \(j=6q u,\ 0\le u<K\), we have
\[
       v(D_j)=b+rj,\qquad
       D_j/3^{b+rj}\equiv (Y/3^b)(u_2/3^r)^j
                              \equiv Y/3^b\pmod9 .
\]
Here \(b+rj\le L-2\), and these columns are available for
all sufficiently large L. The irrational angle test gives
a contradiction. Thus \(v(Y)\ge L-C\), which together with
\(v(X)\ge L\) gives \(v(D_j)\ge L\) as soon as \(rj\ge C\).
This is precisely the bounded boundary cost required in §6.
The preceding data on \(L+4\) dates suffice throughout.

This exhausts the cases and proves (1). The proof does not
exclude a half of a bounded temporal shift, establish a
uniform lower bound on the entropy gain, or exclude all
fourfold cycles.


## Finite verification

[EntropyLags.lean](EntropyLags.lean) checks the full finite
unit-recurrence conclusion (15), including the common period,
the normalized step through powers of three, and the seven
residue obstruction of [PolynomialPackets.lean](PolynomialPackets.lean).
The theorem EntropyLags.universal_stride takes an integer
recurrence model through the needed precision. For a 3-integral
monic recurrence of order below three multiply its polynomial
by factors \(T-1\) to reach order three. Choose integer
representatives for its coefficients and initial data modulo
\(3^{L+4}\). The resulting forward recurrence still agrees
through that precision, and its last coefficient is a unit.
The file also checks the boundary inequality in §7 and the
numerical margins. Lean 4.36.0 with Mathlib reports only
standard logical axioms on these results.

[test_entropy_lags.py](test_entropy_lags.py) checks all 486
coefficient and initial-state choices modulo three with
unit last coefficient, 4,500 higher-precision eight-column
tests, and 158,436 slope, phase and winding cases.
Run in this directory with the current directory on LEAN_PATH.

~~~sh
lean -DwarningAsError=true -o PolynomialPackets.olean PolynomialPackets.lean
lean -DwarningAsError=true EntropyLags.lean
python -OB test_entropy_lags.py
~~~

The limiting entropy comparisons, height arguments and
3-adic case analysis are written proofs.
