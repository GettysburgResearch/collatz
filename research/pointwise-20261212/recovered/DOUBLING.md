# An infinite-mean obstruction to interval forecasts

Consider a sequence of marked dates \(x_i\) in \(\mathbb Z\) with
positive integer gaps \(D_i=x_{i+1}-x_i\), stationary and ergodic
under shifts in the **index** \(i\). Write \(M(I)\) and \(H(I)\) for
the number of markers and hot dates in a physical interval \(I\).
Even if the hot dates are exactly the markers, the inequalities
\[
 M([x-\alpha L,x))\le C_\alpha(1+H([x,x+L)))
       \qquad (x\in\mathbb R,\quad L>0)                           \tag{1}
\]
for every fixed \(\alpha>0\) are consistent with \(\mathbb E D_i=\infty\).
This remains true if every moment of order below one is required to
be finite. In particular no logarithmic multiplier on the hot count
is needed to produce the obstruction.

## Construction

Take Haar \(Z\in\mathbb Z_3\), let \(d_j\) be digit j starting with
\(j=0\), and put
\[
 a_0=a_2=1/2,\qquad a_1=2,\qquad
 w_k(i)=\prod_{j=0}^{k-1} a_{d_j(Z+i)},\qquad
 D_i=\left\lceil1+\sum_{k\ge1}w_k(i)\right\rceil .
\]
Translation by one is ergodic (its action on each finite quotient
is transitive). For \(0<p<1\),
\[
 \mathbb Ew_k(i)=1,\qquad
 \mathbb E w_k(i)^p=\left(\frac{2^{1-p}+2^p}3\right)^k .
\]
The second base is strictly below one by strict concavity. Thus all
\(D_i\) are finite almost surely, with the asserted fractional
moments by subadditivity of the \(p\)-th power, but infinite mean.
Take \(x_0=0\) and sum the gaps in both directions.

## The change of coordinates

Use index intervals aligned by \(Z+i\equiv0\bmod3^j\) at their
left endpoints for length \(3^j\). For fixed k and two adjacent
such intervals the sums of \(w_k\) are within a factor four of one
another. If \(k\le j\) the sums agree. Otherwise the lower j
digits sum out identically, and in the remaining digits the carry
passes through any number of twos, replacing them by zeros of
the same weight, and changes at most one other digit.

Consequently, for arbitrary adjacent index intervals of equal
integer length m, their sums of \(D_i\) are within an absolute
factor \(A\ge1\). For \(m\ge2\) take the largest power \(3^j\le m/2\).
Each interval contains an aligned interval of that length and the
union intersects at most 14 consecutive aligned intervals. Iterating
the comparison above, adding the constant weight and all k, and
paying a factor at most two for rounding gives the assertion.
For \(m=1\) use the aligned comparison directly.

Here are details that this implies (1). Let \(i\) be the first
marker index with \(x_i\ge x\), and \(h=M([x,x+L))\). Then
\(x_{i-1}<x\) and \(x_{i+h}\ge x+L\). The \(h+1\) gaps from \(i-1\)
through \(i+h-1\) have total length at least L. The preceding
\(h+1\) gaps have total length at least \(L/A\). Doubling the
number of preceding gaps at their common right endpoint \(x_{i-1}\)
increases their length by a factor at least \(1+1/A\). Choose a
fixed integer j with \((1+1/A)^j/A>\alpha\). Then the
\(2^j(h+1)\) preceding gaps already go left of \(x-\alpha L\).
This proves (1).

## What a strengthening needs to detect

In any stationary ergodic infinite-mean example with finite expected
hot count per gap, for each \(\epsilon>0\) choose T large so gaps
with \(D_i>T\) account for less than an \(\epsilon\) fraction of
markers and fewer than \(\epsilon\) hot dates per index in the
ergodic average. Yet in the first N gaps they account for a fraction
tending to one of the physical length. Indeed the remaining length
is at most \(TN\), whereas the total divided by N tends to infinity
by applying the ergodic theorem to each bounded truncation.
Deleting the hot dates within those large gaps still leaves all
but a vanishing fraction of the physical length, covered by
\(O(\epsilon N)\) cold intervals. Thus a forecast stable under this
sparse deletion, with cost bounded per retained cold interval, would
detect a feature that (1) misses.
