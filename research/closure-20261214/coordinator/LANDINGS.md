# A single ordinary landing, with arbitrary observation time

**PROPOSED written theorem with research inputs.** For each eligible landing site, we can recover its infinite-source first-entry probability to *relative* error tending to zero from a source interval of polynomial height. A reciprocal sum over an explicit set of positive integers controls the answer, with no deadline. A delayed version identifies the mass entering on a short final stretch. The unbounded size of this set near a given floor is a remaining obstruction.

Compare [Younso, 14 December 2026, Theorem 2](https://hexagonmath.org/pdf/2612.01860v1#page=1) for individual landings with a deadline. The notation below uses the same two floors. We give a separate argument from record cones. Our estimates include a constant times $1/a$ lower bound without the power loss, a polynomial source range, and an upper bound depending only on the final deadline and $a$. The constants in this note are ineffective. We use [PR 231, RECORD_CONES (1), (3)][RC] and [PR 237, PRESSURE (1)][PR] including their hypotheses. See also [PR 231, LANDING][LA] on stopped densities and finite moments. We have not independently verified all those inputs.

[RC]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[PR]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md
[LA]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/LANDING.md

## 1. Statements

Use $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers, and $Q_i(x)$ the odd count in $i$ steps. Write $\tau_b(x)=\min\{t\ge0:T^t x\le b\}$ with an infinite value allowed. Fix an integer $a$ sufficiently large, $a/2<y\le a$ an integer with $3\nmid y$, and $R=a^{20}$. Equivalently specify any odd unit $v\le a$ and double it maximally to obtain $y\le a$. Put
$$
 L_X(y;D)=\frac1{\lfloor X\rfloor}
   \#\{a<x\le X:\ \tau_a(x)<\infty,\ T^{\tau_a(x)}x=y,\
                      \tau_a(x)-\tau_R(x)\le D\}.
$$
Here $X\ge1$ and $0\le D\le\infty$. Write $L_X(y)=L_X(y;\infty)$. The initial integer must be strictly above $a$.

Set $\beta=6309/10000$ and $\gamma=\log_2 3$. Use the following origins and their **actual** last stretch:
$$
 \begin{split}
 \mathcal B(y)&=\{u>a:\ T^h u=2y,\ T^i u>a\ (0\le i\le h),\
                          Q_i(u)\ge\beta i\ (1\le i\le h)
                         \text{ for some }h\ge0\},\\
 W_D(y)&=\sum_{u\in\mathcal B(y),\ h+1\le D}1/u,\qquad
 W(y)=W_\infty(y).
 \end{split}                                                       \tag{1}
$$
The integer $h$ is unique because the very next step is a landing. In particular $2y$ belongs at $h=0$.

* There is a natural density $L(y)=\lim_{X\to\infty}L_X(y)$, satisfying
$$
         \frac1a\ll W(y)\asymp L(y)\asymp\sup_{X\ge1}L_X(y).
                                                                    \tag{2}
$$
  Along **every** pair of limits $a\to\infty,\ X/a^{20}\to\infty$,
$$
                         L_X(y)=(1+o(1))L(y)                       \tag{3}
$$
  uniformly and simultaneously over all eligible $y$. All constants are absolute. Integer targets divisible by three have only even preimages. Their finite-source masses have a different behavior and they are excluded from (2)–(3).

* There are absolute constants $C,C_0$ such that
$$
    L_X(y;D)\ll W_D(y)+a^{-1.0004}\qquad(X\ge1),                    \tag{4}
$$
$$
    W_D(y)\ll L_X(y;D+C\log a)+a^{-1.0004}
                              \qquad(X\ge C_0 a^{20}).             \tag{5}
$$
  In particular, for $X\ge2a$ one has $L_X(y;C\log a)\gg 1/a$ after increasing $C$ if necessary. For $1\le D\le a/4$ and all $X$,
$$
              L_X(y;D)\ll a^{-1}D^{1+H_2(\beta)} .                \tag{6}
$$
  Thus a logarithmic deadline gives an upper bound of order $a^{-1}$ times a power of $\log a$. The term $a^{-1.0004}$ in (4)–(5) is only for the cutoff at $a^{20}$.

## 2. The strict cone input at the needed slope

Let $A_z^b$ consist of all $x$ reaching $z$ at a strict final maximum of $bi-Q_i(x)$, including the length-zero word. Equivalently on every nonempty suffix of this route the odd fraction is less than $b$. Fix $b_0=22/35$. We need the following for $b=\beta$ and for $b=b_0$, uniformly at all sufficiently large $z$:
$$
 \begin{gathered}
 A_z^b(X):=\#(A_z^b\cap[1,X])\ll X/z,\qquad
          A_z^b(X)=(\rho_z^b+o(1))X/z\quad(X/z\to\infty),\\
                   \rho_z^b\asymp{\bf1}_{3\nmid z}.               \tag{7}
 \end{gathered}
$$
For $b_0$ this is precisely [RECORD_CONES][RC], including uniformity. We give details for $\beta$ to keep the required version explicit.

For $b\le\beta$, every state $w$ at distance $l$ before a strict endpoint $z$ satisfies
$$
 w=2^l3^{-k}(z-B),\qquad 0\le B\le C_\beta,\qquad
                 2^l3^{-k}\ge2^{l(1-\gamma\beta)}                 \tag{8}
$$
where $k$ counts the odd departures on that suffix. Indeed each $1/2$ correction is multiplied by the slope of a still shorter suffix. Sum the geometric series. In particular every earlier state is strictly above $z$ when $z$ is sufficiently large, and a given $x$ cannot have two qualifying lengths to the same $z$. This also gives an absolute upper bound of $O(1+\log(w/z))$ on $l$.

Cut a strict $\beta$ path at the first maximum of $b_0 i-Q_i$ up to its end. The prefix into $v$ is a strict $b_0$ record. The remainder of length $h$ into $z$ is a strict $\beta$ record with every forward prefix having odd fraction at least $b_0$. These conditions suffice for reconstruction. In particular the $\beta$ record at the end is strict even across the prefix, because the earlier record at the cut is also strict at the larger slope. This partitions $A_z^\beta$ into full cones $A_v^{b_0}$.

For these possible residual starts at length $h>0$ we have
$$
                         \sum_v z/v\ll2^{-c h}                    \tag{9}
$$
for some absolute $c>0$. In [PRESSURE][PR] take the tangent $J_p$ to $H_2(q)-\gamma q$ at $p$ slightly above $1/2$. Its condition at $p=1/2$ is strict,
$$
 J_{1/2}(\beta)=1-\gamma\beta>(1-\gamma\beta)H_2(\beta).
$$
Choose $1/2<p<b_0$ sufficiently close to $1/2$ for this to persist. At each $q=k/h\ge b_0$,
$$
     J_p(q)-1+\gamma q
       =-(1-q)\log_2(1-p)-q\log_2 p-1
       \le J_p(b_0)-1+\gamma b_0<0 .
$$
The last inequality holds by strict decrease in $p$ up to $b_0$. Apply PRESSURE (1), multiply by $z/v\ll2^{-h+\gamma k}$ from (8), and absorb the polynomial factors and uniform $o(h)$. This proves (9).

Summing the first bound in (7) for $b_0$ gives the required upper bound. Truncating the residual lengths contributes at most a geometric tail in units of $X/z$ by (9). For every fixed truncation $v/z$ stays bounded above, so the uniform density formula at $b_0$ applies to all remaining terms. This gives (7) at $\beta$ with
$\rho_z^\beta=\sum_v(z/v)\rho_v^{b_0}$ over this partition. The empty residual gives the lower bound for units. For nonunits all ancestors are even doublings, giving density zero.

## 3. The landing partition

Every first landing at $y$ from above $a$ has last departure $2y\mapsto y$. Cut at the first maximum of $\beta i-Q_i$ **up to and including the visit to $2y$**, before taking that final step. Exactly as in the preceding cut, this gives the disjoint identity
$$
               \lfloor X\rfloor L_X(y)
                         =\sum_{u\in\mathcal B(y)} A_u^\beta(X).  \tag{10}
$$
In reconstruction every earlier state of the strict cone stays above $u>a$ by (8). The residual path is exactly the one in (1).

The uniform tail is
$$
                 \sum_{u\in\mathcal B(y),\ u>R}\frac1u
                                \ll a^{-1.0004}.                  \tag{11}
$$
Indeed $2y\ge u\,2^{-(1-\gamma\beta)h}$ implies $h\ge\lfloor\log_2 u\rfloor$ for $u>R$. On each such input octave the first $\lfloor\log_2 u\rfloor$ parities select the integer bijectively, giving at most $O(U^{H_2(\beta)})$ choices at size $U$ by the binomial tail. Sum over octaves and use $20(1-H_2(\beta))>1.0004$. For a fixed $a$ the same proof gives convergence of the whole sum. The elementary numerical inequalities here can also be checked by the script below.

By (7), (10)–(11) and dominated convergence,
$$
                  L(y)=\sum_{u\in\mathcal B(y)}\rho_u^\beta/u,
             \qquad L_X(y)\ll W(y).                              \tag{12}
$$
This accounts for all the units. We need to control nonunits as well. Every nonunit $u\in\mathcal B(y)$ has $h\ge1$, since $2y$ is a unit. It is odd by the first prefix test, so $z=Tu$ is a unit with $z\le2u$. The map from these $u$ to $z$ is injective. All trajectories in $A_z^{b_0}$ land first at $y$. Each such trajectory can be charged by at most $3692$ distinct $z$. Indeed at the visit to $z$ the score $6309i-10000 Q_i$ is a strict record. Its later increment up to $2y$ is at most $3691$ by (1) applied from $u$. Hence each charge uses a different integer record value within $3691$ of the final maximum. This is a bound per source, with its true first landing fixed. Applying (7) to finitely many charges and then exhausting proves $W(y)\ll L(y)$. This proves (2). The same lower comparison permits the uniform error $o(1) W(y)$ in (10) for $u\le R$ to be measured relative to $L(y)$. The tail (11) is $o(L(y))$, proving (3).

## 4. Deadlines

If $u\le R$ in (10), the first hit of $R$ occurs no later than the cut, so $h+1\le D$ is necessary. For larger $u$ apply (11). This gives (4). Conversely take all roots $u\le R$ counted by $W_D(y)$. For units use their strict cones. For nonunits use the preceding charge to $z=Tu\le2R$. In either case any portion of the final stretch between the first visit below $R$ and the corresponding cone endpoint has length $O(\log a)$ by (8), or the first visit below $R$ is later. For $X\ge C_0 R$ the unit-cone lower bounds are uniform by (7), and the two multiplicity bounds just proved give (5). For the lower bound down to $X=2a$, use the single cone $A_{2y}^{b_0}$ and (8). When $X/(2y)$ is bounded its empty word alone suffices.

For (6) fix $1\le h\le D$ and $k=Q_h(u)$, and set $B=2^h3^{-k}$. For each suffix leading into $2y$ the slope is at most two, by positivity and the fact that all preceding values exceed $a$. The length-zero suffix also satisfies this bound. Thus the entire affine offset is in $[0,h]$. Consequently
$$
                    (2y-h)B\le u\le2yB,\qquad B>1/2.
$$
On this interval of length $hB$ test $\max(0,\lfloor\log_2(hB)\rfloor)$ initial parities. For large $h$ this is at most $h$ since $k\ge\beta h$. The binomial tail and the parity dictionary give $O((1+hB)^{H_2(\beta)})$ starts. Their reciprocal sum is
$$
              O\big(a^{-1} h^{H_2(\beta)}B^{H_2(\beta)-1}\big)
$$
because $h\le a/4$. Summing over $k$ costs a constant times $a^{-1} h^{H_2(\beta)}$ by the geometric progression in $B$, with bounded $h$ absorbed. Sum over $h$, include $2y$, and use (4). This proves (6).

The unlimited test in (2) still has long residuals $h$ that (6) need not control. The exact summands in (10) and small-parameter comparisons are tested in [landing_check.py](landing_check.py).
