# Component labels at the three points of a ternary progression

**Proposed written theorem.** Use the shortcut map T, and a bounded
function f on positive integers invariant under T outside a fixed
finite set. Suppose f has ordinary mean b. On the additive group
of N trits put
$$
 F_N(v)=f\left(1+\sum_{j=0}^{N-1}[v_j]3^j\right)-b,
               \qquad [v_j]\in\{0,1,2\}.
$$
With the probability normalization on Fourier transforms we have
$$
        \boxed{\quad\max_{A\in\mathbb F_3^N}|\widehat F_N(A)|
                      \longrightarrow 0 .\quad}                   \tag{1}
$$
In particular for three such functions, evaluate each on a separate
vector and take the mean of their product on
$$
                  M_1v_1+M_2v_2+M_3v_3=w                            \tag{2}
$$
for **arbitrary** invertible ternary linear maps $M_i$ and any w,
possibly changing with N. The uncentered mean is
$b_1b_2b_3+o(1)$ uniformly. Indeed the vectors are pairwise
independent. In the term with three centered factors, Fourier
inversion introduces the three transforms at $M_i^\top A$ up to
signs, times a phase. Use (1) on one factor and Cauchy–Parseval
on the other two. This works also with any fixed number of
vectors at least three.

For the labels of the actual components of T, meaning that two
trajectories meet with arbitrary time offsets, take any three
prescribed components for the three inputs. The probability of
that pattern tends to the product of their densities. Here we
use the density input of
[TERMINALS §5](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/TERMINALS.md)
with its stated dependencies. This gives convergence in total
variation to the independent law even on the countable label
space, by first retaining a finite list of components of total
density close to one. A single component of density one
remains possible.

The ternary addition in (2) has no carries. For the ordinary
addition comparison see
[GOWERS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/GOWERS.md).
The role of carries in our proof is to separate two dilates of a
character. The result combines with [the prime triangle](TRIANGLE.md).

## 1. Matching dilations and ordinary harmonics

By subtracting b and rescaling we work with a mean-zero label f
bounded by one. Give it value zero at 0. We use the
[source-qualified merger estimate in README](README.md#proof).
For any fixed integer d, $f(x+d)-f(x)$ tends to zero in mean
absolute value on $1\le x\le X$ as $X\to\infty$, ignoring the
finitely many nonpositive arguments. Indeed for each fixed horizon
k all states before that horizon exceed the defect cutoff for
large x. A common endpoint by k therefore suffices. The limiting
exceptional proportion is $O_d(k^{-1/2})$ by the merger estimate
and complete residue classes. Now take k large.

The same conclusion holds on each fixed positive integer
progression by domination. We have $f(2x)=f(x)$ for large x,
and $f(3x)$ agrees in this mean with
$f(3x+2)=f(2x+1)$, hence with $f(x)$. It follows that for
every fixed $\lambda=2^a3^b>0$ with integer a,b,
$$
   X^{-1}\int_0^X|f(\lfloor\lambda t\rfloor)-f(\lfloor t\rfloor)|
                   \,dt=o(1).                                      \tag{3}
$$
For multiplication by two or three use the finitely many possible
rounding offsets. For inverses substitute in the integral and for
products use the triangle inequality. This matching of dilations
also occurs in
[INDEPENDENCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).

If $|\psi|\le1$ and $1\le\lambda\le1+\delta$ is such a dilation,
the average of $f(\lfloor t\rfloor)\psi(t)$ on $[0,X]$ differs
from the average of $f(\lfloor t\rfloor)\psi(\lambda t)$ by at
most $2\delta+o(1)$. This follows by changing variables and (3),
uniformly in the choice of $\psi$. Choose any fixed number J
of such dilations with distinct exponents of two, possible by
irrationality of $\log_3 2$. Cauchy's inequality bounds the absolute
average with the original test by
$$
 2\delta+o(1)+
 \left(\frac1J+\frac1{J^2}\sum_{i\ne j}\left|
   X^{-1}\int_0^X\psi(\lambda_i t)\overline{\psi(\lambda_j t)}\,dt
                   \right|\right)^{1/2}.                           \tag{4}
$$

For example this proves
$\sup_\xi |X^{-1}\sum_{0\le x<X} f(x)e(\xi x)|=o(1)$, with
$e(t)=\exp(2\pi\mathrm i t)$. Along a putative violation take
$|\xi|\le1/2$. Translation by one forces $\xi\to0$, and bounded
$X|\xi|$ is impossible by the mean and partial summation.
Pass to $X|\xi|\to\infty$. Replace $e(\xi x)$ on each unit
interval by $\psi(t)=e(\xi t)$ at $o(1)$ cost. The off-diagonal
integrals in (4) vanish. Send J to infinity and $\delta$ to zero.

## 2. Two different carries from the same input increment

For an integer $x\ge0$ let $x_j$ be its j-th trit, indexed from zero.
Write $\chi_A(x)=e(\sum_j A_j x_j/3)$ for a finite character with
any number of trailing zero coefficients. Fix $m=2^a$, $a\ge1$.
For any B and any A supported on $[0,N)$ we claim
$$
 \left|3^{-N}\sum_{x<3^N}\chi_A(mx)\overline{\chi_B(x)}\right|
              \longrightarrow0
       \quad\text{uniformly as }|\operatorname{supp} A|\to\infty.   \tag{5}
$$
Here the sum starts at zero. Choose $L=3^d>m$ and block modulus
$P=9L$. The carry entering a block is $0\le c<m$. For a block
input $0\le x<P$, the block output is $(mx+c)\bmod P$ and
the next carry is its quotient by P. Suppose the output character
is nontrivial at the top trit of this block.

Choose $z=1$ or $2$ so $2m+c+z\not\equiv0\bmod3$.
For each $t=L,3L$ choose the unique block input with
$$
                       mx+c\equiv t-z\pmod{9L}.
$$
Then $x\not\equiv2\bmod3$. In particular $x+1<P$.
On each pair $x,x+1$ the input increment affects only trit zero
by one. The output residues go from $t-z$ to $t+(m-z)$,
with unchanged outgoing carry. Their lower d trits change
identically for both choices of t. At position d the changes
are $0\to1$ and $2\to0$, equal modulo three. At position
$d+1$ the changes are zero and one. Hence the input-output
character ratios on the two pairs differ by a nontrivial cube
root of unity. On at least one pair the phases are distinct
cube roots of unity and their sum has modulus one.

For each incoming carry, group the P phases by outgoing carry
and divide by P. The sum of the absolute values in that row
is at most $1-1/P$ by the pair just found. Other blocks have
row bound one. Multiplying the carry matrices in order computes
the average since the trits of x are independent. The initial
carry is zero and the final test has modulus at most one.
One can select disjoint blocks ending at nonzero coefficients
of A in number at least
$(|\operatorname{supp} A|-(d+1))/(d+2)$ by greedily taking
rightmost ends. This proves (5).

[TritBlock.lean](TritBlock.lean) proves the existence of both
adjacent input pairs with the claimed residue intervals, common
increment parameter z and unchanged outgoing carry. The phase
and matrix estimates are written here.

## 3. Dense and sparse characters

Set $X=3^N$. A unit translation removes the one in the address at
$o(1)$ cost by §1. It suffices to bound the integrals using
$\psi(t)=\chi_A(\lfloor t\rfloor)$, with signs absorbed in A.
The trivial character is covered by the mean. If the least
nonzero index stays bounded, pass to a fixed such index i.
Average f on each aligned block of length $3^{i+1}$. The change
costs $o(1)$ by the finitely many shift estimates. The character
sum on every such block vanishes.

When the least index tends to infinity but support size stays
bounded, each trit factor is a step function of
$\{x/3^{j+1}\}$ on three intervals. Approximate these bounded
functions in mean by bounded trigonometric polynomials of fixed
degree to any fixed accuracy, using Fejér means. This works
also on our input grid by complete periods and Riemann sums
since $3^{j+1}\to\infty$. The product has bounded Fourier
one-norm at each fixed accuracy and the ordinary estimate of
§1 applies.

Finally let both the least index and the support size tend to
infinity. In (4) order the two dilations so their ratio is
$m/3^b$, $m=2^a>1$, $b\ge0$, which holds for $\delta<1/2$
by taking the larger exponent of two in the numerator.
Substitute the smaller-exponent argument for the variable of
integration and return its range to $[0,X]$ at cost $O(\delta)$.
Replacing this new variable by its integer part inside the
scaled character costs $o(1)$. Indeed its value is constant
on blocks of length tending to infinity, and the argument
moves by a bounded distance. Thus the off-diagonal integral
is bounded by $O(\delta)+o(1)$ plus the magnitude in (5)
with output coefficients shifted up b positions, since
$\lfloor mx/3^b\rfloor$ drops b trits. If this shift crosses
the top of the N input trits, include those at most b extra
output trits as a terminal test of the final carry in (5).
Only b potential nonzero positions were lost inside the word.
Consequently (4), first with J fixed and then J large and
$\delta$ small, proves (1). These subsequence cases exhaust
possible violations.
