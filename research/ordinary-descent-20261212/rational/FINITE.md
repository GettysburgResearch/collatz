# Relative entropy for the finite-mass case

**Proposed written result.** This is a version of the ternary
information identity [ERGODIC](../trit/ERGODIC.md) with
additional known data. Let a finite-valued stationary ergodic
clock process \((t_i)\) specify \(0\le r_i\le L\) and finite
nonempty integer digit lists \(D_i\) consisting of distinct
residues modulo \(M=2^L\). Assume \(D_i=\{0\}\) for \(r_i=0\).
Put \(Q_i=3^{r_i}\), and assume
\[
   0<\mathbb E\log Q_0<\mathbb E\log|D_0|.                       \tag{1}
\]
Given a finite string of clocks use independent, uniform
choices in the specified lists. In outermost-first order
let \(N_n(y)\) count words of n digits \(d_i\in D_i\) such
that the intercept of the composition of
\[
                       z\mapsto(d_i+Q_i z)/M
\]
equals y modulo \(\prod_{i<n}Q_i\). Almost surely,
\[
           \frac1n\log\max_y
             \frac{N_n(y)\prod_{i<n} Q_i}{\prod_{i<n}|D_i|}
                                       \longrightarrow0 .       \tag{2}
\]
The assertion holds for every sequence of finite clock strings
whose empirical finite-word frequencies converge to the given
ergodic process.

## 1. A relative information identity

In this paragraph allow an arbitrary stationary ergodic
joint law of the clocks and chosen digits. Condition on the
entire clock path \(\mathcal E\). Put
\[
 A_i=\mathcal E\vee\sigma(d_j:j<i),\qquad
 Y_i=(d_i+Q_iY_{i+1})/M
\]
where \(Y_i\) is the ternary series obtained by iterating the
formula. This converges since the mean grade is positive, as
we assume for the clock marginal. Then
\[
 H(d_0\mid A_0,Y_0)
           =\big(H(d_0\mid A_0)-\mathbb E\log Q_0\big)_+.        \tag{3}
\]
Here is a detailed reduction to [ERGODIC](../trit/ERGODIC.md).

First make one step per trit. Group each positive-grade
date with all immediately preceding zero dates, in their
original order, in the induced system of positive dates.
The new map is \((d+3^r z)/M^s\), s the number of grouped
dates. The zero dates have no choice. The new initial source
is just the positive date's source multiplied by
\(M^{1-s}\), a known unit. Replace this map by
\(z\mapsto(d+3z)/M^s\) followed in outermost-first order
by \(r-1\) maps \(z\mapsto3z\). Keep all positions, group
sizes and original clocks in the environment. The new
trit-indexed system is stationary ergodic under the tower
probability over the positive-date return system with height r.
Indeed the return system is ergodic by saturation of invariant
sets, and a tower-invariant set restricts to an invariant set
on its base. The normalized tower measure counts each trit once.
The two conditional entropies in (3) are now divided by
\(\mathbb E r_0\), since only the first trit of a group has
a choice. The new log denominators have finite mean by
the tower count of s, and the alphabet of digits is bounded.

Thus consider maps \((d_i+3z)/M_i\) per trit, with
\(M_i\) known powers of two, possibly one, and the digits
on a given date distinct modulo \(M_i\). Write h and c
for the two rates without and with the ternary source given.
For W the next n digits and \(Z=Y_0\bmod3^n\), the proof
of ERGODIC §1 gives
\[
 H(Z\mid A_0)=n(h-c)+o(n),\qquad H(Z\mid\mathcal E)=n(h-c)+o(n).
\]
Indeed the first n digits determine Z given the clocks, and
with a prefix given the remaining trits are related by a
known affine unit permutation. The gap between conditioning
on the entire digit past and just the environment costs
at most \(I(W;A_0\mid\mathcal E)=o(n)\), by the chain rule
and martingale convergence for the bounded digit alphabet.

Every field in ERGODIC §2 contains the full environment,
and the permutation there is multiplication by a product of
the \(M_i\), followed by translation. Thus that argument,
including the ergodic block-defect estimate, applies unchanged.
In §3 the new integer translation is
\[
    V=\left(\sum_{i<n}3^i d_i\prod_{i<j<n}M_j
                  - Z\prod_{i<n}M_i\right)/3^n,\qquad
             (Y_0-Z)/3^n=(Y_n+V)/\prod_{i<n}M_i.
\]
Use conditioning \((Z,\mathcal E)\). At fixed conditioning
V determines W by recovering the last digit modulo the
last denominator, cancelling and continuing. The size of V
is at most a constant times \(\prod M_i\). Reduction modulo
\(3^{Cn}\) for large fixed C loses \(o(n)\) entropy by the
ergodic theorem for the log denominators and bounded digit
alphabet. In the two information estimates of ERGODIC (6)
that compare the future with the past, all marginal entropies
and mutual information are now conditional on \(\mathcal E\).
Their errors are still \(o(n)\) by the same finite-alphabet
chain rule. ERGODIC §4 then applies with the clock data fixed
in each conditioning. In particular the total information
available for the first digits of translation blocks is at
least \(nc-o(n)\), and the entropy gains on all fixed-length
blocks sum to \(o(n)\). Strict concavity on the cyclic
prime-power group contradicts \(c>0,\ h-c<\log3\)
as there. This proves (3).

## 2. Maximum counts

For a sequence of the specified clock strings take uniform
words maximizing the count at a common trit residue, then
average over shifts to each of the n dates. Pad both ends
with any legal symbols so that the padded future has infinite
grade. Extract a weak limit on the finite-alphabet two-sided
shift, with the limiting exponential count rate s taken along
the same subsequence. This limit is stationary by telescoping
and has the prescribed ergodic clock marginal.

For a fixed m, condition the current digit on the m preceding
digits, the clocks from \(-m\) through m, and the part of
\(Y_0\) determined by the next m digits starting at the
current one, namely its residue modulo their product of Q's.
All this is finite-window data. For the shifted samples the
conditional entropy is at least the log count divided by n
up to \(O(m/n)\). Indeed condition further on the date
and the prefix preceding the current digit. At all dates
with m positions remaining the specified residue is known,
by dividing out the prefix from the fixed common source
residue. Use the chain rule, dropping the last m dates.
Passing to the limit and then increasing m gives
\(s\le H(d_0\mid A_0,Y_0)\). With probability one the
future grade diverges in the limit, as needed here.

On almost every ergodic component the clock marginal is the
same by ergodicity of that marginal. The component is
measurable from the past by backward averages of cylinders.
Apply (3) on each component, bounding its h by
\(\mathbb E\log|D_0|\), and use (1). This gives
\(s\le\mathbb E\log|D_0|-\mathbb E\log Q_0\).
The mean count gives the opposite inequality. This proves (2).

## 3. The lift sum

For a clock t define the mask
\[
      f_t(x)=\left|\frac{1}{\#D_t}\sum_{d\in D_t} e^{2\pi i d x}
                   \right|^2 .
\]
Here the symbol before the set denotes its
cardinality. Use the lift relation \(Q_i x_{i+1}=Mx_i\bmod1\).
With \(\mathbf t=(t_0,\ldots,t_{n-1})\) set
\[
   A(\mathbf t,x_0)=
         \sum_{\rm lifts}\prod_{i<n} f_{t_i}(x_{i+1}).
\]
For every fixed string this is maximal at zero. Indeed the
Fourier series for each mask has nonnegative coefficients,
and summing a character over the Q preimages of \(Mx\)
either kills it or gives Q times an integral character in x.
Iterate from the last step. At zero the lift strings are
parametrized by \(v\bmod P_n\), with
\(P_i=\prod_{j<i}Q_j\), via
\(x_{i+1}=v M^i/P_{i+1}\bmod1\). These values give distinct
strings by the last coordinate and there are exactly \(P_n\)
choices. Consequently by character orthogonality,
\(A(\mathbf t,0)\) equals \(P_n\) times the collision
probability modulo \(P_n\) of
\[
                   \sum_{i<n}d_i M^i\prod_{i<j<n} Q_j .
\]
This is the numerator in **reversed** clock order. By (2),
for iid p clocks satisfying (1),
\[
       0\le \mathbb E\log A(\mathbf t,0)=o(n).                 \tag{4}
\]
Use the maximum mass to bound the collision probability
and use the trivial bound \(n L\log3\) for domination.
