# A length budget for separated low-period windows

**Explore · PROPOSED, SOURCE-QUALIFIED.** This uses the
[p-adic Subspace Theorem, Theorem 11.1.2][st] at infinity, two
and three. The motivation is [PR 265, Patterns][patterns] and
its use in [Growth][growth]. Here the periods may vary with the
observation size and the intervening words are unrestricted.
There is a separate charge for each intervening word depending
on its actual displacement. No estimate for the frequency of
visits to small states is required.

## 1. Statement

Use $T(2u)=u,T(2u+1)=3u+2$, and consider **any** sequence
of positive paths $x_i=T^i x_0$, $0\le i\le N$, with no
repeated state and $N\to\infty$. The starting integer may
vary. Write
$$
       Q_i=\#\{0\le j<i:x_j\text{ odd}\},\qquad
       h_i=\gamma Q_i-i,\qquad \gamma=\log_2 3,
$$
and put $R(a,b)=h_b-\min_{a\le i\le b}h_i$ for $a\le b$.
Take at most a **fixed** number k of disjoint nonempty windows
of departure dates $[a_j,b_j)$, ordered chronologically.
In each, suppose the parity word has period $p_j=o(N)$.
The period can be different in each window and need not
divide its length. For $m\ge1$ windows write
$W=\sum_{j=1}^m (b_j-a_j)$. Then
$$
  \boxed{\quad
    W\le \log_2 x_{a_1}
                   +\sum_{j=2}^m R(b_{j-1},a_j)+o(N).
         \quad}                                                \tag{1}
$$
In particular
$$
                W\le \frac{\log_2(x_0+1)+(\gamma-1)N}{\gamma}
                               +o(N).                           \tag{2}
$$
This follows from $R(a,b)\le(\gamma-1)(b-a)$ and
$x_{a_1}+1\le(3/2)^{a_1}(x_0+1)$. With a fixed escaping start
the fraction in any fixed number of such windows is at most
$1-1/\gamma+o(1)$, about $0.36907$. For the individual gaps
in (1) the charge can be much smaller than the crude length
bound, even zero.

For a fixed finite list of allowed periods the coarse escape
obstruction of (2) can also be read off from Patterns §2.
The point here is a single inequality allowing periods of
sublinear length without a fixed dictionary or a requirement
that the path stay above a power of the initial height. Like
the cited results it is ineffective. [PR 265, Scales][scales]
gives a quantitative bound on the number of changes in a
binary word, a different statistic.

## 2. A rational coordinate for each window

Suppose (1) fails by a fixed positive multiple of N along a
sequence. Choose such a failure with the smallest possible
bound m on the number of windows, passing to subsequences.
We may assume the number is constant and all lengths and
starting dates divided by N converge.

Each window has length $\gg N$. Indeed dropping a window of
length $o(N)$ can increase the right side by at most $o(N)$.
For interior windows use subadditivity
$R(a,c)\le R(a,b)+R(b,c)$ and the length bound. For the
first window use the elementary identity
$$
     \alpha_i=2^{-h_i},\qquad
     \alpha_{i+1}x_{i+1}-\alpha_i x_i
           =\mathbf1_{x_i\text{ odd}}\alpha_i/3
$$
to obtain
$$
             x_v\le 2^{R(u,v)}(x_u+v-u)
                               \qquad (0\le u\le v).
$$
Thus replacing $\log_2 x_{a_1}+R(b_1,a_2)$ by $\log_2 x_{a_2}$
costs at most $O(b_1-a_1+\log N)$. Dropping the last window
removes a nonnegative charge. If there is only one window,
a sublinear length cannot violate (1).

Extend the first $p_j$ parities of each window periodically.
The corresponding rational periodic trajectory $q^{(j)}_i$
exists on all dates starting at $a_j$. Indeed, for p digits
with d ones the formal map is $(3^d z+B)/2^p$ with integer
$0\le B\le3^p-2^p$. Use the fixed point
$B/(2^p-3^d)$ and its successive cyclic rotations. These solve
the appropriate one-step maps by uniqueness for each rotation.
The denominator is odd, so the prescribed digits are correct
binary parities by reducing each recurrence modulo two.
All numerators and denominators in lowest terms are at most
$2^{o(N)}$ in absolute value, uniformly over all dates.

On each window define the rational coordinate
$$
     Z_j=\alpha_{a_j}(x_{a_j}-q^{(j)}_{a_j})
                =\alpha_{b_j}(x_{b_j}-q^{(j)}_{b_j}).
$$
Equality follows by subtracting the common affine updates.
If $Z_j=0$ then $x_{a_j+p_j}=x_{a_j}$, impossible by
simplicity since $p_j=o(N)$ and the window is macroscopic.
We have
$$
       v_2(Z_j)\ge b_j,\qquad
       |Z_j|_3\le3^{Q_{a_j}}2^{o(N)} .                          \tag{3}
$$

We claim for consecutive windows that
$$
                         v_2(Z_j)\le a_{j+1}+o(N).               \tag{4}
$$
Otherwise for some $c>0$ on a subsequence, $x_{a_j}$ agrees
with $q^{(j)}_{a_j}$ modulo $2^{a_{j+1}-a_j+\lfloor cN\rfloor}$.
Thus the actual parity word agrees with that periodic extension
up to $a_{j+1}+\lfloor cN\rfloor$, reducing c if needed to end
inside the next window. The two rational templates at $a_{j+1}$
have $\lfloor cN\rfloor$ identical departure parities. They are
congruent modulo $2^{\lfloor cN\rfloor}$ by subtracting the
updates, since the last difference is a binary integer. Their
rational sizes force equality by clearing the two odd denominators.
The two windows can then be merged, keeping the first period
and including the gap between them. This only increases W and
removes a nonnegative charge in (1). It contradicts the
minimality of m. This proves (4).

In particular the $v_2(Z_j)$ are strictly increasing with
successive gaps $\gg N$. No fixed nontrivial rational
linear relation among the coordinates can hold on an infinite
subsequence, by the unique term of least two-adic valuation
after multiplication by the fixed coefficients.

## 3. Product of linear forms

At two and three use the coordinate forms on the vector Z.
At infinity use $Z_1$ and $Z_j-Z_{j-1}$ for $2\le j\le m$.
These are independent at each place. At infinity we have
$$
 \begin{split}
      |Z_1|&\le 2^{-h_{a_1}+o(N)} x_{a_1},\\
      |Z_j-Z_{j-1}|&\le
         2^{-\min_{b_{j-1}\le i\le a_j} h_i+o(N)} .
 \end{split}
$$
For the differences use the right endpoint of window $j-1$
and the left endpoint of j. Sum the elementary identity in
§2 between these dates and bound the two rational endpoint
corrections directly.

By (3), the log in base two of the product of all absolute
values at the three places is at most
$$
           \log_2 x_{a_1}+\sum_{j=2}^m R(b_{j-1},a_j)-W+o(N).
$$
Indeed $\gamma Q_{a_j}-b_j=h_{a_j}-(b_j-a_j)$. Clear
denominators by a common power of three and a product of
at most m denominators of size $2^{o(N)}$. The power of
three leaves the product unchanged, and the remaining
factor costs $2^{o(N)}$ since m is fixed. The resulting
integer vector has norm at most $2^{O(N)}$ since a violation
requires $x_{a_1}\le2^N$, and all later states grow by
at most two per step.

For $m=1$ the product on a nonzero integer is at least one,
already impossible. For $m\ge2$ the supposed fixed linear
loss gives the inequality of the [Subspace Theorem][st] for
some fixed positive exponent. This forces a fixed nontrivial
rational relation on an infinite subsequence, contrary to
(3)–(4). This proves (1).

## 4. Limit of this method

A period-one window consumes one unit of (1) per shortcut,
even on an all-even stretch. However the theorem only charges
a fixed number of long windows. It does not apply with a
number of windows growing freely with N. In particular it
does not show that either parity has positive frequency
on every escape.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
[patterns]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/eliminate/Patterns.md
[growth]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/eliminate/Growth.md
[scales]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/grid/Scales.md
