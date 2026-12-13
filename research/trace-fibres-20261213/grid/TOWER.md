# A Frobenius trace over all primitive words

**PROPOSED.** This is an application of the comparison strategy in
[Lichtman, §2][L]. The two descriptions here are a family of Kummer
covers over finite fields and the forward images of the rational grids
in [GRID](GRID.md). We get a sharp order on a subsequence, including
for the contribution of *exact* denominators. The square-root logarithm
comes from the counted pair bound in GRID. We use no theorem on prime
pairs and no unverified arithmetic tensor estimate.

Use $T(2x)=x,\ T(2x+1)=3x+2$ on rationals of odd denominator with
parity read modulo two. For a binary word w of length n, with u positive
odd departures at positions $j_1<\cdots<j_u$ numbered from zero, write
$$
    D=2^n-3^u,\quad C_w=\sum_{i=1}^u2^{j_i}3^{u-i},\quad
    g=n\log 2-u\log 3 .
$$
Use only $D>0$ and primitive words, counted up to rotation.

## Two formulas

For any **finite** collection of the words choose one power Q of two
with $D\mid Q-1$ for every word. This is possible since all D are
odd. Take a generator $a\in\mathbb F_Q^\times$. For $r\ge1$ sum over
all selected necklaces the quantity
$$
     \frac{g}{D}\ \#\{(y_i)_{i\bmod n}\text{ in }\mathbb F_{Q^r}^\times:
                y_{i+1}^2=a^{w_i} y_i^{3^{w_i}}\} .                  \tag{1}
$$
In characteristic two each step has a unique next value, and a
closed lift is equivalent to $y_0^D=a^{C_w}$. The D geometric
solutions are distinct. Thus the count is the trace of the r-th
power of the Frobenius permutation on those solutions.

In the cyclic group of order $Q^r-1$, the discrete logarithm of a is
$B(1+Q+\cdots+Q^{r-1})$ for some B prime to $Q-1$. Consequently
there are D solutions exactly when $D\mid r C_w$, and zero otherwise.
The common Frobenius orbit size is
$d_w=D/\gcd(C_w,D)$. [Tower.lean](Tower.lean) checks the congruence
and denominator cancellation used here. In particular the contribution
in (1) is independent of Q and a. We can safely increase the finite
collection and choose a new Q each time.

The other description uses $x=C_w/D$. This rational is positive.
For a rotation moving the first symbol b to the end, the new numerator
satisfies $2C_{\rm rot}=3^b C_w+bD$. Reduction modulo two forces
the right parity b for x. Iterating proves the actual itinerary,
and the reduced denominator is preserved since D is prime to six.
A primitive necklace gives exactly one orbit of least period n.
Conversely every nonzero positive rational cycle arises once because
the composition has the unique fixed point $C_w/D$ and a word
power has the same fixed point as its root.

It follows that the increasing limit of (1), called $B(r)$, satisfies
$$
 \boxed{\displaystyle B(r)=
   \sum_{d\mid r} A(d)
   =\sum_{\substack{x>0\ {\rm periodic}\\
                    r x\in\mathbb Z,\ x\ {\rm even}}}
        \log(1+1/(1+x))
   \ll \frac{r_*}{\sqrt{1+\log r_*}},}                                \tag{2}
$$
where $A(d)=\sum_{C:\,\mathrm{den}(C)=d}g_C$ and $r_*$ is r stripped
of all twos and threes. The bound is [GRID (3)](GRID.md). This justifies
convergence without a period cutoff, despite the exponential number
of possible words in individual rows. By the same proof one may
replace g by $g^s$ for the exponents in GRID (3) in the first formula,
with no assertion of the middle even-state formula in that case.

For comparison [PR 213][P] takes a trace on residue classes modulo
one determinant D. Here the extension degree r selects the whole
denominator family, simultaneously across varying determinants.
The trace after normalization is an increasing limit of finite
traces, with no claim that all words fit in a single finite matrix.

## Optimality even at one exact denominator

Let l be a prime tending to infinity, $r=4^l-3^l$. We have
$$
    B(r)\ \asymp\ A(r)\ \asymp\ \frac r{\sqrt{\log r}},
       \qquad B(r)-A(r)\ll\frac r{\sqrt{\log r}\log l}.             \tag{3}
$$
Indeed all length $2l$ words with l ones have D equal to r. Among
the $\binom{2l}l$ rooted words only the two alternating words are
imprimitive, since the repetition exponent would have to divide l.
Thus their primitive necklaces contribute
$$
             \frac{\log(4/3)}2\left(\binom{2l}l-2\right)
$$
to $B(r)$. Stirling gives the lower bound of the right order.

For every prime $p\mid r$ the order of $4/3$ modulo p is l.
Order one would imply $p\mid 4-3$. In particular $p\ge l+1$ and
the number of distinct p is $O(l/\log l)$, so $\sum_{p\mid r}1/p
\ll1/\log l$. Every proper divisor divides some $r/p$. By positivity
$$
          B(r)-A(r)\le\sum_{p\mid r} B(r/p).
$$
Apply (2) for $p\le\sqrt r$, and the weaker $O(\sqrt r)$ per prime
for the remaining terms. This proves (3). In particular **almost all**
the rooted middle-grade words at these lengths already have the
full reduced denominator r. All deficient primitive words together
contribute $O(1/\log l)$ of the middle-grade trace.

## Where a pole argument must do more

The eigenvalues for an individual necklace are complete copies of
the $d_w$-th roots of unity. At positive integer extensions,
its trace divided by D is the indicator of $d_w\mid r$.
Every necklace has a nonzero eigenvalue of modulus one, regardless
of $d_w$. Knowing the radii therefore cannot recover $B(1)$.
For instance, for prime $l>3$, a formal positive sum of Frobenius
cycles can have either one unit mass in orbits of size l or one
unit mass in orbits of size one. The two give identical normalized
trace at all multiples of l and agree in spectral radius, but differ
at r equal to one.

The standard necklace contributes $\log(4/3)$ at **every** r. Equality
$B(1)=\log(4/3)$ would exclude all additional positive integer cycles.
Neither the sharp growing-r estimate nor the fixed-radius information
proves that equality. Even equality would leave the escape question.

Run the two Python files with Python 3. The tower checks include
finite field multiplication with reduction by small primitive
polynomials, explicit iteration of the square-root recurrence, and
separate exact tests of integrality and physical parity.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
[P]: https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/cycles/COMPLETE_MODULUS_TRACE.md
