# Two summands, moving slopes and a binary family of probes

**PROPOSED, source-qualified.** All conclusions use
[the joint-label theorem](CURVES.md) with its written dependencies.
The map on positive integers is \(T(2x)=x,\ T(2x+1)=3x+2\).
Write \(G=2^{\mathbb Z}3^{\mathbb Z}\). Two starts are in the
same component when their forward orbits meet, possibly at different
times.

We use the ordinary means, positivity for each component and total
mass one of the countable component distribution as in
[PR230, INDEPENDENCE §5](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
Alternatively [PR231, RECORD_CONES (1)–(5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
gives the density formula for every union of failing components
and their countable additivity. A nonstandard component contains a
positive odd integer prime to three, by taking an odd step and removing
powers of two. Its strict record cone lies in the component and has
positive density. The standard component also has positive density,
for example by the strict cone at 5.

## 1. Every large integer as a sum of two specified colours

Let \(B_1,B_2\) be any unions of components of natural densities
\(d_1,d_2\). Then
\[
      \#\{1\le x<N:x\in B_1,\ N-x\in B_2\}
                         =d_1d_2 N+o(N).                           \tag{1}
\]
The error is uniform in the unions. In fact the pair of component
identities converges in total variation to two independent samples
from the ordinary density law, with the same conclusion on restricting
\(x/N\) to any fixed subinterval of positive length in \([0,1]\).

Indeed use the rows \(1,-1\), profiles \(y_1=x,\ y_2=N-x\)
in CURVES (1)–(3). The ratio is outside G. First omit a small fixed
neighborhood of zero and one in the normalized variable, then
shrink the omission. This gives the limit for any pair of component
identities. The joint mass of the limiting atoms sums to one, so
retaining a finite set with probability arbitrarily close to one
proves total variation convergence and uniformity. The same proof
works with any fixed finite number of inputs under CURVES (1)–(2).

If **one** positive integer fails to reach 1, then **every sufficiently
large integer** is a sum of two distinct starts from that particular
failing component. Indeed the number of ordered pairs is
\(d^2N+o(N)\) for its positive density d, and at most one of them
is diagonal. One may prescribe different components as well.
This improves the number of summands in the consequence of
[PR232, COMPONENT_SUMS (2)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/COMPONENT_SUMS.md)
using the signed-slope argument. A bound on individual Fourier
coefficients alone would not give the binary convolution here.

An immediate equivalent target for Collatz is that, along some
unbounded sequence of N, the number of pairs of failures of sum N
is \(o(N)\). It is enough to obtain this only for powers of two
or any other preassigned unbounded sequence. The limit formula
supplies no such upper bound.

## 2. The jump at smooth ratios

Take a fixed binary mark f with mean d. Write \(V_f=d(1-d)\).
Let \(N\to\infty\), and let \(\lambda_N\) be a positive rational
bounded above and away from zero, with numerator and denominator
\(N^{o(1)}\). Use the logarithmic octave measure on \(N\le x<2N\)
proportional to \(1/x\), for integral x. Put \(m=\log_2 N\),
\(\mu=1-\tfrac12\log_2 3\) and
\[
  a_N=\begin{cases}
    |v|/\sqrt m,&\lambda_N=2^u3^v,\quad u,v\in\mathbb Z,\\
    +\infty,&\lambda_N\notin G .
  \end{cases}
\]
Then
\[
  \Pr\{f(x)\ne f(\lfloor\lambda_N x\rfloor)\}
    =2V_f\left(1-\operatorname{erfc}(\mu^{3/2} a_N)\right)+o(1).   \tag{2}
\]
Use \(\operatorname{erfc}(+\infty)=0\).
The outside-G and divergent-\(a_N\) cases follow from CURVES
including §6, with arbitrary fixed subintervals and approximation
of the log weight by step functions. For bounded \(a_N\) and
smooth ratio pass to a subsequence with \(v/\sqrt m\to t\), and use
[PR230, ARCSINE (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md).
Here are the coordinate changes. Write a continuous sample as
\(N2^\theta\) with uniform \(0\le\theta<1\). The output at
\(\lambda_N N2^\theta\) and that at \(N2^{\{\theta+v\gamma\}}\),
\(\gamma=\log_2 3\), differ before rounding by a bounded integral
power of two as a multiplicative factor. After a bounded number of
actual steps it suffices to compare a bounded family of integer
roundings at comparable scales. More explicitly, for \(y\asymp N\)
and bounded \(j\ge0\), \(\lfloor2^jy\rfloor\) differs by at most
\(2^j\) from \(2^j\lfloor y\rfloor\). The labels on the latter and
on \(\lfloor y\rfloor\) coincide by j halving steps. Any bounded
offset costs \(o(1)\) by the adjacent-label estimate cited in
ARCSINE, since all rounded arguments have mass \(O(1/N)\) per
integer. Reverse the two roles for negative powers. Replacing the
continuous input by its rounded input inside the multiplication costs
\(o(1)\) for the same reason. The rounded continuous law and the
stated discrete law differ by \(o(1)\) in total variation by integrating
\(1/x\) on unit intervals. Formula (2) follows by the subsequence
criterion.

There is thus no argument by ordinary continuity of a dilation.
For example, distinct smooth rationals tending to 1 can be chosen
with \(v=o(\sqrt m)\), by rational approximation to \(\log_2 3\).
On the other hand \(1+2^{-j}\) for \(j\to\infty,\ j=o(m)\)
lies outside G for all large j. Indeed \(2^j+1\) cannot be a power
of three for \(j\ge4\). Such a power would have even exponent
modulo the test at 8, and
\((3^k-1)(3^k+1)=2^j\) forces the two factors to be 2 and 4.
The two families have different limits in (2) whenever \(V_f>0\).

The control \(f=1_{\{\text{ever visits }5\}}\) is allowed.
For positivity use the cone at 5. For the complement use the cone
at 85, which is prime to three and goes to 128. Its entire cone
misses 5, since the two forward orbits after departure from those
roots contain only powers of two. Thus this control has positive
variance, with just the edge at 5 excepted. Any argument using only
high-height invariance has to allow the jump.

## 3. A family indexed by the low binary cut

Let x be uniform on the integers of \([N,2N)\) and
\(J=J(N)\to\infty,\ J=o(\log N)\). Examine the component identities
of
\[
               x,\quad x+\lfloor x/2^j\rfloor,\qquad 4\le j\le J.
                                                                        \tag{3}
\]
Any fixed number of distinct positions have the limiting product
law in total variation, uniformly in those choices. Indeed the slopes
\(1+2^{-j}\) have height \(N^{o(1)}\). None is in G by §2. For two indices \(a>b\ge4\), a smooth ratio
would imply \(2^a+1=3^k(2^b+1)\) with \(k>0\). Divisibility requires
\(a/b=l\) an odd integer at least three. Indeed the order of two
modulo \(2^b+1\) is \(2b\), since any proper divisor of \(2b\)
is at most b and the corresponding positive power is not 1 modulo
\(2^b+1\). Also a and b must be odd by reduction modulo three.
Lifting the exponent at three now gives \(k=v_3(l)\), so \(3^k\le l\),
whereas the quotient exceeds \(2^{a-b-1}>l\). Hence (2) of CURVES
holds, and uniformity follows by taking any sequence of position
choices and using the finite truncation argument in §1.

Consequently for any fixed binary mark f of mean d,
\[
     \frac1{J-3}\sum_{j=4}^J f(x+\lfloor x/2^j\rfloor)
                                      \longrightarrow d
                \quad\text{in mean square}.                          \tag{4}
\]
This follows by expanding the square, using CURVES for every
off-diagonal pair and bounding the diagonal by \(O(1/J)\).
Similarly the empirical frequency of any fixed binary pattern in
successive j positions tends to its Bernoulli probability in mean
square, since only \(O(J)\) pairs of such windows overlap.
This does not assert joint total variation convergence for J labels.

For the actual failure indicator in particular, any positive density
of starts in these octaves on which **every** tested neighbour succeeds
would force Collatz. Here it is enough to have positive upper density
along a subsequence. By (4) such a set forces \(d=0\), and the cone
of any single failure would give \(d>0\). Merely a positive density
of individual successes among the probes gives no contradiction.

## 4. Allowing small defects on all high edges

The preceding results extend as follows. If
\[
       |f|\le1,\qquad |f(n)-f(Tn)|\le C n^{-\delta}
                         \quad(n\ge1),                              \tag{5}
\]
with fixed \(C,\delta>0\), then the joint-product limit CURVES (3)
holds uniformly over such marks with their respective ordinary means.
This includes moving marks. The argument below also explains when
a reading along an adaptive low visit suffices.

We use the uniform strict-cone bound
\(\#(A_Y\cap[1,X])\ll X/Y\) and the record decomposition in
[PR231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
In that notation the score at t is \(22t-35Q_t\), a strict record
means the score is greater than all previous scores, and time zero
counts as a record. The set \(A_Y\) is the set of starts having Y at
a strict record. We also use the existence of means for (5) from
[PR232, COMPONENT_SUMS §5](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/COMPONENT_SUMS.md).
The estimate below uses the same exceptional record split as that
note, but keeps the first actual visit to a finite interval.

For \(M\ge3\), let \(f_M(n)\) be f at the first visit to \([1,M]\)
and zero when there is no such visit. It is invariant above M.
For every X we claim
\[
        X^{-1}\sum_{n\le X}|f(n)-f_M(n)|\ll_{C,\delta} M^{-c_\delta}
                                                                        \tag{6}
\]
for some \(c_\delta>0\).
For each \(Y>M\) let \(m_Y=\lfloor \tfrac12\log_2 Y\rfloor\).
Call Y bad if its next strict record takes more than \(m_Y\) steps
or never comes. In particular \(Q_{m_Y}(Y)\ge22m_Y/35\).
On each dyadic octave \([2^j,2^{j+1})\), \(m_Y\) is constant and the
parity bijection on complete periods makes this binomial tail
\(O(2^{-c j})\) as a fraction of the octave. Hence the proportion
of \(n\le X\) belonging to any \(A_Y\) for bad \(Y>M\) is
\(O(\sum_{Y>M,\ {\rm bad}}Y^{-1})=O(M^{-c})\), changing c if necessary.

For every remaining n the orbit must enter \([1,M]\). Otherwise
all its records would have finite successors and hence the scores
would be unbounded above. This contradicts the record theorem that
the scores tend to minus infinity on a failure. Between a record
at \(Y>M\) and the next record, or the first low visit if earlier,
the heights are at least \(\sqrt Y\) because the duration is at
most \(m_Y\). The accumulated error is at most \(C m_Y Y^{-\delta/2}\).
No such Y occurs twice as a record by the strict-cone result.
Averaging and summing gives
\[
   \ll M^{-c}+ C\sum_{Y>M}m_Y Y^{-1-\delta/2},
\]
which proves (6).

Every \(f_M\) is a bounded linear combination of the finitely many
fixed indicators of the first low state. These indicators have
ordinary means by the finite-defect case of PR232 cited above.
Apply CURVES (3) to that finite list for fixed M and use multilinearity.
Then (6) transfers by the bounded marginal densities \(O(1/N)\)
per integer in CURVES (1)–(2). It controls the mean error as well.
Letting M tend to infinity proves the asserted uniform extension.

For example, the infinite product
\[
           U(n)=\prod_{i\ge0:\ T^i n\text{ odd}}
                       \frac{3T^i n}{3T^i n+1}
\]
exists in \([0,1]\), and removing the first step changes its value
by at most \(1/(3n)\). All fixed Lipschitz tests of U satisfy (5)
after scaling. Their limiting means define a probability law on
\([0,1]\) by compactness and uniqueness on these tests. Thus
\(U(x),U(N-x)\) converge jointly to two independent samples of that
law for \(1\le x<N\) uniform. This does not establish that the law
is supported at zero.

## 5. The complete list of visits to a moving sparse target

Take any set \(A\subset[X,2X)\) of positive integers with
\(\epsilon=|A|/X=o(1)\) as \(X\to\infty\). Let \(V_A(x)\)
be the list, in order and with repetitions, of all visits of the
forward trajectory from x to A, starting at date zero. Keep the
values and omit the dates. Allow empty and infinite lists. In each
component C take its least member \(m_C\). We claim
\[
 \boxed{\displaystyle
 \sup_{N\ge1}\frac1N\#\{x\le N:V_A(x)\ne V_A(m_{C(x)})\}
                  =o(1).}                                       \tag{7}
\]
This comparison holds uniformly over the choice of A for the
given sparsity. In particular, it simultaneously compares the
first states visited in **all subsets of A**.

For \(x_i\) as in CURVES (1)–(2), take a different such target
\(A_i\) at each input if desired. All scales may grow independently
of N. The joint law of the lists then differs in total variation
by \(o(1)\) from that obtained by taking independent components
\(C_i\) from the ordinary density law and returning
\(V_{A_i}(m_{C_i})\). Indeed the marginal densities of the inputs
are bounded as in §4, so (7) applies to each. The component
vector comparison in §1 persists under arbitrary deterministic
maps, even those depending on N.

Here is the key uniform bound. For \(M\ge2\) and \(\tau_D\)
the first hit of D (infinite if absent), we have
\[
 \sup_{N\ge1}\frac1N
       \#\{x\le N:\tau_A(x)<\tau_{[1,M]}(x)\}
             \ll M^{-\eta}+\epsilon^{1/90},                        \tag{8}
\]
using [FLOOR §§1–3](FLOOR.md), with \(\eta=.065\) or with
any of its elementary choices. Write \(q_i\) for the count of odd
departures. Take the state z at the first maximum of \(\beta i-q_i\)
up to the arrival in A. Use
\(\beta\) as in FLOOR, close enough to \(\log_3 2\) that
\(1-H_2(\beta)>1/21\), with binary entropy \(H_2\).
Then \(z>M\), its r-step continuation to A has
\(q_j(z)\ge\beta j\) for \(0\le j\le r\), and the initial
record cone costs \(O(1/z)\) in proportion by FLOOR (4).

Group z in dyadic octaves \([Z,2Z)\), \(Z=2^k\). For \(r\ge2k\)
the total cost is \(O(M^{-\eta})\) by FLOOR (3) and dyadic
summation. Otherwise at fixed r a full octave gives cost
\(O(2^{-r/42})\) by the binomial tail at \(\min(k,r)\ge r/2\).
Also \(2^{-r}z\le T^rz\le2^rz\), so only \(O(1+r)\) octaves
are possible, each with \(Z\ge X2^{-r-1}\). Each target has
at most \(2^r\) preimages at this date, giving the other bound
\(O(4^r\epsilon)\) per octave. Take the weighted geometric mean
with weight \(1/90\) on this last bound. The remaining exponent
of two is \((2/90-89/(90\cdot42))r<0\) for positive r.
Summation proves (8).

For fixed M, each \(y\le M\) coalesces with its component's
least member after two finite initial paths. Once X exceeds
every state on these finitely many initial paths, the visit lists
from y and that member agree. Unless the event in (8) occurs,
the original start either reaches such a y before or at the
first visit to A, or never reaches \([1,M]\). The latter costs
\(O(M^{-\eta})\) by FLOOR (1). First let X increase and then M
to prove (7).

For example take the sparse target \(B_X\) from
[SHELL (1)](../harmonic/SHELL.md). Its first-hit probability for
uniform \(x\le N\) tends to the total escape density when X and N
tend to infinity independently. Each fixed escaping representative
hits the target for large X by its first crossing, and every
bounded representative eventually misses. Thus the claim follows
from (7) and the component law. No finite dates for the visits
or bound on the escape density follow from this argument.
