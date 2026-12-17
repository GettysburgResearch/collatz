# A separation theorem in two consecutive octaves

**Proposed written result, elementary.** Keep the odd Collatz states
$x_i$ and gaps $a_i$ with $2^{a_i}x_{i+1}=3x_i+1$. On a segment
confined within a factor strictly below four, lifting each odd state
by zero or one doublings produces a rotation with a binary choice of
additive term. Differences of two lifts are transported backwards by
**deterministic nearest rounding**. We show that three distinct lifts
with a common rotation word cannot travel indefinitely at bounded
distance. There is also a finite test giving initial separation 939
over 256 steps. A bound on all two-octave residence times remains open.

[Paper 222][order] treats the ordering of odd states within a factor
of two, and [paper 326][mech] gives source restrictions for perturbed
mechanical words. Here the original odd clock can change at every date
relative to a mechanical word. The normalization is crucial.

## 1. Normalization and the uniform obstruction

Let $\gamma=\log_2 3$, $\rho=\gamma-1$,
$\theta_i=\{\theta+i\rho\}$ and
$$
             s_i=s(\theta_i)=\lfloor\gamma+\theta_i\rfloor
                   \in\{1,2\}.
$$
A lift means a positive integer path satisfying
$$
           2^{s_i}z_{i+1}=3z_i+r_i,\qquad r_i\in\{1,2\}.           \tag{1}
$$
The proof of separation works whenever all the paths at each
date use a common pair of consecutive perturbations.

**Theorem.** For each integer $M\ge1$ there is a computable $L(M)$,
independent of $\theta$, such that no three lifts on the first
$L(M)$ steps from distinct initial values have span at most $M$
at **every** date from zero through $L(M)$.

Here is a sufficient condition producing (1). On an odd Collatz
segment of $N$ steps with
$$
           Y\le x_i\le CY,\qquad C\exp(N/(3Y))<4,
$$
write $A_i=\sum_{j<i}a_j$, $w_i=3^i2^{-A_i}x_0$ and
$Y_*=Y\exp(-N/(3Y))$. The product formula
$$
         x_i/w_i=\prod_{j<i}(1+1/(3x_j))
$$
gives $Y_*\le w_i<4Y_*$. Choose $d_i\in\{0,1\}$ so that
$2Y_*\le2^{d_i}w_i<4Y_*$ and put $z_i=2^{d_i}x_i$. Then
$$
         s_i=a_i+d_i-d_{i+1},\quad r_i=2^{d_i},\quad
         \theta_i=\log_2(2^{d_i}w_i/(2Y_*)).
$$
Indeed the doubled linear parts have ratio $3/2^{s_i}$,
which gives precisely the rotation and the floor above, and the
odd recurrence gives (1). This uses the linear part only in
choosing the octave. Rounding the actual $x_i$ to an octave at
each step can introduce extra cuts.

In particular one may compare any three subsegments having the
same word of $s_i$'s. Distinct odd states lift to distinct integers.
For a simple segment and fixed $C<4$, the condition on $N/Y$ is
automatic for large $Y$. To see this directly, let $l=\lfloor
\log_2 Y\rfloor$. Except for the last $l$ odd states, the next
$l$ shortcuts (one division by two per step) include $q$ odd
departures and end at a value at least $Y$, since the intermediate
even states are at least the next odd state. Their endpoint is
at most $3^q2^{-l}CY+(3/2)^l$. Thus $q\ge0.6l$ eventually.
There are at most $2^{l h_2(0.6)}$ such parity strings, with
$h_2$ the binary entropy. Each specifies one residue modulo $2^l$
by repeated inversion modulo powers of two, costing $O_C(1)$
possible starts. This gives $N=o(Y)$.

## 2. A finite ordered system over the rotation

Order of distinct lifts is preserved because a difference $P\ge1$
has next numerator at least $3P-1>0$. For a positive difference
at consecutive dates,
$$
       P_i=R_{s_i}(P_{i+1}),\qquad
       R_s(k)=\left\lfloor\frac{2^s k+1}{3}\right\rfloor.          \tag{2}
$$
This follows from $|2^{s_i}P_{i+1}-3P_i|\le1$.
Both $R_s$ are nondecreasing and send positive integers to positive
integers. In three ordered lifts the two successive gaps and their
sum all follow (2).

We first prove a description of **all** paths (2) confined to
$[1,M]$ on a sufficiently long interval. Put $D=\{1,\ldots,M\}$ and
$F_s(k)=\min(M,R_s(k))$. For a phase $t$ let
$$
      A_n(t)=F_{s(t)}\circ F_{s(t+\rho)}\circ\cdots\circ
               F_{s(t+(n-1)\rho)}(D),
$$
with arguments read modulo one. These nonempty sets decrease by
inclusion as $n$ increases. For each $n$ the word is right-continuous
and constant on intervals obtained by cutting $[0,1)$ at
$\{-i\rho\}$ for $1\le i\le n$. Every possible word occurs on an
interval of positive length.

Choose a word attaining the minimum image size over all $n,t$.
Every sufficiently long rotation word contains it, by density of
the irrational rotation and compactness applied to translates of
an open subinterval of its phase interval. Composing on either side
cannot increase the image size. Thus for some $h$, every $A_n(t)$
with $n\ge h$ has the same size $r$. By nesting, $A_n(t)=A_h(t)$
for $n\ge h$. This is effective by searching for $h$ for which
every word of length $h$ and $h+1$ gives one common size. That
test forces $A_h(t)=A_{h+1}(t)$ for all $t$, hence stabilization.

Let $f_1(t)<\cdots<f_r(t)$ be the entries of $A_h(t)$.
On this set the transition onto the preceding set is a
nondecreasing surjection of equal finite cardinalities, hence an
order-preserving bijection. Therefore
$$
                      f_j(t)=F_{s(t)}(f_j(t+\rho)).
$$
A path (2) of length $N\ge h$ confined to $D$ lies on **one fixed**
section $f_j$ through dates $0,\ldots,N-h$. This follows by membership
in the image using its remaining steps, then preservation of index.
Take $N$ long enough for the first $N-h$ phases to visit every
interval of the length $h+1$ partition. This can again be done
uniformly and effectively by the same compactness argument or by
checking finite rotation nets. On these dates the actual path obeys
(2) without clipping. All the relevant functions are constant on
each of these half-open intervals, so the entire section obeys
$$
                    f_j(t)=R_{s(t)}(f_j(t+\rho))                 \tag{3}
$$
at every phase.

All these finite searches can use rational comparisons. The order
of rotation points is the order of $3^i/2^{\lfloor i\gamma\rfloor}$
for the corresponding signed integers $i$.

## 3. The value at the cut is odd

Let $f$ be any of the sections satisfying (3). Its possible interior
discontinuities are $t_i=\{-i\rho\}$, $1\le i\le h$. In particular
$f$ is continuous at $\rho$. Write $m=f(0)$ and $k=f(\rho)$.
Then $m=R_1(k)$ and $f(1-)=R_2(k)$.

If $m$ were even, $|2k-3m|\le1$ would force $2k=3m$, hence
$f(1-)=2m$. The left and right values of (3) at $t_1$ would be
$R_1(2m)$ and $R_2(m)$, equal. At each $t_i$ for $i\ge2$ the
symbol $s$ is locally constant and the argument on the right
crosses $t_{i-1}$. Induction excludes all jumps. A constant
section cannot have $f(1-)=2m>m$.

In fact each section is nondecreasing with $f(1-)=2m-1$. For odd
$m$ the other possibility is $f(1-)=2m+1$. In that case the jump
at $t_1$ is nonpositive since $R_1(2m+1)\ge R_2(m)$.
Every later possible jump has the same weak sign by monotonicity
of the maps, impossible since $2m+1>m$. For $f(1-)=2m-1$ the
sign is nonnegative instead.

Apply this to the two successive gaps and their sum. Since the
sampled phases visit every partition interval, their three sections
would satisfy the sum identity at zero. Three odd integers cannot
do so. This proves the theorem.

## 4. A finite bound for short comparisons

The [checker](check_two_octaves.py) also verifies the following
independent finite assertion by exact forward enumeration of
differences. At $M=2048$, the first 110 symbols at phase zero
already preclude the three bounded differences. Every phase sees
this word starting at one of $0,\ldots,146$. Thus $L(2048)=256$
is an admissible bound.

For the largest difference $P_i$ the rotation gives
$G_{j,i}=3^{i-j}2^{-\sum_{l=j}^{i-1}s_l}=2^{\theta_i-\theta_j}<2$.
Equation (2) thus gives
$$
                 P_i\le G_{0,i}P_0+
                             \tfrac13\sum_{j<i}G_{j,i}
                       <2P_0+2i/3 .
$$
If $P_0\le938$, then $P_i<2048$ through $i=256$. Hence any three
distinct starting values supporting the same rotation word for
256 steps have initial span at least 939. This finite conclusion
can be strengthened by the same search, with no inference about
the asymptotic size of $L(M)$.

The proof permits two trajectories at bounded distance. Its
obstruction to three only concerns their *common* word. It does
not exclude an orbit staying in two octaves for a long time when
their lower endpoint grows, and does not decide escape or cycles.

[order]: https://rstation.ai/problems/collatz/papers/222
[mech]: https://rstation.ai/problems/collatz/papers/326
