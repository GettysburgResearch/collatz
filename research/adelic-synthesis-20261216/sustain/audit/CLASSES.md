# The growth of synchronized minima and the radius of the class series

**PROPOSED necessary conditions on a hypothetical escape.** Each
escaping component has one abscissa $\alpha$ for the reciprocal
height sums on its equal-depth classes. It also has a lower
exponential growth rate $\nu$ for the **minima of those classes**.
The two parameters are related. For small positive $\nu$, the
difference between $\alpha$ and $d/(d+\nu)$ is bounded above and
below by positive constants times $\nu^2$. The lower comparison uses
the uniform joint atom estimate of Wren stated in §4. The upper
comparison is elementary, using [Record](RECORD.md).

All logarithms here are to base two. Put
$$
         L=\log_2 3,\qquad d=2-L,\qquad \kappa=L-1 .
$$
Let $h$ be binary entropy. The quantitative bounds are
$$
 \begin{split}
  0\le\nu\le\kappa,\qquad
  \log_2(25/17)<\alpha
          &\le A(\nu):=\max_{0\le p\le1/2}
                     \frac{h(p)(1-Lp)}{1-(L-\nu)p},\\
  \alpha\nu&\ge d(1-\alpha)+c(1-\alpha)^2
                      \qquad\text{under the input of §4},
 \end{split}                                                     \tag{1}
$$
with an absolute $c>0$. In particular under that input
$\alpha=1$ if and only if $\nu=0$. Neither alternative is excluded.

## 1. The common abscissa

Keep the positive odd map $S$, corrected height $H$ and classes
$C_i$, $i\in\mathbb Z$, of [Motion §1](../bridge/MOTION.md).
Thus $S C_i\subset C_{i+1}$, all predecessors of $C_{i+1}$ lie in
$C_i$, and two escaping launches belong to the same class exactly
when they meet at equal odd depth. We work in one component except
where a sum over all classes is indicated. Let
$$
      m_i=\min_{x\in C_i} H(x),\qquad
      B_i(s)=\sum_{x\in C_i}H(x)^{-s},\qquad
      \nu=\liminf_{i\to+\infty}\frac{\log_2 m_i}{i}.
$$
Here $H(x)\ge x$ is finite on an escape by [Edge](../rigid/EDGE.md),
so the minimum is attained. Minima tend to infinity as $|i|\to\infty$
by disjointness. Any two corrected heights within a class have ratio
an integral power of two.

Write $a(x)=v_2(3x+1)$, $T_q(x)=\sum_{j<q}a(S^j x)$ and
$g_q(x)=3^q2^{-T_q(x)}$. We have
$$
    H(S^q x)=g_q(x)H(x),\qquad H(4x+1)=4H(x),\qquad
                         S(4x+1)=Sx.
$$
Call an odd integer a unit when it is prime to three. The map
$x\mapsto4x+1$ embeds the nonunits of any class into its units.
A unit $z$ has a predecessor $(2^a z-1)/3$ for some $a\le2$.
It follows that
$$
       \frac3{16}m_i\le m_{i+1}\le\frac32m_i.
$$
For the lower bound take a minimizer at $i+1$, first replacing it
by $4x+1$ if required, and then take a predecessor. Thus
$m_{i+1}/m_i=3/2^{a_i^*}$ with $a_i^*\in\{1,2,3,4\}$. These
exponents need not be the letters of one actual orbit. In
particular $0\le\nu\le\kappa$.

For $s>0$ let
$$
   h_q(z;s)=\sum_{S^q x=z}g_q(x)^s,\qquad
   B_i(s)=\sum_{z\in C_{i+q}}H(z)^{-s}h_q(z;s).                  \tag{2}
$$
The second equality follows by grouping nonnegative terms.
The function $h_1(\cdot;s)$ is bounded above everywhere and bounded
below by a positive constant on units. The nonunit embedding gives
$B_{i+1}(s)\le(1+4^s)\sum_{z\in C_{i+1},\ 3\nmid z} H(z)^{-s}$.
Thus convergence of each $B_i(s)$ is equivalent to that of the next
one. Their common abscissa $\alpha$ is at most one since $H(x)\ge x$.

For the strict lower bound in the first line of (1), the finite
certificate in [Pinch §1](PINCH.md) shows that for $t=17/25$
the generating series $A_q(z,t)$ of odd predecessors by excess
$T_q-q$ grows at least as $c_0(1.002)^q$ on **every** unit $z$.
The same finite strict expansion, with a smaller rate above one,
persists at some $t'<17/25$ by continuity. More explicitly, the
certificate uses only exponents $0\le k\le25$ at each step, so
each step at $t'$ retains at least $(t'/t)^{25}$ of the old bound.
For $s=-\log_2 t'$ use
$h_q(z;s)=(3/2)^{qs}A_q(z,t')$. In (2) with $i=0$ there is a unit
$z\in C_q$ with $H(z)\le 4m_q\le4(3/2)^q m_0$. Its summand alone
forces $B_0(s)=\infty$. This proves $\alpha>\log_2(25/17)$.

## 2. A summable sequence and a stopping estimate

In fact, taking one minimizing launch from **each** class of
**all** escaping components, one has
$$
         \sum_{E,i} m_{E,i}^{-\theta}<\infty,
              \qquad \theta=h(1/L).                             \tag{3}
$$
Here is the small change needed to apply
[Critical](../renewal/CRITICAL.md). Write $O(w)$ for the odd part
of a positive integer. Take the family of all sets on which
$S^q O$ is injective for every $q\ge0$. Our chosen launches belong
to this family by equal-depth disjointness. At a first crossing of
the shortcut deficit, fix both the shortcut date $j$ and the number
$r$ of ones. Then
$$
                 S^q O(T^j x)=S^{q+r}O(x).
$$
Thus the map to these images is injective and the image set again
belongs to the family. This suffices for the interval recurrence
in Critical §2, taking the supremum there over this family and
using no deleted edges. The no-crossing word bound is unchanged.
Critical §3 therefore gives (3) by $H(x)\ge x$. Distinct classes
alone would not justify assuming all shortcut powers injective.

Let $U_i=\sum_{j\ge i} m_j^{-1}$. It is finite by (3) and
$U_{i+1}\ge(2/3)U_i$ by the successive upper growth bound.
For $D\ge m_i$ let $N_i(D)=\#\{x\in C_i:H(x)=D\}$. On an ideal
sequence of fair bits let $q_t$ count ones through the first $t$
bits and stop at
$$
                 \tau=\min\{t\ge0:2^t\ge D U_{i+q_t}\}.
$$
This is a bounded stopping rule for fixed $i,D$. Then
$$
      N_i(D)\le \mathbb E\,2^\tau
                     \le 3D\,\mathbb E\,U_{i+q_\tau}.             \tag{4}
$$
Indeed at $x$ with that height, use its actual shortcut bits.
The correction is exactly
$$
       D-x=\frac13\sum_{j\ge0}\frac{2^{T_j(x)}}{3^j}
           =\frac D3\sum_{j\ge0}\frac1{H(S^j x)}.               \tag{5}
$$
For $j<q_\tau$ the first expression contributes at most $2^\tau/4$
since the odd departure dates are less than $\tau$. The remaining
terms in the second contribute at most $D U_{i+q_\tau}/3$.
The possible launches for one stopped word are therefore in an
interval shorter than $2^\tau$, and are in a single residue
modulo $2^\tau$. Each word accounts for at most one launch.
The number of stopped words is $\mathbb E\,2^\tau$ by the binary
probability of each. The overshoot factor is at most three by
the bound on successive $U_i$.

For example (4) gives $N_i(D)=o_i(D)$ even at zero lower rate,
since $\tau\to\infty$ uniformly as $D\to\infty$ and $q_t\to\infty$
almost surely. For $0<\eta<\nu$ one also gets
$N_i(D)\ll_{i,\eta}D^{b_\eta}$, where
$2^{-b_\eta}+2^{-(1+\eta)b_\eta}=1$. Indeed
$U_{i+r}\ll_{i,\eta}2^{-\eta r}$ gives
$\tau+\eta q_\tau\le\log_2D+O_{i,\eta}(1)$. Count stopped words
with bit weights $2^{-b_\eta},2^{-(1+\eta)b_\eta}$ summing to one.
The next section uses the entire word to improve the exponent.

## 3. Count at the least future corrected height

Suppose $\nu>0$. Fix $0<\eta<\nu$, so $m_j\ge c_\eta 2^{\eta j}$
for $j\ge0$. Consider a cell of $C_0$ of height $D=2^K$ with
$K\to\infty$. For $x$ in this cell let $y=S^j x$ be the point
of least corrected height on its future odd trajectory, including
the launch. Put $t=T_j(x)$ and
$$
         m=H(y),\qquad R=\log_2(D/m)=t-Lj\ge0.
$$
Then $j,t=O_\eta(K+1)$ and, uniformly over these choices,
$$
                    R+\nu j\le K+o(K).                           \tag{6}
$$
Indeed $m\ge m_j$, and $\log_2 m_j\ge\nu j-o(K)$ uniformly for
$j=O_\eta(K+1)$ by the definition of the lower limit.

For each pair $(t,j)$ there are $O_\eta(1+K)$ possible endpoints.
To see this use (5) at $y$, with $H(S^l y)$ at least both $m$ and
$c_\eta2^{\eta(j+l)}$. Then
$$
  0\le m-y\le \frac13\sum_{l\ge0}
                   \min(1,m c_\eta^{-1}2^{-\eta(j+l)})
                                  \ll_\eta1+K .
$$
Here $m$ is fixed by $D,t,j$. Also the shortcut segment from $x$
to $y$ satisfies the minimum condition of [Record](RECORD.md).
In fact at any intermediate shortcut date $r$ extend $H$ to even
integers by $H(2^a w)=2^aH(w)$ for odd $w$. The extended height is
$3^{q_r}2^{-r}D$, at least the height of its odd part $S^{q_r}x$
and hence at least $m$.

When $j>t/2$ we have $R<dj$ and (6) gives
$R\le dK/(d+\nu)+o(K)$. Record (2) bounds the log count at each
endpoint by $R+O(\log(2+K))$. For $0<t$ and $p=j/t\le1/2$,
Record (1) bounds it by
$$
   R h(p)+o(K)
    =\frac{h(p)(1-Lp)}{1-(L-\nu)p}(R+\nu j)+o(K)
    \le A(\nu)K+o(K).
$$
The bounded-length cases cost only $O(1)$ in log count. The value
$p=1/2$ gives $d/(d+\nu)$, so both ranges are covered. The
polynomial number of choices of $(t,j,y)$ now gives
$N_0(D)\le D^{A(\nu)+o(1)}$. All occupied $D$ form a subset of
one dyadic progression, proving the upper bound of (1). At
$\nu=0$ that bound follows from $\alpha\le1$.

For $\nu>0$ the maximum in $A(\nu)$ is unique and interior.
The ratio $h'(p)/h(p)$ decreases strictly from
infinity to zero, while the derivative divided by the value of
$(1-(L-\nu)p)/(1-Lp)$ equals
$\nu/((1-Lp)(1-(L-\nu)p))$ and increases. Thus the strict
improvement of Record §3 at the maximizing $p$ makes
$\alpha<A(\nu)$ whenever its finite-block test passes there.
Indeed any sequence attaining the upper exponent would have to
use $p$ tending to that unique maximum and have $R$ comparable
to $K$. For example at
$\nu=(1-L/3)^2/(h(1/3)-(1-L/3)/3)$ the maximizer is $1/3$ and
the exact finite test applies. Under the optional entropy dimension
input in Record §3 there is a strict improvement for every $\nu>0$.

## 4. The lower estimate from a displaced central window

Here we use the external uniform joint lower estimate of
[Wren 10 v3, Theorem 2](https://rstation.ai/problems/collatz/papers/10/v3),
with its dependencies, without independently certifying that
manuscript. The following is all that is required. For every
sufficiently large $n$ and every unit $z$,
$$
     \sum_{\substack{S^n x=z\\
          2n+\sqrt n\le T_n(x)\le2n+2\sqrt n}}g_n(x)\ge c_0>0.   \tag{7}
$$
Indeed the cited lower bound compares each term grouped by clock
to a positive multiple of the negative binomial point probability.
The displayed interval has limiting positive probability.

Take $0<s<1$ and $\delta=1-s$. Restrict the sum defining
$h_n(z;s)$ to unit launches, denoting it by $h_n^*(z;s)$. The
embedding $x\mapsto4x+1$ preserves $S^n x$ and divides $g_n(x)$
by four for $n\ge1$. Thus $h_n^*\ge h_n/(1+4^s)$. On the
indicated window $g_n(x)^s\ge g_n(x)2^{\delta(dn+\sqrt n)}$,
so for a fixed $C\ge1$ large enough,
$$
                 \log_2 h_n^*(z;s)\ge d\delta n+\delta\sqrt n-C
$$
for all units $z$. Choose $C$ also large enough that
$n=\lceil(2C/\delta)^2\rceil$ is in the valid range of (7).
At this block length the lower bound is at least
$n(d\delta+c\delta^2)$ with $c=1/(5C)$. Consecutive blocks
can be composed because the intermediate vertices are units.
For each of the fewer than $n$ remaining steps, every unit has
a unit predecessor with exponent at most six. Indeed the three
valid exponents in $1,\dots,6$ change the residue of the predecessor
by the map $w\mapsto4w+1$. We conclude that uniformly in unit $z$
and $q\ge1$,
$$
             h_q(z;s)\gg_s 2^{q(d\delta+c\delta^2)}.
$$
By (2) and the unit embedding,
$$
             B_0(s)\gg_s 2^{q(d\delta+c\delta^2)}B_q(s)
                    \ge 2^{q(d\delta+c\delta^2)}m_q^{-s}
$$
with the implicit constant understood throughout. For $\alpha<s<1$,
finiteness on the left gives $s\nu\ge d\delta+c\delta^2$.
Take $s\downarrow\alpha$. At $\alpha=1$ the lower inequality is
automatic. This proves (1).

## 5. Small rates and the clock series

For $\nu>0$, $A(\nu)<1$ by compactness. Also
$$
            A(\nu)=\frac{d}{d+\nu}+O(\nu^2).
$$
To check the error, let $p=1/2-x$. The factor
$(1-Lp)/(1-(L-\nu)p)$ is at least $d$ for the relevant $\nu$,
and it exceeds its value at $1/2$ by at most $4\nu x/d^2$.
Meanwhile $h(p)\le1-2x^2/\log_e 2$ by its second derivative.
Maximizing a quadratic proves the estimate. In particular
$1-\alpha\gg\nu$ for small positive $\nu$. Under (7),
$$
       \boxed{\qquad
          \alpha=\frac{d}{d+\nu}+\Theta(\nu^2)
               \quad\text{for small positive }\nu .
                 \qquad}                                        \tag{8}
$$
The lower error follows by subtracting $d/(d+\nu)$ in (1).
These are uniform inequalities on any putative components with
such parameters. No existence assertion is made.

For $y\in C_0$ put $z_q=S^q y$, $k_q=T_q(y)-q$. The Laurent series
$$
  t^{-k_q}A_q(z_q,t)\ \longrightarrow   \mathcal C_y(t):=\sum_{x\in C_0}t^{\log_2(H(x)/H(y))}
$$
converge coefficientwise from below. Indeed the launches merged
by odd date $q$ increase to $C_0$, and the exponent is the clock
difference. The exponents are bounded below. The outer radius of
$\mathcal C_y$ is exactly $2^{-\alpha}$ by the definition of
$B_0(s)$. Convergence is uniform on compact subsets of
$0<|t|<2^{-\alpha}$ by absolute domination. Since $\mathcal C_y$
is positive on its positive real interval of convergence, every
compact subinterval of $(0,2^{-\alpha})$ has a fixed neighborhood
free of zeros of the numerators in [Pinch](PINCH.md) at all
sufficiently large depths. In particular $\nu>0$ keeps those moving
zeros a positive distance from $1/2$. A radius of $1/2$ by itself
does not prove zeros must accumulate there.

These arguments do not force the class minima to grow at any
positive exponential rate, nor do they exclude such growth. The
rate of the minima is bounded above by the lower rate on each
fixed forward ray of the component, and no equality between those
rates is assumed.
