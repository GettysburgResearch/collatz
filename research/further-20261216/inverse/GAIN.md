# An exponential gain over the quadratic bound for parity sums

**Proposed written theorem.** The arithmetic input is the classical
Subspace Theorem over the rationals with the finite places 2 and 3.
An effective version uses the rational [EffectiveSubspace
specialization in Bands §5][bands]. Other steps are given below.
This is a statement about all the words of a specified odd count.
It gives no word frequencies for a specified ordinary orbit.

## 1. Statement

Read shortcut parities in chronological order. For a word w of length
n put
\[
 q_t(w)=\sum_{i<t} w_i,\quad k=q_n(w),\quad
 D_w=\sum_{i=0}^{n-1} w_i 2^i3^{k-q_{i+1}(w)},\qquad
 P_{n,k}(x)=\sum_{q_n(w)=k}e(D_w x),
\]
where \(e(t)=\exp(2\pi i t)\). For every real z, let \(U_{n,z}\)
be uniform probability on \((a+z)/2^n\pmod1\) for
\(0\le a<2^n\) integral. Then
\[
          \int |P_{n,k}|^2\,dU_{n,z}=\binom nk.                   \tag{1}
\]
In fact each w is the parity tape of one residue of the launch
modulo \(2^n\), and on that residue
\[
     T^n X=(3^k X+D_w)/2^n,\qquad
     T(X)=(3^b X+b)/2,\quad b=X\bmod2 .
\]
The launch is therefore \(-3^{-k}D_w\pmod{2^n}\).
Conversely that congruence forces the first parity by reduction
modulo two and then all the others by division and iteration.
In particular the \(D_w\) at fixed k are distinct modulo \(2^n\).

For every compact \(I\subset(0,1)\setminus\{1/2\}\) there is
\(c=c(I)>0\) such that for all sufficiently large n,
\[
 \boxed{\qquad
    \sup_z\int |P_{n,k}|\,dU_{n,z}
         \le e^{-cn}\sqrt{\binom nk}
                       \qquad (k/n\in I).
       \qquad}                                                    \tag{2}
\]
Averaging in z gives the same inequality for Lebesgue measure.
One can take a computable c and onset given rational margins
on I and the effective input. No numerical optimization is claimed.

The comparison used below is between a uniform frequency and a
frequency sampled with the square of the parity sum. At the
second frequency a local interchange of 01 with 10 gives a
bias in a trigonometric test. We use the logarithmic cost of
long equal stretches of two tapes, followed by the Subspace
Theorem to show that distant tests are nearly independent
in each fixed moment. A block argument then gives the exponential
rate.

For comparison, [PR 237, Biased Release §1][release] uses the
predictable disagreement positions for pairs of tapes.
[PR 231, Gaps][gaps] and [PR 243, Dyadic][dyadic] charge
logarithmic gap lengths on paths of Fourier phases. Here the gaps
are holds of a pair of input words at **equal odd count**.
The high moments below are those of a test under the weighted
frequency measure. We do not prove the small-exponent cases
of the high Fourier moment problem in Dyadic.

## 2. Separating sparse terms

In this section logs are binary. We use only the following
consequence of the Subspace Theorem. Given dimension \(r\ge2\)
there are constants \(H_r,E_r\) such that for any nonzero integer
vector x with primitive log height \(h(x)>H_r\), the inequality
\[
   \prod_{v=\infty,2,3}\prod_{i=1}^r |L_{vi}(x)|_v
                                    \le 2^{-h(x)/16}             \tag{3}
\]
implies a nonzero integral relation \(y\cdot x=0\) with
\(\log\|y\|_\infty\le E_r\). At each place use the coordinate
forms, with optionally one coordinate replaced by their sum.
These frames are independent. This is the classical theorem,
taking a common bound on one integral equation for each of the
finitely many proper subspaces, over the finite set of frames.
Scaling to primitive coordinates only decreases the product.
Alternatively the effective input [Bands §5][bands] gives
\(H_r=6B(r,16)\) and \(E_r=2\cdot4^r(r+1)^2\).

**Lemma.** Fix d. Consider at most d terms
\[
          c_j2^{u_j}3^{v_j},\qquad
          0\le u_j,v_j\le n,\quad
          0<|c_j|\le 2^A,
\]
with integral coefficients and exponents, \(A\ge1\).
Suppose their sum is divisible by \(2^n\).
There is a constant \(K_d\) such that if \(n>K_d A\),
all terms with \(u_j\le n/2\) belong to disjoint vanishing
subsums, each of diameter at most \(K_d A\) in the maximum
distance on the pairs \((u_j,v_j)\). These subsums may also
contain terms with larger first coordinate.

First, no **exact** zero sum of at most d terms is possible if
all pairwise distances exceed \(C_d A\), for a suitable constant
independent of n and A. The one-term case is immediate and the
two-term case follows from the prime valuations. Induct on the
number r of terms. Write D for the largest pair distance, and
at a prime where the corresponding exponent range equals D
omit the term with maximal such exponent. Let x be the remaining
\(r-1\) terms. Its height is at most \(3D+A\) by factoring
the common minimal powers of two and three. It exceeds
\((C_r-1)A\), since two coordinates differing by more than
\(C_r A\) in an exponent still differ in that prime valuation
by more than \((C_r-1)A\).

At the chosen prime replace a coordinate with minimal such
exponent by the sum. This sum is the negative of the omitted
term. The product in (3) is at most
\(2^{(r-1)A}2^{-D+A}\le2^{-D/2}\) if \(C_r>2r\).
This uses \(|a|_\infty |a|_2 |a|_3\le2^A\) for an original
term a. Thus (3) applies when \(C_r\) is large enough. The
resulting relation of length at most \(r-1\) has coefficient
logs at most \(A+E_{r-1}\) after multiplication by the original
coefficients. Taking \(C_r>C_{r-1}(1+E_{r-1})\) gives the
contradiction.

Next choose a sufficiently large \(C\) depending on d.
If all distances exceed \(CA\), \(n>CA\) and some
\(u_j\le n/2\), divisibility by \(2^n\) is impossible.
For one term this is immediate. For \(2\le r\le d\) terms
use them all in x and replace that coordinate by the sum at
two. Now \((C-1)A<h(x)\le 3n+A\), and the product in (3)
is at most
\[
                    2^{rA}2^{-n/2+A}\le2^{-n/4} .
\]
The resulting relation contradicts the first assertion with
coefficient allowance \(A+E_r\). One may take
\(C>\max_{2\le r\le d}(4r+4,1+H_r,C_d(1+E_r))\)
with \(C_d\) nondecreasing.

For the general case repeatedly combine any pair at distance
at most C times the current allowance by factoring their two
minimal powers. Increase the allowance by a factor \(3+3C\)
at each operation. This suffices by the triangle inequality.
If the combined coefficient vanishes, record its whole set of
original terms as a zero sum and remove it. After at most d
operations, any remaining terms have pairwise distances above
the current threshold. Each group has diameter at most
\(2d C(3+3C)^d A\), since its new exponent pair moves at
most one current threshold from each parent. Set \(K_d\)
larger than this coefficient of A. No remaining term can have
first coordinate at most \(n/2\) by the preceding argument.
First coordinates only decreased upon grouping, proving the
lemma.

## 3. Two parity words with the same grade

Write logs as natural again. Sample a binary input X by giving
it independent Bernoulli-p shortcut parities, \(p\in I\).
Use X as a 2-adic integer by the parity bijection in §1.
Equivalently at any fixed horizon only its residue modulo the
corresponding power of two is used. For any prescribed
\(d\in\mathbb Z_2\), put \(Y=X+d\) and denote their parities
by \(b_t,b'_t\). Write
\[
 T^tY=3^{\delta_t}T^tX+c_t,\qquad
 \delta_t=q_t(b')-q_t(b),\quad c_0=d,\quad
 2c_{t+1}=3^{b'_t}c_t+b'_t-3^{\delta_{t+1}}b_t .
\]
All \(c_t\) are binary integers. A disagreement at date t
means \(c_t\) is odd, known before reading \(b_t\).
Let J count disagreements at dates below n.

**Sparse disagreement estimate.** For each \(A>0\), with an
exception of probability \(O_{I,A}(n^{-A})\) uniformly in d,
the event \(\delta_n=0\) has all the following properties.

1. \(J\le C\log n\).
2. Between any two successive disagreements, a run of agreements
   with nonzero grade difference has length at most \(C\log n\).
3. The lengths g of the runs **between** successive disagreements
   with grade difference zero on the run satisfy
   \(\sum_g\log(1+g)\le C\log n\).

Here and below all asymptotic estimates are for sufficiently
large n. The constant C may depend on \(I,A\).

For the first property put \(\theta=\tfrac12\log(p/(1-p))\)
and \(\rho=2\sqrt{p(1-p)}<1\).
At each disagreement the conditional moment of
\(\exp(\theta(b'_t-b_t))\) is \(\rho\).
Thus \(\mathbb E[e^{\theta\delta_n}\rho^{-J}]=1\).
On \(\delta_n=0\) this bounds the large-J tail exponentially,
uniformly on I. For the second, at a date t with nonzero
\(\delta_t\), agreement on g more parities implies
\[
            (3^{\delta_t}-1)T^tX+c_t\equiv0\pmod{2^g}.
\]
Since \(v_2(3^{\delta_t}-1)\le2+\log_2 n\), this prescribes
at least \(g-2-\log_2 n\) initial future input bits of the
parity tape if the right side of this bound is positive.
Use the maximal probability of such a word and sum over t.

We give details of the logarithmic cost in the third property.
Start at any stopping time t with \(\delta_t=0\) and
\(c_t\ne0\). There will be exactly \(g=v_2(c_t)\) agreements
before the next disagreement. At their end
\[
               c_{t+g}=3^q c_t/2^g,\qquad
                      q\sim\mathrm{Bin}(g,p)
\]
conditionally on the entrance history. For g large set
\(P=\lceil\log_2 g\rceil\), and read P more positions starting
at the disagreement. For fixed small \(\eta>0\), the conditional
probability, at time t, of seeing at most \(\eta P\)
disagreements in these P positions is \(O(g^{-1/4})\).
Indeed, condition on the P future input parities there,
independent of q. There are at most \(2^{H_2(\eta)P}\)
possible companion words under this restriction, with
\(H_2\) binary entropy. Each determines the residue of
\(c_{t+g}\) modulo \(2^P\) by §1. As \(c_t/2^g\) is odd
and three has order \(2^{P-2}\) modulo \(2^P\) for \(P\ge3\),
q is confined to at most one class of that modulus
\(2^{P-2}\), hence at most five values in \([0,g]\).
Each costs \(O_I(g^{-1/2})\) by the binomial maximal atom bound.
Choose \(H_2(\eta)<1/4\).

Scan successively from time zero. With nonzero grade difference
advance to just after the next disagreement or finish. With
zero grade difference and \(c_t=0\) all future bits agree.
Otherwise take the known g agreements through the next
disagreement, stopping if the horizon comes first. For bounded
g this ends that scan interval. For large g include the whole
P-position test beginning at that disagreement and resume
at its end, even if this splits an agreement run. If the test
would run beyond n, finish there. This final incomplete test
costs at most \(O(\log n)\) in the desired sum, since the last
known run costs at most \(\log(1+n)\) and \(P=O(\log n)\).

Each completed test with more than \(\eta P\) disagreements
pays for \(\log(1+g)\) and for its P positions at a constant
cost per disagreement. On any other completed test charge
\(\log(1+g)+P\) to a random cost. The preceding probability
bound gives a uniformly bounded conditional exponential
moment of this random cost for a fixed small positive
exponent, charging zero at all other scan intervals. Each
nonterminal interval contains a disagreement. By stopping the
scan after \(C_1\log n+2\) intervals, iterating the conditional
moment estimate and using exponential Markov, the total
random cost is \(O_{A,I,C_1}(\log n)\) with the required
exception. Use \(C_1\) from the first property. This pays for
all internal balanced runs since splitting a run only increases
the sum of logarithmic costs, and pieces inside the P positions
cost at most their lengths. This proves the estimate.

## 4. Localizing the frequency tests

Fix p in I. Form the mixed density on \(U=U_{n,z}\)
\[
                  F=\sum_{k=0}^n p^k(1-p)^{n-k}|P_{n,k}|^2 ,
                  \qquad \int F\,dU=1 .                          \tag{4}
\]
Take the row set \(\mathcal R\) of multiples of
\(\lceil n^{1/10}\rceil\) in \([n/4,n/2]\).
Write \(N=|\mathcal R|\asymp n^{9/10}\),
\(m=\lfloor n^{1/20}\rfloor\) and
\(w=\lceil\sqrt n\log n\rceil\). For each row i let
\[
 J_i=[\lfloor p(n-i)\rfloor-w,\lfloor p(n-i)\rfloor+w]
          \cap\mathbb Z,\qquad W=2w+1,
 \qquad S_i(x)=\sum_{j\in J_i}\cos(2\pi 2^i3^j x).
\]
For n large all j lie in \([0,n]\). Consider any fixed number
of factors from these tests, so the frequency in an exponential
expansion is
\[
             h=\sum_i 2^i H_i,\qquad
      H_i=\sum_{a=1}^{r_i}\epsilon_{ia}3^{j_{ia}},
      \quad j_{ia}\in J_i,\quad \epsilon_{ia}\in\{-1,1\},
      \qquad \sum_i r_i\le d.                                   \tag{5}
\]

For a Bernoulli-p word b of length n put \(k=q_n(b)\).
The Fourier coefficient \(\int e(hx)F(x)\,dU(x)\) is the
expectation over b of the following test. Check for a word
b' of grade k with
\[
                 D_{b'}\equiv D_b+h\pmod{2^n}.                   \tag{6}
\]
If none exists the value is zero. Otherwise it is
\(e(z(D_b+h-D_{b'})/2^n)\). Indeed the word is unique by §1
and expansion of (4) gives this formula. It can be found by
taking the companion launch \(X-3^{-k}h\) on the first n bits
and checking its grade.

We claim that up to \(O_{I,d,A}(n^{-A})\) in the expectation,
for **every** fixed \(A>0\), we may replace the test by
independent local requirements in the following deterministic
sense. At each represented row i, take
\[
                b(i)=b_{[i,i+m)},\qquad
                k_i=q_{i+m}(b)-q_i(b) .
\]
Check for a word v of length m and grade \(k_i\) satisfying
\[
                 D_v-D_{b(i)}=3^{q_{i+m}(b)-k}H_i .             \tag{7}
\]
Return one if all checks pass, otherwise zero. The right side
can be a rational number, and equality here is exact. The
dependence on global counts will be removed in §5.

In one direction (7) allows direct substitution in the
disjoint windows, giving (6) with exact equality and thus
phase one. For the other direction apply §3 to the shift
\(-3^{-k}h\), taking a union bound over the \(n+1\) possible
values of k with a sufficiently increased exception exponent.
On (6), outside this exception, divide the disagreements into
clusters by cutting between consecutive ones separated by
more than \(n^{1/100}\) positions. The runs there are balanced
by property 2, and property 3 bounds their number by a constant
depending on \(I,A\). Each cluster occupies at most
\(O(n^{1/100}\log n)\) positions by property 1.

For a cluster on \([a,b_*)\) from its first disagreement
through its last, the two words have the same grade at the
two boundaries, counting from date zero. This follows from
the balanced separating runs and the equality of final grades.
Thus its contribution to \(D_b-D_{b'}\) is
\[
             2^a3^{k-q_{b_*}(b)} C ,
\]
where C is the difference of the local digit integers,
nonzero and odd by the first disagreement. Its log magnitude
is \(O(n^{1/100}\log n)\), since either local digit integer
is at most \(3^{b_*-a}\). The displayed contributions sum to
the entire difference, as all other positions agree with equal
grades.

Apply §2 to these terms together with the terms of h, using
coefficient allowance \(n^{1/50}\). Divisibility follows from
(6). For all sufficiently large n each resulting zero group
has diameter at most \(n^{3/100}\). Every term of h is
included, and no two represented rows can occur in the same
group. No nonempty collection of cluster terms alone can sum
to zero, or even to zero modulo \(2^n\), because their
two-orders are distinct and below n. Thus **all** the clusters
belong to the zero groups with test terms.

Group these equalities by row i. A cluster assigned to i
cannot start before i, since otherwise the least two-order
in that row equality would be unique. Every such cluster
ends before \(i+m\) by the diameter and length bounds.
Consequently the companion word in \([i,i+m)\) gives (7)
for that row. Also the total congruence (6) is an equality.
This proves the claimed replacement uniformly in z.

## 5. Separating the odd counts

For a binary word u of length m and grade l put
\[
 \mathcal D(u)=
       \{3^{-l}(D_v-D_u): |v|=m,\ q_m(v)=l\}.
\]
It contains zero. Every member has absolute value at most
\(3^m\) and denominator dividing \(3^m\).
For a consecutive integer interval B of cardinality W and
\(0\le r\le d\) consider
\[
 U_r(u,B)=2^{-r}\sum_{\epsilon\in\{-1,1\}^r}
          \sum_{t\in B^r}
        \mathbf1_{\{\sum_a\epsilon_a3^{t_a}\in\mathcal D(u)\}} .
                                                                  \tag{8}
\]
In particular \(U_0=1\). If B contains \([-2m,2m]\) and m
is large enough in terms of d, then (8) does not depend on
the location of B. Denote its common value by \(U_r(u)\).
Also
\[
                       U_r(u)\ll_d m^r W^{r/2}.                   \tag{9}
\]

Here are details of both assertions. Fix the signs. Put
\(a=\lceil\log_3(2d+2)\rceil\). Sort the exponents and
divide them at every gap exceeding a. Each part has spread at
most da. A part with nonzero sum and lowest exponent t has
three-order between t and \(t+da+a\), and more precisely at
most its highest exponent plus \(\log_3 d\), by the ordinary
size bound. Hence the first nonzero part strictly determines
the three-order of the whole sum. The last nonzero part,
of lowest exponent s, has magnitude at least \(3^s\), and
all earlier terms combined have magnitude less than
\(3^s/2\). For the sum to belong to \(\mathcal D(u)\), all
exponents in nonzero parts must therefore be in
\([-m-O_d(1),m+O_d(1)]\). All other parts sum to zero and
have size at least two.

Equivalently, the set of tuples in (8) is a finite union
of the following systems. Pin a subset of the coordinates
to specific values in \([-m-O_d(1),m+O_d(1)]\) whose signed
sum belongs to \(\mathcal D(u)\), allowing the empty subset.
Partition the rest into zero sums of size at least two,
prescribing relative exponents of spread at most da within
each group. Every such system suffices for membership,
regardless of the order of the groups. The number of possible
systems is \(O_d(m^r)\), and each has at most \(W^{r/2}\)
solutions. This gives (9).

For exact independence of the location of B use
inclusion-exclusion on the union. An intersection imposes
only fixed coordinates and equations between differences of
coordinates with right sides bounded in terms of d. In each
consistent connected component all differences remain bounded
in terms of d. A component containing a fixed coordinate then
lies wholly in \([-2m,2m]\) for large m. Each other component
has a number of translations depending only on W and its
spread. This proves the assertion.

Expanding the cosines in a product and using §4, we obtain
\[
           \int\prod_i S_i^{r_i} F\,dU
        =\prod_i \mathbb E_p U_{r_i}(b(i))+O_{I,d,A}(n^{-A})
                    \qquad \left(\sum_i r_i\le d\right).          \tag{10}
\]
Indeed by (7) and (8) the interval at row i is
\(B=J_i-k+q_i(b)\). Except with probability smaller than
any fixed inverse power, for all our rows
\[
           |k-q_i(b)-p(n-i)|\le w/2
\]
by the binomial tail bound. Hence each interval contains the
required \([-2m,2m]\). Errors here and in §4 can be multiplied
by \(W^d\) by first increasing the exception exponent. The
remaining words \(b(i)\) are independent, proving (10).

Finally the common single-row mean
\(\mu=\mathbb E_p U_1(b(i))\) satisfies
\[
                        p(1-p)\le\mu\ll m .                     \tag{11}
\]
The single exponent in (8) must be between \(-m\) and m.
For the lower bound use a word beginning with 01 or 10.
Interchanging these two bits preserves its grade l and gives
\(3^{-l}(D_v-D_u)=\pm 1/3\). The factor of one half for the
sign in (8) gives (11).

## 6. Concentration and iteration

Let \(S=\sum_{i\in\mathcal R}S_i\). For every fixed positive
integer l,
\[
     \int S^{2l}\,dU\ll_l (NW)^l,\qquad
     \int (S-N\mu)^{2l}F\,dU\ll_{I,l}(Nm^2W)^l .                 \tag{12}
\]
For the first bound apply §2 directly to the \(2l\) signed
terms of the expansion. A contribution requires divisibility
by \(2^n\), so all terms belong to zero groups of diameter
\(O_l(1)\). There are at most l groups since each has size
at least two. In each group choose the first row and exponent
in \(NW\) ways. The others are then confined to a bounded
number of choices. This proves the first bound.

For the second, expand the product of \(2l\) centered row
tests, collecting identical rows. In (10) the corresponding
local factors are
\[
         \sum_{b=0}^r \binom rb (-\mu)^{r-b}\mathbb E_p U_b .
\]
They vanish at \(r=1\), and by (9), (11) have magnitude
\(O_l(m^r W^{r/2})\) in general. Thus there are at most l
distinct rows in a contributing main term, and the second
bound follows. The errors in (10) absorb any fixed powers
from expansion and summation.

Since \(m^2W/N\ll n^{-3/10}\log n\), (11), (12) and Markov
give, for any fixed A,
\[
       U\{S>N\mu/2\}+\int_{S\le N\mu/2} F\,dU\ll_{I,A}n^{-A}.
\]
Cauchy-Schwarz on the two sets and (4) give
\(\int \sqrt F\,dU\ll_{I,A}n^{-A}\) after increasing A.
For \(p=k/n\), the k-th weight in the normalized mixture
(4) is \(\binom nk p^k(1-p)^{n-k}\gg_I n^{-1/2}\).
Consequently
\[
        \sup_z\frac{\int |P_{n,k}|\,dU_{n,z}}{\sqrt{\binom nk}}
                           \ll_{I,A} n^{-A}\quad(k/n\in I).     \tag{13}
\]

To iterate, put
\[
 B_n(p)=\sum_{k=0}^n
      p^{k/2}(1-p)^{(n-k)/2}\sup_z\int |P_{n,k}|\,dU_{n,z}.
\]
Uniformly for \(p\in I\) this tends to zero by (13) applied
on a slightly larger compact set and (1) on the exponential
binomial tail. The sum of square roots of the binomial
probabilities is at most \(\sqrt{n+1}\). We have
\[
                      B_{n+t}(p)\le B_n(p)B_t(p).
\]
Indeed with nonexistent grades interpreted as zero,
\[
       P_{n+t,k}(x)=\sum_r P_{n,r}(3^{k-r}x)P_{t,k-r}(2^n x)
\]
where only \(0\le r\le k\) are used. Given \(2^n x\bmod1\)
under \(U_{n+t,z}\), the first argument in a summand is on
a shifted dyadic grid of size \(2^n\) with uniform law,
by oddness of the multiplier. The second argument itself
has law \(U_{t,z}\). The triangle inequality proves the
claim. Take a fixed block length with \(B_n(p)<1/2\)
uniformly on I, iterate, then select the term with
\(p=k/n\) at the desired full length. The same binomial atom
bound absorbs the polynomial factor in the exponential.
This proves (2).

**Finite checks.** Running `python -B check_gain.py` tests
250,952 matching pairs in (6), including the phase at
\(z=1/4\), through length ten. It also makes 261,632 carry
checks at length nine and 840 comparisons in (8) at seven
interval locations. These check finite identities and do not
test the asymptotic inputs or thresholds.

[bands]: ../bands/BANDS.md
[release]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/BIASED_RELEASE.md
[gaps]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[dyadic]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/DYADIC.md
