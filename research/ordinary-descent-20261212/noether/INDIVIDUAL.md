# Binary patterns in individual odd rows

**Proposed written theorem.** Let \(X_0,\ldots,X_{q-1}\) be any q
distinct successive positive odd Collatz states, so
\[
                      2^{a_i}X_{i+1}=3X_i+1,\qquad a_i\ge1.
\]
As in [PATTERNS](PATTERNS.md), \(N_w(x)\) counts overlapping
occurrences of w in the ordinary binary expansion, with no padding.
For every fixed nonempty word w and every \(\epsilon>0\), uniformly
in the trajectory,
\[
 \boxed{\displaystyle
     \#\{i<q:N_w(X_i)<(2^{-|w|}-\epsilon)\log_2 q\}
                              =o(q).}                             \tag{1}
\]
There is **no assumption on the total number of occurrences**.
In particular, on a hypothetical escaping orbit, for each fixed
w and \(\epsilon>0\) the inequality
\[
             N_w(X_i)\ge(2^{-|w|}-\epsilon)\log_2(i+1)
\]
holds at a set of odd dates of natural density one. On primitive
odd cycles of growing period the bound in (1) applies even to
a rotation chosen arbitrarily from each cycle. The scale is the
logarithm of elapsed odd time, which can be much smaller than
the number of binary digits of the actual integer.

The proof uses [RETURN_ENTROPY](RETURN_ENTROPY.md), including
its use of [Host's theorem](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2),
the fixed-multiplier transfer of [PATTERNS §2](PATTERNS.md)
and an exponential sum estimate of Korobov. The two ingredients
below concern sampling. We will be able to choose a positive
fraction of a putative bad set of dates. Nothing ensures that
the chosen dates form intervals, or have bounded gaps.

## 1. A closed set observed at a positive density of dates

Write \(T_a x=ax\) on the circle \(\mathbb T\).
Suppose K is an **infinite** closed set with \(T_2K\subset K\).
For every open interval J of positive length,
\[
             T_3^n K\cap J\ne\varnothing
                      \quad\text{at a set of n of density one}.   \tag{2}
\]

First, \(K-K\) contains \(s2^{-l}\bmod1\) for all \(l\ge0\)
for some \(s\in[1,2]\). Indeed it contains arbitrarily small
positive differences \(x_j\to0\). Choose \(b_j\) with
\(1\le2^{b_j}x_j<2\), pass to a convergent subsequence with
limit s of those real numbers, and use the doubles
\(2^{b_j-l}x_j\) for each fixed l.

Consequently, for each \(\delta>0\),
\(T_3^n(K-K)\) is \(\delta\)-dense at a set of n of density
one. In detail put \(b=\lfloor\log_2(3^n s)\rfloor\) and
\(u_n=3^n s/2^b\). The set contains
\(2^j u_n\bmod 1\) for \(0\le j\le b\).
By irrational rotation, \(u_n\) is equidistributed on
\([1,2]\) for the probability with density \(1/(u\log 2)\).
For almost every u the doubles of u are dense by ergodicity
of doubling for Lebesgue measure. For any given loss, finitely
many initial doubles suffice to visit a fixed finite family
of open intervals guaranteeing \(\delta\)-density outside a set
of u of that small measure. This finite test has null boundary.
Apply equidistribution, using \(b\to\infty\), and let the loss
tend to zero.

Consider now any weak limit of the empirical probabilities of
\(Y_n=T_3^nK\) in the compact space of nonempty closed subsets
of the circle with Hausdorff distance. It is invariant under
\(Y\mapsto T_3Y\), and supported on
\[
                    T_2Y\subset Y,\qquad Y-Y=\mathbb T .
\]
Indeed the maps of sets used here are continuous, and the
preceding density estimate makes the distance of the difference
set to the circle tend to zero in probability.

Every such Y supports a doubling-ergodic probability of positive
entropy. For completeness, the number of depth-r dyadic cells
meeting Y is \(\gg2^{r/2}\), since the pairwise differences of
the cells must cover the circle. Use the closed binary subshift
of all expansions belonging to Y, allowing both expansions at
dyadics. Take one representative of each r-bit prefix, give
them uniform mass, and average its first r shifts. Any weak
limit as r grows is shift-invariant with entropy at least
\(1/2\) bit. Indeed for fixed l decompose the r bits into
disjoint l-bit blocks in each of the l alignments. The entropy
of the r bits is at most the sum of the block entropies plus
\(2l\) for the ends. Average over alignments and use concavity
to bound that sum by \(r/l\) times the l-bit entropy under
the averaged measure. Pass to the limit and then let l grow.
An ergodic component with positive entropy exists by affinity.
It gives no mass to the countable ambiguity set of binary
expansions, so its circle image has the same entropy.

Write \(K_J=\{x:T_2^i x\notin J\text{ for all }i\ge0\}\).
This is closed and Lebesgue null. By Host's theorem some
\(x\in Y\) is equidistributed under tripling. If \(T_3^nY\)
misses J, then \(T_3^nx\in K_J\) by doubling invariance.
These n have density zero. Thus for every Y in the above
support the time average of the indicator that a set misses
J tends to zero under tripling. Integrate against the invariant
limit and apply dominated convergence. The limit assigns zero
mass to the closed event of missing J. Since this holds for
every subsequential limit, (2) follows.

In particular, if A is any set of nonnegative dates of
positive upper density, the closed set
\[
           K(A)=\{z:T_2^hT_3^jz\notin J
                                 \text{ for all }h\ge0,j\in A\}
                                                                    \tag{3}
\]
is finite. Otherwise (2) applied to \(K(A)\) gives a
contradiction. Every point of this finite forward-invariant
set for doubling is rational.

## 2. How many bits move on a positive fraction of the dates?

For every odd positive k and large H let
\(U=\lfloor(\log H)^{4/3}\rfloor\).
Uniformly in k, for all but \(o(H)\) of the dates \(0\le t<H\)
there are at least \(cU\) bit changes in \(3^t k\) between
positions \(\lceil U/2\rceil-2\) and \(U\), for an absolute \(c>0\).

We use [Korobov's bound as given by Bourgain, Theorem 4, p. 30](https://beckassets.blob.core.windows.net/product/readingsample/147474/9780387370293_excerpt_001.pdf#page=22).
For the fixed prime 2 and fixed base 3, with \(H<2^r\) and
odd a, it gives, writing \(e(x)=\exp(2\pi i x)\),
\[
       \left|H^{-1}\sum_{t=0}^{H-1} e(a3^t/2^r)\right|
               \ll\exp\!\left(-c_0 (\log H)^3/r^2\right).         \tag{4}
\]
The indexing shift uses a modular inverse of 3.
For \(U/2-3\le r\le U\) the bound is uniformly \(o(1)\).

Take the real trigonometric polynomial
\[
                 P(x)=((1-\cos(2\pi x))/2)^2-1/4.
\]
It has mean \(1/8\), degree two, and is bounded above by
\(1_{[1/4,3/4)}(x\bmod1)\).
Sum \(P(3^t k/2^j)\) over \(\lceil U/2\rceil\le j\le U\).
The resulting random variable for uniform t has mean
\(U/16+o(U)\) by (4). Its variance is \(o(U^2)\), since
for \(|j-j'|>1\) all the nonconstant terms of the product
of the two polynomials have reduced dyadic denominator in
the indicated range. Indeed the individual nonzero harmonics
are \(\pm1,\pm2\), so at different levels separated by at
least two the summand of larger reduced denominator cannot
be canceled. The other \(O(U)\) pairs have bounded contribution.
Chebyshev's inequality proves the assertion by the bit-change
test at \(j-1\).

## 3. Selecting rows with few changes after one fixed multiplication

Suppose (1) fails. Along a sequence of samples a positive
fraction of the rows are bad, meaning that the strict
inequality in (1) holds. Put \(p=\log_2 q\), let \(I_w\) be
the dyadic interval for w, and take \(J=I_w^\circ\) in §1.
Periodize the word of good and bad indicators with period q.
Choose a uniform origin and take a weak limit of the resulting
stationary laws on two-sided binary sequences. There is positive
probability of a bad mark at the origin. Almost surely on this
event the set A of nonnegative bad dates has positive natural
density. This follows by the pointwise ergodic theorem since
the conditional expectation of the bad indicator on the
invariant sigma field can vanish only on an invariant set
with no bad origin up to null sets.

By (3), for almost every such sequence, some integer d
annihilates \(K(A)\). As in PATTERNS §1, the compact set
\(\{z:T_dz\in[1/4,3/4]\}\) is then covered by finitely many
inverse images of J under \(T_2^hT_3^j\) with \(j\in A\).
The choices of d and finite list are countable. Hence one
such cover works on an event of positive probability. Requiring
a bad mark at 0 and at those finitely many j is a cylinder.
Thus for the finite samples, along the subsequence, at least
\(\delta q\) indices i have bad rows at i and at all the
listed \(i+j\), for some fixed \(\delta>0\).
We may drop boundedly many final indices to avoid wraparound.

Write \(d=2^a3^bD\) with D coprime to six and put
\(Y_i=DX_{i+b}\) where defined. Again drop the last b
indices if necessary. The proof of PATTERNS (4)–(6) is
pointwise before summing over i. In detail, each change of
\(dX_i\), apart from boundedly many, gives an occurrence of
w in some \(X_{i+j}\), with bounded multiplicity. The total
over this fixed list is \(O(p)\). Moreover
\(C(dX_i)=C(Y_i)+O(1)\) by the affine correction calculation
there. Consequently there is a set B of at least \(\delta q\)
indices with
\[
        X_i\text{ bad},\qquad C(Y_i)\le C_0 p\quad(i\in B) .      \tag{5}
\]
Here and below constants are fixed along the subsequence, and
we reduce \(\delta\) if needed. Retaining the offset b avoids
assuming that a multiplier divisible by 3 preserves bit-run
transfer.

## 4. A bound for every selected row

Put \(T=\lfloor\delta q/8\rfloor\). We can select
\(B'\subset B\), \(|B'|\ge\delta q/2\), such that
\[
        [i,i+T)\subset[0,q-b),\qquad
        |[i,i+H)\cap B|\ge (\delta/8)H
                  \quad(1\le H\le T,\ i\in B').                  \tag{6}
\]
Discard the last \(T+b\) indices. To bound the remaining
failures, take the earliest failing i, choose a failing interval
and skip all starts it contains, then repeat. These intervals
are disjoint and together contain at most \((\delta/8)q\)
members of B.

For \(i\in B'\) and large \(R\le T\), we claim
\[
       \#\{\text{bit runs in }Y_i\text{ of length }\ge R\}
                     \ll p/(\log R)^{4/3}.                       \tag{7}
\]
Use (7)–(8) of PATTERNS with
\(H=\lfloor R/(2\log_2(3+D))\rfloor\) dates and the first
\(U+1\) columns at the top of each run, with U from §2.
Each run supplies its own odd positive multiplier k.
All but \(o(H)\) of those dates have at least \(cU\) changes
in these columns by §2, dropping the bottom two columns if
needed. This statement is uniform in that run. By (6) at least
\((\delta/16)H\) such dates are in B for every run, for large R.
The top positions are spaced at least R apart, so the strips
are disjoint since \(U+1<R\). The total available changes on
these B dates are at most \(C_0 pH\), proving (7).

At \(R=T\) the bound is \(o(1)\), so no longer run can occur.
By summing over dyadic sizes of \(\log(2+l)\) for run length l,
(5) and (7) give, for any fixed \(1<s<4/3\),
\[
          \sum_{\text{bit runs of }Y_i}(\log(2+l))^s
                         \ll p\qquad(i\in B').                  \tag{8}
\]
In particular \(\log(2+L(Y_i))=o(p)\) uniformly on these
rows. Here \(L(x)\) denotes binary length, and there are
\(O(p)\) runs of individual lengths at most \(\exp(O(p^{1/s}))\).

## 5. Entropy of limits of single rows

For a positive integer z write
\[
     W_r(z)=z/2^r\pmod1,\qquad
     \mathcal W(z)=p^{-1}\sum_{r=1}^{L(z)}\delta_{W_r(z)} .
\]
For \(i\in B'\) use \(\xi_i=\mathcal W(Y_i)\) away from 0
and \(\tau_i=\mathcal W(X_i)\) away from
\(R_d=\{x:T_d x=0\}\).
Equation (8) yields
\[
             \xi_i\{\|x\|\ge2^{-n}\}\ll n/(1+\log n)^s.           \tag{9}
\]
Indeed a run of length l contributes at most \(\min(l,n+1)\)
such windows, and
\(\min(l,n+1)\ll n(\log(2+l))^s/(1+\log n)^s\).
This gives uniform bounds on compact sets away from 0.

For each fixed Lipschitz f vanishing near 0, the following
errors are uniform in i whenever both rows are defined:
\[
 \begin{aligned}
      \int f\circ T_d\,d\tau_i &= \int f\,d\xi_i+O_f(1/p),\\
      \int f\circ T_{3^h}\,d\xi_i &= \int f\,d\xi_{i+h}
                                            +O_{f,h}(1/p)
                  \qquad(h\ge1\text{ fixed}).                   \tag{10}
 \end{aligned}
\]
For the second relation use the one-step depth shift of
PATTERNS §3 with correction D and iterate. The first follows
by applying the same relation b times to \(DX_i\) and using
that the depths of \(dX_i\) and \(X_i\) differ by \(O_d(1)\),
with the power of two also changing only boundedly many depths.
It follows by positive majorants in (10) that the measures
\(\tau_i\) have uniform bounds on compact sets off \(R_d\).
Both types of measures differ from their doubles on such
tests by \(O_f(1/p)\), by shifting one position in the row.

We claim that almost every individual limit of \(\xi_i\)
in the sampling below has
\[
                                h_2\ge1.                         \tag{11}
\]
Here is the finite counting argument. For fixed \(n\ge2\)
let \(V_2(n;\xi_i)\) use the sum of the two inverse-cell
masses as the parent mass in the formula for \(V_2\) in
PUNCTURE §2. This convention makes sense without exact
invariance. The function is continuous at limits giving zero
mass to dyadic boundaries.

Encode the single integer \(Y_i\) as in PATTERNS §4, giving
its length and the first n bits literally after the length
code. At each constant context of n preceding bits pay a
prefix code for the remaining run length and include the
following change when present. At other contexts use empirical
next-bit probabilities **for this one row**. Give the whole
table of counts first by prefix codes. There are at most
\(2^{n+1}\) counts, each \(O_n(p)\) by (9), so for fixed n this
costs \(o(p)\). The length code also costs \(o(p)\) by (8).
The nonconstant context charges sum to
\(p V_2(n;\xi_i)+o_n(p)\) for fixed n as q grows. The counted
transitions are the adjacent depths \(W_r,W_{r+1}\).
Only the first n positions may be missing from the inverse
cells, so continuity of the mass-times-entropy expression on
bounded sets suffices. The total cost of run codes is
\(O(p/(1+\log n)^{s-1})\) by (8).

The full code weights, two to the negative charge, sum to
at most one over all rows. This is the same product of Kraft
weights and bit probabilities as in PATTERNS §4, with the
table now supplied by a prefix code. Invalid tables can be
discarded and a zero-total context may use a fair default.
The integers \(Y_i\) are distinct. Thus for every fixed
\(\eta>0\) there are at most \(q^{1-\eta}\) selected rows
with total charge below \((1-\eta)p\).

## 6. A stationary law at the selected dates

List \(B'\) in increasing order and give each entry its gap
to the next entry, cycling with period q. Choose a uniform
entry, record the triple of \(\xi_i,\tau_i\) and that positive
gap, and retain the whole two-sided sequence of triples in this
cyclic order. Its law is stationary for shift by one entry.
The mean gap is \(q/|B'|\), uniformly bounded. The local measure
bounds of §5 give relative compactness for the vague topologies
on the two punctured domains. The gap coordinate is tight by
its bounded mean. By tightness in the countable product, pass
to a weak subsequential limit. We obtain a stationary process
\((\xi,\tau,L)\) with invertible shift S and finite mean
positive gap L, by truncation of the gap.

Almost surely both limiting measures are doubling-invariant on
their domains, (9) persists with a fixed change in constant, and
\[
          (T_d)_*\tau=\xi,\qquad
                    \xi\circ S=(T_{3^L})_*\xi
                           \quad\text{off zero}.                 \tag{12}
\]
Here \(\xi\circ S\) denotes the next measure. These facts
follow by testing (10) on a countable determining family of
compactly supported Lipschitz functions, for each fixed gap.
Only the single pair straddling the wrap can fail that relation,
an event of probability tending to zero. Composed tests are still
supported away from the omitted sets. To pass (9) one can
enlarge each closed shell to the open set
\(\|x\|>2^{-n-1}\) and use continuous minorants there.

In particular (9) and doubling invariance rule out atoms at
dyadic boundaries of \(\xi\) by the shell calculation of
RETURN_ENTROPY §1. The fixed-n counting bound of §5 therefore
passes to the limit, giving almost surely, for every n,
\[
                 V_2(n;\xi)\ge 1-O((1+\log n)^{1-s}).
\]
Indeed for each positive loss the exceptional fraction among
the \(\gg q\) selected rows tends to zero. Take a countable
sequence of losses tending to zero. By RETURN_ENTROPY §1 and
PUNCTURE (6), letting n grow gives (11).

Apply [RETURN_ENTROPY](RETURN_ENTROPY.md) to (12), with (9).
Almost surely the absolutely continuous part of \(\xi\) is
\(\lambda m\) with \(\lambda=h_2(\xi)\ge1\). The absolutely
continuous part of \(\tau\) is then also \(\lambda m\) by the
pushforward and doubling argument of PATTERNS §5. This works
for every fixed positive d. In particular
\[
                       \tau(I_w^\circ\setminus R_d)\ge2^{-|w|}.
\]
But each sampled \(X_i\) was bad, so
\(\tau_i(I_w^\circ\setminus R_d)\le2^{-|w|}-\epsilon+|w|/p\).
The same upper bound without the vanishing term holds in the
limit by lower semicontinuity on open sets. This contradiction
proves (1).

### Scope

The proof is qualitative. The rate in (1) is unspecified.
The finite transfer calculation in PATTERNS applies here too.
The sampled-set argument, short exponential sums, entropy and
passage to a stationary process are written mathematics.
Neither the exclusion of exceptional dates nor a positive
proportion of the full binary length is claimed.
