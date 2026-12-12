# Recovering the entire gap sequence from the trits in the low-entropy regime

**Proposed written results.** This applies
[ERGODIC](../trit/ERGODIC.md) to stationary inverse words and
then to maximizing intervals of an actual forward trajectory.
The main step removes the conditioning on the gap past.
It also makes comparison of two different stationary laws
possible. All logarithms are natural and all symbolic entropies
are Shannon entropies.

On the two-sided space of positive integer gaps write
\[
     Y_i=\sum_{k\ge1}3^{k-1}
                    2^{-(G_i+\cdots+G_{i+k-1})}\quad\in U,
                  \qquad U=\mathbb Z_3^\times .
\]
Thus \(Y_{i+1}=I_{G_i}(Y_i)=(2^{G_i}Y_i-1)/3\).
For a stationary gap law \(\eta\) of finite mean write
\(\mu_\eta\) for the law of \(Y_0\).

## 1. Recoverability

**Theorem.** Suppose every ergodic component of \(\eta\),
up to a null set of components, has entropy rate strictly
less than \(\log3\). Then
\[
                        H_\eta(G_0\mid Y_0)=0 .                   \tag{1}
\]
Thus the whole one-sided sequence \(G_0,G_1,\ldots\)
is recovered almost surely by applying a measurable gap
function to the current trit and then iterating the indicated
inverse map. Any two such laws with the same trit projection
are equal. Distinct ergodic laws in this range have mutually
singular trit projections.

For an ergodic law with \(h<\log3\), ERGODIC by itself gives
\(H(G_0\mid Y_0,\sigma(G_i:i<0))=0\). Conditioning on a past
can remove ambiguity even when the present state alone does not
determine an action. We prove (1) by replacing the process by
a Markov chain that retains the single-edge law. The new
process can have different ergodic components and a different
entropy rate.

First take the case with \(h\le h_0<\log3\) almost surely in
the decomposition. There exist sets \(S_n\) of at most
\(\exp(n h_1)\) cylinders modulo \(3^n\), for some
\(h_0<h_1<\log3\), whose unions have \(\mu_\eta\)-probability
tending to one. For example use the first n gap words with
\(\eta\)-probability at least \(\exp(-n h_1)\). Each word
specifies one trit cylinder. The claim follows by the
Shannon–McMillan–Breiman theorem (nonergodic version, finite
one-symbol entropy). Finite mean implies finite one-symbol
entropy by comparison with a geometric distribution.
A common choice over these sets for prescribed mean caps
is given in §2.

Choose a conditional law \(\pi_y\) of \(G_0\) given
\(Y_0=y\). Use the stationary Markov chain on U with
initial law \(\mu_\eta\) and transitions
\(y\mapsto I_g(y)\) for \(g\sim\pi_y\). This preserves
\(\mu_\eta\) by stationarity of the original process.
Use fresh choices at each step and extend to two-sided time.
The trit state of the new chain is again the series Y of
its labels, since the affine recursion gives that series
modulo \(3^n\) for every n. In particular we can take the
ergodic decomposition on the gap space alone.

For almost every ergodic component of the new process the
trit projection has entropy rate along cylinders strictly
below \(\log3\). To see this, choose a subsequence of the
sets \(S_n\) with summable complement probabilities, using
the same trit marginal. In almost every component their
probabilities tend to one along the subsequence. Splitting
the entropy by membership in these unions shows that the
liminf of normalized cylinder entropy is at most \(h_1\).
The gap mean is finite in almost every component. By
ERGODIC the entropy limit exists there and
\(H(G_0\mid Y_0,\sigma(G_i:i<0))=0\).

The ergodic component is measurable from the gap past modulo
null sets. Indeed negative-time averages of a countable
generating family of cylinders recover its cylinder probabilities.
Averaging the last conditional entropy thus gives zero under the
whole Markov law, by disintegrating over this past-measurable
component. But here the conditional law given trit and past is
exactly \(\pi_{Y_0}\). This proves (1). It applies to **any**
stationary law with the same sparse-cylinder concentration
and finite mean, irrespective of the entropy of the original
gap process.

To remove the uniformity of \(h_0\), first apply this proof
on the invariant subsets of components with
\(h\le\log3-1/k\), normalizing whenever they have positive
measure. They increase to full measure. A predictive
function on the k-th subset agrees with those from later
subsets almost surely there. The eventual value gives the
full-measure function in (1).

Apply this result to a half-and-half mixture of two laws
in the theorem. They use a common deterministic gap function
on their respective full-measure sets. Equal initial laws
then give equal future-gap laws, which fixes the stationary
two-sided laws. Distinct ergodic laws have different limiting
frequencies for some finite future gap word, and those
frequencies are recovered from the trit by the common map.
This proves mutual singularity.

**At the critical geometric law.** The same conclusion
\(H(G_0\mid Y_0)=0\) holds if the gaps are independent
geometric of mean \(a_*=1/\theta_*\), using
[INVERSE](../trit/INVERSE.md) for the notation.
Here \(H(G_0)=\log3\) exactly. By ERGODIC the trit projection
has full entropy rate. For the Markov replacement the gap
rate is at most the same one-gap entropy \(\log3\), and
at least the trit rate since an n-gap word gives one cylinder.
Thus equality holds, forcing independence of the new gaps
by the entropy chain rule. The replacement agrees with the
original law. Now ERGODIC gives zero conditional entropy given
trit and past, and independent gaps allow removal of the past.
In fact this last argument applies directly to every independent
gap process of entropy at most \(\log3\).

## 2. The cost surface giving a common sparse cover

For \(a\ge1\) put
\[
      B(a)=a\log a-(a-1)\log(a-1),\qquad 0\log0=0.
\]
This is the maximum gap entropy for mean at most a, attained
by the geometric law (the point mass at one for \(a=1\)).
It is strictly increasing and \(B(a_*)=\log3\).
Define the Borel set
\[
             E_a=\{y\in U:\limsup C_n(y)/n\le a\},
\]
where \(C_n\) is the minimum cost in
[UNIVERSAL](UNIVERSAL.md). For \(a<a_*\), the set \(E_a\)
has a common sparse cover in the sense of §1 for **every**
probability carried by it. Indeed for
\(a<a'<a_*\), the n-gap words of total at most \(a'n\)
number at most \(\binom{\lfloor a'n\rfloor}{n}
=\exp(n B(a')+o(n))\). Eventually the resulting trit
cylinders contain each given point of \(E_a\). In particular
\[
                      \dim_H(E_a)\le B(a)/\log3<1
\]
in the trit metric by letting \(a'\downarrow a\).
For stationary inverse laws with projection carried by \(E_a\),
(1) follows without a Shannon–McMillan input. This includes
every finite-mean law with ergodic component means at most a.

## 3. A single finite-precision decoder over a compact family

Let \(\mathcal K\) be any nonempty compact convex family of
stationary gap laws with uniformly bounded means, each with
(1). Then for any fixed integer \(b\ge1\) and
\(\epsilon>0\) there are a finite precision k and a
deterministic decoder
\[
      P:\mathbb Z/3^k\longrightarrow\mathbb N_{>0}^{\,b}
\]
such that **simultaneously over the family**
\[
       \Pr_\eta\{P(Y_0\bmod3^k)\ne(G_0,\ldots,G_{b-1})\}
                                             <\epsilon.          \tag{2}
\]
The topology on the gap space here is the product of the
discrete topologies, and the laws carry the weak topology.

Indeed by (1) the conditional entropy of this b-tuple given
the trit is zero. Collapse words with some letter above R
to one extra symbol, with probability at most \(bM/R\)
when M bounds the mean. For fixed R, the optimal error for
predicting this finite symbol from \(Y_0\bmod3^k\) decreases
to zero for each law by the martingale theorem. It is
continuous on \(\mathcal K\) for fixed k since the input
and output labels are finite and determined by finitely
many coordinates; the relevant sets are clopen. Compactness
and monotonicity give uniform convergence.

To choose one decoder, pass to the compact convex image of
\(\mathcal K\) consisting of the finite joint probability
tables at precision k. By the finite-dimensional minimax
theorem for a bilinear payoff, a **randomized** rule with
uniform error at most the supremum of these optimal errors
exists. Equivalently, separate the attainable vectors of
errors of the finitely many deterministic rules from the
positive orthant above that supremum plus a tolerance.
Taking at each input a most probable output under the
randomized rule at most doubles the error, since a missed
symbol had probability at most one half. Decode the extra
symbol arbitrarily. First choose R large for the tail and
then k for the uniform finite error. This proves (2).

## 4. Application to actual forward odd trajectories

Let \(x_0,x_1,\ldots\) be an odd positive trajectory,
\[
                  2^{g_i}x_{i+1}=3x_i+1,\qquad x_{i+1}\text{ odd}.
\]
For a length n segment write \(A(t,n)=\sum_{t\le j<t+n}g_j\).
Define
\[
              m_n=\min_{t\ge0} A(t,n),\qquad
              a=\lim_{n\to\infty}m_n/n=\sup_n m_n/n .
\]
The last identity is superadditivity. Suppose \(a<a_*\).
This holds on **every escaping trajectory**. Indeed
\[
       A(0,n)\log2=n\log3+\log(x_0/x_n)
                         +\sum_{i<n}\log(1+1/(3x_i)).
\]
The last sum is \(o(n)\) because \(x_i\to\infty\), so
\(a\le\log_2 3<a_*\). The same strict hypothesis holds
for any cycle of sufficiently large minimum.

For all \(b\ge1,\epsilon>0\) there exist
\(k\ge1,\delta>0,N\) and a **single** decoder P as in §3
such that on **every** segment with \(n\ge N\) and
\(A(t,n)\le(a+\delta)n\), at most \(\epsilon n\)
endpoints \(t<j\le t+n\) with \(j\ge b\) fail the test
\[
                  P(x_j\bmod3^k)=(g_{j-1},\ldots,g_{j-b}).       \tag{3}
\]
The constants and decoder may depend on the trajectory.
Thus intervals of nearly maximal average multiplicative
ascent admit backward decoding of the actual gap words
from just a fixed trit window, with arbitrarily small
fraction of errors.

Here are details including the selection of maximizing
intervals. Use a reversed two-sided gap word rooted at each
j, with coordinate i equal to \(g_{j-1-i}\) when the index
is nonnegative, and 1 otherwise. Let \(\mathcal K\) consist
of stationary probability laws on gap space giving every
interval of length d total at least \(m_d\), simultaneously
for all finite intervals, and with mean at most a. It is
convex and closed by clopen tests and lower semicontinuity
of expectation. It is tight by the mean bound at every
coordinate, hence compact. Each ergodic component has
mean at least a by the block lower bounds and stationarity;
thus almost all components have mean exactly a. Their
projections are carried by \(E_a\) by the ergodic theorem.

For segments with \(n\to\infty,\ A(t,n)/n\to a\), average
the point masses of the rooted words over \(t<j\le t+n\).
These averages are tight along any such sequence. At each
fixed coordinate the mass of gaps above R is at most
\(A(t,n)/(nR)+O_i(1/n)\), and tightness of all marginal
families gives tightness on the countable product by a
summable allocation of tolerances. Each limit is stationary
by shifting j with only boundary errors. All the block
tests for \(m_d\) hold in the limit by the same boundary
argument. Lower semicontinuity gives mean at most a,
so each limit belongs to \(\mathcal K\), and taking exact
minimizers shows nonemptiness.

Apply (2) at tolerance \(\epsilon/2\) to this family.
For \(j\ge k\) the trit \(Y_0\bmod3^k\) of the rooted
word is exactly \(x_j\bmod3^k\) by the inverse formula.
If (3) failed for arbitrarily small \(\delta\) and large N,
a sequence of offending segments would have a weak limit
as above; the clopen error test, with only bounded boundary
loss, would have probability at least \(\epsilon\) in that
limit. This contradicts (2).

This theorem gives a constraint on all nearly maximizing
segments in a given orbit. It permits Haar-null trit laws,
including deterministic exceptional paths. Turning (3)
into a prohibition of positive integer trajectories with
\(a\le\log_2 3\) would need an additional argument.
