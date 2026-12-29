# The second restricted edit changes the limiting law

**Explore · PROPOSED.** This extends [Limit](Limit.md) using the
negative cycle calculation of [Three](Three.md). Numerical bounds use
[check_three_density.py](check_three_density.py) with helpers from
[check_density.py](check_density.py).

Let $X\to\infty$, $B\to\infty$, $B\le (\log_2 X)/100$. Sample
uniformly from $X\le n<2X$ with $2^{B+1}\mid N=n+1$. The extra bit
fixes eligibility of every potential edit through the first $B$
halvings. As in [Limit](Limit.md), a meeting means that an endpoint
equals $T^L(m)$ for $0<m<n$ at **any** ordinary clock $L$.

* For paths using up to two edits at departures $x\equiv3\pmod4$,
  the fraction with **no meeting through date $B$** tends to $q_*$,
  where $0.504<q_*<0.519$.
* The gain in meeting probability over **one unrestricted** edit
  exceeds $1/25000$ in the limit. Even if both edits are required to
  follow an ordinary first step and to have $3\nmid x$, the fraction
  which have such a two-edit meeting but no one-edit meeting has
  limit inferior greater than $1/50000$.

Thus for more than half of this progression the three-edit budget
in [Three](Three.md) is necessary through the stated horizon, even
when the ordinary comparison is given unlimited time. The gain says
that some of the other starts genuinely use two edits. The horizon
is essential, as [Six](Six.md) illustrates for one edit.

## Additional signed data

For a two-edit endpoint at date $B$, take $t,j,s=t+3+3j$,
$a_0=t+6+2j$ and $a,c$ as in [Three](Three.md). Peeling the last
$a$ odd departures of an ordinary predecessor gives a start
$z=2^E N-M$ with $E\ge0$, positive odd $M\le2^E$, and
$S^{B+E}(M)=c$ with exactly $a$ odd departures. Conversely,
such a signed datum $(E,M)$ realizes an ordinary path from $z$
to the endpoint, by the same parity lifting as in [Limit](Limit.md).

As $B$ increases the sets of data are nested, by continuing both
arms. To obtain their union keep the data of [Limit](Limit.md)
and add precisely the following. If $M$ reaches 61 under $S$ in
$l$ steps with $p$ odd departures, define

$$
        g(M)=11p-7l.
$$

The new data are those with $g(M)+7E\ge49$. Indeed the grade is
unchanged on adding whole circuits, and continuing both arms to 61
gives

$$
             g(M)=11a_0-7(s+E)=4t+45+j-7E.
$$

Conversely take $t=1$, $j=g(M)+7E-49\ge0$. The grade identity implies
$l\equiv s+E\pmod{11}$. At every sufficiently large $B$ the endpoints
on the cycle and their required odd counts therefore agree. If the
first edit must follow an ordinary step, take $t=2$ and replace 49
by 53 in the new-data threshold. After one ordinary odd departure
the trajectory remains prime to three, including through any later
edits.

The ternary probability formula and its approximation by physical
integers in [Limit §2](Limit.md) apply unchanged. In particular the
datum $(E,M)$ supplies the start $2^E N-M$, and a succession of
ordinary inverse blocks with positive gaps $h_i$ supplies a single
class of $N$ modulo $3^d$ after $d$ blocks. A strict crossing means

$$
                    2^{E+\sum h_i}<3^d.
$$

Take the union over all such classes. Its complement has probability
$q_*$. The uniform estimates need only $O(2^E)$ possible $M$ for
each $E$, already proved, and an endpoint upper bound
$O(X^{1.006})$, valid since $a\le B+4$. The number of edit choices
is $O((B+1)^2)$. Thus the long-clock argument of [AllClocks](AllClocks.md)
still applies, and the one-bit stronger conditioning only changes
sampling errors by a factor of two.

## Exact bounds and the strict gain

Run `python -B check_three_density.py`. The checker enumerates the
347 distinct signed data with $E<11$. Each tested $M\le1024$ reaches
the relevant cycle or repeats in fewer than 200 steps. At depth
$D=12$ it marks $255645$ of $531441$ ternary residues by strict
crossings, giving the upper bound $q_*\le30644/59049$.

For the lower bound use [Limit §4](Limit.md), with its weight
$3^d/4^i$ at depth $d$ and current exponent $i=E+\sum h_i$.
This bounds the total probability of later first crossings.
Past depth 12 we can improve it without tracking any further residue
overlaps. Define $F(i,d)$ for $i\le J=128$, $d\le K=80$, by

$$
F(i,d)=
\begin{cases}
 3^{-d},&2^i<3^d,\\
 3^d/4^i,&2^i\ge3^d,\ d=K,\\
 3^d/4^J+\sum_{r=i+1}^{J}F(r,d+1),&\text{otherwise}.
\end{cases}
$$

At a crossing the exact class mass suffices. At a terminal node use
its weight. The remaining formula sums the child bounds together
with the exact total weight of children whose new exponent exceeds
$J$. Thus $F$ is a valid upper bound by induction. The checker
computes it in integer units of $1/(3^{80}4^{128})$.

As before, stop without charge at any class already fully marked.
Apply $F$ at depth 12. At smaller depths continue to use the
exponent cutoff 23, charging $3^d/4^{23}$ for the omitted children.
The remaining $E\ge11$ contribute at most $2^{-11}$. Subtraction
gives the certified lower bound strictly above $0.504$.

Finally there are 34 classes at depth 12 marked by the enlarged
union and missed by the old one-edit enumeration to that depth.
For the threshold 53 there are 20. To prove that a positive fraction
of each target set survives **every** one-edit test, mark its
complement and run exactly the same upper-bound calculation for
one-edit crossings inside it. For $11\le E<17$ include all odd
$M\le2^E$ as an overestimate, paying $2^{-17}$ beyond that.
The lower bounds after subtraction exceed $1/25000$ and $1/50000$
respectively. Each target was marked by a new signed datum at
finite depth. It therefore gives an actual two-edit meeting on the
specified launches for all sufficiently large $B$ and $X$. This
last comparison concerns the difference of the two events, even
when the delayed edit choices are imposed.
