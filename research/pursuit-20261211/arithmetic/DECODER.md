# Recovering the integer part from a finite quotient cell

**Proposed written theorem.** Let \(X=(R,Z)\) be the joint
stationary law of the fair branches \(F_e(x)=(3^ex+e)/2\) on
\(\mathbb R\times\mathbb Z_3\), and \(J=\lfloor R\rfloor\).
For every \(n\ge1\) there is a deterministic decoder \(d_n\)
taking values in \(\{0,\ldots,n^5\}\) such that
\[
 \Pr\left\{d_n\!\left(\lfloor2^n\{R\}\rfloor,
                   (Z-J)\bmod3^n\right)\ne J\right\}
              \ll \frac{(\log(n+2))^2}{n+1}.                      \tag{1}
\]
Braces denote the fractional part. The available observation
is unchanged by any common integer translation of R and Z.
In particular (1) controls **all possible competing integers at
once**. It also gives recovery from the exact quotient almost
surely along dyadic n by summability.

This is a finite-resolution counterpart of the almost sure
separation in [the observation note](../pointwise/Pointwise63Join.md).
It uses the counted collision argument of
[Weaver, Paper 19](https://rstation.ai/problems/collatz/papers/19),
a translation estimate from the earlier repository work and the
[real density bounds](DENSITY.md). The proof has two ingredients.

## 1. Reading the outer letters at finite resolution

Write
\[
         P_m(X)=(\lfloor 2^m R\rfloor,\ Z\bmod 3^m).
\]
Unlike the observation in (1), this includes the integer part.
Generate X by applying m fair independent branches to an independent
stationary seed \(Y=(R',Z')\). Number the bits from outer to inner,
so the first L specify the last L maps applied. For that block
\(W_L\) we claim
\[
          H(W_L\mid P_{2m}(X))\ll L\log(m+1)/m
                    \qquad (1\le L\le m/2).                     \tag{2}
\]
H denotes Shannon entropy in natural units.

Indeed for the whole word of weight q the real and ternary
images both have formula \((3^qY+B)/2^m\).
The second coordinate of \(P_m\) fixes \(B\bmod3^q\). Given also
\(J'=\lfloor R'\rfloor\), the real cell gives the inequalities
\[
     B+3^q J'\le \lfloor2^mR\rfloor < B+3^q(J'+1).
\]
These determine B uniquely, and B and q determine the word.
See [Decoder.word](Decoder.lean) and [Octave.inject](Octave.lean).
Consequently
\[
         H(W_m\mid P_m(X))\le\log(m+1)+H(J')\ll\log(m+1).         \tag{3}
\]
The integer part has finite entropy by its finite half moment,
or by \(f(x)\ll(1+x)^{-2}\).

Divide the outer m bits into successive L-blocks and a possible
remainder. Consider a whole block after a prefix of length s.
Write V for the inner endpoint before applying that prefix. It has
stationary law and is independent of the prefix. Given the prefix
and \(P_{2m}(V)\), the coarser \(P_m(X)\) is determined up to
a conditional entropy of \(O((3/4)^m)\). In the ternary coordinate
the map preserves congruence. In the real coordinate a cell maps
to an interval of width at most
\((3/2)^s2^{-2m}\le(3/2)^m2^{-2m}\). There are at most two
coarse cells, and in the ambiguous case R lies within this width
of \(2^{-m}\mathbb Z\). The probability of that deterministic
boundary strip is \(O((3/4)^m)\), by summing the bound on f
on unit intervals. This calculation uses the unconditional law
of the final X.

By conditioning further on \(P_{2m}(V)\), the entropy contributed
by the current block in (3), conditioned on the prefix and
\(P_m(X)\), is at least
\(H(W_L\mid P_{2m}(X))-O((3/4)^m)\).
Indeed the block and V together have the original law of an outer
block and its stationary output, independently of the prefix.
The entropy loss on revealing \(P_m(X)\) as well is bounded by
the ambiguity just estimated. Summing over the whole blocks gives
(2). The same estimate holds with \(P_N\) for any large N and
\(L\le\lfloor N/2\rfloor/2\), by taking \(m=\lfloor N/2\rfloor\).
A most probable word therefore has error \(O(L\log(N+1)/N)\),
since \(1-\max_i p_i\le-\log\max_i p_i\le H(p)\).

## 2. Two lifts in the same quotient cell

We use the following precise input from
[Coalescence at growing additive gaps](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md),
§1, together with its [remaining-time estimate](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/THREE_RAY_UPPER.md).
For a fixed integer b and a uniform binary class a modulo \(2^L\),
the L-step words of \(a,a+b\) have equal odd counts and equal
endpoints except on a fraction
\[
                 O\!\left(\sqrt{(1+\log(2+|b|))/L}\right).        \tag{4}
\]
The cited proof estimates the time to the state with **both**
relative slope exponent and offset zero, so supplies this counted
version of its introductory statement. Representatives may be
chosen large enough to be positive on both arms. A shift by
\(2^L\) preserves both words and translates the two outputs equally
when counts match.

Draw X and \(\widetilde X\) independently conditional on their
common observation in (1), with their original unconditional laws.
Write \(b=\widetilde J-J\). On \(0<|b|\le n^5\), take
\(L=\lceil C\log(n+2)\rceil\), with C large enough that the
exceptional fraction in (4) is at most half. Draw the binary
class independently. Apply the corresponding pair of affine words
to X and \(\widetilde X\), respectively. Each word **marginally**
is fair and independent of both endpoints, because both binary
class maps are permutations conditional on the sampled pair.
Use the same construction off the indicated range without requiring
the half bound. Each experiment now has exactly the stationary
law required by (2).

In the successful case the words w and v are distinct and satisfy
\(F_w(x)=F_v(x+b)\) identically. Indeed their slopes are equal
and they agree at the test pair. Distinctness follows from nonzero
slope and \(b\ne0\). [Lean](Decoder.lean) checks this algebra for
positive b, and one exchanges the two arms for negative b.
The two seeds, after the common translation is removed, differ
by less than \(2^{-n}\) in the real coordinate and agree modulo
\(3^n\) in the ternary coordinate. Consequently the new endpoints
lie in the same \(P_N\) cell for \(N=\lfloor n/2\rfloor\), except
possibly when the first real output is within \((3/2)^L2^{-n}\)
of a cell boundary. The unconditional probability of that strip is
\(O(2^{N-n}(3/2)^L)\), exponentially small for large n.

A single decoder of the outer word from \(P_N\) cannot be right on
both arms in this event. Using (2) twice,
\[
      \tfrac12\Pr(0<|b|\le n^5)\ll (\log(n+2))^2/(n+1).
\]
The probability either integer exceeds \(n^5\) is \(O(n^{-5})\)
by the density bound. Finally, given a cell, if the integer part
has law \((p_j)\), the two draws differ with probability
\(1-\sum_j p_j^2\ge1-\max_j p_j\). Thus a most probable integer
has at most the disagreement error on average. Replacing guesses
above \(n^5\) by zero costs at most the same tail probability.
This proves (1), absorbing the finitely many small n.

## Verification boundary

[Decoder.lean](Decoder.lean) proves the slice uniqueness and
the affine identity with its error propagation in cleared integer
coordinates. The entropy bounds, translation input and decoding
error are written arguments. In (1) the random sample is from
the stationary law. No such error is asserted on a prescribed
integer trace without a separate comparison.
