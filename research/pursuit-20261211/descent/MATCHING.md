# Collective height costs at rotated mismatches

**PROPOSED written result, conditional on the [Plücker support
argument](PLUCKER.md) and the qualitative p-adic Subspace Theorem.**
We use both the dyadic and the ternary faces of the maximal minors.
The local constraint applies regardless of the rank of a pair. The
collective constraint keeps the actual rank dependencies and permits
clusters of disagreements separated by a sublinear number of steps.

## Physical setup

Use the ordinary odd equations \(2^{a}x'=3x+1\). Consider a sequence
of primitive nontrivial integer cycles with odd periods \(p\to\infty\).
In each cycle compare the valuation word to a proper rotation. Assume
a bounded number of disagreements. Number them cyclically, stabilizing
their number on a subsequence. We use a full turn of the two
chronological tracks, or a **half** turn for an order-two rotation.
For the latter the two tracks exchange at the seam. Write \(X_i,Y_i\)
for the two actual odd states immediately after disagreement i.

From the previous cut to cut i let \(L_i\) be the odd count and
\(A_i,B_i\) the two total division counts. The valuations agree until
the last departure, where they differ. Put
\[
 m_i=\min(A_i,B_i),\qquad \delta_i=|A_i-B_i|,\qquad
 D_i=(X_{i-1}-Y_{i-1})/2^{m_i}.
\]
In the half-turn convention \(D_{i+s}=-D_i\) for s marked columns.
Writing \(C_i\) for the common positive carry,
\[
 \begin{split}
 2^{A_i}X_i&=3^{L_i}X_{i-1}+C_i,\\
 2^{B_i}Y_i&=3^{L_i}Y_{i-1}+C_i,\\
 3^{L_i}D_i&=2^{A_i-m_i}X_i-2^{B_i-m_i}Y_i,\\
 X_i-Y_i&=2^{m_{i+1}}D_{i+1}.                                      \tag{1}
 \end{split}
\]
Thus each \(D_i\) is a signed nonzero odd integer. The divisibility
by \(2^{m_i}\) follows by subtraction and oddness of three, and the
last unequal exponents give oddness after division. The formula for
\(C_i\) is in [Aligned blocks](../arithmetic/BLOCKS.md). It uses no
information about the final division count.

Put \(\gamma=\log_2 3\) and \(\beta=\gamma-1\). Use normalized limits
\[
 (\ell_i,\alpha_i,\beta_i,\mu_i,\eta_i)=
 \lim (L_i,A_i,B_i,m_i,\delta_i)/p,\qquad
 h(Z)=\lim p^{-1}\log_2|Z|.
\]
These exist on a further subsequence. Clocks are \(O(p)\) by the
lap product and all heights are \(O(p)\) bits by the cycle equation
and forward growth. Define the nonnegative numbers
\[
 d_i=h(C_i)-\gamma\ell_i,\qquad
 e_i=\lim p^{-1}\sum_{\text{internal steps of block i}}(a-1).
\]
In particular \(0\le d_i\le e_i\le\mu_i-\ell_i\), by the first carry
term and the common carry bound. The sum of \(e_i\) is at most
\(\beta\sum_i\ell_i\), since the complete normalized clock tends
to \(\gamma\). Indeed the cycle minimum tends to infinity, so the
mean of the logarithmic corrections tends to zero.

Use the stabilized field \(K\) of [Translated equations](../arithmetic/TRANSLATES.md),
including all the individual powers of two and three in (1).
The number of generators is fixed. The [support theorem](PLUCKER.md)
applies also to signed integer columns with a nontrivial 3-factor,
since a nonpositive upper bound for the normalized 3-adic log
suffices. The real and finite-place valuation estimates for fixed
Laurent polynomials are as in
[Lower rank, Fact 1](../arithmetic/LOWER_RANK.md).

## The two-state dichotomy

At a single disagreement orient the tracks so that \(A_i>B_i\)
and abbreviate \(X=X_i,Y=Y_i,L=L_i,m=m_{i+1},\delta=\delta_i\).
Put \(E=D_i\) and \(D=D_{i+1}\) with the corresponding signs. Then
\[
       X-Y=2^m D,\qquad 2^\delta X-Y=3^L E .
\]
If X and Y are independent over \(K\), in the basis X,Y the six
maximal minors of the four columns \((X,Y,D,E)\) have the following
primitive Laurent representatives up to signs.
\[
    2^m3^L,\quad 3^L,\quad 2^m,\quad 3^L,\quad
    2^{m+\delta},\quad 2^\delta-1.                                   \tag{2}
\]
They are obtained by multiplying the coordinate determinants by
\(2^m3^L\), a Laurent unit. The two separate support minima are zero.
Thus
\[
                  h(X)+h(Y)\ge \mu_{i+1}+\gamma\ell_i.               \tag{3}
\]

In rank one suppose \(\mu_{i+1}>0\) and \(\ell_i>0\). Both X and Y
are units at two and three. Their primitive singleton minors must
each attain both global support minima, by the valuation estimate
applied to ratios of columns. In particular neither E nor D has a
smaller corresponding minimum, since they are ordinary integers.
Use the two exact identities
\[
 \begin{split}
 (2^\delta-1)X&=3^L E-2^m D,\\
 (2^\delta-1)Y&=3^L E-2^{m+\delta} D.                               \tag{4}
 \end{split}
\]
They hold also for the singleton minors with the same signs. In the
lowest b part the terms with the positive binary clock disappear.
The surviving product on the left has the same minimum c as the
lowest b part of X or Y, since the lowest b part of \(2^\delta-1\)
is nonzero and has c zero. This remains true when \(\delta=o(p)\).
Consequently that part must have c at least \(c_*+\gamma\ell_i\).
Interchange the places and use the lowest c part of (4).
Its minimum b is at least \(b_*+\mu_{i+1}\) for X and at least
\(b_*+\mu_{i+1}+\eta_i\) for Y. The support bound gives
\[
 h(X)\ge\max(\gamma\ell_i,\mu_{i+1}),\qquad
 h(Y)\ge\max(\gamma\ell_i,\mu_{i+1}+\eta_i).                         \tag{5}
\]
In particular (3) holds in either rank when the two adjacent
normalized clocks are positive. There is no normalized positive
lower bound required for the mismatch size.

The [earlier native-chain result](https://github.com/GettysburgResearch/collatz/blob/505d3fe782922904e86477990cc5d41e9110edda/research/astra-infinite-descent-20261127/cycles/MISMATCH_CHAINS.md)
permits a compact payload with the mismatch size charged or a split
last payload with a repeated height. In (3) neither such extra cost
is needed. The stronger bound (5) uses both limiting clocks. The open-chain
argument below removes that requirement for (3).

## A simultaneous bound allowing arbitrary clusters

Use the whole cyclic array of \(D,X,Y,C\) as integer columns.
Its rank is the rank of the D's alone. Indeed, (4) expresses every
post-state in terms of the two adjacent D's, and (1) then gives
each carry. For each i let \(J(i)\) be the first cyclically subsequent
index j with \(\mu_j>0\). There is at least one such index since
\(\mu_j\ge\ell_j\) and the lengths sum to one or one half.

Let \(b_*\) be the global minimum b of the primitive maximal minors.
Call a set I of D-indices a **dyadic basis** if the D-columns indexed
by I form a basis and their minor has a term at \(b=b_*\).
Then for **every** dyadic basis there is an injection \(\phi\) into
the cyclic carry indices such that
\[
       i<\phi(i)\le J(i)\quad\text{in cyclic order},\qquad
       \gamma\sum_{i\in I}\ell_i\le\sum_{i\in I}d_{\phi(i)}.           \tag{6}
\]
Every index belongs to some dyadic basis. If all \(\mu_i>0\), the
assignment is forced to be \(\phi(i)=i+1\). In particular
\[
                 \gamma\max_i\ell_i\le \sum_i d_i\le\sum_i e_i.        \tag{7}
\]

**Existence and coverage of bases.** Relations (4) express X and Y
using D's with coefficients of nonnegative minimum b. Indeed
\(2^\delta-1\) has minimum b zero, as does its reciprocal in the
fraction field. The same holds for the carry expressions (1). Thus
expanding any maximal minor cannot give a smaller b than the least
one among the D-only minors. This proves existence. For coverage,
take a dyadic basis and expand a chosen D over this basis by Cramer's
rule. If replacing any slot by that D never preserves the minimum,
all its nonzero coefficients have strictly positive normalized
2-valuation. By the Laurent valuation estimate and the finite number
of slots, the actual D has positive 2-valuation eventually. Its
oddness rules this out.

**Expansion of the selected slots.** A coefficient of strictly positive
minimum b cannot contribute to a determinant term at \(b=b_*\) when all
other coefficients have nonnegative minimum b. In (1), substituting
\(X_i-Y_i=2^{m_{i+1}}D_{i+1}\) into the third equation gives
\[
        3^{L_i}D_i= \pm(2^{\delta_i}-1)Z_i+2^{m_{i+1}}D_{i+1},        \tag{8}
\]
where \(Z_i\) is the post-state on the track with larger final
exponent. Expand (8) forwards until the term containing
\(2^{m_{J(i)}}\) can be discarded at the minimum b. Intermediate
odd lengths \(L_k\) for \(i<k<J(i)\) are \(o(p)\). Each retained
coefficient of a post-state has b zero and c exactly
\(-\gamma\ell_i\) on its contributing monomials.

Next express each such post-state by the corresponding track
equation
\[
   X_{k-1}=3^{-L_k}(2^{A_k}X_k-C_k)
\]
or the equation for Y. Continue only to \(J(i)\), whose binary clock
kills its endpoint at the minimum b. Each surviving occurrence is
a carry \(C_k\), with \(i<k\le J(i)\). Its coefficient at b zero has
c exactly \(-\gamma(\ell_i+\ell_k)\). A cancellation may delete
an occurrence. It cannot create one with a different c.

Expand the dyadic basis determinant by multilinearity in all its
slots. Some individual term must contribute to its nonzero
minimum-b part. A repeated carry column makes the alternating
determinant vanish, forcing the injection. Since every exponent in
the original minor has c at least \(c_*\), some contributing term
at b minimum has c at least \(c_*\). The corresponding exponent in
its carry minor therefore has
\[
               c\ge c_*+\gamma\sum_{i\in I}(\ell_i+\ell_{\phi(i)}).
\]
The support bound applied to that carry minor proves (6).

## Any consecutive open chain

Unwrap consecutive indices \(a,\ldots,b\) of bounded length. Use
\(D_a,\ldots,D_{b+1}\), the post-states at \(a,\ldots,b\), and only
the intervening carries \(C_{a+1},\ldots,C_b\). Form the dyadic bases
for this family anew. For every such basis I,
\[
       \gamma\sum_{i\in I\cap[a,b]}\ell_i+\mu_{b+1}
          \le h(X_b)+h(Y_b)+\sum_{k=a+1}^b d_k.                       \tag{10}
\]
Every individual D-index still belongs to a basis. This includes the
singleton chain, proving (3) with no positivity assumption on the
normalized clocks.

Indeed, the proof of (6) works up to the right boundary. For a slot
\(i\le b\), besides the usual carry terms, an expansion that reaches
the end may use the smaller-height one of \(X_b,Y_b\) and the final
\(D_{b+1}\). Express the other post-state using the last equation
of (1). A term reaching a terminal column with b zero has c exactly
\(-\gamma\ell_i\), since every later intervening odd length on such a
term has zero limit. If the basis itself contains the terminal D-slot
use that column unchanged. Each of the two terminal columns can be
used at most once in a nonzero determinant term. Their total cost is
at most
\[
 \min(h(X_b),h(Y_b))+h(D_{b+1})
             \le h(X_b)+h(Y_b)-\mu_{b+1}
\]
by the true difference in (1). This proves (10). In particular the
only charges for the interior cuts in (10) are internal carry dips.
The independent slots on the left cannot simply be replaced by the
full chain.

## A restriction on dependence

Assume every \(\mu_i>0\). There can be no probability distribution on
the dyadic bases giving the same inclusion probability to all indices.
Indeed that common probability would be positive, since the rank is
positive. Taking expectations in (6) with \(\phi(i)=i+1\) gives
\(\gamma\sum_i\ell_i\le\sum_i d_i\), impossible since
\(\sum_i d_i\le\beta\sum_i\ell_i\). More generally any distribution
with minimum and maximum inclusion probabilities \(p_-,p_+\) requires
\(\gamma p_-\le\beta p_+\). Thus one cannot repair the failure just
by making all the paired differences proportional in the dyadic
face. Rank one gives access to each singleton as a basis and hence
admits the forbidden uniform distribution.

## A second constraint from the ternary face

Suppose here that all \(\ell_i>0\). Choose any D-basis I with minimum
c globally attained. Existence follows as for b because (4) has
coefficients of nonnegative minimum c. In the lowest c part of
(1) and (4), the terms multiplied by \(3^{L_i}\) disappear.
In particular the D-slot \(i+1\) is proportional there to the
carry slot i, with multiplier, up to sign,
\[
             (2^{\delta_i}-1)2^{-m_{i+1}-\max(A_i,B_i)} .
\]
Every index belongs to such a ternary basis. Indeed that multiplier
has minimum c zero and the carries are actual ternary units, hence
none can be excluded from all minimum-c bases by the same Cramer
argument. Replacing the corresponding carry slots by D-slots
preserves the minimum because the multipliers are nonzero there.
Taking the minimum b of the resulting product of lowest c parts
and using the support bound gives
\[
 \sum_{i+1\in I}(\mu_{i+1}+\max(\alpha_i,\beta_i))
                   \le \sum_{i+1\in I}h(C_i).
\]
In particular
\[
             \sum_{i+1\in I}(\mu_{i+1}+\eta_i)
                         \le \beta\sum_{i+1\in I}\ell_i .             \tag{9}
\]
Here we used \(h(C_i)\le\gamma\ell_i+\mu_i-\ell_i\).
The dyadic and ternary bases need not agree.

**OPEN.** These are collective costs for independent directions.
The argument does not freely sum them over all marks. In particular,
a low-rank subfamily can require choosing between several long
intervals. A global exclusion needs to control those dependencies,
or derive a different constraint on the actual chronological cuts.
