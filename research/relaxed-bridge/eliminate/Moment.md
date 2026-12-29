# A critical second moment for ordinary Collatz

**Explore · PROPOSED.** There is an exact positive series for a
moment of the ternary code in [Calibration](Calibration.md). It
separates ordinary escape, eventual periodicity, and a logarithmic
time bound. No uniform integrability or exponential decay at the
critical exponent is claimed. The final comparison to the proposed
stopping-time lower bound is conditional on
[OptimalSupply](../exceptions/OptimalSupply.md).

## 1. A random integer of at most $d+1$ trits

Take independent $h_i\ge1$ with
$\Pr(h_i=h)=3\cdot4^{-h}$, put $s_j=h_1+\cdots+h_j$, and let
$Y_d$ be the unique positive **odd** representative below
$2\cdot3^d$ of
$$
                     \sum_{j=1}^d 3^{j-1}2^{-s_j}\pmod {3^d}.
$$
All inverses are modular. Put
$$
                 R_d=3^{d/2}/Y_d,\qquad M_d=\mathbb E R_d^2 .
$$
This is a finite distribution for each $d$. For instance one can
reduce each gap modulo $2\cdot3^{d-1}$ by geometric summation.

Write $S(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers.
The following assertions concern **all** positive starts, since
even inputs can first be halved to their odd parts.

* For each $0<p<2$, $\mathbb E R_d^p$ tends to zero exponentially.
  Also $R_d\to0$ almost surely.
* $M_d$ has a finite limit. It tends to zero **if and only if**
  every positive ordinary trajectory is eventually periodic.
  Equivalently this asks for uniform integrability of the
  family $R_d^2$.
* There is a uniformly bounded moment of some order $p>2$ **if
  and only if** $M_d$ tends to zero exponentially. This is
  equivalent to the existence of a fixed finite set reached by
  every positive odd $x$ in $O(1+\log x)$ odd returns.
* If $M_d\ll e^{-cd}$ for some $c>0$, every positive cycle has
  minimum at most $2/(3c)$. A bound with exponent approaching
  $2(a_*\log2-\log3)=0.0787853544\ldots$, with $a_*$ from
  OptimalSupply, would prove ordinary convergence and the
  shortcut upper bound $(41.67764765565\ldots+o(1))\log x$.
  The proposed supply theorem excludes any larger exponent.

All logarithms below are natural. Exponentially small means
$O(e^{-cd})$ for some fixed $c>0$.

## 2. Exact identity

For positive odd $x$ define
$$
          W_d(x)=x\prod_{i=0}^{d-1}
                         \left(1+\frac1{3 S^i(x)}\right).
$$
We claim
$$
 Z_d:=3^d\mathbb E\sum_{k\ge0}
                       \frac{1}{(Y_d+2k3^d)^2}
       =\sum_{x\ {\rm positive\ odd}}W_d(x)^{-2},
       \qquad 0\le Z_d-M_d\le \frac{\pi^2}{24}\,3^{-d}.          \tag{1}
$$
Indeed a prescribed word of $d$ gaps has probability
$3^d4^{-s_d}$. For any odd endpoint $y$ in its class, applying
the inverse letters in order gives a unique positive odd ancestor
$x$ reaching $y$ by precisely $d$ odd returns. Conversely the odd
returns of each positive odd $x$ give one such pair of word and
endpoint. This is the same cylinder calculation as
[Calibration (4)](Calibration.md). For the pair we have
$W_d(x)=2^{s_d}3^{-d}y$ by expansion. Summing yields the identity,
and the tail $k\ge1$ gives the stated error.

In particular $Z_d$ decreases from $\sum_{x\ {\rm odd}}x^{-2}$
and
$$
       \lim_d M_d
          = \sum_{x\ {\rm positive\ odd,\ escaping}} W(x)^{-2}, \tag{2}
$$
where $W$ is the corrected height in
[Calibration §3](Calibration.md). Use dominated convergence.
On an eventually periodic path $W_d(x)\to\infty$, whereas on
an escaping path the reciprocal summability proved there gives
$W_d(x)\to W(x)<\infty$. Every term on the right of (2) is
strictly positive.

## 3. Subcritical moments are exponentially small

There are two useful bounds. First, given $h_1,\ldots,h_i$, let
$x_i$ be the positive odd ancestor of $Y_i$ obtained from these
letters. Keeping $Y_{i+1}=Y_i$ requires precisely that the next gap
be legal at $x_i$. Its probability is $0$, $1/5$ or $4/5$ according
as $x_i$ is $0$, $1$ or $2$ modulo three. A change increases
$Y_i$ by $2\cdot3^i$ or $4\cdot3^i$.

In fact for any $0\le i\le d$ the exact conditional probability
of retaining $Y_i$ through date $d$ is
$\nu(B_{d-i}(x_i))$ in the notation of
[Calibration §1](Calibration.md), since the suffix gaps are
independent. Uniformly in a ternary argument $x$,
$$
               \nu(B_l(x))\le \tfrac32(3/4)^l.                   \tag{3}
$$
To prove it, group the $l$-gap words by $s_l=l+k$. Each has
probability $(3/4)^l 4^{-k}$. The inverse offset of a nonempty
word is bounded by
$$
    \tfrac13\sum_{j=1}^l 2^{s_l-s_j}3^{j-l}
      \le \tfrac13\,2^k\sum_{j=1}^l(2/3)^{l-j}<2^k.
$$
At a fixed cylinder and total the offsets differ by nonzero even
integers by [Slope §1](Slope.md). There is at most one word at
$k=0$ and at most $2^{k-1}$ at $k\ge1$. Summing proves (3).
The exponential rate is sharp at $x=-1$ by the all-one word.

Consequently $\Pr(Y_d\le3^i)\le\tfrac32(3/4)^{d-i}$.
Taking $i=\lfloor b d\rfloor$ for any $0<b<1$ shows
$\log Y_d/d\to\log3$ almost surely. In particular $R_d\to0$
almost surely. Uniform integrability of $R_d^2$ is therefore
equivalent to $M_d\to0$.

Second, for $1<p<2$ the bijection in (1) gives
$$
 \mathbb E R_d^p
  =3^{(p/2-1)d}
     \sum_{\substack{x\ {\rm positive\ odd}\\S^d(x)<2\cdot3^d}}
                  (S^d x)^{2-p}W_d(x)^{-2}
  \le \left(\frac{\sqrt3}{2}\right)^{(2-p)d}
            \sum_{x\ {\rm positive\ odd}}(x+1)^{2-p}x^{-2}.
$$
Here $S^d(x)+1\le(3/2)^d(x+1)$ and $W_d(x)\ge x$.
The last sum converges. For smaller positive $p$ apply the
moment inequality with any fixed larger exponent below two.
This proves exponential decay throughout the subcritical range.

## 4. Exponential decay and arrival times

A uniform bound for any $p>2$ gives exponential decay of $M_d$
by interpolation with the first moment from §3. Conversely
$R_d\le3^{d/2}$, so exponential decay at two implies exponential
decay at some $p>2$ as well.

Assume $M_d\ll e^{-cd}$. We may take $c<\log3$, since already
$x=1$ in (1) gives $M_d\ge(3/4)^{2d}-O(3^{-d})$.
Thus $Z_d\ll e^{-cd}$. If $S^i(x)\ge K$ for $0\le i<d$, then
$$
           x^{-2}e^{-2d/(3K)}\le W_d(x)^{-2}\le Z_d .
$$
In particular every cycle has minimum at most $2/(3c)$, by
letting $d$ tend to infinity with $x$ on the cycle. The least
value on a cycle is odd. For fixed $K>2/(3c)$ every odd
launch $x$ reaches an odd $y<K$ within
$$
              \frac{2\log x+O_c(1)}{c-2/(3K)}                   \tag{4}
$$
odd returns.

Conversely, suppose a fixed finite set is always reached within
$C(1+\log x)$ odd returns. Its entire forward union is finite.
Indeed after one step from any member, the new point also has a
finite route back to this set. Taking these finitely many segments
suffices. Thus after arrival every additional factor in $W_d$
is at least $1+\epsilon$ for a fixed $\epsilon>0$.
For $x\le\exp(d/(3C))$, arrival occurs by $d/2$ for all large
$d$, giving an exponentially small contribution to (1).
The remaining tail is bounded by $\sum_{x>\exp(d/(3C))}x^{-2}$,
also exponentially small.

## 5. The candidate sharp rate

Write $a_*>1$ for the root of
$a\log a-(a-1)\log(a-1)=\log3$ and put
$$
                 c_*=2(a_*\log2-\log3).
$$
For any fixed $a>a_*$, [OptimalSupply (1)](../exceptions/OptimalSupply.md)
supplies at $y=1$ a legal word of every sufficiently large depth
$d$ with $s_d\le(a+\epsilon)d$. Its endpoint cylinder has
$Y_d=1$. It follows that
$$
       \limsup_{d\to\infty}\frac{-\log M_d}{d}\le c_*,
$$
by its single contribution $3^{2d}4^{-s_d}$ and then
$\epsilon\downarrow0$, $a\downarrow a_*$. This direction alone
uses the proposed analytic input.

In the other direction suppose the open upper bound
$M_d\le\exp(-c_*d+o(d))$. Since $2/(3c_*)<9$, (2) and §4 with
$c<c_*$ sufficiently close would imply convergence to 1. Indeed
the odd values $1,3,5,7$ all reach 1 by direct iteration.

For an odd launch let $t$ be the number of shortcuts through the
first $d$ returns ending below $K$ as in (4). The product formula
gives
$$
                 t\log2\le\log x+d(\log3+1/(3K)).
$$
The final part from below $K$ costs $O_K(1)$ by convergence.
Let $K\to\infty$ after the limsup in $x$, then $c\uparrow c_*$.
The resulting upper coefficients of $\log x$ are
$$
 \frac{1+2\log3/c_*}{\log2}=\frac{a_*}{a_*\log2-\log3},
 \qquad
 \frac{1+2\log3/c_*}{\log2}+\frac2{c_*}
                  =\frac{a_*+1}{a_*\log2-\log3}
$$
on the shortcut and unshortened clocks respectively. Initial
even steps cost at most $1/\log2$ times the logarithm of the
removed power of two, giving the same conclusions for general
starts. These match the proposed lower coefficients of
[Coefficient](../exceptions/Coefficient.md).

## 6. Finite checks

Run `python -B check_moment.py` here. It computes the exact law
through six gaps, checks (3) at those levels, and compares it with
direct enumeration of folded gap words through depth three. It
also bounds $Z_d$ from both sides of (1) by truncating the
positive series independently. For example
$0.080417\le M_6\le0.080418$ and
$0.080711\le Z_6\le0.080735$. Small depths do not estimate the
limiting exponential rate.
