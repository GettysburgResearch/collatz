# Harmonic mass and the ternary density

**PROPOSED written arguments. The Collatz conjecture remains open.**
Use \(T(2x)=x,\ T(2x+1)=3x+2\), \(q_n(x)\) the number of odd inputs
on the first n steps, and \(\nu=\tfrac12\log(4/3)\).
Write \(d_E\) for the logarithmic density of starts never reaching 1.
The proofs below give existence and strict positivity if any such
start exists. No Lean verification is claimed here.

* [Adjacent ternary counts](SQUARE.md) give a nonnegative
  rational test. For each length n and grade k count the binary
  words with k ones ending at each ternary address y by the
  modular rule of [TRIT](TRIT.md). Multiply each count by
  \(3^k/(2^n y)\). The sum of squared differences of these
  values at k and \(k+1\), over \(0\le k\le n,\ 1\le y\le3^k\),
  tends to a finite limit positive exactly in case of escape.
  At grade separation \(h\to\infty,\ h=o(\sqrt n)\) the sum
  divided by h measures the sum of the squared component masses.
  [The energy balance](BRANCHES.md) shows absolute summability
  of the loss and cross terms separately in the full-grid update.
  [The critical power](ENERGY.md) recovers the sum of the
  \(3/2\)-powers of component masses using only adjacent grades.
* [The largest ternary increment](INCREMENTS.md) gives a
  nonnegative test for escape. Let \(W_j\) be the density of the
  ordinary geometric-gap law modulo \(3^j\).
  The supremum over odd positive y of
  \((W_{j+1}(y)-W_j(y))/y\) converges and is positive exactly
  in case of escape. Each **fixed** address tends to zero
  unconditionally. The same holds for rows built with a finite
  two-branch recursion, now over all positive y.
* [One central ternary grid](TRIT.md) detects escape using just
  modular arithmetic. Read each binary word with m ones and m
  zeros from left to right, starting at zero and applying
  \(r\mapsto(3^b r+b)/2\bmod3^m\) for each bit b. Use the
  least positive output r. The sum of \((-1)^{r+1}/r\)
  multiplied by \((3/4)^m\) converges. Its limit is positive
  exactly in case of escape.
* [Synchronized families](FIBRES.md) bounds the mass of all starts in
  one escaping component that coalesce on the same date with
  equal odd counts. Their total reciprocal mass is at most
  \(O(d(md)^{-\eta})\), with d the component density,
  m its minimum and \(\eta=0.06500\) using [BIAS](../slopes/BIAS.md).
  The same saving applies to adjacent grade energy relative to
  \(d^2\). [Pointwise bounds](TARGET.md) give a power saving
  exceeding 0.1257 in the least ancestor for each single grade
  and each single increment at any nonperiodic target.
* [First visits](FIRST.md) extends these pointwise estimates
  to first arrivals at **every** target. It also proves a
  uniform positive lower bound for the stationary row \(h(y)\)
  on periodic points and counts the escaping components above
  any prescribed density threshold by a finite sum.
  There is no effective cutoff on the support of that sum.
* [Short suffix](SHORT_SUFFIX.md) reduces convergence to a
  conditional probability tending to zero along a subsequence.
  Only the odd count in a second block of arbitrarily slowly
  growing length is needed after conditioning on the central
  grade, a window of inputs and exclusion of the standard pair.
* [Two parity blocks](BALLOT.md) gives an exact positive limit.
  For even n let \(R=(4/3)^{n/2}\) and \(d=\lceil n^{2/3}\rceil\).
  On \(R2^{-d}<x\le R2^d\) retain \(q_n(x)=n/2\) and
  \(2q_{n+h}(x)>n+h\) for **every** \(1\le h\le n\).
  The reciprocal sum tends to \(\nu d_E\). Its part above \(2R\)
  detects escape and the rest detects extra cycles. The same
  theorem holds with infinite continuation. A second version
  tests the full binary period with a small additional margin.
* [The central profile](PROFILE.md) gives a signed test on just the
  first block. On the same central grade sum
  \((2(T^nx\bmod2)-1)/x\) for \(x\le2^n,\ T^nx>2\).
  Its limit is \(\nu d_E=\nu-\lim_n\sum_{T^n x=4}1/x\).
  Cutting this sum at \(x=2^{n+1}/3^{\lfloor n/2\rfloor}\)
  separates extra cycles below from escapes above. Unsigned variants
  have explicit baseline and gap bounds, including an escape test
  using just the grade and two numerical cutoffs.
* [The signed current](CURRENT.md) uses a telescoping binomial tail
  to give limits on every single grade well above the center up
  to slope \(\log2/\log(10/3)\). One grade at \(\lceil n\log_3 2\rceil\)
  isolates escape. This note connects the results to prior work,
  including the harmonic limit at 4.
* [A moving target](SHELL.md) isolates escape at one exact date.
  Take \(m=\lfloor\log_2 X\rfloor\) and retain
  \(B_X=[X,2X)\cap T^m([1,X))\) on integers. The reciprocal mass
  of all starts first hitting this explicit sparse set at date X
  tends to \(\nu d_\infty\), uniformly also at every later date.
  It maximizes the limiting time-averaged mass among arbitrary
  targets of size \(o(X)\) in this shell.
* [One extra trit](TAO.md) gives the required joint comparison and
  positive inverse family, specializing earlier arguments. The external
  analytic input is [Tao, arXiv:1909.03562v7](https://arxiv.org/pdf/1909.03562v7),
  Proposition 7.3.

The missing estimate in each of the first three tests is an upper
bound \(o(1)\) on an unbounded sequence of dates. The positive
mass test with two parity blocks would cover cycles as well.
The first n bits are exactly fair on the full binary period.
Their continuation has no such justification.

## Results on the entire ternary space

Write \(\alpha=\log_3 2\) and let m be Haar probability on
the ternary integers. The following results use the signed
comparison in TAO. They include addresses outside the positive
integers.

* [Relative variation](VARIATION.md) proves that the raw
  and geometric trit rows have the same extended limit
  \(D(z)\) at every z. At unit addresses each finite row
  bounds the total variation up to that depth within an
  absolute factor. D is lower semicontinuous, and every
  point of finite value is a Lebesgue point.
* [Inverse-square tail](TAIL.md) proves
  \(m\{D>x\}\asymp x^{-2}\) for \(x\ge1\), a relative upper
  bound on every cylinder, linear growth of both second
  moments with leading constants in ratio four to three,
  the exact limit of \(x^2m\{D>x\}\) from the raw second
  moment constant, and sharp exponential rates above two. The same sharp
  tail holds for the largest real intercept on a single
  legal inverse path.
* [Hausdorff dimensions](SPECTRUM.md) computes the dimension
  of the divergence set \(D=\infty\) as \(H_2(\alpha)\).
  The subset with \(\lim k^{-1}\log_3 W_k=\lambda\)
  has dimension \((1-\lambda)H_2(\alpha/(1-\lambda))\)
  for \(0\le\lambda\le1-\alpha\), including subexponential
  divergence at zero.
* [Location of high values](POLES.md) identifies the limiting
  ternary law conditioned on \(D>x\) as \(x\to\infty\). Read
  independent bits of mean \(3/4\) backwards. In total variation
  on k trits, agreement breaks down with an explicit Gaussian
  profile near \(k=(\log x)/(\log3-\tfrac43\log2)\).
  The same singular law describes sampling with weights
  proportional to either squared row on \(o(n)\) trits.

The pointwise results do not control the necessary combination
of growing depths and moving ordinary addresses in the escape tests.

## Finite controls

Run from this directory with Python 3.10 or later, standard library only.

~~~sh
python3 -B check_current.py
python3 -B check_profile.py
python3 -B check_ballot.py
python3 -B check_shell.py
python3 -B check_trit.py
python3 -B check_increments.py
python3 -B check_energy.py
python3 -B check_square.py
python3 -B check_fibres.py
python3 -B check_first.py
python3 -B check_variation.py
python3 -B check_tail.py
~~~

The first checked 637 signed grade identities, 416 inverse row updates
and 8 ternary averages. The second checked 990 transported harmonic
identities, including 3 negative and 4 positive nonzero edge terms,
and 29,696 stopped binomial identities. The third checked 49,152
finite future minima and the parity counts on full periods containing
65,534 starts in total. The fourth checked 1,290 small-target
identities, 760 shell identities and 139 eligible first crossings.
The fifth checked 16,383 trit words and 3,968 survival identities.
The sixth checked 363 geometric trit entries and 9,840 raw-date
entries. The seventh checked 83,653 trit endpoint expansions,
3,402 binomial derivative identities and 13,648 shift expansions.
The eighth checked 7,392 polarized telescoping identities,
93,492 trit branch identities and 8 partial energy balances.
The ninth checked 13,625 stopped labels, 8,505 predecessor
relations and 3,780 integer energy lower bounds.
The tenth checked 10,880 first-visit grades and 6,176 density
boundary identities. The eleventh checked 58,975 legal word-address pairs,
25,033 joins and 76,545 signed updates. The twelfth checked
1,636 conditional cylinder bounds, 168 stopped bounds and 45
raw moment comparisons. These controls do not check the analytic
input, the limiting claims or the conjecture.
