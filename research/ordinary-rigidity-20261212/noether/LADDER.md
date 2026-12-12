# The sharp exponential cost of positive Collatz grades

This proposed written theorem uses [PADIC](PADIC.md) via the
[stationary Syracuse entropy formula](../surplus/ERGODIC.md).
It matches the optimized lower bound from
[PR 215](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/EXTENDED_TILTED_INTERVAL.md).
The finite-word estimate in Sections 1–3 is unconditional. The
component conclusions of Section 4 are necessary conditions on a
hypothetical escape.

Take logarithms and entropies to base two. Put \(\gamma=\log_2 3\).
For \(0\le\delta\le\gamma-1\) put \(a=\gamma-\delta\) and let
\(s=s(\delta)\in[\gamma-1,1]\) be the solution of
\[
        \log_2(2^s-1)+\gamma-as=0.                                 \tag{1}
\]
The left side is strictly increasing on this interval, with derivative
at least \(2-a>0\), and its endpoint signs give existence. For every
stationary positive-integer gap process with finite mean \(u\)
and entropy rate \(h\),
\[
              h-\gamma\le s(u-a).                                \tag{2}
\]
Indeed compare the one-letter law with geometric weights
\((2^s-1)2^{-se}\), \(e\ge1\). If \(u\ge a\) this also bounds
\((h-\gamma)_+\).

## 1. A one-target bound with a barrier

Take positive odd integers with the map
\(U(x)=(3x+1)/2^{v_2(3x+1)}\). Write \(e_1,\ldots,e_n\) for a word
of successive valuations in **forward** order, \(T_j=\sum_{i\le j}e_i\),
\(T_0=0\), and \(D_j=T_j-aj\). For fixed \(t,n\), positive odd
terminal \(y\) and real \(K\ge0\), count the words for actual starts
with
\[
           U^n x=y,\qquad T_n=t,\qquad \max_{0\le j\le n}D_j\le K.
\]
Then uniformly in these parameters, for fixed \(\delta\),
\[
                     \#\text{words}\le 2^{sK+o(t)}.                \tag{3}
\]
The same count holds for starts, since
\[
        x=2^t3^{-n}y-\sum_{j=0}^{n-1}2^{T_j}3^{-j-1}.               \tag{4}
\]
At \(K=o(t)\) the bound is subexponential even when some long
subwords carry positive real expansion. The barrier accounts for
the possible cancellation between these subwords and later ones.

Split the path \(D\), starting at zero, at each first later time
weakly reaching the current starting height, and repeat. Each
completed piece has nonnegative net increase. There may be one
unfinished piece at the end. In each piece of length \(l\), in
coordinates started at zero at its left endpoint, \(D_j\le0\)
for \(0\le j<l\). Thus for fixed terminal and fixed total of that
piece, its contribution to the sum in (4) is between 0 and
\(\frac13\sum_{j<l}2^{-\delta j}\le l/3\). There are at most \(1+l\)
possible words, by integrality and forward determinism.

## 2. Long pieces and the stationary law of the rest

To prove (3), take any sequence of nonempty families under its
hypotheses with \(t\to\infty\). If \(n=o(t)\) the count of all
compositions is already \(2^{o(t)}\). Passing to subsequences it
suffices to treat \(t=O(n)\), \(n\to\infty\), and \(K/n\to k<\infty\).
Take the word uniformly in the family, so its entropy is the log
count.

Record for each \(l\ge1\) the expected fraction of all dates lying
in completed pieces of length \(l\). Along a further subsequence
these fractions tend individually to some \(p_l\). Choose
\(M_n\to\infty\) sufficiently slowly that the sum of the fractions
for \(l\le M_n\) tends to \(\lambda=\sum_l p_l\); this is possible by
diagonal selection. Retain just those completed pieces of length at
most \(M_n\). The length seen at a uniformly sampled retained date
is then tight when \(\lambda>0\).

Encode the endpoints and totals of all omitted pieces. This uses
\(o(n)\) bits, since there are at most \(1+n/M_n=o(n)\) such pieces,
their disjoint intervals are specified by weakly ordered endpoints
in \([0,n]\), and their positive totals sum to at most \(t=O(n)\).
For instance \(r=o(n)\) ordered endpoints have at most
\(\binom{n+r}{r}=2^{o(n)}\) possibilities. In the reverse entropy
chain rule conditional on this code, each omitted piece costs at
most \(\log_2(1+l)\) by Section 1, since the suffix and \(y\)
determine its terminal. The sum is \(o(n)\) by concavity. If
\(\lambda=0\), the retained part also costs \(o(n)\) in expectation.
Indeed \(R\) positions cost at most \(\log_2\binom{t+R}{R}\) bits
given their locations and the total bound, which is \(o(n)\) when
\(R=o(n)\) and always \(O(n)\).

For \(\lambda>0\), take the joint law of a random word and an
independent uniform date among \(1,\ldots,n\), conditioned on the
date being retained. Read the doubly extended sequence as seen from
this date, marking each retained gap with the length of its piece
and its position in that piece. Use a dummy symbol on omitted dates
and outside the word. The probability that a fixed window encounters
a dummy tends to zero, since there are \(o(n)\) omitted intervals.
The distribution seen from a retained date changes by \(o(1)\) in
total variation under any fixed shift, by the same boundary count.
The one-letter laws are tight by the length choice and
\(t=O(n)\). Hence by diagonal extraction we have a stationary limit
law \(P\) on marked gaps, of finite mean gap, with projection \(E\)
on gaps alone. All finite pieces in the marking have nonnegative
total of \(e_i-a\), by the construction and passage of finite
patterns to the limit. Every date belongs to such a finite piece
almost surely.

Every ergodic component of \(P\), up to null sets, therefore has
mean gap \(u\ge a\). For clarity, transport \(e_i-a\) equally from
site \(i\) to the sites in its piece. The expected absolute mass
sent is finite, and by stationarity expected mass received equals
expected mass sent, summing over relative offsets. The received
mass is nonnegative. The gap projections of these components are
ergodic. Write their means and entropy rates as \(u_\xi,h_\xi\)
and the decomposition law as \(\Pi\). Since the sum of \(e_i-a\)
over all completed pieces equals the final ladder height and is
at most \(K\), discarding any completed pieces cannot increase it.
By lower semicontinuity for the nonnegative gaps,
\[
                      \lambda\int(u_\xi-a)\,d\Pi\le k.              \tag{5}
\]

## 3. Entropy given the terminal

For a window of \(m\) consecutive forward gaps write
\[
       f_m(e_1,\ldots,e_m)
          =\sum_{j=1}^m 3^{j-1}2^{-(e_m+\cdots+e_{m+1-j})}
                         \pmod {3^m}.
\]
It equals the terminal of the window modulo \(3^m\), by iterating
\(U\). Work in reverse order under the code of Section 2. Partition
the full word into length-\(m\) windows at one fixed offset, keeping
only windows entirely retained. Use the omitted pieces intact and
take the leftover retained gaps individually. For fixed \(m\), the
leftovers are \(o(n)\) gaps and cost \(o(n)\) bits by the total
bound. For every kept window the known suffix fixes \(f_m\). Its
conditional entropy is bounded above by that of the window given
just \(f_m\) under the corresponding law conditional on the code.

Average over all \(m\) offsets and use concavity of conditional
entropy to mix the code values and window locations. Each fully
retained length-\(m\) window then occurs once before dividing by
\(m\). Their expected number divided by \(n\) tends to \(\lambda\),
and their mixed law tends to \(E_{1:m}\). Entropies converge too.
For each coordinate the first moments are uniformly bounded, so
the entropy of the tail past \(R\), after lumping the tail to one
symbol, costs \(O((1+\log R)/R)\) uniformly by comparison with
probabilities proportional to \(j^{-2}\) there. Apply this at each
of the finitely many coordinates. The function \(f_m\) takes just
\(3^m\) values. We obtain
\[
 \limsup\frac1n\log_2\#\text{words}
       \le \frac{\lambda}m\big[H(E_{1:m})-H(f_m(E_{1:m}))\big].     \tag{6}
\]

The first entropy per site tends to \(\int h_\xi\,d\Pi\) by the
ergodic decomposition formula for entropy (the one-letter entropy
is finite). For the second, apply concavity under the mixture,
then Fatou, and the [stationary Syracuse entropy formula](../surplus/ERGODIC.md)
on the **reversed** ergodic gap processes. Reversal preserves their
means and rates. The lower limit per site is at least
\(\int\min(h_\xi,\gamma)\,d\Pi\). Letting \(m\to\infty\) gives
\[
 \limsup\frac1n\log_2\#\text{words}
      \le\lambda\int(h_\xi-\gamma)_+\,d\Pi
      \le s\lambda\int(u_\xi-a)\,d\Pi\le sk
\]
by (2) and (5). This proves (3).

## 4. The exact grade exponent

On a hypothetical escaping component, give positive odd states
grades \(b\in\mathbb Z\), increasing by one under \(U\), normalized
to be zero at a fixed state. Define
\[
 Y_b=\min_{x\ {\rm odd},\ b(x)=b}H(x),\qquad
 \rho=\liminf_{b\to+\infty}\frac{\log_2 Y_b}b ,
\]
where \(H\) is now corrected height
\(\lim_{j\to\infty}2^{T_j}3^{-j}U^j x\), replacing the entropy
notation. Let \(\sigma_b\) be the limsup counting exponent of
positive odd states at any fixed grade \(b\), and \(\Sigma_+\)
that for all positive odd states of nonnegative grade. Then
\[
     0\le\rho\le\gamma-1,\qquad
                   \boxed{\quad \sigma_b=\Sigma_+=s(\rho).\quad}    \tag{7}
\]
This also gives the same exponent for the odd units at fixed grade,
and the upper box dimension of the corrected compactum in
[the fractional grade classification](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase3/FRACTIONAL_GRADE_CLASSIFICATION.md).

We recall the height inputs from that classification and
[rankwise minima](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/RANKWISE_MINIMA.md).
Corrected height exists, \(x\le H(x)\le Cx\), and along the
orbit \(H(U^jx)=3^j2^{-T_j}H(x)\). At each fixed grade the heights
lie on one dyadic progression, by transporting to a common future
state. The forward orbit from any state gives \(\rho\le\gamma-1\).
Replacing \(Y_b\) by the minimum ordinary odd unit at grade \(b\)
leaves \(\rho\) unchanged. Indeed \(x\mapsto4x+1\) preserves grade,
multiplies height by four and sends odd multiples of three to units.
Thus the optimized [lower bound of PR 215](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/EXTENDED_TILTED_INTERVAL.md)
gives \(\sigma_b\ge s(\rho)\) at every fixed grade, also for units.
If \(\rho=0\) the upper bound is immediate. The normalization of
grades can be shifted by any fixed amount, so it suffices to bound
\(\Sigma_+\).

Assume \(0<\delta<\rho\). Then for some \(c>0\),
\(H(z)\ge c2^{\delta b(z)}\) on nonnegative grades. Consider all
odd \(x\) there with \(2^k\le H(x)<2^{k+1}\). They have
\(b=b(x)=O(k)\), one possible height per grade, and
\[
       T_j-(\gamma-\delta)j
            =\log_2 H(x)-\log_2 H(U^jx)+\delta j
            \le k-\delta b+O(1).                                \tag{8}
\]
Choose an odd date \(n\ge0\) realizing the minimum of \(H(U^j x)\)
over \(j\ge0\); this exists by the exponential lower bound. Put
\(y=U^n x\). Then \(n=O(k)\) and \(t=T_n=O(k)\) by (8). Moreover
\[
 H(y)-y=\frac13\sum_{j\ge0}\frac{H(y)}{H(U^j y)}=O(1+k).           \tag{9}
\]
The identity follows from (4) and the defining height limit. Every
summand in the ratio sum is at most one by minimality and also
\(O(2^{k-\delta j})\), proving the bound.

For each fixed \(b,n,t\), the value of \(H(y)=3^n2^{-t}H(x)\)
is fixed. Thus (9) leaves \(O(1+k)\) possible ordinary terminals.
By (3) and (8) there are at most
\(2^{s(\delta)(k-\delta b)+o(k)}\) starts per terminal, uniformly
over these parameters, absorbing the fixed slack in (8). This
includes bounded totals by enlarging the sublinear error. Summing
the polynomial number of possibilities and then the height shells
gives \(\Sigma_+\le s(\delta)\) using height comparability. Let
\(\delta\uparrow\rho\) to obtain (7).

In particular a putative exponentially growing positive-grade tail
would have a specific intermediate counting exponent even if its
growth were not regular. Equation (7) alone does not exclude any
value in the indicated range for \(\rho\).
