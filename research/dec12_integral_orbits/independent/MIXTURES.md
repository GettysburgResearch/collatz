# Why two different local odd frequencies cannot attain the entropy bound

**Proposed written theorem, source-qualified.** Let
\(T(2u)=u,\ T(2u+1)=3u+2\), and let \(Q_j(z)\) count the odd
departures among the first j steps from z. Fix
\[
                  1/2<\theta<\log_3 2 .
\]
Take A and B from [CONTACTS](CONTACTS.md).
For an interval of \(2^k\) consecutive positive integers and a
number \(m\ge0\), require
\[
              Q_j(z)\ge\theta j-m .                             \tag{1}
\]
Allow either of two tests on the entire interval.

* Test (1) at every date.
* Fix any finite n and a common terminal integer Y. Test (1)
  through n and require \(T^n z=Y\). There is no restriction on
  the size of n relative to k or on the terminal grade.

There is \(\epsilon_\theta>0\) such that the number passing
either specified test is at most
\[
       \boxed{\displaystyle O_\theta
              \left(\exp\{(A-\epsilon_\theta)k+B m\}\right).}      \tag{2}
\]
The constants are uniform in all translations, dates and
targets. One can also use (1) through a sufficiently large
fixed multiple of k with no terminal test.

At \(\theta=3/5\), the benchmark \(A/\log 2\) is
\(0.96735219\ldots\). This sharpens the available exponent
for the [downhill runs](../ladder/PASSAGE.md). At \(\theta=0.61\)
it is \(0.96192039\ldots\). The comparison is **strict**
at the exact optimum of [CONTACTS (3)](CONTACTS.md), with
no numerical size of the improvement asserted. Section 6
gives a strict inverse pressure application.

The local information theorem used here is
[PR 231, ERGODIC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md).
The unrestricted extremizers of
[PR 231, MAXIMUM](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MAXIMUM.md)
show why accounting for mixtures of ergodic components matters.
Here the leading binary window would need a prescribed mixture
of two Bernoulli processes at equality. A second cut would then
give many real carries on which addition scarcely enlarges a
set. In [SUMSETS](SUMSETS.md) we rule this out by following
the growth of the real spread along the word.

Use the notation of CONTACTS, in particular
\(a=\log2,\ b=\log3,\ \gamma=b/a,\ \kappa=1-\gamma\theta\),
\(c(r)=a-br,\ e(r)=(h(r)-br)_+\) for binary entropy h.
Set \(s=\kappa A\). Logs are natural. All displayed rates
refer to the number of **raw shortcut steps**.

## 1. Two entropy bounds for one empirical process

Use physical order for a word W and inverse order for its
empirical law. This amounts to reading from terminal to initial
state. At fixed length l, write \(r(W)\) for the one fraction.
When necessary pad at the ends by zeros. Suppose that as
\(l\to\infty\) the empirical process of a random W converges
in expectation on cylinders to an invariant law P. That is,
use the law seen from a uniform date of W, including the
randomness of W. Write \(\nu\) for the probability on ergodic
components of P, and r and h' for a component's one frequency
and entropy rate. If the inverse word is legal at a trit root
Z, possibly random and dependent on W, then
\[
 \begin{split}
        \limsup H(W)/l &\le \int h'\,d\nu \le \int h(r)\,d\nu,\\
        \limsup H(W\mid Z)/l
             &\le \int (h'-rb)_+\,d\nu\le \int e(r)\,d\nu .       \tag{3}
 \end{split}
\]
Legality means that inverting each bit at the current trit
is possible, using \(y\mapsto2y\) at zero and
\(y\mapsto(2y-1)/3\) at one.

For detail, include the trit states at each date, extract a
stationary subsequential limit by compactness, and apply the
chain rule in inverse order. For the second line the root and
all preceding inverse bits determine the current trit. Thus
retaining only a fixed finite past and a fixed number of trits
of the current state, and then forgetting the date, upper
bounds the normalized entropy. The corresponding finite
conditional entropies pass to the limit. Increase the past
and precision to obtain the conditional entropy given the
infinite past and present trit. The first line just omits the
trit conditioning. The ergodic component of the bit process
is known from the infinite past by backward averages. In a
positive-frequency component the trit is the series determined
by the future, since the affine multiplier loses one trit
per one. On the zero-frequency component both entropy bounds
are zero.

For the conditional bound at positive frequency induce on
dates immediately after an inverse one. The gaps of g bits
ending in a one have maps \((1+3z)/2^g\). The mean gap is
\(1/r\), and the ordinary and conditional gap entropies per
gap are the corresponding bit rates divided by r, by the
chain rule on the return tower as in
[PR 231, STRICT_PRESSURE §4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/STRICT_PRESSURE.md).
The identity in ERGODIC now gives the second line. No iid
assumption is being made in (3).

In particular (3) bounds log cardinalities of families of
words by sampling uniformly. For the second bound the entire
family may use the same trit root, varying with l. Furthermore
if a sequence of individual empirical laws tends to a fixed
ergodic law, then for each prescribed small tolerance the
bounds on log cardinality hold eventually in a fixed open
cylinder neighborhood of that law. If there were no such
neighborhood and minimum length, take counterexamples with
length tending to infinity in shrinking neighborhoods and
apply (3).

## 2. A critical interval and its first k bits

Let D be the largest count in the two tests above at given
\(k,m\). Define
\[
          E=\limsup_{k\to\infty}\ \sup_{m\ge0}
                         k^{-1}(\log D-Bm).
\]
We have \(0\le E\le a\) by the single-point test and interval
size. We will contradict \(E\ge A\).

Choose attaining sequences up to \(o(k)\), and pass to
\(m/k\to d\), which is bounded since \(B>0\).
A finite test with \(n<k\) cannot be extremal. Every positive
target has at most three predecessors two steps earlier.
Indeed if there are two one-step predecessors then the target
is 2 modulo three, and its even predecessor is 1 modulo three,
with just one predecessor. Thus the short test gives at most
\(2\cdot3^{k/2}\) possibilities and \(\tfrac12\log3<A\).

For the first k physical bits take the cut at
\(l=\lfloor\kappa k\rfloor\). Write
\[
                  W=P\,V,\qquad |P|=l,\quad |V|=k-l .
\]
Restrict the selected set at a loss of only \(e^{o(k)}\)
to fix the one counts of P and V and to have individual
empirical laws of P and V converging to fixed invariant laws.
For example pigeonhole the cyclic counts of every pattern
of lengths through \(\lfloor(\log_2 k)/3\rfloor\) separately
in each part. This uses \(e^{o(k)}\) possible records.
Pass to a convergent subsequence. In particular the empirical
law of the entire W tends to the corresponding mixture in
proportions \(\kappa,1-\kappa\). Put
\(u_k=Q_k/k\to u\), so \(u\ge\theta-d\).

Sample a uniform remaining start z. Its first k bits determine
it uniquely since a word of length k fixes one class modulo
\(2^k\). Write \(Y=T^k z\). Since the grade is fixed, the Y's
are in an interval of \(O(3^{Q_k})\) integers. Indeed the
slope of W is \(3^{Q_k}/2^k\), and the intercept is between
zero and \(3^{Q_k}\) by the geometric bound on the individual
bit contributions. These Y's pass the remaining test with
allowance \(m+(u_k-\theta)k\). Covering this interval at a
rounded-up binary scale and using the definition of E gives
\[
         H(Y)\le E\gamma u k+B\,[d+u-\theta] k+o(k).
\]
If the remaining binary scale is bounded, the size bound
alone suffices. Also \(H(W)=Ek+Bm+o(k)\) and Y is a function
of W. In (3) for W let \(\bar h,\bar e\) denote the component
averages of \(h(r),e(r)\), respectively. We get
\[
        E+Bd\le\bar h,\qquad
           E(1-\gamma u)\le\bar e+B(u-\theta).                  \tag{4}
\]

Add the second inequality times v to the first and apply
[CONTACTS (2)](CONTACTS.md), obtaining
\[
       (1+v\kappa)(E-A)+Bd+
                [T_0-v(\gamma E+B)](u-\theta)\le0 .             \tag{5}
\]
Here \(T_0=qJ_x+vb\) denotes the scalar T of CONTACTS, to
distinguish it from the shortcut map. The bracket is strictly
between zero and B by CONTACTS (4), under \(A\le E\le a\).
As \(u-\theta\ge-d\), this forces
\[
                E=A,\qquad d=0,\qquad u=\theta .
\]
Both inequalities in (4) and both entropy bounds in (3)
are equalities in rate. The only possible ergodic components
have one frequencies x and y by the strict contact assertion.
Their entropy rates equal their one-letter entropies, so
they are Bernoulli processes. This follows from equality in
conditioning the next bit on every finite past. Their
mixture weights are w and \(1-w\) by \(u=\theta\).
In particular \(H(Y)=(A-s)k+o(k)\), and the **number**
of possible Y's is bounded by \(\exp((A-s)k+o(k))\)
by the same interval argument.

## 3. A second use of the real width

The two empirical limits for P and V are themselves mixtures
of the same two processes, by uniqueness of ergodic
decomposition. The physical prefix P has limiting frequency
at least \(\theta\) by (1). Thus its mixture weight of the
larger bias y is at least \(1-w\). As \(h(y)<h(x)\), this gives
the upper bound \(A l+o(k)\) for its log cardinality.

Conversely fix one Y at time k. For physical prefixes put
\(W_j^*=a j-b Q_j\). The affine formula for the original
start is
\[
     z=e^{W_k^*}Y-
             \tfrac13\sum_{0\le j<k:\ {\rm odd}} e^{W_j^*}.       \tag{6}
\]
The sum is \(O_\theta(e^{c(\theta)k+b m})\) by (1).
Consequently each P, which fixes z modulo \(2^l\), occurs at
most \(e^{o(k)}\) times at the specified Y. The selected set
has size \(\exp(Ak+o(k))\), and there are at most
\(\exp((A-s)k+o(k))\) choices of Y. So P must have log
cardinality at least \(sk+o(k)=A l+o(k)\). Its limiting bias
is therefore exactly \(\theta\), and both pieces have the
original mixture in the same proportions.

Write \(j_P,j_V\) for the fixed one counts, \(M_V=2^{|V|}\)
and \(Q_P=3^{j_P}, Q_V=3^{j_V}\) for the two trit moduli.
Let
\[
              L=|V|,\qquad d_*=s L,\qquad N=\exp(d_*).
\]
The identities \(s=\kappa A,\ l=\kappa k+O(1)\) give
\[
        d_*=(A-s)l+O(1),\qquad
        \log Q_P=c(\theta)L+o(k).
\]
From (3) applied to each segment, the numbers of different
P and V are at most
\(\exp(A l+o(k)),\exp(A L+o(k))\), respectively.
At any prescribed legal terminal trit residue they are at
most \(\exp(s l+o(k)),\exp(s L+o(k))\), uniformly in the
residue. The same bounds apply to any subfamilies, since
all individual empirical laws converge to the stated limits.
In this argument a legal terminal residue for a segment means
the residue modulo three to the power of its one count.

## 4. Three sets of comparable size

A word U has forward formula
\((3^{j_U}z+D_U)/2^{|U|}\) with integer numerator \(D_U\)
for its intercept. Group the selected starts by
\(z_0=Y\bmod Q_V\) taken in least residues. Let \(\mathcal Y_{z_0}\)
be the set of their endpoints Y and \(\mathcal V_{z_0}\)
the set of their words V. The latter sets are disjoint
over \(z_0\), since \(M_V z_0\equiv D_V\bmod Q_V\).
For fixed \(z_0\) and V put
\[
    S_V=(M_V z_0-D_V)/Q_V,\qquad
    U_Y=M_V(Y-z_0)/Q_V\pmod{Q_P}.
\]
The intermediate state at time l is \(S_V+M_V(Y-z_0)/Q_V\).
Hence
\[
                 S_V+U_Y\equiv 2^{-l}D_P\pmod{Q_P}.             \tag{7}
\]
For the given \(z_0\) the integers \(S_V\) are distinct and
lie in an interval of length \(\exp(c(\theta)L+o(k))\).
Indeed lift \(z_0\) to one large common positive integer
in its residue class to invert all the V words. The resulting
positive sources are translates of \(S_V\), and each source
has unique parities. Physical prefixes of V have at least
\(\theta i-o(k)\) ones in length i, uniformly, by (1) and
\(j_P=\theta l+o(k)\). Formula (6) gives the interval assertion.
Thus each \(S_V\bmod Q_P\) has multiplicity at most \(e^{o(k)}\).

We show explicitly how to find a large collection in (7) with
all three sets small. Every group has at most \(N e^{o(k)}\)
different V's. Since each pair \((P,V)\) determines z, the
total number of starts per group is at most
\(N\exp(A l+o(k))\).
Discard groups having fewer than \(N e^{-\delta k}\)
different V's for a fixed small \(\delta>0\). For each Y in
such a group, V and Y determine the endpoint of P, so there
are at most
\(N e^{-\delta k}\exp(s l+o(k))\) starts. Summing over Y
loses at most \(\exp((A-\delta)k+o(k))\).
Also discard groups with more than \(N e^{\delta k}\)
different Y's. There are at most
\(\exp((A-s)k-d_*-\delta k+o(k))\) such groups. Multiplication
by the bound on starts per group gives the same exponential loss.
The total number of remaining groups is at most
\(\exp(A L-d_*+\delta k+o(k))\) by the number of different
V's. By pigeonholing, then letting \(\delta\) decrease
sufficiently slowly, some group has
\[
  |\mathcal Y_{z_0}|\le N e^{o(k)},\quad
  |\mathcal V_{z_0}|\le N e^{o(k)},\quad
   \#\{\text{starts in the group}\}
                      \ge \exp(d_*+A l-o(k)).                   \tag{8}
\]

In that group keep only pairs \((V,Y)\) with at least
\(\exp(s l-o(k))\) compatible P's. This retains the last
bound in (8) with another \(o(k)\). Indeed there are at most
\(N^2 e^{o(k)}\) pairs, and \(d_*+A l=2d_*+s l+O(1)\).
First discard below \(s l-\delta k\) in the log, then use
the same slow decrease. The residues \(2^{-l}D_P\bmod Q_P\)
used by these pairs form a set of size at most
\(\exp((A-s)l+o(k))=N e^{o(k)}\), since each such residue
requires the stated number of different P's.

There are at least \(N^2 e^{-o(k)}\) different retained
residue pairs \((S_V\bmod Q_P,U_Y)\). Indeed each such pair
allows at most \(e^{o(k)}\) choices of V and
\(\exp(s l+o(k))\) choices of P by (7). Each \((P,V)\)
specifies the original start and therefore its Y. Thus even
if many Y's happen to give the same \(U_Y\), the bound on the
number of pairs still follows. We have a dense graph in
exponential rate, with restricted sums in a set of size
\(N e^{o(k)}\).

## 5. Contradiction from growth under addition

Apply [SUMSETS §1](SUMSETS.md) to (7) and (8).
The conclusion is a set S of carry **integers** \(S_V\)
of size \(N e^{-o(k)}\) with
\[
                    |K S|\le N e^{o(k)}                         \tag{9}
\]
for every fixed positive integer K. Here \(K S\) denotes the
K-fold sumset. The passage to integers uses the interval
length already proved and \(\log Q_P=c(\theta)L+o(k)\).

But the V words have the same limiting two-process mixture,
the same count \(j_V=\theta L+o(L)\), and a common legal
terminal trit. Every one has the physical prefix inequality
used after (7). Their two component frequencies satisfy
\[
       e(x)>0,\quad c(x)>0,\qquad e(y)=0,\quad c(y)<0.
\]
The last sign is useful. A portion of the word with positive
real width gain cannot be supplied exclusively by that
second component. By [SUMSETS §§2–4](SUMSETS.md), for every
\(\delta>0\) a fixed K then gives
\[
                   |K S|\ge \exp((c(\theta)-\delta)L)
\]
for all sufficiently large lengths. This contradicts (9)
because \(s=\kappa A<\kappa a=c(\theta)\). Hence \(E<A\),
which proves (2) after increasing the constant to cover
finitely many k.

To include a test of (1) without any terminal restriction
through a finite multiple of k, take in the definition of E
the supremum also over sequences of such tests for which
the horizon divided by k tends to infinity. More precisely,
take the supremum of the sequential upper limits for the two
original test types and this third type. It is attained as
a sequential limit by diagonalization, requiring the horizon
ratio at least i on the i-th chosen test of the third type.
After k dates the new binary scale is at most
\(\gamma k+O(1)\), so the ratio still tends to infinity
when that scale grows. Thus the upper bound in (4) still uses
this same E. The entire contradiction applies. If no fixed
sufficiently large multiple worked at any exponent strictly
between E and A, one could choose violating tests of the
third type along a sequence of ratios tending to infinity,
contradicting the definition. Bounded k are again harmless.

## 6. Strict inverse pressure beyond the scalar benchmark

For inverse-order words at \(y\in\mathbb Z_3\), call a word
strict if every nonempty inverse prefix of length j has fewer
than \(\theta j\) ones. Give words of length n and grade r
weight
\[
          W_p=(1-p)^{n-r}(3p)^r=\exp(-n C_p(r/n)),
\]
using (6) of CONTACTS. There is a number
\(p_1>p_0=p_0(\theta)\), with \(p_1<\min(\theta,x_*)\),
such that for every fixed \(0<p\le p_1\)
\[
    \sup_{y\in\mathbb Z_3}
         \sum_{\substack{\text{strict legal at }y\\|W|=n}}
             W_p\le \exp(o(n)).                                \tag{10}
\]
At \(\theta=0.556\) the exactly defined \(p_0\) is
\(0.504636625\ldots\), and for \(\theta=0.6,0.61\) it is
\(0.502812949\ldots,0.502008300\ldots\), respectively.
At every trit unit, for prescribed grades \(r_n/n\to p\)
the strict count is
\(\exp(n(h(p)-bp)+o(n))\), even requiring the final trit to
be a unit. Deviation by any fixed positive amount of a fixed
pattern frequency from that for iid Bernoulli-p bits has
exponentially small total weight, uniformly over targets.

Here is the argument using the renewal decomposition of
[PR 231, STRICT_PRESSURE §§2–5](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/STRICT_PRESSURE.md).
Cut each strict word at the last minimum of the nonempty
prefix scores \(\theta j-Q_j\), and repeat on the remainder.
A block has all nonempty scores at least its positive final
one, which is at most \(\theta\). Conversely such blocks
concatenate freely and parse uniquely. A block of length n
has grade \(\theta n+O(1)\) and in physical order meets (1)
with \(m=1\), since all proper prefix scores are nonpositive.

Lift the target in its residue class at the block grade to a
large positive integer. All the legal inverses become positive
ordinary sources, each determining its word. By (6) they lie
in one interval of length \(O_\theta(\exp(c(\theta)n))\).
If there is more than one possible grade, the argument is
separate for each. Use (2) with \(k=\kappa n+O_\theta(1)\),
giving a block count at most
\[
                   O_\theta(\exp((s-\kappa\epsilon_\theta)n)).
\]
At \(p=p_0\) this has exponentially small weighted row sum.
The same holds for all \(0<p\le p_1\) for some \(p_1>p_0\),
with constants depending on p, by continuity and monotonicity
of \(C_p(\theta)\) for \(p<\theta\).
We can ensure \(C_{p_1}(\theta)>0\) and
\(p_1<\min(\theta,x_*)\). Indeed \(p_0\ge x_*\) would give
\(C_{p_0}(\theta)\le C_{p_0}(p_0)=h(p_0)-b p_0\le0\).

For clarity, the remaining pressure step uses only the
exponential block row loss and the local entropy bound.
If along a subsequence the normalized log total weight has
nonnegative lower limit, sample proportionally, including
any imposed deviation event. In the chain rule at each block
entrance the entire past and present root are given.
The conditional block entropy plus log weight is at most \(C-c\,\mathbb E(|W|\mid\text{past})\)
for a block W, by the exponential row loss. Thus the expected
number of blocks is proportional to n. Average over entrances
and pass to a stationary limit. Merge all blocks of length
above N before forgetting any of the past. Their removed
conditional entropy plus log weights, even after adding a
small positive multiple of their length, is nonpositive for
large N by the row loss. Consequently loss of mean length in
the limit has a strictly negative coefficient, precisely as
in STRICT_PRESSURE (6). Finite block truncations, finite pasts
and trit tests suffice before taking limits. The block
alphabet has finite entropy in the limit by finite mean length
and at most \(2^j\) words of length j.

On each ergodic component expand the blocks into bits. The
bit frequency \(u<\theta\) by the strictly positive mean
block score. A boundary is recognizable as the start of an
infinite strict future, since within a block the remaining
suffix through its end has nonpositive score. The marks
therefore add no entropy rate. The per-bit conditional
entropy plus log weight is at most
\[
                   (h'-bu)_+-C_p(u)
\]
by (3) on the return tower. If \(h'\ge bu\) this is at most
minus the Bernoulli relative entropy of u against p. Otherwise
it is strictly negative, since \(C_p(u)>0\) on
\([0,\theta]\) by linearity and positivity at the endpoints.
This latter check also covers \(\theta>x_*\).
Equality requires \(u=p,\ h'=h(p)\), giving the iid law.
Thus every such subsequence has log rate zero and no loss
of mean length. Uniform integrability of lengths then passes
the empirical pattern counts through the tower, excluding
any fixed one-sided deviation at rate zero. This proves (10)
and its deviation assertion.

For the lower bound use the exact-clock count at every
unit from [PR 231, MULTIPLICITY](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md)
in the construction of STRICT_PRESSURE §5. Choose a fixed
large number of gaps per piece and clock ratio strictly
between \(\max(1/\theta,1/x_*)\) and \(1/p\).
Each piece has positive total score. The initial padding of
zeros has length tending linearly to infinity, covering any
internal dip in these bounded pieces and the final bounded
exact-grade correction. Let the ratio increase to \(1/p\)
to get the lower log rate \(h(p)-bp\). The upper one follows
from (10).

This treats inverse counts and roots passing (1). A positive
number reaching 1 can pass (1) for long finite horizons. An
exponent strictly below one for a set of possible starts does
not exclude isolated positive trajectories or cycles.

[MixtureCut.lean](MixtureCut.lean) checks the two-step predecessor
bound, the equality inference in (4)–(5) over a linearly ordered
field, the integer carry identity (7), and the chain of integer
hulls used in SUMSETS §4. Run
`lean -DwarningAsError=true MixtureCut.lean` and
`python check_contacts.py` for the separate elementary comparisons.
The entropy, asymptotic and additive cardinality arguments are written.
