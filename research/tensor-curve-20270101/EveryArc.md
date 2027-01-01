# Uniform Fourier energy in every arc on high orbits

**Explore · PROPOSED, unconditional.** This applies the gap
argument of [Boundary §§3–5](Boundary.md) to finite ordinary
trajectories and to cycles. There is no condition on the spread of
the heights or the size of individual odd-return gaps. The passage
from an averaged estimate to a single two-sided limit uses a date
sampled proportionally to its **squared** coefficient.

## 1. Results

Take any fixed nonempty open arc $I$ of the unit circle. Use
any one of the following lists of coefficients on successive states,
where $k$ is a fixed nonzero integer.

* Shortcut states $X_j=T^j X$, $T(2u)=u$, $T(2u+1)=3u+2$,
  with $b_j=X_j^k$.
* Odd states $2^{a_j}x_{j+1}=3x_j+1$ with $b_j=x_j^k$,
  or $b_j=\log_2(1+1/(3x_j))$.

**A1.** There are $M_I<\infty$ and $c_I>0$, also depending on
the choice of list, such that if all states in a finite segment
of length $n$ are at least $M_I$, then
$$
 \int_I \left|\sum_{j=0}^{n-1}b_j e^{ij\theta}\right|^2
                 \frac{d\theta}{2\pi}
                      \ \ge\ c_I\sum_{j=0}^{n-1}|b_j|^2.          \tag{1}
$$
For a cycle with all states in the chosen list at least $M_I$,
the same estimate holds for the **discrete** integral, summing over
$n$th roots in $I$ with weight $1/n$, where $n$ is the cycle length
in that list. This includes the actual prime-factor correction on
a primitive cycle, with no upper bound on its period.

The constant can depend strongly on the arc. The result does not
give an absolutely continuous limit measure. A measure supported
on a countable dense set can charge every open arc.

**A2.** For odd states on a fixed escape define $A_n=\sum_{j<n} a_j$
and let $\alpha$ and $\beta$ be the lower and upper limits of
$A_n/n$. The ordinary series with coefficients $x_j$ has a natural
boundary at $|z|=2^\alpha/3$. The series with coefficients
$1/x_j$ or $\log_2(1+1/(3x_j))$ has one at $|z|=3/2^\beta$.

## 2. Extending the gap argument

We need two modifications of Boundary. Suppose $(c_j)_{j\in\mathbb Z}$
has at most polynomial growth, $c_0=1$, is nonnegative and has
a gap. First, it cannot be supported in a half-line, by the
one-sided Cauchy transform argument of Boundary §5. In particular,
if $c_{j+1}\le C c_j$ for all $j$, or the reversed inequalities
$c_j\le C c_{j+1}$ for all $j$, every $c_j$ is positive.
Second, suppose
$$
           c_j=B^{q_j-pj},\quad B\ge2\text{ integral},\quad
    q_0=0,\quad q_j\in\mathbb Z\text{ monotone in either direction}. \tag{2}
$$
Then **$p$ is rational and $c$ is periodic**, with a period
bound depending only on $B,p,I$.

Here are the changes to the proof. The distribution bound uses
a fixed higher derivative norm by polynomial growth. In Boundary
§3 replace the exponent 2 in the entire-function bound by some
fixed integer and use a sufficiently large power of $z+i$.
One ratio bound holds automatically from monotonicity. An
exponentially small sample at $j$ therefore gives a one-sided
interval of length comparable to $|j|$ of exponentially small
samples. Use the middle half of **that** interval. The sampling
proof is unchanged except that the tails have a polynomial
factor. For $L\asymp |j|$ and $|l-x|>L$ one has
$1+|l|=O(|l-x|)$ there, which that same sinc power absorbs.
Consequently $\log c_j=o(|j|)$.

The determinant upper bound absorbs the higher derivative norm
at cost $O(m\log m)$ in the exponent. For the lower bound
every term after factoring out $B^{-pm(m-1)}$ is an integer
power of $B$, possibly with negative exponent. Dividing out
the smallest such power leaves an integer, so the same lower
bound holds. Thus there is a constant-coefficient recurrence
on the positive half. It also gives one for $d_j=B^{pj}c_j=B^{q_j}$.
If the latter sequence is nondecreasing, express the last term
of the recurrence by the earlier ones to obtain $d_{j+1}\ll d_j$
eventually. In the nonincreasing case express its first participating
term by the later ones to get $d_j\ll d_{j+1}$. Thus only finitely
many ratios occur on the tail even with no original bound on
the jumps. As in Boundary §5 these ratios are eventually periodic
and the total multiplier is one, forcing rational $p$.
The rest of §5 works over $\mathbb Q(B^{1/d_0})$ for a
denominator $d_0$ of $p$.

## 3. Proof of A1

Suppose (1) fails along a sequence with minimum tending to
infinity and energy proportion in $I$ tending to zero. Extend
the coefficients by zero for a segment, and periodically for
the circular assertion. Write $E=\sum_{j=0}^{n-1}|b_j|^2$.
Sample a position $J$ in that range with weights $|b_j|^2/E$.
Then
$$
              \mathbb E\,|b_{J+l}/b_J|^2\le1
                  \qquad(l\in\mathbb Z).                         \tag{3}
$$
For any smooth function $\psi$ supported inside $I$, write
$\psi(\theta)=\sum_l v_l e^{-il\theta}$ and use the shifted sum
$$
               \sum_l v_l\, b_{J+l}/b_J.
$$
Its expected squared modulus is bounded by $\|\psi\|_\infty^2$
times the proportion of energy in $I$. Indeed sum the weighted
squares, extending to all integer positions in the zero-extended
case, then apply Parseval to the multiplier $\psi$. The same
proof uses finite Fourier orthogonality for the periodic extension.

By (3), with probability at least $3/4$ every shifted ratio in
absolute value is at most $C(1+|l|)$, with absolute $C$, by a
union bound. Take a countable family of smooth tests dense on
the arc, for instance in the $C^4$ norm on compact subarcs with
exhausting supports. On a subsequence choose one position for
which this pointwise bound holds and the first successively many
test sums tend to zero, by the squared bounds. By diagonal
extraction the normalized coefficients tend at every index
to a two-sided $c$ of at most linear growth, with $c_0=1$.
The summable Fourier tails justify passage to the limit for
each test. The result has a gap.

If an endpoint remains at bounded distance in the segment case
the limit has half-line support, impossible. Otherwise every
fixed transition is eventually internal. For the shortcut the
ratios lie in fixed positive bounds and tend on each transition
to one of $2^{-k},3^k2^{-k}$. Thus (2) holds with $B=3$,
$q_j$ the signed count of odd departures multiplied by $k$,
and $p=k\log_3 2$. This is irrational, a contradiction.

For odd states with $b_j=x_j^k$, one of the two one-sided ratio
bounds holds on internal steps because $x_{j+1}\le2x_j$.
For the correction use its uniform asymptotic
$1/(3x_j\log 2)$ with relative error $O(1/x_j)$ and take $k=-1$
in the ratio argument. Thus all limiting coefficients are nonzero.
Each limiting gap is finite, since the quotient of adjacent
coefficients is then finite and nonzero. We obtain (2) with
$B=2$, increments $-k a_j$ in the limiting word and
$p=-k\log_2 3$, again irrational. This proves A1.

## 4. Proof of A2

On the odd escape one has $x_n=C_n3^n2^{-A_n}$ for $C_n$
tending to a positive finite limit as in Boundary §1.
In particular $A_n=O(n)$. For the correction the extra factor
relative to $1/x_n$ also converges to a positive constant.
After scaling the respective series to radius one they all
have form
$$
           b_n=D_n 2^{q_n-pn},\qquad D_n\to D\in(0,\infty),
$$
with $q_n=A_n$ or $-A_n$ and $p=\limsup q_n/n$.
Suppose we have continuation. Use Boundary §2 to obtain a
bounded limit at a moving maximum, taking a subsequence in
each coefficient. One-sided ratio control and the gap force
every limiting coefficient to be positive, hence every
integer increment in a fixed interval stabilizes. Apply §2
of this note to get a period $P_0$ common to the possible
limits.

In the second maximization of Boundary §6, use **backward**
defects when $q_n$ is nondecreasing. A date $n\ge 2P_0$
is then defective if its last $2P_0$ increments do not repeat
the same $P_0$-block twice with each block sum $pP_0$.
For $l<N$ compare with the first defect between $l$ and $N$
by the good blocks and the one-sided upper bound on
$b_j/b_{j+1}$ at the last step. For $l>N$ compare with
the last defect before $l$ (or $l$ itself) by the good
blocks ending after that defect. In particular, to select
$N$ among defects with $\log b_N=o(N)$, take the next defect
after an original near-maximal date as in Boundary §6.
For nonincreasing $q_n$ use forward defects testing the next
$2P_0$ increments. For $l<N$ use the good blocks starting
before the defect. For $l>N$ the extra first step from the
last defect is controlled by the upper bound on $b_{j+1}/b_j$.
The finitely many initial dates cost only a fixed factor.
Thus the required upper comparison in Boundary (2) holds.
The second limit must be periodic while retaining a defect,
impossible. If there are only finitely many defects the odd
gap word is eventually periodic, which forces eventually periodic
shortcut parities and excludes escape. This proves A2.

## 5. Consequence for the cyclic prime vectors

On a primitive odd cycle let $e_i=\log_2(1+1/(3x_i))$,
$\Delta=\sum_i e_i$, and $V(\zeta)=\sum_i v(x_i)\zeta^i$
for the full prime exponent vectors. For all sufficiently high
cycles, every nontrivial frequency with $V(\zeta)=0$ also has
$\sum_i e_i\zeta^i=0$. Indeed the vanishing of $V$ persists
at every conjugate and gives vanishing for $\log_2 x_i$ there.
Consequently the gap polynomial $\sum a_i\zeta^i$ equals
the correction polynomial there. All conjugates have modulus
at most $\Delta<1$ by Dilation §3, so the algebraic integer
is zero by its norm. The trivial frequency is present.
A1 and the trivial bound $\Delta$ on each correction Fourier
coefficient now give, in **each** fixed open arc,
$$
     \#\{\zeta\in I:\zeta^n=1,\ V(\zeta)\ne0\}
                      \ge c_I\, n\,\frac{\sum_i e_i^2}{\Delta^2}.
$$
The frequency count here is for cyclic shifts of a vector-valued
sequence. It need not be the rank of the single-date valuation
matrix. Neither the count nor the uniform spectral estimate
contradicts the existence of high orbits.
