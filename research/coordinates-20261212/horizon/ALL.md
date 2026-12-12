# High convolution powers at every bias, including critical drift

**PROPOSED theorem and written proof.** Both Collatz laws of
[PRESSURE.md](PRESSURE.md) satisfy the following for **every**
fixed \(0<p<1\). Use natural logs. The dual group of
\(\mathbb Z_d\) is \(\mathbb Z[1/d]/\mathbb Z\).
Write \(\ell(\xi)=j\) for additive order \(d^j\), and
\(\widehat\mu(\xi)=\mathbb E\exp(2\pi i\xi X)\) for \(X\sim\mu\),
using the residue of X modulo that order.

There are \(c>0,\ r_0<\infty\) depending on p such that for
all large n and all real \(r\ge r_0\),
\[
 \boxed{\displaystyle
   \sum_{2n-1\le\ell(\xi)\le 2n}|\widehat\mu(\xi)|^r
                                 \le n^{-c r}.}                 \tag{1}
\]
In particular some finite convolution power has a continuous
density, and one can obtain uniform projection errors
\(O_A(n^{-A})\) for any prescribed A by increasing the number of
copies. As in [SUM.md](SUM.md), this holds for arbitrary unit
multipliers of the independent copies. For s sufficiently large
the relative error from Haar measure at **every individual atom**
is \(O(\exp(-c' s))\), uniformly in its precision. Indeed Hölder
and Fourier inversion use a fixed number of factors for absolute
summability. On nonconstant characters the remaining factors give
exponential decay in s since each coefficient has modulus less
than one, and (1) gives a uniform gap.

The proof uses [MASK.md](MASK.md) below, elementary multiplicative
orders, entropy inequalities and iid concentration. It does not
use a Subspace Theorem or any of the pressure identities. In the
contracting real regime [SUM.md](SUM.md) gives a stronger rate
with **one fixed power** for every A, using a Diophantine input.
The new argument includes the opposite and critical regimes,
where this fixed-power strengthening is not asserted. The first
unsupported step toward deterministic Collatz is transfer from
many independent copies to a specified point of a single copy.

## 1. Fixed denomination and random exponent

Take \((d,b_*)=(2,3)\) or \((3,2)\). Group **two** letters at a
time into
\[
                  z\longmapsto (b+Qz)/b_*^t,\qquad Q=d^2,
\]
first map outermost. The exponents t are iid with law \(\pi_c\).
Conditional on them the digits b are independent.

* Dyadic. For independent Bernoulli-p bits the exponent t counts
  the ones. At t=1 the digits are 1 and 2 with equal probabilities.
  At 0 and 2 they are 0 and 5 respectively.
* Ternary. Use two positive geometric-p gaps \(g_1,g_2\) with
  \(\Pr(g_i=k)=p(1-p)^{k-1}\). Here \(t=g_1+g_2\) and
  \(b=2^{g_2}+3\). Given t, \(g_2\) is uniform on
  \(1,\ldots,t-1\). At t=3 the digits are 5 and 7 with equal
  probabilities.

In each case \(\pi_c\) has an exponential tail and positive
variance. Call the two-choice clock specified above **active**.
For a digit phase y set \(x=b_*^t y\bmod1\) and let
\(\|x\|\) denote distance to the nearest integer. The conditional
digit transform in modulus is bounded by
\[
 f_t(x)=\begin{cases}
   \cos(\pi\|x\|/m),&t\text{ active},\\
   1,&\text{otherwise},
 \end{cases}
 \qquad
 m=3\ (d=2),\quad m=4\ (d=3).
\]
Indeed at the active clock the transform in modulus is
\(|\cos(\pi y)|\) or \(|\cos(2\pi y)|\) respectively.
The rescaling uses \(b_*^t=m\) or \(2m\) there.

Reverse these n iid clocks, indexed now by \(0\le i<n\).
Let \(T_i=\sum_{j<i}t_j,\ T=T_n\). A frequency of order in
(1) is \(k/Q^n\) with \(0\le k<Q^n\), \(Q\nmid k\).
Set
\[
 \kappa=k b_*^{-T}\bmod Q^n,\qquad
 Y_i=\operatorname{center}_{Q^i}(\kappa b_*^{T_i}),\qquad
 x_i=Y_i/Q^i,\qquad Qx_{i+1}=b_*^{t_i}x_i+a_i.                   \tag{2}
\]
Use the inverse of the *integer base \(b_*\)* in modular expressions,
and representatives in \((-1/2,1/2]\) after scaling. In
particular \(Y_0=0\), all \(a_i\) are integers, and \(x_i\ne0\)
for \(i\ge1\). The rescaled digit phase at reversed date i is
\(x_{i+1}\). Indeed the original digit coefficient is the product
of Q's before that date divided by the product of the denominators
through that date, and rescaling cancels the last denominator.
Thus
\[
 |\widehat\mu(k/Q^n)|\le
 \mathbb E_{\pi_c^n}\prod_{i<n} f_{t_i}(x_{i+1}).                \tag{3}
\]

## 2. The entropy bounds needed

Use any joint law of k and the clock string \(\mathbf t\) on
this support. Let \(H\) be Shannon entropy in nats and D
relative entropy. Put
\[
 \begin{split}
 D_*&=\mathbb E_k D(\mathcal L(\mathbf t\mid k)\Vert\pi_c^n),\\
 L&=\mathbb E\sum_{i<n}-\log f_{t_i}(x_{i+1}),\\
 J&=\#\{i:a_i\ne0\},\qquad B=\mathbb E J .
 \end{split}
\]
One may take finite clock support throughout the variational
argument by truncation. The constants below do not depend on
the truncation. We will prove for \(D_*\le n\) and large n
\[
 \begin{split}
 H(k)&\ll B+D_*+\log(n+1),                                      \tag{4}\\
             B+\log(n+1)&\ll D_*+L.                             \tag{5}
 \end{split}
\]
The finite entropy variational formula, first for the clocks
given k and then for k, shows that the logarithm of the sum
of the r-th powers of the right sides of (3) is
\[
                      \sup\{H(k)-r(D_*+L)\}.
\]
Use the original product reference weights on each truncation,
without renormalizing them. The formula follows by weighting
each conditional clock law proportionally to its reference
weight times the displayed product, and normalizing the
resulting powers for the k law. Pass to the limit by
monotonicity. If \(D_*>n\) use \(H(k)\le n\log Q\).
Otherwise (4)–(5) give (1) for r sufficiently large.

We give (4) here, and (5) in [MASK.md](MASK.md). The reason
for the clock randomness is that a large class of zero runs
has **predictable length** given k, the total T and the past.
After such a run, the random count during it is tested by a
congruence whose modulus grows exponentially in the number
of future steps inspected.

## 3. Forced jumps and predictable side exits

Use the history of k, T and preceding clocks, so in particular
\(Y_i\) is known before \(t_i\). The total conditional clock
divergence from iid in this order is
\[
 K=D_*+H(T\mid k)\ll D_*+\log(n+1).                             \tag{6}
\]
Indeed the extra term is the conditional mutual information
of T with the entire clock string given k. Also
\(\mathbb E T=O(n+D_*)\) by exponential moments and the entropy
inequality, so its entropy is \(O(\log(n+1))\) under
\(D_*\le n\), for instance by a self-delimiting integer code.
When comparing a subsequent interval to fresh clocks one uses
the same given k,T and the formal expression (2), even if fresh
clocks would make the total inconsistent.

At date i write
\[
                  \Delta_i=(\kappa b_*^{T_i}-Y_i)/Q^i.
\]
If \(Q\nmid\Delta_i\), a jump is forced since
\(a_i\equiv b_*^{t_i}\Delta_i\bmod Q\). This test is known
before the clock. Otherwise the only possible jump is a
**side exit**, when \(b_*^{t_i}x_i/Q\) leaves the representative
interval. In particular it requires
\(|b_*^{t_i}x_i|\ge Q/2\). The total cost of specifying the
nonzero labels satisfies
\[
         \mathbb E\sum_{i:a_i\ne0}(1+t_i)\ll B+K+1               \tag{7}
\]
by [MASK §1](MASK.md). Given the locations one needs only this
many bits up to a constant factor, because
\(|a_i|\le(Q+b_*^{t_i})/2\).

## 4. What a long forced gap tests

Start a scan at a date s with the stated history. Suppose h
zero steps lead to a forced jump at \(j=s+h<n\). Then
\[
       \Delta_j=b_*^{T_j-T_s}\Delta_s/Q^h,\qquad
           h=\max\{l:Q^l\mid\Delta_s\}.
\]
Thus h is prescribed at entrance. For \(\Delta_s=0\) no
forced jump can be the next jump. Take
\(P=\lceil C_0\log(1+h)\rceil\), with fixed sufficiently
large \(C_0\), and assume \(j+P\le n\). For all sufficiently
large h, under fresh clocks starting at s, the event
\[
 \text{the stated forced gap occurs and there are at most }
                 \eta P\text{ jumps in }[j,j+P)
\]
has probability \(O(h^{-c_0})\), uniformly in the history,
for some fixed \(\eta,c_0>0\).

To prove this, first fix the P future clocks at j, independently
of the preceding h clocks. The stated gap and any prescribed
labels on those P dates require
\[
 b_*^{T_j-T_s}(\Delta_s/Q^h)
     \equiv\sum_{l=0}^{P-1}a_{j+l} Q^l
                  b_*^{-(T_{j+l+1}-T_j)}\pmod{Q^P}.               \tag{8}
\]
This is iteration of
\(Q\Delta_{i+1}=b_*^{t_i}\Delta_i-a_i\).
The multiplier of the left power has d-order at most one.
The order of \(b_*\) modulo \(d^{2P-1}\) is at least
\(c_d d^{2P}\) for large P. Indeed
\(v_2(3^{2^u}-1)=u+2\) for \(u\ge1\) by successive squaring,
and \(v_3(2^{2\cdot3^u}-1)=u+1\) by successive cubing.
Starting with an odd multiple at two or a multiplier prime
to three in the latter formula does not change the indicated
valuation, by the geometric sum identity. Thus (8) specifies
at most one value of \(T_j-T_s\) in \([0,h^2]\). Its largest
atom is \(O(h^{-1/2})\), for instance by conditioning on all
but two possible clock symbols and using the binomial bound
on their positions. The probability of exceeding \(h^2\)
is exponentially small.

For any fixed small \(\epsilon>0\), except with probability
\(O(\exp(-c_\epsilon P))\) over the future clocks, every subset
of at most \(\eta P\) positions has sum of \(1+t_i\) at most
\(\epsilon P\). Indeed use the exponential moment at one fixed
positive parameter on each subset and take \(\eta\) small
enough in the binomial union bound. The possible sparse
label strings then number at most \(\exp(C\epsilon P)\) by
(7)'s pointwise size bound and the same binomial count,
taking \(\eta\) still smaller if necessary. Choose \(\epsilon\)
small enough that this is \(O(h^{1/4})\). Summing the atom
bound proves the claimed estimate. The zero steps do not
have to be conditioned upon in this upper bound.

## 5. Describing the numerator

With the whole clock string given, it suffices to describe
the labels, since \(Y_n\) determines k. Scan from date zero.
Each time, look for the next jump or the end. Send one of
three flags for a terminal run, a side exit or a forced jump.
For a side exit the decoder already knows the phase at the
start of the scan from previous labels. Following zero steps
with the given clocks determines exactly where the first
side exit occurs, so no length is needed. Give its label and
restart on the next date.

For a forced jump give h at cost \(O(1+\log(1+h))\).
For bounded h just send the label and restart. For larger h
also inspect the P dates beginning with this jump, giving a
bit per date for jump presence and all nonzero labels. Restart
after them. If fewer dates remain, finish with this last
encoding at extra length cost \(O(\log(n+1))\). This defines
a uniquely decodable procedure, for example by giving
positive integer lengths with bit length first in unary.
The tests and choices of restart dates in the encoding can
be made sequentially with k and T given.

There are at most \(J+1\) scan intervals. The P dates cost
\(O(P)\) in addition to (7) and flags, and this also pays
for \(\log(1+h)\). Unless §4's rare event occurs, the cost
is covered by \(O_\eta(1)\) per jump on these disjoint
intervals. For that rare event the conditional fresh-clock
exponential moment of \(\lambda\log(1+h)\) times its
indicator, in the exponent, is bounded by a fixed constant
for small positive \(\lambda\). Here h is the predicted
value at entrance. Pay zero if a different type of scan
occurs. Use the entropy inequality on the observed interval
up to its restart. The cost is measurable there, and the
conditional relative entropies summed over intervals have
expectation K by the chain rule, since the restart rule
is a stopping rule. Equivalently compare to fresh product
clocks with the same initial k,T law, for which successive
conditional exponential moments have the stated bound.

The expected code length is therefore
\(O(B+K+\log(n+1))\). Finally
\(I(k;\mathbf t)\le D_*\). This and (6) prove (4).

## 6. Finite arithmetic checks

[Forced.lean](Forced.lean) proves the integer discrepancy update,
its iteration, exact gap divisibility and the congruence forced
by two identical look-ahead label strings. It includes the two
coprimality specializations. These are the finite arithmetic
steps before applying the multiplicative orders and probability
bounds.

[check_forced.py](check_forced.py) compares the clock maps to
the original one-letter maps, checks normalization of the
representatives, distinguishes forced jumps from side exits
and tests (8). It covers four bit pairs and three gap pairs
with gap-pair sums at most five in the latter case. The only
floating-point comparison is for the digit masks.
