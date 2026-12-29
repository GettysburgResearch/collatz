# A continuous price and the arithmetic of its largest loss

**Explore · PROPOSED · written proof for review.** The shortcut is
$T(2u)=u$, $T(2u+1)=3u+2$. This experiment permits **all** positive
starts, including multiples of three. It is motivated by
[PR 265, Rivals](https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Rivals.md)
and [Both §5](https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Both.md)
on permanent optimizers and minimum heights on the two clocks.
[PR 266, Corners](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/adversarial/Corners.md)
gives a Pareto statement for launch price and both budgets,
including switches of the permanent odd-phase optimizer. Here
we instead vary a **real additive shift** in the shortcut price.
The shift passing through $[1/4,1/2]$ synchronizes every competitor
across all the dates at once.

We get an exact conservation law and a condition on peaks of
relative loss. At any interior maximum strictly between one and
three, all optimizing rivals have the same odd count as the
reference after the peak, and the same future merger time.
The peak rival is a strictly smaller ordinary integer, with a
forbidden residue class and prefix inequalities on both paths.
This falls short of ruling out all peaks. A path with no price
loss at all is also not excluded.

## 1. The family of lines

Use a reference $Y_i$ following the ordinary shortcut. Take either
an escape with $i\ge0$ or a cycle extended to all $i\in\mathbb Z$.
Normalize the integer grades $k_0=0$, $k_{i+1}=k_i+(Y_i\bmod2)$.
Write $Q_n(x)$ for the number of odd departures in $n$ steps.
Let $C_i$ consist of positive integers $x$ with
$T^n x=Y_{i+n}$ for some $n\ge0$. For such $x$ define
$$
     k_i(x)=k_{i+n}-Q_n(x),\qquad
     L_{i,x}(z)=3^{-k_i(x)}(2^i x+z).
$$
Choosing a later meeting does not change $k_i(x)$. In particular
$k_i(Y_i)=k_i$. Define the curves
$$
      P(z)=\inf_{i,\ x\in C_i} L_{i,x}(z),\qquad
      A(z)=\inf_i L_{i,Y_i}(z),\qquad R(z)=A(z)/P(z).
$$
Use $z\ge1/4$ on the escape and $z>0$ on a cycle.

For every allowed date $i$ and $2^{i-2}\le z\le2^{i-1}$,
$$
          A(z)=L_{i,Y_i}(z),\qquad P(z)=\min_{x\in C_i} L_{i,x}(z).
                                                                    \tag{37}
$$
Both functions are continuous concave curves, locally lower
envelopes of finitely many affine functions, and $1\le R(z)$.
The operative identity is that along any edge, writing
$k=k_i(x)$,
$$
 L_{i+1,Tx}(z)-L_{i,x}(z)
  =\begin{cases}0&x\text{ even},\\
                 3^{-k-1}(2^i-2z)&x\text{ odd}.
    \end{cases}                                                  \tag{38}
$$
Hence every earlier candidate can advance to $i$ without raising
the price. Every later competitor can be moved back to $i$ by
doubling, preserving the line exactly. On the reference trajectory
itself the price is nondecreasing after $i$. This proves (37)
with infima. The same argument on finite paths to a common
terminal works without asymptotics.

Here are details of attainment. On an escape use the corrected
height $H(x)=x\prod(1+1/(3v))$ over all future odd departures
$v$ beginning with $x$ if odd. Then
$$
        H(x)=H(Y_0)\,3^{k_i(x)}2^{-i},\qquad H(x)\ge x+1 .
$$
For the second inequality propagate the test factor $1+1/x$
along the orbit, using
$(1+1/(3x))(1+1/Tx)=1+1/x$ on odds, and
$1+1/Tx>1+1/x$ on evens. Use $T^n x\to\infty$.
The correction $H(x)/x$ tends to one uniformly on $C_i$ as
$i\to\infty$, and at each fixed $i$ as $x\to\infty$ in
$C_i$. To see this, write $u_i=\min C_i$. They have distinct
images after any common number of shortcuts, since a repetition
would imply one on the escape. The counting proof in
[TritBoundary §3](TritBoundary.md) gives $\sum_{i\ge0}1/u_i<\infty$.
Use this sum to bound the future tail of the logarithmic
correction, and $T^j x\ge x/2^j$ for any fixed initial part.
Consequently $L_{i,x}$ tends to $H(Y_0)$ as $x\to\infty$ in
a fixed $C_i$, uniformly on its indicated interval. The
reference is strictly below this limit there.

On a cycle, let $n$ be the first equal-date meeting. Prior
states of $x$ are distinct and off the cycle. A cycle state
at the wrong phase could never meet at equal dates. Thus the
logarithmic correction before $n$ is bounded by an absolute
constant by the same dyadic counting argument. It follows that
$$
       x\,3^{k_i-k_i(x)}
          \gg 2^n 3^{k_i-k_{i+n}}Y_{i+n}.
$$
The right side goes to infinity as $n\to\infty$ because
$2^s>3^q$ over a cycle of $s$ shortcuts with $q$ odd
departures, by the positive intercept. There are only finitely
many competitors at bounded meeting times. This proves
attainment and the local finiteness used above.

## 2. Conservation at the quarter shift

Take $p_i(c)$ a minimizing launch in (37) at $z=2^i c$,
$1/4\le c\le1/2$. Except at finitely many $c$ per date the
launch is unique. Equality of two lines identically at a fixed
date forces the same grade and same launch. The logarithmic
derivative of each active line in the variable $c$ is
$1/(p_i(c)+c)$. Thus for any date interval $[a,b)$,
$$
  \sum_{a\le i<b}\int_{1/4}^{1/2}
       \left(\frac1{p_i(c)+c}-\frac1{Y_i+c}\right)dc
    =\log R(2^{a-2})-\log R(2^{b-2}).                             \tag{39}
$$
On a cycle $P(2^s z)=(2^s/3^q)P(z)$, and the same equation
holds for $A$. Hence $R$ has multiplicative period $2^s$.
Over any full lap both positive sums in (39) separately equal
$\log(2^s/3^q)$. On an escape $P,A\to H(Y_0)$ as $z\to\infty$,
by the uniform bound in §1. Thus over every infinite tail
the first sum is at least the second, with exact excess
$\log R(2^{a-2})$. There is no cancellation issue as both
positive series converge separately.

For example, when $R$ is ever strictly greater than one on
a cycle, there are positive-measure sets of comparisons with
$p_i(c)<Y_i$ and also with $p_i(c)>Y_i$. Indeed if the
integrands all had one weak sign, they would vanish almost
everywhere. A whole open piece of coincidence of the launches
forces equality of their lines, giving $R=1$ everywhere by
continuity in that case.

## 3. The maximum must be a synchronized rival

At every interior local maximum $z_0$ satisfying
$1<R(z_0)<3$ one has
$$
 z_0=2^{i-1},\quad Y_i\text{ odd},\quad
 R(z_0)=\frac{4y+1}{4x+1},\qquad y=Y_{i+1},\quad
      x\in C_{i+1},\quad k_{i+1}(x)=k_{i+1},\quad x<y,\quad
                       x\not\equiv2\pmod3.                        \tag{40}
$$
The rival $x$ is unique at date $i+1$. In particular $y-x$
is not divisible by three since $y\equiv2\pmod3$.

To prove this consider any active competitor line of slope
$3^{-l}$ at $z_0$. Since $R$ dominates $A$ divided by this
line, the latter ratio also has a local maximum there. If the
reference line has equal left and right slopes $3^{-k}$, this
requires $R(z_0)=3^{l-k}$, excluded by the strict bounds.
Hence the reference switches at an odd departure. The one-sided
derivative signs give
$$
                3^{-k_i-1}\le R(z_0)\,3^{-l}\le3^{-k_i}.
$$
The only possible integer $l$ is $k_i+1$. At date $i+1$ this
is exactly the actual grade. Formula (37) proves the claimed
expression and uniqueness. If $x\equiv2\pmod3$, its odd
predecessor $(2x-1)/3$ at date $i$ would have the very same
price at $z_0$ by (38), with slope $3^{-k_i}$, a contradiction.

The upper bound three here is automatic sufficiently late on
an escape. It also holds for cycles with the minimum of their
entire components tending to infinity. Indeed the dyadic bound
on the premeeting part of a rival in §1 gives log correction
$o(1)$ uniformly then. The reference correction only lowers
the price ratio, up to the factor $1+1/(2Y_i)$ from the additive
shift. We use no numerical threshold.

## 4. A prefix restriction at a global maximum

Suppose (40) holds and $R(z)\le R(z_0)$ for every $z\ge z_0$.
This applies at a global maximum on a cycle. On an escape a
strict excess somewhere on a closed tail ensures its maximum
is attained, but the maximum may be at the initial boundary,
where the peak condition in §3 need not apply.

For $v>0$ put
$$
          B_n(v)=\frac14\sum_{0\le j<n}2^j 3^{-Q_j(v)} .
$$
The identity $4Tv+1=3^{v\bmod2}(2v+1)$ gives
$$
       2^n3^{-Q_n(v)}(T^n v+1/4)=v+1/4+B_n(v).
$$
Advancing the two launches in (40) and using (37) gives
$$
       \frac{B_n(y)}{y+1/4}\le\frac{B_n(x)}{x+1/4}
                                \qquad(n\ge0).                   \tag{41}
$$
Indeed the ratio of their two prices at $2^n z_0$ is at most
$R(2^n z_0)$. Equality of the grades in (40) cancels the two
initial powers of three.

For an arithmetic example put $d=y-x$, $r=v_2(d)$, and
$q=Q_r(x)=Q_r(y)$. The first $r$ shortcut parities coincide
and the next ones differ. If $T^r x$ is odd while $T^r y$ is
even, the single extra term gives
$$
       B_{r+2}(y)-B_{r+2}(x)=2^r 3^{-q}/3.
$$
As $B_{r+2}(x)<2^r$, (41) then requires
$$
                          3^{q+1}d>x+1/4 .                       \tag{42}
$$
If the synchronized discrepancy is smaller than this permits,
the first parity mismatch must go in the opposite direction.

## 5. A different crossing, at a competitor switch

An interior switch of $P$ at date $i$ with $c\in(1/4,1/2)$
involves launches $x<y$ with grade difference
$J=k_i(y)-k_i(x)>0$ and
$$
               y=3^Jx+d,\qquad d=(3^J-1)c\in\mathbb Z .
$$
For general positive starts $J\ge2$ by integrality.
If one repeats the whole construction restricted to units
$3\nmid x$, then $J\ge3$ because $J=2$ would give $d=3$,
forcing $3\mid y$. The unit restriction is preserved by $T$
and by doubling, so (37)–(39) still hold. The last residue
conclusion in (40) would need the odd predecessor also to be a unit.

For either convention the two *true* trajectories must reverse
the order of their grades before meeting. More precisely put
$u_t=T^t x$, $v_t=T^t y$, $j_t=J+Q_t(y)-Q_t(x)$. Then some
$j_t<0$ before the first merger. While $j_t>0$ use the offset
$$
                c_t=(v_t-3^{j_t}u_t)/(3^{j_t}-1).
$$
If $c_t\le1/2$ and $j_{t+1}>0$ then $c_{t+1}\le1/4$.
Indeed the new offset is increasing in the old one and the
value $1/2$ maps to $1/4$ for all four parity pairs, by the
quarter identity. Thus whenever $j_t=1$ the integer $v_t-3u_t$
is nonpositive, since already $c_0<1/2$. At the first fall to
$j=0$ this implies $v_{t+1}<u_{t+1}$. As long as $j_t\ge0$
thereafter and $j_{t+1}\ge0$, strict inequality
$v_t<3^{j_t}u_t$ persists. After multiplication by two the
new deficit is
$$
 3^{v_t\bmod2}(3^{j_t}u_t-v_t)
       +3^{j_{t+1}}(u_t\bmod2)-(v_t\bmod2)>0 .
$$
Merging forces grade equality from then on, so a negative grade
difference must intervene.

This last argument excludes a switch with a one-sided relative
grade path. It does not exclude true switches. The companion
[check_quarter.py](check_quarter.py) includes an exact finite
example.
