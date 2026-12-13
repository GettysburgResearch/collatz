# An exactly uniform crossing and its ordinary binary sections

**PROPOSED written proof.** A stationary real Collatz sum, an
independent inverse sum with a different bias, and one independent
uniform variable produce an exactly uniform point of the unit
interval. Conditioning at prescribed points of that interval gives
probabilities on the odd binary integers. At one sequence of points
the relative masses of the cylinders through every fixed positive
odd integer have a gap between success and failure. The gap includes
cycles and escape with no speed hypothesis. Excluding its upper
alternative is open.

The argument uses elementary probability, including the strong law.
The one-sided tail of the inverse sum also follows from implicit
renewal theory. We give a proof from the uniform crossing, with no
input on density regularity of either sum or on ordinary trajectories.

## 1. Two sums with different biases

Use $F_e(y)=(3^e y+e)/2$ and $a_e=3^e/2$ for $e=0,1$. Let R
be the positive real stationary sum of the maps $F_e$ with fair
bits. Thus R has the law obtained by composing infinitely many
independent maps of this kind, outermost first, from zero.
Independently take bits $e_0,e_1,\ldots$ with probability $3/4$
of one. Put
$$
 q_j=\sum_{0\le i<j}e_i,\qquad A_j=3^{q_j}2^{-j},\qquad
 W=\sum_{j\ge0}\frac{e_j}{3A_j},\qquad
 X=-\sum_{j\ge0}\frac{e_j}{3A_j}\quad\text{in }\mathbb Z_2.       \tag{1}
$$
The W sum is real. The two real sums converge by the strong law,
using respectively $\tfrac12\ln3-\ln2<0$ and
$\tfrac34\ln3-\ln2>0$. The binary sum converges by its
increasing valuations on nonzero terms. If primes denote the
variables of the shifted sequence,
$$
       W=(e_0+2W')/3^{e_0},\qquad X=(2X'-e_0)/3^{e_0}.
$$
In particular $W\ge1$ almost surely. Both real maps defining W
take $[1,\infty)$ into itself, and starting the compositions at
1 gives the same limit. The bits of (1) are the shortcut parities
of X by the binary recursion.

Condition this future on $e_0=1$ and denote its variables by
$W^o,X^o$. In particular $W^o$ has the law of $(1+2W)/3$.
Take B independent and uniform on $(0,1/3)$.

**Uniform crossing theorem.** One has
$$
 \boxed{\displaystyle
               \Theta=\frac{R+B}{R+W^o}\sim\mathrm{Unif}(0,1).}    \tag{2}
$$
Also
$$
 \boxed{\displaystyle
      \Pr(W>u)\sim\frac1{2\ln(4/3)\,u}\quad (u\to\infty).}         \tag{3}
$$

Write $H(t)=\Pr(R\le t)$, zero for nonpositive arguments.
For $0<\theta<1$, use the following particular conditional law
of the odd binary integer $X^o$ given $\Theta=\theta$. Weight the
whole odd future by
$$
 g_\theta(w)=3\int 1_{\{0\le\theta w-(1-\theta)r<1/3\}}
                            (r+w)\,dH(r),\qquad w=W^o .          \tag{4}
$$
This has integral one at **every** such $\theta$. Denote the law
by $P_\theta$.

## 2. What the conditional laws read

For an odd integer x set
$$
       d_{n,\theta}(x)=2^{n-1}P_\theta(X^o\equiv x\bmod2^n)
                                \qquad(n\ge1).
$$
This is a relative density against Haar probability on the odd
binary integers. Use the actual shortcut orbit $T(y)=F_{y\bmod2}(y)$,
the initial n bits of this orbit for $A_n(x)$ in (1), and write
$$
       V_n(x)=T^n x-A_n(x)x
             =A_n(x)\sum_{0\le j<n}\frac{e_j(x)}{3A_j(x)}
             \ \ge0,\qquad \tau=\theta/A_n(x).
$$

**Binary section theorem.** Uniformly for all sequences of odd
cylinders, writing $V=V_n(x)$, one has
$$
 \begin{array}{ll}
   d_{n,\theta}(x)\to0
       &\text{if }\theta\to0,\quad \tau\to\infty,\\[2mm]
   d_{n,\theta}(x)=1+2 V H(\tau V)+o(1+\tau V^2)
       &\text{if }\theta\to0,\quad \tau\to0,\quad \tau V\to0 .
 \end{array}                                                       \tag{5}
$$
Here $H(t)\asymp t$ for $0<t\le1$, and $H(t)/t$ at these
arguments is a continuous periodic function of $\log_2 t$.

In particular choose $\theta_n=2^{-n/8}$. For every fixed positive
odd x,
$$
 \boxed{\begin{aligned}
  x\text{ reaches 1}&\quad\Longrightarrow\quad
                         d_{n,\theta_n}(x)\to0,\\
  x\text{ fails to reach 1}&\quad\Longrightarrow\quad
                         \liminf_n d_{n,\theta_n}(x)\ge1 .
 \end{aligned}}                                                    \tag{6}
$$
On an additional positive cycle basin the limit would equal one.
All formulas use the single probability law (2), without first
choosing the status of the observed cylinder. A common null set
of parameters is harmless if one uses (4).

For (6), write $\gamma=\log_2 3$. On the component of 1 the
shortcut counts are $n/2+O_x(1)$, giving $\tau\to\infty$ since
$1-\gamma/2>1/8$. On failure every odd state is at least three.
The integer at date j is at least one and at most
$x(10/3)^{q_j}2^{-j}$. Therefore
$$
       A_j\ge x^{-\gamma/\log_2(10/3)}2^{-\delta j},\qquad
       \delta=1-\gamma/\log_2(10/3)<1/8 .
$$
The strict inequality also follows from $3^{15}>10^7$.
Both $\tau$ and
$\tau V=\theta_n\sum_{j<n}e_j(x)/(3A_j(x))$
tend to zero. Since $H(\tau V)\asymp\tau V$ for positive
small arguments, (5) proves the lower bound, even when
$\tau V^2$ is unbounded. For bounded orbits V stays bounded.

## 3. Proof of the uniform crossing

Take doubly infinite bits, fair before index zero, tilted as in
(1) from zero onward, all independent. Let $\mathbb P$ be this
law. Form R from the past with index $-1$ outermost, and W from
the future. At date t write $R_t,W_t$ for the corresponding sums
with the cut moved to t. Simultaneously for every integer t these
sums are finite almost surely, since only finitely many bits have
changed their side of the cut. With $D_t=R_t+W_t$,
$$
 R_{t+1}=a_{e_t}R_t+e_t/2,\qquad W_{t+1}=a_{e_t}W_t-e_t/2,
 \qquad D_{t+1}=a_{e_t}D_t .
$$
If S shifts the cut from zero to one, the pushforward of
$\mathbb P$ has derivative $a_{e_{-1}}$ relative to the original
law. Only the bit at the new index $-1$ has changed law.
Consequently
$$
                       d\mathcal M=D_0\,d\mathbb P                 \tag{7}
$$
is shift invariant. Indeed $D_0(S^{-1}\omega)=D_0(\omega)/a_{e_{-1}}$.
This measure is sigma finite.

The ratios $r_t=R_t/D_t$ are nondecreasing, with
$r_{t+1}-r_t=e_t/(2D_{t+1})$. They go from zero to one.
In the past this follows by expanding $R_0$ from the infinite
past. The omitted tail when stopping at $-k$ is
$D_0R_{-k}/D_{-k}$ and tends to zero. In the future expand
$W_0$ in (1) to obtain the analogous tail $D_0W_k/D_k$.
For each fixed $0<\theta<1$ the event
$E_\theta=\{r_0\le\theta<r_1\}$ therefore has disjoint shifts
partitioning the space up to null sets. All such events have the
same $\mathcal M$ mass. In fact partition one by the shifts of
another and translate the intersections back. Integrating that
mass over $0<\theta<1$ gives
$$
 \mathbb E[D_0(r_1-r_0)]=\mathbb E[e_0/(2a_{e_0})]=1/4 .
$$
Thus $4\mathcal M(E_\theta)=1$ for each $\theta$.
An odd initial bit is necessary for this crossing. For that
bit its defining inequality becomes precisely the indicator in
(4). Conditioning the initial bit and integrating out R prove
that (4) has integral one. Given $R,W^o$ the density of (2)
at $\theta$ is three times $R+W^o$ on the same interval, apart
from immaterial endpoint conventions. This proves (2) and (4).

Here are some elementary bounds for use below. The fair R law has
no atoms. Otherwise there is a largest atom, and its two inverse
images would both have that same mass by stationarity. Iterating
the even inverse gives infinitely many distinct equal atoms,
since R is strictly positive. Also $H(t)=H(2t)/2$ for $0<t\le1/2$.
Every positive interval $(0,t]$ has positive mass by using enough
initial zero bits. This proves the assertions on H after (5).

Both tail probabilities are $O(1/u)$. For $u\ge2$ use (4) with
$\theta=1/u$. For $u\le w\le2u$ the allowed r interval has
length at least $1/3$ in a fixed compact positive interval.
The R law charges every positive open interval. To see this,
zero is in its support, so the support contains $F_1^k(0)$
for all k and their dyadic halvings. These are dense in the
positive reals, by $F_1^k(0)=(3/2)^k-1$ and irrationality
of $\log_2 3$. Compactness gives a uniform lower mass on the
r intervals. Thus $g_\theta(w)\gg u$ there, proving the W
tail bound by summation over octaves and the formula for $W^o$.

For R use $\theta=1-1/u$ and $u$ sufficiently large. The law of
$W^o$ charges a fixed interval $(1,1+1/50)$ by sufficiently many
initial one bits and a bounded remaining W. For
$4u/5\le r\le9u/10$ and this choice of w the indicator in
(4) equals one. Its weight there is $\gg u$. Sum over
multiplicative intervals of ratio $9/8$ to get the R bound.

## 4. The exact inverse tail

Write $h(v)=H(v)-H(v-1/3)$ and more generally
$$
 h_\theta(v)=H(v/(1-\theta))-H((v-1/3)/(1-\theta)).
$$
For $0<\theta\le1/2$ one has
$h_\theta(v)\ll\min(v,1/v)$ for $v>0$, by the bounds just proved.
On compact subsets $h_\theta\to h$ uniformly as $\theta\to0$.
Inside (4) we have $w\le r+w\le w/(1-\theta)$, so
$$
         3w h_\theta(\theta w)\le g_\theta(w)
             \le\frac{3w}{1-\theta}h_\theta(\theta w).             \tag{8}
$$

Consider the measures $\nu_L=L\,\mathcal L(W/L)$ on $(0,\infty)$
as $L\to\infty$. Their masses above b are $O(1/b)$ uniformly,
so every sequence has a vaguely convergent subsequence.
The inverse recursion for W makes each limit $\nu$ satisfy
$$
   \nu=\tfrac14(\times2)_*\nu+\tfrac34(\times(2/3))_*\nu .
$$
The shift $1/(3L)$ in the odd branch disappears on continuous
tests of compact support away from zero. Push $v\,d\nu(v)$
forward by the natural logarithm to get a translation-bounded
measure $\rho$ on the line. It is the mean of its translates by
$\ln2$ and $\ln(2/3)$. Iterating m times and comparing with the
additional translate by $\ln3$ shows that $\rho$ is invariant
under this last translate. Indeed the binomial weights and
their one-place shift differ in sum norm by twice the maximum
weight, tending to zero, and translates of a fixed compact test
have uniformly bounded integrals. The mean identity now gives
invariance under $\ln2$ as well. By density of this subgroup and
continuity on compact tests, $\rho$ is a multiple of Lebesgue
measure. Thus $d\nu=c\,dv/v^2$.

Use (8) and the integral-one identity at $\theta=1/L$ along
the same subsequence. The measures $L\,\mathcal L(W^o/L)$
have limit $(2c/3)\,dv/v^2$. The scaled test is bounded by
$C\min(v^2,1)$. Its tails at infinity are negligible by the mass
bound, and those below $\epsilon$ cost $O(\epsilon)$ by dyadic
summation. Taking the limit yields
$$
   1=2c\int_0^\infty h(v)\,\frac{dv}{v}
     =2c\,\mathbb E\ln(1+1/(3R))=2c\ln(4/3).                       \tag{9}
$$
For the final equality use stationarity of $\ln R$ under the
two fair branches. Its absolute integrability follows from the
bounds at both ends. This fixes the limit on every subsequence.
Taking the tail above one gives (3).

## 5. Proof of the binary sections

An odd parity prefix of length n and count q determines one odd
residue modulo $2^n$ and conversely. This follows by induction,
since adding $2^n$ preserves the prefix and changes the next
state by the odd integer $3^q$. Under the odd future its
probability relative to odd Haar is $2A_n/3$ by the bit weights.
Given this prefix $W^o$ has law $(V+W)/A_n$ by (1), with the
unconditioned W on the right. Hence (8) gives
$$
 J\le d_{n,\theta}(x)\le J/(1-\theta),\qquad
 J=2\mathbb E[(V+W)h_\theta(\tau(V+W))].                            \tag{10}
$$
The bound $J\ll1/\tau$ proves the first line of (5).

For the second, take first $W>\epsilon/\tau$ for fixed
$\epsilon>0$. By the vague limit in §4 its contribution to J
tends to
$$
                     2c\int_\epsilon^\infty h(v)\,\frac{dv}v .
$$
In fact apply the test $2(\tau V+v)h_\theta(\tau V+v)$ to
$\nu_{1/\tau}$ above $\epsilon$. It is uniformly bounded,
converges on compact subsets, and the limiting measure has no
atom at $\epsilon$. The displayed quantity tends to one as
$\epsilon\downarrow0$ by (9).

For bounded V the complementary part is $O(\epsilon+\tau)$
with a constant allowed to depend on an upper bound for V.
Use $h_\theta(u)\ll u$ and
$\mathbb E[W^2 1_{W\le b}]\ll b$ from the tail bound.
It remains by subsequences to treat $V\to\infty$. Fix
$0<\eta<1$. The middle region
$\eta V<W\le\epsilon/\tau$ costs $O(\epsilon/\eta^2)$ by
the same second-moment bound. On $W\le\eta V$ we have
$$
 h_\theta(\tau(V+W))=H(\tau(V+W)/(1-\theta))
$$
eventually since $\tau V\to0$. Its ratio to $H(\tau V)$
tends uniformly to one as first the sequence tends to its limit
and then $\eta\downarrow0$, by continuity and positivity of
the periodic quotient in §3. This region has probability tending
to one and $(V+W)/V$ lies in $[1,1+\eta]$. Send
$\epsilon\downarrow0$ before $\eta\downarrow0$.
This proves (5) by (10).

Uniformity of the marginal in (2) does not control the individual
sections in (6). In fact at each fixed n every cylinder density
tends to one as $\theta\downarrow0$ by (5). That convergence does
not suffice even at the successful point 1 on the specified scale.
