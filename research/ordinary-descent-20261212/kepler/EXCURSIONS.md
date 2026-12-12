# Exact fast-descent exponents at every fixed positive inverse root

**Proposed written results.** We use
[ERGODIC](../trit/ERGODIC.md) and the conditional entropy method of
[MAXIMUM §§1–2](../trit/MAXIMUM.md). The lower bound uses
[MULTIPLICITY](../trit/MULTIPLICITY.md). The new upper bound
comes from compressing whole intervals whose real expansion
returns to an earlier level. Positivity of the **ordinary**
source enters in controlling the cost of the single possible
initial interval. The proof also works for roots of subexponential
height.

Write
\[
 \begin{gathered}
  \lambda=\log_2 3,\qquad
  B(a)=a\log a-(a-1)\log(a-1),\\
  D(a)=a\log 2-\log3,\qquad f(a)=B(a)-\log3,\\
  G(a)=\begin{cases}D(a)&\lambda\le a\le2,\\
                     f(a)&2\le a<\infty .
       \end{cases}
 \end{gathered}
\]
Unsubscripted logarithms are natural. Given a unit y in
\(\mathbb Z_3\), use the gap maps
\(I_g(y)=(2^g y-1)/3\), \(g\ge1\). Count legal words of n
gaps of total clock at most \(a n+o(n)\), meaning any given
sequence of integer upper budgets with this asymptotic.
All divisions must be integral and all intermediate arrivals
must be units. The final arrival may be required to be a unit
as well.

**Theorem.** Let \(y_n\) be any sequence of positive integers
prime to three with \(\log y_n=o(n)\). For either convention
at the last arrival, the count \(N_n\) at root \(y_n\) satisfies
\[
 \begin{array}{ll}
    N_n=0\ \text{eventually}, & a<\lambda,\\[2mm]
    \log(1+N_n)\le nG(a)+o(n), & a\ge\lambda .
 \end{array}                                                    \tag{1}
\]
For every \(a\ge2\) the upper bound is **sharp**, even for
the exact clock rather than the upper budget, with the final
arrival a unit. In this range take any family of
\(\exp(n f(a)-o(n))\) words under the budget at a common root
as above. Under the uniform law on that family the empirical
frequency of every fixed finite gap pattern converges in
probability to its frequency under iid geometric gaps of
mean a, and the cost per gap tends to a. Every fixed positive
deviation in any of these tests has exponentially small probability.

Consequently a fixed positive integer root cannot realize the
linear maximum in MAXIMUM for **any** \(1<a<3\). In fact the
strict loss is uniform on every such compact subinterval for
roots of subexponential height. For \(2\le a<3\) we have
replaced the linear exponent by the strictly smaller \(f(a)\).
The range \(\lambda<a<2\) in (1) still leaves a gap to \(f(a)\)
where the latter is positive.

## 1. The clock of a return interval

For a path with gaps \(g_0,\ldots,g_{n-1}\), put
\[
     L_j=\sum_{i<j}g_i,\qquad
     S_j=L_j\log2-j\log3,\qquad
     x_0=y_n,\quad x_{i+1}=I_{g_i}(x_i).
\]
All arrivals are positive integers. Iterating the affine formula
gives
\[
      x_j=e^{S_j-S_i}x_i-\frac13
                     \sum_{t=i+1}^j e^{S_j-S_t}\qquad(i<j).      \tag{2}
\]
In particular \(S_j>-\log y_n\) for \(j>0\), which already
excludes \(a<\lambda\).

For \(1\le j\le n\) let \(i_j\) be the last \(i<j\) with
\(S_i\le S_j\), using \(i_j=0\) if none exists. Consider
the gap interval \([i_j,j)\) of length m. Then
\[
  \begin{split}
  & S_t>S_j\quad (i_j<t<j),\\
  & L_j-L_{i_j}\ge \lambda m-
                  \mathbf1_{\{i_j=0\}}\log_2 y_n .
  \end{split}                                                   \tag{3}
\]
The first property controls the sum in (2) by m before
multiplication by \(1/3\). Thus **given the starting state,
length and clock**, the endpoint has at most \(m+1\) possibilities
by integer spacing. At fixed length and clock every endpoint
determines the gap word. Indeed after multiplying (2) by
\(3^m\), the intercept numerator is a sum of m powers of two
with distinct exponents and prescribed odd coefficients in
order of increasing exponent. The valuation recovers the
smallest exponent, and one subtracts that term and repeats.
Hence recording a rank among \(m+1\) possibilities is enough
to reconstruct this whole interval once its starting point
and clock are known.

The intervals \([i_j,j)\) are disjoint or nested. If \(j<k\)
and \(i_k<j\), then \(S_j>S_k\); if \(i_k>0\) we have
\(S_{i_k}\le S_k<S_j\), so \(i_j\ge i_k\). For \(i_k=0\)
the same conclusion is automatic.

Fix an integer \(R\ge2\). Remove all intervals of this
type of length at least R, or equivalently their maximal
members, which are disjoint. Write J for the set of
remaining gap indices and \(m_{\rm rem}=n-|J|\) for the
number removed. By (3) the removed cost is at least
\[
                   \lambda m_{\rm rem}-\log_2 y_n.              \tag{4}
\]
The following coverage property will be useful. Suppose an
index \(i\) has some \(j\in[i+R,n]\) with
\[
                 S_j< S_t\qquad(i\le t<j).
\]
Then \(i_j\le i\) and the index i has been removed. Increments
of negative mean in any stationary limit will force such
strict minima arbitrarily far along the trajectory.

## 2. An entropy estimate on the retained indices only

First require a unit terminal. Use any family of words under
the given budget, with one common root. Sample a uniform word,
and let its log family size divided by n be \(s_n\).
Continue after the word by legal gaps at most six and pad
the negative dates by ones as in MAXIMUM. The trit \(Y_i\)
given by the infinite series at date i agrees with \(x_i\)
throughout the sampled path. Let \(W\) denote the sampled
n-gap prefix.

Use auxiliary data K specifying the endpoints of all maximal
removed intervals, their clocks and the ranks in §1. Uniformly
for large n at fixed R,
\[
                  H(K)/n\le O_a(\log(2R)/R)+o_n(1).             \tag{5}
\]
Indeed there are at most \(m=\lfloor n/R\rfloor\) intervals.
Ordered starts and ends are specified by two subsets of at most
m indices each. The clocks are nonnegative integers of sum
at most \((a+1)n\), so their list has at most
\(\binom{\lfloor(a+1)n\rfloor+m}{m}\) choices after the
interval count is fixed. The product of the rank bounds
\(\prod_i(1+m_i)\) for lengths \(m_i\) is at most
\((1+n/m)^m\) for \(m>0\), by padding with zero lengths and
the arithmetic-geometric mean inequality. The elementary
binomial estimate gives (5).

Let \(\mu_n\) be the law averaged over all n possible roots
of the shifted, extended word, choosing the date uniformly.
Let \(\nu_{n,R}\) instead average just the retained dates
using the **same denominator n**, so this is a subprobability
dominated by \(\mu_n\). Write \(u_{n,R}\) for its total
mass. With \(G_i\) the gap coordinates, set
\[
       \mathcal H_{k,d}(\nu)=\|\nu\|\,
          H_{\nu/\|\nu\|}(G_0\mid G_{-k},\ldots,G_{-1},[Y_0]_d)
\]
for fixed integers \(k,d\ge1\), using zero for the zero
measure. Then
\[
               s_n\le H(K)/n+\mathcal H_{k,d}(\nu_{n,R}).
                                                                    \tag{6}
\]
Indeed apply the entropy chain rule to \(H(W\mid K)\).
On a removed interval its left state is known from the
preceding gaps and its entire word is recovered using K.
It contributes zero conditional entropy. On other indices
the full prefix and the chosen date determine the past k
gaps and current trit, since the original root is fixed.
Under the joint law also conditioning on the date being
retained, drop K, the date and the rest of this prefix
information after keeping these k gaps and d trits.
Conditional entropy can only increase. Multiplication by
\(u_{n,R}\) gives (6) since \(H(W)=n s_n\).

## 3. Taking the limits in the required order

Pass to a sequence with \(s_n\to s\). As in MAXIMUM, bounded
first moments at every fixed coordinate of the averaged laws
give tightness, and we pass to
\[
            \mu_n\Rightarrow\mu,\qquad
            \nu_{n,R}\Rightarrow\nu_R\quad\text{for each fixed R}.
\]
Here \(\mu\) is stationary by telescoping, and \(\nu_R\le\mu\).
In particular the \(\nu_R\) are tight together. Fixed-window
conditional entropies in (6) pass to these limits. One can
truncate all unbounded discrete coordinates and use the
uniform entropy tail bound of MAXIMUM §1. If the mass tends
to zero the expression tends to zero as well, by the
one-coordinate estimate \(v B(C/v)\to0\) for mass v and
first moment at most C. The same reasoning applies on
passing to a subsequence \(R\to\infty\) with
\(\nu_R\Rightarrow\nu\). The limit \(\nu\le\mu\) is stationary,
since the retained intervals have at most \(2n/R+2\) boundaries
before passage to the limits. Equation (4) and lower
semicontinuity of the nonnegative gap function give
\[
       \int G_0\,d\nu+\lambda(1-\|\nu\|)\le a,\qquad
       s\le\mathcal H_{k,d}(\nu)\quad\text{for all }k,d.          \tag{7}
\]

Here is the reason to keep the full limit \(\mu\) through both
passages. In the two-sided gap space let A be the set where
the forward average gap exists and is **strictly less** than
\(\lambda\). For each fixed R, the cover after (4) shows that
\(\nu_R(A)=0\). In detail, take the union of all finite tests
that at some date \(j\ge R\) relative to the root we have
\[
                  S_j<\min_{0\le i<j}S_i .
\]
For each fixed date this is a clopen condition in the gaps.
Only the last j possible roots of an n-gap word can satisfy
it while retained, so it has \(\nu_R\)-measure zero in the
limit. The union contains A because on A the sums tend to
minus infinity. Finally \(\nu(A)=0\) as well, **even though
A need not be open or closed**. Indeed all \(\nu_R\) are
dominated by the single probability \(\mu\) and vanish on A,
so they are all dominated by the restriction of \(\mu\)
to its complement. The same domination holds in the weak
limit by testing bounded continuous nonnegative functions.
Thus almost every ergodic component of the retained law
has mean gap at least \(\lambda\).

## 4. Optimization

Send k,d to infinity in (7) using martingale convergence
and finite entropy at one coordinate. The ergodic component
is measurable from the strict past by negative-time averages,
so the right side disintegrates over components, just as in
MAXIMUM §2. Use the component measure of **total mass**
\(\|\nu\|\), and write \(h_\omega,b_\omega\) for entropy
rate and mean gap there. By ERGODIC,
\[
           s\le\int (h_\omega-\log3)_+\,d\omega
               \le\int G(b_\omega)\,d\omega
               \le G(a).                                       \tag{8}
\]
For the middle inequality, \(h_\omega\le B(b_\omega)\)
by comparison with geometric gaps. On \([\lambda,2]\),
\(D\ge0\) and \(D-f\ge0\) with equality of D and f only
at 2. Above 2, G equals f. The function G is concave and
strictly increasing since \(f'(2)=\log2\) and f is strictly
concave. The last inequality therefore uses (7), giving
the missing mass \(1-\|\nu\|\) mean \(\lambda\) and value
\(G(\lambda)=0\). This includes the case of zero retained
mass and proves (1).

For \(a\ge2\) and equality, the mean constraint must be tight.
For \(a>2\), Jensen equality forces every contributing
component to have mean a, with no missing mass. At 2 it first
forces all means to be at most 2, and then the same conclusion
by their average. Thus \(\|\nu\|=1\) and \(\nu=\mu\).
Equality in the gap entropy bound now forces iid geometric
gaps of mean a: the one-letter distribution must be geometric
and independent of the entire past. This identifies the
empirical limit for any extremizing family. A positive fixed
deviation in either direction in a pattern test, on a subset
of probability \(\exp(-o(n))\) along a subsequence, would
preserve equality by restricting to the subset and one sign.
This would contradict the identified limit. A lower cost
deviation contradicts strict increase of G, and an upper
deviation is excluded by the budget.

If the final unit requirement is dropped, delete the last
gap. At most \(O_a(n)\) words per prefix have been lost
in this projection, so the same upper bound applies.
For rigidity, a fixed deviation in the pattern counts can
again be projected this way, with a vanishing boundary error,
and a cost deficit still implies the corresponding upper
budget deficit for the projected family. The sharp lower
bounds at every \(a\ge2\) follow from MULTIPLICITY at
exact clock.

For the comparison with the largest possible inverse trees,
the line \((a-1)\log(3/2)\) is tangent to f at 3 and strictly
above f for \(2\le a<3\). On \([\lambda,2]\) it is strictly
above D by comparison at the two ends. Below \(\lambda\) use
the first line of (1). The same arguments along convergent
subsequences of clock ratios give uniformity on compact
ranges as claimed.

The mechanism does not exclude late slow arrivals. In
particular, an asymptotic mean just above \(\lambda\)
may still have a contribution from intervals of nearly zero
growth in (2). The bound (1) at that end only limits their
multiplicity.

## 5. Finite Lean scope

[Excursion.lean](Excursion.lean) checks the finite diameter,
rank bound and interval selection used in §1.
The dates in `return_cold` are the shortcut dates
\(\tau_j=L_n-L_j\) from the final arrival. With \(H=L_n\)
the integer score \(3^{Q_{\tau_j}}2^{H-\tau_j}\) equals
\(3^n e^{S_j}\), so the same strict return test applies.
The rank bound in `cold_count` is \(1+\lfloor m/3\rfloor\).
For arbitrary ordered scores, `maximal_disjoint`,
`maximal_cost` and `Returns.cover` give disjointness,
the cardinality cap and the late-minimum test.
The asymptotic and entropy arguments remain written proofs.
