# The remaining period range

**PROPOSED, 12–13 December 2026.** We use positive odd paths
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. A primitive odd cycle of
minimum s and period p has $0<p^{-1}\sum_i a_i-\log_2 3\ll1/s$.
The bound $p\ge s^{1/3-o(1)}$ would follow from the separate,
unverified exponent-three result in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
Our starting point is [the cycle program](../cycles/README.md).
Neither a period lower bound strong enough for its present
upper estimates nor a general exclusion has been established here.

* [TWO_WINDOWS](TWO_WINDOWS.md) takes two disjoint windows on
  a path with $M\ge s^{1/3-o(1)}$ distinct states and $o(M)$ at or
  above $4s$. In any specified mechanical calendar, two copies of
  the same Fourier mask have a large correlation at **each**
  near-return lag of order $\log s$ in the indicated range.
  The lower mean exceeds the independent average by a factor
  $s^{0.0379-o(1)}$ at one choice of lengths. A single sharp
  upper bound at one such lag would exclude these paths. The
  unweighted count uses the classical Subspace Theorem. For
  the inherited complete mean certificate see
  [RECIPROCITY](../cycles/RECIPROCITY.md) and its integer tests.

* [PERIOD](PERIOD.md) sharpens the period upper exponent under
  $\#\{i:x_i\ge4s\}=o(p)$ from $0.38997$ to **$0.38887$**.
  This uses eight nested differences on disjoint sets of positions
  and carries the fourth moments across the rotation calendar
  with a finite positive operator. The integer comparisons can
  be run locally with Python 3.10 or newer and assertions enabled.

~~~sh
python3 -B check_period.py
~~~

* [RISES](RISES.md) applies the carry transfer to pairs of opposite
  words across five nested differences. With the same fourfold
  hypothesis and the additional premise $p\ge s^{1/3-o(1)}$ it
  gives $0.00743<\liminf f\le\limsup f<0.17562$ for the frequency
  f of dividing by exactly eight. Without the additional premise,
  if $f=o(1)$ the upper period exponent is **$0.31161$**.
  Its integer certificate uses the same Python requirements.

~~~sh
python3 -B check_rises.py
~~~

* [SHORT_SECOND](SHORT_SECOND.md) bounds the mean square of the
  unweighted Fourier mask on **every** interval of length
  $\asymp Q^{0.575}$ by $O(Q^{0.5747})$. This removes the
  diagonal alternative from a variant of the rank test for
  cycles staying strictly below $4s$, under $s\le p^{3+o(1)}$.
  The weighted incidence mean must exceed the independent
  full-period mean by a factor $Q^{0.003-o(1)}$. A rational
  product-set estimate controls the count of incidences.
  The test uses the same Python requirements.

~~~sh
python3 -B check_short_second.py
~~~

* [GRAPH](GRAPH.md) gives **cliques of logarithmic size** in
  every set of at least $s^{0.33325}$ dates of a distinct segment
  in $[s,4s)$. Every edge difference recurs on at least $s^{0.0145}$
  pairs of disjoint windows of radius $\lfloor s^{0.005}\rfloor$,
  with identical differences throughout. The proof lowers the
  signed entropy cost to 0.8057 and applies the estimate on
  arbitrary subsets. The certificate has the same Python
  requirements.

~~~sh
python3 -B check_graph.py
~~~

* [NEAR_RANK](NEAR_RANK.md) proves short first mean exponents
  **0.2229** on length $Q^{23/40}$ and **0.2304** on
  $Q^{29/54}$. The strict fourfold hypothesis with
  $s\le p^{3+o(1)}$ forces large mean square for logarithmic
  Fourier sums at nonzero multiples of p with a continuous
  shift. Under $s\le p^{23/8+o(1)}$ the test also holds
  without the shift and with all coefficients replaced by
  their magnitudes. In this latter test even the square of
  the actual short first sum is too small to account for
  the excess. The certificate uses the same Python requirements
  and imports the root bounds in ../cycles/check_wiener.py.

~~~sh
python3 -B check_near_rank.py
~~~

* [PROJECTED](PROJECTED.md) improves the period upper exponent
  of PERIOD from $0.38887$ to **$0.38344$** under the same
  hypothesis. A collision argument from [BALANCE](../tensor/BALANCE.md)
  uses a single prescribed piece to bound the number of possible
  lists of integer carries. The proof uses the Subspace Theorem
  input of PR 234. The certificate imports check_period.py and
  has the same Python requirements.

~~~sh
python3 -B check_projected.py
~~~

* [CLIQUES](CLIQUES.md) turns the logarithmic clique of GRAPH
  into one of size **$\lfloor s^{0.00018}\rfloor$**, with at least
  $s^{0.0155}$ common partners. In any set of at least
  $s^{0.33325}$ dates, the $\ge s^{0.0145}$ repetitions per
  edge can now be taken in that set, still with disjoint windows
  of radius $\lfloor s^{0.005}\rfloor$. The projected fifth
  moment gives signed entropy cost $0.7695$, then a geometric
  argument controls all low-agreement pairs at once. The
  certificate uses the same Python requirements.

~~~sh
python3 -B check_cliques.py
~~~

* [CUBES](CUBES.md) improves the factor $4/5$ of FREQUENCIES
  for **arbitrary block alphabets** to **0.7877**. This
  uses all vertices of the cubes generated by successive
  differences, and a new mixed-face estimate on finite groups.
  In [WEDGE](../cycles/WEDGE.md) the upper exponent for
  having any near-rational partner consequently falls below
  $0.3281$. The polynomial and rational checks are standalone.

~~~sh
python3 -B check_cubes.py
~~~

* [CUBE_RISES](CUBE_RISES.md) counts rises across **all cube
  vertices** to improve the exponent at $f=o(1)$ to $0.30221$.
  Under the same additional lower premise as RISES the permitted
  limiting frequencies of valuation three now lie strictly
  between **0.0105 and 0.17119**. Its certificate imports
  the PERIOD, PROJECTED and RISES routines and uses Python
  3.10 or newer with assertions enabled.

~~~sh
python3 -B check_cube_rises.py
~~~

* [OCCUPANCY](OCCUPANCY.md) uses phase-dependent scores in
  the projected count. Under the same additional period premise,
  the scaled error **$s(\sum_i a_i/p-\log_2 3)$** has all its
  limiting values in **$(0.2169,0.2946)$**. It also gives
  separate frequency bounds near the floor and above $3s$.
  The certificate has the same Python requirements.

~~~sh
python3 -B check_occupancy.py
~~~

* [CLEAN](CLEAN.md) combines CLIQUES, CUBES, CUBE_RISES and
  OCCUPANCY. The polynomial cliques, their common partners and
  the edge copies can all pass the frequency and near-rational
  partner tests at **every** relative date of their windows.
  In particular the valuation-three rate lies in
  $(0.0075,0.176)$ on each indicated logarithmic interval.
  [RECTANGLES](../cycles/RECTANGLES.md) then gives a uniform
  bound on large gcd occurrences across any two such windows
  at logarithmic scale. This written corollary uses only the
  preceding certificates and no period hypothesis.
