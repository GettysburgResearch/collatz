# A power lower bound for every binary displacement

**Proposed theorem.** The new input to the argument of
[Branching](BRANCHING.md) is an adaptation of the shrinking runs and
disjoint bands of [Jessica Liu, aiXiv 2612.03224, §§5–8][Liu].
That work treats binary digit changes of the powers of three. We give
the needed geometric argument below for an arbitrary odd binary unit,
a fixed-width observation rectangle and a variable amount removed from
each interval. We then use the exact random exponent in the binary pair
process and apply the resulting bound recursively. No subspace theorem,
mixed-clock asymptotic or synchronization theorem is used.

## 1. Statement

On $\mathbb Z_2$ use $T(x)=(3^u x+u)/2$ with $u=x\bmod2$. Let $X$
be binary Haar. For nonzero $D$ write
$$
   \Delta_t=p_t(X+D)-p_t(X),\qquad
   K(D)=\lim_{t\to\infty}\mathbb E|\Delta_t|,\qquad
   \beta=\frac{1-1/\sqrt2}{2}=0.14644\ldots,
$$
where $p_t$ counts odd steps before $t$. For **every nonzero ordinary
integer** $D$ we obtain
$$
          \boxed{\qquad K(D)\gg(\log(2+|D|))^\beta .\qquad}       \tag{1}
$$
More generally, for $D\in\mathbb Z[1/3]\setminus\{0\}$ of reduced
denominator $3^P$, the right side may be replaced by
$(P+\log(2+|D|))^\beta$. For all other nonzero $D\in\mathbb Z_2$
the limit is infinite. Real absolute values of $D$ are used only in
this final height comparison.

This is a lower bound in expectation. [Branching (1)](BRANCHING.md)
has a stronger probability conclusion at a smaller threshold.
The binary experiment randomizes the common source. Nothing here
proves descent of a specified positive launch.

## 2. Intervals in rows of powers of three

Set $\rho=\log_2 3$. Fix any odd $m\in\mathbb Z_2$, and integers
$M,W$ with $1\le W\le M/8$. For each row $a=0,\ldots,M-1$ and
each nonzero odd ordinary integer $s$, form the real interval
$$
  [u,v),\qquad u=2+\log_2|s|,\qquad
  v=\min\{W,v_2(3^a m-s)\}.
$$
Take $v_2(0)=+\infty$. Keep only positive lengths $\ell=v-u$, of
which there are finitely many. These intervals within a row are
disjoint. At a common point $x$ two residues $s,s'$ would differ by
a multiple of $2^{\min(v,v')}$ and by at most $2^{x-1}$ in ordinary
absolute value. They must coincide.

Let $F(z)$ be the total length over all rows left uncovered in
$[0,W)$ when every interval is shortened at its **right** end by
$z\ge0$, deleting it when $\ell\le z$. We claim
$$
     \boxed{\quad F(z)=MW-\sum(\ell-z)_+
                       \ge \tfrac12 M\sqrt{Wz}
                         \quad(2\rho\le z\le W).\quad}          \tag{2}
$$
The sum counts intervals separately in each row.

### 2.1. Bands preceding the appearance of an interval

Each interval continues in the next row with $s$ replaced by $3s$,
the same $v$ and $u$ increased by $\rho$, until the length runs out
or the rectangle ends. Conversely every interval with $a>0$ and
$3\mid s$ has such a predecessor given by $s/3$. Partition the
intervals into these maximal sequences. A sequence starting in row
$b$ with interval $[u,v)$ has initial length $l=v-u$.

For $z\ge0$ let $N(z)$ count all intervals of length greater than
$z$, and let
$$
          E(z)=MW-\sum_{\ell>z}\ell .
$$
Thus $F(z)=E(z)+zN(z)$. Take an integer $1\le J<M$ and $z=\rho J$.
For each sequence with $b\ge J$ and $l>z$ mark in each preceding
row $b-j$, $1\le j\le J$, the band
$$
                 [\,u+\rho(J-j),\,v-\rho j\,).                  \tag{3}
$$
Its length is $l-z$.

No point $y$ of this band lies in an interval of length $>z$ in
its row. If it did, that interval would persist to row $b$. Its
left endpoint there would be $\le y+\rho j<v$, and its right
endpoint would be $>y\ge u$. It would overlap the starting interval
in row $b$, impossible since it belongs to a different sequence.

These bands are disjoint. For two starts in the same row this follows
from the disjoint initial intervals. For two starting rows
$b_1<b_2$, a point $y$ in a common band row would have
$j_1<j_2$. The first starting interval still exists at $b_2$,
and its new left endpoint satisfies
$$
    u_1+\rho(j_2-j_1)\le y-\rho(J-j_2)\le y .
$$
Its upper endpoint $v_1$ exceeds $y$. The second starting interval
also contains $y$, again impossible.

The sequences beginning in rows $b<J$ have
$\sum(l-z)_+\le W$ because each contributing sequence still has
length at least $l-z$ in row $J$. Finally, each sequence contributes
at most $(l-z)_+/\rho$ to $N(z+\rho)$ by its exact decrease.
Consequently
$$
              E(z)\ge J\left(\sum_{\rm starts}(l-z)_+-W\right)
                    \ge z N(z+\rho)-JW .                      \tag{4}
$$

### 2.2. All amounts of shortening

For $2\rho\le y\le W$ choose $J=\lfloor y/\rho\rfloor-1$. Then
$y-2\rho\le z=\rho J\le y-\rho$. By (4) and monotonicity,
$$
               F(y)\ge(2y-2\rho)N(y)-yW/\rho .
$$
The piecewise linear function $F$ has derivative $N$ almost everywhere.
Hence
$$
        \frac{d}{dy}\frac{F(y)}{\sqrt{y-\rho}}
          \le\frac{yW}{2\rho(y-\rho)^{3/2}}
          \le\frac{W}{\rho\sqrt{y-\rho}} .
$$
Integrating to $W$, where $F(W)=MW$, gives
$$
      F(z)\ge\sqrt{z-\rho}
            \left(\frac{MW}{\sqrt{W-\rho}}
                         -\frac{2W\sqrt{W-\rho}}{\rho}\right).
$$
This implies (2) since $W\le M/8$. The argument absorbs intervals
already present in the first row and intervals extending beyond the
observed binary precision. It imposes no bound on the height of $m$.

## 3. Sampling the rows after a known shared run

Call a step active if it begins with nonzero count gap or is a
departure from zero. At a count tie with nonzero difference $d$,
exactly $v_2(d)$ inactive steps precede the next departure. A zero
difference at a tie gives permanent inactivity. As in
[Branching §1](BRANCHING.md), at a tie the difference is determined
by the observed prefix and the first state is conditionally Haar.
For binary $D$ the difference need only be binary integral. This
is enough to know its valuation. The embedded walk and excursion
tail in [Uniform §2](../dual/UNIFORM.md) still apply since the
shared-run congruence at nonzero gap needs only a binary integral
intercept. In particular if $J_w,U_w$ count departures and active
steps in $w$ steps starting with tied counts, then
$$
      \mathbb E|\Delta_w|=\mathbb E J_w,\qquad
      \mathbb E U_w\le C\sqrt w\,\mathbb E J_w .                \tag{5}
$$
For the second inequality, sum over possible departure dates the
conditional expectations of their excursion lengths truncated at
$w$, each $O(\sqrt w)$ by that tail. The first identity uses the
drift of the absolute gap.

Suppose at a tie we know the difference to be $2^H m$ with $m$
an odd binary unit and $H\ge1$. Condition at this time, run the
$H$ shared steps, and reset date zero to their **end**. The
difference then is $3^A m$ for $A\sim\operatorname{Bin}(H,1/2)$.
The first state at this end is Haar independently of $A$. Define
$$
   M=\lfloor\sqrt H\rfloor,\qquad
   W=w(H)=\max(1,\lfloor M/8\rfloor),\qquad
   B=\lceil20\log_2(2+W)\rceil .
$$
We only use the geometry for large $H$. For any integer
$B\le z\le W/2$ let $Q(z)$ be the sum of the probabilities
$$
    \Pr\{\text{at least one active step in }[j-B,j+z+1)\},
       \qquad B+1\le j\le W-z-1 .
$$
We claim, with absolute constants,
$$
                         \sqrt{Wz}\ll Q(z)+z .                  \tag{6}
$$

Indeed at time $t=j-B$ the variable $a=A+p_t$, using the odd
count of the first arm since the reset, has law
$\operatorname{Bin}(H+t,1/2)$. Each row from $\lfloor H/2\rfloor$
through $\lfloor H/2\rfloor+M-1$ has probability at least $c/M$
by the central binomial bounds, uniformly in $t\le W$.
Use this rectangle in §2 by absorbing $3^{\lfloor H/2\rfloor}$
into $m$. No independence between the row and the subsequent
activity is needed.

For each arm write its intrinsic affine correction as $R_t$,
starting at zero and updated by $R\mapsto(3^u R+u)/2$ at parity
$u$. On either arm $\mathbb E R_t=t/4$ by the fresh fair bit,
so with probability $1-O(W^{-3})$ both corrections through $W$
are bounded by $W^5$, by Markov and a union bound. If the test
window is inactive the counts agree at $t$, and
$$
                2^t d_t=3^a m+C_t,\qquad
                     C_t=2^t(R_t^{(2)}-R_t^{(1)}) .
$$
Here $d_t$ is the binary state difference, $C_t$ is an ordinary
odd integer since $t\ge1$ and $m$ is odd, and
$v_2(d_t)\ge j+z+1-t$. On the good correction event the residue
$s=-C_t$ therefore gives
$$
        2+\log_2|s|\le j,\qquad
        \min(W,v_2(3^a m-s))\ge j+z+1 .
$$
Thus the whole unit interval $[j,j+1)$ is covered even after
shortening by $z$. Summing the expected uncovered lengths and
using the common row probability bound gives
$$
                 (c/M)F(z)\le Q(z)+O(B+z+1)+O(W^{-2}).
$$
Now (2) implies (6).

## 4. How often can a large hold be used?

We prove for an absolute $a_0>0$, uniformly in the binary unit $m$,
that the $W=w(H)$ steps after the hold satisfy
$$
                  \mathbb E J_W\ge a_0 H^\beta .                \tag{7}
$$
The reset date is a departure, so the expectation is at least one.

First suppose (7) is available at all lengths $h<H$. In these $W$
steps list the maximal inactive runs, with lengths $v$ clipped at
the endpoint $W$ and allowing the final run to be part of a
permanent merger. For $1\le h<H$,
$$
      \mathbb E\#\{v\ge2h\}\le
                       2+\frac{\mathbb E J_W}{a_0 h^\beta}.    \tag{8}
$$
In fact, for each such run with actual finite end $e$ and
$e+w(h)\le W$, test the $w(h)$ steps immediately after it. Its
last $h$ shared steps start at a predictable date $e-h$, since
the remaining length is known at the start of the run. At $e-h$
the difference is $2^h$ times a known binary unit. The induction
hypothesis gives at least $a_0 h^\beta$ departures in conditional
expectation. The condition on the end is known before these $h$
steps. For this fixed $h$ the test intervals are disjoint since
$w(h)\le h$ and consecutive tested ends differ by at least $2h$.
Sum by conditional expectation over the runs. At most one run is
clipped or permanent and at most one other end is in the last
$w(h)$ dates. This proves (8).

For $B\le z\le W/2$, summation over dyadic $h\le z$ now gives
$$
   \mathbb E\sum_v\min(v,2z+2)
            \ll z+a_0^{-1}z^{1-\beta}\mathbb E J_W .            \tag{9}
$$
Indeed for each $v$ the summand is bounded by a constant times
$1+\sum_{h\le z,\ h\ {\rm dyadic}} h\mathbf1_{v\ge2h}$,
and the number of runs is at most $J_W+1$.

Every date counted in $Q(z)$ is active or is within $B$ steps of
the left or $z+1$ steps of the right end of an inactive run.
By (5), (6) and (9),
$$
    \sqrt{Wz}\le C\left[z+
         \big(\sqrt W+a_0^{-1} z^{1-\beta}\big)\mathbb E J_W\right] .
                                                                    \tag{10}
$$
Even the direct estimate $Q(z)\ll (\sqrt W+z)\mathbb E J_W$,
obtained by counting two margins per run, gives
$\mathbb E J_W\gg H^{1/8}$ at $z\asymp\sqrt W$. The use of (8)
makes the stronger exponent in (7) possible.

For the induction take $0<a_0\le1$. We need only consider
$a_0 H^\beta>1$. Set
$$
            z=\left\lfloor(a_0\sqrt W)^{1/(1-\beta)}\right\rfloor.
$$
Since $\beta<1/4$, the quantity $a_0\sqrt W$ is then
$\gg H^{1/4-\beta}$. Thus $z\ge B$ and $z=o(W)$ uniformly in the
required range for large $H$. Absorb the first term of (10) and
use $a_0^{-1}z^{1-\beta}\le\sqrt W$ to obtain
$$
  \mathbb E J_W\ge c_0\sqrt z
      \ge c_1 a_0^{1/(2-2\beta)} H^{1/(8-8\beta)}
      =c_1 a_0^{1/(2-2\beta)} H^\beta .
$$
The last equality uses $\beta(1-\beta)=1/8$. Since
$1/(2-2\beta)<1$, we may choose $a_0$ small enough to imply (7)
and also cover the bounded initial range by the certain first
departure. This proves (7) by strong induction.

## 5. The full pair

Assume $K(D)=\mathbb E J_\infty<\infty$ by (5). Then almost surely
there is a first counted merger at a finite time $T_*$. Indeed every
excursion ends almost surely and every remaining nonzero difference
at a tie gives a finite wait. At the merger the common count $q$
gives $3^qD\in\mathbb Z$ by the two affine words. Thus $D$ must
belong to $\mathbb Z[1/3]$, and $q\ge P$ for its reduced denominator
$3^P$. The normalized offsets have magnitudes less than $2^{T_*}$
as in [Branching §5](BRANCHING.md), so $|D|\le2^{T_*}$. Therefore
$T_*\ge n$ for some deterministic positive integer
$n\asymp P+\log(2+|D|)$.

List all finite holds **before** $T_*$. The proof of (8) now gives
$$
       \mathbb E\#\{v\ge2h\}\le K(D)/(a_0 h^\beta)
                           \qquad(h\ge1) .
$$
Here every test can run to completion, including when a merger
occurs during it. As in (9), the expected sum of lengths truncated
at $n$ is $O(n^{1-\beta}K(D))$, since there are at most
$J_\infty+1$ runs and at least one departure. The expected active
time through $n$ is $O(\sqrt n K(D))$ by (5). Together they cover
the first $n$ dates, so
$$
           n\ll (\sqrt n+n^{1-\beta})K(D).
$$
This proves (1) and the stated extension. It permits arbitrary
overlap of the test windows at **different** dyadic scales, since
the summation over scales is geometric.

[Liu]: https://aixiv.online/pdf/2612.03224
