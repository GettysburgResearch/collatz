# Polynomial gain at one positive target and bounded gain at its double

The ratio \(G(2y)/G(y)\) from [ESCAPE_GAIN_SPECTRUM.md](ESCAPE_GAIN_SPECTRUM.md)
can tend to zero on a large family of ordinary positive targets, even with a
power lower bound on \(G(y)\). The normalized spike \(G(y)\asymp y\) on an
escaping spine is materially stronger.

**Proposition.** There is an absolute finite \(B\) such that, as the positive
real \(Y\to\infty\), put \(k=\lfloor(\log_3Y)/70\rfloor\). A proportion
\(1-o(1)\) of the actual integers
\[
                  Y\le y<2Y,\qquad y\equiv-1\bmod3^k
\]
satisfy simultaneously
\[
             Y^{1/200}\le G(y)\le Y^{1/60},\qquad G(2y)\le B.        \tag{1}
\]
There are \(\gg Y^{69/70}\) such targets per sufficiently large octave.
Here \(G\) ranges over the complete positive inverse tree at all clocks,
including excursions above every stated cutoff.

**The signed anchor.** Extend the inverse letters to a ternary root
\(v\in\mathbb Z_3\): \(E(v)=2v\) and \(O(v)=(2v-1)/3\) on its legal
class \(v\equiv2\bmod3\). A word with \(r\) odd letters and length \(j\)
has gain \(g=3^r2^{-j}\) and is legal on one ternary ball modulo \(3^r\).
The elementary Haar maximal bound is
\[
                       \pi(G>u)\le u^{-2}\quad (u\ge1).
\]
Indeed the words stopped at the first gain above \(u\) are prefix-free
in reverse order. Under the independent letters with odd probability \(3/4\)
the probability of each such word is \(3^{-r}g^2\). Sum the corresponding
legality-ball masses. This is Weaver's existing gain tilt.
[Paper 177/v1, §7](https://rstation.ai/problems/collatz/papers/177/v1)
· [Paper 178/v1, equation (3)](https://rstation.ai/problems/collatz/papers/178/v1).

At the negative integer \(-2\) every legal predecessor is an integer at most
\(-2\). The nonnegative sign and the fixed state \(-1\) cannot feed \(-2\).
Writing \(m=|z|\) on such a path, the forward map is \(m/2\) at evens and
\((3m-1)/2\) at odds. Each predecessor path through its first visit to \(2\)
is simple because \(2\mapsto1\mapsto1\). The positive distinct-state
estimate used in the preceding note applies to these magnitudes as well:
the same parity-cylinder counts hold, and the negative affine offset can only
decrease the upper bound on forward images. Hence \(\sum 1/m_i\le C_*\)
on any such simple path. A word of gain \(g\) from signed start \(-m\)
to \(-2\) satisfies
\[
       g=\frac2m\prod_{\rm odd\ departure}
                  (1-1/(3m_i))^{-1}\le C/m.
\]
Every \(m\) visits \(2\) at most once. Therefore \(B_0=G(-2)<\infty\);
in fact the sum of squared gains over *all* words ending at this signed
target is finite. Let \(S_k\) sum \(g^2\) over reverse words stopped precisely
on their \(k\)-th odd inverse at \(-2\). These word sets are disjoint in
\(k\), so \(S_k\to0\).

Condition Haar on \(-2+3^k\mathbb Z_3\). Every initial word using at
most \(k\) odd inverses has the same legality as at \(-2\) and gain at
most \(B_0\). For a word stopped at its \(k\)-th odd inverse, the new
endpoint at input \(-2+3^k z\) is its signed integer endpoint at \(-2\)
plus \(2^jz\), so it is Haar. With \(B=2B_0\), the probability that this
word extends to gain above \(B\) is at most \(g^2/B^2\). Taking the union
gives
\[
       \Pr(G(v)>B\mid v\in-2+3^k\mathbb Z_3)\le S_k/B^2=o(1).       \tag{2}
\]
This adapts Weaver's integer-root concentration proof to the nonperiodic
negative target \(-2\). No conclusion uses an unverified forward fate at
a positive integer.

**Return to ordinary targets with growing precision.** Take
\(J=\lfloor(3/5)\log_2Y\rfloor\). Truncating the gain search at \(J\)
steps gives a function of the target modulo \(3^J\). As \(y\) ranges
over the displayed progression, \(2y\) visits its \(3^{J-k}\) possible
classes periodically. The discrepancy for any set of these classes is
\(O(3^J/Y)=o(1)\) in conditional probability. By (2), the proportion
with truncated \(G(2y)>B\) is \(o(1)\).

It remains to control arbitrarily late actual positive arrivals. Write
\(M_J(R)=|T^J[1,R]|\). For the explicit elementary image and orbit-union
estimates use
\[
 M_J(R)\ll R2^{-J/40}+2^J,\qquad
 \left|\{v\le R:\exists x\le S,\ t\ge J,\ T^t x=v\}\right|
              \le M_J(R)+2JM_J(S).
\]
The first comes from a cut at \(3J/5\) odd steps. The second covers the
future by the \(M_J(S)\) orbits present at date \(J\), deletes at most
\(2J\) boundary vertices per newly inserted path, and injects the remaining
selected states via \(T^J\). If a word of gain above \(B\ge1\) ends at
\(2y\), its positive start is at most \(2y\le4Y\).
The number of \(y\)'s with such an arrival at \(t\ge J\) is therefore
\(O((1+\log Y)Y^{1-3/200})=o(Y^{69/70})\). This error is small relative
to the *selected* progression.
[Exact high-clock target bound, equations (1)–(3), source commit bdc5bad4](../arithmetic/ALL_CLOCK_ADJACENT_TARGETS.md)
· [Weaver, orbit-union argument, §7](https://rstation.ai/problems/collatz/papers/177/v1).

To get the upper bound on \(G(y)\), a gain above \(Y^{1/60}\) into
\(y<2Y\) must start at an integer \(x\le2Y^{59/60}\). Apply the orbit-union
estimate directly to all these full orbits: at most
\(M_J(2Y)+O(JY^{59/60})=o(Y^{69/70})\) of their target vertices lie
in the octave. Finally, \(y\equiv-1\bmod3^k\) admits \(k\) consecutive
odd inverses, from the positive source \(2^k(y+1)/3^k-1\). Their gain
\((3/2)^k\) is at least \(Y^{1/200}\) eventually because
\(\log_3(3/2)/70>1/200\). This proves (1).

The finite signed anchor controls the bounded-gain arm. The growing
all-odd prefix supplies the other arm. Bounds restricted to linear normalized
spikes evade this ordinary construction, which has \(G(y)/y\to0\).
