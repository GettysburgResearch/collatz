# Short rows, prime cubes and joint Collatz trajectories

**Proposed written theorem, conditional on the linked proofs.**
We use [ALL_FREQUENCIES](ALL_FREQUENCIES.md), which in turn
uses [Lichtman's proof for polynomial twins](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
This passage from two primes to many uses one short difference
and two unrestricted directions. In particular all eight
vertices of an additive cube are covered. For ternary digit
addresses it combines with the carry and tensor arguments in
[TENSORS](TENSORS.md).

Let $q=p^a$ be fixed with p odd,
$\log_2 q\ge1440$ and $\sqrt q>1200ep$.
Use $V_n=\mathbb F_q[T]_{<n}$. For a uniform
$x\in V_n^d$ put
$$
         F_i(x)=T^n+b_i+L_i(x),\quad b_i\in V_n,\quad
                                      1\le i\le k,                 \tag{1}
$$
where the $L_i$ are nonzero linear forms over $\mathbb F_q$.
Fix d and k, allowing arbitrary translations depending on n.
Require the following standard complexity condition. For
each i the other indices admit a partition into three classes
(possibly empty) such that none of the classes spans $L_i$.
In particular any two forms are independent. Assume the
system is locally admissible, meaning $\prod_i F_i(x)$ can
be nonzero modulo each irreducible P. Put
$$
  \mathfrak S=\prod_P (1-|P|^{-1})^{-k}
      \Pr_{x\bmod P}\{\forall i,\ F_i(x)\ne0\bmod P\}.
$$
The product is bounded above and below away from zero
uniformly in the translations. Indeed outside bounded degree
the factors are $1+O_k(|P|^{-2})$ by pairwise independence,
and the finitely many others have a positive lower bound by
admissibility.

### Conclusions

* For $w(F)=n\mathbf1_{\{F\ \mathrm{irreducible}\}}$, any
  $1\le m\le n/4$, and any test B bounded by one depending on
  **all coefficients of x in positions m through $n-1$**,
  $$
   \left|\mathbb E_x B(x)\prod_i w(F_i(x))
                           -\mathfrak S\,\mathbb E_x B(x)\right|
                   \ll_{q,k,d} n^{C}q^{-c m}.                      \tag{2}
  $$
  Here $c>0$ and C depend only on the indicated parameters.
  In particular there is an exponential error in n for the
  unmarked prime count by taking $m=\lfloor n/4\rfloor$.
  After conditioning on simultaneous primality one can reveal
  all but $C_A\log n$ low coefficients of each input at total
  variation cost $O(n^{-A})$ for any prescribed A, with $C_A$
  sufficiently large. This includes arbitrary tests correlating
  the different rows.
* Read any monic F as the positive integer X of
  [SIEVE](SIEVE.md), using any fixed ordering of $\mathbb F_q$
  starting with zero. Write T also for the shortcut on integers,
  and $Q_K$ for the count of odd departures through K steps.
  For $K=\lfloor c_{q,k} n/\log(2n)\rfloor$, with sufficiently
  small positive constant, the **joint** law of
  $$
          \left((Q_K(X(F_i)),T^K X(F_i))\right)_{i=1}^k
  $$
  changes by $O_{q,k,d}(\log(2n)/\sqrt n)$ in total variation
  when conditioned on all k polynomials being prime. The
  comparison includes any observation of their whole subsequent
  trajectories.
* For $p=3$, read each digit in a fixed ternary basis, ordered
  as in [TRIANGLE](TRIANGLE.md). Under the same simultaneous
  conditioning the k **ordinary component labels** converge in
  total variation to k independent labels distributed according
  to ordinary natural densities. This uses the same density
  input as [DIGITAL](DIGITAL.md). It allows a single component
  of density one.

For example take the eight forms
$L_\epsilon=x_0+\epsilon_1 x_1+\epsilon_2 x_2+\epsilon_3 x_3$,
$\epsilon\in\{0,1\}^3$. Group the other vertices by the first
coordinate that differs from the selected vertex. Each class lies
in a linear hyperplane excluding the selected form. Admissibility
holds by the union bound as $q>8$. If the component densities
are $(p_C)$, the probability all eight prime addresses have
intersecting forward trajectories tends to $\sum_C p_C^8$.
Using positivity as in TRIANGLE, the limit equals one precisely
if every positive integer reaches one. Its value is not determined
here. The prime result does not cover a prescribed list of parallel
translates.

## 1. Removing one weight

Put $R=\lfloor\delta m\rfloor$ for a sufficiently small positive
constant $\delta$ depending only on q and k. Require
$kR\le m$ and [ALL_FREQUENCIES (8)](ALL_FREQUENCIES.md).
Bounded m can be absorbed in (2). Replace w by $\nu_R$ from
that note one index at a time. At the selected index i the
difference is $g=w-\nu_R$. Every other function has all fixed
absolute moments bounded by powers of n on a uniform input by
(10) there. We may truncate these functions at height $q^{\eta m}$
for any sufficiently small fixed $\eta>0$ at cost
$O(n^{C}q^{-\eta m})$. Indeed dominate each discarded factor
by $q^{-\eta m}$ times its square and apply Hölder on x,
using the uniform marginal of every form.

Here is the averaging inequality for other functions bounded
by one. For each of the three classes choose
$e_j\in\mathbb F_q^d$ annihilated by its forms and satisfying
$L_i(e_j)=1$, by the nonspan condition. The first direction
$e_1 h$ is used only for $h\in V_m$, so B is unchanged. Average
the product along each coset of $e_1 V_m$, remove B and the
first class by Cauchy–Schwarz, then expand the square. The
squared absolute correlation is at most
$$
 \mathbb E_{h\in V_m}\left|
   \mathbb E_x g(F_i(x))\overline{g(F_i(x)+h)}
                         \prod_{j=2,3} B_{j,h}(x)\right|.           \tag{3}
$$
Each $B_{j,h}$ is a product of bounded factors from that class
and their conjugates shifted by $e_1 h$, hence invariant along
$e_j V_n$. For fixed h the absolute inner average is bounded by
$\|g\,g_h\|_{U^2}$ on $M_n$, since g is real. Indeed using
$e_2 V_n$ and $e_3 V_n$ in turn in the same coset inequality
bounds its fourth power by the uniform parallelogram average
of $g\,g_h$. The two new increments are independent uniform
elements of $V_n$ and $F_i(x)$ is uniform. Linear independence
of the three chosen directions is unnecessary.

For $h\ne0$ the Fourier bound (7) of ALL_FREQUENCIES gives
$$
        \|g\,g_h\|_{U^2}^4
            \le\|\widehat{g\,g_h}\|_\infty^2
                            \mathbb E_F |g(F)g(F+h)|^2
            \ll n^{C}q^{-c_1 m}
$$
with $c_1>0$, by $\omega(h)=o(m)$ uniformly and the fourth
moment bound there. The zero shift costs a polynomial in n
times $q^{-m}$ in (3). Undo truncation and rescaling, choosing
$\eta$ so that the power saving survives
$q^{(k-1)\eta m}$. This proves the required error for each
replacement.

## 2. The short sums on a fixed row

Conditional on the high row of x, its low part is uniform on
$V_m^d$. Expand every $\nu_R$ using (6) of ALL_FREQUENCIES.
For every choice of the k squarefree conductors the degree of
their lcm is at most $kR\le m$. Hence the average of the product
of the corresponding terms is exactly the CRT average, independent
of the high row.

For clarity the generating series in k degree variables has
at P the factor
$$
   \mathbb E_{x\bmod P}\prod_{i=1}^k
     \left(1+z_i^{\deg P}
           \frac{1-|P|\mathbf1_{P\mid F_i(x)}}{|P|-1}\right).
$$
A coefficient with one selected index is zero. With two or
more selected indices it is $O_k(|P|^{-2})$ before the degree
variables are inserted. Expand each selected numerator.
A subset of size zero or one in that expansion gives the
bound by the denominators and its exact probability. Any
larger subset has probability at most $|P|^{-2}$ by pairwise
independence. Thus the product converges absolutely and is
bounded on $|z_i|\le q^{1/(2k)}$. At $z_i=1$ for all i it is
$\mathfrak S$. Truncating each degree at R costs
$O_{q,k}(q^{-R/(2k)})$ by the geometric series bound for
coefficients. This proves (2).

## 3. Reading the actual joint futures

Take $m=\lceil C_2\log_q(2n)\rceil$ with $C_2$ large enough
for an $O(n^{-2})$ error in (2). Write $H_i$ for $F_i$ with
its low m coefficients set to zero. Its entire value is known
from the high row of x. On fixing the low m coefficients of
$F_i$, the difference $X(H_i)-X(F_i)$ is fixed and of absolute
value less than $q^m$. By the counted merger input and residue
lift in [README, proof](README.md#proof), a fraction at most
$O_q(\sqrt{(m+1)/K})$ of the residues $X(F_i)\bmod 2^K$
can fail to give identical counted endpoints for this pair.

We check the upper estimate after conditioning on primes. Given
the fixed low coefficients of $F_i$ and any residue r, we have
$$
 \Pr\left(X(F_i)\equiv r\bmod2^K,\ \text{all } F_j
                         \text{ irreducible}\right)
                   \ll_{q,k} 2^{-K}n^{-k}.                         \tag{4}
$$
To see this, make an invertible change of the d polynomial
coordinates, with a translation, so that the first is $F_i-T^n$.
The remaining coordinates are independent uniform. For any
monic D prime to T of degree at most $n/8$, the probability of
any residue of all coordinates modulo D jointly with the
dyadic residue is
$$
              2^{-K}|D|^{-d}(1+O_{q,k}(n^{-B})),
                    \qquad B=4k+5,
$$
by [SIEVE (2)](SIEVE.md) on the first variable and exact
uniformity on the others. Here the constant in K is chosen
for this B. Use at each $P\ne T$ the forbidden union
$\bigcup_j\{F_j=0\bmod P\}$ in d variables. Its probability
$g(P)=k/|P|+O_k(|P|^{-2})$ is below one by admissibility and
at most $k/|P|$. The proof of the upper sieve in SIEVE applies
verbatim to these local sets, since the residue estimate sums
over their CRT products with the same relative error. More
explicitly, truncating at $z=\lfloor n/16\rfloor$ gives
weights of modulus at most one, main upper bound
$$
     2^{-K}\left(
      \sum_{\substack{D\ {\rm squarefree},\ T\nmid D\\\deg D\le z}}
           \prod_{P\mid D}\frac{g(P)}{1-g(P)}\right)^{-1},
$$
and error at most
$O_{q,k}(2^{-K} n^{-B}\prod_{\deg P\le z}(1+3k/|P|))$.
The sum is $\gg_{q,k}n^k$ by independent inclusion of factors
up to degree $\lfloor z/(2k)\rfloor$ as in SIEVE, and the
product in the error is $O_{q,k}(n^{3k})$. Thus the sieve error
is $O_{q,k}(2^{-K}n^{-k-5})$, proving (4).

Sum (4) over the bad residues and then average over the low
coefficients with their original probabilities. The probability
of all prime tests is $\gg n^{-k}$ by (2), giving replacement
cost $O_{q,k}(\sqrt{(m+1)/K})$ on each arm. The same holds
without conditioning by SIEVE (2) with $D=1$. The replaced
observations are tests on the high row alone. Apply (2) between
the two replacements and sum over the fixed number of arms.
This proves the claimed total variation bound. In particular
(4) was used before conditioning jointly on the prime tests
and the low coefficients, which could have zero probability.

## 4. Independent labels for $p=3$

Removing all prime tests now costs $o(1)$ for actual component
labels, since they can be read from the endpoints at K. For
the unconditioned law test the product of k specified component
indicators, expanding each at its ordinary mean. In any term
with a centered factor, apply the three coset inequalities of
§1 with **all three** increments in $V_n$. The absolute value
is bounded by the $U^3$ norm of that centered factor. The
ordering of the trits identifies the additive group of $V_n$
with $\mathbb F_3^{an}$, so [TENSORS (1)](TENSORS.md) makes
the bound $o(1)$. The other factors are bounded by one.
The resulting convergence for each specified tuple gives
total variation by retaining a finite set of labels of
arbitrarily large limiting mass, using the countable-density
input cited in DIGITAL. This argument needs no uniform rate
in the individual component or in TENSORS.

## 5. Checked portions

[Coset.lean](Coset.lean) proves the three averaging inequalities
over rational-valued functions given normalized linear averages,
translation invariance, Fubini, invariance of the coset average
and commutation of the directions. In particular
$\mathrm{TwinCoset.three}$ bounds the eighth power of the original
correlation by the cube average with a possibly different group
in each direction, as in §1 with a final application of Jensen.
No linear independence of translating directions is needed.
Lean 4.36 with Std and warnings as errors reports only propext,
Classical.choice and Quot.sound. The group instantiations,
Fourier bounds, sieves, cohomology arguments and asymptotics are
outside this formal check.

[check_systems.py](check_systems.py) checks the two descriptions
of the local Fourier factor on 662 character-shift pairs, 1,245
instances of the cleared leading-jet identity, and the cube
calculation on all 531,441 inputs for three free coefficients per
variable over the field of three elements. In the cube check
the divisor cutoff is one, so the total lcm degree is at most
three. The script uses this sharper bound in place of $kR$.
The direct and CRT sums after clearing denominators both equal
837,551,016. These small-field checks concern finite identities
and do not test the large-field saving.
