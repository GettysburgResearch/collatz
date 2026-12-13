# A second clock forces an entropy loss in every translated interval

**PROPOSED, source-qualified.** Write \(T(2z)=z,\ T(2z+1)=3z+2\),
\(Q_j\) for the odd count in j departures, \(\gamma=\log_2 3\) and
H for binary entropy. Let \(1/2<\theta<1\) satisfy
\(H(\theta)>\gamma\theta\). For some \(c_\theta>0\), the number of
positive integers in **any interval of length \(2^k\)** satisfying
\[
               Q_j\ge\theta j\qquad(0\le j\le3k)
\]
is at most \(2^{(H(\theta)-c_\theta)k}\) for all sufficiently large k.
The usual count using the first k bits alone has exponent \(H(\theta)\).
This result allows an arbitrary translation, even far above \(2^k\).

For the [ladder](GRAPH.md), let \(m\ge0\) and require
\[
              5Q_j-3j\ge-m \qquad(0\le j\le10k).
\]
Then uniformly in the interval and m the count is at most
\[
                 2^{0.9675 k+0.12m+o(k)} .                         \tag{1}
\]
As a result, in [the passage theorem](PASSAGE.md) one can replace
\(s>H(3/5)\) by **\(s>0.9675\)**, including in the operator norm tail
exponent. The two original eigenvalue tests above \(H(3/5)\) do
not depend on the input used here.

## The projection used

We use the proposed p-adic Rényi dimension formula of
[PR 231, FLATTENING (5)–(6)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FLATTENING.md),
also argued in [PR 230, PADIC (8)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/PADIC.md).
Specifically, take \(q>1\), \(0<p<1\) satisfying
\[
                 (1-p)^q+3^{q-1}p^q\le1.                           \tag{2}
\]
For independent positive gaps with probabilities \(p(1-p)^{g-1}\),
write \(L_i\) for the successive sums of the gaps. Let \(\pi_b\)
be the law of \(\sum_{i=1}^b 3^{i-1}2^{-L_i}\bmod 3^b\).
The input, in **counting** norms, is
\[
           \|\pi_b\|_q\le 3^{-b\rho+o(b)},\qquad \rho=1-1/q.        \tag{3}
\]
Only this upper estimate for fixed p and q is needed.

Take k steps with b ones. Read the odd positions \(i_1>\cdots>i_b\)
from the last one back, numbering from zero. The terminal state y
then has the above residue with \(L_j=k-i_j\), by the affine identity.
All distinct parity words with these data give distinct gap tuples,
even when the earliest one is not at the first date. Their probability
per tuple is at least \(p^b(1-p)^{k-b}\). Inside \(2^k\) consecutive
integers each word is used at most once. Thus for **any** set Y of
permitted endpoints their number of sources is at most
\[
   p^{-b}(1-p)^{b-k} \left(\frac{|Y|}{3^b}\right)^\rho 2^{o(k)}.      \tag{4}
\]
This follows by summing over the trit projection of Y and using
Hölder. It holds at \(b=0\) too. The error is uniform for \(0\le b\le k\)
by bounding finitely many small values separately.

At fixed b all endpoints lie in an interval of length at most
\(3\cdot3^b\). The initial interval contributes at most \(3^b\)
by its slope, and the affine correction lies between zero and
\(3^b\) by summing the geometric upper bounds on the individual
terms. This is the reason the **size of the translation drops out**.
Write \(l=\lceil\gamma b\rceil\). At most a bounded number of
intervals with \(2^l\) integers cover the endpoints.

## A recursion with the score allowance kept

Start with allowance \(M\ge0\) in odd-count units, requiring
\(Q_j-\theta j\ge-M\). At a first horizon of k dates use the bound
\[
                   2^{a k+B M+o(k)},\qquad
   a=H(\theta),\quad B=\log_2(\theta/(1-\theta)).
\]
Indeed each admissible k-bit word has probability at least the
reciprocal of this bound under independent bits of bias \(\theta\).
Any larger a or B is also valid.

Suppose the indicated form of the bound holds on the l-bit scale
for the required future horizon. At \(b=uk\), the remaining allowance
is \(M+(u-\theta)k\ge0\). Use that bound on the intervals covering y.
Insert it in (4) and take base-two logarithms divided by k. Writing
\(C=-\log_2(1-p),\ J=\log_2(p/(1-p))\), the result is at most
\[
      C-Ju+\rho\big[-(1-a)\gamma u+B(M/k+u-\theta)\big]+o(1).
                                                                    \tag{5}
\]
For \(l=0\) the bound by a constant suffices. Small l and rounding
are harmless in \(o(k)\). A sum over b costs only \(O(\log(k+1))\)
in the logarithm. This procedure uses the true continuation from
the endpoint, with no randomization of a future tape.

If
\[
                  \rho B\le J+\rho(1-a)\gamma\le B ,
\]
the worst case in (5) is bounded by substitution of \(u=\theta-M/k\).
It gives another bound of the same form with unchanged B and
\[
             a'=C-J\theta-\rho(1-a)\gamma\theta .                 \tag{6}
\]
The required horizon increases from \(N(l)\) to
\(k+\max_{0\le b\le k}N(\lceil\gamma b\rceil)\).

For the qualitative result take \(p=\theta\). At \(q=1\) the left
side of (2) is one, with derivative
\((\gamma\theta-H(\theta))\ln2<0\). Fix q sufficiently close to one
from above and enlarge B by one sufficing for the two inequalities.
Then (6) saves \(\rho(1-H(\theta))\gamma\theta>0\) at the first
iteration. The horizon is at most \(3k\). Absorb the lower-order loss
by halving this saving.

## Constants for (1)

Take \(q=6/5,\ p=721/1250,\ \rho=1/6\). Use the allowance
\(M=m/5\), \(B=3/5\), and start with \(a=0.971\).
Here (2) is strict. The two terms on its left are less than
0.356332 and 0.643658 respectively. The remaining bounds used are
\[
 H(3/5)<0.971,\quad \log_2(3/2)<0.6,\quad
 C<1.2406,\quad 0.4467<J<0.447,\quad 1.5849<\gamma<1.6 .
\]
Using the looser values in (5), each iteration replaces a by
\[
      1.2406-\tfrac35\big(0.4467+1.5849(1-a)/6\big).
\]
Three iterations give \(a<0.9675\). The horizon is bounded by
\((1+1.6+1.6^2+1.6^3)k+O(1)<10k\) eventually.
[Tilt.lean](Tilt.lean) checks the cleared power bounds, the linear
optimization in (5) with the relaxed constants, and the iterations.
Run `lean -DwarningAsError=true Tilt.lean` as for Ladder.lean.
The p-adic input and the counting proof are on paper.

## Uniform summation of inverse paths

On a downhill path with n raw steps the total score is nonnegative,
so the slope \(a_w\) is at least \(r^n\), with \(r=3^{3/5}/2\).
In the proof of PASSAGE take \(k=\lfloor\log_2(1/a_w)\rfloor\).
Then \(10k\le n\) since \(1-(3/5)\gamma<0.05\).
Every concatenation being counted has the required prefix constraint,
and the bounded number of translated intervals of length \(2^k\)
therefore gives \(O(a_w^{-0.9675})\) sources. Here one may absorb the
little-oh in (1) because the third iterate is strictly below 0.9675
and \(m=0\). For individual edges the same argument applies, except
for the two uphill words treated separately. Applying (1) to each
dyadic interval gives the corresponding global bound for the roots.
These are all the replacements needed in PASSAGE.

A different estimate would be needed to make this work at the
critical physical bias \(\theta=1/\gamma\). There
\(H(\theta)<\gamma\theta\), so choosing \(p=\theta\) fails (2).
The exponent improvement alone does not decide whether a root
can occur.
