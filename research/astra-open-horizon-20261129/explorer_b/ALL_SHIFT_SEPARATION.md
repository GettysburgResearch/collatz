# Separation from every shift of an ordinary trajectory and of a rational cycle

Use the shortcut map \(T(x)=x/2\) at even numerators and
\(T(x)=(3x+1)/2\) at odd numerators, on fractions with odd denominator.
All times and all mismatch counts below refer to this binary clock.
Write \(\alpha=\log_2 3,\ c=\alpha-1,\ H_s=\sum_{i=0}^s\alpha^i\).

## Two trajectories before a synchronous meeting

Let \(x,y>0\) have a common odd denominator \(d\), which need not be
reduced. Suppose \(T^j x\ne T^j y\) at every \(0\le j<N\).
Let \(s\) count the differing bits at these \(N\) dates. Then
\[
 N < H_s\left(1+\log_2\bigl(d(1+\max(x,y))\bigr)\right).              \tag{1}
\]
The statement includes trajectories that first meet exactly at date \(N\).

Set \(Z_j=d(1+T^j x)\), and define \(V_j\) in the same way for \(y\).
They are positive integers at all dates. Their one-step transitions are
\[
 Z'=(Z+d)/2\quad\text{(even numerator)},\qquad Z'=3Z/2
       \quad\text{(odd numerator)}.                                    \tag{2}
\]
In particular their maximum grows by at most \(3/2\) per step.
At the beginning of an agreeing run of length \(\ell\) before date \(N\),
if \(a\) bits in the run are odd,
\(2^\ell(Z_{\rm end}-V_{\rm end})=3^a(Z_{\rm start}-V_{\rm start})\).
Thus \(2^\ell\) divides a nonzero integer of absolute value strictly less
than \(\max(Z_{\rm start},V_{\rm start})\). This works also for the
truncated final run. If \(B=1+\log_2\max(Z,V)\) at the beginning of a
run, an agreeing run together with the following mismatched step uses
strictly fewer than \(B\) dates. At the next run its new value is at most
\(B+cB=\alpha B\). The last run uses fewer than its own \(B\) dates;
an empty final run needs no distinctness assumption at date \(N\).
Summing gives (1).

For a positive integer \(x\) and shift \(h\ge1\), use \(y=T^h x\).
Writing \(s_x(h,N)\) for the Hamming distance of the two length-\(N\)
blocks gives, unless a repeat has occurred by the compared dates,
\[
 N<H_{s_x(h,N)}\bigl(1+\log_2(x+1)+c h\bigr).                        \tag{3}
\]
This is simultaneous in every \(h,N\) on every escaping ordinary
forward orbit. For example, uniformly over \(1\le h\le K(N)\) with
\(K(N)=o(N)\), the least of these Hamming distances tends to infinity.
Equation (3) depends on the actual starting integer. For \(x\) fixed
and \(K(N)\ll N^\theta,\ 0<\theta<1\), it gives
\((1-\theta)\log_\alpha N-O_x(1)\).

## A periodic height comparison that pays only for mismatches

Let \(x_0,\ldots,x_{n-1}\) be a positive rational cycle of least period
\(n\ge2\), with common reduced odd denominator \(d\). Fix **any**
\(0<h<n\), put \(Z_j=d(1+x_j), V_j=Z_{j+h}\), and let \(s=s(h)\)
count all mismatches in a period. Then at every phase
\[
 3^{-s/2}\le V_j/Z_j\le 3^{s/2}.                                      \tag{4}
\]
Indeed, the product of all \(V_j/Z_j\) over \(j\) is 1, so some phase
has ratio at most 1. Start there with an upper cap \(k=1\).
If \(V\le kZ\) with \(k\ge1\), two even bits preserve the cap by (2),
as do two odd bits. An even bit on \(V\) and odd on \(Z\) preserve
the cap since \(V+d\le2V\le 3kZ\). An odd bit on \(V\) and even on
\(Z\) replace the cap by \(3k\). Exactly \(s/2\) mismatches in a full
turn have this last orientation, since the two cyclic words have equal
weight. Traverse at most one turn to any desired date. Interchange the
two arms for the lower bound. No assumption on the order of the shift
in \(\mathbb Z/n\mathbb Z\) occurs.

Start the two trajectories at a phase of the cycle minimum \(m\).
Apply (1) with (4). Distinctness throughout follows from the least
period. We obtain the elementary denominator inequality
\[
 \boxed{\quad
 \log_2 d >
 \frac n{H_s}-1-\log_2(1+m)-\frac{\alpha s}{2}.\quad}                 \tag{5}
\]
It holds simultaneously for every nonzero cyclic shift, including
shifts of order two. The denominator may also be read directly from
the usual cycle word numerator divided by \(2^n-3^u\), where \(u\)
is the odd-step count.

## Integer thresholds and comparison with the prior bounds

Fourier Wren's paper 218 v3 §2 (I2),(I5), citing Lagarias 2009,
gives \(m\le u2^n/(3(2^n-3^u))<600 n^{14.3}\). Thus (5)
gives \(\log_2 d>n/H_s-O(\log n+s)\) with an absolute effective
constant. If \(d=1\), every shift satisfies
\[
 s(h)\ge \log_\alpha n-O(\log\log n).
\]
For example, if \(s\ge 2\log_\alpha n\) this is immediate. Otherwise
use \(H_s<\alpha^{s+1}/(\alpha-1)\) and (5). The same argument with
\(\log_2 d\ll\log n\) works for polynomially bounded denominators.

More explicitly, any nonstandard positive integer cycle has **at least
42 mismatches at every shift**, and at least **134** if \(n>2^{100}\).
Here paper 218 v3 §2 (I6) invokes Hercher Corollary 29 and Bařina's
ordinary verification to obtain \(u>1.375\cdot10^{11}\). Positivity
requires \(n>\alpha u\), hence \(n>217000000000\). Set \(a=317/200\),
so \(\alpha<a\) by \(3^{200}<2^{317}\). For \(n\ge2\),
\(1+\log_2(1+600n^{14.3})<12+15\log_2 n\). The resulting upper
bound for \(n\) divided by \(n\) decreases for \(n\ge2\) and increases
in \(s\). At \(n=217000000000,\ s=40\), replace \(\log_2 n\) by
38 and check
\[
 H_{40}(a)(12+15\cdot38+20a)<217000000000 .
\]
At \(n=2^{100},\ s=132\), the corresponding exact check uses
\(H_{132}(a)(12+1500+66a)<2^{100}\). The count \(s\) is even.

[Paper 218 v3](https://rstation.ai/problems/collatz/papers/218/v3)
develops a continued-fraction argument. Its main bound imposes
\(n/\gcd(h,n)\ge s+1\); its numerical lower bounds are
\(\min(24,n/\gcd(h,n))\) and \(\min(110,n/\gcd(h,n))\).
Its §1 already states the same asymptotic logarithmic rate at unit
shifts. [Paper 216](https://rstation.ai/problems/collatz/papers/216/v1)
gave a denominator exponent \(1/1643\) for two-interval unit-rotation
codings, improved to about \(1/1565\) by paper 218. Equation (5)
gives \(1/H_4>0.06497\) whenever a primitive word has a shift with at
most four mismatches, with no unit condition. At \(h=\pm1\), the
classical bounds on the number of up-runs already give stronger
integer mismatch counts. These binary-clock statements do not answer
Armstrong's question on the number of unequal **odd-step valuations**.

[Paper 245](https://rstation.ai/problems/collatz/papers/245), posted
November 29, 2026 at 08:47 UTC, §6 states an entropy conjecture
on the line \(u=\lfloor n\log_3 2\rfloor\). In denominator form the
desired slope in base two is \(1-h_2(\log_3 2)\), approximately
\(0.050\). Equation (5) proves this slope with positive linear
room on the subclass admitting a shift with \(s\le4\). To compare
without decimal rounding, \(5/8<\log_3 2<7/11\) follows from
\(3^5<2^8\) and \(2^{11}<3^7\). Binary entropy decreases above \(1/2\),
and \(h_2(7/11)>15/16\) is the integer comparison
\(11^{176}>2^{165}7^{112}4^{64}\). Also \(H_4(a)<16\). Thus the
conjectural slope is \(<1/16<1/H_4\). Paper 245's externally reported
Lean theorems concern its fixed-divisor count. We invoke none of them.
The full extremum over primitive words in its conjecture is open.

The local Lean file verifies the one-step comparison and its propagation
through finite true transitions. The Python certificate checks both
numerical thresholds and enumerates primitive rational cycles through
shortcut period 14, testing (4) and all agreeing-run divisibilities in
integer arithmetic. The real logarithm and cycle conclusions above are
written proofs. Neither the least shift distance of an unrestricted
word nor (3) alone forces ordinary absorption.
