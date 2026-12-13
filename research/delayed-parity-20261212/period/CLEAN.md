# Local frequency and pair tests throughout the repeated windows

**PROPOSED written corollary.** Take a segment of distinct positive
odd states with $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$ and
$s\le x_i<4s$. No numerical irrationality exponent or cycle
hypothesis is used. The point is to pass from counts of
exceptional starts to simultaneous restrictions on **every**
relative date of the polynomial windows in [CLIQUES](CLIQUES.md),
including those of the edge copies.

Set $N=\lfloor\log_3 s\rfloor$ and $T=\lfloor s^{0.005}\rfloor$.
There are fixed $\kappa>0$ and positive integers $L_0,L_1$ with
the following properties for all sufficiently large s.

Take any subset of at least $s^{0.33325}$ dates. All conclusions
of CLIQUES §1 hold, with the following additional properties at
every date i of every radius-T window selected there, whether
belonging to a clique vertex, common partner or copy.

1. The next $L_0N$ departures, beginning at i, are in the segment.
   The proportion with $a_j=3$ lies strictly between $0.0075$
   and $0.176$. Each of the following three events has proportion
   strictly between $0.020$ and $0.272$, normalized by all
   $L_0N$ departures.
   $$
       3s\le x_j<4s,\qquad
       2s\le x_j<8s/3\ \text{and}\ a_j=2,\qquad
       s\le x_j<4s/3 .
   $$
2. The next $L_1 N$ steps are in the segment. There is no odd
   y admissible through $L_1 N$ in the sense of
   [WEDGE](../cycles/WEDGE.md) with
   $$
     |y-qx_i|\le s^\kappa,\qquad q=A/B>0,\qquad
        1\le A,B\le s^\kappa,\qquad q\notin\langle 2,3\rangle
   $$
   for integers A and B. This includes partners outside the segment.
3. In the product of any two intervals of $\lfloor\log_2s\rfloor$
   consecutive dates in the selected windows, only
   $O_\delta(\log\log s)$ ordered pairs of distinct dates
   have $\gcd(x_i,x_j)\ge s^\delta$, for every fixed $\delta>0$.
   The two intervals may overlap.

The constants in the local frequency test differ from the
full-cycle constants in [CUBE_RISES](CUBE_RISES.md) and
[OCCUPANCY](OCCUPANCY.md). This allows us to pay for the
union over the polynomially many relative dates.

## Counting exceptional starts of the frequency tests

Consider one event and one side of its asserted range.
Let E consist of the dates having $L_0N$ departures available
and failing that side. We claim $|E|\le s^{0.3282}$ for
sufficiently large fixed $L_0$ and sufficiently large s.
Assume E nonempty and write $d_E=\log |E|/\log s$.

Here are the details for using the pressure estimates locally.
Use all the paths beginning in E. At every common relative
date their states are distinct by distinctness of the segment.
This persists under folding to $[2s,4s)$ since the odd part
recovers the state. There are no marked dates. Fix the common
calendar as in [PERIOD §1](PERIOD.md#1-the-family-and-the-moments).
For example, by the classical finite type of $\log_2 3$,
the ideal phases during $L_0N$ steps have pairwise circle
spacing much greater than $N/s$. Thus the accumulated
$O_{L_0}(N/s)$ phase errors change at most one of the integer
parts used to define the windings. Splitting there gives
boundedly many mechanical pieces and polynomially many choices
in N for the calendar. The phase interval counts used in
OCCUPANCY §1 have $o(N)$ errors uniformly in the initial phase.

On the complete blocks of length at most $\sqrt N$, fix the
records of CUBE_RISES §1 for the rise test, or those of
OCCUPANCY §2 for the other tests. Freezing cut letters and
selecting a largest class leaves at least $|E|2^{-o(N)}$
paths. In this argument there is **no averaging over the
initial dates** to locate paths of the desired frequency.
Every path already fails the same side, so its recorded
frequency satisfies the corresponding weak inequality up
to $o(1)$ from cut blocks, missing transitions and phase
endpoints. Everything after this selection in CUBE_RISES
§2 and OCCUPANCY §2 uses only this common family and its
records. In each bound for $d_E$ we allow an additional
$0.0002+o(1)$ for the finite interval. Indeed the successive
inner lengths in the entropy iterations can be chosen first,
each large compared to its successor, then $L_0$ sufficiently
large compared to the first inner length. There are only
eight fixed tests.

For rises, CUBE_RISES (5) and the two affine estimates there
give, on the respective failing sides, the following bounds
before this error.
$$
   0.31160+2.06946\cdot0.0075,\qquad
   0.54333-1.22672\cdot0.176 .
$$
Both are below $0.3275$.

For each of the other events, OCCUPANCY (5) gives, again
before the extra error, with $\gamma=\log_2 3$,
$$
      d_E\le\frac13+\frac{0.6\,v_R}{\gamma}(r-q).
$$
Here q is the recorded event frequency and r is the endpoint
in the table of OCCUPANCY on the tested side. Indeed the
table certificate is the strict comparison
$\sum_c\pi_c P_c-0.6\,v_R r<\gamma/3$, independent of any
period hypothesis. On the low side $v_R=-3$ and $r\ge0.0257$.
On the high side $v_R=12/5$ and $r\le0.2645$. Thus up to $o(1)$
these two bounds are at most
$$
     \frac13-\frac{1.8(0.0257-0.020)}{1.585},\qquad
     \frac13-\frac{1.44(0.272-0.2645)}{1.585}.
$$
Both are below $0.327$. This proves the claim.

## Removing centers before forming any pairs

Apply [CUBES §1](CUBES.md#1-statements) with
$\eta=0.00005$, obtaining $L_1$ and $\kappa$. At most
$s^{0.32815}$ dates with $L_1 N$ steps available fail the
partner exclusion, since starts are distinct and every
such start is admissible. Remove all centers within T of
these dates or of any of the eight exceptional sets above.
Remove also centers within $T+(L_0+L_1)N+1$ of either end.
The total loss is
$$
            O(s^{0.3282+0.005})=o(s^{0.33325}).
$$
In CLIQUES §2 the initial class still has at least $s^{0.3282}$
members since $(0.33325-0.005)>0.3282$. This is the only
size condition on the starting set used thereafter. Thus all
chosen centers, including those of copies, pass the first
two tests throughout their windows.

Finally every state in these windows is prime to six since
it has an odd predecessor. Ratios at distinct dates are
therefore outside $\langle2,3\rangle$. Use the window theorem
of [RECTANGLES](../cycles/RECTANGLES.md) with $F=G=U$
(the identity polynomial), prime set $\{2,3\}$ and
$\rho=\kappa$. Its slope condition holds for every pair by
the second test, giving the third assertion simultaneously.
