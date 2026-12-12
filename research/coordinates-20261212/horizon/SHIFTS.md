# Equidistribution of multiplied corrected heights

**PROPOSED written theorem.** We give an equidistribution
strengthening of [TRIT_TAILS](TRIT_TAILS.md). The main new
step concerns **individual** late grades. If erasing a fixed
finite parity block can hide its odd count, a local
replacement far out in the tape forces an exact symmetry
of any limiting law.

## 1. Statement

Use the hypotheses of TRIT_TAILS. In particular
\(x_i=T^i x\) is an ordinary trajectory with empirical
parity law \(\eta\) stationary ergodic of positive entropy
and mean \(p>\log_3 2\), and \(\xi\) is its real corrected
height. A test f uses any fixed surrounding parity window,
and \(f_i\) is its value at date i. Omit an initial partial
window or complete it arbitrarily. For any nonzero rational
t use \(e(u)=\exp(2\pi i u)\), and put
\[
          L(k,N)=\frac1N\sum_{i<N}
                             f_i e(t\,3^k \xi(x_i)).
\]
Then
\[
 \boxed{\displaystyle
     \lim_{K\to\infty}\sup_{r\ge0}\limsup_{N\to\infty}
                  \left|\frac1K\sum_{k=r}^{r+K-1}L(k,N)\right|=0 .} \tag{1}
\]
For the individual-grade assertion suppose in addition
that for some \(b\ge1\) we have
\[
 H_\eta\left(\sum_{i=0}^{b-1}E_i
           \ \middle|\ (E_i)_{i<0\ {\rm or}\ i\ge b}\right)>0 .  \tag{2}
\]
Then
\[
 \boxed{\displaystyle
           \lim_{k\to\infty}\limsup_{N\to\infty}|L(k,N)|=0 .}    \tag{3}
\]
Thus in the indicated order of limits these heights
are equidistributed modulo **each fixed positive integer**,
jointly with the original parity windows. One may test
intervals on that circle by continuous approximation
from above and below.

Condition (2) holds for iid bits of either nontrivial
bias. It also holds if the conditional probabilities of
both values of a single bit given its entire exterior
are positive on a set of positive measure. We have no
argument deducing (2) from positive entropy. One may
concatenate independent random words of fixed length
and fixed odd count, taking a uniformly random phase.
For instance take independent uniform choices of 011
and 101. This gives an ergodic stationary process with
\(p=2/3\) and positive entropy. The third position is
always one, and each other position has frequency
\(1/2\) along its residue class. Therefore the exterior
knows the phase, and the missing count follows from
the complete-block counts.

With (2) we have also the individual-grade conclusion
of [TRIT_TAILS (2)](TRIT_TAILS.md) for **all** \(h>0\)
and \(p>\log_3 2\). Indeed the relevant carry is the
integer part of \(3^k\xi(x_i)\). Its reductions modulo
each fixed \(2^l\) become uniform by (3). The upper
bound from the cylinder covers of \(\mathcal C_B\)
there tends to zero as l tends to infinity.

## 2. The compact group and its Haar law

Use the compact group
\[
             G=\varprojlim_{M\ge1} \mathbb R/M\mathbb Z
\]
with the projection from a multiple of M to M given
by reduction. Denote multiplication by an integer a
on G by \([a]\). These maps commute. A compatible
family of integer residues plus a real D represents
a group element by adding D at every modulus. The
real projection modulo one will be called \(\theta\),
represented in \([0,1)\), and subtracting \(\theta\)
gives a compatible family of integer residues. We
call the dyadic part of that family its carry Z.
The pair \((\theta,Z)\) gives the entire projection
onto the inverse limit over powers of two.

For a probability \(\lambda\) on G invariant under
\([2]\) and \([3]\), suppose the stationary ternary
digit law of \(\theta\) gives zero mass to components
of entropy rate zero. Then \(\lambda\) is Haar.

Indeed under \([3]\) the carry is updated by three
times itself plus the first trit. The terminating
expansion ending in zeros is used at ties. Apply
[ALTERNATING §2](ALTERNATING.md) on ergodic components
of the law of the digits and carry, using that their
base projections give the base ergodic decomposition.
By concavity and bounded convergence we obtain
\[
                   H(Z\bmod2^m)=m\log2-o(m).
\]
Under \([2]\) the carry is updated by twice itself
plus the first binary fractional digit. After m updates
its residue modulo \(2^m\) is exactly
\(\lfloor2^m\theta\rfloor\) from the original point.
By invariance the binary digit process of \(\theta\)
is stationary with full entropy rate, so it has the
fair iid law. In particular \(\theta\) is uniform.

At a modulus M, the projected measure on
\(\mathbb R/M\mathbb Z\) is then dominated by M times
the uniform probability, by projecting further to
\(\mathbb R/\mathbb Z\). Its invariance under \([3]\)
forces it to be uniform. Indeed the nonzero Fourier
coefficients are unchanged on multiplying the index
by three and tend to zero at infinity by absolute
continuity. This at all M proves the claim.

For later use, Haar measure on G is ergodic under
\([3^a]\) for each integer \(a\ge1\). In fact the same
Fourier argument shows that every invariant probability
dominated by a constant times Haar is Haar, which also
excludes any nontrivial splitting into invariant parts.

## 3. The stationary state and the future at a cut

Take a two-sided empirical limit of the bits and
simultaneous integer residues \(X_i\) at **all** moduli.
The compact factors here are countable products of
finite sets. This limit is stationary, has base \(\eta\),
and satisfies
\[
                    2 X_{i+1}=3^{E_i}X_i+E_i .
\]
Set \(Y_i=X_i+D_i\in G\), with \(D_i\) from
[CORRECTION](CORRECTION.md). The joint empirical laws
including the real displacement give exactly this
extension in G. Indeed by CORRECTION §6 the displacement
can be replaced by a fixed initial truncation with
arbitrarily small error in probability, uniformly
in the limiting procedure. We have the exact law
\[
                         [2]Y_{i+1}=[3^{E_i}]Y_i .              \tag{4}
\]

We will need the conditional law of \(Y_i\) given
the whole bit tape to depend only on the future
starting at i. In this assertion one should first
**omit the powers of three** from G and from the
integer residues. The dyadic residues of \(X_i\)
are already determined by that future, by the parity
bijection. At moduli prime to six use the conditional
independence argument of
[AUXILIARY §2](AUXILIARY.md), which uses only
stationarity. The Chinese remainder theorem gives
the full assertion at moduli prime to three.
The real part \(D_i\) is itself a future function.
In particular this also holds after subtracting
any earlier real translation specified by the bits.

When comparing two such conditional laws after
multiplication by high powers of three, the omitted
prime causes no difficulty. To test modulus
\(M=3^v M'\), \(3\nmid M'\), the value of \([3^k]Y\)
modulo M for \(k\ge v\) is recovered from Y modulo
\(M'\) by a well-defined multiplication.

## 4. Limits with a grade shift symmetry

For the moment fix the stationary state of §3. Take
either the distribution of
\[
                            (\omega,[3^k]Y_0)                   \tag{5}
\]
along a sequence \(k\to\infty\), or the average of
these distributions on \(r\le k<r+K\) with
\(K\to\infty\) and r arbitrary. Here \(\omega\) is
the two-sided bit tape. Pass to any weak limit and
write \(\lambda_\omega\) for its conditional law in G
given the tape.

Suppose for a fixed \(a\ge1\) that
\[
                  [3^a]_*\lambda_\omega=\lambda_\omega
                                                       \quad\text{a.s.}  \tag{6}
\]
In the averaged case this always holds with \(a=1\),
by telescoping and continuity. We claim that in either
case (6) implies that almost surely \(\lambda_\omega\)
is Haar.

By (4) and stationarity the conditional laws in the
limit satisfy
\[
                 [2]_*\lambda_{\sigma\omega}
                            =[3^{E_0}]_*\lambda_\omega.         \tag{7}
\]
Indeed the equality of joint laws tested against the
base tape passes to weak limits, since the shift is
invertible and \(E_0\) is continuous. Average each
\(\lambda_\omega\) under \([3^j]\) for \(0\le j<a\),
writing \(\bar\lambda_\omega\) for the result. By
(6) this is \([3]\)-invariant, and by (7)
\([2]_*\bar\lambda_{\sigma\omega}=\bar\lambda_\omega\).
The marginal \(\bar\lambda=\int\bar\lambda_\omega\,d\eta\)
is therefore invariant under both \([2]\) and \([3]\).

Its ternary digit law meets the condition of §2.
To see this, the real projections in (5) use exactly
the trit tails of \(D_0\). By
[TRIT_TAILS (5)](TRIT_TAILS.md) their laws have a
uniform bound tending to zero on the probability of
any prescribed q-trit cylinder as \(q\to\infty\).
The bound passes to show that any weak limit on the
circle is nonatomic, by covering a neighborhood of a
point by at most three adjacent q-cylinders. Thus
fixed trit cylinder tests pass to the limit as well.
Predictions using any l preceding digits and any q
next digits have the same uniform upper bound from
TRIT_TAILS (5), since the tests can use the trits
starting at the observed position and predict at
position l from there. These bounds persist under
the finite averaging over j. As the projected law
of \(\bar\lambda\) is stationary in trits, the argument
of TRIT_TAILS §3 shows that it gives zero mass to
entropy-zero components.

It follows by §2 that \(\bar\lambda\) is Haar. The
unaveraged marginal \(\int\lambda_\omega\,d\eta\)
is dominated by a times Haar and is invariant under
\([3^a]\), so it too is Haar. Finally, (6) expresses
an ergodic probability as a mixture of invariant
probabilities. These must be Haar almost surely.
For a direct check, restrict the base to any
positive-probability set and average the conditional
laws on it. This again gives an invariant measure
dominated by a constant times Haar. A countable
determining family of tests suffices for the
almost-sure conclusion.

## 5. Moving a count change arbitrarily far away

Assume (2). There are two distinct words u,v of
length b, with v having \(a\ge1\) more ones, such
that both conditional probabilities given the
exterior are at least some \(\delta>0\) on a set
of exteriors of positive probability. Use that
set and word u to define the event A. For each
\(j\ge0\) write \(A_j=\sigma^{-j}A\). On \(A_j\)
replace u by v at positions j through \(j+b-1\)
to define \(S_j\omega\). The image of the restricted
measure \(\eta|_{A_j}\) has density at most
\(1/\delta\) with respect to \(\eta\), by conditioning
on the exterior.

At date \(n=j+b\) the two futures coincide. By §3
the conditional laws of \(Y_n\) at all moduli prime
to three coincide. This holds for almost every
\(\omega\in A_j\), since the bounded density just
noted lets us use almost-sure identities after the
replacement. Iterating (4) gives
\[
                  [3^{Q_n}]Y_0=[2^n]Y_n .
\]
Thus at every fixed modulus M, for all sufficiently
large k, the conditional law of \([3^k]Y_0\) at
\(\omega\in A_j\) is the conditional law of
\([3^{k+a}]Y_0\) at \(S_j\omega\). Indeed
\(k\ge n+v_3(M)\) suffices, as the two residual
multipliers are \(3^{k-Q_n}2^n\).

In the individual-grade limit of §4 we therefore have
\[
                   \lambda_\omega=[3^a]_*\lambda_{S_j\omega}
                                  \quad\text{a.s. on }A_j.      \tag{8}
\]
For detail, weak convergence of the joint laws with
fixed base \(\eta\) permits tests of a continuous
function on a finite circle against any bounded
measurable base function, by approximation in
\(L^1(\eta)\). On the right one first changes
variables by the replacement, using its bounded
density and its measurable inverse on the image.
This proves (8) for a countable determining family
of functions.

For any bounded measurable function g of the tape,
\[
          \int_{A_j}|g(S_j\omega)-g(\omega)|\,d\eta
                                      \longrightarrow 0 .       \tag{9}
\]
Indeed approximate g in \(L^1\) by a finite-window
function. Such a function is unchanged for large j
and the two approximation costs are controlled
uniformly by the density bound.

Take g to be the integral of a continuous test F
against \([3^a]_*\lambda_\omega\). By (8)–(9),
\[
   \int_{A_j}
       \left|\int F\,d\lambda_\omega-
              \int F\,d([3^a]_*\lambda_\omega)\right|d\eta
                                              \longrightarrow0 .
\]
The integrand is independent of j. By ergodicity
the Cesàro mean of \(1_{A_j}\) converges almost surely
to \(\eta(A)>0\). Bounded convergence makes this
integrand zero almost surely. Varying F gives (6),
which completes the argument for the stationary state.

## 6. Returning to the order of limits

In (1) and (3) the stationary extensions obtained by
the inner limit over dates can at first depend on
the chosen grade or grade window. To make the above
proof uniform over this choice we use a simple
reduction.

Fix a positive integer M and write \(M=3^v M'\)
with \(3\nmid M'\). For grades \(k\ge v\) all the
tests modulo M use only the integer state modulo
\(M'\) and the real D. For two stationary extensions
of our fixed ergodic bit law to residue states modulo
\(M'\), their joint bit-residue distributions lie
in a **fixed finite-dimensional simplex**. To check
this, the power-of-two part is determined by the
future. On the remaining modulus J prime to six,
the skew shift is invertible on the tape times the
J states. The product of \(\eta\) with the uniform
law on J is stationary. Every extension with that
base is dominated by J times this product.

The latter product has at most J ergodic components.
Indeed an invariant set has a section size over the
base unchanged by the base shift, since the fibres
are permuted. Almost surely this size is a constant
integer by ergodicity. There are at most J disjoint
invariant sets of positive measure. Splitting until
no further splitting is possible gives at most J
ergodic restrictions. The density of any invariant
extension is invariant under the invertible skew
shift, hence constant on each restriction. This
proves the finite-simplex assertion.

For each ergodic restriction, all arguments of §§3–5
apply directly at moduli prime to three if one includes
only the chosen odd modulus J and all dyadic levels.
More explicitly use the inverse limit of circles of
length \(2^lJ\), \(l\ge0\), in place of G. The same
proofs of §§2–5 hold unchanged there, with no need
to strip factors of three inside them. Testing
\([3^k]Y_0\) modulo M uses \([3^{k-v}]Y_0\) modulo
\(M'\), by the identification in §3. Since there
are only finitely many restrictions, convergence
is uniform in their mixtures, both for individual
grades under (2) and for moving intervals. A bounded
number of discarded initial grades costs \(O(1/K)\)
in (1).

Finally any subsequential limit of a fixed finite
collection of grade tests over dates is evaluated in
one such stationary extension by §3. The uniform
bounds for the mixtures therefore prove exactly
(1) and (3). The same argument accommodates further
fixed tests of the real displacement by approximation
with finite parity windows in \(L^1\). We make no
claim about grades growing with N inside the date
limit.
