# A uniform effective bound for rotations and periodic partitions

**PROPOSED written results.** Use the positive integer
shortcut $2x_{i+1}=3^{e_i}x_i+e_i$, $e_i=x_i\bmod2$,
and $\gamma=\log_2 3$. Write $H_i=\log_2(x_i+1)$.
All error terms have effective absolute constants.

* On a path with K distinct departure states, consider
  **any** partition of the K departure bits into u pieces,
  each periodic with some period at most p. Short literal
  words of length at most p are allowed. For
  $L=\log_2(K/(H_0+p+1))\to\infty$,
  $$
       u\ \ge\ \frac{L}{12}
                 \big(\log_2 L-O(\log_2\log_2 L)\big).              \tag{1}
  $$
  In particular this applies to every finite prefix of
  an escape. There are at least the right hand side minus
  one mismatches between positions i and $i+p$ both in the
  prefix. This uses an argument of
  [Weaver 15 v2](https://rstation.ai/problems/collatz/papers/15).
  See [HIGH_PIECES](HIGH_PIECES.md) for the quantitative
  arithmetic step and prior work.
* On a primitive cycle of length N, put $Z=\log_2 N$,
  $s(p)=\#\{i\bmod N:e_i\ne e_{i+p}\}$ and
  $m=m(p)=N/\gcd(p,N)$. Uniformly in $0<p<N$,
  $$
  s(p)\ \ge\ \min\left\{
    \begin{array}{l}
       m\big(\log_\gamma N-\log_\gamma Z-O(\log_2\log_2 Z)\big),\\[2pt]
       (Z/12)\big(\log_2 Z-O(\log_2\log_2 Z)\big).
    \end{array}\right.                                             \tag{2}
  $$
  In particular $s(p)\gg\min(m,\log\log N)\log N$.
  For every fixed rational $A>0$ there is a **computable**
  threshold beyond which $s(p)\le A\log_\gamma N$
  forces $m\le A$, and the sharper bounded-order error in
  [ROTATIONS (2)](ROTATIONS.md) also holds effectively.
* There are larger bounds for intermediate shifts.
  For any $0<\eta<1/3$ and $p\le N/2$,
  $$
        s(p)\gg_\eta
        \begin{cases}
           \sqrt{p\log N},&p\le N^{2/3-\eta},\\
           (N/p)\log N,&p\ge N^{2/3+\eta}.
        \end{cases}                                                \tag{3}
  $$
  The proof of (3) is elementary given the logarithm
  estimate for a cycle minimum in ROTATIONS §1.

This strengthens the asymptotic part of [ROTATIONS](ROTATIONS.md).
The separate numerical bounds there are unchanged. We use
its §1 and the definitions in §5. In particular, (2) and
(3) use the Lagarias irrationality estimate cited there.
We make no assumption on a verified range of starts here.
The bounds do not preclude an extra cycle.

## 1. Periodic partitions on one path

Put $B=H_0+p+1$ and suppose $u\le L\log_2 L$, as larger
values suffice. Some piece has length at least $K/u$.
On this piece, two states at distance the chosen period
start with at least $K/u-p$ common bits. This is positive
for large L. The states are distinct, so their nonzero
difference is a multiple of two raised to the common length.
Thus the maximum of $\log_2 x_i$ through the path exceeds
$K/u-p$.

For each dyadic integer $n=2^j$ in
$$
                 L^3 B\le n\le K/L^3
$$
the path starts below $2^n$ and reaches $2^{2n}$ or
higher. Before that first upper arrival, take the last date
below $2^n$ and start a segment at its successor. The
initial log is in $[n,n+1)$ since the step multiplier is
at most two. There is room for $\lfloor3n/2\rfloor$ steps
before the upper arrival, all at or above $2^n$, since
each log rise there is at most
$\gamma-1+2^{-n}<0.6$. Use precisely this many steps.
These segments have disjoint departure intervals since
the next lower level is at least the previous upper level.

Take
$$
         r=\left\lfloor
               \frac{\log_2 L-18\log_2\log_2 L}{12}
           \right\rfloor .
$$
For sufficiently large L this is positive and
$n\ge10^5 r^2p$. By [HIGH_PIECES (1)](HIGH_PIECES.md)
at most $10^{15}L/(\log_2 L)^3$ of the selected scales
can meet at most r pieces of our partition. Indeed intersecting
with any segment preserves periodicity and the period bound.
Every other scale requires at least r **interior** cuts.
There are at least $L-6\log_2 L-2$ scales, giving
$$
       u-1\ \ge\
       r\left(L-6\log_2 L-2-\frac{10^{15}L}{(\log_2 L)^3}\right).
$$
This proves (1). For the mismatch claim, simply cut after
every i with $e_i\ne e_{i+p}$ and both positions in the
word. Within every resulting piece, all comparisons
at distance p agree, since the earlier date of such a
comparison cannot be the final date of the piece.

## 2. The intermediate range on cycles

Shift the origin to a minimum. Write $s=s(p)$ and
$c=\gamma-1$. We use [ROTATIONS (3)–(5)](ROTATIONS.md).
In particular $H_0\le15Z$ for $Z\ge36$,
$$
   H_{jp}\le H_0+j(\gamma s/2+Z)\quad(j\ge0).
$$
For an interval of l steps starting at i with w mismatches
against its p-translate, the agreement bound there implies
$$
       w\ \ge\ \log_\gamma\frac{l}{U_i}-O(1),\qquad
       U_i=1+\max(H_i,H_{i+p}).                                    \tag{4}
$$

For the smaller range in (3) use the sliding average
$$
       R_i=1+(p+1)/2+\frac1p\sum_{t=0}^{p-1}H_{i+t}
                 \ \ge\ U_i.
$$
As in ROTATIONS §5, $R_0\le H_0+0.8p+2$. The number
$k_i$ of ones in that window has average below $p/\gamma$
and total upward variation $s/2$, so
$k_i\le p/\gamma+s/2$. Therefore
$$
 \begin{aligned}
      R_{i+1}-R_i
          &=\gamma k_i/p-1+\delta_i\le \gamma s/(2p)+\delta_i,\\
      \delta_i&=\frac1p\sum_{t=0}^{p-1}\epsilon_{i+t}\ge0,\qquad
           \sum_{i\bmod N}\delta_i\le Z .
 \end{aligned}
$$
Here $\epsilon_i$ is the log increment error in ROTATIONS (3).
Cut the lap at zero and just after each mismatch, giving at
most $s+1$ stretches. Each stretch starting at i has length
at most $U_i\le R_i$ by divisibility. Thus over each stretch
R is multiplied by at most $1+\gamma s/(2p)$ plus an
additive error summing over the lap to at most Z. Summing
the length bounds gives
$$
     N\le (s+1)(16Z+0.8p+2)
                    \exp\!\left(\frac{\gamma s(s+1)}{2p}\right).    \tag{5}
$$
If $s\le\sqrt{p Z}$ and $p\le N^{2/3-\eta}$, the prefactor
is at most $N^{1-\eta}$ for sufficiently large N depending
effectively on $\eta$. This proves the first bound in (3).

For the larger range put $M=\lfloor N/p\rfloor$. Assume
$s\le M Z$. Take M disjoint length-p intervals from
positions $jp$, $0\le j<M$. Each starts with
$U_{jp}=O(M^2 Z)$, so $p/U_{jp}\gg N^{3\eta}/Z$.
Summing (4) gives the second bound in (3).

## 3. Packing translates

Take $J=\lceil\log_2 Z\rceil$. We may suppose
$s\le Z\log_2 Z$ throughout. At every $jp$,
$0\le j<J$, we have $U_{jp}=O(Z(\log_2 Z)^2)$.

If $m\le J$, cut the lap at all m multiples of p.
The spacings are $N/m$. Equation (4) gives the first
entry of (2) on summing, since $\log m=O(\log\log Z)$.
Here and below, positions are sorted by cyclic position
when forming arcs. Their heights are bounded using the
original multiple index j.

Now let $m>J$ and put $W=\lfloor N/Z^2\rfloor$.
If the first J multiples $jp$, $0\le j<J$, have circular
distances at least W, cut at them. Each arc costs at least
$\log_\gamma N-O(\log Z)$ mismatches by (4).
Summing gives more than the second entry of (2).

Otherwise take the **smallest** $1\le l<J$ such that
$lp$ has circular distance $h<W$ from zero. As $m>J$,
we have $h>0$. By translation invariance and the triangle
inequality,
$$
         s(h)\le l s=O(Z(\log_2 Z)^2).
$$
In fact $h<Z^5$ for large N.

* For $Z^5\le h\le\sqrt N$ the first bound in (3) with
  $\eta=1/6$ gives a contradiction.
* For $\sqrt N<h<W$ take $\lfloor Z^2\rfloor$ consecutive
  disjoint length-h intervals starting at multiples of h
  from the minimum. Each starts with
  $1+\max(H_{jh},H_{(j+1)h})=O(Z^3(\log_2 Z)^2)$, so
  (4) with shift h again gives a contradiction.

Use (1) with $K=W$ and period bound h from date zero.
Here the parameter L is $Z-O(\log Z)$. Thus the number
of mismatches against h **internal to the first W dates**
is at least
$$
              (Z/12)\big(\log_2 Z-O(\log_2\log_2 Z)\big).
$$
Every such mismatch at i requires at least one mismatch
against p among the l positions
$$
                i+jp,\qquad 0\le j<l,
$$
if $lp\equiv h\pmod N$. If $lp\equiv-h$ use $i+h+jp$.
Indeed the endpoints of this chain differ. Crucially the
l translates of a length-W interval used here are disjoint
on the circle by **minimality** of l. No mismatch against p
is charged twice, so the full displayed lower bound applies
to $s(p)$ with no factor l lost. This proves (2).

For fixed $s\le A\log_\gamma N$ the second entry of (2)
eventually exceeds the budget. The first then implies
$m\le A$ by integrality, effectively for rational A.
Use all m arcs again with $U_{jp}=O_A(Z)$ and spacings
$N/m$ to obtain
$$
          s\ \ge\
          m(\log_\gamma N-\log_\gamma Z-O_A(1)).
$$
In particular the universal leading factor two and
bounded error after the double logarithm in ROTATIONS (1)
are effective. This argument supplies no practical size
for the thresholds.
