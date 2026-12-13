# A positive excess test using two stationary copies and all odd targets

**Proposed written theorem.** Let U,V be independent copies of
the fair stationary Collatz law on $\mathbb R\times\mathbb Z_3$.
For $g\ge1$ put
$$
 \begin{split}
  O_{n,g}&=\sum_{D\ge1,\ D\ {\rm odd}}
       \operatorname{density}(V+2^{-n}3^g U)(D,D),\\
  A_g&=\frac1g\sum_{n=0}^{2g-1} O_{n,g}.
 \end{split}
$$
Use the continuous versions of [LATE_ARRIVAL](LATE_ARRIVAL.md).
All n use the same two stationary laws. In particular
$O_{0,g}=1/2$ exactly by [UNEQUAL_HORIZONS](UNEQUAL_HORIZONS.md).
We obtain the following formula with a nonnegative main correction:
$$
 \boxed{\displaystyle
       A_g=1+\sum_{x\ge1,\ x\ {\rm odd}}
                w(x)\big(2-L_g(x)/g\big)_+ +o(1),\qquad
                     w=(3 f-S_* f)/2 .}                           \tag{1}
$$
Here S is the odd-to-odd map, $L_g(x)$ is the shortcut time to
make g odd steps, f is the real stationary density restricted
to odd integers, and the subscript + denotes positive part.
By LATE_ARRIVAL §2 each w is positive, of sum $1/2$.

Consequently, writing $\mathcal B$ for odd starts missing 1
and $m=\sum_{x\in\mathcal B}f(x)$,
$$
       (2-\log_2(10/3))m
          \ \le\ \liminf_{g\to\infty}(A_g-1)
          \ \le\ \limsup_{g\to\infty}(A_g-1)\ \le\ m .             \tag{2}
$$
Thus **$\liminf A_g\le1$ is equivalent to universal convergence**.
All positive failures have the same sign. The unknown step is
the upper bound, even on one unbounded subsequence.
Using only the exact identity at $n=0$ misses every term of the
correction. The proof of (1) uses the integer local limit via
LATE_ARRIVAL (6), including its stated external inputs, but no
distributional assumption on the speed of any escaping trajectory.

## 1. Launches with nonnegative index

Set $W_j(x)=\operatorname{density}(V+2^{-j}U)(x,x)$ on the
positive odds. The stopped identity of LATE_ARRIVAL (4)
and summation over the targets give
$$
               O_{n,g}=\sum_{x\ge1,\ x\ {\rm odd}}
                                   W_{n-L_g(x)}(x).                \tag{3}
$$
Consequently the contribution to $A_g$ at nonnegative indices
$j=n-L_g(x)$ is
$$
            \sum_x \frac1g\sum_{0\le j<2g-L_g(x)} W_j(x).
$$
The sum is empty at nonpositive upper bound. By LATE_ARRIVAL
(6) one can replace $W_j$ by w at cost $o(1)$. Indeed for
each fixed x the cumulative error up to any endpoint between
0 and $2g$ is $o(g)$ by the ordinary definition of convergence,
and the tails outside a finite set of x cost arbitrarily little
by the same convergence in sum norm and positivity. This gives
the correction in (1).

## 2. Launches with negative index

For $r\ge1$ write $\beta_r(x)=W_{-r}(x)=2^{-r}B_r(x)$.
The contribution to $A_g$ is
$$
           \frac1g\sum_{r\ge1}\sum_{x\ {\rm odd}}
              \beta_r(x)\mathbf1_{\{r\le L_g(x)<r+2g\}}.           \tag{4}
$$
We prove it is $1+O(\log(2g)/\sqrt g)$ without a first-passage
limit theorem.

First
$$
               \sum_{x\ {\rm odd}}\beta_r(x)
                           =\tfrac12+O_A((1+r)^{-A})              \tag{5}
$$
for each A. Indeed average over the $2^r$ words u of length r.
The translated odd sum of $h_{q(u)}(x-C_u)$ uses either its
entire odd mass or its entire even mass, since $C_u\ge0$
and $h_{q(u)}$ is zero at nonpositive arguments. These are
$1/2$ and $1/2+O_A((1+q(u))^{-A})$ respectively by
UNEQUAL_HORIZONS (1). Use the binomial tails.

If $Q_r(x)$ denotes the number of odd departures in the first
r shortcut steps, the test $r\le L_g(x)$ holds exactly when
$Q_r(x)\le g$, since $L_g(x)$ is the date of the next odd
state after the first g odd departures. For any fixed A,
$$
    \sum_{\substack{x\ {\rm odd}\\
                     |Q_r(x)-r/2|>\sqrt r\log(2r)}}\beta_r(x)
                                   \ll_A(1+r)^{-A}.                \tag{6}
$$
To see this, by LATE_ARRIVAL (10) restrict to
$x\le 2^r (1+r)^B$ with B sufficiently large depending on A.
The binary parity word of length r permutes the residues
on a complete period. Count the bad inputs in the indicated
number of periods by the fair binomial bound and use
$\|\beta_r\|_\infty\ll(r+1)2^{-r}$. This proves (6).
Except on the stated exceptional mass, the test agrees with
$r\le 2g$ outside a window of $O(\sqrt g\log(2g))$ integers
around $2g$. This follows from $|r/2-g|>\sqrt r\log(2r)$
there for large g, including all $r>3g$. Thus the lower test
alone gives the stated estimate for (4), by (5).

For the upper test restrict also to $r\le3g$. Except on mass
$O((1+r)^{-2})$ assume
$$
    2^{r/2}<x\le2^r(1+r)^B,\qquad
            Q_{\lfloor r/3\rfloor}(x)\ge r/8 .
$$
The upper cutoff and the count test follow by the same period
argument with large B, and the lower cutoff by the supremum
bound. For $L_g(x)\ge r$, the first $\lfloor r/3\rfloor$
steps stay above 1 for large r by the halving bound. At odd
departures there $3y+1\le(10/3)y$ instead of $4y$. Therefore
$$
         2^{L_g(x)}\le 4^g x(5/6)^{r/8}<2^{2g+r}
$$
for large r. The finitely many small r and the summable errors
cost $O(1/g)$. This finishes (4) and proves (1).

## 3. The gap and a second finite decomposition

On the basin of 1, $L_g(x)=2g+O_x(1)$.
On $\mathcal B$ every odd departure is at least three, so
$$
                 g\le L_g(x)\le g\log_2(10/3)+\log_2 x .
$$
Use dominated convergence on the first set and Fatou's lemma
on the second, observing $\sum_{\mathcal B} w=\sum_{\mathcal B} f$
by invariance. This gives (2). For example one bad odd start x
forces a gap at least $(2-\log_2(10/3))f(x)$.

There is also a direct description of the baseline in terms
of the integer weights $h_s$. For a positive rational y of odd
denominator let $\ell_q(y)$ denote the unique date with q odd
departures already made and the current state odd. Use numerator
parity and the same shortcut branches, including initial
halvings if necessary. Then
$$
  g A_g =
       \sum_{q=0}^{2g-1}\sum_{D\ge1} h_{|g-q|}(D)
          \mathbf1_{\{\ell_q(D/3^{(q-g)_+})<2g\}} .                \tag{7}
$$
In fact expand the n letters of V, of count q and numerator C.
An odd integral target y is equivalent to
$2^n y=3^q (D/3^{(q-g)_+})+C$, with D an ordinary positive
integer after factoring out $3^{\min(g,q)}$. The prefix
probability cancels the volume factor. For fixed $D,q$ the
parity word is forced, and oddness of y selects the indicated
unique date n. Conversely that date gives an integer, since
the denominator has been cleared, and its summand is precisely
the one in (7). This is the same uniqueness phenomenon checked
in [Arrival.lean](Arrival.lean).

In (7) the terms $q>g$ have already removed $q-g$ powers of
three from the denominator before the remaining g odd steps.
The formula still involves true positive integer trajectories
after that removal. Controlling those terms requires an
estimate beyond the total variation approximation of h alone.
