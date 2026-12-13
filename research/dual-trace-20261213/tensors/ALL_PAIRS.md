# Positive Hamming distance between every two ordinary tracks in a fixed band

**Shorter proof with fewer inputs.** [NO_ATOMS](NO_ATOMS.md)
proves the same separation even with arbitrary excursions between
tested dates under mean reciprocal bounds. That proof counts
integer gap defects directly and removes the Gaussian lattice
input. The argument below gives a complementary determinant
mechanism using both primes.

**PROPOSED written proof, using an external lattice theorem.**
Fix \(C\ge1,\ a>0\). Take two paths of positive odd integers in \([S,CS]\)
on dates \(0\le t\le N\), with
\[
       2^{a_t}x_{t+1}=3x_t+1,\qquad
       2^{a'_t}y_{t+1}=3y_t+1,\qquad a_t,a'_t\ge1 .
\]
Suppose \(N\ge S^a\) and \(x_t\ne y_t\) on these dates. Then for
all sufficiently large S,
\[
          \boxed{\quad\#\{0\le t<N:a_t\ne a'_t\}
                                \ \ge\ c(C,a)N,\qquad c(C,a)>0.\quad} \tag{1}
\]

In particular **every nontrivial shift of a primitive positive odd
cycle at any fixed spread** has a positive fraction of different
native valuations. The constant for cycles can depend just on the
spread bound. For period p and minimum S, multiplication gives
\(\|p\log_2 3\|\ll p/S\), where the norm is distance to integers.
By irrationality p tends to infinity with S. The finite type used
below gives \(p\ge S^{1/55}\) eventually, so (1) applies to a lap.
All the odd states in a primitive lap are distinct.

Compare [EightShifts](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/EightShifts.md)
for cycles of spread below eight and
[ManyTracks](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/ManyTracks.md)
for high-order shifts at arbitrary fixed spread. The all-pairs
estimate in [SPARSE_COMPARISONS](SPARSE_COMPARISONS.md) has a
loss of \(\log\log S\). Here we remove that loss. The proof also
gives a way to use moving real phases together with exact
divisibility at **both** 2 and 3.

The inputs are as follows.

* Write \(\gamma=\log_2 3\). We use \(\|j\gamma\|\ge j^{-53}\)
  for large j as in
  [LOG](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).
  Any fixed finite type works by changing the exponents.
* We use [Letwin, Reis and Rothvoss, *Strongly log-concave measures
  and lattices*, Corollary 4.4, (4.6)](https://arxiv.org/pdf/2610.29238v2#page=19).
  Its precise use is in Section 3. This is an external preprint
  result. The argument here has no dependence on a sharp irrationality
  exponent for \(\log_2 3\).

## Outline

A hypothetical failure gives two lifted paths whose forcing terms
have a ratio u that changes on \(o(N)\) dates. Many short windows
share a calendar and the same sequence of ratios. On a constant-u
run, the combination \(Y-uX\) evolves homogeneously. Thus the
integer boundary states of a window lie in a lattice. We use
high additive moments to produce almost S distinct lattice points
in a thin region even from a very short interval of starts.

This gives a sublattice of small determinant after rescaling.
Before rescaling, its integer basis has small minors and its span
contains a vector evolving homogeneously in **both** coordinates.
Record one row for \(Y-uX\) per run. Independent rows have powers
of two from the forward equation. Dependent rows carry powers of
three in the indices by which they enlarge the lattice of later
rows. These factors occur together in one small minor, forcing
nearly the whole window to have a single ratio. Finally a scalar
argument excludes this concentration.

## 1. A common calendar

If (1) fails along a sequence, we may restrict to intervals of
length \(N=\lfloor S^\alpha\rfloor\), with
\(0<\alpha<\min(a,1/60)\) fixed, still having \(o(N)\) differences.
Indeed take a partition into such intervals and a negligible remainder,
then choose a full interval with at most the average fraction.
Restart the clock there. All little-oh terms below refer to the
sequence \(S\to\infty\), unless otherwise indicated.

Put \(B_t=\lfloor t\gamma\rfloor,\ b_t=B_{t+1}-B_t\). Define
\[
  g_t=g_0+\sum_{s<t}a_s-B_t,\quad X_t=2^{g_t}x_t,
  \qquad h_t=h_0+\sum_{s<t}a'_s-B_t,\quad Y_t=2^{h_t}y_t.
\]
Choose \(g_0=h_0=\lceil\log_2 C\rceil\). Since
\[
           X_t=2^{\{t\gamma\}}X_0
                          \prod_{s<t}(1+1/(3x_s)),
\]
and similarly for Y, all grades lie in \([0,G]\) for a fixed
integer G depending only on C. In particular \(X_t,Y_t\asymp S\).
We have
\[
 \begin{split}
  2^{b_t}(X_{t+1},Y_{t+1})&=3(X_t,Y_t)+2^{g_t}(1,u_t),\\
  u_t&=2^{h_t-g_t}\in\mathcal U=\{2^j:-G\le j\le G\}.             \tag{2}
 \end{split}
\]
The tape \(u_t\) changes \(o(N)\) times, since each change uses a
different native valuation. Calendar words \(b\) of length n occur
in at most \(n+1\) versions by the cuts in the starting rotation
phase. On every interval of l steps the multiplier
\(A=3^l2^{-\sum b}\) lies between \(1/2\) and 2. Thus the state
at the end of that interval equals A times the initial state plus
\(O_C(l)\) in each coordinate. In particular over an interval of H
starts, with \(\lambda=Y/X\) at its left endpoint,
\[
                         Y_t-\lambda X_t=O_C(H).                  \tag{3}
\]

## 2. Large sumsets of any numerous set of starts

Fix \(0<\eta<\alpha\) and an interval I of
\(H=\lfloor S^\eta\rfloor\) starts. For \(E\subseteq I\) with
\(|E|\ge H S^{-o(1)}\), there is a **fixed** positive integer m
depending on \(\eta,C\) such that
\[
        \#\{X_{t_1}+\cdots+X_{t_m}: t_i\in E\}
                             \ \ge\ S^{1-\eta}.                    \tag{4}
\]
Repetitions are allowed.

Here are the Fourier details. With \(e(z)=\exp(2\pi\mathrm i z)\),
there exists \(\sigma>0\) such that
\[
  \mu(k)=H^{-1}\sum_{t\in I}e(kX_t/S),\qquad
  |\mu(k)|\ll S^{-\sigma}
          \quad\left(S^{\eta/8}\le |k|\le S^{1-\eta/8}\right).     \tag{5}
\]
Use the power range (7) in [SPARSE_COMPARISONS](SPARSE_COMPARISONS.md)
Section 1 with bounded errors. More explicitly, partition I
successively into blocks of length \(\lfloor X_t^\tau\rfloor\)
at their left endpoints with fixed \(0<\tau<\eta/10\), discarding a
final remainder of relative size \(O(S^{\tau-\eta})\).
Within each block the multiplier for the shift from s to \(s+l\)
is \(2^{\{(s+l)\gamma\}-\{s\gamma\}}\) and the error is \(O_C(l)\)
by (2), so (4) of that note holds with its error parameter 1.
Take its final-range parameter smaller than \(\eta/32\) and its
lower-power exponent smaller than \(\eta/16\). Then the modulus
\(S/|k|\) lies throughout the power range since \(X_t\asymp S\).
This proves (5).

For two independent m-tuples of uniform dates from I, bound the
probability of equality of their X sums by averaging the nonnegative
kernel
\[
        \frac1{Q^2}\left|\sum_{j=0}^{Q-1}e(jz)\right|^2,\qquad
               Q=\lfloor S^{1-\eta/8}\rfloor ,
\]
at the difference divided by S. The result is at most
\[
      \frac1Q\sum_{|k|<Q}|\mu(k)|^{2m}
                     \ll S^{-1+\eta/4}+S^{-2m\sigma}.
\]
Take \(2m\sigma>1\). Restricting both tuples to E costs a factor
\((H/|E|)^{2m}=S^{o(1)}\). Cauchy–Schwarz now gives (4).
This use of a positive majorant avoids requiring Fourier decay on E.

## 3. A lattice counting input

For any lattice L of rank D in Euclidean space and any fixed R,
\[
   \#\{v\in L: |v|_2\le R\sqrt D\}
     \ \le\ K_R^D\,(\min_{\Gamma\subseteq L}\det\Gamma)^{-1},      \tag{6}
\]
where sublattices of every rank are allowed and the zero lattice
has determinant one. The form \(K_R^D\) matters here. A loss such
as \(D!\) would leave a gap for slowly vanishing mismatch density.

For completeness let \(\rho(L)=\sum_{v\in L}\exp(-\pi |v|_2^2)\).
A lattice is weakly stable if every sublattice has determinant at
least one. Corollary 4.4 (4.6) cited above, at scale 1 in the span
of a weakly stable lattice of rank r, gives
\(\rho\le (1-\exp(-1/(2e)))^{-r}\) with e here Euler's number.

Take a minimizing \(\Gamma\) in (6). Such a lattice exists by
discreteness of the integer exterior powers, and is primitive since
otherwise saturation decreases the determinant. Both the orthogonal
projection of L off the span of \(\Gamma\) and the dual
\(\Gamma^*\) in its span are weakly stable. For the first assertion,
lift a sublattice and adjoin \(\Gamma\), multiplying its projected
determinant by \(\det\Gamma\). For the second, a primitive sublattice
of \(\Gamma^*\) has determinant \(\det\Gamma_0/\det\Gamma\) where
\(\Gamma_0\) is its annihilator in \(\Gamma\). Indeed its dual is
the orthogonal projection of \(\Gamma\) to its span, by extending a
primitive basis. Nonprimitive sublattices only increase the determinant.

Gaussian mass on any translate of \(\Gamma\) in its span is bounded
by \(\rho(\Gamma)\) by Poisson summation, since the transformed
Gaussian is nonnegative. Summing over the projected lattice and
using \(\rho(\Gamma)=\rho(\Gamma^*)/\det\Gamma\) therefore gives
\(\rho(L)\le (1-\exp(-1/(2e)))^{-D}/\det\Gamma\). The counted
points each contribute at least \(\exp(-\pi R^2D)\), proving (6).

## 4. Windows with a shared ratio tape

Use windows of length \(n=\lfloor(\log_3 S)/8\rfloor\).
Suppose E as in (4) has the same calendar word and ratio tape
of length n at every start. Suppose also that the tape has
\(k=o(n)\) maximal constant runs. We will prove
\[
        n-\max_{u\in\mathcal U}\#\{j<n:u_j=u\}
                                  \le (2\eta+o(1))\log_3 S         \tag{7}
\]
in window notation.

Number the runs \(i=0,\ldots,k-1\) and write
\[
  0=t_0<t_1<\cdots<t_k=n,\quad l_i=t_{i+1}-t_i,\quad
  w_i=u_{t_i},\quad P_i=2^{\sum_{j=t_i}^{t_{i+1}-1}b_j},\quad
  A_i=3^{l_i}/P_i .
\]
In this section the calendar and tape are indexed from zero at
the window start. We have
\[
 \tfrac12 3^{l_i}\le P_i\le2\cdot3^{l_i},\qquad
 \prod_i P_i\le 2\cdot3^n,\qquad
                  \prod_i l_i\le(n/k)^k=S^{o(1)}.                \tag{8}
\]

### 4.1. A small integer sublattice containing a homogeneous direction in its span

For a vector \(z=(z_i)_{i=0}^k,\ z_i=(p_i,q_i)\), write
\[
           D_i(z)=2^G(q_i-w_i p_i),\qquad
           D_i^+(z)=2^G(q_{i+1}-w_i p_{i+1}).
\]
Let \(\Lambda\) be the lattice of **all integer vectors** satisfying
\[
                    P_i D_i^+(z)=3^{l_i}D_i(z),\qquad i<k.       \tag{9}
\]
In particular \(P_i\mid D_i(z)\). Each actual boundary vector
\(((X_{s+t_i},Y_{s+t_i}))_{i=0}^k\) for \(s\in E\) belongs to
\(\Lambda\) by (2).

Apply the invertible real linear map
\[
           Tz=\left(\frac{p_0}{S},\frac{q_0-\lambda p_0}{H},
                      \left(\frac{z_{i+1}-A_i z_i}{l_i}
                                                   \right)_{i<k}\right)
\]
with \(\lambda\) from (3). Each of the indicated boundary vectors
is sent to coordinates \(O_C(1)\). By (4), sums of m such vectors
give at least \(S^{1-\eta}\) distinct points in \(T\Lambda\) with
coordinates bounded in terms of \(C,\eta\). Its rank is at least
\(k+2\) since (9) has k rational rows in \(2k+2\) variables.
Use (6), noting \(k=o(\log S)\), to obtain a positive-rank
sublattice \(\Gamma\subseteq T\Lambda\) satisfying
\[
                         \det\Gamma\le S^{-1+\eta+o(1)}.          \tag{10}
\]
Let B be the integer matrix whose columns are the preimages under T
of any lattice basis of \(\Gamma\), and let d be its column count.
Two consequences of (10) will be used together.

**Small minors.** Every d-row minor of B has absolute value
at most \(S^{2\eta+o(1)}\). To check this, every square minor
of \(T^{-1}\) is bounded by \(S H\, K_C^{k+1}\prod_i l_i^2\).
Indeed first recover \(z_0\) by the two-dimensional initial map
with columns \(S(1,\lambda)\) and \(H(0,1)\), and multiply each
pair of subsequent inputs by \(l_i\). Reconstruction in each
coordinate then uses the triangular matrix
\[
                    1_{j\le i} L_i/L_j,\qquad
       L_i=\prod_{v<i} A_v\in[1/2,2]\quad(0\le i,j\le k).
\]
The unscaled matrix \(1_{j\le i}\) has minors \(0,\pm1\), as seen
by taking consecutive row differences in a selected submatrix.
The diagonal rescalings and the two-coordinate product thus cost
at most a constant to the power \(O(k+1)\), including expansion
by Cauchy–Binet. Each d-row minor of TB is bounded by
\(\det\Gamma\). Apply Cauchy–Binet to \(B=T^{-1}(TB)\), with
at most \(2^{2k+2}\) terms, and use (8) and (10).

**An exact homogeneous vector.** Restrict TB to its increment
rows \((z_{i+1}-A_i z_i)/l_i\). Each d-row minor has denominator
dividing \(\prod_i(l_i P_i)^2\), hence at most \(S^{1/4+o(1)}\)
by (8). Its absolute value is at most (10), so every such minor
vanishes. Consequently for some nonzero rational vector c,
\(z=Bc\ne0\) satisfies
\[
                         z_i=L_i(p_0,q_0)\qquad(0\le i\le k).      \tag{11}
\]
Here and below (11) is a direction in the span of an integer
lattice. It is not asserted to be an actual trajectory.

### 4.2. One minor pays for the independent and dependent runs

Rescale c so \(p_0,q_0\) are coprime integers. Discard at most
one value of \(w\in\mathcal U\) so that for all others
\[
              0\le v_3(2^G(q_0-wp_0))\le K_G
\]
for a fixed \(K_G\). Indeed if \(3\mid p_0\) all valuations are
zero, and otherwise take \(K_G\) at least the maximum 3-adic
valuation of the nonzero differences of distinct slopes. Two
values exceeding it, counting a zero argument as infinite, would
contradict the valuation of their difference. Let U be the runs
with undiscarded slopes and put \(d_i=D_i(B)\), an integer row of
length d. Then
\[
             P_i\mid d_i\ \text{entrywise},\qquad
                  t_i\le v_3(d_i c)\le t_i+K_G\quad(i\in U).      \tag{12}
\]
The latter follows from (11) and \(v_3(L_i)=t_i\).

Process U in reverse time order. Select a row whenever it is
independent over the rationals of all later rows in U. Write J
for the selected indices. For a dependent row let \(m_i\) be the
least positive integer such that \(m_i d_i\) belongs to the integer
span of the later rows in U. Evaluate such a relation on c.
Every term on its right has 3-adic valuation at least
\(t_i+l_i\), so
\[
                        v_3(m_i)\ge l_i-K_G.                     \tag{13}
\]
This also handles skipped runs between two indices in U.

Let \(r=|J|\). Take a nonzero r-column minor M of the rows in J,
using determinant one if \(r=0\). Then
\[
                   \prod_{i\in U\setminus J}m_i\mid |M|.
\]
Indeed the product is the index of the lattice generated by
the selected rows in that generated by all U rows. At an
independent step both acquire the same new direct summand. At a
dependent step the second enlarges by the cyclic index \(m_i\).
Projection onto the chosen columns is injective on the row span
and the image of the selected rows has index \(|M|\) in
\(\mathbb Z^r\). Also \(\prod_{i\in J}P_i\mid |M|\) by (12).
Taking just the powers of three in (13) and the powers of two
in (12) gives the lower bound
\[
                       |M|\ \ge\ 3^{\sum_{i\in U}l_i-O_G(k)}.      \tag{14}
\]

We must justify an upper bound for this possibly **lower-order**
minor. The small-minor conclusion above was for maximal minors of
B. Use instead the gcd of the nonzero r-column minors on the rows
in J. Both divisibilities hold for every such minor, so (14) holds
for that gcd as well. Complete these r rows to d independent rows
by adjoining ordinary rows of B. The resulting nonzero determinant
is divisible by the gcd by Laplace expansion. On the other hand
it is bounded by \(S^{2\eta+o(1)}\) since each selected row
combines just two rows of B with bounded integer coefficients,
and \(k=o(\log S)\). This proves
\(\sum_{i\in U} l_i\le (2\eta+o(1))\log_3 S\), as required for (7).

## 5. From one window to one global slope

For **every** fixed \(\epsilon>0\), all but \(o(N)\) starts of
length-n windows have a value of u occupying at least
\((1-\epsilon)n\) dates. Otherwise take a positive fraction of
counterexamples and choose \(\eta>0\) smaller than both
\(\alpha\) and \(\epsilon/32\). All but \(o(N)\) starts have
\(o(n)\) tape changes inside the window, by averaging with a slowly
vanishing cutoff. Partition the starts into intervals of length H
as in Section 2 and choose a full interval containing a positive
fraction of counterexamples with few changes. The calendar has at
most \(n+1\) choices and the ratio tape with \(o(n)\) changes has
\(\exp(o(n))=S^{o(1)}\) choices by the binomial count on a fixed
alphabet. One class E therefore meets all the hypotheses of
Section 4. This contradicts (7) since \(n\sim(\log_3 S)/8\).

Choose a cutoff \(\epsilon_S\to0\) slowly enough that the preceding
conclusion holds with \(\epsilon_S\). It still holds, with an
\(o(1)\) exceptional fraction and \(o(1)\) impurity, for windows
of length
\[
                        n_*=\lceil\log_3 S\rceil+C_0
\]
with any fixed positive integer \(C_0\). Indeed cover such a window
by a fixed bounded number of length-n windows, with consecutive
overlap at least \(\lfloor n/2\rfloor\). Outside \(o(N)\) bad
starts all are good, so their dominant slopes agree on account
of the overlap.

For any \(w\in\mathcal U\) consider the scalar sequence
\[
 \begin{split}
      F_t &=2^G(Y_t-wX_t),\\
             2^{b_t} F_{t+1}&=3F_t+f_t,\qquad
                  f_t=2^{G+g_t}(u_t-w).                          \tag{15}
 \end{split}
\]
All entries are integers, \(|F_t|\ll_C S\) and f belongs to a
fixed finite alphabet. We have \(F_t\ne0\) by oddness and the
nonmerger hypothesis. On length-\(n_*\) windows dominated by w,
the forcing is supported on \(o(n_*)\) positions. There are
\(S^{o(1)}\) possibilities for the calendar and forcing words.
Each pair of words determines the initial scalar uniquely when
\(C_0\) is sufficiently large. Indeed a difference between two
possible initial values is divisible by \(2^{\sum b}\ge3^{n_*}/2\)
by (15), which exceeds twice the height bound.

Pass to a subsequence with \(Y_0/X_0\to\lambda_*\). By (3) over
the whole record \(Y_t/X_t\to\lambda_*\) uniformly. For any
\(w\ne\lambda_*\), (15) has \(|F_t|\asymp S\) and all its values
are distinct. A repeat at lag \(j\le N\) would imply
\[
       |1-3^j2^{-\sum b}|\ll j/S,\qquad
                           \|j\gamma\|\ll j/S.
\]
This contradicts finite type for large S by \(\alpha<1/60\),
also excluding bounded j by irrationality. Hence only \(S^{o(1)}\)
windows can be dominated by each such w. The finite alphabet and
the preceding coverage force \(\lambda_*\in\mathcal U\), and
all but \(o(N)\) windows are dominated by \(\lambda_*\).
Averaging their impurities, counting each interior date \(n_*\)
times, now gives
\[
                      \#\{t<N:u_t\ne\lambda_*\}=o(N).             \tag{16}
\]

## 6. A nonzero scalar cannot have this sparse forcing

Take \(w=\lambda_*\) in (15). We include the local argument,
related to Section 1 of [EightShifts](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/EightShifts.md).
For every fixed A the number of dates with \(|F_t|\le A\) is
\(o(N)\). Indeed at such a date a run of l subsequent zero
forcings requires \(2^l\mid F_t\), so it has bounded length.
Charge to the next nonzero forcing or the end, using (16).
We can therefore take \(A=A_S\to\infty\) slowly and still discard
only \(o(N)\) small dates.

Choose \(0<\beta<\alpha\). Partition greedily, discarding a singleton
at a small starting date. Otherwise with \(U=|F_t|\) take a block
of \(T=\lfloor U^\beta\rfloor\) departures. A final remainder has
size \(O_C(S^\beta)=o(N)\). Some full block must have \(o(T)\)
nonzero forcings by (16). On it all magnitudes are comparable to U,
since the cumulative multipliers are in \([1/2,2]\) and the error is
\(O_C(T)=o(U)\). They have distinct **signed** values by the same
repeat argument as in Section 5 with U in place of S.

Take \(l=\lceil\log_3 U\rceil+C_1\) with a sufficiently large fixed
integer \(C_1\). Almost all length-l subwindows in this block have
\(o(l)\) nonzero forcings by averaging. The calendar and forcing
words on them have only \(U^{o(1)}\) possibilities and determine
the initial signed scalar by divisibility, exactly as above.
This contradicts having \((1-o(1))T\) different starts. This proves
(1).

**First gap towards Collatz.** Uniform positive Hamming distance
allows many different valuation words in a fixed band. We have
not excluded such a cycle, nor an orbit without a fixed upper
spread bound.

## Finite controls

Run `python3 -B check_all_pairs.py` and
`lean -DwarningAsError=true AllPairs.lean` with Lean 4.36.0 and
Std. The proof of (1), including its analytic and lattice inputs,
is written. The finite checks focus on the two divisibilities
in Section 4 and on the role of dependent rows.
