# A closed formula up to four times the minimum

**PROPOSED.** Use the notation of [Occupancy](Occupancy.md).
Put $\gamma=\log_2 3$, $\beta=\gamma-1$, $u=1-\beta$.
For $0\le v\le1$ write
$$
           F=2^{1+v},\qquad H(v)=v-u\max(0,v-\beta).
$$

1. A consecutive segment of **distinct** odd states confined to
   $[M,FM]$ has length at most $M^{H(v)/\gamma+o(1)}$ as
   $M\to\infty$. This uses no cycle hypothesis or period theorem.
2. For every fixed $v$ with $H(v)<\gamma/2$, every sequence
   of segments as in Occupancy §1 has a positive lower limit
   of the fraction of states above $FM$. The same holds for
   primitive cycles with growing periods under Occupancy §4.
   In particular
   $$
      \liminf\frac{\max x_i}{\min x_i}
        \ge 2^{1+(\gamma/2-u\beta)/\beta}
        =3.8363069\ldots
   $$
   on the **odd** states of such cycles. For the unshortened raw
   map the corresponding ratio has lower limit at least
   $11.5089207\ldots$ since every odd state is followed by $3x+1$.
   These are asymptotic bounds. No rate for their onset is asserted.

## Counting the strip

In the limiting rotation, except at endpoints of measure zero,
there is always a choice of height 0 and height 1 is available
exactly for phases $\theta<v$. No higher height is allowed.
The only restriction between adjacent allowed choices is that
$0\to1$ is forbidden at a zero carry, i.e. for $\theta<u$.
All these edges are disjoint, since $u<\beta$ and the next phase
is then $\theta+\beta$. Each such edge with both heights optional
at both ends replaces four independent choices by three. If the
second height is optional then so is the first. The edges with a
penalty therefore start on an interval of length $(v-\beta)_+$.
The frequency of optional vertices is $v$. Since $2-\log_2 3=u$,
the log count per date is $H(v)$ by uniform equidistribution.

For claim 1 take $n=\lceil\log_3 M\rceil$ and count length-$n$
windows with endpoint included. Split the initial phase into $n$
subintervals. In one such interval the rotation with a reference
initial point determines all allowed heights and carries up to
$o(n)$ exceptions, uniformly, by the estimate in Occupancy §2.
Even a possible height 2 at $F=4$ is among those exceptions.
At each exception one can allow all three heights, both carries
and discard the constraints on the two incident edges, costing
only a constant factor. The total number of possible words is
$2^{n H(v)+o(n)}$. For each word all endpoint values lie in one
residue class modulo $3^n$, by the unrolled recurrence with
invertible power of two. There are $O(1)$ such values in
$[M,FM]$, and they are distinct. Including the omitted $n$
boundary dates proves claim 1.

## Allowing occasional high values

Use the threshold reward in Occupancy. At fixed block length $B$,
subtract the full reward $t$ from the pressure and let $t$ increase.
The normalized product of operators converges in norm, for almost
every phase, to the one requiring **all** $B$ starting heights in
the strip. Indeed each forbidden one-step row after normalization
has weighted norm at most $4\cdot 2^{-t}$, and the other rows are
unchanged. The allowed all-zero path keeps the product norm at least
one, and $4^B$ bounds it above. Hence the mean log norm converges.
For the restricted product, its norm is at most the number of allowed
height words times an absolute factor. Only the terminal height is
unrestricted and it is at most 2 almost everywhere. The norm is
also at least a constant times the count by choosing a more numerous
starting height and allowing terminal height zero. The strip count
therefore gives
$$
                \lim_{B\to\infty}\lim_{t\to\infty}
                           (P_B(t)-t)=H(v).
$$
When $H(v)<\gamma/2$, choose a **fixed** $B$ and then a **fixed** $t$
so $P_B(t)-t<\gamma/2$. Equation (4) of Occupancy gives an upper
fraction strictly below one for the states in the strip. This proves
claim 2. The approach permits excursions outside the strip of
unbounded individual height.
