# Which fixed polynomials allow a global radical bound?

**Proposed conditional classification.** For the upper bound we
use the rational case of the
[moving binary forms theorem in the December 11 abc preprint](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L166-L201).
It is an unverified external input. The obstruction uses just
finite ordinary paths. This extends the argument of
[PR 235, MARKS](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/MARKS.md)
from the identity polynomial. It complements
[POLYNOMIALS](POLYNOMIALS.md) where the polynomial may change
with the scale and only dates in one size range are tested.

Use $2^{a_i}x_{i+1}=3x_i+1$ on positive odd integers.
Write $R(n)$ for the product of the distinct prime divisors
of $|n|$, with $R(0)=0$. All logs are binary.
A rational $\theta$ is called periodic here if some nonempty
word of positive integer exponents, applied by the affine maps
$U\mapsto(3U+1)/2^a$, sends $\theta$ back to itself.
We allow either sign. Indeed a fixed point of such a word is
$C/(2^A-3^t)$ with C its positive odd intercept, A its exponent
sum and t its length. It is an odd 2-adic unit, as are all
intermediate values by working backwards. Thus every division
in the word has exactly the prescribed exponent.

**Theorem.** Let f be a fixed squarefree integral polynomial
of degree $d\ge1$. The following are equivalent under the input above.

* No root of f is a periodic rational.
* For every $\delta>0$ and every finite positive odd trajectory,
  with a constant depending only on f and $\delta$,
  $$
     \boxed{\displaystyle
     \sum_{\substack{0\le i<N\\ R(f(x_i))\le x_i^{d-\delta}}}
                      \log x_i\ll_{f,\delta} N+\log x_0 .}          \tag{1}
  $$

For example every irreducible polynomial of degree at least two
passes the root test. The polynomial $U$ also passes since every
word has strictly positive intercept. Both $U-1$ and $U+1$ fail,
by the one-letter words 2 and 1 respectively. An exceptional
rational need not itself be a positive state.

## 1. Removing coincidences

Fix the polynomial with no periodic rational root. Start at
$X=x_0$ with $H=\log X$ large. Put
$$
   A_i=\sum_{j<i}a_j,\qquad
   C_i=\sum_{j<i}3^{i-1-j}2^{A_j},\qquad
               T_i(U)=(3^i U+C_i)2^{-A_i}.
$$
For each root $\alpha$ of f the pullbacks $T_i^{-1}\alpha$ are
all distinct. A repetition would make $\alpha$ fixed by the
intervening affine word, hence a periodic rational. A single
pullback point can therefore occur at at most d dates, one
per root. Given any list of at least $md^2$ dates one can
select m for which the pullback root sets are pairwise disjoint.
Greedily choosing a date eliminates at most $d^2$ entries at
each step.

Take $0<\delta<d$ and choose m with $m\delta>3$.
Suppose $md^2$ or more exceptional dates in (1) have $A_i\le cH$.
At all these dates $X^{1-c}\le x_i\le X^{1+c}$, so f does
not vanish there for large X and $c<1/2$. Choose m as above.
The homogeneous binary form
$$
           V\prod_i (2^{A_i}V)^d
                   f\left(\frac{3^i U+C_iV}{2^{A_i}V}\right)
$$
has degree $md+1$, is squarefree and has coefficient height
$O_{f,m}(1+cH)$, since $i\le A_i$. Its truncated count at
$(X:1)$ is at most $1+\sum_i\log R(f(x_i))$ in binary units.
Local removal of content can only reduce this count. Applying
the moving theorem at tolerance $1/2$ gives
$$
        (md-3/2)H\le m(d-\delta)(1+c)H+O_{f,m}(1+cH),
$$
impossible for c sufficiently small and X sufficiently large.
Larger $\delta$ follow by monotonicity.

Start the next window at the first unused date. For bounded X
process just one date at bounded cost. Otherwise each window
costs $O_{f,\delta}(H)$ and if nonterminal consumes more than
$cH$ divisions by two, including the edge to the next window.
Since $a_i\le2+\log x_i-\log x_{i+1}$, summation proves (1),
charging a final window to $\log x_0+N$.

Consequently on any fixed escape the exceptional dates have
density zero, by dropping a fixed initial segment and then
raising the floor on the remainder. On cycles of minimum s
the count is $O_{f,\delta}(p/\log s)$ per odd lap of length p,
by averaging over repeated laps. No restriction on the maximum
or on the period is used.

## 2. A periodic rational root gives actual finite obstructions

Suppose $\theta=b/c$ in lowest terms is a root, fixed by a
word of length t and exponent sum A. Choose an integer
$B>A/t+2$. For arbitrarily large multiples N of t, take the
first N exponents to be the word repeated. This gives one
odd residue class modulo $2^{AN/t+1}$ by
[Clocks.lean](Clocks.lean). Choose a representative
$x_0\in[2^{BN},2^{BN+1})$. All states through N are at least
$2^{BN-AN/t}$ and at most $2^{(B+1)N+1}$, so f never vanishes
there for large N.

At every multiple j of t up to N the centered identity is
$$
                2^{Aj/t}(c x_j-b)=3^j(c x_0-b).
$$
Thus $3^j\mid c x_j-b$, which divides $f(x_j)$ by Gauss's lemma.
For $N/2\le j<N$ at those dates,
$$
      R(f(x_j))\le 3^{1-j}|f(x_j)|
                       \ll_f 3^{-N/2}x_j^d\le x_j^{d-\delta}
$$
for large N and any fixed $0<\delta<(\log 3)/(2(B+1))$.
There are $\gg_t N$ such dates. Their total weight is
$\gg N^2$ while $N+\log x_0=O_B(N)$. This proves failure
of the uniform assertion without any conjectural input.
It does not imply that a single infinite positive trajectory
must display this behavior.
