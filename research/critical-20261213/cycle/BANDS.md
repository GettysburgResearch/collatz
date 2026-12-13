# Few launches can remain in the same fivefold interval

**Proposed written theorem.** Use the positive odd dynamics
$2^{a_i}x_{i+1}=3x_i+1$ with odd $x_i$ and $a_i\ge1$. Write
$\gamma=\log_2 3$, $\tau=2^{-15}$ and, for real $S>1$, put
$$
 I=[S,81S/16],\quad
 l=\lceil(\log_2 S+14)/(3\gamma)\rceil,\quad n=4l.
$$
For all sufficiently large $S$, there are **at most $S^{0.499}$**
distinct positive odd starts with
$$
              x_0,x_n\in I,\qquad
     \#\{0\le i<n:x_i\notin I\}\le\tau n.                         \tag{1}
$$
Excursions may go in either direction. This bound uses the classical
rational Subspace Theorem and the finite integer certificate
[check_transfer.py](check_transfer.py). It is independent of any new
irrationality exponent.

**Cycle consequence with [CLOCK](CLOCK.md).** For all sufficiently
large primitive odd cycles with harmonic mean $X$, and **every** real
$1\le S\le X^{1.001}$, more than $p/131072$ of their $p$ dates lie
outside $[S,81S/16]$. In particular
$$
                  \#\{i:x_i>81s/16\}>p/131072                     \tag{2}
$$
for the actual minimum $s$. There is no restriction on the maximum
or on the frequency of large valuations. This is an asymptotic
consequence. There is a gap of unknown size between it and available
finite checks.

Indeed if at most $\tau p/4$ dates lie outside, more than half the
$p$ launches satisfy (1), by counting each exceptional date $n$ times
and also excluding exceptional endpoints. The lower endpoint $S$
must tend to infinity since $I$ then contains $>p/2$ distinct integers.
But $p/2\le S^{.499}\le X^{.499499}$ contradicts (2) of CLOCK.

**Open-path consequence without CLOCK.** On a simple segment of $M$
odd states, at most $S^{.499}$ complete windows can meet (1). In
particular if $M\ge 4(S^{.499}+n)$, more than $M/131072$ states
lie outside $I$, by the same double count. No escape can eventually
satisfy $c j^\alpha\le x_j\le C j^\alpha$ with $0<c\le C$,
$C/c<81/16$, $0<\alpha<1/.499$. Apply the segment bound to dates
$[J,(1+\eta)J]$ for sufficiently small fixed $\eta>0$ with
$S=cJ^\alpha$. This includes quadratic growth inside such an envelope.

## Proof of the launch bound

We extend the
[finite four-segment argument](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/energy/README.md)
to moving intervals and arbitrarily large heights. We give details of
the changes, including the asymptotic middle-list estimate. The finite
carry certificate here is a copy from that revision.

### 1. Freezing exceptional dates

Fold each $x_i$ by the unique $c_i=2^{g_i}$ with $g_i\in\mathbb Z$ and
$Y_i=c_i x_i\in[4S,8S)$. Put $b_i=a_i+g_i-g_{i+1}$ and
$\theta_i=\log_2(Y_i/(4S))$. Then
$$
 2^{b_i}Y_{i+1}=3Y_i+c_i,\quad
 g_{i+1}\ge g_i+1-b_i,\quad
 \theta_{i+1}=\theta_i+\gamma+\log_2(1+1/(3x_i))-b_i.
$$
In particular $b_i=1,2$. Mark dates outside $I$. At every unmarked
date $0\le g_i\le2$. On each run of $k$ marked dates flanked by
unmarked dates, $g_i$ can decrease by at most one per step. Hence
$-k\le g_i\le k+2$ on the run, so $x_i\ge S2^{-\tau n}$ everywhere.
There are at most $2^{2k+4}\le 2^{6k}$ grade lists on such a run.
Indeed fix the previous grade in three ways. The $k$ nonnegative
increments $1+g_i-g_{i-1}$ sum to at most $k+3$ by the following
unmarked date. Thus there are at most $3\binom{2k+3}k$ choices,
at most $2^{2k+4}$ by symmetry of the binomial coefficients.
Marks and marked grades together cost at most $2^{(15+8)\tau n}$
choices by the binary entropy bound.

The accumulated phase correction is at most
$n2^{\tau n}/(2S)$, exponentially small in $n$. By any finite
irrationality measure for $\gamma$, the thresholds
$\{-i\gamma\}$ for $0\le i\le n$ have at least inverse polynomial
spacing. For example use the
[elementary separation estimate](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).
Thus at most one floor in the rotation description can be changed
by the correction. Displace the initial phase just far enough to
meet that threshold if necessary. If it is the unit cut, no
positive-date threshold can change. The windings therefore equal
the increments of $\lfloor u+i\gamma\rfloor$ for a common phase $u$.
Extending this calendar seven dates at each end costs at most $n+15$
choices including the original calendar.

Replace the tag at a marked date by 4 if $g_i>2$ and by 2 otherwise.
This change is identical for all launches with the same marked data.
For unmarked dates, $c_i=1$ requires
$\theta_i\le2(2\gamma-3)$, hence $b_i=1$ for large $S$. It excludes
the preceding four windings $1212$ whenever they are in the window,
by summing the phase equation with strictly positive corrections.
These are the restrictions of
[BLOCKS §1](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/energy/BLOCKS.md).
The replaced grades still satisfy the transition inequality.
Clipping a grade above two down to two preserves it, including an
incoming step from grade two. For a high marked value we replace
grade $\le0$ by one. On an outgoing winding one the next replaced
grade is at least one because two successive windings cannot both
be one and an unmarked grade zero requires winding one. On winding
two every following grade is allowed. A transition between two
marked dates also satisfies the inequality by the same rule and
the impossibility of dropping from above two to zero in one step.
The first four dates may lack the required preceding windings.
Freeze their replaced tags as well, and reset these four to 2
before using the padded calendar. This costs at most $3^4$ and
retains the outgoing inequality at the fourth date as above.
Only transitions among the $n$ tag positions are required.

### 2. The energy of four segments

For a piece $W$ of length $l$ with replaced tags $c'_i$ write
$$
 C_W=\sum_{i=0}^{l-1} 3^{l-1-i} 2^{\sum_{j<i} b_j}c'_i
$$
in local indices. Split the calendar at each two not preceded by
a one. Between cuts we have $2(12)^k$ with $k=2,3$. This follows
from the rotation, as verified in BLOCKS §1. A tag 1 is allowed
only at the first two windings one of each group. Elsewhere the
alphabet is $\{2,4\}$. Impose the transition rule within groups,
including within partial groups. Dropping constraints across cuts
can only enlarge the count.

We use [BLOCKS §2](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/energy/BLOCKS.md),
level two. For every integer $D$ there are at most $2^{2.366l+7.5}$
ordered quadruples giving $C_{W,1}+C_{W,2}-C_{W,3}-C_{W,4}=D$.
The finite height range in that paper was for verifying calendars
and the clock and list bounds. The group calculation itself applies
at every length $l\ge14$ once a rotation calendar is given.
Indeed the signed count at zero dominates by Cauchy–Schwarz.
For the counts at multiples of $2^{\sum b_i}$ on a prefix, the
transfer to the next group $V$ has entries
$P_V(2^{\sum_V b_i}u-3^{|V|}t)$ from $t$ to $u$, by concatenation
and coprimality. Here $P_V$ is its signed count. The script checks
the positive weight bounds of BLOCKS for every full group and
both cuts. The number of full groups over $l'$ full dates differs
from $(2\gamma-3)l'$ by at most two, the sole length-dependent
estimate in combining them.

Fix the calendar and all frozen data. Let $K$ be the total winding
and $h=\lfloor4l\gamma\rfloor-\lceil\log_2 S\rceil-2$.
Then $h=\gamma l+O(1)$, $h\ge\gamma l+10$ and
$4S\le2^{K-h}$. Subtract the recurrences of two launches. All
changes to the original tags cancel. Both endpoints are integral
since unmarked. Therefore with the concatenated replaced numerator $C$,
$$
              Y_0-\widetilde Y_0\equiv
                   -3^{-n}(C-\widetilde C)\pmod{2^K}.
$$
A word determines the launch since $Y_0\in[4S,8S)$ and its odd part
is $x_0$. Its possible residues divided by $2^K$ lie on one translated
arc of length $2^{-h}$.

For piece $i=0,1,2,3$ take $v=(i+1)l$ and $m$ the winding from
its start to date $n$. Its contribution to $-3^{-n}C/2^K$ modulo one
is the residue of $-3^{-v} C_W$ modulo $2^m$, divided by $2^m$.
Round each contribution down in units of $2^{-h}$ modulo $2^h$.
The four rounded values can have at most six total residues for
actual launches. If $E_i$ counts collisions of pair sums of rounded
values on piece $i$, finite Fourier inversion and Hölder bound the
number of launches per group by $6\prod_i E_i^{1/4}$. Indeed the
normalized fourth Fourier moment of each counting measure equals
its pair-sum collision count.

### 3. The two middle pieces at unlimited heights

A collision gives integers $D,y,z$ with
$$
       D=2^m z-3^v y,\qquad |D|\le 4l3^l,\qquad
       |y|<2^{m+1-h}\ \ (m>h),\quad y=0\ \ (m\le h).
$$
The first bound follows by $|c'_1+c'_2-c'_3-c'_4|\le6$ and
prefix winding products at most $2\cdot3^j$ for length $j$.
The bound on $y$ is the signed error of the four floors in numerator
units. Here $m=(4-i)l\gamma+O(1)$.

On the first piece $v=l$ forces $z=0$ by the bounds above,
hence $3^l\mid D$. On the last $y=0$ forces $2^m\mid D$.
Both allow $O(l)$ different $D$. On each middle piece the number
of possible $D$ is $2^{o(l)}$.

To prove the last assertion suppose at least $2^{\eta l}$ values
occur infinitely often for a fixed $\eta>0$. Pick one $y$ per
value. Partition each coordinate range for $(D,y)$ into
$\lfloor 2^{\eta l/3}\rfloor$ equal intervals and difference two
pairs in a common box. Write $D,y,z$ now for this difference.
We have $D\ne0$ and both size bounds improve by a factor
$O(2^{-\eta l/3})$. Neither $y$ nor $z$ can vanish since
$2^m$ and $3^v$ are both at least a constant times $3^{2l}$.

Apply the classical rational $S$-adic Subspace Theorem in dimension
two to $(U,V)=(2^m z,3^v y)$, with forms $U-V,V$ at infinity and
the coordinate forms at 2 and 3. The product of all absolute
values is at most
$$
    |D|\,|V|\,2^{-m}3^{-v}
    = |Dy|2^{-m}
    \ll l\, 2^{-2\eta l/3}.
$$
The vector has unbounded height at most $2^{O(l)}$. Thus the
inequality puts the vectors on finitely many rational lines.
But $U/V\to1$ while $U\ne V$, impossible. This argument is
ineffective in the location of the last exceptional scale.

Each $E_i$ is consequently at most $2^{2.366l+o(l)}$ by §2.
Combining all factors, the upper exponent in $S$ is at most
$$
      \frac{2.366+4\cdot23\cdot 2^{-15}}{3\gamma}<.499.
$$
This proves (1) for all sufficiently large $S$.
