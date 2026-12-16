# Overlap of all the prime-power rows on one symmetric tensor

**PROPOSED.** The only external arithmetic input is the classical
[rational p-adic Subspace Theorem][S] in fixed dimension. The
comparison controls **all** primes, including ones that grow with
the trajectory. There are exceptional affine hyperplanes in the
dates. The dimension is fixed before the height tends to infinity.
The argument does not imply universal descent.

Compare the conditional Vojta approach in [Forest](../orbit/FOREST.md).
Its truncated contact bound is different and also reads the affine
intercepts. [rStation 138](https://rstation.ai/problems/collatz/papers/138)
already exploits repeated prime-power levels in moving windows,
and [rStation 137](https://rstation.ai/problems/collatz/papers/137)
uses gcd control for multiplicative rank. The result here uses
the full symmetric power of the observed rational heights, with a
specific set of columns removed, to count simultaneous overlaps on a
fixed list. No priority claim is made.

## 1. Statement

In shortcut time use the notation of [Minima](MINIMA.md)
$$
 2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2,\qquad
 q_t=\sum_{j<t}u_j,\qquad g_t=3^{q_t}/2^t,\qquad H_t=x_t/g_t .
$$
Fix $r\ge2$ and $C>0$. Mark dates
$0\le s_1<\cdots<s_r\le N$ of positive **odd** states
$X_i=x_{s_i}$, with $\log x_0\le CN$.
All logarithms are natural. Set
$$
 \begin{split}
 B&=\log X_1+\sum_{i=2}^r
       \log\frac{g_{s_i}}{\min_{s_{i-1}\le t\le s_i} g_t},\\
 E&=\sum_{i<j}\log\gcd(X_i,X_j),\qquad
 T=\sum_i\log X_i,\qquad L=\operatorname{lcm}_i X_i .
 \end{split}
$$
In particular $B\le T-\sum_{i=2}^r\log m_i$ with $m_i$ the minimum
ordinary state in the intervening closed interval, since $H_t$ is
nondecreasing. Then $B=\log(X_r H_{s_1}/H_{s_r})\le\log X_r$ if each earlier marked
date is a minimum of $g$ up through the next marked date.

There are absolute constants $C_r$ with
$$
 \limsup_{r\to\infty} C_r\le
        \frac{e^{-\rho}}{\rho(1-\rho)}<2.284,\qquad
                    \rho=\frac{\sqrt5-1}2 .
$$
For each $\eta>0$ there is a **finite** list of affine hyperplanes
$$
      b\cdot s=c,\qquad 0\ne b\in\mathbb Z^r,\qquad
                  \sum_i b_i=0,\qquad c\in\mathbb Z ,
$$
depending only on $r,C,\eta$, such that for all sufficiently large
$N$ outside this list,
$$
                         \boxed{ E\le C_r r B+\eta N. }           \tag{1}
$$
The exclusion refers to the tuple $s$, with no restriction on
the launch other than the one stated. If all selected states follow
at least one odd departure, there is also a finite list in the
odd dates $(q_{s_1},\ldots,q_{s_r})$ with the same property.
Avoiding **either** list suffices. In particular the error in (1)
is $o(N)$ on sequences for which each fixed nonzero balanced
integer linear combination of the shortcut dates tends to infinity
in absolute value. Pairwise separation alone is weaker.

Two consequences for observations with
$\log X_i=B+o(N)$ and $B\gg N$, outside the exceptional relations,
are
$$
 \begin{split}
 \log L&\ge\frac{rB}{1+2C_r}-o(N),\\
 \operatorname{rank}_{\mathbb Q}(v_p(X_i))_{p,i}
             &\ge\frac{r}{4C_r}-o(1).
 \end{split}                                                     \tag{2}
$$
Here and below an asymptotic consequence outside the relations
uses (1) with $o(N)$ error as specified above. For large fixed $r$
the respective fractions exceed $0.179$ and $0.109$.
There is no assertion of a uniform threshold as $r$ grows.

## 2. Any collection of monomial columns

For an integer $d\ge1$ put
$$
   \mathcal B=\{a\in\mathbb Z_{\ge0}^r:\ \sum_i a_i=d\},
   \qquad n=|\mathcal B|=\binom{d+r-1}{r-1}.
$$
Take any nonempty subset $\mathcal A\subset\mathcal B$, $m=|\mathcal A|$.
The full set indexes the degree-$d$ symmetric tensor of the observed
vector $Z=(H_{s_i})_{i=1}^r$. For a fixed finite set $P$ of odd primes
including three, let $R_i=(X_i)_{P^c}$, the part of $X_i$ outside $P$.
Define the integer
$$
                D=\gcd_{a\in\mathcal A}\prod_i R_i^{a_i}.
$$
For every $\epsilon>0$, outside a finite list of hyperplanes as in
§1 now allowed to depend also on $d,\mathcal A,P,\epsilon$,
$$
 \boxed{\quad
 m\log D+\sum_{a\in\mathcal A}\sum_i a_i\log(X_i)_P
                 \le \frac{dn}{r} B+\epsilon N .
 \quad}                                                         \tag{3}
$$

Take the $m$ rational coordinates $Z^a/D$ with $a\in\mathcal A$.
At two, three and the other primes of $P$ use coordinate forms.
The logarithm of their product of absolute values is
$$
   \sum_{a\in\mathcal A} F_a-
       \sum_{a\in\mathcal A}\sum_i a_i\log(X_i)_P,\qquad
                 F_a=\sum_i a_i\log g_{s_i}.
$$
In fact $D$ is a unit at all those places, and division by it
introduces no denominators outside three because it divides every
ordinary product. This single division will extract $m\log D$ at
infinity.

**The archimedean basis.** On the full space use the polynomials
$$
  C_\beta(Y)=Y_1^{\beta_1}\prod_{i=2}^r(Y_i-Y_{i-1})^{\beta_i}
       =\sum_{a\in\mathcal B} M_{\beta a}Y^a,
                       \qquad \beta\in\mathcal B.
$$
The change is invertible by a triangular linear substitution on $Y$.
For the real evaluation,
$$
 |C_\beta(Z)|\le (N+1)^d e^{A_\beta},\qquad
 A_\beta=\beta_1\log H_{s_1}
          -\sum_{i=2}^r\beta_i\log\min_{s_{i-1}\le t\le s_i}g_t ,
$$
using $H_{t+1}-H_t=u_t/(3g_t)$. Two relations are crucial
$$
 \begin{split}
     \sum_{a\in\mathcal B} F_a+
       \sum_{\beta\in\mathcal B} A_\beta&=\frac{dn}{r}B,\\
                 M_{\beta a}\ne0&\implies F_a+A_\beta\ge0.
 \end{split}                                                     \tag{4}
$$
The first uses coordinate symmetry of the full exponent set.
For the second, a factor $Y_1$ costs $\log X_1\ge0$ in the two
expressions combined. Each chosen endpoint of a difference adds
the log of its gain divided by the minimum gain in that interval.
Every such ratio is at least one.

**Deleting columns.** Restrict $M$ to the forbidden columns
$\mathcal B\setminus\mathcal A$. Scan its rows in order of increasing
$A_\beta$, retaining a row when it increases the rank on the forbidden
columns. Let $J$ be the $n-m$ retained rows. From each remaining full
row subtract a linear combination of earlier retained full rows
to cancel all forbidden coordinates. Its new archimedean bound is
$O_{r,d}((N+1)^d e^{A_\beta})$, since only rows of no greater cost
were used and there are only finitely many orders of the scan.
The $m$ resulting rows are independent on $\mathcal A$ by
invertibility of the original change.

The square minor on $J$ and the forbidden columns is nonsingular,
so it has a nonzero permutation term. The second part of (4) on
this matching shows that the total removed cost is nonnegative.
Thus
$$
         \sum_{a\in\mathcal A}F_a+
         \sum_{\beta\notin J} A_\beta\le\frac{dn}{r} B .
$$
There is no need to bound a removed order by a worst-case value
at every date. This matters when heights vary substantially.

**Exceptional relations.** Apply the resulting real forms to
$Z^a/D$. With the finite forms, a violation of (3) gives a product
at most $\exp(-\epsilon N+O_{r,d}(\log(N+1)))$.
Multiplying the vector by $3^{dN}$ makes it integral without changing
that product. Its maximum norm has log size $O_{r,d,C}(N)$.
There are only finitely many resulting systems of rational bases.
If $m=1$, the integer product formula already suffices. Otherwise
[Evertse, Theorem 9.2][S] puts these vectors in finitely many proper
rational subspaces. In each subspace choose one nonzero annihilating
form with coefficients $c_a$. A relation at two requires a tie
between at least two finite minimum orders
$$
                          v_2(c_a)+a\cdot s
$$
because each $X_i$ is odd. This gives the stated affine hyperplanes.
If every $q_{s_i}\ge1$, all $X_i$ are also units at three, so the
same argument with $v_3(c_a)-\sum_i a_i q_{s_i}$ gives the second
list. Common factors of the vector have no effect on either tie.
This proves (3).

## 3. A set of columns capturing every shared factor

Put $\alpha_r=\rho/(1+r^{-1/4})$. For each exponent tuple arrange
its entries as $a_{(1)}\le\cdots\le a_{(r)}$. Retain the symmetric set
$$
 \mathcal A=\left\{a\in\mathcal B:
         a_{(j)}\ge \alpha_r d(j-1)/r^2 \quad(1\le j\le r)\right\}.
$$
For a prime $p\notin P$ and a level $h\ge1$ write
$k_{p,h}=\#\{i:p^h\mid R_i\}$. Any $k$ entries of a retained tuple
sum to at least $\alpha_r d\binom k2/r^2$. Consequently
$$
 \begin{split}
 \log D&=\sum_{p\notin P}\min_{a\in\mathcal A}
            \sum_i a_i v_p(R_i)\log p\\
       &\ge\frac{\alpha_r d}{r^2}
                 \sum_{p\notin P,h\ge1}\binom{k_{p,h}}2\log p
        =\frac{\alpha_r d}{r^2}\sum_{i<j}\log\gcd(R_i,R_j).
 \end{split}                                                     \tag{5}
$$
This counts each layer once for every pair sharing it. It also
allows unrelated prime factors on different pairs.

As $d\to\infty$ for fixed $r$, $m/n\to p_r$, the fraction of the
uniform simplex $\{y_i\ge0,\ \sum y_i=1\}$ satisfying the same
conditions with $d=1$. This follows by Riemann sums since the
boundary lies in finitely many hyperplanes. The equal-coordinate
point satisfies all inequalities strictly, so $p_r>0$. By symmetry
the fixed-prime term of (3) is $(dm/r)\sum_i\log(X_i)_P$.
Equations (3)–(5) thus give (1) with
$$
                           C_r=\frac{1}{\alpha_r p_r}.
$$
Indeed take $P=\{3\}$. At most one selected $X_i$ can be divisible
by three, so the pair overlaps are unchanged. For each target
tolerance in (1), first take one sufficiently large **fixed** $d$
using $B=O_{r,C}(N)$, then take $\epsilon$ small in (3). This
preserves finiteness of the exceptional lists.

## 4. A uniform lower bound for the simplex fraction

Take independent exponential variables $E_i$ of mean one and
$W=\sum_i E_i$. The vector $(E_i/W)_i$ is uniform on the simplex,
by changing variables in the joint exponential density. Moreover
$U_i=1-\exp(-E_i)$ are independent uniforms with $U_i\le E_i$.
Chebyshev's inequality gives
$\Pr(W>r(1+r^{-1/4}))\le r^{-1/2}$. It follows that
$$
 p_r\ge
 \Pr\left(U_{(j)}\ge(j-1)\rho/r\ \text{for all }j\right)-r^{-1/2}.
$$

Here is the finite count for that probability. Given that $k$ points
are below $\rho$, place them in the $r$ equal bins of $[0,\rho)$.
The event requires at most $j$ points in the first $j$ bins for every
$j$. After reversing the bin numbering this is the condition for $k$
cars to find spaces in a line of $r$ places, each taking the first
free place at or above its chosen bin. Indeed every final interval
must have at least as many spaces as preferences in it. The condition
suffices because if a car fails, the occupied final run blocking it,
together with that car, has more preferences in the run than spaces.
If the run starts above the first place, the preceding empty place
shows that no car in it preferred an earlier place.

Count instead on a circle of $r+1$ places, with preferences allowed
everywhere. Each list leaves $r+1-k$ places empty. By cyclic symmetry
the number leaving place $r+1$ empty is
$(r+1-k)(r+1)^{k-1}$, exactly the successful lists on the line.
Dividing by $r^k$ and averaging over the binomial $k$ of parameters
$r,\rho$ gives
$$
        (1-\rho+\rho/r)(1+\rho/r)^{r-1}.
$$
Therefore $\liminf p_r\ge(1-\rho)e^\rho$, as needed. This auxiliary
count treats the exponent columns only. It assigns no random law
to an ordinary trajectory.

## 5. Lcm and rank consequences

On all prime-power levels let $k_{p,h}$ now count divisibilities of
$X_i$ itself. Then
$$
  T=\sum_{p,h} k_{p,h}\log p,\qquad
  T+2E=\sum_{p,h} k_{p,h}^2\log p,\qquad
  T^2\le (\log L)(T+2E).
$$
The last inequality is Cauchy–Schwarz on the occupied levels. This
proves the first assertion of (2).

For the second put $H_*=\min_i\log X_i>0$. Select each index
independently with probability $v=1/(2C_r)$. The expected selection
size minus the sum of its internal pair weights divided by $H_*$
is $vr-v^2 E/H_*$. Take a selection at least as good as this mean.
While a vertex has incident weight at least $H_*$, remove it.
The displayed difference does not decrease. At termination each
remaining $X_i$ has
$$
               \sum_{j\ne i}\log\gcd(X_i,X_j)<\log X_i
$$
on the remaining set. Thus some prime $p_i$ satisfies
$v_{p_i}(X_i)>\sum_{j\ne i}v_{p_i}(X_j)$. Otherwise for each prime
the sum of the pairwise minimum orders with $i$ would be at least
the order in $X_i$. These distinguished primes are different, and
the resulting square valuation matrix is strictly diagonally dominant.
This proves independence of the selected valuation columns and the
second bound in (2), using $E/H_*\le C_r r+o(1)$.

The date lists in §1 matter. In particular no claim is made for
all arithmetic progressions of dates. There is also no conclusion
that the trajectory must have unusually large overlaps. A sparse
escape with many fresh divisors is not excluded.

[check_overlap.py](check_overlap.py) checks finite changes of basis,
retained costs, prime-power layers and the bin count.

[S]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
