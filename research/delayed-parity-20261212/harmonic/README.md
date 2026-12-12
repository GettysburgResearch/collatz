# Harmonic mass at one prescribed odd count

**PROPOSED written arguments. The Collatz conjecture remains open.**
Use \(T(2x)=x,\ T(2x+1)=3x+2\), \(q_n(x)\) the number of odd inputs
on the first n steps, and \(\nu=\tfrac12\log(4/3)\).
Write \(d_E\) for the logarithmic density of starts never reaching 1.
The proofs below give existence and strict positivity if any such
start exists. No Lean verification is claimed here.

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

The missing estimate in the first test is an upper bound \(o(1)\)
on an unbounded sequence of dates. The first n bits are exactly fair
on the full binary period. Their continuation has no such justification.

## Finite controls

Run from this directory with Python 3.9 or later, standard library only.

~~~sh
python3 -B check_current.py
python3 -B check_profile.py
python3 -B check_ballot.py
python3 -B check_shell.py
~~~

The first checked 637 signed grade identities, 416 inverse row updates
and 8 ternary averages. The second checked 990 transported harmonic
identities, including 3 negative and 4 positive nonzero edge terms,
and 29,696 stopped binomial identities. The third checked 49,152
finite future minima and the parity counts on full periods containing
65,534 starts in total. The fourth checked 1,290 small-target
identities, 760 shell identities and 139 eligible first crossings.
These controls do not check the analytic
input, the limiting claims or the conjecture.
