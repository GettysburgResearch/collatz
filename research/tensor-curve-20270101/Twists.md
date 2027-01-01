# A squarefree coordinate on each separated arm

**Explore · PROPOSED, conditional.** We combine a power bound on
shared factors, the earlier OpenAI moving-form theorem, and the
new reciprocity and zero preprints. The resulting signs use **only
one random prime**. There is no further random character and one of
the two signs is the ordinary Legendre symbol of the state itself.

Use the odd-map grids, dates and parameter $U$ of
[Forecast](Forecast.md). In particular an escape is always from
a fixed positive ordinary launch. The prime sampling below is a
separate experiment after choosing the date. It does not sample
parities or assert independence from a prime chosen adversarially.

## 1. Rank modulo every power

Assume the [moving binary forms theorem, $K=\mathbb Q$][abc],
with fixed degree and tolerance one half. We have not audited
this theorem. Compare [PR 237, Norms][norms] for a related use
at visits in a common size range. Here the arms can have quite
different sizes.

Use the components from Forecast §4. Outside $o(1)$ of the dates,
retaining one representative from **each** component gives a list
whose prime valuation matrix has a square minor of determinant one,
even after deleting $S\cup P$. Consequently the conclusions F1
and F2 hold for independence modulo **every integer** $l\ge2$
simultaneously. For the endpoint this means its vector cannot be
expressed as a combination of the remaining sites modulo $l$.
There need be no private prime at the smallest site of a grid.

Here is the required one-column bound. Write
$\operatorname{rad}(z)=\prod_{p\mid z}p$. On any arm, the
fraction of sites $z$ with
$$
                    \log\operatorname{rad}(z)<.8\log z          \tag{1}
$$
is $O(1/U)$, with a constant depending on the moving-form input.
Suppose 16 such sites occur in a window of total gap at most
$\epsilon U$, with $\epsilon$ a small fixed constant. Use the
first of these sites as the start $X$ and the 16 offsets
$t$ from it, including zero. Form
$$
                  F(U_1,V)=V\prod_t(3^t U_1+C_t V)
$$
with the offsets of Pencils. The factors are distinct by the
strict movement of the centers. The log coefficient height is
$O(1+\epsilon U)$ with an absolute implied constant. At $(X:1)$
any prime meeting the divisor divides some $2^{A_t}x_t$, since
one may first divide out the content. The moving-form inequality
therefore gives
$$
 (17-2-.5)\log X
        \le \log 2+\sum_t\log\operatorname{rad}(x_t)
                               +O(1+\epsilon U).
$$
The sum is at most $12.8\log X+O(\epsilon U)$ by (1), impossible
for sufficiently small $\epsilon$ and then large $U$. Counting
successive windows of 16 offending dates by the gap budget as
in Pencils bounds their number by $15+O(N/U)$. This proves the
assertion. There are only $O_d(U^{1/25})$ sites in any grid in
use, so a union bound suffices.

For an integer $z$ passing this bound, primes occurring to the
**first power** carry at least $.6\log z$, since $e\le2(e-1)$
for $e\ge2$. Order the representatives by increasing size.
At a given site $z$, the first-power primes it shares with an
earlier representative $y$ contribute at most
$J(y,z)\log z$, since $\log y<\log z$. Thus summing over earlier
sites costs at most $o(\log z)$ by Forecast §3. The deleted primes
also cost $o(\log z)$ by Forecast §4. Choose one remaining
first-power prime absent from all earlier sites. The resulting
rows are upper triangular with unit diagonal. Other members
of each component have the same valuations outside $P$.
This proves the assertions, including for an endpoint which is
alone in its component within the prediction grid.

## 2. The distribution for an arbitrary list

Take distinct $x_1,\ldots,x_m>0$, units at three. Put
$L=1+\sum_i\log(2x_i)$. Use the one-prime law and elliptic signs
$b_p(x)$ from [Signs](Signs.md) and put
$\epsilon_p(x)=(x/p)$, using $+1$ at two and at prime divisors
of $x$. Write
$$
 \mathcal H=\{(\epsilon_i)\in\{\pm1\}^m:
          \textstyle\prod_{i\in B}\epsilon_i=1
          \text{ whenever }\prod_{i\in B}x_i\text{ is a square}\}.
$$
Use the assumptions of [Curves C2](Curves.md), including
the zero assertion for nontrivial quadratic Dirichlet characters.
For any $A>0$ and integer $k\ge m$, the joint law of all $2m$
signs is within $O_{A,w}(2^{-Ak})$ in total variation of
$$
              \operatorname{Unif}(\{0,1\}^m)
                   \otimes\operatorname{Unif}(\mathcal H)        \tag{2}
$$
at every prime scale $P_{\rm scale}\ge 2^{C_A k}L^4$ for
sufficiently large $C_A$. Here the prime scale has no connection
to the deleted set of primes in §1. This assertion for a given
list uses no moving-form estimate.

For the proof, Fourier expand the second set of signs on
$\{\pm1\}^m$. Off primes dividing $2\prod_i x_i$, each Fourier
character is the quadratic character of $a=\prod_{i\in B}x_i$,
of conductor at most $4a$, trivial precisely for a square.
The excluded primes cost $O_w(L/P_{\rm scale})$. For each twist
the polynomial estimate of Curves §§2–4 holds with the same order
of error. Indeed tensor the representation there with the quadratic
character. Irreducibility is preserved by a one-dimensional twist,
the additional log conductor is at most the rank times
$\log(4a)$ by the same ramification bound, the gamma shifts
change parity at most, and the centered representation remains
self-dual. In degree zero a nonsquare uses the usual nonprincipal
Dirichlet completion with the same explicit formula. At the
trivial character and degree zero alone the main term is one.
For primes discarded by the displayed models the error bound
of Curves applies unchanged, by absolute values.

Apply the sparse expansion of Signs §1 to each elliptic word.
For a nontrivial twist the retained polynomial has zero main
term. Its remainder is bounded in absolute value by the same
**untwisted** positive polynomials, since the character has
modulus at most one. For a square one recovers the ordinary
estimate there. The main Fourier coefficients are therefore
$2^{-m}$ on square subsets and zero elsewhere, as in (2) by
orthogonality. Use the error exponent $A+4$ in Signs and then
increase $C_A$ to absorb the analytic error. Inversion and
summing over at most $4^m$ words proves (2).

## 3. Consequence for the orbit

At all dates in §1's conclusion the Legendre signs at one
representative per component in (2) are independent fair signs,
since the square classes are independent. At F1's exposed
dates the sign of $x_i$ is fair even given **all** the other
Legendre signs in the prediction grid and all its elliptic signs
in the model (2). In the actual prime experiment any Boolean
predictor using those signs has success probability at most
$1/2+O_{A,w}(2^{-Ak})$. The same prime can therefore test the
arithmetic of a state and the associated elliptic curve on the
whole grid. The estimate concerns the distribution over primes.
It does not imply that a fixed integer follows a random branch
or that a large orbit is impossible.

[abc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L166-L201
[norms]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/cycles/NORMS.md
