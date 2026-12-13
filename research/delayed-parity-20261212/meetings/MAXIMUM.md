# Extreme height ratios and a parity criterion with a known benchmark

**PROPOSED written theorem.** Use the positive shortcut
map $T(2v)=v,\ T(2v+1)=3v+2$ and draw x uniformly from
$1,\ldots,X$. Write $Q_j$ for its number of odd departures
before date j. Set
$$
 L=\log_2 X,\quad\gamma=\log_2 3,\quad\mu=1-\gamma/2,\quad
 t_*=L/\mu,\quad s_*=\gamma\sqrt{t_*}/(2\mu),\qquad
 R_a(n)=\max_{0\le i\le j\le n} a^{Q_j-Q_i}2^{i-j}.
$$
Let $d_1$ be the ordinary density of starts reaching one,
$d_\infty$ that of unbounded trajectories. For $a=7/2$ take
the positive root $\kappa$ of $1+a^\kappa=2^{1+\kappa}$.
The constants $K_a>0$ in [ASCENTS (2)](ASCENTS.md)
use only a fair random walk and its exponential tilt.

At $n=\lceil 5L\rceil$, for every fixed $u>0$,
$$
 \boxed{\begin{split}
 \Pr_X\left(R_{7/2}(n)\le u L^{1/\kappa}\right)
        &\longrightarrow d_1 \exp(-K_{7/2}u^{-\kappa}),\\
 \Pr_X\left(\max_{0\le i\le j\le n}\frac{T^j x}{T^i x}
                           \le u L\right)
        &\longrightarrow (1-d_\infty)\exp(-K_3/u).
 \end{split}}                                                       \tag{1}
$$
These are maximum increases from **any earlier state**.
For the first line use the real Collatz parity tape,
changing only its score. In particular matching the known
first benchmark $\exp(-K_{7/2})$ at $u=1$, even along
one subsequence, suffices for positive Collatz. Matching
$\exp(-K_3)$ in the second excludes unbounded trajectories.
Neither matching estimate is proved.

At $n=\lfloor t_*\rfloor$ the first multiplier $d_1$
is replaced by $(1+d_1)/2$. More precisely, uniformly
for integers $n\ge D=\lfloor t_*-L^{2/3}\rfloor$,
$$
 \boxed{\displaystyle
 \Pr_X(R_{7/2}(n)\le uL^{1/\kappa})
   =e^{-K_{7/2}u^{-\kappa}}
       \left(1-(1-d_1)\Phi((n-t_*)/s_*)\right)+o(1),}            \tag{2}
$$
where $\Phi$ is the standard normal distribution function.
The second line of (1) has an analogous formula with the
actual postminimum growth times retained in §4.
These statements use [ASCENTS](ASCENTS.md), including its
window comparisons, and the ordinary arrival laws as detailed
below. The proof has to control the ascent **across** the date
where comparisons to independent bits end.

## 1. A bound through one eventual target

Fix any integer target z and any $2<a<4$ with irrational
$\log_2 a$. Take $\kappa$ as in ASCENTS for this a and write
$r_z$ for the date of the first visit, allowing infinity.
For any $\epsilon>0$,
$$
 \Pr_X(r_z<\infty,\ R_a(r_z)>L^{1/\kappa+\epsilon})
                                    \longrightarrow0.             \tag{3}
$$
We need no restriction on $r_z$ on the event of a hit.
To see this, let $P(X,w)$ denote the probability on the
left at threshold w. Put $\ell=\log_2 X$ in the recursion
below, allowing real X by using its integer part as the
input bound. For a small fixed $\delta>0$, $w\ge\ell^\delta$,
$$
 \begin{split}
 P(X,w)\ \le\ &C\ell\,w^{-\kappa}+C\ell^{-\delta\kappa}
   +\sup_{2\le Y\le 2^{\ell^{3/4}}}
                              P(Y,w/\ell^\delta).                 \tag{4}
 \end{split}
$$
Indeed first use ASCENTS (5) on the prefix through D at
this input scale. A hit during the prefix requires no
further argument. The largest score of a suffix ending
at D exceeds $\ell^\delta$ with probability
$O(\ell^{-\delta\kappa})$ by ASCENTS (4).
On the complement, any score crossing D is at most
$\ell^\delta$ times the maximum on the remaining
path from $T^D x$ until its first visit to z, if it
makes that visit. Here only $r_z>D$ is relevant.
Discarding this last restriction gives an upper bound
that uses $T^D x$ only.

By [MASKS (1)](MASKS.md) this endpoint can be replaced
by $T^J x'$ from a fresh uniform $x'\le Y$, where
$J=\lceil\ell^{1/3}\rceil$ and, outside probability smaller
than every inverse power,
$$
               c\ell^{2/3}\le\log_2 Y\le C'\ell^{2/3}.
$$
Indeed $\log_2 Y=\ell-(D-J)+\gamma S$ with a binomial
count S. The fresh trajectory cannot have hit z through
J steps except at negligible cost, since that requires
$x'\le z2^J$. The remaining scores to its first hit are
then bounded by the maximum from the fresh start through
that hit. This proves (4) for large $\ell$, absorbing the
rapidly decreasing errors. The constants can depend on z
and all fixed parameters.

Start the recursion at $\ell=L$ and $w=L^{1/\kappa+\epsilon}$.
Stop at $\ell<K$ for large fixed K. Along every sequence
with $\ell_{j+1}\le\ell_j^{3/4}$ the product of the threshold
losses before stopping is at most $L^{4\delta}$. Choose
$4\delta<\epsilon/2$ and $\delta<1/\kappa$.
All thresholds are then at least $L^{1/\kappa+\epsilon/2}$.
The errors sum to $O(K^{-\eta})$ for some $\eta>0$, using
$\sum_{\ell_j\ge K}\ell_j^{-\eta}\ll_\eta K^{-\eta}$ for
large K. At scales below K only finitely many actual
starts can occur, and every one which hits z has a finite
first-hit maximum. Thus the terminal contribution vanishes
for large L with K fixed. Let K grow. This proves (3).

In particular the maximum **after D up to the first hit**
is negligible at the scale of (1). Precisely, for each
fixed z there is a $\rho<1/\kappa$ such that
$$
 \Pr_X\left(D<r_z<\infty,\
      \max_{D\le i\le j\le r_z}A_a(i,j)>L^\rho\right)=o(1).
                                                                    \tag{5}
$$
Here $A_a(i,j)=a^{Q_j-Q_i}2^{i-j}$. Use the fresh start
at D as in (4), now applying (3) with a small enough
$\epsilon$ and $\rho>(3/4)(1/\kappa+\epsilon)$.
Scores crossing D up to the same target are also
$o_{\Pr}(L^{1/\kappa})$ on this event of a later hit,
by multiplying by the tight suffix maximum of ASCENTS (4).
At $a=3$ this holds also for actual ratios up to the
first hit since all states through it are distinct.
The ratio of the true growth factor to its affine slope
is bounded by an absolute constant by
[ONE_GRADE §1](../renewal/ONE_GRADE.md).

## 2. Conditioning on the absolute minimum

Let $m(x)=\min_{j\ge0}T^j x$ and write $\pi_m$ for the
ordinary density of $m(x)=m$. These densities sum to one.
For example the parity-period version of
[FLOOR (1)](../slopes/FLOOR.md) gives
$\sup_X\Pr_X(m(x)>M)\ll M^{-\eta}$ for some $\eta>0$.
Alternatively for tightness use the countable component
law in [MEET](../trace/MEET.md) and [AFFINE (3)](AFFINE.md).
For each fixed component take a cycle point if periodic,
or a sufficiently far along point of the least member's
orbit if escaping. Visiting that point suffices for the
minimum to be at most its value, and the loss after
summing over a finite list of components can be arbitrarily
small. Either justification suffices here.

A possible minimum m has $T^j m\ge m$ for all j.
Then $m(x)=m$ is exactly the event of first entry to
$[1,m]$ occurring at m. The fixed finite case in
[LANDINGS](LANDINGS.md) gives, uniformly in the cutoff c,
$$
     \Pr_X(m(x)=m,\ r_m\le c)
        =\pi_m\Phi((c-t_*)/s_*)+o(1).                             \tag{6}
$$
This also follows from the finite-label first-arrival
law of [TARGET](../trace/TARGET.md). For an impossible
minimum both sides vanish. For fixed m the event on
the left is readable from $T^D x$ except on a set of
probability $o(1)$, uniformly in c. Indeed there has been
no visit to $[1,m]$ through D except at the negligible
cost in ASCENTS §3. Consequently (6) holds jointly with
the event in ASCENTS (1), multiplying its main term by
$e^{-K_a u^{-\kappa}}$. This is absolute independence
with uniform error, including cutoffs depending on X.

## 3. The parity score

More generally fix $3<a<4$ with irrational $\log_2 a$.
Let $d_+(a)$ be the total density of escapes and of the
periodic components whose odd fraction on the cycle
exceeds $\log_a 2$. Then
$$
 \Pr_X(R_a(n)\le uL^{1/\kappa})=
    e^{-K_a u^{-\kappa}}\left(1-d_+(a)\Phi((n-t_*)/s_*)\right)
      +o(1),\qquad n\ge D .                                      \tag{7}
$$

To check (7), fix a possible minimum m.
If its trajectory is ultimately periodic with negative
log slope per cycle for this a, then the maximum of all its
future interval scores is bounded by a finite constant
depending on m. Irrationality precludes zero log slope.
Combine with (5) and the suffix bound through D. All scores
extending beyond D are then negligible at the stated scale,
using the deterministic product rule to split also at $r_m$.
If instead the log slope is positive, the slope from m
grows at least exponentially for all sufficiently large
dates, by periodicity with a finite initial segment.
The same is true for every escaping m when $a>3$.
Indeed for every $j\ge0$,
$$
   3^{Q_j(m)}2^{-j}=T^j m\, U_j(m)/m\ge c_*/m ,
$$
by the simple-path product bound. Raising to $\log_3 a>1$
gives the lower bound
$(c_*/m)^{\log_3 a}2^{(\log_3 a-1)j}$ for the score
from m. In either growing case $r_m\le n-C_m\log L$
forces an excess above $uL^{1/\kappa}$ for large enough
$C_m$. If $r_m>n$, extending the observed path from D
to n has negligible effect by (5). The intervening strip
of width $O_m(\log L)$ has probability $o(1)$ uniformly
by (6). Use the joint version of (6) and sum over m,
truncating to finitely many minima first. This proves (7).

Every extra cycle has odd fraction at least
$\log 2/\log(10/3)$ by the product over the cycle,
since at each odd departure $3u+1\le (10/3)u$
there. On the standard cycle the fraction is $1/2$.
Thus $d_+(7/2)=1-d_1$ and (2) follows.
In particular this argument distinguishes the two types
of bounded trajectories without a period search.

## 4. The actual height ratio

For each possible minimum m write
$$
          H_m(w)=\inf\{j\ge0:T^j m>w m\}
$$
with infinity allowed. Then uniformly for all $n\ge D$,
$$
 \boxed{\displaystyle
 \Pr_X\left(\max_{0\le i\le j\le n}\frac{T^j x}{T^i x}\le uL\right)
  = e^{-K_3/u}
       \left(1-\sum_m\pi_m
         \Phi\left(\frac{n-t_*-H_m(uL)}{s_*}\right)\right)+o(1).} \tag{8}
$$
Use $\Phi(-\infty)=0$. The ratio event through D can replace
the score event at $a=3$ in the joint version of (6),
by ASCENTS §3 and the continuous limit in ASCENTS (1).
Ratios ending after D but before $r_m$ are negligible
at the scale L by §1. For every later ending date the
largest ratio starts at the minimum m itself, so the
additional exceedance event is exactly
$r_m+H_m(uL)\le n$. These statements on fixed minima and
(6) give (8) by truncation.

For each bounded trajectory $H_m(uL)=\infty$ eventually.
On a simple infinite path the number of states at most Y
is $O(Y^{1-\eta})$ for an absolute $\eta>0$ by the octave
packing estimate of [CURRENT §4](../harmonic/CURRENT.md).
Thus for each escaping m,
$H_m(uL)\ll_{m,u} L^{1-\eta}=o(L)$.
For any fixed $c>1/\mu$, $n\ge cL$ therefore gives the
second line of (1). The first line follows from (2).
No specific growth assumption on an escape is used,
and (8) leaves its possible contribution in the finer
transition window dependent on actual crossing dates.
