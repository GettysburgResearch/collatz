# Sampling a target by the last visit before a low level

**PROPOSED written theorem.** In [SAMPLE](SAMPLE.md) a
target was chosen uniformly. Here a random orbit chooses
the target. A simple change of measure changes the tail
exponent from two to **one**. The statement retains a
power range and applies without any assumption on cycles
or escapes. [LAST](LAST.md) considers the actual last visit
over all future time.

Use the shortcut $T$, the hitting density $\delta_y$, the
variable $P(y)=\nu y\delta_y$, $D$, Haar trits m, $C_*$ and
$U_k$ of SAMPLE. Sample $x$ uniformly from the positive
integers up to X, taking $X\to\infty$ **first**. This defines
probabilities at each fixed Y. Next take $Y\to\infty$. Put
$$
  I_Y=[Y,2Y),\qquad M=\sqrt Y,\qquad
  k=\lfloor(\log_3 Y)/20\rfloor,\qquad
  h=\lfloor(\log_2 Y)/4\rfloor .
$$
Stop at the first state $\le M$. Select the last state y in
$I_Y$ before stopping. Leave it undefined if the orbit
does not stop or there is no visit. This failure has
probability $O(Y^{-0.01})$ by [FLOOR (1)](../slopes/FLOOR.md),
using its elementary version with exponent $0.03$, since no
step can skip the entire interval downwards. The probabilities
exist by the finite-defect result cited in
[APPLICATIONS §4](../slopes/APPLICATIONS.md). At fixed Y the
choice is invariant under one step for $x\ge 2Y$.

## 1. Statement

For the chosen y and $B(y)=P(y)$ or $D(y)$,
$$
 \boxed{\displaystyle
    \Pr\{B(y)>t\}\sim \frac{2C_*}t
        \qquad(t\to\infty,\quad t\le Y^{10^{-6}}).}                 \tag{1}
$$
In particular this is an assertion about the density of **all**
starts ever reaching the selected integer y, not only of the
starts selecting it.

Let $(X_i)_{i\ge1}$ be independent steps taking the values
$-\log2$ and $\log(3/2)$ with probability $1/2$ each. Write
$S_i=X_1+\cdots+X_i$, and $\mathcal L$ for the law of these
steps. Without the condition in (1), the joint limiting law of

* $v=\log(y/Y)$,
* the future parity sequence from y, written with these two
  steps respectively for even and odd,
* the ternary integer y and the pair $(D(y),P(y))$

is the following probability measure. All digit coordinates
can be read in the product topology.
$$
 \boxed{\displaystyle
   \frac{dv}{\nu}\,\mathbf1_{0\le v<\log2}
     \mathbf1_{\{v+S_i<0\ \forall i\ge1\}}\,d\mathcal L
    \quad\times\quad
    D(z)\,dm(z)\quad\times\quad
    \delta_{(D(z),D(z))}.}                                        \tag{2}
$$
The final symbol is a point mass. The new ternary input has
density D with respect to Haar. The first factor, including
$d\mathcal L$, still gives the conditional law of the position
and future parity sequence under (1). The conditional size
ratio $B(y)/t$ has limiting survival function $1/u$ at $u\ge1$,
independent of those coordinates.

## 2. Controlling atypical targets under this sampling

For a subset E of the octave, including very sparse ones,
$$
       \Pr\{y\in E\}\ll Y^{-1/10000}+\sqrt{|E|/Y}.                 \tag{3}
$$
Cut any path up to a visit in E before stopping at the **first**
maximum of its score $11i-20Q_i$. The cut state z is a strict
record and $z>M$. Its event costs $O(1/z)$ uniformly in X by
[FLOOR (4)](../slopes/FLOOR.md). The rest is a root.

For roots of length at least $n=\lfloor k/2\rfloor$ charge z
only **once**, regardless of the number of visits. The proof of
SAMPLE (4), with z there playing the role of the inverse x,
bounds the sum of $1/z$ by $O(Y^{-1/10000})$. This part
applies even to visits to the deleted sites. For shorter roots
w ending at y, $z=(y-b_w)/a_w$ with $b_w\le(3/2)^n$ the
nonnegative additive part. Thus $1/z\ll a_w/Y$. On units the
short sum of $a_w$ is $O(U_k(y))$ by SAMPLE §4. On nonunits
only the empty root is possible, since a nonempty root begins
odd. This case costs at most $O(|E|/Y)$.

Uniformly on an octave the fraction with $U_k(y)>s$ is
$O(s^{-2})$ for $s\ge1$, **without an upper cutoff**. Indeed,
$U_k(z)\ll D(z)$ pointwise by VARIATION (11) and truncated
root comparison, and on the entire octave each class of k
trits has weight at most twice its Haar measure. Now use
[TAIL (14)](../harmonic/TAIL.md). Summing this weak quadratic
tail on E by splitting at $\sqrt{Y/|E|}$ proves (3), with
the empty case understood separately.

## 3. Localizing the last visit

For $y\in I_Y$ put $L_h(y)=1$ when $T^i y<Y$ throughout
$1\le i\le h$, and zero otherwise. Outside $O(Y^{1-1/25000})$
sites in the octave we have the **exact** statement
$$
           \Pr\{\text{selected state is }y\}=\delta_y L_h(y).     \tag{4}
$$
Work on G of SAMPLE §2. There the path reaches $[1,M]$,
and no start can hit y after an earlier low visit. The
first h future states exceed M by halving. If there is
no return until the low visit, each intervening state
must be below Y since no downward jump skips the octave.
Hence it suffices to discard the y with a visit to $I_Y$
at some date $j>h$ before the first low visit.

At the last strict record r up to j from y, the record
state z satisfies
$$
              M<z\le 2Y e^{-\lambda r}+C_\beta,\quad
       \lambda=\log 2-\tfrac{11}{20}\log3>0.088.
$$
The root length $l=j-r$ must obey
$Y+1\le(3/2)^l(z+1)$. Thus $l\log(3/2)\ge \lambda r-O(1)$
and $l\ge h-r$. In particular $l\ge h/7$ for large Y.
Count record states $M<z\le3Y$ with a root of length
$\lfloor h/7\rfloor$ by the complete-period and entropy
bound of SAMPLE §2. Summing their record costs $O(Y/z)$
gives at most $O(Y\log Y\,2^{-0.007\lfloor h/7\rfloor})$
starting y. This and the errors in SAMPLE prove (4).

## 4. Passing to a product probability

We record the error budget since convergence of probability
measures alone would not give (1). For any subinterval J
of $[0,\log2)$ and any prescribed first h binary parities
from any collection F, define
$$
   \Lambda_h(J,F)=
    \int_J \Pr_{\mathcal L}\{F,\ v+S_i<0\ (1\le i\le h)\}
                                                             \,dv/\nu .
$$
Fix A, let $\rho=C_A(\log Y)^{-A}$ be the relative error in
SAMPLE (2), and take Y large. The joint probability on the
left of (1) with $v\in J$ and F lies between
$$
 \begin{split}
 (1-\rho)\Lambda_h(J,F)
       \int U_k\mathbf1_{U_k>t/(1-\rho)}dm-O(Y^{-1/60000}),\\
 (1+\rho)\Lambda_h(J,F)
       \int U_k\mathbf1_{U_k>t/(1+\rho)}dm+O(Y^{-1/60000}).
 \end{split}                                                       \tag{5}
$$
An extra trit restriction through k can be put in both the
probability and the integrals.

Indeed the exceptions in (4) and SAMPLE (2) cost
$O(Y^{-1/50000})$ by (3). On the other sites insert
$\delta_y=P(y)/(\nu y)$ in (4), sandwich using SAMPLE
(2) and restore these sites to the **model sums** at the
same cost by the weak quadratic bound in §2.
For a fixed parity prefix write $T^i y=e^{S_i}y+b_i$,
$0\le b_i\le(3/2)^h$. Replacing all the strict inequalities
$T^i y<Y$ with $v+S_i<0$ changes the interval of v by
length $O((3/2)^h/Y)$. Indeed the change in each upper
log endpoint is at most that large and one takes the
minimum. Jointly with a prescribed k-trit class the
integers form one class modulo $2^h3^k$. Summing $1/y$
on the corresponding interval costs the log length
divided by the modulus with error $O(1/Y)$. After
multiplication by the model weights the total error
is $O((2^h3^k+(3/2)^h)/Y)$ since $\int U_k\,dm\ll1$.
This proves (5).

The weak quadratic bound holds for D and $U_k$ on Haar
inputs as well. Hence the exceptional set for Haar in
SAMPLE (2) has integral $O(Y^{-1/50000})$ against either.
By another sandwich we may therefore use D in the integrals
in (5), changing the thresholds and prefactors by factors
$1+O(\rho)$. For $\tau\to\infty$,
$$
  \int D\mathbf1_{D>\tau}\,dm
     =\tau m(D>\tau)+\int_\tau^\infty m(D>u)\,du
                          \sim 2C_*/\tau
$$
by TAIL. This yields the claimed tail estimate including
any fixed position interval and parity cylinder, once we
check the normalization. It also permits multiplying the
threshold by any fixed $u\ge1$.

To see the normalization let $W=\sup_{i\ge0} S_i$ with
$S_0=0$, $V=\sup_{i\ge1} S_i$. The negative drift gives
finite means by an exponential moment. Then
$V=X_1+W'$ with $W'$ distributed like W. Thus
$$
 \int_0^{\log2}\Pr(v+S_i<0\ \forall i\ge1)\,dv
     =\mathbb E(-V)_+=\mathbb E(W-V)=\nu ,
$$
using $V\ge-\log2$. This also proves convergence of the
finite horizon masses by monotone convergence. Finally
$\int D\,dm=1$ by VARIATION and TAIL. To obtain (2) test
fixed cylinders, position intervals, and bounded continuous
functions of both amplitudes. Truncate at a large fixed
height by the weak quadratic bound in (5) and then use
the relative estimates and uniform continuity. This proves
the result.
