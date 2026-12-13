# The largest ascent before reaching the terminal scale

**PROPOSED written theorem.** Draw x uniformly on $1,\ldots,X$
and use the positive shortcut map $T(2v)=v,\ T(2v+1)=3v+2$.
Write $Q_j$ for the number of odd departures before date j,
and use
$$
 L=\log_2 X,\quad\gamma=\log_2 3,\quad\mu=1-\gamma/2,\quad
 t_*=L/\mu,\quad D=\lfloor t_*-L^{2/3}\rfloor,\quad
                 N=D-\lceil L^{1/3}\rceil .
$$
For a fixed real $2<a<4$ with $\log_2 a$ irrational put
$$
 A_a(i,j)=a^{Q_j-Q_i}2^{i-j},\qquad
 R_a(t)=\max_{0\le i\le j\le t} A_a(i,j).
$$
These use the bits of the **same** actual map T throughout.
For $a=3$ the score is the slope of the actual affine
transformation on the piece from i to j. Let $\kappa>0$
be the positive solution of
$$
                   1+a^\kappa=2^{1+\kappa}.
$$
Thus $\kappa=1$ at $a=3$. For every fixed $u>0$ a positive
constant $K_a$ of §1 gives
$$
 \boxed{\displaystyle
      \Pr_X\{R_a(D)\le uL^{1/\kappa}\}
                 \longrightarrow \exp(-K_a u^{-\kappa}).}        \tag{1}
$$
This is a Fréchet law. In fact the event in (1) is asymptotically
independent of **any** event of the data $(Q_D,T^D x)$, with
absolute $o(1)$ error uniform over those events. For any fixed
B the same limit holds conditionally on any such event of
probability $\ge L^{-B}$ if the maximum is taken through N
instead. The latter conclusion at N holds also for the Poisson
count described in §2.

We use [MASKS](MASKS.md) and its stated dependencies to pass
from short windows to the whole maximum. The random walk
part uses the classical nonarithmetic key renewal theorem
for positive spacings of finite mean. [MAXIMUM](MAXIMUM.md)
gives the result at **all later dates**, including the
effects of possible exceptional components.

## 1. The fair walk constant

On independent fair bits $\epsilon_i$ take the walk $S_0=0$
with increments $Z_i=\log(a^{\epsilon_i}/2)$.
They have negative mean. Strict convexity, negative derivative
at zero and growth at infinity of $\mathbb E e^{s Z_i}$
give the unique positive $\kappa$ above. Tilt by
$e^{\kappa S_j}$ through j, obtaining independent bits with
probability $a^\kappa/(1+a^\kappa)$ of one, and denote this
law by a star. Its drift is positive. Put
$$
 \tau_-=\inf\{j\ge1:S_j<0\},\quad
 \tau_+=\inf\{j\ge1:S_j>0\},\quad
 H=S_{\tau_+}\quad\text{under the tilted law}.
$$
The constant is
$$
 \boxed{\displaystyle
     K_a=\frac{\Pr_*(\tau_-=\infty)}{\mu\,\mathbb E\tau_-}
              \frac{1-\mathbb E_* e^{-\kappa H}}
                            {\kappa\,\mathbb E_* H}.}             \tag{2}
$$
Here $\tau_-$ has exponentially decaying tail under the fair
law by Chernoff's bound, and the tilted survival probability
is positive by the martingale $e^{-\kappa S_j}$ under that
law after an initial upward step. Also $0<H\le b=\log(a/2)$.

For $v\to\infty$ the probability of a peak above v during a
single excursion from a strict new minimum is
$$
  p_v=\Pr\{\max_{0\le j<\tau_-}S_j>v\}
     \sim e^{-\kappa v}\Pr_*(\tau_-=\infty)
                \frac{1-\mathbb E_* e^{-\kappa H}}
                     {\kappa\mathbb E_* H}.                       \tag{3}
$$
To derive it, let $\tau(v)$ be the first strict crossing
above v and $O_v=S_{\tau(v)}-v$. Summing over success
words stopped at the crossing gives
$$
 p_v=e^{-\kappa v}
       \mathbb E_*[e^{-\kappa O_v}\mathbf1_{\tau(v)<\tau_-}].
$$
Without the indicator, the expectation tends to the last
factor in (3). Indeed the successive strict ascending ladder
heights have independent increments of law H by restarting.
This law is nonarithmetic. Taking m successive negative steps
and then positive steps until the first strict crossing gives
heights dense in $[0,b]$, since $(\log 2)/b$ is irrational.
For the renewal process of these spacings use the test
$g(t)=\mathbb E_*[\mathbf1_{H>t}e^{-\kappa(H-t)}]$ on $t\ge0$.
It is bounded, compactly supported and of bounded variation,
hence directly Riemann integrable. Convolution with the renewal
measure at v gives exactly $\mathbb E_* e^{-\kappa O_v}$
by summing over the last ladder height at most v. The key
renewal theorem gives the limit $\int_0^\infty g/\mathbb E_*H$
as stated. To restore the indicator, first replace it by
$\mathbf1_{\tau_->m}$ for fixed m and $v>mb$. The cost is
at most $\Pr_*(m<\tau_-<\infty)$. Condition on the first m
steps and use the same overshoot limit at $v-S_m$.
Then let m grow. This proves (3).

## 2. From excursions to local tests

Put $v=\log(uL^{1/\kappa})$. For a finite bit sequence through
N, count the excursions from strict descending records,
including date zero, which achieve a rise strictly above v
before the next such record and by N. An unfinished excursion
at N counts if it has already succeeded. The maximum through
N exceeds $e^v$ exactly when this count is nonzero.

On fair bits the count tends to a Poisson variable of mean
$K_a u^{-\kappa}$, with convergence of all factorial moments.
Indeed successive complete excursions in an infinite sequence
are independent and have success probability (3).
The number completed by N divided by N tends to
$1/\mathbb E\tau_-$ by the law of large numbers. Bound the
count by the numbers of successes in deterministic numbers
of full excursions just below and just above
$N/\mathbb E\tau_-$, allowing a fixed small relative slack
and one extra upper excursion. These bounds hold outside
probability tending to zero and have binomial limits of
Poisson type since $N/L\to1/\mu$. Send the slack to zero.
For each L the count is bounded by successes in the first
$N+1$ whole excursions, with uniformly bounded exponential
moments for each fixed exponential parameter. Thus all
factorial moments converge too.

Let $h=\lceil L^{1/10}\rceil$. For the possible excursion
starting at date i, check strict descent compared with only
the last h dates and require success before the first drop
relative to this start within the next h steps. Truncate
both comparisons to $[0,N]$. The resulting indicator uses
one window of at most $2h$ bits. These local tests give
exactly the same count unless some contiguous interval
of length between h and $2h$ has nonnegative sum. Indeed
every interval of length at least h is a concatenation of
such intervals. Hence earlier comparisons for a descending
record are automatic when there is no exception, and an
excursion cannot survive h further steps. The exceptional
probability is $O_A(L^{-A})$ for every A under either law
by a union bound. Use Chernoff on fair bits, and for actual
starts also [MASKS (1)](MASKS.md) with $\delta=1/5$.

Expand each fixed factorial moment of the local count over
ordered tuples of distinct start dates. Apply MASKS (2) to
the intersection of their local tests with any event F
of $(Q_D,T^D x)$. The additive errors remain smaller than
any inverse power after summation, and the relative errors
are multiplied by bounded fair factorial moments.
The exceptional event above costs arbitrarily little even
for moments since the count is at most $N+1$.
Thus if $\Pr_X(F)\ge L^{-B}$, dividing through gives
convergence of every conditional factorial moment to that
of the same Poisson law, uniformly in F. This implies the
conditional Poisson limit, for instance by the method of
moments since the Poisson law has a finite exponential
moment. In particular (1) holds through N with the asserted
conditional version.

## 3. The last short piece and useful bounds

For any deterministic date $t\le D$, the suffix score obeys
$$
 \Pr_X\left(\max_{i\le t} A_a(i,t)>w\right)
                   \le w^{-\kappa}+O_A(L^{-A})\qquad(w\ge1).     \tag{4}
$$
Indeed with the same exceptional estimate as in §2 through
D, only the last h bits are needed. These bits have law
within $O_A(L^{-A})$ of fair by the count-only variant of
MASKS. Read them backwards under the fair law and use the
maximal inequality for $e^{\kappa S_j}$.
Summing (4) over $N<t\le D$ at $w=uL^{1/\kappa}$ costs
$o(1)$. For an arbitrary F of the terminal pair the **absolute**
error in independence through N is uniform by §2, using
the trivial estimate for $\Pr_X(F)<L^{-1}$. This proves (1)
and the absolute independence through D. Summing (4) over
all dates also gives
$$
            \Pr_X(R_a(D)>w)\ll Lw^{-\kappa}+O_A(L^{-A}).
                                                                    \tag{5}
$$

For later use the states through D are at least $2^{cL^{2/3}}$
outside probability $O_A(L^{-A})$, for some fixed $c>0$.
Indeed by MASKS at each date $t\le D$ and the binomial
tail one can require $|Q_t-t/2|\le L^{3/5}$ throughout,
and $x\ge X2^{-L^{3/5}}$. Now
$T^t x\ge x3^{Q_t}2^{-t}$ suffices. In particular on all
subintervals before D the actual ratios $T^j x/T^i x$
are $A_3(i,j)(1+o(1))$ uniformly since the total logarithmic
correction on these $O(L)$ dates is $O(L2^{-cL^{2/3}})$.
