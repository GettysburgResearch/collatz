# An inverse cone above the fair parameter

**Explore · PROPOSED.** We obtain exact pressure and counting
exponents in an open interval on the slow side of the fair tilt,
provided first visits in that basin obey a logarithmic upper bound.
In its absence there is a different, exact answer. This sharpens
[Curvature][curv] (2), (7), which gave only the first terms under
the bound. We do **not** prove a logarithmic bound or convergence.

The uniform restriction theorem §1 is unconditional in the sense
that it assumes no property of ordinary orbits. The trit argument
is [Cone][cone] §§3–5. The lower counts in §§3–5 inherit the
source-qualified analytic inputs of [OptimalSupply][supply]. The
point of the proof is the handling of a single long block in §2.
One must count ancestors in a short **translated** interval even
when the inverse affine offset grows exponentially.

## 1. Uniform statement

Write
$$
 L=\log2,\quad D=\log3,\quad \gamma=D/L,\quad g(v)=vL-D,\qquad
 \psi(s)=\log(2^s-1)-(s-1)D,\qquad
 \sigma_s=\gamma+\psi(s)/(sL).
$$
Logs are natural. Let $h_2(p)$ be the binary entropy in bits.
Let the gaps be independent of probabilities
$p_s(k)=(2^s-1)2^{-s k}$ for positive integers $k$. Write
$$
      S_i=\sum_{j=1}^i G_j,\qquad
      Z_n=\sum_{i=1}^n3^{i-1}2^{-S_i}.
$$
Take $\gamma<\beta<2$, $s>1$, with
$$
 \boxed{\quad\psi(s)\le(s-h_2(1/\beta))g(\beta).\quad}           \tag{1}
$$
This includes a whole right neighborhood of $s=1$ at every such
$\beta$, by continuity and $\psi(1)=0$. Then
$$
 \boxed{\sup_{y\bmod3^n}3^n
    \Pr_s\{Z_n\equiv y\bmod3^n,\ S_i\ge\beta i\ (1\le i\le n)\}
                                             \le e^{o(n)}.}       \tag{2}
$$
This is a trit *upper* bound. If the mean gap
$a(s)=1/(1-2^{-s})$ exceeds $\beta$, the mean over $y$ of the
quantity inside the supremum is bounded below by a positive
constant. Indeed positive drift and a large first gap suffice.

For example, one can take $\beta=1.64$, $1\le s\le1.005$,
interpreting the endpoint via [Cone][cone]. To check the displayed
choice, $\psi(s)\le(s-1)\log(4/3)$ by concavity,
$h_2(1/1.64)<.965$ and $g(1.64)>.038$. Thus (1) holds at both
ends with the tangent-line bound, hence throughout. Other choices
are given by (1).

## 2. Last-minimum blocks

Fix $M\ge2$ and allow a block of $j\ge M$ gaps satisfying
$$
      R_i=S_i-\beta i\ge0\quad(1\le i\le j),\qquad
      R_j\le R_i\quad(M\le i\le j).
$$
Use unnormalized product probabilities. Each allowed word has
probability at most
$$
                  3^{-j}\exp(j(\psi(s)-s g(\beta))).
$$
In particular this is at most $3^{-j}$ by (1). We prove the
induced mass at any one trit cylinder of depth $j$ is at most
$3^{-j+o(j)}$ for fixed $M,\beta,s$.

First, $S_j>Kj$ has total probability $O(3^{-2j})$ for a large
fixed $K$, by an exponential moment. Now fix $u=S_j\le Kj$,
the first $M$ letters and a cylinder. There are only polynomially
many such choices at a given cylinder. Take any **positive odd**
lift of that cylinder and invert the first $M$ letters by
$v\mapsto(2^{G_i}v-1)/3$. Integrality at every stage is exactly
the code congruence by successive reduction modulo three. All
states are positive odd integers. Let $z$ be the resulting state.
For the remaining $d=j-M$ gaps denote their partial sums by $S'_i$
and their total by $u'$. Their final ancestor is
$$
 x=2^{u'}3^{-d} z
       -\frac13\sum_{i=1}^d 2^{u'-S'_i}3^{i-d}.
$$
The last $l$ gaps cost at most $\beta l$ for every $0\le l\le d$.
Consequently the subtracted term lies in
$[0,C_\beta 2^{(\beta-\gamma)d}]$. The coefficient of $z$ is
fixed and different words have different $x$, since the forward
odd steps of $x$ recover their valuations.

Put $k=\lfloor(\beta-\gamma)d\rfloor$. In the first $k$ **ordinary
shortcut** departures from $x$ there are at least
$\lfloor k/\beta\rfloor$ odd ones. Indeed the last $l$ inverse
gaps are the first $l$ forward gaps, so that many complete returns
already fit. Every binary parity word of length $k$ counts at most
$O_\beta(1)$ times in this interval, regardless of its location.
For the shortcut $T(2x)=x$, $T(2x+1)=3x+2$, adding $2^i$ preserves
$i$ parities and changes their endpoint by a power of three,
hence an odd integer, giving the parity bijection. The binomial bound therefore gives
$$
     \#\{x\}\le \exp\left(h_2(1/\beta)\,g(\beta)d+o(d)\right).
$$
Multiplying by the word bound gives the claimed cylinder estimate
by (1).

For clarity the remaining transfer uses the following properties
from [Cone][cone] §§3–5.

* The independent block laws are subprobabilities with exponentially
  small total-cost tails at a sufficiently large linear cutoff, even
  on arbitrary lists. This follows by dropping all restrictions.
* Single blocks have the just-proved maximum atom, and every word
  in a list of total length $r$ has weight at most $3^{-r}$.
* At a short list cut, conditioning on fixed total and residue of
  the prefix gives distinct carry atoms modulo the remaining trits.
  This uses the unaltered affine code and its numerator bound in
  [Cone][cone] §5. The suffix law is multiplied by a common unit.

These are precisely the inputs there. In detail, single-block
control implies that any list sequence maximizing an excessive
$\ell^q$ pressure for fixed $q>1$ has negligible mass in long
blocks by submultiplicativity. The window argument in Cone §4 uses
only independent multiplication of blocks. Its strict convolution
saving applies to diffuse prefix carry laws. The other prefixes
cost strictly less than the excessive pressure by their word
bound, giving the same contradiction as in Cone §5. Thus every
list has trit $\ell^q$ energy at most $3^{(1-q)n+o(n)}$, and
letting $q$ increase gives maximum mass $3^{-n+o(n)}$.

Cut a word in (2) at the last minimum over indices $M$ through
its length. The remaining suffix again satisfies the prefix
restriction, so repeat to a final piece of fewer than $M$ gaps.
The terminal piece costs at most $3^M$ in normalized mass. The
number of lists is bounded by $\sum_{i\le n/M}\binom ni$.
First take $n$ large and then $M$ large. This proves (2).

## 3. From a single target to exact pressure

Let $y$ be a positive odd integer prime to three. A word from $y$
is called integral when it satisfies $Z_n\equiv y\bmod3^n$.
Its last ancestor may be a multiple of three. Define
$$
 A_y=\liminf_n\min_{\text{integral words from }y} S_n/n,\qquad
 J_y(s)=\liminf_n-\frac1n
       \log\sum_{x>0\ {\rm odd},\ S^n x=y} W_n(x)^{-s},
$$
where $Sx=(3x+1)/2^{v_2(3x+1)}$ is the odd return and
$W_n(x)=2^{u_n(x)}3^{-n}S^n x$ with $u_n$ the total of its first
$n$ forward valuations. The integer $u_n$ is the total $S_n$ on
the reversed word. Here are the alternatives, with
$a_*=1.64179412\ldots$ defined by
$H(a_*)=D,\ H(v)=v\log v-(v-1)\log(v-1)$.

* If first visits throughout the basin of $y$ have a finite
  logarithmic time bound, then $A_y>\gamma$. For every
  $\gamma<\beta<A_y$ and $1<s\le s_*=\log_2(a_* /(a_*-1))$
  satisfying (1),
  $$
                       J_y(s)=\psi(s),                          \tag{3}
  $$
  with a limit. In particular this holds on an open interval
  to the right of one.
* Otherwise $A_y=\gamma$, and $J_y(s)=0$ for all $s>1$.

The time condition means $\tau_y(x)\le C(1+\log x)$ whenever
$y$ is reached, counting shortcuts to the first visit. For an
integral word from $y$,
$$
  n g(S_n/n)
       =\log(x/y)+\sum_{i<n}\log(1+1/(3 S^i x)).
$$
Thus $A_y\ge\gamma$. If $A_y=\gamma$, there are such visits of
length proportional to $n$ with $\log x=o(n)$ and total correction
$o(n)$. Repeated visits after a first hit cost at least one fixed
positive correction per lap, so at most $o(n)$ steps are lost in
taking the first visit. The other direction follows by taking
first visits with length divided by $1+\log x$ unbounded, discarding
initial halvings, which cost $O(1+\log x)$. Their odd states
are distinct before entry, so the correction sum is $O(\log(n+1))$
by harmonic comparison. This gives $S_n/n\to\gamma$ along them.
In this alternative a single word yields $J_y(s)\le0$, and
$W_n(x)\ge x$ gives the other inequality for $s>1$.

For the logarithmically bounded case fix $\beta<A_y$. There is
a constant $K_y$ such that **all** integral prefixes of length
$i>K_y$ have $S_i>\beta i$. Cut at a global minimum of
$S_i-\beta i$, including zero. The cut is at some $i\le K_y$,
and either $i=0$ or $S_i\le\beta i$. The suffix obeys (2), at
a potentially different state. Summing the boundedly many prefixes
gives
$$
       3^n\Pr_s(Z_n\equiv y\bmod3^n)\le e^{o(n)} .
$$
By [OptimalSupply][supply] (1) at mean gap $a(s)>a_*$, the reverse
inequality up to $e^{o(n)}$ holds too. Indeed each supplied word
has weight $\exp(-nH(a(s))+O_s(\epsilon n))$. At $a(s)=a_*$
use means just above it and then pass to the limit. This input
also gives $A_y\le a_*$. Finally the sum in $J_y(s)$ equals
$$
            y^{-s} e^{-n\psi(s)}
                  3^n\Pr_s(Z_n\equiv y\bmod3^n),
$$
which proves (3). This argument includes repeated visits. It uses
no comparison between different basins.

## 4. Exact slow counts and the global dichotomy

In the bounded case let $a=a(s)$ with $1<s<s_*$ satisfying (1)
for some $\beta<A_y$. Then
$$
 \lim_{\epsilon\downarrow0}\limsup_n
   \frac1n\log\#\{\text{integral words from }y:
                     |S_n/n-a|<\epsilon\}
          = H(a)-D,                                             \tag{4}
$$
and likewise with liminf. The upper bound follows by the minimum
word weight in the window and (2) after the bounded cut. The lower
bound is [OptimalSupply][supply].

In a right neighborhood of $c_0=2/\log(4/3)$ put
$a=cD/(cL-1)$, so $c=a/g(a)$, and take $s$ such that $a(s)=a$.
For first visits with $c\log x<\tau_y(x)<\infty$ the number in
$[X,2X)$ has exponent exactly
$$
               \frac{H(a)-D}{g(a)}                              \tag{5}
$$
in $X$. This removes the cubic error in [Moderate][moderate] (1).
Indeed $k=\tau_y(x)=O_y(\log X)$ and, for the number $n$ of odd
departures, $kL-nD=\log X+o(\log X)$ by the first-visit formula.
Thus $n\ge (cL-1)\log X/D-o(\log X)$. Remove the initial halvings
from each launch at logarithmic multiplicity cost. The remaining
odd start contributes at least $X^{-s-o(1)}$ to the sum defining
$J_y(s)$ at date $n$, again by the first-visit formula. Apply (3)
and sum over the possible $n$ to get the upper exponent
$s-\psi(s)/g(a)=(H(a)-D)/g(a)$. The matching lower bound follows
from [Coefficient][coefficient] §1 at means slightly below $a$.
The same proof works in each fixed residue class with the additional
dependencies for the residue assertion of Coefficient.

For the global $J(s)$ in [Survival][survival] §1 there are only
two possibilities on some right neighborhood of one.
$$
                 J(s)=\psi(s)\quad\text{or}\quad J(s)=0.         \tag{6}
$$
The first occurs exactly when every positive odd start reaches a
fixed finite set in $O(1+\log x)$ odd returns. Indeed under this
condition there are finitely many cycles and no escape, and a
logarithmic first-visit bound holds at each periodic point by
[Survival][survival] §§2–3. Take a common interval for those
finitely many targets and use the minimum formula there. In the
other case the zero rate is [Survival][survival] §3. On the
left of one the **fixed-target** rate is $\psi$ by
[Curvature][curv] §3. The global series is only used at $s>1$.

## 5. What is still missing

In (1) the available saving is proportional to $g(\beta)$.
As $\beta\downarrow\gamma$ the right neighborhood shrinks to
zero. A single anomalous word at a fixed positive target with
$S_n=\gamma n+o(n)$ defeats every such fixed $\beta$. Thus the
argument does not give the hypothesis needed in §3. Likewise
controlling one basin would leave other components open. Even
if all starts converge in logarithmic time, (6) does not state
equality throughout $1<s\le s_*$.

## 6. Bounded checks

[check_above_fair.py](check_above_fair.py) certifies the numerical
inequalities in §1 with integer arithmetic, then enumerates integral
suffixes subject to §2 on four sets of parameters. It checks the
interval bound, shortcut odd counts, endpoint, uniqueness and an
arbitrarily large translation example. These checks concern the
local estimate, leaving the asymptotic transfer to the proof.

[cone]: ../../exceptions/Cone.md
[supply]: ../../exceptions/OptimalSupply.md
[curv]: ../../exceptions/Curvature.md
[moderate]: ../../exceptions/Moderate.md
[coefficient]: ../../exceptions/Coefficient.md
[survival]: ../../grid/Survival.md
