# Additive growth along a long orbit of comparable heights

**Proposed written theorem.** Use the shortcut map
\(T(2v)=v,\ T(2v+1)=3v+2\). All logarithms are binary.
Fix \(0<a<1\). Let L tend to infinity, and suppose
\[
 \begin{split}
   y_i&=T^i y_0,\quad 0\le i<P,\qquad
       P=2^{aL+o(L)},\\
   2^{L-o(L)}&\le y_i\le2^{L+o(L)}
          \qquad(0\le i<P)
 \end{split}                                                       \tag{1}
\]
with all these positive integers distinct. For **every** subset
\(A\subset\{y_0,\ldots,y_{P-1}\}\) with \(|A|=2^{aL+o(L)}\),
\[
                 |A+A|\ge 2^{c_a L}|A|                            \tag{2}
\]
eventually, with \(c_a>0\) depending only on a. The assumption on
A means it may consist of a vanishing fraction of the positions.

The proof uses the logarithmic forms bound of
[CASCADE §1](../altitude/CASCADE.md). No assumption on parity
statistics is needed. The result is useful with
[FLAGS](../ramanujan/FLAGS.md), since the sparse additive sets
obtained from equality in a parity entropy bound then cannot
be typical on a single such orbit. We give a direct consequence
for parity entropy in §5.

The key point is that many short shifts send a large part of
A back near A under different dilations. If A has small
doubling, these comparisons can be added and multiplied a
bounded number of times. We obtain nearly a full interval's
worth of different multipliers at a precision where the
accumulated errors are still harmless.

## 1. Angles and short shifts

It suffices to rule out sequences satisfying (1) and
\[
                   |A+A|\le 2^{o(L)} |A| .                        \tag{3}
\]
Indeed, failure of a uniform positive constant in (2) would
give such a sequence by diagonal selection, making the normalized
errors in (1) and in the size of A tend to zero too.
By keeping a most populated dyadic octave we may suppose that
all members of A lie in \([H,2H)\), \(H=2^{L+o(L)}\).
This costs only a factor \(2^{o(L)}\), preserving (3). Scale
members of A by H, writing \(E=H^{-1}A\subset[1,2)\).

Index the observations by the grade
\[
                    g_i=\#\{j<i:y_j\ {\rm odd}\}.
\]
Each grade occurs on \(O(L+1)\) consecutive sites since the
states are positive and the maximum in (1) is at most \(2^{2L}\)
eventually. Keep just one member of A of each represented grade,
retaining the size exponent and (3). For \(i<i'\) with
\(q=g_{i'}-g_i\) we have
\[
       \log(y_{i'}/y_i)=q\gamma-(i'-i)+O(q2^{-L+o(L)}),
                \qquad \gamma=\log 3,                            \tag{4}
\]
by adding the errors \(\log(1+1/(3y_j))\) at odd dates.

There is a fixed \(c>0\), smaller than \(\min(a,1-a)/4\), such that for the
uniform law \(\mu\) on E and every interval I of length
\(r\ge2^{-cL}\),
\[
                             \mu(I)\le 2^{o(L)} r .                \tag{5}
\]
Indeed choose a representative of each grade of the whole path,
using the selected member at grades in A. By (4) their angles
modulo one differ by \(O(P2^{-L+o(L)})\) from the pure rotation
with increment \(\gamma\). The number of grades is
\(2^{aL+o(L)}\). The [Baker–Wüstholz bound used in CASCADE (3)](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf)
gives \(\|q\gamma\|\ge C q^{-B}\) for fixed \(C>0,\ B\ge1\).
Consequently the interval discrepancy on the first U rotation
dates is \(O(U^{-c_0})\) for some \(c_0>0\). To see this, reduce
a pigeonhole approximation \(p/q\) with
\(q\le\sqrt U,\ \|q\gamma\|\ll U^{-1/2}\). The denominator is
\(\gg U^{1/(2B)}\). On each complete block of q dates compare
to a translated rational grid, and discard the final incomplete
block. This gives the bound. Take c sufficiently small in terms
of \(a,c_0,1-a\). Restricting to the selected grades costs a
factor \(2^{o(L)}\), and log on \([1,2]\) has bounded derivative,
which proves (5). We will also use the trivial estimate
\[
                  \mu(I)\le (1+Hr)/|A|                            \tag{6}
\]
at any positive r.

Fix \(0<\beta<\min(c,1-a)/4\), and set
\[
           \delta=2^{-(1-\beta)L},\qquad Q=\lfloor2^{\beta L/3}\rfloor .
\]
There are at least \(Q2^{-o(L)}\) different \(1\le q\le Q\),
each with at least \(2^{aL-o(L)}\) pairs of selected grades at
distance q. Indeed partition the grade axis into intervals of Q
successive integers. Cauchy–Schwarz bounds the number of ordered
increasing pairs within the same interval below by
\(\tfrac12(|A|^2/\lceil(P+1)/Q\rceil-|A|)\), and no q accounts
for more than \(|A|\) pairs. Keeping q with at least half
the average gives the claim.

For each such q use (4) on its pairs. Since the two values
are in a common octave, there is a single integer k from
a bounded list for which
\[
                  \lambda_q=2^k 2^{\{q\gamma\}},
           \qquad \lambda_q E_q\subset E+[-\delta,\delta]          \tag{7}
\]
with \(E_q\subset E,\ |E_q|=2^{aL+o(L)}\). Here take the most
frequent \(k=\lfloor q\gamma\rfloor-(i'-i)\) at each q.
Then keep a most frequent k over the q's. In particular the
slopes are uniformly bounded, positive and bounded away from
zero. The error in (7) follows from
\(Q2^{-L+o(L)}=o(\delta)\).

## 2. Approximate dilations close under bounded algebraic operations

Write \(N_\delta(F)\) for the number of intervals of length
\(\delta\) needed to cover a set F. From (3), for every fixed
nonnegative integers \(k,l\),
\[
                     |kE-lE|\le 2^{aL+o(L)}.                      \tag{8}
\]
Here kE means sums of k elements, with \(0E=\{0\}\).
We recall the elementary proof. Minimize
\(K=|X+E|/|X|\) over nonempty \(X\subset E\); then \(K\le2^{o(L)}\).
For any finite nonempty C, \(|X+E+C|\le K|X+C|\). Indeed
adjoin the translates \(X+c\) one at a time. If
\(X'\subset X\) consists of elements whose new translate
is already covered by the preceding union, then \(X'+E+c\)
is already covered on the sum side too, costing at least
\(K|X'|\) of the \(K|X|\) possible elements there.
Iterate with C a sum of copies of E. Finally
\(|kE-lE|\,|X|\le |kE+X||lE+X|\) by choosing one representation
per difference and adding a common element of X to the two
terms. This proves (8).

For each q in (7), a maximal list of pairwise disjoint
translates \(s+E_q,\ s\in E\) has length at most
\(|E+E|/|E_q|=2^{o(L)}\). Maximality gives
\(E\subset S+E_q-E_q\) for the list S. Hence
\[
               \lambda_q E\subset \lambda_q S+E-E+[-2\delta,2\delta].
                                                                    \tag{9}
\]
For any fixed bound on the number of additions, subtractions
and multiplications, every real number z obtained from the
available slopes by these operations satisfies
\[
                    N_\delta(E+zE)\le 2^{aL+o(L)}.                \tag{10}
\]
Indeed by induction \(zE\) is contained in \(2^{o(L)}\)
translates of \(kE-lE+[-C\delta,C\delta]\) for constants
\(k,l,C\) depending only on the operation bound. For a sum
or difference use the two containments. For a product \(zz'\)
apply z to the containment of \(z'E\), then use the containment
of \(zE\) for each summand. All scalars stay bounded. Equation
(8) proves (10), uniformly in the choices made.

## 3. Increasing the number of slopes

Take a fixed integer J so large that
\[
            (1-\beta)/J<c_0\beta/4,\qquad r=\delta^{1/J}.
\]
By the rotation discrepancy estimate, every interval of length r
contains \(O(Qr)\) of the slopes \(2^k2^{\{q\gamma\}}\) even
before restricting the q's. Thus we can take an r-separated
subset C of the available slopes with
\[
                       |C|\ge r^{-1}2^{-o(L)} .
\]
Let g be its least gap, so \(r\le g\le r\,2^{o(L)}\). Choose
a \(10(1+\operatorname{diam}C)g\)-separated subset \(C'\)
still of cardinality at least \(r^{-1}2^{-o(L)}\), by the
spacing of C. Form
\[
                       D=\sum_{i=0}^{J-1} g^i C'
\]
where \(g^i\) is scalar multiplication. Distinct digit lists
differ by at least \(g^J\ge\delta\). In fact after the first
different digit the sum of the later errors is at most
\(\operatorname{diam}(C)g/(1-g)\) in units of the first
different place. Consequently D is bounded and
\[
                      |D|\ge\delta^{-1}2^{-o(L)}.                 \tag{11}
\]
Since g is the difference of two available slopes, (10) holds
for every member of D. No approximation with unbounded
coefficients was used.

## 4. The projection estimate

Take \(X,X',Y,Y'\) independent with law \(\mu\), and z uniform
on D, independently. Write \(U=X-X'\) and \(V=Y-Y'\).
By (10), subdividing the support for each z into a measurable
partition with at most \(2^{aL+o(L)}\) parts of diameter
\(\le\delta\), Cauchy–Schwarz gives
\[
                \Pr\{|U+zV|\le\delta\}\ge2^{-aL-o(L)}.            \tag{12}
\]
For an upper bound split at \(\rho=2^{-cL}\). The chance
\(|V|\le\rho\) is at most \(2^{o(L)}\rho\) by (5).
On this event, fixing \(X,Y,Y',z\), the chance over \(X'\)
is at most \((1+2H\delta)/|A|\) by (6). When
\(|V|>\rho\), fix all four points and vary z. By (11) and
separation, an interval of length \(2\delta/\rho\) gets
probability at most \(2^{o(L)}\delta/\rho\). The upper
bound is therefore
\[
           2^{-\min(a+c-\beta,1-c-\beta)L+o(L)},
\]
contradicting (12). This proves (2).

### Finite Lean statement

[OrbitSum.lean](OrbitSum.lean) checks the following finite
form of §§2–4 with Mathlib v4.36.0. In its notation a return
at t, called `Hit E K δ t`, uses a nonempty \(B\subset E\)
with \(|E+B|\le K |B|\) and \(tB\) within \(\delta\) of E.
Here \(tB\) is a dilation. Assume \(|E+E|\le k|E|\), and
take the separated digit set \(C'\subset[-2,2]\), with
\(0<g\le1/2\) a difference of two available returns. The
digit set need only be \(10g\)-separated, with a return at
each digit. In §1 each slope is at most two by the positive
error in (4) and the common octave.

For any integer \(J\ge0\), put \(W=|C'|^J\). Start
\(u=0,v=1,\epsilon=0\), and apply J times the simultaneous
updates
\[
         u'=1+4u,\qquad v'=K^3v^4,\qquad
         \epsilon'=18\delta+4\epsilon.
\]
Let M and R bound the number of points of E in any closed
ball of radius \(\rho\) and \(2\epsilon\), respectively,
and let \(N\ge1+4\epsilon/(\rho g^J)\). These counts and
the two K and k bounds are natural numbers. Then
`OrbitSum.orbit_obstruction` proves
\[
 W |E|^4\ \le\ v k^{2u+1}|E|^3
                  \big(MWR+|E|^2 N\big).
\]
Indeed Horner evaluation uses at most v translates of
\(uE-uE\) within error \(\epsilon\) for each dilation of E.
The set of all J-digit multipliers is proved \(g^J\)-separated
of size W. A finite collision count gives the stated inequality.

Under (3), choose \(k,K=2^{o(L)}\), take the same J as in §3,
and use the counts
\(M\le2^{o(L)}\rho|E|,\ R\le 1+4H\epsilon\) and
\(N=\lceil1+4\epsilon/(\rho g^J)\rceil\).
The two terms \(MR/|E|\) and \(|E|N/W\) tend to zero
exponentially, giving the contradiction directly.
The extraction of the returns from an orbit, the asymptotic
comparisons and the later consequences are written proofs.

## 5. Strict loss against the local parity entropy

Suppose that in (1) the local law at a uniformly random
date of the parity process converges to \(\pi\), in the sense of
all fixed finite windows. Then \(\pi\) is stationary, of mean
\(\alpha=1/\gamma\), and its entropy rate h satisfies
\[
                         a<h.                                    \tag{13}
\]
There is no ergodicity assumption. Stationarity follows by the
vanishing boundary error, and the mean by (4).

To prove (13), let \(m=\lceil L/2\rceil\), take a uniformly
random starting date leaving room for \(3m\) steps, and take the
three successive m-step parity words \(P_1,U,V\). The local law
in each word separately converges to \(\pi\) since even a shift
by \(3m\) changes the law of the starting date by \(o(1)\) in
total variation. Thus each of the three entropies is at most
\(hm+o(m)\) by subadditivity on fixed-length blocks. Together
the first two words specify the starting state modulo \(2^{2m}\),
leaving only \(2^{o(m)}\) choices, and hence
\(H(P_1,U)\ge 2am-o(m)\). In particular \(h\ge a\).

Suppose equality holds. Apply the arithmetic construction of
[CRITICAL_CRT §1](../ramanujan/CRITICAL_CRT.md) without first
restricting to a single pair of counts. Its uniform clock bound
(2) holds here deterministically on all three blocks by (4) and
the height bounds. Its two summands A and B are defined using
the actual pair of counts \(p,q\), a variable of entropy
\(O(\log m)\). Given those counts the arithmetic proof there
recovers the corresponding word from each summand to within
\(o(m)\) bits, uniformly, since any violating choices of counts
would give a violating subsequence in the same Subspace Theorem
argument. Consequently
\[
 H(A)=hm+o(m),\quad H(B)=hm+o(m),\quad
 H(A,B)=2hm+o(m).
\]
The remaining term \(K=3^{p+q}k\bmod 2^m\) in that construction
still has entropy \(o(m)\), by conditioning on \(p,q\).
The finite lemma of CRITICAL_CRT §2 applied to V therefore gives
\(\pi\ge h\beta\) for the fair Bernoulli law \(\beta\).
Since \(h=a<1\), this means
\(\pi=h\beta+(1-h)\rho\), with \(\rho\) stationary of entropy
rate zero. Indeed the mixture indicator costs at most one bit
on a block of any length.

Here the freezing in [FLAGS §1](../ramanujan/FLAGS.md) only
needs a one-sided estimate for the marked length. In the first
\(n=\lfloor L\rfloor\) dates use consecutive full blocks of
length \(b\to\infty\) with \(b=o(L)\). Choose b slowly enough that
their marginal laws are uniformly \(o(1)\) in total variation
from the b-bit marginal of \(\pi\). This is possible by the same
shift observation. There is a collection of at most \(2^{o(b)}\)
words of \(\rho\)-mass \(1-o(1)\), by Markov's inequality on
information content. Mark words outside that collection for
which every prefix of length j has \(j/2+O(b^{2/3})\) ones.
Treat the words in neither class as exceptions. Fair independent
bits pass the prefix test with probability tending to one by
the maximal inequality. Thus the expected marked length is
\(\le hL+o(L)\) and the expected exceptional length is \(o(L)\).
With probability \(2^{-o(L)}\) or more, both lengths satisfy
the same respective upper bounds. For instance take a tolerance
\(\eta\downarrow0\) slowly enough that the normalized errors
are \(o(\eta^2)\), then use Markov at \(h+\eta\) and \(\eta\).

Freeze all the classes, the words in the small collection,
the exceptional words, the final incomplete block, and the
total number of ones for each marked block. This costs
\(o(L)+O((L/b)\log b)=o(L)\) bits. We obtain a set S
of \(2^{aL+o(L)}\) distinct starting states. The integer carry
of a word W with q ones is
\[
         C_W=\sum_{i:W_i=1}2^i3^{\#\{j>i:W_j=1\}},
     \qquad 2^{|W|}T^{|W|}x=3^q x+C_W .
\]
For a marked block the carry is \(\le 2^{b+o(b)}\), since
the number of later ones at index i is
\((b-i)/2+o(b)\) and \(\gamma/2<1\).
Even sums of two such carries have at most \(2^{b+o(b)}\)
possibilities. As all counts are fixed, concatenation is
linear with common coefficients, so sums of full n-step
carries have at most \(2^{hL+o(L)}\) values. These determine
the corresponding sums of states modulo \(2^n\), leaving
\(2^{o(L)}\) lifts. Thus \(|S+S|\le 2^{aL+o(L)}\), contradicting
(2). This proves (13).

## 6. A bounded number of summands gives almost full size

For every \(0<a<1\) and \(\varepsilon>0\) there is a fixed
integer \(k=k(a,\varepsilon)\) such that, under (1), for every
A as in the opening theorem,
\[
                         |kA|\ge 2^{(1-\varepsilon)L}              \tag{14}
\]
eventually. We provide the uniformity argument because it is
important that the many overlapping subsets survive the passage
from A to kA.

Suppose not. By diagonal selection there is a sequence of
counterexamples with \(|jA|\le 2^{(1-\varepsilon)L}\) for
each fixed j eventually, using monotonicity in j. Carry out
the octave and grade restrictions of §1. Among all subsequences
and all subsets E of these rescaled sets retaining
\(|E|=2^{aL+o(L)}\), take the infimum d of
\[
                   \sup_{j\ge1}\limsup_{L\to\infty}
                                  L^{-1}\log|jE|.
\]
Thus \(a\le d\le1-\varepsilon\). A diagonal selection realizes d,
by taking from the sequence approximating d to within \(1/u\)
a sufficiently late example satisfying
\(L^{-1}\log|uE|\le d+2/u\) and
\(|L^{-1}\log|E|-a|\le1/u\), with indices strictly increasing.

Use §1 on this realizing E, producing (5) and (7) with the
same parameters except that we decrease c below \(\varepsilon/4\) and take
\(0<\beta<\min(c,\varepsilon,1-a)/4\). Choose
\(k=k(L)\to\infty\) so slowly that \(\log k=o(L)\) and
\(|2kE|\le2^{dL+o(L)}\), possible by the definition of d.
Then, uniformly in every q retained in (7),
\[
                   |kE_q|=2^{dL+o(L)} .
\]
Indeed if the lower bound were false along a subsequence,
the corresponding \(E_q\) would be admissible, and by
monotonicity every fixed sum order there would have upper
exponent strictly below d.

Let G be the set of all averages of k elements of E,
and \(G_q\) the corresponding set for \(E_q\). Then
\[
 \begin{gathered}
 G\subset [1,2],\qquad |G_q|,\ |G|,\ |G+G|=2^{dL+o(L)},\\
                    \lambda_q G_q\subset G+[-\delta,\delta].
 \end{gathered}
\]
The argument of §§2–3 applies to G with exponent d and
the original slopes. The uniform measure on G also satisfies
(5) and (6) with the obvious changes in the latter to
\((1+kHr)/|G|\), by the grid spacing. For (5), given an
interval I of length r, translate \(I\cap G\) by the elements
of \(E/k=\{x/k:x\in E\}\). By (5) on E one can choose at
least \(2^{-o(L)}/r\) translations with disjoint intervals,
greedily removing intervals of length \(2kr\) in E.
Their union has size at most \(|(k+1)E|\le2^{dL+o(L)}\).
This proves the required estimate on G. Applying §4 with d
in place of a now gives the same contradiction, since
\(1-c-\beta>d\) and \(c>\beta\). This proves (14).

## 7. High min-entropy for sums, even with arbitrary coefficients

The conclusion has a probabilistic strengthening. For every
\(a,\varepsilon\) as in §6 there is a fixed even integer n
such that the following holds. Take **independent** random
variables \(X_i\) on the states in (1) with all point masses
at most \(2^{-aL+o(L)}\), \(1\le i\le n\). For arbitrary
nonzero integer coefficients \(c_i\),
\[
        \sup_z \Pr\left(\sum_{i=1}^n c_i X_i=z\right)
                     \le 2^{-(1-\varepsilon)L}.                   \tag{15}
\]
The coefficients need not be bounded. In particular an interval
of U consecutive integers has probability at most
\(U 2^{-(1-\varepsilon)L}\).

We first handle repeated copies of one law \(\mu\) and all
coefficients one. If the assertion fails, use a diagonal
sequence and write
\[
                  d_j=-L^{-1}\log\|\mu^{*j}\|_\infty .
\]
These quantities are nondecreasing in j and bounded above by
\(1-\varepsilon\) eventually for every fixed j on this
sequence. Passing to a subsequence, the limits exist for all
fixed j and increase to \(d\in[a,1-\varepsilon]\).
Take \(k\to\infty\) so slowly that \(d_k,d_{4k}\to d\).
Then \(\nu=\mu^{*k}\) satisfies
\[
          \|\nu\|_\infty=2^{-dL+o(L)},\qquad
          \nu^{*4}(z)=2^{-dL+o(L)}
\]
at some z. Retain \(S=\{x:\nu(x)\ge\nu^{*4}(z)/8\}\).
Deleting the other sites from each factor loses at most
\(\nu^{*4}(z)/2\), by summing over the other three variables.
Hence \(N=|S|=2^{dL+o(L)}\), and there are at least
\(2^{-o(L)}N^3\) quadruples in S summing to z, by the point
mass bound. For a sufficiently small \(\tau=2^{-o(L)}\), the
sums having at least \(\tau N\) representations by a pair in
S form a set W of size \(\le N/\tau\) with at least
\(\tau N^2\) pairs landing in W. Indeed the other sums on
the first pair account for at most \(\tau N^3\) quadruples.

Here are details of the elementary Balog–Szemerédi–Gowers
step. Join two copies of S by edges \(x+y\in W\). Call a pair
of left vertices bad if they have fewer than \(\sigma N\)
common neighbors, where \(\sigma=\tau^3/256\). The neighborhood
U of a random right vertex has expected size at least \(\tau N\).
It has at most \(\sigma N^2\) bad ordered pairs in expectation.
With probability at least \(\tau/2\) its size is at least
\(\tau N/2\). Thus there is such a U with at most
\(|U|^2/16\) bad ordered pairs, by Markov's inequality.
Remove vertices in U with more than \(|U|/4\) bad partners
in U, leaving \(G\subset S,\ |G|\ge3|U|/4\). For \(x,x'\in G\)
at least \(|U|/2\) vertices \(y\in U\) form good pairs with both.
Each gives at least \(\sigma^2 N^2\) paths \(x,b,y,b',x'\).
The resulting representations
\[
               x-x'=(x+b)-(y+b)+(y+b')-(x'+b')
\]
by four members of W are distinct for fixed endpoints.
Counting once for each difference gives
\[
           |G-G|\le\frac{4|W|^4}{\tau\sigma^2 N^3}
                    \le 2^{dL+o(L)}.
\]
The minimization argument of §2, now minimizing
\(|X+G|/|X|\) on nonempty \(X\subset -G\), implies
\(|jG|\le2^{dL+o(L)}\) for every fixed j.

By the threshold defining S we have \(\nu(G)\ge 2^{-o(L)}\).
Fixing the other \(k-1\) summands shows some translate of G
has \(\mu\)-mass at least \(2^{-o(L)}\). Its intersection
with the orbit is a subset A as in (14) by the point mass bound
on \(\mu\). All its fixed sumsets have upper exponent at most
d, contradicting (14) with \(\varepsilon/2\).

Finally let k be the fixed order just proved, and take \(n=2k\).
For each law \(\mu_i\) in the statement,
\[
        \int_0^1|\widehat\mu_i(c_i t)|^{2k}\,dt
             =\|\mu_i^{*k}\|_2^2\le\|\mu_i^{*k}\|_\infty ,
\]
where the Fourier transform uses \(e^{2\pi i t x}\), the
two-norm on the right is on the integers, and multiplication
by \(c_i\ne0\) preserves Haar probability on the circle.
Fourier inversion and Hölder give (15).

## 8. Restricting zero-entropy components

In §5 write the ergodic decomposition of the stationary local
law as \(\pi=\int \rho\,d\omega(\rho)\). Let \(\theta_\rho\)
and \(h_\rho\) be respectively the one-bit mean and entropy
rate in component \(\rho\). Then
\[
           \boxed{\displaystyle
           \int_{h_\rho>0}\max(1,\gamma\theta_\rho)\,d\omega
                                 \ \ge\ 1.}                        \tag{16}
\]
In particular the mass of zero-entropy components is at most
\(1-1/\gamma\). If that mass is positive, some positive-entropy
components must have mean strictly **above** \(1/\gamma\).
These conclusions do not assume \(h=a\).

There are sets \(F_b\) of \(2^{o(b)}\) words of length b covering
all but vanishing mass of the zero-entropy part. For clarity,
for any fixed \(\eta>0\) take a fixed m large enough that
the entropy of the m-word marginal divided by m is below
\(\eta\) for all but \(\eta\) of the zero-entropy mass.
By the ergodic theorem and integration, the empirical overlapping
m-word distribution has entropy below \(2\eta m\) except on
mass at most \(\eta+o(1)\) from that part. By concavity of
entropy, on some one of the m alignments the disjoint m-blocks
have empirical entropy at most \(2\eta m\). At fixed alignment,
specify the count of each possible m-block in \(O_m(\log b)\)
bits. Its list can then be specified in at most \(2\eta b+1\)
bits by the multinomial bound, and the two ends cost \(O(m)\).
This proves the assertion by taking \(\eta\downarrow0\) slowly.

For a b-word W charge zero if \(W\in F_b\), and otherwise
charge \(\kappa(W)=\lceil\log(1+C_W)\rceil\), using the integer
carry of §5. This is \(O(b)\) uniformly. On a sample from an
ergodic component, all prefix counts up to b are
\(\theta_\rho j+o(b)\) uniformly, almost surely. The largest
summand in the carry is therefore at most
\(2^{\max(1,\gamma\theta_\rho)b+o(b)}\), by maximizing
\(i+\gamma\theta_\rho(b-i)\). Bounded convergence for the
upper estimate shows the expected charge divided by b under
\(\pi\) has limsup at most the left side of (16).

Take consecutive full blocks through the first \(\lfloor L\rfloor\)
steps as in §5. If (16) fails, then with a fixed positive
probability their total charge is at most \((1-c)L\) for some
\(c>0\), using \(b\to\infty\) slowly and Markov's inequality.
Freeze the words from \(F_b\), the membership flags, the
charges, all counts of ones, and the incomplete final word.
This costs \(o(L)\) bits and leaves a set A of
\(2^{aL+o(L)}\) distinct starting states. For every fixed k,
the k-fold sum of the carries in a nonfrozen block costs at
most \(\kappa(W)+O_k(1)\) bits. Concatenation and lifting as
in §5 show \(|kA|\le2^{(1-c)L+o(L)}\), contradicting (14).
This proves (16).

**Scope.** These arguments need an exponentially long segment of
distinct states at comparable logarithmic heights. They do not
bound all excursions, and the entropy and component restrictions
still allow, for example, a Bernoulli local law of mean \(1/\gamma\)
when a is sufficiently small. They do not prove convergence.
