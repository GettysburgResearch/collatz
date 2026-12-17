# Escape measured by one reciprocal trit lift

**PROPOSED written theorem.** We use [Transfer](TRANSFER.md),
[Center](CENTER.md), [Diagonal](DIAGONAL.md) and the existence
argument of [Gauge §1](GAUGE.md). No Hausdorff or mutual
singularity assertion is required here.

## 1. A scalar test

Let $G_i$ be independent positive integers with probabilities
$2^{-g}$, $S_i=G_1+\dots+G_i$ and
$$
       Z_n=\sum_{i=1}^n 3^{i-1}2^{-S_i}\pmod{3^n}.
$$
Take $X_n$ to be the unique **positive odd** lift of $Z_n$
in $[1,2\cdot3^n)$. In particular the following statistic uses
only the random trit law, without any ordinary interval of
initial conditions. Put $a=\log2$, $b=\log3$, $\nu=a-b/2$.

For the positive shortcut $T$ let
$$
   \alpha_s(x)=
       \sum_{\substack{j<s\\T^jx\ \mathrm{odd}}}
                   \log(1+1/(3T^jx)),\qquad
   w(x)=e^{-\alpha_\infty(x)},\qquad
   E=\lim_{R\to\infty}\frac1R\sum_{1\le x\le R} w(x).
$$
Use zero when the correction diverges. Precisely the escaping
starts have positive $w(x)$, and there it is bounded below by
an absolute constant by the simple-path bound of Center §4.
The mean exists and
$$
     \boxed{\displaystyle
       \lim_{n\to\infty}\frac{3^n}{n}\mathbb E\frac1{X_n}
                  =\frac b2+\nu E.}                               \tag{1}
$$
An equivalent formula uses the unrestricted mass
$h(y)=\mathcal F^y(\mathbb R)$ at positive integers from Diagonal,
$$
       \boxed{\displaystyle
       \sum_{x\ge1,\ x\ \mathrm{odd}}\frac{h(x)}{x(3x+1)}
                                      =\nu(1-E).}                 \tag{2}
$$
Every escape component has positive density. Hence the upper
bound $b/2$ for the limit in (1), or the lower bound $\nu$
for (2), is equivalent to **no escaping positive orbit**.
This leaves the separate question of nonstandard cycles.

There is a pointwise version. For one escaping component $C$
write $E_C$ for the natural mean of $w\mathbf1_C$. Along the
entire trajectory $y_j=T^j y_0$ of any one of its members,
$$
                     h(y_j)/y_j\longrightarrow\nu E_C>0.         \tag{3}
$$
Thus absence of escapes is equivalent to $h(y)=o(y)$ along
the positive **nonperiodic** integers, as shown in §3.
None of these equivalent bounds is established here.

## 2. Mean correction and the exact loss

A component consists of all starts whose trajectories meet,
allowing different dates. For an escaping component with
representative $z$, use the real angle
$$
        \theta(x)=a(t-j)-b(Q_t(x)-Q_j(z))-\log x,
                \qquad T^t x=T^j z .
$$
It is well-defined since the common future is simple, and
$\alpha_\infty(x)=\theta(x)+\log z+\alpha_\infty(z)$.
Thus $\theta$ is bounded. Its limiting measure in natural
density exists by the argument of Gauge §1 on the line.
In particular $E_C$ exists. For a cycle component $E_C=0$.
The component densities sum to one by the finite-threshold
argument at the end of Gauge §6. Briefly, the stopped comparison
of Center §3 applies uniformly to membership in any union of
components, since it is unchanged on every genuine step. Only
finitely many components occur among the fresh states at a fixed
large threshold, making the omitted mass arbitrarily small.
Consequently $E=\sum_C E_C$ exists. Positivity on each escaping
component follows by using the central first arrivals to a unit
member, as in Center §3.

For a fixed positive $y$ consider the function of the initial
integer
$$
                 V_y(x)=\sum_{s\ge0:T^s x=y} e^{-\alpha_s(x)} .
$$
It has natural mean
$$
                              h(y)/(\nu y).                        \tag{4}
$$
For a nonperiodic $y$ this is Diagonal (7) with the test
$e^{-\theta}$ on $[0,H]$, where $H$ bounds corrections on
simple paths. Use a circle larger than $H$ and extend the test
continuously on the remaining arc. Indeed the angle at the
visit is $\alpha_s(x)=\log(y/(y-B))$ for intercept $B$.
For a periodic $y$ follow Diagonal §4 around one reverse lap.
Each side $z$ has a simple path to $y$ with multiplier $A_z$.
The first visit from that side has correction factor
$A_z z/y$ times the one at $z$. The later visits multiply
its total contribution by $(1-e^{-P})^{-1}$ for the cycle
period in log scale $P$. Summing (4) at the nonperiodic sides
therefore gives (4) at $y$ by Diagonal (11), since the finitely
many starts on the cycle have zero density.

At each odd departure the decrease in $e^{-\alpha_s(x)}$
equals $e^{-\alpha_s(x)}/(3T^s x+1)$. Thus
$$
                  1-w(x)=\sum_{y\ \mathrm{odd}}\frac{V_y(x)}{3y+1}.
$$
For simple portions of paths the tail from $y>Y$ is
$O(Y^{-c})$ uniformly in the start, by the dyadic summation
in Center §4. For repeated portions it is bounded by one and
vanishes if the whole eventual cycle lies below $Y$. Fixing
a finite list of components of arbitrarily large total density
and then increasing $Y$ justifies taking means term by term.
Equation (4) proves (2).

## 3. The mass along a ray

Let $C(v)$ be the set of all starts visiting $v$. There is a
uniform version of the fixed-threshold comparison for this set.
For a log threshold $B$ large, replace steps from an ordinary
uniform band $[X,4X)$ until the first fair log crossing of
$B$ as in Center §3, then take a fresh integer. For membership
in $C(v)$, the difference in probability between the initial
and the fresh integer is $O_A(B^{-A})$ for every $A$, uniformly
in the **positive integer** $v$ and $\log X>B$.

Here the only failure of invariance on one step is possible
at $v$ itself. At scale $w>B$, to erase the class modulo
three after the odd branch use $r=\lfloor w/1000\rfloor$
further steps. The membership test differs from its value at
this later state only for integers hitting $v$ in the meantime.
There are at most $\sum_{j\le r+1}2^j$ such integers, since
each state has at most two predecessors. This costs
$O(2^r e^{-w})$ on the ordinary or class-restricted band,
independently of $v$. The other errors are exactly the ones
in Center §2. Summing by the same expected strip visits proves
the uniform assertion.

For $v=y_j$ on an escaping trajectory in $C$, the sets $C(y_j)$
increase to $C$. Their densities increase to $d_C$. Indeed
on the finite range of fresh integers at $B$, membership agrees
with that in $C$ for all sufficiently large $j$. Apply the
uniform assertion and then let $B$ grow. On $C(y_j)$ we have
$$
              V_{y_j}(x)=w(x)\exp(\alpha_\infty(y_j)),
$$
and the last exponent tends to zero by convergence of the
correction series. Thus (4) proves (3).

Conversely, if there is no escape, each of the finitely many
fresh integers at $B$ has a bounded trajectory. Therefore the
density of $C(v)$ is $O_A(B^{-A})$ once $v$ exceeds the
largest state of those trajectories. For nonperiodic $v$,
$V_v\le\mathbf1_{C(v)}$. By (4), $h(v)/v\to0$ along those
integers. This proves the stated equivalence.

## 4. Finite trit masses and their loss

Set
$$
          h_n(y)=3^n\Pr(Z_n\equiv y\bmod3^n),\qquad h_0=1,
          \qquad
          D_n=\sum_{x\ \mathrm{odd}}\frac{h_n(x)}{x(3x+1)} .
$$
All sums over ordinary integers are positive-index sums.
The functions $h_n$ are periodic of mean one. At each fixed
positive $y$, $h_n(y)\to h(y)$ by Diagonal §2. We need also
$$
                         D_n\longrightarrow\nu(1-E).             \tag{5}
$$

We show that the tails of $D_n$ are uniformly small. Use the
first-minimum decomposition of Diagonal §2. For cuts of length
$d<n$ the restricted tail starts at an address $v$ that must
be a unit modulo three. Its finite normalized mass is uniformly
bounded and the limiting restricted mass is uniformly bounded
below at units by [Profile (9)](PROFILE.md), directly from
Transfer §§3 and 5. Consequently the contribution of these cuts
to $h_n(y)$ is at most $C h(y)$ by Diagonal (5), and (2) controls
the tails.

For the remaining cuts $d=n$ take $n\ge1$. Each legal record
has weight at most $y/x$ where $x$ is its odd starting integer.
When the target $y$ is odd, the word visits it at the $n$th
odd return from $x$. Hence each $x$ occurs at most once across
**all** odd targets for this $n$. It suffices to sum $1/(xy)$
over these records with $y>Y$. If $y\ge\sqrt x$, the sum is
at most
$$
              \sum_{x\ge1}\frac{1}{x\max(Y,\sqrt x)}
                            \ll (1+\log Y)/Y .
$$
If $y<\sqrt x$, then $S_n>\frac12\log_2 x$. On each octave
$[X,2X)$ the first $m=\lfloor\frac12\log_2 X\rfloor$ bits
from $x$ have at least $\lfloor m/\sigma\rfloor$ ones,
$\sigma=7/4$, by the record property. By the parity bijection
and binomial tails there are $O(X^{1-c})$ such integers for
some $c>0$, so $\sum 1/x$ over these candidates is absolutely
bounded, independently of $n$. This part costs $O(1/Y)$.
The empty depth $n=0$ is immediate. This proves tightness and
then (5).

## 5. Harmonic regularization

For fixed $n$ define the convergent series
$$
                C_n=\sum_{y\ \mathrm{odd}}\frac{h_n(y)-1}{y}.
$$
Convergence follows by summation by parts, since $h_n$ has
mean one over an odd period and the odd index progression
runs through every class. We claim
$$
                   C_{n+1}-C_n=\nu-D_n.                           \tag{6}
$$

Let $\Phi x=(3x+1)/2^{v_2(3x+1)}$ on odd positive integers.
Splitting off the first inverse gap in the trit law gives
$$
      \frac{h_{n+1}(y)}y
          =\sum_{x\ \mathrm{odd}:\Phi x=y}
                      \frac{h_n(x)}x\frac{3x}{3x+1}
                                               \quad(y\ \mathrm{odd}).
$$
Indeed for each $g\ge1$ with $2^g y\equiv1\bmod 3$ the
corresponding $x=(2^g y-1)/3$ is positive odd and the mass
multiplier is $3\cdot2^{-g}$. Sum to $y\le Y$ and subtract
the corresponding sum of $h_n(y)/y$. The loss term tends to
$-D_n$. The remaining boundary contribution is
$$
      \sum_{x\ \mathrm{odd}}\frac{h_n(x)}x
          \left(\mathbf1_{\Phi x\le Y}-\mathbf1_{x\le Y}\right).
$$
Fix $g=v_2(3x+1)$. Its class is one residue modulo $2^{g+1}$.
The new upper endpoint for $x$ is $(2^gY-1)/3$. By coprimality
with $3^n$, the contribution tends to $2^{-g-1}(ga-b)$.
To sum over $g$, absolute contributions are
$O_n((1+g)2^{-g})$ by harmonic comparison on the progression,
since the smallest possible positive $x$ is at least
$(2^g-1)/3$. Thus the boundary tends to
$\sum_{g\ge1}2^{-g-1}(ga-b)=\nu$. This proves (6).

By (5) and $C_0=0$ we have $C_n/n\to\nu E$. The tail of
$C_n$ beyond $2\cdot3^n$ is $O(1)$ uniformly in $n$ since
positive partial sums of $h_n$ on each odd period total
$3^n$, so partial sums of the centered sequence are
$O(3^n)$. The initial period contributes exactly
$$
           3^n\mathbb E(1/X_n)
                     -\sum_{y<2\cdot3^n,\ y\ \mathrm{odd}}1/y
                   =3^n\mathbb E(1/X_n)-nb/2+O(1).
$$
This proves (1).

## Scope and checks

[check_flux.py](check_flux.py) checks the finite trit recursion
by exact summation of the geometric tails and the finite
boundary identity used in (6). The limit estimates and
the equivalences are written arguments. The possible surplus
in (1) is nonnegative and measures escape alone. The statistic
does not exclude a nonstandard positive cycle.
