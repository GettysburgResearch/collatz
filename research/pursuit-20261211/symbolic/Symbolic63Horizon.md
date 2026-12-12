# The observation length for a ternary Syracuse offset

**Proposed written theorem with external inputs.** For a geometric
Syracuse word the number of ternary digits that can be kept, up to
a fixed fractional margin, is governed by the binary entropy of the
source. The total division exponent can be kept at the same time.
The proof below uses the p-adic Subspace Theorem twice. There is no
effective threshold or pointwise descent claim.

Put \(\gamma=\log_2 3\), and let \(G_i\) be independent with
\(\Pr(G_i=g)=2^{-g}\), \(g\ge1\). Write
\[
 S_j=G_1+\dots+G_j,\qquad Z_j=\sum_{i=1}^j3^{i-1}2^{-S_i}.
\]
Reduce the rational \(Z_j\) modulo any power of three, using the inverse
of two. Lifting from depth \(r\) to depth \(n\) means keeping the
residue modulo \(3^r\) and drawing the remaining \(n-r\) digits
independently and uniformly. Write \(\|\cdot\|_1\) for the sum of
absolute differences, with maximum two on probability measures.

**Theorem.** Fix \(\eta>0\). For \(q\le n\) with
\(q\ge(\gamma/2+\eta)n\), the joint law of
\((S_q,Z_q\bmod 3^n)\) is within
\[
                           O_{\eta,A}(n^{-A})                       \tag{1}
\]
in this norm of the uniform lift from depth \(q\), for **every** fixed
\(A>0\). Thus any fixed ratio of extra digits to length strictly below
\(2/\gamma-1\) works for all powers of decay. Conversely for
\(q\le(\gamma/2-\eta)n\) the distance tends to two. Even at
\(q=\gamma n/2+O(1)\) there is a positive lower bound.

[Transfer to ordinary intervals](Symbolic63Transfer.md) gives consequences
for an input ternary residue and the exact pair consisting of the odd
count and the terminal integer. Neither theorem gives information on the
entire future of a single specified start without averaging.

## Inputs and comparison

* The renewal construction is from [Tao, §7](https://arxiv.org/html/1909.03562v7).
  We use the quantitative observation and excursion estimates specifically
  as stated in [Wren, Paper 267, §2, Lemmas 6 and 7](https://rstation.ai/problems/collatz/papers/267).
  Their inputs include [Paper 51, Theorem B](https://rstation.ai/problems/collatz/papers/51)
  and [Paper 48, §4](https://rstation.ai/problems/collatz/papers/48).
  We do not need a numerical choice of the constants.
* [Paper 37, §10](https://rstation.ai/problems/collatz/papers/37)
  treats extra precision by stopping the observation early.
  [Paper 48, §§8–9](https://rstation.ai/problems/collatz/papers/48)
  gives polynomial estimates at a positive extra fraction depending
  on the desired power. [Paper 9, §9](https://rstation.ai/problems/collatz/papers/9)
  gives a collision estimate with a finer modulus.
  The joint mixing for depths at most \(q\) is established work, see
  [Paper 5, v3](https://rstation.ai/problems/collatz/papers/5).
* We use the rational-form [p-adic Subspace Theorem, Theorem 1.1
  in Evertse's notes](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1).
  In the two applications an integer vector of fixed dimension has
  size \(2^{O(n)}\) and the product of the local forms' absolute values
  is at most \(2^{-cn}\) for fixed \(c>0\). The vectors lie in a finite
  union of proper rational subspaces. Dividing by the common integer
  gcd only decreases the product or leaves it unchanged. Bounded
  primitive vectors in dimension at least two are harmless.

Two points in the argument below are useful together. A fixed collection
of black triangles has a bound on its **total** vertical depth.
It applies to the last unfinished crossing as well. Then, when going
from individual Fourier coefficients to total variation, the block
providing decay can be removed from the **middle** of the word.
Both of the remaining pieces enter the collision estimate.

## 1. Total depth of a fixed number of triangles

For \(3\nmid\xi\) use the strip \(1\le j\le N=\lfloor n/2\rfloor\)
and the black and white coloring of Paper 267. At height \(l\in\mathbb Z\)
the point is black if the centered fractional part of
\[
             \xi 2^{1-l}/3^{n-2j+2}
\]
has absolute value at most a fixed small \(\epsilon>0\), with powers
of two interpreted modulo the indicated power of three. For a point
\((j,l)\) in a black triangle with top ordinate \(b\), set
\(m=n-2j+2\), \(s=b-l\). By the corner formula and bound in
Paper 267, §§2–3, there is an odd integer \(y\) with
\[
       2^b y\equiv 2\xi\pmod{3^m},\qquad
                  |y|\le\epsilon 3^m 2^{-s}.                       \tag{2}
\]
We only use points with \(l\ge0\), so \(b\ge0\).

For a fixed number \(k\) of such points, with common \(\xi\), suppose
\(b_i=O(n)\) and every pair of top ordinates is separated by a
difference tending to infinity. Then
\[
                \sum_{i=1}^k s_i\le\gamma\max_i m_i+o(n).           \tag{3}
\]
For \(k=1\) this follows from \(|y|\ge1\). Otherwise reorder so that
\(m_1\ge\dots\ge m_k\) and put \(U_i=2^{b_i}y_i\). At infinity and
two take the coordinate forms on \(U\), and at three take
\[
                 U_1,\ U_2-U_1,\dots,U_k-U_{k-1}.
\]
All are bases. The local product is at most
\(2^{\gamma m_1-\sum s_i}\), by (2). A violation by a fixed positive
multiple of \(n\) therefore gives one fixed rational relation on an
infinite subsequence. After clearing its coefficients, the nonzero
terms have a unique minimum 2-valuation for large \(n\), since
\(v_2(U_i)=b_i\). This contradicts the relation. In particular there
is no need for the selected triangles to be consecutive, nor for
the corner columns to be in the order of the top ordinates.

## 2. Stopping the pairing before the end of the strip

Condition on consecutive pair totals \(D_j=G_{2j-1}+G_{2j}\),
and on a last singleton if present. The marked points are
\((j,S_{2j})\) with \(D_j=3\). The splits in different pairs are
independent. The two possible splits at a marked point have equal
probabilities, and their phases for the character
\(e(\xi Z_q/3^n)\), with \(e(t)=\exp(2\pi i t)\), differ by the
phase used in the coloring. Thus the conditional modulus is at most
\(\exp(-\beta W)\) for \(\beta=\epsilon^3\), where \(W\) counts the
white marked points through column \(M=\lfloor q/2\rfloor\).
This bound allows any extra factor of modulus at most one determined
by the pair totals and the singleton.

We claim
\[
 \mathbb E e^{-\beta W}\ll_{\eta,A} n^{-A},
                 \qquad (\gamma/2+\eta)n\le q\le n.                \tag{4}
\]
The coloring and tops used throughout are those of the **full** strip.
Extend the geometric sequence indefinitely. In the notation of
Paper 267 the successive marked sites form a renewal walk \(P_i\)
from zero with independent identically distributed increments
\((H_i,L_i)\), \(L_i\ge2H_i\ge2\), of mean \((4,16)\) and with an
exponential moment. Let \(D\) be the first marked-site index with
horizontal coordinate greater than \(M\). We count marks with index
strictly below \(D\).

Use the excursions of Paper 267. Enter at the first black mark. Pass
the top at the first subsequent mark strictly above the top of the
entry triangle. The next entry is the first black mark at or after
that passage. Repeat, recording entries before \(D\). A passage can
occur after observation stops. There is no assumption that every
mark before a passage is black.

Here are the two probabilistic bounds used, with their roles in the
stopped observation made explicit.

1. By Paper 267, Lemma 7, the probability of at least \(R\) entries
   with at most \(w\) white visits up to the \(R\)-th entry is at most
   \(e^w\rho^{R-1}\) for an absolute \(\rho<1\).
   Requiring that entry to be before \(D\) only reduces the probability.
2. Consider an entry of depth \(s=b-l\ge n^{1/5}\), called large here.
   Conditional on the history through that entry, let \(W'\) count the
   white sites among \(P\) successive marks beginning at the top passage,
   on the extended walk. One can take \(P=O(\log n)\), the same for
   all these entries, so that
   \[
                        \mathbb E e^{-\beta W'}\le n^{-c}           \tag{5}
   \]
   for an absolute \(c>0\) and all sufficiently large \(n\).
   Indeed in Paper 267, Lemma 6 take the parameter
   \(A_0=\lfloor c_0\log n\rfloor\) with \(c_0>0\) sufficiently small.
   Its condition \(\log(1+s)\ge C_*(A_0+1)\) holds. By (2),
   \(s\le\gamma(n-2j+2)\) and hence \(N-j\gg n^{1/5}\), giving both
   the minimum distance and \(P\le (N-j)^{1/10}\).
   The lemma bounds the probability of at most
   \(\lceil\beta^{-1}(A_0+6)\log 10\rceil\) white marks by
   \(2\cdot10^{-A_0-6}\). The complementary event also gives a
   negative power in (5) by its discount.

Fix the desired \(A\). The part with \(W>C_A\log n\) is negligible
in (4) by the discount. On the rest, outside probability \(O(n^{-A})\),
there are at most \(C'_A\log n\) entries by bound 1. We may also
assume all the first \(n\) increments are at most \(C''_A\log n\)
in each coordinate and
\[
                         P_D^y\ge 4M-o(n)=2q-o(n).
\]
Indeed \(D\le M+1\le n\), and by exponential moments the partial
sums of \(L_i-4H_i\) through \(n\) are all within \(n^{2/3}\) of zero
except with probability \(O(n^{-A})\), by an exponential bound
and a union over the \(n\) dates.

On these events, the sum of the large entry depths is at least
\(2q-o(n)\). To see this, within an excursion the vertical distance
from entry to passage is at most its depth plus one maximum increment,
and the same bound holds up to \(D\) if the passage is later. Outside
these portions the intermediate marks are white. Thus the additional
increments number at most \(W\) plus the number of entries plus one.
All small depths together cost \(O_A(n^{1/5}\log n)\).

There must consequently be more than any fixed number of large
entries for sufficiently large \(n\). Otherwise their number is fixed
on a subsequence. Their tops are \(O_A(n)\) by the height bound at
\(D\) (the same concentration gives the upper bound) and (2).
Successive large tops increase by at least \(n^{1/5}\), since the next
entry is already above the previous top. Their total depth contradicts
(3), as \(2q\ge(\gamma+2\eta)n\).

Select the first large entry, then the first large entry after the
end of its \(P\)-mark window, and repeat. Use the extended walk for
this selection, stopping at the end of the full strip for entries.
In our observed part at most one further large entry can start within
one such window. Passing the top of that further entry would require
at least \(n^{1/5}/(C''_A\log n)>P\) increments. A selected window
extending beyond observation can therefore cost at most one additional
skipped entry. In particular, for any fixed \(J\) and all sufficiently
large \(n\), the first \(J\) selected windows are fully observed.

The selections are stopping times. On the event that these \(J\)
windows are fully observed, \(e^{-\beta W}\) is bounded by the product
of their discounts. To bound the expectation of that product we
only require the selected entries to exist in the full strip, dropping
the other restrictions. Repeated conditional expectation at the
selected entries gives at most \(n^{-cJ}\) by (5), since earlier
discounts are already determined. Taking \(J>A/c\) proves (4).
This uses a fixed \(J\) before taking \(n\) large.

For comparison, if \(q\le(\gamma/2-\eta)n\), take
\(\xi=2^{\lfloor(\gamma-\eta)n\rfloor}\).
With probability tending to one, \(S_q\le\lfloor(\gamma-\eta)n\rfloor\)
and \(Z_q\le n^2\), by concentration and \(\mathbb E Z_q=q/3\).
Then \(\xi Z_q\) is an integer and \(\xi Z_q/3^n=o(1)\) in the
ordinary real metric. The primitive Fourier coefficient tends to one.

## 3. Counting collisions after removing a middle block

We will need the following estimate in two dimensions. Suppose
\(H=3^h\), \(D=2^d\) and \(X,Y\ge1\) all have logarithms \(O(n)\).
For some fixed \(c>0\) assume
\[
                   V=XY/H\ge 2^{cn},\qquad D/Y\ge 2^{cn}.
\]
Then
\[
 \#\{(a,b)\in\mathbb Z^2: |a|\le X,\ |b|\le Y,\ H\mid Da+b\}
                              \ll V.                               \tag{6}
\]
The constant is uniform at fixed margins and fixed upper bounds
on the normalized logarithms.

Scale the coordinates by \(1/X,1/Y\) and use the maximum norm.
The congruence lattice has scaled determinant \(1/V\).
A shortest nonzero vector has length \(\lambda\ge1/V\) for all
sufficiently large \(n\). On an axis this follows from coprimality
and \(X,Y\ge1\). Off the axes, a violation would give
\(|ab|\le H/V\). Apply the Subspace Theorem to \((U,b)=(Da,b)\)
with coordinates at infinity and two, and \(U,U+b\) at three.
The local product is at most
\[
                   |U b|D^{-1}H^{-1}=|ab|/H\le1/V .
\]
On an infinite subsequence the ratio \(b/U\) would be a fixed nonzero
rational, whereas \(|b/U|\le Y/D\to0\). This proves the lower bound.

If \(\lambda>1\) the count is one. Otherwise, taking determinants
against a shortest vector divides the scaled square into at most
\(1+4\lambda V\) occupied parallel lines, since these determinants
are multiples of \(1/V\) and have magnitude at most \(2\lambda\).
Each line contains at most \(1+2/\lambda\) points by separation in
a coordinate attaining the maximum norm of the direction.
Their product is \(O(V)\), proving (6).

## 4. From primitive decay to the joint lift

Assume the hypotheses of (1) and \(q<n\). Split the \(q\) letters
into a fixed number of consecutive blocks. Take a reserved first
block of even length \(a_0=\eta n/4+O(1)\), then blocks of lengths
between \(c_\eta n\) and \(a_0/5\), even except possibly the last.
This is possible with \(c_\eta>0\) by choosing sufficiently many
blocks of nearly equal lengths for the remainder. The number of
blocks can be held fixed.

For a block of length \(u\) with cumulative sums reindexed from its
start, impose the following conditions, all measurable from pair totals
and the last singleton.
\[
 \left|S_u-2u\right|\le C_A\sqrt{n\log n},\qquad
  \frac54\sum_{0\le j,\ 2j<u}3^{2j}2^{-S_{2j}}\le n^B.               \tag{7}
\]
The latter bounds the real \(Z_u\) by grouping terms in pairs and
using gaps at least one. Its left side has expectation \(O(n)\)
because \(\mathbb E 2^{-G}=1/3\). Choose \(C_A\) for a tail
\(O(n^{-A})\) by exponential moments. Each integer sum \(s\) in
this range has probability at least \(n^{-C}\) for a fixed \(C\)
depending on \(A,\eta\), by
\(\Pr(S_u=s)=\binom{s-1}{u-1}2^{-s}\) and Stirling's bounds.
Choose \(B\) so large that failure of the second condition has
probability \(O(n^{-A-2}+n^{-C-2})\) and also \(o(n^{-C})\).
For instance take \(B>A+C+4\). Thus each specified sum in range
together with the second condition still has probability bounded
below by an inverse polynomial.

Condition on (7) and specify the exact sum of each block. All blocks
are now independent, and \(S_q\) is fixed. The offset \(Z_q\) is
a sum of the individual offsets multiplied by
\(3^{\text{preceding length}}2^{-\text{preceding sum}}\).
On \(\mathbb Z/3^n\) the Fourier transform of the conditional law is
therefore a product of individual transforms \(f_i(\xi)\), including
the scaling in each \(f_i\).

Consider a frequency of conductor \(3^k\) with \(q<k\le n\).
For **every** prescribed \(L_0>0\) some nonreserved block \(i\)
has
\[
                         |f_i(\xi)|\ll n^{-L_0}.                   \tag{8}
\]
Indeed the product over all nonreserved blocks is the transform
of the conditioned tail at a primitive character of depth \(k-a_0\).
The tail has length \(q-a_0\ge(\gamma/2+\eta/2)(k-a_0)\).
All block boundaries there respect the pairing. Conditioning on
the sums and restrictions (7) costs at most a fixed polynomial in
the nonnegative majorant of (4). Hence this product is bounded by
any desired inverse power. Taking the power larger than \(L_0\)
times the fixed number of factors proves (8).

For each possible \(i\) we claim the complementary product
\(\prod_{j\ne i}f_j\) has squared sum over **all** frequencies at
most \(n^{O_{A,\eta}(1)}\). The estimate is independent of \(L_0\).
It suffices by Parseval to show that the law with block \(i\)'s
contribution omitted has every atom at most \(n^{O(1)}3^{-n}\).

Write \(l,d,r\) for the lengths before, in, and after the omitted
block and \(x,s,y\) for the respective sums. For a word of length
\(l\) and sum \(x\) its numerator \(A=2^x Z_l\) is integral and
determines the word when \(l,x\) are fixed. In fact subtract the last
term \(3^{l-1}\) and the valuation at two gives the last gap if
\(l\ge2\). Divide by its power of two and continue. For length one
the sum suffices. Similarly write \(B'\) for the numerator of the
remaining right word, zero for the empty word.
By (7) and the bounded number of blocks,
\[
               0\le A\le n^{C'}2^x,\qquad
               0\le B'\le n^{C'}2^y                               \tag{9}
\]
for a fixed \(C'\). Indeed every block's scale \(3^u2^{-S_u}\)
is at most one for large \(n\). Each pair \(A,B'\) has conditional
mass at most \(n^{O(1)}2^{-x-y}\) by injectivity and the cost of
conditioning.

Multiplying the remaining offset by \(2^{x+s+y}\), an invertible
operation, gives
\[
                       2^{s+y} A+3^{l+d}B' .
\]
For pairs giving one fixed residue modulo \(3^n\), subtract one
realized reference pair \(A_0,B'_0\). Then
\[
 A-A_0=3^{l+d}a,\qquad b=B'-B'_0,\qquad
                       2^{s+y}a+b\equiv0\pmod{3^{n-l-d}}.
\]
Use (6) with
\[
 X=n^{C'}2^x/3^{l+d},\quad Y=n^{C'}2^y,\quad
 H=3^{n-l-d},\qquad D=2^{s+y}.
\]
Here \(d\le l/5\), so \(x-\gamma(l+d)\ge(2-1.2\gamma)l-o(n)\)
is positive with a linear margin. Also \(s\gg_\eta n\) and
\[
             x+y-\gamma n=2(q-d)-\gamma n+o(n)\gg_\eta n.
\]
All hypotheses of (6) hold. We get at most
\(O(n^{2C'}2^{x+y}3^{-n})\) pairs, proving the asserted atom
bound even when the omitted block is last.

Partition the frequencies of conductor greater than \(3^q\)
according to any choice in (8). On each class the squared transform
sums to at most \(n^{-2L_0+O(1)}\) by the complementary estimate.
The transform of the difference from the uniform lift is exactly
the original transform on these frequencies and zero elsewhere.
Cauchy–Schwarz and Parseval therefore bound the \(\ell^1\) difference
by any desired inverse power. Mix the good conditional laws, keeping
the sum label, and restore the discarded mass \(O(n^{-A})\).
This proves (1).

## 5. Sharpness and the ordinary coarse digits

For clarity, (1) also recovers the known ordinary joint smoothing
bound. For \(r\le q\) the distance at depth \(q\) from lifting the
joint law at depth \(r\) is \(O_A(r^{-A})\). For each
\(r<k\le q\) use (1) at length \(k-1\) and depth \(k\), with
a fixed positive margin for all large \(k\). Add the independent
tail of \(q-k+1\) letters. Its offset is shifted in by
\(3^{k-1}2^{-S_{k-1}}\), so uniformity of the last digit is preserved
when the previous sum is retained. The resulting pair at depth
\(k\) is therefore within \(O_A(k^{-A-1})\) of its lift from
\(k-1\). Telescope, lifting all errors uniformly to the final
depth. Bounded \(k\) are harmless.

It follows that the lift from \(q\) to \(n\) can, with \(o(1)\)
error, be replaced by a law whose every atom is at most
\(3^{-n+o(n)}\). Take \(r=\min(q,\lceil n^{1/4}\rceil)\)
in the preceding smoothing, with no error when \(r=q\).
On \(S_q\le s\) there are at most \(2^s\) distinct words, since
each has probability at least \(2^{-s}\). For
\(q\le(\gamma/2-\eta)n\) take \(s=\lfloor(\gamma-\eta)n\rfloor\).
The event has probability tending to one by concentration, but
its image has mass \(o(1)\) under the lifted law. For
\(q=\gamma n/2+O(1)\) take \(s=\lfloor 2q-\sqrt q\rfloor\).
The event has probability bounded below by the central limit theorem.
The same comparison still gives \(o(1)\) under the lift because
the atom bound here is \(3^{-n+O(n^{1/4})}\), apart from the
\(o(1)\) total error. This proves the two lower bounds.

The renewal and Diophantine arguments are external to Lean.
[Finite arithmetic](Symbolic63Horizon.lean) is described in the
[ordinary transfer note](Symbolic63Transfer.md).
