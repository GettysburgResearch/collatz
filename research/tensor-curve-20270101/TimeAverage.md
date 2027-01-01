# One prime for a whole interval of Collatz dates

**Explore · PROPOSED and source-qualified.** This uses both
[Curves, C2](Curves.md) and the ordinary local laws of
[PR 237, Rows][rows], [Second][second] and [Meet][meet] including
their prerequisites. These remain proposed inputs. The new point
is a concentration statement with **one common prime** of size
polynomial in the binary length. The endpoint signal uses only its
residue at that prime. The first-visit version also records past
residues. There is no independent resampling at different dates or
different launches.

## 1. A three-way distinction

Use the ordinary positive shortcut map $T$ and the notation
$$
 L=\log_2 X,\quad \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 t_*=L/\mu,\quad s=\frac{\gamma\sqrt{t_*}}{2\mu}.
$$
Take the integer dates $I=[6L,7L]\cap\mathbb Z$.
Choose one prime $p$ uniformly from the primes in $[P,2P]$,
where $P\ge L^{4+\delta}$ for any fixed $\delta>0$.
At every date $n$ record
$$
 A_n(p)=\frac1X\sum_{1\le x\le X} f_p(T^n x\bmod p),\qquad
                 V_X(p)=\frac{s}{|I|}\sum_{n\in I} A_n(p)^2.       \tag{1}
$$
Here $X$ is integral and $f_p$ is zero at $0,1,2$ and at residues
where the displayed model in Curves is singular. Elsewhere use the
trace $(p+1-\#E_y(\mathbb F_p))/\sqrt p$ at that residue $y$.
This is well defined by the integral polynomial model even for
residues divisible by three as ordinary representatives. The
traces lie between $-2$ and 2.

Define the constant
$$
 K_\infty=\frac1{2\sqrt\pi}\sum_{C\ {\rm escaping}}
                     \int_0^1 W_C(v)^2\,dv,                     \tag{2}
$$
with the continuous escape profiles of Rows (2). These are
nonnegative of mean the component density $d_C$ and bounded
by a common multiple of $d_C$. Thus $K_\infty$ is finite and
it is positive exactly when an escaping component exists.

**T1.** As $X\to\infty$, in probability over the single prime,
$$
 V_X(p)\longrightarrow
 \begin{cases}
 0&\text{all starts reach 1},\\
 K_\infty>0&\text{there is escape but no additional cycle},\\
 +\infty&\text{there is an additional cycle}.
 \end{cases}                                                     \tag{3}
$$
For $V_X^{\rm first}$ omit a summand of $A_n$ whenever its residue
has already appeared at any date $0\le j<n$ on the same trajectory.
Keep the denominator $X$. Then
$$
             V_X^{\rm first}(p)\longrightarrow K_\infty           \tag{4}
$$
in probability **including in the presence of other cycles**.
These assertions apply equally to the smooth prime law in Curves.

There is a deterministic formulation. Sort the prime values (1)
for each $X$ and take any central quantile, such as a median.
The same limits hold. In particular an upper bound tending to zero
on even a subsequence of these medians would suffice for Collatz.
We do not have this bound.

## 2. The exact input from ordinary dynamics

Let $b_n(y)$ be the probability of a first visit to $y$ at date
$n$, for a uniform $x\le X$. Keep only $y\ge3$ prime to three.
For the discarded multiples of three the total probability is at
most $2^{-n}$: every odd departure lands in a unit and halving
preserves units. Let $C_{nm}=\sum_y b_n(y)b_m(y)$.
We use two facts, both uniform on $I$:
$$
   \max_y b_n(y)\ll s^{-1},\qquad
   s C_{nn}=K_\infty+o(1),\qquad
   0\le s C_{nm}\ll \exp(-(n-m)^2/(4s^2))+o(1).                 \tag{5}
$$
The first is Rows (1). For the others apply Second (2) with
two arms and $u_n=(n-t_*)/s$. Its leading term for $s C_{nm}$ is
$$
 \int_0^\infty\phi(u_n-w)\phi(u_m-w)\,dw\,
      \sum_C\int_0^1W_C(v+n/\gamma)W_C(v+m/\gamma)\,dv .
$$
Here $\phi$ is the standard normal density. In the diagonal
case $u_n\to+\infty$ uniformly. Off the diagonal extend to the
whole real line for an upper bound. The cuts at one and two
are allowed in Second, and the multiples cost $o(1)$.
In particular the mean of $(s C_{nm})^2$ over $I^2$ tends to
zero since $s/|I|\to0$.

## 3. Transferring the second and fourth moments

First use actual first visits and exact labels $2z_p(y)$ of
Curves for retained $y$, giving $B_n=\sum b_n(y)2z_p(y)$.
Use the smooth prime law until the final step. All endpoints have
$\log(2y)=O(L)$ since the dates are $O(L)$.
For each product of at most four traces, even with coincidences,
the expectation differs by
$$
                O_w\big((L+\log^2(2P))/\sqrt P\big)             \tag{6}
$$
from that of independent variables $\xi_y$ of law $2z$ for
$z\sim\sigma$, using **the same variable at equal states**.
Group equal states before invoking Curves (2). The degrees are at
most four. The sum of absolute weights is at most one for
each time tuple. Thus the first two moments of
$s|I|^{-1}\sum B_n^2$ change by $o(1)$ under this replacement
since $s^2$ times (6) tends to zero.

In the independent model $\mathbb E\xi_y=0$,
$\mathbb E\xi_y^2=1$ and $\mathbb E\xi_y^4=2$. For
$Z_n=\sum b_n(y)\xi_y$ we have
$$
 \mathbb E Z_n^2=C_{nn},\qquad
 {\rm Cov}(Z_n^2,Z_m^2)=2C_{nm}^2-\sum_y b_n(y)^2 b_m(y)^2 .
$$
Expand the products and pair equal indices. By (5) the scaled
mean tends to $K_\infty$ and the variance goes to zero.
The same follows for $B_n$.

For a true first visit with $y\ge3$, accidental masking at
$0,1,2$ requires $p\mid y(y-1)(y-2)$. A false repeat requires
$p\mid y-T^j x$ for some $j<n$. All these are nonzero integers
with log magnitude $O(L)$. The sum of log primes dividing each
is $O(L)$, so the mean error per arm is $O_w(L^2/P+2^{-n})$,
allowing for discarded multiples of three. A real repeat never
passes the modular first-visit test. Since the signals are
bounded by two, even after multiplying by $s$ the error in (4)
tends to zero in mean. This proves (4). When only one and two
are periodic every other endpoint is a first visit, so the
same proof gives (3) in the first two cases.

## 4. Why a cycle cannot hide in cancellation

Let $U$ give each point on each extra cycle the mass $d_C/p_C$,
where $p_C$ is its shortcut period. By Meet (2) the unrestricted
endpoint masses on $y\ge3$ differ from $U(y)$ by $o(1)$ in
supremum norm, uniformly on $I$, since the normal cutoff tends
to one. The total mass of $U$ is at most one. Every periodic
point is a unit at three.

Under the smooth prime law the time mean of $A_n$ converges
in distribution to
$$
                            Z=\sum_y U(y)\xi_y .                 \tag{7}
$$
To check this, first discard multiples of three and accidental
masks as above. Keep a fixed finite subset $J$ of cycle points.
The trace sum on these points converges to the corresponding
finite sum by Curves (2) and polynomial approximation on a
fixed cube. Off $J$ the expected square of the time mean is
at most $\sup_{y\notin J} U(y)+o(1)$ by the second moment
calculation (6), since the time-averaged coefficients have
sum at most one. Increase $J$ to exhaust the support. The
series (7) converges absolutely, and when any extra cycle
exists it has a continuous law by conditioning on all but
one nonzero independent summand. In particular it has no atom
at zero. Jensen gives $V_X\ge s(|I|^{-1}\sum A_n)^2$,
so the probability that $V_X$ stays below any fixed bound tends
to zero. All conclusions in probability transfer to uniform
primes by domination. No identification in law for uniform
primes is needed for (3) or (4).

## 5. The quantitative obstruction

In the no-extra-cycle case the two prime moments show that
averaging over the prime **recovers** the contribution of
equal states. It does not reduce that contribution. A putative
independent upper must give cancellation of the actual residue
sums in (1), on a positive fraction of primes, below the
$L^{-1/4}$ root-mean-square scale. A bound for the average
signed trace across primes at each fixed endpoint would give
zero even on an extra cycle and cannot serve this purpose.

[rows]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/ROWS.md
[second]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/SECOND.md
[meet]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/MEET.md
