# Three independent contributions and a fourth-moment bound

**PROPOSED written theorem, with a finite certificate.**
Use binary logs, $\gamma=\log 3,\ \alpha=1/\gamma,\ \epsilon=10^{-7}$.
Write $T(x)=(3^b x+b)/2,\ b=x\bmod 2$ and let $q_j(x)$
count odd departures through j steps. Define
$$
               \boxed{g=0.06618.}
$$
For an integer L let $m=\lfloor L/3\rfloor$. On every
interval I of $2^L$ consecutive positive integers,
$$
 \boxed{\displaystyle
 \#\left\{x\in I:
   \gamma q_m(x)\ge m-\epsilon L,\qquad
   \gamma q_{L+m}(x)\ge L+m-\epsilon L
             \right\}\ll 2^{(1-g)L}.}                            \tag{1}
$$
Thus only two counts are required. The implied constant
is uniform in the translation and ineffective.

In particular this improves the exponent $0.06538$ in
[FOLD (1)](../slopes/FOLD.md), also shortening the required
barrier to $L+\lfloor L/3\rfloor$. With the transfer and
additional inputs of [FLOOR](../slopes/FLOOR.md) it gives
$$
       \#\{1\le x\le X:\min_{j\ge0} T^j x\ge M\}\ll X M^{-g},
$$
and any simple trajectory has $O(Y^{1-g})$ states in an
interval of length Y. In that transfer the hypothesis of
FLOOR §1 follows because the barrier through $2L$ implies
both tests in (1). Individual exceptional starts remain open.

The arithmetic input for (1) is the classical rational
S-adic Subspace Theorem. We use the contribution identity
from [PR 236, TRANSFERS §1](https://github.com/GettysburgResearch/collatz/blob/aadf648f894c52cb00cfc11c571a2c4428c708a7/research/dec12_integral_orbits/independent/TRANSFERS.md)
and the pair difference observation in
[PR 236, SMOOTHING §1](https://github.com/GettysburgResearch/collatz/blob/aadf648f894c52cb00cfc11c571a2c4428c708a7/research/dec12_integral_orbits/independent/SMOOTHING.md).
The new argument bounds **four** Fourier factors together.
Three words from the first L dates contribute to an additive
sum, and the following m parities test that sum. The
fourth moment of each contribution is controlled on two
different groups. A ternary moment pays for the size of
the intercept when the path rises.

## 1. The two moment bounds

For a finite nonnegative measure P on an abelian group use
the additive energy
$$
 E(P)=\sum_t(P*\check P)(t)^2,\qquad \check P(t)=P(-t).
$$
This counts weighted quadruples with equal pair sums.
For $P$ on $\mathbb Z/N$, define
$\widehat P(t)=\sum_x P(x)\exp(2\pi i tx/N)$. Then
$E(P)=N^{-1}\sum_t|\widehat P(t)|^4$. Removing words
or replacing a measure by a smaller one can only decrease
the energy. For integer measures reduction modulo N
can only increase it.

We need the following two explicit bounds. They are proved
in [MOMENTS](MOMENTS.md) with fixed-point arithmetic in
[check_fourier.cpp](./check_fourier.cpp) and rational scalar
bounds in [check_fourier.py](check_fourier.py).
Write
$$
 p_2=.626878,\quad p_3=.627,\qquad
 r_2=1.000006,\quad r_3=1.00209.
$$

* Let $\mu_j$ be the law on $\mathbb Z/2^j$ of the starting
  residue of a j-bit word of independent parities, one with
  probability $p_2$ at each date. The starting residue is
  uniquely determined by the word, by [PROFILE §1](PROFILE.md).
* Let $\nu_k$ be the law on $\mathbb Z/3^k$ of
  $\sum_{i=1}^k 3^{i-1}2^{-A_i}$, with $A_i$ the successive
  arrival times of ones in independent bits of probability
  $p_3$, starting at date one.

Uniformly,
$$
                E(\mu_j)\ll 2^{-j} r_2^j,\qquad
                E(\nu_k)\ll 3^{-k} r_3^k .                         \tag{2}
$$
Both statements include the trivial groups.

## 2. Bounding a whole integer intercept

For a word W of length l and grade k put
$$
 D_W=\sum_{i<l} b_i2^i 3^{k-q_{i+1}(W)} .
$$
Thus $2^l T^l x=3^k x+D_W$ on that word. Choose a split
$W=UV$ at a minimum of $\gamma q_i(W)-i$ on $0\le i\le l$,
including both ends. Write $u=|U|,\ v=|V|,\ k_V=q_v(V)$.
Freeze this split and the grades of U and V. Put
$$
 H=u+\gamma k_V
   =l+\max_{0\le i\le l}
             [\gamma(k-q_i(W))-(l-i)]\ \ge l .
$$
Then $0\le D_W\le l\,2^H$ by bounding each summand.
Use independent reference bits of bias $p_2$ on U and
$p_3$ on V, restricted to any allowed list of words
with this data, **without renormalization**. For their
pushforward P to the integer $D_W$,
$$
                          E(P)\ll 2^{-H}r_2^u r_3^{k_V}.            \tag{3}
$$

To prove this, drop every restriction except the separate
grades on U and V. The two measures are now independent.
For the first one, $D_U\bmod2^u$ is the starting residue
multiplied by $-3^{q_u(U)}$, a fixed unit. Thus the
energy of the integer $D_U$ is at most $E(\mu_u)$.
For V the distribution of $2^{-v}D_V\bmod3^{k_V}$ is
bounded above as a measure by $\nu_{k_V}$. Indeed reading
the bits from the end, the last one occurs at the first
arrival time $A_1$, and the formula for this scaled
intercept is exactly the sum defining $\nu_{k_V}$.
Having exactly $k_V$ ones through v is a restriction
of that experiment.

Finally
$$
                 D_W=3^{k_V}D_U+2^uD_V .
$$
For a quadruple to contribute to its energy the V terms
must have equal pair sums modulo $3^{k_V}$. Given those
four terms, the U terms must have pair sums differing
by a fixed integer. Their weighted count is at most
the energy of the U law by Cauchy–Schwarz on its pair
sums and their translate. Multiply the two bounds and
use (2) to obtain (3).

## 3. Transferring energy to the actual contribution

Use three consecutive pieces W of lengths $m,m,L-2m$.
Fix all their grades, their splits as in §2 and the
corresponding subgrades. Write q for the total grade
through L. For W starting at date s, write a for the
cumulative grade **through its end**. Define
$$
     N=2^{L-s},\qquad V_W=[-3^{-a}D_W]_N,\qquad
     A_W=3^{q-a}\frac{3^a V_W+D_W}{N}
$$
using least nonnegative residues. These are the functions
in TRANSFERS. By substituting the joined intercept formula,
$$
             x=\sum_W 2^s V_W+2^L k,\qquad
             T^L x=\sum_W A_W+3^q k .                             \tag{4}
$$
The first identity follows modulo $2^L$ from the prescribed
parities, then the second holds exactly. The integer k has
boundedly many choices for x in I, since each summand in
the first equation is below $2^L$. Fix k too.

Let $\sigma_W$ be the pushforward from §2 to
$A_W\bmod 2^m$. The first test in (1) implies
$\gamma a\ge m-\epsilon L$ for **all** three pieces.
We claim
$$
           E(\sigma_W)\le
                  2^{-m+\epsilon L+o(L)}r_2^u r_3^{k_V}.          \tag{5}
$$

Indeed for one residue of $A_W-A_{\widetilde W}\bmod2^m$
there are at most
$$
                       2^{H-m+\epsilon L+o(L)}                   \tag{6}
$$
different integers $D_W-D_{\widetilde W}$.
Here is the Subspace Theorem argument for completeness.
Comparing two pairs, the difference of these two integer
differences is $J-K$, where
$2^m N\mid J,\ K=3^a\Delta V$ and $|\Delta V|\le2N$,
with $\Delta V$ the corresponding difference of pair
differences of the lifts. The odd factor $3^{q-a}$
cancels. Suppose
$$
              0<|J-K|\le 2^{-\delta L}\min(3^a,2^m)
$$
for some fixed $\delta>0$. Neither J nor K can vanish
by divisibility. Also $|J|\le 3\cdot3^a N$ and $K/J\to1$.
The product of the forms $J,J-K$ at infinity and the
coordinate forms at two and three in normalized absolute
values is at most
$$
           \frac{|J|\,|J-K|}{2^m N\,3^a}\le 3\cdot2^{-\delta L}.
$$
The integer pair has height $2^{O(L)}$. The rational
S-adic Subspace Theorem confines such pairs to finitely
many lines, impossible for nonzero $J-K$ with $K/J\to1$.
Using the range of D from §2 and then letting $\delta$
tend to zero proves (6).

In each residue bin apply Cauchy–Schwarz to the masses
coming from the different integer differences. Squaring
and summing costs at most the factor (6), since splitting
the mass of an integer difference among several bins
can only reduce its sum of squared masses. Now (3) gives
(5). This is the cancellation of the possible rise H
against the size of the interval of pair differences.


## 4. Four-way convolution

For the final m steps use independent reference bits of
bias $p_2$. Write z for their starting residue modulo
$2^m$, thus with law $\mu_m$. A necessary condition for
the four words to describe an actual path is
$$
                       z=\sum_W A_W+3^q k \pmod{2^m}.
$$
By Fourier inversion and Hölder with four exponents 4,
its total mass under the restricted product laws is at most
$$
             E(\mu_m)^{1/4}\prod_W E(\sigma_W)^{1/4}.
$$
Indeed the four transforms are summed against a character
with the common factor $2^{-m}$. Absolute values suffice.

Write $L_3=\sum_W v,\ Q_3=\sum_W k_V$ for the total
length and grade assigned the ternary law. Put
$L_2=L+m-L_3$ and let $Q_2$ be the remaining total grade,
including the last m bits. Fix that last grade, or
restrict it after using the upper bound with $\mu_m$.
By (2) and (5), the log mass is at most
$$
     -m+\tfrac34\epsilon L+o(L)
        +\tfrac14(L_2\log r_2+Q_3\log r_3).
$$
Each contributing start has product mass
$p_2^{Q_2}(1-p_2)^{L_2-Q_2}p_3^{Q_3}(1-p_3)^{L_3-Q_3}$.
Distinct starts in I give distinct word tuples, since
the first L bits already determine the residue modulo
$2^L$. Dividing by the individual mass bounds the log
count above by
$$
    -m+\tfrac34\epsilon L+o(L)+e_2 L_2+e_3 L_3-d_2 Q_2-d_3 Q_3 ,
$$
where
$$
 \begin{aligned}
    e_2&=-\log(1-p_2)+\tfrac14\log r_2,&
    e_3&=-\log(1-p_3),\\
    d_2&=\log(p_2/(1-p_2)),&
    d_3&=\log(p_3/(1-p_3))-\tfrac14\log r_3 .
 \end{aligned}
$$
The two biases were chosen to make $d_2,d_3$ nearly equal.
We have $e_3>e_2,\ d=\min(d_2,d_3)>0$,
$L_3\le L$ and $Q_2+Q_3\ge\alpha(L+m-\epsilon L)$ by (1).
The upper rate per L is therefore at most
$$
          -\tfrac13+\tfrac34\epsilon+e_3+e_2/3
                -d\alpha(4/3-\epsilon)
                        <0.933815<1-g .
$$
The strict numerical comparison is checked rationally in
[check_fourier.py](check_fourier.py). All frozen data have
only polynomially many choices, including the bounded
number for k, with no dependence on the translation in
the error estimates. This proves (1).

When ignoring the small moment losses and using bias
$\alpha$ the corresponding rate would be
$1-\frac43(1-h(\alpha))$ with h binary entropy. We do
not assert that limiting rate or a matching lower bound.
