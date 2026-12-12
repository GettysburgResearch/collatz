# Competing at all odd counts and all future dates

**Proposed written theorem with finite Lean checks.** A restriction
in [Shortest walks](../orbit/CLOCKS.md) is that a rival must make
the same number of odd departures. Here a rival can make **any**
number of them. It can join the path at **any later time**. For
positive integers this tests every other point of the component
through a common terminal. The formal test uses a binary sequence
together with an initial ternary integer, which can be independent.

The main results below do not require an inverse entropy theorem.

* On the ordinary diagonal, escape is equivalent to finiteness of
  a series K made only from the binary word. In fact it equals a
  sum over corrected minima of the levels of the component.
  A second test for existence of escape is that some ordinary
  point passes every comparison against every rival.
* Fix **any** binary word with finite K. In ternary residue space
  the set of initial points admitting competitors with arbitrarily
  many extra odd steps and at least as large a multiplier has
  Hausdorff dimension **exactly** \(H_2(1/\gamma)\), where
  \(\gamma=\log_2 3\). Even allowing every future date in this
  count gives the same dimension as testing at date zero.
* Take independent bits of probability \(u>1/\gamma\) for a one,
  with \(u<1\), and independent Haar ternary input. With **positive
  probability** there is no strictly better rival at any date.
  This includes paths with fewer, the same, or more odd steps.
  Thus moving to every competitor still leaves a large formal set.

The pointed issue is the ordinary diagonal. The two coordinates
there encode the very same positive integer. No assertion of
absolute continuity for that input is made here.

## 1. Comparisons

Use chronological bits. For a finite word w write \(n=|w|\),
\(q=\#1(w)\), and with \(Q_i\) the count before position i, put
\[
 B_w=\sum_{i:w_i=1}2^i3^{q-1-Q_i},\qquad
 C_w=B_w/3^q,\qquad
 F_w(z)=(3^q z+B_w)/2^n,\qquad
 M_w=3^q/2^n.
\]
Work on \(\mathbb Z_3\) with its usual metric. The range of
\(F_v\), for v of length m with r ones, is a class modulo \(3^r\).
We say v competes with w at z if
\[
        F_w(z)\in F_v(\mathbb Z_3)
 \quad\Longleftrightarrow\quad
 3^r\mid 2^m(3^q z+B_w)-2^n B_v.                               \tag{1}
\]
The displacement of the comparison is \(j=r-q,\ h=m-n\).
The gain is \(M_v/M_w=3^j 2^{-h}\). Appending a common word
preserves the comparison and its displacement. For an infinite
binary word W, comparisons can be made with any of its prefixes,
including the empty prefix. Call \((W,z)\) optimal if every gain
is at most one. The empty rival forces \(M_w\ge1\) on all prefixes
of an optimal pair.

For a positive integer x take \(z=x\) and W its ordinary parity
sequence for \(T(2a)=a,\ T(2a+1)=3a+2\). Now (1) is exactly the
existence of a **positive integer** following v to \(T^n x\).
This uses the positive realization in [Shortest walks §1](../orbit/CLOCKS.md).
In particular no large positive lift is necessary at this step.

## 2. A summability condition on W

Suppose W has infinitely many ones. Let \(t_i\) be the length
through its i-th one, \(t_0=0\), and \(D_i\) the supremum of the
same-count savings of prefixes of the tail **after** \(t_i\)
steps. These are the all-time savings of Shortest walks, with the
index i now denoting which tail. Define
\[
                   K(W)=\sum_{i\ge0} 2^{t_i+D_i}3^{-i}.             \tag{2}
\]
Each \(D_i\) is a nonnegative integer or infinity. The condition
\(K<\infty\) implies \(D_i<\infty\) for each i.

In fact every comparison with \(j=-i\le0\) has
\(h\ge-t_i-D_i\), and this bound is attained if \(D_i\) is finite.
To see this, remove the first \(t_i\) letters from w. Its remaining
suffix has the same number of ones as v. Modulo \(3^{q-i}\) the
choice of input to that suffix has no effect. Hence v is precisely
a same-count comparison for the suffix. One may also choose the
suffix clock attaining a given finite saving. This argument is
independent of z.

### Ordinary integer interpretation

For each positive start the parity word has infinitely many ones.
If K is finite, \(3^i2^{-t_i}\to\infty\), so the actual values at
those dates tend to infinity by the affine formula. This rules out
repetition, hence gives escape.

For the converse suppose x escapes. Use the height
\(H(y)=y+C_\infty(y)\) on its component, with
\(H(T^n y)=M_wH(y)\) for the actual prefix w from y. The finiteness
of H follows from reciprocal packing in
[Shortest walks §2](../orbit/CLOCKS.md). Give x grade zero and
increase grade by one at odd departures, leaving it unchanged
elsewhere. The grade is well defined by going to a common
terminal, since forward paths never repeat. Denote by \(Y_i\)
the least H among points of grade i whenever represented. Minima
exist because \(H(y)\ge y\). This is the grading of
[Spectrum §4](../orbit/SPECTRUM.md).

A competing start at displacement \((-i,h)\) has grade i and
height \(3^i2^h H(x)\). Conversely every point of grade i
supplies such a comparison by following its path until it meets
the path from x. Thus for all \(i\ge0\) the maximal saving exists,
and
\[
            K(W)=H(x)\sum_{i\ge0}\frac{1}{Y_i}.                    \tag{3}
\]
Here and in (3) one can use an elementary sparsity estimate with
no inverse theorem. Choose just one representative per grade in
this component. In \([2^l,2^{l+1})\), the representatives with
at least \(3l/5\) ones in the next l steps number at most
\(2^{H_2(3/5)l}\) by the parity bijection. Every other representative
reaches an integer at most \(3\cdot3^{3l/5}\) after l steps,
since \(C_w<2^l\). Each terminal permits at most \(l+1\) starting
grades. Both exponents in bits are below 0.98. Summing by octaves
proves convergence even over **all represented grades**. This
finishes the proof of (3) and the converse.

Optimality on this diagonal also has an exact interpretation.
For an escaping component, select a point minimizing H over the
entire component. Every competitor has gain equal to its H-ratio
with the chosen point in the numerator. Thus the point is optimal.
Conversely optimality implies escape, because following a periodic
lap many times would contradict \(M_w\ge1\) for every prefix.
Indeed the product over any positive lap is strictly less than
one by positivity of its affine correction.

### Random binary input

For independent bits of bias \(1/\gamma<u<1\), almost surely
\(t_i/i\to1/u\) and \(D_i=o(i)\). For the latter assertion,
choose \(0<b<1\) so small that
\[
              \lambda=(1-u)2^b+u(2/3)^b<1 .
\]
The derivative at zero is negative. By subadditivity of the b-th
power, \(\mathbb E C_\infty^b\le 3^{-b}\sum_{k\ge0}\lambda^k\).
In the saving bound
[Shortest walks (6)](../orbit/CLOCKS.md) take
\(R=\lceil(1-u)^{-d/2}\rceil\), and bound the complement
\(C_\infty\ge R\) by Markov. This gives an exponentially small
tail for \(D_i\ge d\), uniformly in i since the word after
the i-th one again has product law. Borel–Cantelli suffices.
In particular \(K(W)<\infty\) almost surely.

## 3. Uniform cover of all future comparisons

Fix W with finite K. For positive integer j and integer L, let
\(E(j,L)\) be the set of z which admit a rival at **some**
prefix of W with j extra ones and \(h\le L\). Then \(E(j,L)\)
is a union of classes modulo \(3^j\), numbering at most
\[
          \boxed{\quad 4K\,2^{-D_0}
                       \sum_{k=j}^{L+D_0}\binom{L+D_0}{k}.\quad}  \tag{4}
\]
An empty sum means zero, including for \(L+D_0<0\).
In particular the time of the comparison costs no factor here.

**Proof.** First fix w of length n and the displacement \((j,h)\).
Write the rival as \(v=A U\), cutting just after the j-th one
of v, at length r. Then U has q ones and length \(n+h-r\).
Reducing (1) modulo \(3^q\) gives
\[
                    3^q\mid 2^{|U|}B_w-2^n B_U .                  \tag{5}
\]
In general call two words with the same count satisfying (5)
shadows. Removing from each an initial segment with the same
number of ones again gives shadows. This follows by reducing to
the modulus for the remaining count and canceling powers of two.

For \(0\le i\le q\), let \(s_i\) be the length in U through
its i-th one, with \(s_0=0\). Take the shadows after these cuts.
Their length difference is bounded by the maximal saving \(D_i\)
from (2), giving
\[
      s_i\le t_i+D_i+h-r,\qquad r\le h+D_0,\qquad
      C_U=\sum_{i=1}^q 2^{s_i-1}3^{-i}\le 2^{h-r}K.                \tag{6}
\]
In particular \(2^{h-r}K\ge1\) by the first term of (2).

At fixed r and h, (5) specifies the fractional part of \(C_U\).
Indeed the numerators for two choices of U agree modulo \(3^q\)
after canceling \(2^n\). The whole correction determines U by
the numerator decoding in Shortest walks. Thus there are at most
\(2K\,2^{h-r}\) possibilities. There are \(\binom{r-1}{j-1}\)
choices for A. For each pair A,U the constraint (1) is either
empty or a **single** class of z modulo \(3^j\), by dividing by
\(3^q\) and inverting the power of two.

Sum over r. With \(m=h+D_0\), for \(m\ge j\) use
\[
      \sum_{r=j}^m\binom{r-1}{j-1}2^{-r}
                     =2^{-m}\sum_{k=j}^{m}\binom mk ,
\]
by exposing the j-th one in m fair bits. For the union over
\(h\le L\), simply extend the r-sum to \(L+D_0\) and sum
the factors \(2^h\) geometrically. This proves (4) at fixed n.
As n grows the sets are nested by appending a common tail.
They are unions in one fixed finite residue space, so the same
bound holds for their entire union. ∎

## 4. Optimality on a set of positive measure

Set \(f(a)=aH_2(1/a)\) for \(1\le a\le2\), and let
\(a_*\in(\gamma,2)\) solve \(f(a_*)=\gamma\). For fixed
\(1<a<a_*\) the number in (4) at \(L=\lfloor aj\rfloor\)
is \(O_W(2^{jf(a)})\), by the binomial entropy bound and
bounded change from the fixed \(D_0\). Each class has Haar mass
\(3^{-j}\). Thus for Haar-almost every z, comparisons with
\(h\le aj\) occur for only finitely many positive j. In
particular **only finitely many displacements have gain at
least one**. For positive j use \(a=\gamma\) and \(h\ge j-D_0\)
from (6). For nonpositive j use (2) and the bound of §2.

This statement is simultaneous at every prefix. In the independent
product law of §2 there is therefore almost surely a greatest gain,
attained by replacing some prefix w by some v. Replace the initial
trit input by
\[
                   z'=F_v^{-1}F_w(z).
\]
This lies in \(\mathbb Z_3\) by (1). Leave the binary tail after
the replacement unchanged. The resulting pair is optimal. A better
rival to a later prefix would beat the original greatest gain,
since the gains multiply. A better rival to an earlier prefix
can first be extended to the end of the replacement.

Each specified replacement preserves null sets in both directions
on its domain. The binary map changes a prescribed prefix to
another, retaining product law on the tail. The trit map is affine
with nonzero rational slope on a residue class or on the whole
domain, and scales Haar measure by a nonzero constant there.
There are only countably many choices of the two finite words.
If the optimal set had measure zero, so would all its preimages,
contradicting the almost sure replacement. This proves the
positive probability assertion.

In particular, in the product metric
\(\max(2^{-\text{common prefix length}},|z-z'|_3)\) the optimal
set has dimension \(1+H_2(1/\gamma)\). The upper bound follows by
counting possible n-bit words with at least \(n/\gamma\) ones
and using trit depth \(\lceil n/\gamma\rceil\). For the lower
bound use the almost sure cylinder mass exponent
\(H_2(u)+1\) on the positive-measure set, followed by
\(u\downarrow1/\gamma\). As in Shortest walks one may first
restrict to a positive-measure subset on which the requisite
mass bound holds uniformly for all sufficiently small cylinders.

## 5. Exact dimension of exceptionally fast competitors

For \(1<a\le\gamma\), define
\[
                  E_a=\limsup_{j\to\infty} E(j,\lfloor aj\rfloor).
\]
For every W with \(K(W)<\infty\),
\[
                  \boxed{\dim_H E_a=f(a)/\gamma.}                  \tag{7}
\]
The upper bound follows directly by summing the d-costs in (4)
for \(d>f(a)/\gamma\). We give a lower bound using only the empty
prefix, independently of W.

Fix \(1<b<a\). Choose independent geometric gaps \(g_i\ge1\)
with parameter \(1/b\), put \(S_i=g_1+\cdots+g_i\), and form
\[
             Z=\sum_{i\ge1}3^{i-1}2^{-S_i}\quad\text{in }\mathbb Z_3.
\]
The class of Z modulo \(3^j\) is the terminal class of the word
consisting of a one followed by \(g_j-1\) zeros, then a one
followed by \(g_{j-1}-1\) zeros, and so on through \(g_1\).
Indeed divide its B numerator by \(2^{S_j}\). As \(S_j/j\to b\),
almost surely the empty prefix admits this comparison within
\(\lfloor aj\rfloor\) eventually.

For this reversed word U the real correction satisfies
\[
 C_U=\sum_{i=1}^j 2^{S_j-S_i}3^{-(j-i+1)}
                      \le 2^{o(j)} .
\]
The strong law gives \(\max_{i\le j}|S_i-bi|=o(j)\) and
\(b<\gamma\). Each specified initial j-tuple of gaps has probability
\(b^{-j}(1-1/b)^{S_j-j}\), of size \(2^{-jf(b)+o(j)}\)
on typical sequences. Restrict to a set of positive probability on
which, for all sufficiently large j, \(S_j\le aj\), \(C_U\le
2^{\epsilon j}\), and the tuple probability is at most
\(2^{-jf(b)+\epsilon j}\). At each given clock \(S_j\),
a given trit class modulo \(3^j\) determines \(B_U\bmod3^j\)
and therefore the fractional part of \(C_U\). There are at most
\(1+2^{\epsilon j}\) allowed integer parts. Decoding \(B_U\)
recovers the tuple. Summing over clocks gives cylinder mass at
most \(O(j)2^{-jf(b)+2\epsilon j}\) for the restricted measure.
The mass bound proves dimension at least
\((f(b)-2\epsilon)/\gamma\). Let \(\epsilon\downarrow0\)
and \(b\uparrow a\). This proves (7).

In particular at \(a=\gamma\) the dimension is exactly
\(H_2(1/\gamma)\). No positive integer escaping along its own
word can be one of these exceptional trit inputs for that word.
Indeed a gain at least one requires a positive competitor with
height at most \(H(x)\). There are only finitely many such
integers, and each has a fixed grade in this component.

## 6. Optional extension using the parallel work

The proposed p-adic Rényi dimension formula in
[PR 230, PADIC (1)](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/noether/PADIC.md)
extends (7) through \(a=a_*\). Apply the geometric-gap instance
checked in writing in [Spectrum §2](../orbit/SPECTRUM.md) with
parameter \(1/b\), \(1<b<a\le a_*\). For \(q>1\) tending to one,
the resulting Rényi exponents approach \(f(b)/\gamma\). For
any smaller d, take q sufficiently close to one. The probability
that the mass of the depth-j class of Z exceeds \(3^{-dj}\) is
at most \(3^{dj(q-1)}\) times the sum of q-th powers of class
masses, exponentially small. Borel–Cantelli and restriction as
in §5 give the required lower bound.

If one also uses the proposed
[PR 231, UNIVERSAL (2)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md),
then for every fixed W with finite K and Haar-almost every z,
the **minimum h over all prefixes** at each extra count j obeys
\[
                    \lim_{j\to\infty} \frac{\min h}{j}=a_* .
\]
Indeed (4) gives the lower bound by Borel–Cantelli for every
rational \(a<a_*\) in \((1,a_*)\). For the upper bound fix just
one prefix ending at the first one. Its terminal is a ternary unit,
so the uniform theorem supplies an inverse path of \(j+1\)
odd moves costing at most \((a_*+o(1))(j+1)\) steps.

## Verification boundary

[AllClocks.lean](AllClocks.lean) checks the positive landing
equivalence, stability under extension, uniqueness of the trit
class, removal of the first j ones, the cut inequality of (6)
and uniqueness per integer bucket. It imports
[Orbit12Clocks](../orbit/Orbit12Clocks.lean). The counting,
infinite sums, Hausdorff dimension and all probabilistic
conclusions are written mathematics. Only §6 uses results from
the two parallel branches. Excluding an optimal pair on the
ordinary diagonal, and excluding nontrivial cycles, remain open.
