# Denominators along real ordinary prefixes and around an exact cycle return

For a nonempty shortcut word of length \(n\), grade \(k\), put
\(\Delta=2^n-3^k,\ B=\sum_{w_i=1}2^i3^{|\{j>i:w_j=1\}|}\).
The periodic realization is \(B/\Delta\); let \(q\) be its positive
reduced denominator. All conclusions below are deterministic. The
word in the first part is the word of the supplied ordinary source,
and in the second part it is a modification of an actual return.

## Proper native prefixes

Suppose \(x>0\) is an integer with endpoint \(y=T^nx\ne x\), with
distinct odd departures in this prefix. There are absolute effective
constants \(c,C>0\) with
\[
 q\ \ge\ c(n+1)^{-C}\max\left(\frac{2^n}{x},\frac{3^k}{y}\right).       \tag{1}
\]
If \(k=0\), \(B=0,\ x=2^ny\) and the assertion follows directly.
Otherwise \(\Delta\) is odd and coprime to 3. The affine identity
\(B=\Delta x+2^n(y-x)\) gives
\[
 \gcd(B,\Delta)=\gcd(y-x,\Delta).
\]
Put \(r=3^k/2^n\) and \(E=\prod_{\rm odd\ departures\ z}(1+1/(3z))\).
Then \(y=xrE\). By distinctness,
\(\log E\le\tfrac13\sum_{j=1}^k(2j-1)^{-1}=O(\log(n+1))\).
Positivity gives
\(|y-x|\le x E\max(1,r)\) and
\(|y-x|\le y E\max(1,1/r)\).
Use these two bounds in \(q\ge|\Delta|/|y-x|\).
The classical two-logarithm inequality for 2 and 3 gives
\(1-\min(r,1/r)\gg(n+1)^{-C_0}\) for an effective absolute \(C_0\):
apply a rational linear-forms-in-logarithms lower bound to
\(|k\log3-n\log2|\), and split at 1. This proves (1) for either sign
of the periodic realization. Stronger uniform simple-orbit reciprocal
estimates are available; the elementary polynomial cost suffices here.
[Wren, paper 218 v3 §2](https://rstation.ai/problems/collatz/papers/218/v3)
and [the prior arc-surgery denominator argument](https://github.com/GettysburgResearch/collatz/blob/eaa4ecb79f44e35d3258530e13f746b5cce1d2f6/research/astra-nine-hour-resolution-20261128/wild/CYCLE_SURGERY_DENOMINATORS.md).

In particular, if a primitive positive integer cycle of period \(N\)
is started at its least phase, **every proper prefix of length \(n<N\)**
has \(\log_2 q\ge n-O(\log N)\). Use the polynomial bound on the least
phase from [paper 218 §2 (I5)](https://rstation.ai/problems/collatz/papers/218/v3).
The actual denominator at the full return is 1.

On every escaping ordinary trajectory from fixed \(x\), let
\(E_\infty=\prod_{z\ {\rm odd}}(1+1/(3z))\). The known uniform
simple-segment reciprocal bound gives \(1<E_\infty<\infty\). Since
\(y\to\infty\), \(r=y/(xE)\to\infty\). Hence the periodic realizations
\(P_n=B/\Delta=xr(E-1)/(1-r)\) converge to
\(-x(E_\infty-1)\) in the reals and to \(x\) in \(\mathbb Z_2\).
Moreover
\[
 \liminf_{n\to\infty}q_n/2^n \ge 1/(xE_\infty).
\]
Indeed \(q_n\ge2^n(r-1)/|y-x|\) for large \(n\); for the 2-adic
claim \(P_n-x=2^n(y-x)/\Delta\) has valuation at least \(n\).
[Simple-segment reciprocal input, paper 28](https://rstation.ai/problems/collatz/papers/28).
The two limits describe different completions.

## Changing one raw bit of an actual return

Let the word of a positive integer cycle have least period \(n\) and
\(k\ge2\) odd departures. Change any one bit and rotate the word so
that bit is last. Let \(y\) denote the original cycle state immediately
after that bit, and \(D'=|2^n-3^{k\pm1}|\) the new unreduced
denominator. Then **exactly**
\[
 q'=\frac{D'}{\gcd(D',4y+1)}.                                         \tag{2}
\]
If the original last bit was zero, write its original numerator as
\(B=\Delta y\). The new numerator is \(B'=3B+2^{n-1}\), hence
\(B'=y(2^n-3^{k+1})+2^{n-1}(4y+1)\).
If the original bit was one, \(B=3B'+2^{n-1}\), hence
\(3B'=3y(2^n-3^{k-1})-2^{n-1}(4y+1)\).
The factors 2,3 are units modulo \(D'\). The reduced denominator is
unchanged by rotating a word of positive grade, since
\(2B_{\rm rot}=3^{w_0}B+w_0\Delta\).

Let \(\alpha=\log_23\). At an even step \(x+1\) cannot increase, and
at an odd step it grows by \(3/2\). Starting at the cycle minimum
\(m\ll(n+1)^{14.3}\) gives \(y+1\le(m+1)(3/2)^k\).
The cycle has \(3^k<2^n\), by multiplication of its positive ordinary
gains. Thus \(4y+1\ll(n+1)^{O(1)}2^{(1-1/\alpha)n}\).
The same two-logarithm input gives \(D'\gg 2^n(n+1)^{-O(1)}\).
In either direction of the edit, uniformly over its location,
\[
 \log_2 q'\ge n/\alpha-O(\log(n+1)).                                  \tag{3}
\]
The edited cycle can be rational of either sign. This gives a
quantified discontinuity of the return, without presupposing a second
small-denominator word.

## Swapping a one and a zero at any distance

A stronger statement holds without an ordinary cycle assumption.
Let \(w,v\) be two words of the same length and grade, \(\Delta>0\),
with exactly two different bits. Let their reduced denominators be
\(q_w,q_v\). Then
\[
 \log_2\operatorname{lcm}(q_w,q_v)\ge
 n/(2\alpha)-O(\log(n+1)).                                             \tag{4}
\]
In particular every distinct same-grade word at Hamming distance two
from a true \(q=1\) word has exponentially large denominator, uniformly
even when the two edited positions are diametrically opposite.

To prove this, cut at the two positions and write the intervening
arcs as \(U,V\). Starting at the first edited bit gives blocks
\(1U0,\ 0U1\) followed by \(V\). Their numerator difference is
\[
 F(U)=4B(U)+2^{|U|+1}-3^{|U|_1}.
\]
Appending \(V\) multiplies the difference by \(3^{|V|_1}\), a unit
modulo \(\Delta\), since the two shorter words have equal grade and
length. Rotate to the other edited bit to get \(F(V)\), up to sign
and units. The number
\(G=\gcd(\Delta,B(w),B(v))=\Delta/\operatorname{lcm}(q_w,q_v)\)
therefore divides both positive integers \(F(U),F(V)\).
For an arc of length \(l\) and grade \(a\),
\(B(U)\ge3^a-2^a\), by placing its one-bits as early as possible;
hence \(F(U)\ge3\cdot3^a-2\cdot2^a\ge1\).
Also \(F(U)\le6\cdot2^{l-a}3^a\) by the sharp support bound above.
Consequently
\[
 G\le\sqrt{F(U)F(V)}
 \le 6\sqrt{2^{n-k-1}3^{k-1}}.
\]
Use \(\Delta\gg2^n(n+1)^{-O(1)}\) and \(k<n/\alpha\) to obtain (4).
For an actual returning \(w\), the two formulas sharpen to the
exact identities
\(\gcd(\Delta,B(v))=\gcd(\Delta,F(U))=\gcd(\Delta,F(V))\).
In particular swapping **adjacent** unlike bits gives full denominator
\(\Delta\), since \(F(\varnothing)=1\). The adjacent-swap affine
identity is standard and also appears in [paper 245 §3](https://rstation.ai/problems/collatz/papers/245).
The two-arc estimate concerns independent words on the shortcut clock.
[Armstrong's two-defect rotation](https://github.com/stgoa/collatz/blob/d99505da4bc51849169cce0a7a46f0fce302afd0/areas/cycles/results/two-defect-rotation-exclusion/README.md)
concerns one word and its own shift on the odd valuation clock.

The exact return \(y=x\) is essential in (2) and is excluded in (1).
No estimate in this packet forces the existence of a second
small-denominator word near an integer cycle, or a return after a
large-denominator proper prefix.
