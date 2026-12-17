# Reading the density of the basin of one from a single low count

**PROPOSED written theorem.** The only non-elementary input used here
is [Tao v7, Proposition 7.3][tao] through [Transfer](TRANSFER.md).
We use the stopped replacement idea of [Nine][nine] and [Phase][phase],
and a simple-path packing argument as in [record cones][cone].
The sharp bound in Nine remains **OPEN**. We replace its required
upper estimate by a lower estimate at polynomial probability, using
only one grade on a harmonic band or an arbitrarily slowly growing
number of grades on the original population.

## 1. Statement

Put
$$
 T(2v)=v,\quad T(2v+1)=3v+2,\quad
 a=\log2,\quad b=\log3,\quad \nu=a-b/2,\quad d=2\nu=\log(4/3).
$$
Write $Q_j(x)$ for the number of odd departures through $j$ steps,
$L=\log N$, $n=\lfloor L/\nu\rfloor$, $p_j(q)=2^{-j}\binom jq$.
Let $d_1$ be the natural density of positive integers visiting 1.
It exists by §3. Take any sequence of integer grades $k$ with
$$
          u=n/2-k,\qquad u/\sqrt n\longrightarrow\infty,
            \qquad u=O(\sqrt{n\log n}).                            \tag{1}
$$

* For $X$ sampled with probabilities proportional to $1/x$ among
  integers in $[N,4N/3)$,
  $$
       \boxed{\displaystyle
            \frac{\Pr(Q_n(X)=k)}{p_n(k)}\longrightarrow d_1.}      \tag{2}
  $$
* For $X$ uniform among integers in $[N,4N)$ and any integer
  $h\to\infty$ with $h=o(n/u)$,
  $$
       \boxed{\displaystyle
        \frac{\Pr(k\le Q_n(X)<k+h)}
             {\sum_{i=0}^{h-1} p_n(k+i)}\longrightarrow d_1.}      \tag{3}
  $$
* In either formula, adding $T^n X=1$ in the numerator gives
  $d_1/2$ as limit. The same holds for $T^n X=2$. The part with
  $T^n X\notin\{1,2\}$ is negligible relative to the denominator,
  **even if there are other components**.

For example take $k=\lfloor n/2-\sqrt{n\log n}\rfloor$. Then
$p_n(k)\sim\sqrt{2/\pi}\,n^{-5/2}$ by Stirling. The threshold
$\limsup\ge1$ for the ratio in either (2) or (3) is equivalent to
the sharp upper bound of Nine. Indeed §3 and §6 give
$$
 \text{every positive orbit visits 1}
  \quad\Longleftrightarrow\quad d_1=1
  \quad\Longleftrightarrow\quad
       \liminf\Pr_{[N,4N)}(T^nX\equiv8\bmod9)\le11/63.            \tag{4}
$$
The estimate of the ratio **from below by 1** in the limit remains
open. The denominator in (2) is a specified fair binomial atom.

## 2. Replacement and crossing probabilities

For both input populations write their law at log scale $w$ as
weights $F(\log x-w)/x$ on integers $x\ge1$, normalized to mass one.
In (2) use $F=d^{-1}\mathbf1_{[0,d)}$, and in (3) use
$F(v)=e^v\mathbf1_{[0,\log4)}(v)/3$. Both have integral one and
bounded variation. Write $[0,c]$ for an enclosing support interval.
The normalizing mass is $1+O(e^{-w})$ by integral comparison.

Start at $w=L$ with the specified time remaining. Until stopping,
take independent fair bits $e_i$ and update $w\gets w-a+b e_i$.
Stop when $w\le B$ or the remaining time is at most
$h_0(w)=\lfloor w/1000\rfloor$. Draw a fresh integer at the
current log scale with the same function $F$. Run all remaining
steps genuinely and add their grade to the prior fair grade.
For each large $B$, the joint terminal grade and endpoint law
differs from the genuine one in sum norm by
$$
                            O_A(B^{-A})                            \tag{5}
$$
for every $A>0$, uniformly over the time horizon.

To check this, compare replacing one step at the current fresh
scale against continuing genuinely. The first parity has error
$O(e^{-w})$ from fair. After the even branch the scale law is
already correct. The odd branch gives one class modulo three on
the scale $w-a+b$, with a shift of the real interval by $1/2$
and a corresponding weight shift. Rounding and deleting the
shift cost $O(e^{-w})$, by counts and variation for the two
displayed $F$. Split into blocks of $2^{4h_0(w)}$ consecutive
integers and a remainder, freezing the weights on each block.
The total cost including the class counts is
$O(2^{4h_0(w)}e^{-w}+2^{-4h_0(w)})$. By
[Transfer (9)](TRANSFER.md) the class can be erased at cost
$O_A(w^{-A-2})$ on the joint grade and endpoint after a further
$h_0(w)$ steps. This also controls the final pair by determinism.
Compare the processes using up to $j$ and $j+1$ fair steps, then
genuine continuation. Summing these one-step errors gives (5),
since the expected visits of the fair walk to each unit strip
are bounded by an absolute constant. After a first visit, a
return at lag $l$ requires a sum of $l$ independent increments
at least $-1$, with exponentially summable probability.

Let $W_j=L-ja+b\sum_{i\le j}e_i$ on the unrestricted fair walk,
and $\tau_B=\inf\{j:W_j\le B\}$. We need a relative formula
at specified grades. For $o=B-L+ja-bq$ and $0\le o<a$ one has
$$
  \Pr(\tau_B=j,W_j=B-o)
        =p_j(q)(R(o)+o(1)),\qquad
  R(v)=\Pr(la-b\textstyle\sum_{i\le l}e_i>v\text{ for all }l\ge1).
                                                                    \tag{6}
$$
The error inside the parentheses tends to zero uniformly as
$j\to\infty$, $q/j\to1/2$ and $0\le o<a$. Other overshoots are
impossible. Indeed condition on the grade and reverse the bits.
The first fixed number of reversed bits tend to independent fair
bits. For the rest, a crossing failure at length $l$ requires
at least $(la-a)/b$ ones. The exponential tail bound is uniform
under the conditioning. For $t\ge0$, the moment generating
function of the number of ones in a sample of $l$ bits without
replacement is at most $(1+(q/j)(e^t-1))^l$, by expanding the
product and bounding each probability of $i$ prescribed ones by
$(q/j)^i$. Now use $a/b>1/2$. This proves (6) without dividing
an error by a small binomial atom.

Extend $R$ by zero outside $[0,a)$. Its integral is $\nu$.
Indeed let $M$ be the minimum of the reversed sums
$la-b\sum_{i\le l}e_i$ including $l=0$, and $M'$ their minimum
over $l\ge1$. Both are integrable by exponential tails and
positive drift. The difference $M'-M$ is the positive part of
$M'$, with mean $\int R$. Dropping the first bit shows
$\mathbb E M'=\nu+\mathbb E M$.

## 3. Density and typical entry into the ordinary cycle

Let $G$ be the basin of $\{1,2\}$. To see that its ordinary
density exists, apply (5) at time $\lfloor 2L/\nu\rfloor$ on the
uniform band. A time stop before the width stop has probability
$o(1)$ at fixed $B$. Indeed on such a stop even the subsequent
fair steps cannot reach zero width, whereas the fair final width
is negative with probability tending to one. The label $G$ is
invariant under the genuine continuation.

The law of the first overshoot $B-W_{\tau_B}$ converges against
bounded Riemann integrable functions $f$ to
$\nu^{-1}\int_0^a R(v)f(v)\,dv$. Here is one derivation.
The variable $\tau_B-L/\nu$ divided by $\sqrt L$ is tight.
Use the binomial central limit theorem at
$L/\nu\pm C\sqrt L$ and the tightness of
$W_j-\min_{i\le j}W_i$ by reversal and negative drift.
In that central range $o_j=(B-L+ja)\bmod b$ determines a
unique possible grade if $o_j<a$. Uniformly there, Stirling gives
$$
     p_j(q)=
       \sqrt{\frac{2\nu}{\pi L}}
       \exp\!\left(-\frac{2\nu^3(j-L/\nu)^2}{b^2 L}\right)
                   +o(L^{-1/2}).
$$
The irrational rotation $a/b$ makes the average of $R(o_j)f(o_j)$
equal in the limit to $b^{-1}\int Rf$ on long consecutive blocks,
uniformly in their starting angle. This follows from geometric
sums for exponentials and approximation from above and below.
Split the central range into blocks of length $\lfloor L^{1/4}\rfloor$,
freezing the Gaussian, then send $C$ to infinity. Its integral
over the line is $b/\nu$. This proves the overshoot assertion.

At fixed $B$, the fresh probability of $G$ at $B-o$ is bounded
and Riemann integrable in $o$, since only finitely many integers
are involved. Thus the limsup and liminf of the initial band
probability differ by at most $O_A(B^{-A})$. Let $B$ grow.
Partition $[1,X)$ into the successive bands with endpoints
$X/4^i$ to get the same limit $d_1$ in natural density.
If any positive orbit misses 1, choose a fixed integer $y$ in
its component prime to three, by taking the shortcut at an odd
departure if necessary. For every
$t=n-s$, $1\le s\le\lfloor\sqrt L\rfloor$, choose an integer
$m$ so that $Y=2^t3^{-m}$ satisfies
$$
                  5N/4\le Y y<15N/4 .
$$
This is possible since adjacent choices differ by a factor
three. Then $m=t/2+O_y(\sqrt L)$, and the limiting central-window
constant can be chosen absolute for each fixed $y$ once $N$ is
sufficiently large in terms of $y$. [Transfer (8)](TRANSFER.md)
with $\eta=1/8$ gives $\gg N/(y\sqrt L)$ starts in $[N,4N)$
first hitting $y$ at that exact time. The different times are
disjoint. This proves $1-d_1\gg1/y$.

We will also use that, writing $\tau(z)$ for first entry into
$\{1,2\}$ and fixing any positive constant $C_1$,
$$
     \frac1D
        \sum_{\substack{D-C_1\le\log z\le2D+C_1,\ z\in G\\
                              \tau(z)>4D/\nu}}\frac1z=o(1)
                            \quad(D\to\infty).                     \tag{7}
$$
On every ordinary band $[H,4H)$ of such scale apply (5) at
$\lfloor4D/\nu\rfloor$ with a fixed large width threshold $B_0$.
With probability tending uniformly to one, a width stop occurs
by $3D/\nu$. This follows from the fair width at that latter
date and the same time-stop observation. The finitely many
possible fresh integers in $G$ then have time to reach the cycle.
The event tested is the endpoint lying in $G\setminus\{1,2\}$,
so (5) bounds its limsup by $O_A(B_0^{-A})$. Let $B_0$ grow,
then use adjacent bands and $1/z\le1/H$ on each. This proves (7).

## 4. A low grade requires an actual repeated state

On every finite simple path of positive integers the sum of
reciprocals of its states is at most an absolute constant $C_2$.
For completeness let $M(X)$ count its states up to $X$ and put
$t=\lfloor\log_2 X\rfloor$. Those starting a run of $t$ steps
with more than $0.60t$ ones number $O(X^{1-\epsilon})$ by
the parity bijection and the binomial tail. On every other
complete run the endpoint is at most
$X3^{0.60t}2^{-t}+(3/2)^t\le X/2$ for large $X$. The intercept
bound follows by induction, and $3^{0.60}<2$.
These endpoints are distinct by simplicity of the path.
Hence $M(X)\le M(X/2)+O(X^{1-\epsilon}+t)$.
Iteration and dyadic summation give the reciprocal bound.

Write
$$
 D_s(z)=as-b Q_s(z)
  =\log z-\log T^s z+
       \sum_{\substack{i<s\\T^i z\text{ odd}}}
               \log\left(1+\frac1{3T^i z}\right).
$$
On a simple path this is at most $\log z+C_2$. Accordingly a
trajectory from $[N,4N)$ with grade (1) has already repeated a
state by time $n$, since $D_n=\nu n+bu$. This is deterministic.

For a cycle $C$ of period $p$ and grade $q$ put
$$
       \ell_C=ap-bq,\qquad c_C=\ell_C/(\nu p).
$$
The correction sum on one lap is exactly $\ell_C$, so
$0<\ell_C\le C_2$. The ordinary cycle has $c_C=1$. On every
other cycle $2^p\le(10/3)^q$ since all odd inputs are at least
three. Thus $c_C\le c_*<1$ with
$c_*=(a-ba/\log(10/3))/\nu$. Whenever the trajectory eventually
enters $C$, splitting into a simple initial path, complete laps
and a partial lap gives
$$
                     D_s(z)\le\log z+2C_2+c_C\nu s.              \tag{8}
$$

## 5. A calculation at one grade

Use (5) with $D=n^{1/8}$ and average the threshold $B$ uniformly
on $[D,2D]$. The error is $o(p_n(k))$ by (1) and Stirling since
we can use any fixed power in (5). At grade $k$ the final
nominal log scale is
$$
                   w_f=L-na+bk=-bu+O(1).
$$
A time stop with $w>B$ cannot give this grade since even all
zeros in the remaining steps would keep the scale positive.
Conversely a first fair crossing by time $n$ could be precluded
by an earlier time stop only if the fair walk then dropped to
$B$ in the remaining $h_0(w)$ steps. For the contributing
crossings below, that issue disappears. Indeed their remaining
time $s$ satisfies $s\gg u\gg D$ by (8), while an earlier time
stop would force its own scale to be at most
$B/(1-a/1000)$ and its remaining time $O(D)$.

Fix the fresh integer $z$ and the remaining time $s$. The
required fair grade and scale at the crossing date $j$ are
$$
    j=n-s,\quad q=k-Q_s(z),\quad
    w=L-ja+bq=w_f+D_s(z),\quad v=\log z-w\in[0,c].                \tag{9}
$$
In particular $D-a\le\log z\le 2D+c$.
If (9) holds, $D_s(z)\ge\log z+bu-O(1)$. By §4 a cycle
has already been entered and (8) implies
$$
                          c_C\nu s\ge bu-O(1).                   \tag{10}
$$
For fixed $z,k$ the number of possible $s$ is
$\le p(1+c/\ell_C)\ll1/c_C$: on each age class modulo $p$
after cycle entry, $D_s$ increases by $\ell_C$ at the next lap.
The bound is uniform over cycles, even when $p$ is unbounded.

The contribution for each pair $(z,s)$, integrated in $B$,
is at most
$$
                     O\left(\frac{p_j(q)}{Dz}\right).            \tag{11}
$$
Indeed the width must satisfy $0\le B-w<a$ and the conditional
crossing probability is at most one. All $j<n/2$ together cost
$O(e^{-c_3 n})$ by binomial tails for a first crossing in this
range, at each threshold. For $j\ge n/2$,
$$
 q-j/2=-\nu s/b+O(D),\qquad
 p_j(q)\ll n^{-1/2}\exp(-2(q-j/2)^2/j).
$$
The first formula uses $w=O(D)$ in (9). The second follows
from Stirling in the middle half of the grade range. Outside
it the binomial entropy bound has a strict exponential margin
over the quadratic exponent. On the other hand
$p_n(k)\sim\sqrt{2/(\pi n)}\exp(-2u^2/n)$ by (1).
For $c_C\le c_*<1$, (10) now gives
$$
 \frac{p_j(q)}{p_n(k)}\ll
       \exp\big(-c_4 u^2/(nc_C^2)\big)
$$
with $c_4>0$ absolute. Even after multiplication by $1/c_C$
this tends to zero uniformly. Summing (11) gives a negligible
relative contribution outside $G$. For $z\in G$ the ratio is
$O(1)$ by the same bounds, using $uD/n\to0$.

We may consequently discard $z\in G$ with $\tau(z)>4D/\nu$
by (7), and discard fixed-width boundary strips at $D$ and
$2D$ at relative cost $O(1/D)$. For the remaining $z\in G$ and
$r\in\{0,1\}$ write
$$
          Q_s(z)=s/2+m_r(z)\quad(s\ge\tau(z),\ s\equiv r\bmod2).
$$
These constants exist since the eventual cycle has grade one
in two steps, and $|m_r|=O(D)$. The condition (9) becomes
$$
        v=\log z-w_f-\nu s+b m_r(z)\in[0,c].
$$
It forces $s=bu/\nu+O(D)$, so it is safe both to extend $s$
to the whole progression and to use the cycle formula.
Here $p_j(q)/p_n(k)\to1$ uniformly by Stirling since
$q-j/2=-u-m_r$ and $uD/n+u^3/n^2=o(1)$.
Apply (6) and integrate $B$ over the full range $[w,w+a]$,
available after discarding boundary strips of width $c+a+1$.
The contribution, divided by $p_n(k)$, is
$$
                   \frac{\nu F(v)+o(1)}{D z}.
$$

For (2) the allowed values of $v$ have spacing $2\nu=d$ on
each parity progression, so exactly one contributes $1/d$
per parity. For (3), define the bounded-variation periodic sum
$P_F(v)=\sum_{j\in\mathbb Z} F(v-dj)$, with period $d$ and
mean $1/d$. As $k$ increases by one, the argument of $P_F$
decreases by $b$, an irrational rotation modulo $d$.
Over any $h\to\infty$ consecutive grades its mean tends
uniformly to $1/d$. All the preceding estimates are uniform
over this window, and $p_n(k+i)/p_n(k)\to1$ uniformly since
$hu/n\to0$. Thus each parity contributes asymptotic weight
$\nu/d=1/2$ times the harmonic mean on $G$ over
$D\le\log z\le2D$. This mean tends to $d_1$ by partial
summation. Exactly one parity has final state one and the other
has final state two, with the choice allowed to depend on $z$.
This proves the claims.

## 6. Relation to the residue eight

Here are the details giving (4) from the same inputs. For the
ordinary population use a fixed large $B$ in (5). A time stop
has probability tending to $1/2$ as $N\to\infty$. Indeed
$W_n/\sqrt n$ tends to a centered normal variable with standard
deviation $b/2$, and its distance above its running minimum is
tight. If that minimum is above $B$ there must be a time stop,
and on a time stop $W_n>0$.

The remaining time on the time stop is $h_0(w)$ up to one step
since the previous scale differs by at most one. The fresh integer
is uniform modulo $9\cdot 2^{h_0(w)}$ to error $O(2^{h_0(w)}e^{-w})$.
Consequently its remaining bits are fair and independent of its
initial residue modulo nine up to the same error. With at least
two odd choices the terminal residue has forgotten the initial
one. Thus as $B$ grows the terminal probability of eight on
this part is $22/63+o(1)$, using the stationary probabilities
$(8,16,11,4,2,22)/63$ on $1,2,4,5,7,8$ for the two affine maps.
Their balance follows by direct substitution. The time stop
automatically passes the test
$$
     U=\{L-ja+bQ_j(X)>B/2\text{ for all }0\le j\le n\}.
$$
The replacement proof of (5) also retains this event. During
one comparison of duration $1+h_0(w)$ from $w>B$ no path can
cross $B/2$, and the grade at the comparison date determines
the scale there. Hence the probability of $U$ and terminal
residue eight has lower limit at least $11/63-o_{B\to\infty}(1)$.

If all paths reach 1 the width stop gives no contribution in
the limit at fixed $B$. There are finitely many fresh states
and the remaining time tends to infinity in probability on a
width stop, by the fair central limit theorem at $n$.
If there is a failure take a fixed $y$ in its component as
in §3. On its forward path every odd departure is at a state
at least three, so $Q_s(y)\ge(sa-\log y)/\log(10/3)$.
Hence among the first $\lfloor\sqrt L\rfloor$ departures there
are $\gg\sqrt L$ adjacent pairs of ones. Each such pair ends
at a state congruent to 8 modulo nine. Apply the disjoint
first arrivals in §3 at the corresponding remaining times $s$.
At arrival, $L-ta+bm=\log(N/Y)$ is bounded in terms of $y$,
so these starts are outside $U$ for all sufficiently large $B$.
They give a strict excess $\gg1/y$. Sending $B$ to infinity
proves (4).

## Evidence and remaining question

[check_center.py](check_center.py) replays first-crossing identities, the
two ages of the harmonic filter on a finite set, and the six
stationary weights. These are exact finite checks only.

The argument concerns positive ordinary inputs throughout.
In (2)–(3) the event is small even if all orbits converge. The
simple-path bound ensures that it detects cycles, but gives no
lower bound on its frequency. Showing that it has at least the
fair binomial mass along a subsequence would settle convergence.
The contribution of escape to the population *missing* from the
left tail is just as relevant as that of a nonstandard cycle.

[tao]: https://arxiv.org/pdf/1909.03562v7#page=35
[nine]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/NINE.md
[phase]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/PHASE.md
[cone]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
