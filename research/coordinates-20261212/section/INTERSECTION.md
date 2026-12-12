# Intersections of two parity laws with unequal drift

**Proposed written theorem.** We bound the size of a set
of starts on which **both** of two observations have specified
word laws. This gives an entropy formula for stationary affine
relations without an assumption of a fresh input. It differs
from [DIRECTIONS](DIRECTIONS.md), which uses a conditionally
independent input to obtain joint independence even in some
cases of equal drift. We use the recovery of a slope from two
experiments, as in [SLOPES §§1–2](SLOPES.md) and the source
cited there. Only a bound on the information about that slope
in a finite word is needed from those notes.

Use the two maps on $\mathbb Z_2$
$$
 Tz=(3^e z+e)/2,\qquad Rz=(z-e)/2,\qquad e=z\bmod2.
$$
Both parity codings are bijections between residues modulo
$2^n$ and n-bit words. R reads the ordinary low binary digits.
Write $a_T(e)=e,\ a_R(e)=0$. Use base-two logarithms for entropy.

In particular the theorem below proposes an affirmative answer
to the positive-entropy question in
[rStation 301 v1, §9, remark (c)](https://rstation.ai/problems/collatz/papers/301/v1).
That paper treats independent and Markov digit sources, among
other settings. No priority or external review is asserted.

## 1. Statements

Take two stationary ergodic laws $\mu,\nu$ of binary tapes,
of entropy rates $h_\mu,h_\nu$. Observe the first tape under
$S=T$ or R from x, and the second under $V=T$ or R from
$P(x)$, where P is a fixed nonconstant integral polynomial.
Assume different mean exponents
$$
          \int a_S(e_0)\,d\mu\ne\int a_V(e_0)\,d\nu .            \tag{1}
$$
Let E be the set in $\mathbb Z_2$ where both individual
empirical word laws converge to those prescribed, meaning
frequencies at all fixed lengths. In the 2-adic metric,
$$
          \boxed{\quad \dim_H E\ \le\
                     (h_\mu+h_\nu-1)_+ .\quad}                   \tag{2}
$$
The same bound holds for packing dimension. We give a
finite-word upper bound on every fixed noncritical derivative
class. In particular:

* **Normality for any positive-entropy digit source.** For
  every stationary ergodic law of ordinary binary digits
  with positive entropy, almost surely the shortcut parity
  sequence from $P(x)$ is normal. Moreover all its finite
  words are empirically independent of the simultaneous
  input digit words. No finite-memory or conditional
  replacement assumption on the digit process is needed.
  The case $P(x)=x$ is the question above.
* With two shortcut observations of unequal odd frequencies,
  the bound applies even with $P(x)=b x+c$ for any nonzero
  integer b.
* With one shortcut observation of positive odd frequency
  and one binary-digit observation it applies even to **the
  same x**. If the two entropies sum to at most one, their
  simultaneous generic set has dimension zero. With a fixed
  low-entropy binary law this can give a much smaller bound
  than counting parity words alone.
* Under **any** stationary ergodic shortcut parity law of
  positive entropy, a sampled x has the following property
  almost surely. The ordinary binary digits of $P(x)$ are
  generic for the fair law, jointly independent in empirical
  frequencies of the original parity tape. This conclusion
  holds for countably many choices of P individually. Here
  the independence is in limiting block frequencies.

For a subshift version take closed shift-invariant tape sets
$\mathcal M,\mathcal N$ such that all their ergodic laws give
unequal mean exponents across the two sets. For example they
may be a shortcut subshift with bounded runs of even steps
and any binary subshift. For starts whose two tapes remain
in these sets the right side of (2) applies with the two
topological entropies. On fixed noncritical derivative classes
it bounds even the upper box dimension.

## 2. The stationary identity

Take a two-sided stationary ergodic system with
$$
 X_{t+1}=S X_t,\qquad Y_{t+1}=V Y_t,\qquad
 Y_t=A_t X_t+B_t,\qquad A_t\in\mathbb Z_2^\times ,
$$
$$
 W_t=(X_t\bmod2,Y_t\bmod2)=(e_t,f_t),\qquad
       A_{t+1}=3^{a_V(f_t)-a_S(e_t)} A_t.
$$
The intercept $B_t$ is integral at two. Put
$$
 \mathcal F_t=\sigma(A_t,B_t,W_{<t}),\quad
 h=h(W),\quad r=H(W_0\mid\mathcal F_0).
$$
Given $A_t,B_t$ either current parity determines the other.
In particular $r=H(e_0\mid\mathcal F_0)$. We have the exact
formula under (1), using the marginal laws of W:
$$
                   \boxed{\quad r=(h-1)_+ .\quad}                \tag{3}
$$

**Absolute continuity of the slope.** Let J denote the exponent
increment in the update of A. Write $\sigma_+,\sigma_-$ for
the subprobabilities of $A_0$ on $J=1,-1$, respectively.
With $Lz=3z$, stationarity gives invariance of the signed
measure
$$
                        \sigma_+-(L^{-1})_*\sigma_-
$$
under L. Its mass is nonzero by (1). Its reductions on
each finite unit group are constant on orbits, by invariance.
Their orbit sizes modulo $2^b$ are $2^{b-2}$ for $b\ge3$,
as in SLOPES §3. Hence this nonzero signed measure is
absolutely continuous for Haar. If the law of $A_0$ had
any singular part, a Haar-null support of that part saturated
under all integer powers of L would have positive probability.
Membership in it is invariant under the dynamics. Ergodicity
would force the whole law onto it, contradicting the nonzero
absolutely continuous measure above. Therefore
$H(A_0\bmod2^n)=n-o(n)$. The last assertion follows by
restricting to density bounded by a fixed large constant,
then letting the retained mass tend to one.

**Entropy at successive cuts.** Write
$W^n=W_{[0,n)}, A^n=A_0\bmod2^n,\ B^n=B_0\bmod2^n$.
We have $\mathcal F_{t+1}=\mathcal F_t\vee\sigma(W_t)$:
forward updates are determined, and conversely the inverse
branches recover the coefficients. For instance, writing
$2Sx=3^{a_S(e)}x+b_S(e)$ and similarly for V,
$$
       2B_{t+1}=3^{a_V(f_t)} B_t+b_V(f_t)-A_{t+1} b_S(e_t).
$$
Thus $H(W^n\mid\mathcal F_0)=nr$. The same telescoping
together with the pointwise conditional probabilities gives
$$
 -n^{-1}\log_2\Pr(W^n\mid\mathcal F_0)\longrightarrow r
                               \quad\text{almost surely},          \tag{4}
$$
where the notation is the conditional mass of the realized
word. Indeed the chain rule writes its negative log as a sum
of translates of the integrable one-letter information, so
Birkhoff applies.

As in SLOPES (3), $I(A^n;W^n)=o(n)$: at fixed n a single
initial slope residue together with previous words determines
the residue at each n-block start, so $nh\le H(W^n\mid A^n)$.
Furthermore
$$
                 H(W^n\mid A^n,B^n)\le nr+o(n).                  \tag{5}
$$
To see this, in the chain rule each term at time t knows
the previous t letters and both current coefficients through
at least $n-t$ low bits. For fixed b and $b\le t\le n-b$
it is bounded by
$H(W_0\mid W_{[-b,0)},A_0\bmod2^b,B_0\bmod2^b)$.
Take n and then b to infinity, using convergence of
conditional entropies of a finite partition. Now
$nh\le H(B^n)+H(W^n\mid A^n,B^n)$ gives $h\le1+r$.

**Two observations with the same hidden data.** Suppose $r>0$.
Draw two conditionally independent futures $W,W'$ given
$\mathcal F_0$. Their initial states satisfy
$$
                    Y_0-Y'_0=A_0(X_0-X'_0).
$$
By (4) the conditional law of the future word is almost surely
nonatomic. The input state determines the entire pair of tapes
given the coefficients, so $j=v_2(X_0-X'_0)$ is almost surely
finite. Given $W^n,(W')^n$ the slope is determined modulo
$2^{n-j}$ if $j<n$, since both codings read the residues.
Thus $H(A^n\mid W^n,(W')^n)\le\mathbb E\min(j,n)=o(n)$,
by dominated convergence after division by n. The chain rule
now gives
$$
 \begin{aligned}
 H((W')^n)
   &\ge H((W')^n\mid W^n)\\
   &= H(A^n\mid W^n)+H((W')^n\mid W^n,A^n)
                     -H(A^n\mid W^n,(W')^n)\\
   &\ge n-o(n)+nr-o(n).
 \end{aligned}
$$
The conditional independence gives the $nr$ term by revealing
all the hidden data. This proves $h\ge1+r$ when $r>0$,
and completes (3), including the case $r=0$.

For a nonergodic system, r is the average of the component r's.
Indeed the invariant field of the observed path belongs to $\mathcal F_0$ up to
completion, by shifting finite observations arbitrarily
far back and using the invertible updates. Thus conditioning
on the ergodic component adds no information to this field.
The identity (3) applies separately on each component with
nonzero mean difference. We do not replace the average of
the positive parts by the positive part of an average.

## 3. Finite samples and dimension

Fix a finite derivative order $s=v_2(P'(x))\ge0$.
This is a clopen class. For any probability distributions
on inputs in this class, take their first n-bit entropies
$H_n=H(x\bmod2^n)$. Include the aligned states
$$
  X_t=S^t x,\quad Y_t=V^{t+s}P(x),\quad
  i_t=\sum_{j<t}a_S(S^j x\bmod2),\qquad
  j_t=\sum_{j<t+s}a_V(V^jP(x)\bmod2).
$$
At $t>s$ use $x_t=x\bmod2^t$ and coefficients
$$
 A_t=3^{j_t-i_t}2^{-s}P'(x_t),\qquad
 B_t=V^{t+s}P(x_t)-A_t S^t x_t .
$$
All the displayed counts and coefficients are known from
the t low bits. Indeed, for $x=x_t+2^t u$ we have
$$
 P(x)=P(x_t)+2^{t+s}
       \left(2^{-s}P'(x_t)u+2^{t-s}R_t(u)\right)
$$
with $R_t\in\mathbb Z[u]$ here denoting the Taylor remainder.
Apply each fixed prefix's affine map to get
$Y_t=A_t X_t+B_t$ modulo $2^{t-s}$. The slope update holds
at that precision as well.

Observe at a uniform date from $s+1$ to $n-1$ and pass to
a subsequential weak limit of all fixed windows on the compact
state space, filling unavailable past entries arbitrarily.
The limit is stationary and the exact identities in §2 hold.
For its r we have
$$
                      \limsup H_n/n\le r                         \tag{6}
$$
on that subsequence. To verify (6), expand $H_n$ into
conditional input parity entropies given the t-bit prefixes.
Except at a bounded number of initial dates these bits
determine the last b aligned pairs and current coefficients
modulo $2^b$. Conditioning only on these finitely many data
can only increase the entropy. Averaging and forgetting the
date can again only increase it. Pass to the limit for
these finite partitions and let b tend to infinity. The
result is $H(e_0\mid\mathcal F_0)=r$. The uniform bounded
shift s does not change individual limiting word laws.

In particular, for fixed s and any $\epsilon>0$, there exist
a test length b and tolerance $\delta>0$ so that for every
sufficiently large n the number of input residues modulo $2^n$
in the class with **both** marginal n-letter records passing
the tests is at most
$$
                       2^{n((h_\mu+h_\nu-1)_++\epsilon)}.         \tag{7}
$$
The tests require the frequency of each word through length
b to be within $\delta$ of its respective prescribed value.
If false use increasing b, vanishing tolerances and the
uniform law on an excessive number of passing residues,
lifting them arbitrarily. Each marginal of a stationary
limit is the prescribed ergodic law. Hence almost every
ergodic component has these same marginals, by extremality.
By (3) and subadditivity of joint entropy each component
has $r\le(h_\mu+h_\nu-1)_+$. This contradicts (6).

For the subshift version, take residues admitting lifts
whose two n-letter records are allowed. Any limit is
supported on the indicated subshifts in each coordinate,
by closedness and the absence of each forbidden word away
from the ends. The ergodic components inherit the support
condition. The entropy of each marginal is bounded by the
growth rate of the number of allowed words, by bounding
the finite block entropies directly. Now repeat the argument.

For the dimension statements, the bound at each n counts
balls of radius $2^{-n}$. A set passing the tests at all
$n\ge n_0$ has upper box dimension at most the exponent
in (7). Take a countable union over $n_0$ and s, adding
the finite set of roots of $P'$, and let $\epsilon$
decrease to zero. This gives the packing bound and (2).
For the subshift there is no need for a union over $n_0$
on a fixed derivative class.

## 4. Normality in both directions

Use either $(S,V)=(R,T)$ or $(S,V)=(T,R)$. Let x have its S parity tape sampled
from the ergodic law $\mu$ of entropy $h_\mu>0$. Its odd
frequency p is strictly positive. Consider first the aligned
observations in §3, at a fixed derivative order s. For any
fixed positive discrepancy from the joint product law on a
particular finite block, and either specified sign, the
number of residues having this discrepancy and passing
sufficiently accurate **input-only** genericity tests is
at most $2^{(h_\mu-\epsilon)n}$ for some $\epsilon>0$ at
all sufficiently large n. One can clip the last s dates
from such tests. They use only the n low bits.

Indeed otherwise a stationary limit as in §3 would have
$r\ge h_\mu$ with input marginal $\mu$, and would still
have that signed discrepancy. On every ergodic component
the input law is $\mu$ and
$$
   r=H(e_0\mid\mathcal F_0)=H(f_0\mid\mathcal F_0)
                   \le \min(h_\mu,h(f)).
$$
Indeed either current bit determines the other given the
coefficients, and the conditioning includes both past tapes.
In particular r cannot exceed $h_\mu$ on any component,
so equality holds on almost all of them. Both tapes therefore
have strictly positive entropy on each of these components.
The T tape must have positive odd frequency, whereas the
exponent in the R update is identically zero. Thus (1) holds,
including when the output marginal was initially unspecified.
Since $r>0$, (3) gives
$h=h_\mu+1$ on each such component. This forces the product
law. In detail the conditional entropy of the second block
given the first at length l is subadditive in l, bounded by
l and has rate one, so equals l at every length. This
contradicts the discrepancy.

By the ergodic theorem the input tests eventually pass
almost surely. By the Shannon–McMillan–Breiman theorem,
almost surely the realized n-bit residue has mass at most
$2^{-(h_\mu-\epsilon/2)n}$ for all large n. The probabilities
of bad residues satisfying this mass test and the input
tests are summable by the last count. Thus almost surely
the aligned empirical laws converge to the product law,
using a countable list of tests, signs, tolerances and s.
The derivative roots have zero probability by positive
entropy and the same mass bound. The product law is
unchanged by shifting the output relative to the input
through a fixed number of dates. This proves both sampling assertions of §1.

## 5. What happens on the actual integer line

For any fixed integer x its ordinary digit tape has an
eventually constant tail, even if its shortcut tape were
generic for a positive-entropy law. In (3) with $S=T,V=R$
and $P(x)=x$, the second tape on a stationary limit of
such a positive x is all zeros. Accordingly $h\le1$ and
$r=0$ even if $h>0$. The intercept together with the slope
encodes the whole input state. This is precisely the case
in which the two conditional observations in §2 agree
almost surely. The dimension bound does not eliminate
these points. In particular the almost-sure normality result
cannot be applied to a fixed positive integer.

## 6. Finite verification and a counting version

[Intersection.lean](Intersection.lean) verifies slope recovery
and the resulting incidence inequality. Fix the first observed
pair. Let S be the possible differences $(d,z)$ modulo $2^n$
between the second pair and the first, and let $\mathcal A$
be a list of distinct slope residues. For each $A\in\mathcal A$
retain any subset $S_A\subset S$ satisfying
$$
                   z\equiv Ad\bmod 2^n,\qquad
                           2^{b+1}\nmid d
$$
with $0\le b\le n$. Then
$$
             |\mathcal A|\min_A |S_A|
                \le \sum_A |S_A| \le 2^b |S|
$$
for a nonempty list. Indeed each such point determines A
modulo $2^{n-b}$, so it suffices to supply at most b high
slope bits. Theorems recover, count and rate check these
steps, including the powers-of-two cancellation on the
actual differences. The entropy inequalities, construction
of stationary limits, almost-sure statement and dimension
bounds are written arguments.
