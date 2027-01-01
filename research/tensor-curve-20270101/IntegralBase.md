# Allowing all integral ordinary series in prime-shift equations

**Explore · PROPOSED, unconditional.** This strengthens
[Exponential E1](Exponential.md) and [PolynomialGrowth E2](PolynomialGrowth.md).
Use the field $K_{\mathbb C}$ of [Joint](Joint.md), generated
by the complex constants and the fraction field of
$\mathcal O[[t]]$, where $\mathcal O$ is the ring of **all**
algebraic integers. All derivatives here are in $t$. These are
formal statements. Coefficient series in the equation can have
zero analytic radius.

**E4.** Both E1 for the ordinary positive shortcut and E2 hold
with differential algebraicity taken over $K_{\mathbb C}$.
Moreover E2 holds for **any algebraic integer sequence**
$(a_n)$ with
$$
              \max_{\sigma}|\sigma a_n|\ll(n+1)^B
$$
over all conjugates, with no common number field assumed.
Rationality of the ordinary series means rationality as a function,
and the polynomials on residue classes can have algebraic coefficients.

Thus on an escape neither the exponential state series nor the
exponential parity series admits an algebraic differential equation
even with access to **both ordinary series**, the full ordinary
clock and every other integral ordinary series in the coefficients.
This does not assert joint independence between the exponential
series themselves.

## 1. Why the base field disappears

Suppose a differential equation holds. Clear the coefficient
denominators as in Joint §1 and then separate a basis of the
finitely many complex constants over $\overline{\mathbb Q}$.
Since the jets have algebraic coefficients this gives a nonzero
equation with coefficients in $\mathcal O[[t]]$. Take least
total degree among such equations, so some partial derivative
after evaluation is nonzero. Every divided entry is an algebraic
integer. At **every** place above $p$, $D^p$ kills every ordinary
series with algebraic integer coefficients on reduction in the
divided power ring. Indeed its entry at $n$ after the shift is
a multiple of $(n+p)!$. Thus the argument in Exponential §1
still gives $L(D^p F)=0$ at every such place.

The leading polynomial $P$ now has algebraic integer coefficients
after a fixed clearing. Its coefficients lie in a fixed number
field. Whenever $P(j)$ vanishes modulo a prime above $p$, the
nonzero integer polynomial
$$
                P_*(j)=\prod_{\sigma}(\sigma P)(j)
$$
vanishes modulo $p$, using the embeddings of that field.
Also $P_*(j)\ne0$ for all sufficiently large integer $j$.
Consequently all exceptional prime counts involving $P$ hold
with this norm polynomial. This argument applies to any other
series in the proof that has algebraic integer divided entries
and is differentially algebraic over the same field.

## 2. The ordinary states

Use Exponential §2 over $\overline{\mathbb Q}$ instead of
$\mathbb Q$. The coefficient sequences of the linear operator
need not be in a common number field. But the finitely many
rows used to lift the parameters involve only finitely many
algebraic numbers. Their nonzero pivots and obstruction constants
exclude only finitely many rational primes by taking norms.
Fix one place above each remaining prime. Lift the free parameters
integrally there and solve for the pivot variables. Once the
word has been chosen, the affine branch equations ensure
integrality of the continuation at that same place. The first
loss is controlled by $P_*$ and a discrepancy without loss
still requires the ordinary integer $2X_n+1$ to be divisible
by $p$. The arguments of Exponential §§3–5 therefore apply
unchanged, proving the assertion for E1.

## 3. Polynomially bounded conjugates

Use the space $V$ and module argument of PolynomialGrowth §§1–2
over $\overline{\mathbb Q}$. Clear a fixed multiplier in $Q$
to make all coefficients algebraic integers. In §3 there,
take a basis of each projected annihilator consisting of rows
of algebraic integers. Fix the window length as in that proof.
The finite initial elimination works **at every place** above
all sufficiently large primes, by excluding the norms of
finitely many pivots and denominators.

For any such annihilating row, let $\beta$ be its value on
the actual window. At each prime $p$ in the group it reduces
to zero at every place above $p$. In fact $\beta/p$ is an
algebraic integer, which is stronger when the field generated
by the entries is ramified. Here are details of that point.
Use congruences in $\mathcal O_{(p)}/p\mathcal O_{(p)}$ where
$\mathcal O_{(p)}$ inverts the rational integers prime to $p$.
Every fixed pivot which is a unit at every place above $p$
is invertible in this ring, by its field norm. Divided power
linearization uses only the binomial identity and is valid
modulo the ideal $(p)$ itself. Gaussian elimination therefore
lifts the finite initial vector modulo this ideal, and the
leading recursion gives the congruent truncation modulo the
same ideal. Applying the annihilator gives $\beta\in p\mathcal
O_{(p)}$. Away from $p$, $\beta/p$ is already integral. This
justifies divisibility by the rational prime itself.

If $\beta\ne0$ then $\beta/\prod p$ for the $m$ distinct primes
is a nonzero algebraic integer, some conjugate of which has
modulus at least one by the norm. But all conjugates of $\beta$
have size $O(M^B)$ for fixed window, contradicting $m>B$.
This proves exact vanishing without a degree bound on the entries.

The series $G=Q(D)F$ in PolynomialGrowth §3 has the same house
bound on its divided entries and is differentially algebraic
over $K_{\mathbb C}$, a differential field. In §4 discard primes
using the norm polynomial $P_{b,*}$. At any prime left in the
common interval the recursion is invertible modulo the full
ideal $(p)$ through relative index $H$. At the first possible
nonzero $b_n$ with $n\ge n_0$, every prime of the group outside
the divisors of $P_{b,*}(n)$ divides $b_n$ in $\mathcal O$ by
the same recursion. There are only boundedly many excluded
primes, while the product of the rest exceeds the house bound.
This proves the recurrence and hence rationality.

Lastly a rational series with algebraic entries has the finite
shift span over $\overline{\mathbb Q}$ by finite minors. A
recurrence and its initial values put all entries in one number
field $E$. Project the shifts injectively to their first $l$
coordinates and take the abelian group they generate inside
$\mathcal O_E^l$. This is free of finite rank. Its coordinate
sizes in any integral basis grow polynomially because the
archimedean embeddings of $E$ give an invertible real coordinate
map using real and imaginary parts at complex places. The same
holds in a basis of the subgroup. The shift is an endomorphism
of this subgroup with polynomially bounded matrix powers.
Now use the eigenvalue and Jordan argument of PolynomialGrowth
§5. This proves eventual quasipolynomiality and completes E4.

## 4. Finite complex alphabets

In fact for **any** fixed finite complex alphabet the exponential
series is differentially algebraic over $K_{\mathbb C}$ exactly
for eventually periodic words. Indeed clear the coefficient
denominators to get a nonzero relation with coefficients that
are finite sums of integral series times complex constants.
Generate a finitely generated algebra over $\overline{\mathbb Q}$
by those constants and the letters. Invert all nonzero differences
of distinct letters, and one nonzero coefficient of one monomial
of the relation at one degree in $t$. By the weak Nullstellensatz
this nonzero algebra has a specialization to
$\overline{\mathbb Q}$. Applying it to every coefficient preserves
the relation, keeps the polynomial nonzero and keeps the letters
distinct. Multiply all specialized letters by one integer to make
them algebraic integers. The resulting exponential series is
still differentially algebraic over $K_{\mathbb C}$. The finite
alphabet has bounded house, so E4 gives eventual quasipolynomiality,
hence eventual periodicity since the alphabet is finite. Distinct
specialized letters recover the original word.
