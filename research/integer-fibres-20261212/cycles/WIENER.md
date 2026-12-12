# Short frequencies of a product on a winding calendar

**Proposed necessary condition with finite Lean checks.** The test below
uses only powers of two and three and explicitly specified factors of
degree at most five. It gives a condition at a positive fraction threshold
for excursions. It does not require an additive energy estimate for a
real rotation.

Take \(M\) successive **distinct** odd positive integers satisfying
\(2^{a_t}x_{t+1}=3x_t+1\), \(a_t\ge1\), on a segment or a primitive lap.
Suppose on a growing sequence of such segments that
\[
 x_t\ge S,\qquad
 \#\{t:x_t\ge4S\}\le10^{-6}M,\qquad
 M\ge S^{1/3-o(1)},\qquad S\to\infty.                         \tag{1}
\]
Use \(\gamma=\log_2 3\). For **each** integer \(n\) with
\[
 Q=3^n,\qquad Q^{0.702}\le S\le Q^{0.711},\qquad
 K=\lfloor Q/(32S)\rfloor
\]
there is a calendar \(b_0,\ldots,b_{n-1}\in\{1,2\}\) with the following
properties, for all sufficiently large \(S\).

* Its sums \(B_i=\sum_{j<i}b_j\) satisfy
  \(B_i=\lfloor\theta+i\gamma+e_i\rfloor\) with \(0\le\theta<1\),
  \(e_0=0\), \(0\le e_{i+1}-e_i\le1/S\). No two ones are consecutive.
* Pair each one with the next date if present, leaving the other dates
  as singletons. Let \(i\) run over letter starts and \(l_i\in\{1,2\}\)
  be their lengths. Define
  \[
    p_1(z)=1+z,\quad p_2(z)=1+z^2+z^5,\quad
    d_i=3^{n-i-l_i}2^{B_i-B_n}\pmod Q,\quad
    W(k)=\prod_i\left(\big|p_{l_i}(\exp(2\pi\mathrm i k d_i/Q))\big|+2^{-12}\right),
  \]
  where negative powers of two use modular inverses. Then
  \[
      \boxed{\quad
      \frac1K\sum_{1\le k<K}W(k)>Q^{0.233},
      \qquad
      \frac1Q\sum_{0\le k<Q}W(k)<Q^{0.2284}.\quad}             \tag{2}
  \]
  The second estimate holds for **every** such calendar.
  In particular the mean over the short interval, excluding zero,
  must exceed the full mean by a factor greater than \(Q^{0.0046}\).

If every state is below \(4S\), both estimates hold even after removing
the \(2^{-12}\) regularization throughout. In this case the condition
holds for **every** mechanical calendar
\(B_i=\lfloor\theta+i\gamma\rfloor\), using just the finite Diophantine
type of \(\gamma\) for this last strengthening.

The segment estimates for some calendar are independent of approximation
exponents. For applications to arbitrary primitive laps with minimum S,
one can use the source-qualified input \(\mu(\log_2 3)\le3\) of
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
as in [PR 229, PARITY_RANK](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/PARITY_RANK.md).
Indeed \(0<A/M-\gamma\le1/S\), with \(A=\sum a_t\), then gives the
length in (1). We use the folding and the paired alphabet of
[PR 229, SPREAD](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SPREAD.md)
and the product perspective of
[PR 229, MASK](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/MASK.md).
Here the residue modulus is larger than the physical heights at the
selected endpoints, and we test a first absolute moment near zero.

## 1. Complete average

For a unit complex number z and a uniform \(m\)-th root of unity
\(\omega\), put \(X=|p_l(z\omega)|\), \(m=3^l\). Then
\[
\begin{array}{c|ccc|c}
 l & \mathbb E X^2&\mathbb E X^4&\mathbb E X^6\text{ at most}
                                      &\mathbb E X\text{ at most}\\
 1&2&6&22&4/3\\
 2&3&15&101&13/8
\end{array}
\]
For moment \(2j\), the root filter leaves pairs of ordered j-tuples
from \(\{0,1\}\) or \(\{0,2,5\}\) with equal sums modulo m. For
\(j=1,2\) all these sums agree in the integers, giving the two exact
columns. At \(j=3\) take absolute values term by term. The final column
follows by inserting these moments into the following bounds for \(t\ge0\).
\[
\begin{split}
 108t&\le44+75t^2-12t^4+t^6,\\
 1802240t&\le940775+968496t^2-88832t^4+4096t^6.
\end{split}
\]
The respective differences factor as
\((t-2)^2(t-1)^2(t^2+6t+11)\) and
\((4t-11)^2(4t-5)^2(16t^2+128t+311)\).
[Wiener.lean](Wiener.lean) checks the counts, these inequalities,
the two moment implications, and the integer powers giving
\(1.5849<\gamma<1.5850\) and \(\log_2 13<3.7005\).
The use of roots of unity and the remaining argument are written proofs.

For uniform \(k\bmod Q\), each factor depends only on \(k\bmod 3^{i+l_i}\).
Conditional on \(k\bmod3^i\), its argument ranges through a rotated
copy of all \(3^{l_i}\)-th roots, by the unit factor in \(d_i\).
Remove the letters from last to first by conditional expectation.
The numbers of length-one and length-two letters are respectively
\((2\gamma-3)n+O(1)\) and \((2-\gamma)n+O(1)\).
Thus, with \(u=2^{-12}\), the exponent on Q is at most
\[
 \frac{(2\gamma-3)\log_2(4/3+u)+(2-\gamma)\log_2(13/8+u)}
      {\gamma}+o(1)<0.2284 .
\]
For example each log increases by at most \(2u\) on adding u.

## 2. Many endpoints in one class

For every date take \(Y_t=2^{g_t}x_t\in[2S,4S)\), \(g_t\) integral.
Mark a date when \(x_t\ge4S\). At unmarked dates \(g_t\in\{0,1\}\).
Put \(\phi_t=\log_2(Y_t/(2S))\) and
\(\epsilon_t=\log_2(1+1/(3x_t))\). Then
\[
 b_t=a_t+g_t-g_{t+1}=\lfloor\phi_t+\gamma+\epsilon_t\rfloor,\qquad
 2^{b_t}Y_{t+1}=3Y_t+2^{g_t},\qquad 0<\epsilon_t<1/S .
\]
This gives the prescribed calendar form on every window, and two
successive ones are impossible since \(2\gamma>3\).

Keep windows of n departures for which both the start and endpoint
are unmarked and at most \(10^{-5}n\) departures are marked.
There are at least \(0.8M\) such windows by double counting, since
the total marks over all windows is at most \(10^{-6}Mn\), and
\(n=o(M)\). We use only windows lying in the given list.

There are \(2^{o(n)}\) calendars. Indeed, as the initial phase varies,
cut the circle at \(-i\gamma\) and \(-i\gamma-n/S\) for \(0\le i\le n\),
including singleton cuts. Only the times i for which the uncorrected
phase lies within \(n/S\) of an integer can have a variable floor on
each resulting piece. Their number is \(o(n)\) uniformly. For every
fixed D, two such times have distance greater than D for all
sufficiently large S, by irrationality.

Also fix the locations and grades of the marked dates. At each run
of r marked dates the positive values \(-g_t\) start at one, with
increments at most one because \(a_t\ge1,b_t\le2\).
The r deficits from an increment of one, taking the initial value
before the run to be zero, are nonnegative integers summing to at
most r. This gives at most \(\binom{2r}r\le4^r\) choices.
With \(d=10^{-5}\) the combined class count is therefore at most
\[
      2^{n(d\log_2(3/d)+2d+o(1))}<Q^{0.0002}.
\]
Here the bound on the locations follows by summing binomial
coefficients up to \(dn\) and using \(e<3\).

Take a largest class. Its endpoint labels are distinct integers,
since taking the odd part recovers the distinct unmarked states.
Their number \(H\ge Q^{0.2337}\) eventually follows from
\(M\ge Q^{0.234-o(1)}\) and the class count.

## 3. The short average

Use local indices \(0\le i<n\) in each selected window.
Iterating the recurrence modulo Q gives
\[
 Y_n\equiv\sum_{i<n}3^{n-1-i}2^{B_i-B_n}2^{g_i}\pmod Q .
\]
This identity is well defined for dyadic rationals, including
those intermediate labels that have negative grades.

Drop from the free letters every letter touching a marked date.
Fix the as yet unspecified unmarked digits in these dropped letters
by pigeonholing again, losing at most \(2^{dn}\) in H.
Write \(2^{g_i}=1+w_i\) on the free dates.
For a free length-two letter the only possibilities for the bits are
\(00,01,11\), since \(b_i=1\) forces \(g_{i+1}\ge g_i\).
Their variable carries \(3w_i+2w_{i+1}\) are \(0,2,5\).
Consequently, up to a common translation, all endpoint residues occur
among the values of
\[
                   \sum_{i\text{ free letter start}} d_i D_i,
 \qquad D_i\in\{0,1\}\text{ or }\{0,2,5\}.
\]
Take all these choices with multiplicity one per word.
Their total number L is at most
\[
 L\le Q^{(2\gamma-3+(2-\gamma)\gamma)/\gamma+o(1)}
                   < Q^{0.5225}.
\]
Let \(F(k)\) be the sum of \(\exp(2\pi\mathrm i k y/Q)\) over this list
after restoring the translation. Its magnitude is the product of
the free factors with no regularization, so
\[
                       |F(k)|\le 2^{12dn}W(k) .
\]
Indeed every omitted letter costs at most \(2^{12}\), and there are
at most dn of them.

Use the Fejér kernel of order K, \(K^{-1}|\sum_{j<K}\exp(2\pi\mathrm i j x)|^2\).
This is nonnegative and at least \(K/2\) for \(0\le x\le1/(8K)\),
by taking real parts. At each retained endpoint \(x=Y_n/Q\)
lies in this interval. The residues are distinct since \(4S<Q\).
The sum over the full word list is therefore at least
\(HK2^{-dn}/2\), whereas its Fourier expansion bounds it by
\[
                L+2^{1+12dn}\sum_{1\le k<K} W(k).
\]
The L term is negligible since \(K\gg Q^{0.289}\) and
\(0.2337+0.289-d/\gamma>0.5225\).
After division by K the exponent of the lower bound on the short
average is at least \(0.2337-13d/\gamma+o(1)>0.233\).
This proves (2). For an unmarked segment one can set the regularizer
to zero because there are no omitted letters.

## 4. All mechanical words in the unmarked case

Use a bound \(\|j\gamma\|\ge c j^{-B}\) for positive integers j,
as in [PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
The phases producing any specified mechanical word contain a
half-open arc between adjacent cut points \(-i\gamma\bmod 1\),
\(0\le i\le n\), of length at least \(c n^{-B}\). Take its middle
third. Starting there produces the same word under the actual
corrections because \(n/S=o(n^{-B})\).

For clarity, every consecutive block of \(n^{O(1)}\) starts hits this
middle third. For \(\delta=c n^{-B}/100\), pigeonholing gives
\(1\le j\ll1/\delta\) with
\(c j^{-B}\le\|j\gamma\|\le\delta\).
The first \(1+\lceil1/\|j\gamma\|\rceil\) multiples of \(j\gamma\)
form a \(\delta\)-net of the circle. Their largest time is polynomial
in n, so the accumulated corrections from any initial phase are
\(o(\delta)\) over these times. This proves the hit assertion.
The given calendar thus occurs on \(M/n^{O(1)}\) or more windows,
which suffices in section 3 without any marked positions.

**Remaining question.** The ratio in (2) forces concentration
in a specified interval at zero. The complete average bounds the
fraction of all its translates with this property, and gives no upper
bound strong enough for that particular interval. A proof of such
an upper bound for even one mechanical word at every admissible
scale would exclude the unmarked segments. No estimate here
addresses trajectories spending most of their time far above the floor.
