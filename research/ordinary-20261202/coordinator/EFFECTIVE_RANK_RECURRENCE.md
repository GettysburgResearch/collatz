# An effective test for a zero interval of a sparse rank difference

Let \(p\ge2^{12000}\), \(l=\log_2p\) and \(W=\lfloor p/l^6\rfloor\). Let \(Y_0,\ldots,Y_{p-1}\) be integers with \(|Y_r|\le p^6\). Suppose that, for some \(L>0\),
\[
             |Y_r/L-2^{r/p}|<2^{-5100}\quad(0\le r<p).
\]
No nonzero integer polynomial \(P\) of degree at most \(W\), with at most eight nonzero coefficients of magnitude at most four, can annihilate a consecutive string of these labels of length \(N\ge p/2000\). Here annihilation means \(P(E)Y_r=0\) on every translate of its support inside the string, and \(E\) advances one rank. This is an effective specialization of the [earlier sparse-rank recurrence proof](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/SPARSE_RANK_RECURRENCES.md). It allows actual height and period certificates to be joined at a prescribed finite threshold. It invokes the published Voutier and Mann theorems.

## Effective denominators in the finite generating series

Delete any leading monomial of \(P\) and translate the string accordingly. Under the definition by translates of the support its length is preserved: translate the starting indices in the equations so that the leftmost summand is at the first index of the given string. The effective degree is \(w\le W\); the monomial case follows since all labels are positive. Write \(D(T)=T^w P(1/T)\) for the reversed polynomial after this normalization and \(S(T)=\sum_{j<N}Y_{r_0+j}T^j\). Cancellation of all interior coefficients gives
\[
             D S=U+T^N V,\qquad \deg U,\deg V<w.
\]
Put \(G=\gcd(D,U,V)\) over the rationals and \(D_0=D/G\). If either boundary polynomial vanishes identically, divisibility and \(D(0)\ne0\) imply \(D_0\) is constant. Otherwise, any root \(\lambda\) of \(D_0\) has common order \(e\) in \(U,V\), strictly less than its multiplicity in \(D\). A nonzero root of a polynomial with at most eight monomials has multiplicity at most seven, by the Vandermonde determinant on the distinct exponents. Differentiation at order \(e\) gives \(\lambda^N=-U^{(e)}(\lambda)/V^{(e)}(\lambda)\), with nonzero denominator and numerator.

The sums of the absolute coefficients of these derivative polynomials are at most \(32w^{e+1}p^6\le p^{15}\). The elementary projective height bound for a rational function of degree at most \(w\) with these integer coefficients is \(h(-U^{(e)}(\lambda)/V^{(e)}(\lambda))\le w h(\lambda)+15\ln p\): bound both homogeneous evaluations in each local norm, and use integrality at the finite places. With \(d=[\mathbb Q(\lambda):\mathbb Q]\le w\) this implies
\[
 d h(\lambda)\le\frac{15W\ln p}{N-W}<\frac{60000}{l^5}.
\]
For a nonzero number that is not a root of unity, Voutier's explicit bound gives \(d h(\lambda)>\tfrac14(\ln\ln d/\ln d)^3\) for \(d\ge3\). At \(d\ge16\) this exceeds \(1/(4l^3)\). At \(3\le d<16\), use \(\ln\ln3>0.09\) and \(\ln16<3\). For degree one the Mahler measure of a nonzero non-root of unity is at least two. In degree two a primitive polynomial with leading or constant coefficient of magnitude at least two also has measure at least two. Otherwise it is a monic quadratic unit up to sign. Nonreal roots then have modulus one and integer trace in \(\{-1,0,1\}\), hence are roots of unity. A real quadratic unit of norm minus one and nonzero trace has house at least \((1+\sqrt5)/2\); a real quadratic unit of norm one with absolute trace at least three has a larger house. The remaining integer traces yield roots of unity or reducibility. In every degree the nontorsion lower bound exceeds \(60000/l^5\). Hence all roots of \(D_0\) are roots of unity. [Voutier, 1996, main theorem](https://arxiv.org/abs/1211.3110)

## Amplifying the possible torsion strides

Let \(J\) be the exponents of \(D\). At each effective root of unity choose an irredundant vanishing subsum of \(D(\lambda)\). Mann's theorem implies that the order of any ratio of roots of unity in this subsum divides the product of primes up to eight, namely 210. It follows that \(D_0\) divides the product of \((T^{210|i-j|}-1)^7\) over distinct unordered pairs of exponents in \(J\). This handles all roots at once and includes their multiplicities. There are at most 196 factors counting repetitions. [Mann, 1965](https://doi.org/10.1112/S0025579300005210)

For each stride \(a=210|i-j|\), choose \(a'=a\lfloor p/(2^{21}a)\rfloor\). Since \(210W<p/2^{22}\),
\[
             p/2^{22}\le a'\le p/2^{21}.
\]
The product \(F\) of the corresponding \(T^{a'}-1\) is still divisible by \(D_0\), and \(W+\deg F<N/2\). Dividing the generating identity by \(G\) and multiplying by \(F/D_0\) shows that the coefficient of \(F S\) at \(t=\lfloor 2N/3\rfloor\) vanishes: the initial boundary polynomial has degree below \(W+\deg F\) and the terminal boundary starts at \(N\). On replacing each label in this coefficient by its geometric main term divided by \(L\), its absolute value becomes
\[
 2^{(r_0+t)/p}\prod_{a'}(1-2^{-a'/p})\ge 2^{-24\cdot196}.
\]
Indeed \(1-2^{-x}\ge x/2\) on \([0,1]\). The absolute replacement error is at most \(2^{196-5100}\), strictly smaller. This contradicts vanishing. An empty product, or a constant \(D_0\), causes no problem.

For orientation, a positive ordinary cycle of odd width at most \(3.3\) admits such accuracy in the large-height regime used in the [physical spread argument](EVERY_CYCLE_ODD_SPREAD.md). At most three consecutive raw odd inputs are possible since four would give a ratio of at least \((3/2)^3>3.3\) between the first and last odd inputs. At most two consecutive even inputs are possible since every native gap is at most three. Among four-bit blocks, 0000, 0001, 1000 and 1111 are therefore absent. At \(s\ge2^{65536}\) and \(b=\lceil\log_{16}(4s)\rceil\), the residue argument gives \(p\le12^b<48s^{9/10}\). Consequently \(p/s<2^{-6500}\). Take \(L=Z_0\) as the geometric scale after constructing the two-grade chart. Then \(|(\log_2 Z_r-\log_2 Z_0)-r/p|<p/(2s)\) by transitivity as before. The logarithm bound gives \(s<2p^{5.055}\), enough for \(p\ge2^{12000}\) and \(|Z_r|\le p^6\). The lemma makes no assertion that a particular four-sum difference has a zero interval. That is a separate dynamical condition.
