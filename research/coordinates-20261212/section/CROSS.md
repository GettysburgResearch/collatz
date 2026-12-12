# Correlation of two arithmetic copies of the joint density

**PROPOSED written theorem.** This is a finite quantitative
counterpart of [CODING](CODING.md). Use
$G=(\mathbb R\times\mathbb Z_3)/\mathbb Z$ with Haar
probability and let $\mu$ be its projected joint stationary
law there. Define $h_n$ to be the density on G obtained by
applying n independent fair branches to a uniform seed in
$[0,1)\times\mathbb Z_3$ and projecting the result. The
measure with this density is only a finite approximation.

Take an integer $a\ge1$ prime to six. Let E be any nonempty
finite set of odd torsion points permuted by both two and
three, for example the orbit of a single torsion point.
Write
$$
       I_n(a,E)=\frac1{|E|}\sum_{\xi\in E}
                      \int_G h_n(z)h_n(a z+\xi)\,dz .
$$
We obtain the uniform estimates
$$
 \boxed{\begin{aligned}
  \frac1N\sum_{n<N} I_n(a,E)&\ll 1+v_2(a-1)  &&(a>1),\\
  \frac1N\sum_{n<N} I_n(1,E)&\ll 1+\log q
                       &&(0\notin E,\ E\subseteq G[q]).
 \end{aligned}}                                                   \tag{1}
$$
Here and below n starts at zero, q is prime to six.
The second line will follow from a separate argument at
equal grades. Compare the self-correlation at $a=1$ and
$E=\{0\}$, whose mean is of order $\sqrt N$.

For $q\ge1$ prime to six, the character group is
$\widehat G=\mathbb Z[1/3]$ and we have, for $M\ge1$,
$$
 \boxed{\displaystyle
 \sum_{\substack{t\in q\mathbb Z[1/3]\\ |t|\le e^M,\ |t|_3\le e^M}}
                    |\widehat\mu(t)|^2
             \ll \frac{\sqrt M}{q}+1+\log q .}                  \tag{2}
$$
Thus the loss at small denominators after selecting Fourier
indices divisible by q includes a full factor q. This is
a bound for a **sum of squares**. It does not bound the
signed pointwise traces in [FREQUENCIES](FREQUENCIES.md).

The finite argument uses the same binary lifts as
[Lyapunov Weaver §4](https://rstation.ai/problems/collatz/papers/19).
The comparison of two counts is related to
[NEIGHBORS §1](NEIGHBORS.md). We give the argument for (1)
and (2) below without using any quantitative merger bound,
strict-column input or Diophantine approximation theorem.

## 1. An exact counting formula on G

Use the representative $[z]$ with real coordinate in
$[0,1)$. For fixed z, n and $0\le d\le n$ put
$$
       X=[3^{-d}2^n z],\qquad
       2^n[z]=3^d X+r,\qquad
       A\equiv-3^{-d}r\pmod{2^n},
$$
where r is a diagonal integer. In expressions with brackets
we work in the product ring, and the congruence uses the
ordinary inverse of three modulo $2^n$. Use the shortcut
map on binary starts, write $K_n$ for the odd count in the
first n steps, and also write A for an extension by fresh
independent binary digits. Then, almost everywhere,
$$
                   h_n(z)=\sum_{d=0}^n1_{K_n(A)=d},              \tag{3}
$$
with A computed separately at each d.

Indeed a word with d ones and final map
$(3^d x+I)/2^n$ requires exactly this seed X to project
to z. Then $I\equiv r\bmod 2^n$ is necessary and sufficient.
It forces that word in physical order to be the parities
of A: the first bit is forced modulo two, and one can
then divide and repeat. Conversely those parities with
count d give this congruence. Each word contributes weight
one on the projected image, since its Jacobian equals
its probability and the quotient loses no multiplicity
for that fixed word. With z Haar, X is uniform in the
fundamental domain and A is Haar binary independent of X,
since the $2^n$ lifts of $2^nz$ are equiprobable.

For the second copy at $az+\xi$ and tentative count e,
call the analogous seed Y and binary input B. Put
$$
       v=d-e,\quad \zeta=3^{-e}2^n\xi,\quad
       Y=[a3^v\pi X+\zeta],\quad D=Y-a3^v X ,
$$
where $\pi$ is projection. The last subtraction can be
taken in $\mathbb R\times\mathbb Q_3$ and D is diagonal
rational with odd denominator dividing $q3^{\max(0,-v)}$
for any common odd annihilator q prime to three. This
follows by multiplying by $3^{\max(0,-v)}$ and taking
a diagonal representative of the torsion point. Directly
from the two lift equations we have
$$
                   B\equiv a3^v A+D\pmod{2^n}.                  \tag{4}
$$
Indeed $[az+\xi]-a[z]$ is diagonal rational with odd
denominator, so its multiple by $2^n$ drops out. We may
therefore take equality in (4) in the binary integers.

For $\xi$ uniform on E, $\zeta$ has that same law,
independent of X and A. In particular the joint law of
the two binary starts depends on the two proposed counts
and the time only through v. Extend to every initial
integer v using the above formulas with independent
$X,A,\zeta$. Define the signed grade difference
$$
                L_t=v+K_t(B)-K_t(A).
$$
Summing in (3) over d and e with difference v gives the
important identity
$$
                 I_n(a,E)=\sum_{v\in\mathbb Z}\Pr_v(L_n=0).
                                                                    \tag{5}
$$
For each v the disjoint alternatives for the two counts
exhaust this event. Terms with $|v|>n$ vanish.

## 2. Counting entries to a level

At time t denote the two binary states by $A_t,B_t$.
Apply the same steps to the real seeds, using the two
respective binary itineraries, and call the real outputs
$X_t,Y_t$. The relation
$$
             B_t=a3^{L_t}A_t+D_t,\qquad
             D_t=Y_t-a3^{L_t}X_t
$$
uses a diagonal rational offset in both readings.
The initial relation and the two affine updates give
it inductively. For $e,f$ the new departing bits of A
and B, respectively, it gives
$$
            2 D_{t+1}=3^f D_t+f-a3^{L_{t+1}}e .                 \tag{6}
$$
In particular $D_t$ is binary integral since both states
are. The joint prefix reveals no bits beyond the A prefix
once X and $\zeta$ are given. Conditional on that information
and the past, the next A bit is fair, and the B bit is
either the same or its opposite according as $D_t$ is even
or odd. Thus $L_t$ either holds, or jumps by a fresh fair
sign. Which occurs is decided before drawing the new bit.

Let $J_t(r)$ mean entry to level r at time t, including
time zero if $v=r$, and subsequently only on a jump.
For every fixed r,
$$
      \sum_v \mathbb E_v\sum_{t<N}1_{J_t(r)}\le N .              \tag{7}
$$
Use one fresh sign from a presampled simple symmetric
walk whenever a jump actually occurs. The entries are
bounded pathwise by visits of the simple walk started at
v through its first N positions. Summing their probabilities
over v gives one at each walk time. This argument works
even for a path on which the jumps cease.

For a visit to r, put $C=1-a3^r$ and assume first $C\ne0$.
The probability, conditionally on the entry data, of
remaining there for the next l transitions is at most
$$
                  \min(1,2^{v_2(C)-l}).                          \tag{8}
$$
Indeed the two itineraries must agree for l bits. With
b ones and affine numerator I for these common bits,
binary integrality gives $3^b D_t+C I\equiv0\bmod2^l$.
But $-3^{-b}I$ is exactly the initial binary class for
this common word. Thus the congruence $C A_t\equiv D_t$
modulo $2^l$ is necessary. The fresh A state is Haar.
This proves (8), also at negative levels where C has an
odd denominator. With $a>1$ take $r=0$ in (7)–(8) to get
the first line of (1).

## 3. Equal multipliers but distinct translations

Let $a=1$ and $0\notin E$. At nonzero r the valuation
in (8) is $O(1+|r|)$. At zero the offset satisfies
$$
                 qD_t\in\mathbb Z\setminus\{0\}.                \tag{9}
$$
For the denominator, at every level
$q3^{\max(0,-L_t)}D_t$ is an integer. The initial case
was checked above and (6) preserves this after clearing
the indicated powers of three, since
$\max(0,-L_{t+1})+f\ge\max(0,-L_t)$ and the factor two
is cancelled by binary integrality. For nonvanishing,
if $D_t=0$ then (6) iterated backwards implies
$D\in\mathbb Z[1/3]$. Thus
$3^{\max(0,-v)}D$ is an integer, because it also has
denominator dividing q. This kills $\zeta$ by a power
of three, which is impossible.

Throughout a stay at zero the new offset is obtained by
multiplying by $3^e/2$. The length of the stay starting at
time t is therefore at most
$$
      1+v_2(qD_t)\ll 1+\log q+\log(1+X_t+Y_t).
$$
We give details to keep the last term summable without
a factor $\log N$. Use a sufficiently small fixed
$\delta>0$, and put
$$
       W_t=e^{-\delta|L_t|},\qquad Z_t=\sqrt{X_t}+\sqrt{Y_t}.
$$
Both marginal bits are fair given the past, whence
$$
   \mathbb E[W_{t+1}Z_{t+1}\mid\text{past}]
                \le \rho W_t Z_t+C_0 W_t,\quad
   \rho=e^\delta(1+\sqrt3)/(2\sqrt2)<1 .
$$
Let $S_N=\sum_v\mathbb E_v\sum_{t<N}1_{L_t=0}$.
By (7)–(8) at nonzero levels the corresponding sum of
$W_t$ is $S_N+O(N)$. Summing the last drift inequality
gives
$$
           \sum_v\mathbb E_v\sum_{t<N} W_t Z_t\ll N+S_N
$$
since both initial real seeds are bounded by one.
The sums exist already from $|L_t-v|\le t$ and finite
growth at fixed N. Now use
$\log(1+X_t+Y_t)\le C_\epsilon+\epsilon Z_t$ in the
stay bound, summed only on entries at zero. The constant
part costs $O_\epsilon(N(1+\log q))$ by (7), and the
remaining part costs $O(\epsilon)(N+S_N)$ with absolute
implied constant. Absorption for small fixed $\epsilon$
proves the second line of (1) by (5).


## 4. Stationary Fourier energy

From (3) the contributions to $h_n$ are indicators of
measures $p_d=2^{-n}\binom nd$. By the triangle inequality
and the binomial bound
$$
    \|h_n\|_2\le\sum_d\sqrt{p_d}\ll (1+n)^{1/4}.
$$
For the matching lower estimate one can use the
$O((1+n)^{-1/2})$ volume bound of Lyapunov Weaver
cited above, since projection cannot increase that
volume. This lower estimate is not needed for (2).

Take $E=G[q]\setminus\{0\}$ if $q>1$. Averaging
translations over the whole kernel, including zero
with weight $1/q$, selects exactly the frequencies
in $q\mathbb Z[1/3]$. Hence (1) and Parseval give
$$
       \frac1N\sum_{n<N}\sum_{t\in q\mathbb Z[1/3]}
                 |\widehat h_n(t)|^2
                     \ll \sqrt N/q+1+\log q.                     \tag{10}
$$
For $q=1$ just use the norm bound above.

For $t\in\mathbb Z[1/3]$ use character
$e(tu-\{tz\}_3)$ at a representative $(u,z)$.
Couple the finite and stationary experiments by applying
the same n outer maps, with a uniform and an independent
stationary seed. The real difference is multiplied by
$3^{K_n}/2^n$. Its square-root moment is $O(\rho_0^n)$
with $\rho_0=(1+\sqrt3)/(2\sqrt2)<1$ and $K_n$ here
the binomial count. The trit difference is divisible by
$3^{K_n}$. For all frequencies of (2) this gives
$$
 |\widehat h_n(t)-\widehat\mu(t)|
          \ll e^{M/2}\rho_0^n+\Pr(K_n<M/\log3).
$$
Take $N=\lceil C M\rceil$ with C sufficiently large.
On $N/2\le n<N$ the right side is $O(e^{-3M})$.
There are $O(e^{2M})$ frequencies in the box, by
clearing a common power of three. Average over these
n in (10) and use the triangle inequality to prove (2).

By the same image-volume bound the mean overlap
$\int\min(h_n(z),h_n(az+\xi))\,dz$, averaged in
$n<N$ and $\xi\in E$ as in (1), is
$O(N^{-1/4}\sqrt{1+v_2(a-1)})$ for $a>1$, or
$O(N^{-1/4}\sqrt{1+\log q})$ in the second case.
Indeed apply Cauchy–Schwarz on the first support and
then in the averaging variables. This quantitative
conclusion uses the external volume bound. No uniformity
over an arbitrary choice of a single shift from a growing
orbit E is asserted.
