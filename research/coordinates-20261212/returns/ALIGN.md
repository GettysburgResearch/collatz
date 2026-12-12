# Nine aligned visits across the fourfold boundary

**PROPOSED, source-qualified written theorem.** Let a primitive
positive odd cycle have distinct states \(x_i=n_i/q\) in lowest terms,
odd numerators, denominator \(q\) prime to six and
\[
     2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1 .
\]
Write \(s=\min_i x_i\), \(p\) for the least odd period, \(A\)
for the total division exponent and \(Q=p/\gcd(p,A)\).
In particular \(q=1\) for ordinary integer cycles. Put
\(\gamma=\log_2 3\), and fix
\[
 \begin{split}
   0\le\omega\le0.093,\qquad R=4\cdot 2^\omega,\qquad
      \delta&=0.3117+0.232\omega,\\
   \lambda,\alpha\ge0,\qquad q\le s^\lambda,\qquad
      \beta_*&=(1+\lambda)\delta+\alpha<1/3 .
 \end{split}                                                        \tag{1}
\]

Along any sequence of such cycles with \(s\to\infty\), **every
block of \(Q\) consecutive odd dates** contains at least
\[
                           Q^{\,1-3\beta_*-o(1)}                       \tag{2}
\]
pairwise disjoint subintervals, each with one of these properties.

* Some visit exceeds \(R s\).
* There is a common \(u\in[s,(R/4+o(1))s]\) such that nine
  distinct states in the subinterval, divided by \(u\), equal
  the following numbers up to \(o(s^{-\alpha})\) each. Use all
  seven in the first row and one whole pair from the second.
  \[
  \begin{array}{c}
    1,\quad 4/3,\quad 3/2,\quad 16/9,\quad 8/3,\quad 32/9,\quad 4\\
    (32/27,\ 64/27)\qquad\text{or}\qquad(128/81,\ 256/81).
  \end{array}                                                       \tag{3}
  \]
  The first state of relative size 1 is \(u\) itself and the
  \(3/2\) state is its next odd successor. The \(4/3\) and \(8/3\)
  states are found one odd step before members of the same comparison
  of four columns, the \(16/9\) and \(32/9\) states two steps before,
  and the final pair three or four steps before. All nine dates
  span at most \(s^{\beta_*+o(1)}\) steps.

For instance, if an ordinary cycle stays below \(4.26s\), use
\(\omega=0.091,\lambda=\alpha=0\) since \(4.26<4\cdot2^{0.091}\).
Then there are more than \(Q^{0.0015}\) disjoint occurrences for
large \(s\). In particular the visit near \(4u/3\) must come
from the lower of the two possible dyadic levels, even though
the higher \(8u/3\) level is available. If the maximum is
\((4+o(1))s\), all the common scales in (3) can be taken
\((1+o(1))s\) with at least \(Q^{0.0649-o(1)}\) disjoint
occurrences when \(q=1,\alpha=0\). Here and below the endpoint
with vanishing width excess follows by allowing \(\omega=o(1)\)
in the proof, or by a diagonal argument.

The main new step is to look *before* a failure of two-against-two
backward propagation, including the integer heights in those rows.
The obstruction in [PR 229, SEAM](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/SEAM.md)
allows that failure even on very rare dates. We also adapt the
sign lift to three grades and use a cyclic group of order eight
in a code estimate. Compare the global separation count in
[PR 214, THREE_GRADE_SEPARATIONS](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/THREE_GRADE_SEPARATIONS.md).
The theorem still permits all these visits on the same large integer
cycle. We have no exclusion of the branch with many aligned visits.

We use the arithmetic recurrence argument of
[PR 229, PARITY_RANK](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PARITY_RANK.md)
and its [local estimate in PREFIX_SPREAD §2](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PREFIX_SPREAD.md#2-the-local-estimate),
giving the changes explicitly. The external inputs are
[Dobrowolski's lower bound on Mahler measure](https://doi.org/10.4064/aa-34-4-391-401)
and the irrationality exponent bound \(\mu(\gamma)\le3\)
stated in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).

## 1. The terminal comparison

Consider a run of \(L\le p\) consecutive states, all at most
\(R s\), starting at date zero after rotation. Write
\[
   E_j=\sum_{i<j}a_i,\quad
   v_j=E_j-j\gamma-\log_2(x_0/x_j)
      =\sum_{i<j}\log_2(1+1/(3x_i)).
\]
Then \(0\le v_j\le L/s\) on the run. For
\(\eta=s^{-\alpha}/\log_2 s\), choose integer time offsets \(i\)
with \(i\gamma-k_i\in[\theta,\theta+\eta]\) for integers \(k_i\).
Use the common calendar
\[
 \begin{split}
  D_t&=t\gamma+\theta+\log_2(x_0/(4s))+2\eta,\quad
       B_t=\lfloor D_t\rfloor,\quad\phi_t=\{D_t\},\\
  b_t&=B_{t+1}-B_t,\qquad
  c_{t,i}=2^{E_{t+i}-k_i-B_t},\qquad Z_{t,i}=c_{t,i}x_{t+i}.
 \end{split}
\]
Through all dates with the indicated states present,
\[
 \begin{split}
   Z_{t,i}&=4s\,2^{\phi_t-2\eta+(i\gamma-k_i-\theta)+v_{t+i}},\\
   2^{b_t}Z_{t+1,i}&=3Z_{t,i}+c_{t,i}.
 \end{split}                                                        \tag{4}
\]
Whenever \(L/s=o(\eta)\), every label lies between
\(4s\,2^{-2\eta}\) and \(8s\) strictly at the upper end.
Thus the tags \(c\) are in \(\{1,2,4\}\). Tag 1 requires
\(\phi_t\le\omega+2\eta\), and the native exponent
\(b_t+\log_2(c_{t+1,i}/c_{t,i})\) is positive.

Use \(N=\lceil\log_3(64 q s)\rceil+3\) consecutive departures.
The windings \(b_t\) are 1 and 2 with no adjacent ones. In general
each winding one forms a pair with its successor, with possible
tags \((2,2),(2,4),(4,4)\). At dates with
\(\phi_t\le\omega+2\eta\), which necessarily have winding one,
enlarge such a pair by the immediately **preceding** date.
The two preceding windings are both two and those rows have no
tag 1. Indeed the preceding angles are \(\phi_t+2-\gamma\)
and \(\phi_t+2(2-\gamma)\), staying below 1 and above
\(\omega+2\eta\). The next angle is \(\phi_t+\gamma-1\).
Therefore the preceding date was an unused singleton. The enlarged
blocks are disjoint. Their possible letters, in the order used later,
are
\[
  (2,1,2),(2,1,4),(2,2,2),(2,2,4),
  (2,4,4),(4,2,2),(4,2,4),(4,4,4).                                 \tag{5}
\]
Boundary cuts cost only \(O(1)\) extra symbols. One may fix those
symbols at bounded cost when comparing columns. The numbers of
binary singletons, ordinary pairs and enlarged blocks, divided
by \(N\), tend respectively to
\[
               2\gamma-3-\omega,\quad 2-\gamma-\omega,\quad\omega.    \tag{6}
\]
This follows uniformly in the initial angle by the irrational
rotation average, with a fixed small enlargement or shrinkage of
the angle interval before passing to its limit.

For an initial bound on \(L\), use fresh windows of \(N\)
departures with their endpoints, offset zero alone, resetting
the start of the run in each. The smallness needed for (4)
holds since \(N/s=o(\eta)\). There are \(O(N)\) possible
calendars and enlargement patterns as the starting angle varies,
by cutting at translates of the finitely many thresholds. A tag
word and calendar identify the initial label. Indeed a tie gives
a difference of initial numerators divisible by \(2^{\sum b_t}\),
since \(3^N\) is odd. But \(2^{\sum b_t}\ge 3^N/2>32 q s\).
The initial odd numerator is recovered by removing powers of two.
Thus (6) and distinctness imply
\[
   L\le N+(q s)^{((2\gamma-3)+(2-\gamma)\gamma+
                           \omega(2-\gamma))/\gamma+o(1)}
       \ \le\ s^{0.59}
\]
eventually. We used \(\lambda<0.07\) from (1). This justifies
(4) over the entire run.

Fix \(\beta_*<\beta<1/3\) and set \(r=\lfloor s^\beta\rfloor\).
For \(L\gg r\log^5 s\), keep \(\gg r\eta\) offsets from
\([0,r)\) in one angular interval by pigeonholing. Consider
their words at the \(N\) dates starting at \(t_*=L-r-N\).
The words are distinct by (4) and the divisibility argument.
We show in §2 that there are two **different unordered pairs**
of these words with the same tag sums at every date of this
terminal window. Fix such a comparison, with signs \(+,+,-,-\)
and with repetitions allowed within one pair. There is no common
index on the two sides by distinctness. With \(H_t\) the signed
sum of the four labels, and \(d_t\) that of the tags, (4) gives
\[
           2^{b_t}H_{t+1}=3H_t+d_t,\qquad H_{t_*}=0.                 \tag{7}
\]
The zero follows because \(qH_{t_*}\) is an integer of absolute
value \(<32qs\), divisible by \(2^{\sum b_t}\) across the window.

## 2. Cyclic labels for the eight-letter block

For an alphabet of size \(a=2,3,8\) identify its letters with
\(\mathbb Z/a\), using order (5) from 0 to 7 at \(a=8\).
For each group difference \(y\) record the number \(m_a(y)\)
of possible **actual vectors of tag differences**. It is one
at zero. At nonzero differences we may use the upper bound
\(m_a(y)\le a\) for the smaller two alphabets. For the last,
in order from \(y=0\) to 7, direct subtraction gives
\[
                 m_8=(1,5,6,5,8,5,6,5).
\]
Let \(d_a=\log_2 m_a\), using the indicated upper bounds at
2 and 3. If there were no collision of actual unordered pair
sums, every nonzero vector of actual ordered differences would
identify both words. Thus a nonzero difference in the product
group has multiplicity at most \(2^{d(y)}\) with
\(d(y)=\sum_j d_{a_j}(y_j)\).

The finite inequality [SPECTRAL §1](SPECTRAL.md#1-the-finite-inequality)
works for this \(d\). To specify the change in the test there, use
the operator with Fourier multiplier \(\sum_j(\log_2 a_j)-d(y)\).
It has nonnegative entries in the character-index basis. Indeed
the nonconstant unnormalized Fourier coefficients of \(d_8\)
at odd frequencies are \(-3\), at frequencies 2 and 6 are
\(3-2\log_2 6\), and at 4 are \(3+2\log_2 6-4\log_2 5\), all
negative. The constant contribution to the operator from a
coordinate is nonnegative since \(d_a\le\log_2 a\).
This permits the same nonnegative maximizing eigenvector on a
product of Hamming shells as in SPECTRAL §2.

In evaluating the lower bound on its Rayleigh quotient by vectors
constant on each shell, any nonzero shift of one coordinate gives
the same inner product, by permuting the nonzero letters there.
Thus in this lower bound we can replace \(d_a\) by its mean
\(\bar d_a\) over nonzero differences, times the indicator of a
nonzero difference. This amounts to averaging its nonconstant
Fourier coefficients while keeping the constant coefficient.
We obtain exactly the two alternatives of SPECTRAL (5) with
per-coordinate costs
\[
 \begin{split}
  H_a(x)&=-x\log_2(x/(a-1))-(1-x)\log_2(1-x),\\
  J_a(x)&=\tfrac12(\log_2 a+\bar d_a\tau_a(x)),\qquad
  \tau_a(x)=\frac{a-1-(a-2)x-2\sqrt{(a-1)x(1-x)}}{a}.
 \end{split}
\]
Namely, \(\log_2 M\) for the number of words is bounded by the
larger of the sums of \(H_a\) and \(J_a\), up to \(o(N)\).
An alphabet with \(o(N)\) occurrences may be fixed at cost \(o(N)\).

Use \(x_2=1/30,\ x_3=4/15\) as before and \(x_8=11/38\).
Here
\[
 H_8<1.681,\quad\tau_8<0.358,\quad
 \bar d_8=\log_2(5^4 6^2 8)/7<2.494,\quad J_8<1.947 .
\]
Use the upper costs \(0.2110,1.1034\) for \(H_2,H_3\),
and \(0.66025,1.58497\cdot1.16086/2\) for \(J_2,J_3\).
Their totals at \(\omega=0\) are each \(<0.3117\gamma\)
by [SPECTRAL](SPECTRAL.md). Increasing \(\omega\) replaces
one of each smaller alphabet by one eight-letter coordinate
per unit of \(\omega N\). On both upper totals this costs less
than \(0.232\gamma\) per unit by subtraction. Therefore
\[
                  \log_2 M\le(\delta+o(1))\log_2(q s).
\]
The packet size \(\gg r\eta\) exceeds this bound in exponent
by (1) and our choice of \(\beta\). This proves the collision.

## 3. Four dates before a failure of backward propagation

Suppose that for some \(4\le t<t_*\) we have \(H_{t+1}=0\),
\(H_t\ne0\). Reverse signs if needed to make \(H_t>0\).
Since \(q H_t\) is integral and \(3\nmid q\), (7) gives
\(H_t\in\mathbb Z\), and the same holds throughout the preceding
rows by descending induction. A row with only tags 2 and 4 has
signed tag sum in \(\{-4,-2,0,2,4\}\), so no such row can be t.
Hence \(\phi_t\le\omega+2\eta\). The four preceding windings
in reverse order are \(2,2,1,2\), and the preceding four rows
all have only tags 2 and 4. For the last two of those rows the
angles are \(\phi_t+3(2-\gamma)-1\) and
\(\phi_t+4(2-\gamma)-1\). These claims follow from
\(0\le\phi_t\le0.093+o(1)\).

On the two sides at t, let \(a,b\) count tags 1 and \(u',v'\)
count tags 2, respectively. Then
\[
             0=3H_t-3(a-b)-2(u'-v') .
\]
Thus \(u'=v'\) and \(r_0=H_t=a-b\in\{1,2\}\).
There is a 1 on the positive side and a 4 on the negative side.
For \(1\le j\le4\), let \(p_j,q_j\) be the two counts of tags
4 at \(t-j\). Each 1 must have been preceded by 2, since the
preceding winding was two. In particular \(p_1\le2-a\).
Now
\[
   4r_0=3H_{t-1}+2(p_1-q_1).
\]
Here \(-2\le p_1-q_1\le 2-r_0\). Reduction modulo three gives
\(p_1-q_1=-r_0\), so \(H_{t-1}=2r_0\). We obtain the
following consequences, keeping the exact integer differences.

* Both 2 and 4 occur at \(t-1\).
* Both occur at \(t-2\), since \(3\nmid 4H_{t-1}\).
  The equation \(8r_0=3H_{t-2}+2(p_2-q_2)\) gives
  \(H_{t-2}\in\{2,4\}\), with 6 also possible for \(r_0=2\).
* Unless \(p_3\ne q_3\), the winding-one step gives
  \(2H_{t-2}=3H_{t-3}\), forcing \(H_{t-2}=6\)
  and \(H_{t-3}=4\). In that case \(p_4\ne q_4\).
  We have both tags on the third or the fourth preceding row.

Take \(u\) to be the native state at one of the 4 tags of row t.
By (4), all labels on row t are \(4u\) up to a factor
\(2^{O(\eta)}\). The labels \(j=1,2,3,4\) dates earlier are
\(4u\) times \(4/3,16/9,32/27,128/81\) respectively up to
the same relative accuracy, by (4). Divide by the witnessed tags.
In particular the 1 at row t gives
\(u\le (R/4+o(1))s\). As \(u<1.1s\) and the successor is
at least \(s\), the next odd state from \(u\) is \((3u+1)/2\).
Together these give (3). All target factors used in (3) are distinct.
Their errors tend to zero, so the nine corresponding positions
are distinct for large \(s\). The offsets lie in \([0,r)\)
and the required dates differ from their dates at row t by at
most four backwards and one forwards. Thus the span is \(\le r+5\).


## 4. A terminal collision cannot persist throughout a long run

Here are the details connecting the previous sections to
[PARITY_RANK §§2–6](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PARITY_RANK.md).
Define
\[
        D_0=\big(\min_{1\le n\le4r}\|n\gamma\|\big)^{-1}.
\]
We show that if (3) with the estimates of §3 is absent then
\[
 L\ll \min\left\{s^{0.59},\ r(\log s)^5+
              D_0 r^3/s+(D_0^2r^4/s)^{1/3}\right\}.                 \tag{8}
\]
The run estimate itself uses only the Mahler measure input.
Suppose (8) fails along a sequence, so \(L/(r\log^5 s)\to\infty\).
The terminal collision has \(H_t=d_t=0\) for every \(4\le t<t_*\)
by (7) and §3. The six unordered pair sums from \(1,2,4\)
are all different. Thus at each such t the two multisets of
tags coincide.

Let \(i_0\) be the least of the four offsets \(i_j\), and
\(D_j=i_j-i_0,\ M_j=k_{i_j}-k_{i_0}\), keeping the four signs
\(\epsilon_j\). Write \(E\) for the time shift in polynomial
evaluations. Begin the following sequences at time 4, suppressing
this common shift:
\[
 \begin{split}
   F_z(T)&=\sum_j\epsilon_j z^{-M_j} T^{D_j},\\
   U_t(z)&=z^{E_{t+i_0}},\qquad
   Y_t=2^{E_{t+i_0}}x_{t+i_0}.
 \end{split}
\]
Then
\[
        F_z(E)U(z)=0,\qquad F_2(E)Y=0,\qquad
                  Y_{t+1}=3Y_t+U_t(2)                              \tag{9}
\]
through an interval of length \(L-O(r)\). These identities are over
Laurent polynomials in the first case and over the rationals in the
others. Any further Laurent polynomial relation \(G_z(E)U(z)=0\)
of degree \(o(L)\) transfers to \(G_2(E)Y=0\) after discarding
\(o(L)\) dates on the right. Indeed \(G_2(E)Y\) then has geometric
ratio three and is killed by \(F_2(E)\), with \(F_2(3)\ne0\)
by reduction modulo three. Here the constant term of \(F_2\) is \(\pm1\) or
\(\pm2\) and its coefficients are dyadic. Thus no single binomial
\(T^b-z^a\), \(0<b=o(L)\), can annihilate \(U(z)\) on this
interval, since its transfer and the monomial equality would force
a repeated state. A repeated index on just one side of the
collision would give such a binomial by the multiset equality.
Consequently the four offsets are distinct.

### A cubic root in place of a sign

Take a primitive cube root of unity \(\zeta\). Specialize (9)
at \(z=\zeta\). As in PARITY_RANK §3 the sequence of powers of
\(\zeta\) extends in both directions by this recurrence. Its monic
minimal polynomial \(P_0\) over \(\mathbb Q(\zeta)\) divides
\(F_\zeta\), has degree \(h\) in \([1,r]\), and has algebraic
integer coefficients since the leading coefficient of \(F_\zeta\)
is a unit. Here are the changes to the determinant argument.
The matrix of the first \(h\) length-\(h\) windows as columns
has nonzero determinant by minimality, now an Eisenstein integer
of absolute value at least one. In the basis of those columns,
every minor of the shift by \(\lfloor L/2\rfloor\) has magnitude
at most \(h^{h/2}\). Indeed it is a column replacement determinant
divided by this first determinant. All the entries used are
within the measured interval and have modulus one. Applying the
row sum bound to exterior powers as in that proof gives
\[
       \log M(P_0)\ll r\log(2r)/L=o((\log s)^{-4})
\]
for the ordinary multiplicative Mahler measure. Then
\(P_0\overline{P_0}\) is monic in \(\mathbb Z[T]\) with the
same log bound up to a factor two. Its constant term is nonzero.
By Dobrowolski's lower bound all its roots are roots of unity.

Four unit complex numbers with zero sum pair into opposites,
as is seen by fixing the midpoint of a chord. Every root of
\(P_0\) therefore has some power \(6|D_i-D_j|\) equal to 1,
since signed ratios of coefficients of \(F_\zeta\) have sixth
power 1. Its multiplicity is at most three by the four distinct
exponents and the Vandermonde determinant. Orient each pair to
put \(b_{ij}=D_j-D_i>0,\ a_{ij}=M_j-M_i\), and set
\[
        R_z(T)=\prod_{ij}(T^{6b_{ij}}-z^{6a_{ij}})^3.
\]
It follows that \(R_\zeta(E)U(\zeta)=0\) after losing \(O(r)\)
dates. This also holds at the conjugate specialization, and
at 1 by the constant sequence. The exponents of z in any one
evaluation of \(R_z(E)U(z)\) span at most
\[
                     \log_2 R +108\eta+O(L/s)<3.
\]
Indeed each of the 18 binomial factors contributes a possible
clock error of at most \(6\eta\), by the offset construction and
the expression for \(E_j\) in §1. Thus the integer exponents
occupy at most three consecutive degrees. The three
specializations recover their coefficients, giving
\(R_z(E)U(z)=0\) over Laurent polynomials.

### Ending the recurrence

The gcd argument of PARITY_RANK §5 now applies to \(F_z,R_z\).
Changing the exponent 2 to 6 in the factors of \(R_z\) only
changes the initial list of candidate roots of unity. Each
candidate root still has the form \(\xi z^\nu\) with \(\xi\)
a root of unity and \(\nu\) rational. To recall the reduction,
the gcd annihilates \(U\) by Bézout on the initial interval up to
\(O(r)\) dates. If the four points \((D_j,M_j)\) are noncollinear,
each admissible slope pairs the points on two parallel lines.
There are at most two such slopes, and at each slope the two-term
cancellation gives a covering binomial of period \(2b_{ij}\).
Those roots are simple by differentiating \(F_z\). If collinear,
substituting \(X=T z^{-\nu}\) gives an ordinary polynomial of
four terms with coefficients \(+1,+1,-1,-1\) in some order.
The factorization or opposite-pair argument in §5 gives at
most two covering binomials, each of period \(\le4r\), including
multiplicities. In either case one binomial is already excluded.
Hence the product of two, of slopes \(\lambda_1,\lambda_2\),
annihilates \(U\) and transfers to \(Y\).

The real calculation in PARITY_RANK §6 is unchanged because (9)
is in actual state values. Replace each binomial by a multiple
whose period is between \(L/20\) and \(L/10\). The product still
annihilates \(Y\) at the start. As
\(3^{-t}Y_t/Y_0=1+O(L/s)\), we get
\[
     \min(1,L|\lambda_1-\gamma|)
     \min(1,L|\lambda_2-\gamma|)\ll L/s.
\]
The rest follows as in PREFIX_SPREAD §2.
Indeed \(D_0r^3/s=o(L)\) and \(L\le s^{0.59}=o(r^2)\)
give \(D_0r/s=o(1)\). Thus every possible slope with reduced
denominator \(d\le4r\) is at distance at least
\(1/(dD_0)\gg1/s\) with ratio tending to infinity.
Neither truncation is possible and the product of the
untruncated distances to \(\gamma\) is \(O(1/(Ls))\).
Distinct slopes differ by \(\gg1/r^2\), giving
\(L\ll D_0r^3/s\), a contradiction. For a common slope
of denominator d, we get \(d\gg\sqrt{Ls}/D_0\). The two periods
are multiples of d and have least common multiple
\(\ll r^2/d\ll r^2D_0/\sqrt{Ls}=o(L)\). The square of the
binomial at that common period annihilates \(U\). Three monomials
of coefficient one in arithmetic progression coincide, so the
single binomial does too, again impossible by (9). This proves (8).

## 5. Counting disjoint occurrences

The cycle clock gives \(0<A/p-\gamma\le1/s\). Using
\(\mu(\gamma)\le3\) as in [SPECTRAL §3](SPECTRAL.md#3-transfer-to-odd-states)
gives \(Q\ge s^{1/3-o(1)}\) and \(D_0\le2Q\) eventually.
For the latter, \(4r<Q\) and all rationals of denominator \(n\)
up to \(4r\) differ from \(\gamma\) by much more than \(1/s\).
So their distance from \(\gamma\) is at least half their distance
from \(A/p\), hence at least \(1/(2nQ)\).

If \(Q\ge s\), then \(L\le Q^{0.59}\). Otherwise (8) gives
\(L\le Q^{3\beta+o(1)}\), since
\(D_0r^3/s\ll Q^{3\beta}\) and
\((D_0^2r^4/s)^{1/3}\le Q^{4\beta-1/3+o(1)}\).
Thus for fixed small \(\epsilon>0\), partition the \(Q\) dates
into consecutive blocks of \(\lceil Q^{3\beta+\epsilon}\rceil\)
dates, dropping an incomplete block. Each full block must contain
a visit above \(Rs\) or the nine visits of §3.
Taking \(\epsilon\downarrow0\) and \(\beta\downarrow\beta_*\)
by a diagonal argument proves (2), including the time span in
the second alternative. This step uses the reduced clock, and
permits arbitrary excursions outside the counted subintervals.


## 6. Kernel and finite checks

[Align.lean](Align.lean) with Lean 4.36.0 and Std verifies the
five integer height equations of §3 imply the stated variation
conditions, assuming the supplied counts and the exclusion of
a preceding 4 before 1. It also checks the eight multiplicities
and the new numerical margins in §2. Run
`lean -DwarningAsError=true Align.lean`. The printed dependencies
of `ReturnAlign.oriented` and `ReturnAlign.multiplicities` are
`propext`, `Classical.choice`, `Quot.sound`. The closed
comparisons in `ReturnAlign.constants` use no axioms.
The calendar, spectral bound, recurrence reduction, Diophantine
steps and asymptotics above are written arguments.

Run `python -B test_align.py`. This rebuilds the eight-letter list
from the positive exponent constraints. It also enumerates four
ordered paths on the departure and preceding four rows, requiring
legal tag transitions and exact integer differences back from
the terminal zero. There are 590 such positively oriented choices,
of which 40 need the fourth preceding row in the test based on
unequal counts. This is a local enumeration only, without a claim
of realizability as a closed cycle. The calendar test additionally
checks 101 low-angle origins in four nearby rational rotations.
