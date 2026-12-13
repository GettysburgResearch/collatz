# Sharp finite-width corrections in a parity tube

**PROPOSED written theorem, using the stationary entropy input
of [INPUTS §1](INPUTS.md).** At a rational constant slope
the sharp exponential count at the best terminal has a
finite matrix formula. At irrational constant slopes the
phase averages in §6 give bounds converging to the
exact exponent. For a general measurable profile
below the inverse entropy threshold, the penalty for a
large fixed tube width C has leading term proportional
to $C^{-2}$ with an explicit coefficient. These claims
also hold on the **worst translation** of the natural
interval. They use no supplied-state hypothesis. The
uniform upper estimates cover the first-hit problem,
but the matching constructions here select favorable
ternary terminals.

## 1. Results

Use the notation and compact slope range of
[TIGHT §1](TIGHT.md), in particular
$$
 \begin{gathered}
 T(x)=(3^b x+b)/2,\quad b=x\bmod2,\quad
 \gamma=\log_2 3,\quad G(v)=H_2(v)-\gamma v,\\
 Q(t)=\int_0^t p,\quad k=\lfloor nQ(1)\rfloor,\quad
           I=\int_0^1 G(p(t))\,dt .
 \end{gathered}
$$
The measurable profile is bounded away from zero
and from the positive root $\theta_*$ of G, with
$0<a\le p(t)\le b<\theta_*$. The letter b also denotes
this upper bound when discussing the profile.

For fixed $C\ge1$ require exactly k odd departures
in n steps and
$$
          |q_j(x)-nQ(j/n)|\le C\qquad(0\le j\le n).               \tag{1}
$$
Let $M_n(C)$ be the largest count of such positive
starts with a common terminal $T^n x=z$. Define
$$
    A^+(C)=\limsup_n n^{-1}\log_2 M_n(C),\qquad
    A^-(C)=\liminf_n n^{-1}\log_2 M_n(C).
$$

**Rational constant slope.** If $p=r/D$ is constant
in lowest terms, let $\rho$ be the spectral radius
of the adjacency matrix on the integers in
$[-CD,CD]$ with allowed increments $-r$ and $D-r$.
Then
$$
               \boxed{A^+(C)=A^-(C)
                              =(\log_2\rho-\gamma p)_+.}         \tag{2}
$$
For instance at $p=1/2$ this is
$$
       \left(\log_2\left(2\cos\frac{\pi}{2\lfloor2C\rfloor+2}
                              \right)-\frac\gamma2\right)_+ .
$$
This follows from the sine eigenvector of the path
adjacency matrix.

**Large C.** For either sign and any admissible
profile,
$$
        \boxed{\displaystyle
          \lim_{C\to\infty} C^2\big(I-A^\pm(C)\big)
           =\frac{\pi^2}{8\ln 2}\int_0^1 p(t)(1-p(t))\,dt .}      \tag{3}
$$
The order of limits matters. No joint error estimate
with C and n both varying is claimed.

**Translations.** The rates $A^\pm(C)$ are unchanged
if $M_n(C)$ counts starts in the most favorable interval
of $2^L$ consecutive positive integers, with no condition
on the terminal, where $L=\lceil n-\gamma k\rceil$.
Indeed (1) bounds the odd count on every suffix of
length l by $bl+2C$. As $\gamma b<1$, affine composition
gives
$$
                    T^n x=2^{\gamma k-n}x+O_{b,C}(1)
$$
by the geometric sum over suffixes. Hence one input
interval gives only $O_{b,C}(1)$ possible terminals,
and all starts at any one terminal are covered by
$O_{b,C}(1)$ such intervals.

## 2. Two bounds and the rational formula

Let $N_n(C)$ count all binary words satisfying (1)
and the final grade. We always have
$$
                  M_n(C)\ge\max(1,3^{-k}N_n(C)).                  \tag{4}
$$
Increments of the floor profile give at least one
word. Each word has one residue class of starting
integers modulo $2^n$. Increasing the start by
$2^n$ increases the terminal by $3^k$. Thus all
words mapping to the most frequent terminal class
modulo $3^k$ can be realized at one sufficiently
large positive terminal.

For an upper bound we use the marked stationary
gap laws of [TIGHT §§2–3](TIGHT.md). Use a sequence
of maximizing families and pass to a subsequence
attaining the limsup. At gap mark $0<u<Q(1)$ put
$$
                v=p(Q^{-1}(u)).
$$
Almost every ergodic component $\xi$ there has mean
gap $1/v$. With mixing law $\Pi_u$ and entropy rate
$h_\xi$ in bits per gap, TIGHT (7) gives
$$
        A^+(C)\le
             \int_0^{Q(1)}\int(h_\xi-\gamma)_+
                                        \,d\Pi_u(\xi)\,du .       \tag{5}
$$

For $p=r/D$ the path $D q_j-rj$ follows precisely
the graph in §1. The graph is strongly connected
and has period D. In fact each D consecutive states
have a directed cycle through them all by adding
$-r$ modulo D inside this interval. Consecutive
cycles overlap. Every return time is divisible by D
by the same congruence. The required terminal state
$D\lfloor np\rfloor-rn$ is the representative of
$-rn$ in $[-D+1,0]$. It is in the cyclic class
reached after n steps. Thus by Perron–Frobenius
$$
                         N_n(C)\asymp_{p,C}\rho^n
$$
for large n.

Every m consecutive gaps in the limiting laws come
from binary paths on this graph. Indeed for fixed
m the property holds before passage to the limit
except for the negligible cyclic boundary. These
paths have length $m/p+O_{p,C}(1)$ by (1), and
each path determines its gap list. The total number
of such paths is $O_{p,C}(\rho^{m/p})$, allowing all
initial states. Consequently $h_\xi\le(\log_2\rho)/p$
in (5). With (4) this proves (2).

## 3. A confinement estimate

We state the probability facts for (3) in natural
logarithms. Write $\lambda=\pi^2/8$. Standard Brownian
motion killed at the ends of $(-r,r)$ has transition
density at time V
$$
 \frac1r\sum_{j\ge1}
     \sin\frac{j\pi(x+r)}{2r}\sin\frac{j\pi(y+r)}{2r}
                 \exp(-j^2\lambda V/r^2).
$$
This is the sine expansion of the Dirichlet heat
kernel for $\tfrac12\partial_x^2$. Consequently
for $r=1$, starting at any $|x|\le1/2$, the probability
of staying inside and ending in $(-1/2,1/2)$ is at
least $c_0 e^{-\lambda V}$ for all sufficiently
large V. Indeed the first eigenfunction is uniformly
positive there and the remaining terms are
$O(e^{-4\lambda V})$. In any fixed interval of
radius r the probability of staying inside from any
starting point is at most $C_r e^{-\lambda V/r^2}$
for $V\ge1$ by the same expansion.

We will use a fixed large K and $m=\lfloor KC^2\rfloor$.
For independent centered increments of uniformly
bounded fourth moments and variances uniformly bounded
above and away from zero, interpolate their partial
sums linearly at times $i/C^2$ after division by C.
Extend constantly over the last fraction of a step
to K. On any subsequence where the deterministic
cumulative variance divided by $C^2$ converges
uniformly to a clock $A(t)$, these paths converge
in law to Brownian motion at times $A(t)$.
Indeed the finite-dimensional convergence follows
by the independent central limit theorem applied
to disjoint segments, with the fourth moment bound
giving Lindeberg's condition. For tightness the
fourth moment of an increment is
$O(|t-s|^2)$ by expanding over whole steps and
using linear interpolation for fractions of a step.
This gives the usual continuity criterion for tightness.
The variance clocks always have uniformly convergent
subsequences by the bounds on their slopes.

Two consequences will be needed.

* For independent geometric gaps of parameter
  $v\in[a,b]$, set $S_j=v(g_1+\cdots+g_j)-j$,
  $S_0=0$. Their centered increments have variance
  $1-v$. For any fixed $0<\eta<1$ and all sufficiently
  large fixed K,
  $$
    \Pr\{\max_{0\le j\le m}S_j-\min_{0\le j\le m}S_j\le2C\}
       \le C_\eta\exp\!\left(-\frac{\lambda K(1-v)}
                                                {(1+\eta)^2}\right)
                                                                      \tag{6}
  $$
  for all sufficiently large C, uniformly in v.
  In the Brownian limit the range event with threshold
  two is closed. Every such path starting at zero is
  covered by one of $O(1/\eta)$ open intervals of
  radius $1+\eta$ using a fixed mesh of possible
  centers in $[-1,1]$. Apply the upper heat-kernel
  bound. An extra factor two in $C_\eta$ allows
  passage to the discrete walks uniformly, by taking
  a convergent subsequence of v in any contrary
  sequence. The constant is independent of K.
* For independent Bernoulli bits of arbitrary parameters
  $v_i\in[a,b]$, let $S_j$ be the centered sum of the
  first j and $V=C^{-2}\sum_{i=1}^m v_i(1-v_i)$.
  With $|x|\le C/2$,
  $$
   \Pr\left\{\max_{0\le j\le m}|x+S_j|\le C,\
                                     |x+S_m|\le C/2\right\}
                      \ge c_1 e^{-\lambda V}.                    \tag{7}
  $$
  Again K is sufficiently large and fixed, C sufficiently
  large depending on K, and $c_1>0$ is independent
  of K. In a contrary sequence take limits of $x/C$
  and the variance clocks. The continuous limiting clock
  runs through all times up to the limit of V, and
  the strict inequalities give an open event in
  path space. Apply the Brownian lower bound with
  $c_1=c_0/2$.

## 4. Upper bound on the common-terminal count

A sharper form of the support constraint
[TIGHT (5)](TIGHT.md) holds in (5). Almost surely in
almost every component, for every fixed m,
$$
            \max_{0\le j\le m} S_j-\min_{0\le j\le m} S_j
                                                           \le 2C,\tag{8}
$$
with $S_j$ as in (6), now for the actual gaps.
The coefficient is exactly $2C$.

To see this, the uniform gap index $i+1$ has mark
$u\in[i/n,(i+1)/n]$. Its first m gaps have both
ends within $O_{C,m,a}(1/n)$ in rescaled time of
$Q^{-1}(u)$ by TIGHT (4), omitting a vanishing
endpoint fraction. For any subblock of those gaps
the difference between the actual grade and the
profile increment is at most $2C$. Replacing that
profile increment by v times the subblock length
costs $o(1)$ in mean. Indeed for a constant B
covering the above neighborhoods the error is
bounded by
$$
         n\int_{|t-Q^{-1}(u)|\le B/n}|p(t)-p(Q^{-1}(u))|\,dt ,
$$
with integration inside $[0,1]$. This tends to
zero at almost every u by Lebesgue differentiation
and the Lipschitz property of Q. It is uniformly
bounded. Pass to the marked limit by approximating
v in $L^1(du)$ by continuous functions as in TIGHT.
All subblock bounds together are exactly (8).

Compare an m-gap component marginal with independent
geometric gaps of parameter v. Their relative entropy
in bits, actual law first, is at most
$m[H_2(v)/v-h_\xi]$ as in TIGHT §4. By (8) it is
at least minus the binary log of the probability in
(6). Thus for fixed $\eta$, then large K and C,
$$
     \frac{H_2(v)}v-h_\xi
        \ge\frac{\lambda K(1-v)/(1+\eta)^2-\ln C_\eta}
                    {m\ln 2}.
$$
The right side tends to zero uniformly as C tends
to infinity, so the same lower bound holds with
$h_\xi$ replaced by $\max(h_\xi,\gamma)$ since
$G(v)/v$ is uniformly positive. Substitute in (5)
and use $du=p(t)\,dt$. Taking the lower limit of
$C^2(I-A^+(C))$, then sending K to infinity and
$\eta$ to zero, gives the lower bound on the loss
in (3).

## 5. Matching words and terminals

Take independent bits with parameters
$$
         v_i=n\int_{(i-1)/n}^{i/n}p(t)\,dt .
$$
For each fixed C all words in (1) have probability
$$
                    2^{-n\int_0^1 H_2(p(t))\,dt+o(n)}
$$
uniformly. To verify this, the difference in their
log probability from $-\sum_i H_2(v_i)$ is
$$
            \sum_i (b_i-v_i)\log_2(v_i/(1-v_i)).
$$
The step function of the log odds converges in
$L^1$ to that for p. Approximate the latter by any
fixed finite interval step function. For its terms
the sum is bounded independently of n by the partial
sum condition (1), allowing the rounding of endpoints.
The remaining error divided by n is at most the
$L^1$ approximation error in the limit. This proves
the assertion.

Use successive blocks of m bits as in §3, leaving
between m and $2m$ bits for a final block. Apply
(7) at each ordinary block starting with the
discrepancy x inherited from the previous one.
In the final block of length l, correct the discrepancy
linearly from x to $k-nQ(1)\in(-1,0]$. More precisely
add the constant $(k-nQ(1)-x)/l$ to each remaining
parameter, and use increments of the floor of
the resulting cumulative counts starting at the
actual grade. The modified parameters are in
$[0,1]$ for large C. The final grade is exact and
the discrepancy stays within C by the rounding
error of at most one. This prescribed completion
has probability at least $\min(a,1-b)^{2m}$,
independent of n.

Consequently (4) and the product of the block
bounds give
$$
    A^-(C)\ge I-\frac{\lambda}{C^2\ln 2}\int_0^1 p(t)(1-p(t))\,dt
                            -\frac{|\log_2 c_1|}{m} .
$$
Here we used $n^{-1}\sum_i v_i(1-v_i)\to\int p(1-p)$
as n tends to infinity at fixed C and K. Let C tend
to infinity and then K to infinity. This proves the
upper bound on the loss in (3), completing the proof.

## 6. Exact formula also at irrational constant slope

Suppose p is constant and irrational in the same
range. For a phase $u\in\mathbb R/\mathbb Z$ let
$F_m(u)$ count paths of length m in the **real**
interval $[-C,C]$ starting at any point congruent
to u, with increments $-p$ and $1-p$. Count the
starting point as part of the path. Put
$$
       L_m=\int_0^1\log_2 F_m(u)\,du,\qquad
                      B=\left\lceil\frac{2C}{\min(p,1-p)}\right\rceil .
$$
All $F_m$ are positive since one can keep the path
inside $[0,1)$ from a start there. The integral is
a finite sum over phase intervals. Then
$$
 \boxed{\displaystyle A^+(C)=A^-(C)=(\Lambda-\gamma p)_+,\quad
       \frac{L_m}{m+B}\le\Lambda\le\frac{L_m}m\quad(m\ge1).}       \tag{9}
$$
The inequalities determine $\Lambda$ since
$L_m\le m+\log_2(2C+1)$.

First, any two points $x,y\in[-C,C]$ with
$y\equiv x-lp\bmod1$ can be joined in $l\ge B$
steps while staying inside. Indeed $r=y-x+lp$
is an integer between zero and l. For the cumulative
number of up steps at date i take
$$
           \max\{0,\ i-(l-r),\ \lceil ip-x-C\rceil\}.
$$
This starts at zero, ends at r, and has increments
zero or one. Each term is at most $ip-x+C$ by the
endpoint bounds and $2C\ge1$, giving the upper
constraint, and the ceiling term gives the lower
constraint.

For each fixed m the function $\log_2 F_m$ is
bounded with only finitely many discontinuities.
Indeed the feasibility of each potential path is
tested by finitely many interval conditions on
the phase. The averages of this function along
rotations by $-mp$ or by $-(m+B)p$ converge to
$L_m$ uniformly in the initial phase by irrational
rotation equidistribution. Uniformity follows
first for trigonometric polynomials by summing
a geometric progression and then for these
interval step functions by continuous majorants
and minorants.

Split a length-n path into successive blocks of m
and a possible remainder. The phase at each block
start is determined regardless of earlier choices,
so multiplying the unrestricted $F_m$ gives
$$
       \limsup_n n^{-1}\log_2\max_u F_n(u)\le L_m/m .
$$
For the reverse bound start at zero, use B steps
before each free m-block and leave between B and
$2B+m$ steps at the end. For each free block all
paths counted by its $F_m$ may be chosen independently.
Join them using the preceding construction and end
exactly at $\lfloor np\rfloor-np$. Choices differing
even in the starting point of a free block produce
different full words since the full starting point
is fixed. The rotation by $-(m+B)p$ now gives
$$
       \liminf_n n^{-1}\log_2 N_n(C)\ge L_m/(m+B).
$$
This proves convergence to a common $\Lambda$
for the two word counts.

Finally the set of all length-l binary increment
strings allowed at **some** phase has size at
most $O(l+1)\max_u F_l(u)$. Indeed critical phases
occur only at $u=\pm C+ip\bmod1$, $0\le i\le l$,
and we can include the endpoints separately.
Each m-gap window in the limiting laws corresponds
to such a string of length $m/p+O_{p,C}(1)$ by
the same support argument as in §2. Hence
$h_\xi\le\Lambda/p$, proving (9) by (4) and (5).
