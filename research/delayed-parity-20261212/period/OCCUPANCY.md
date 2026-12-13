# Occupation of the fourfold window and the period error

**PROPOSED written theorem with an integer certificate.**
Take a sequence of primitive positive odd cycles
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, with minimum
$s\to\infty$, least odd period p, and $o(p)$ visits at
or above $4s$. Let $\gamma=\log_2 3$, $A=\sum_i a_i$.
Assume
$$
                       p\ge s^{1/3-o(1)} .                         \tag{1}
$$
A possible source is the separate unverified external result
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
as in [RISES](RISES.md). Write $H=p^{-1}\sum_i s/x_i$.
Then
$$
 \boxed{\begin{aligned}
   0.4511&<\liminf H\le\limsup H<0.6125,\\
   0.2169&<\liminf s(A/p-\gamma)
                    \le\limsup s(A/p-\gamma)<0.2946 .
 \end{aligned}}                                                   \tag{2}
$$
Thus an upper rational approximation $A/p$ arising from
such a cycle places the minimum s in a particular interval.
The error has order $1/s$ either way. This does not improve
the power in (1).

Here are three simultaneous bounds on frequencies, each
normalized by **all p departures**. The endpoints are strict
for every subsequential limit.

| Event at i | Lower | Upper |
|---|---:|---:|
| $3s\le x_i<4s$ | 0.0257 | 0.2645 |
| $2s\le x_i<8s/3$ and $a_i=2$ | 0.0279 | 0.2634 |
| $s\le x_i<4s/3$ | 0.0263 | 0.2629 |

These three frequencies sum to $2-\gamma+o(1)$. The proofs
use one weighted count for any subdivision of the phase circle
into a fixed number of intervals. This count, (5) below, is
independent of (1). It uses the classical Subspace Theorem via
[PROJECTED](PROJECTED.md) and [CUBES](CUBES.md).

## 1. Folded phases and the statistics

Use $Y_i=2^{g_i}x_i\in[2s,4s)$,
$u_i=\log_2(Y_i/(2s))$, $y_i=2^{-u_i}$. The phases advance
modulo one by $\gamma+O(1/s)$, so they are equidistributed
as in [FREQUENCIES §4](../cycles/FREQUENCIES.md#4-applying-the-bounds-to-cycles).
Outside the marked dates $x_i\ge4s$ we have $g_i=w_i$ a
bit, $2^{g_i}=1+w_i$. On unmarked adjacent departures
$a_i=b_i+w_{i+1}-w_i$ with $b_i$ the winding.

Write R for a letter of two windings 12, pairing each
winding one with its successor, and T for a remaining two.
Up to $o(p)$ exceptions R starts at $0\le u_i<2-\gamma$,
hence $3/4<y_i\le1$. Its second phase is
$u_i+\gamma-1+O(1/s)$, covering $[\gamma-1,1)$.
Thus T starts at $2-\gamma\le u_i<\gamma-1$, corresponding
to $2/3<y_i\le3/4$. Here and below, labels at a bounded
number of cut points in the limiting phase partition may
be assigned on either side. The total proportion in shrinking
neighborhoods of such points tends to zero.

The allowed R tags are $00,01,11$, with carry digits
$d=3w_i+2w_{i+1}=0,2,5$. The three events in the table
count respectively these three types of R, up to $o(p)$.
Indeed a state in $[3s,4s)$ is the **second** member of
an R with tag ending in zero, forcing $00$. An R with
first member at least $2s$ and $a_i=2$ has tag $01$.
A state below $4s/3$ is the first member of an R beginning
in one, forcing $11$. The converses follow by the same
phase intervals, with adjacent marked dates discarded.

Define
$$
    Z=\frac1p\left(\sum_{\mathrm R}y_i d_i+
                               \sum_{\mathrm T}3y_i w_i\right)
$$
over regular letters, using i for the first date of a letter.
On unmarked dates $s/x_i=y_i(1+w_i)/2$. At R the second
$y_{i+1}$ is $(2/3)y_i+O(1/s)$, so equidistribution gives
$$
       H=\frac1{4\ln 2}+\frac Z6+o(1),\qquad
       s(A/p-\gamma)=\frac H{3\ln 2}+o(1).                         \tag{3}
$$
The second identity follows by multiplying the odd equations
and expanding $\log_2(1+1/(3x_i))$, uniformly for $x_i\ge s$.

## 2. A weighted count for phase subdivisions

Use binary logs, $N=\lfloor\log_3s\rfloor$. Divide the R
and T phase intervals at any fixed finite set of points.
A type c now includes the phase interval as well as R or T.
Write $\pi_c$ for its length in u and $a_c=3$ or 2 for the
alphabet size. Give the letters of type c fixed real scores
$M_c(x)$ and a fixed real multiplier $v_c$. Set
$$
      F=\frac1p\sum_{i\text{ starts a regular letter}}
                                      v_{c(i)} M_{c(i)}(x(i)),
$$
where $x(i)$ here denotes the tag word, not the odd state.

Use $\lambda=\sigma=3/5$, four successive anchored differences
and the moment power K equal to three in PROJECTED. Then
$\sigma=2K(1-\lambda)/(K+1)$. Make the following definitions
separately at each type c and suppress c in them.
Choose numbers $h_0,\ldots,h_4$ satisfying
$$
           h_0/2+h_1/2+h_2/4+(h_3+h_4)/8=v_c .
$$
Choose auxiliary rows $y_j$ in log units, $1\le j\le3$,
with an entry for each of j axes and each positive absolute
signed digit $|d|$. Use order $2,3,5$ for R and $1$ for T.
Let $x_j$ be row $y_{j-1}$ followed by zeros on the new axis,
with $y_0$ empty. Put $z_j=2x_j-y_j$ for $j<4$ and $z_4=x_4$.
These auxiliary row names are local to the count.

Define letter weights $W_j$, $1\le j\le4$, on the vector
digit zero or a signed digit on just one of the j axes.
$$
 \begin{aligned}
    W_j(0)&=a_c^{1_{j=4}/3}\sum_x 2^{2h_j M(x)},\\
    W_j(d e_r)&=2^{z_{j,r,|d|}+h_j(M(x)+M(x'))}.
 \end{aligned}                                                     \tag{4}
$$
In the second line x and $x'$ are the two tags determined
by their nonzero carry difference d, in order. Take $W_j=0$
on the remaining residues in $(\mathbb Z/m_c)^j$, $m_c=9$
for R and 3 for T. The signed digits including zero are
distinct modulo $m_c$.

Put
$$
 \begin{aligned}
    E_0&=\log\sum_x2^{h_0M(x)},\\
    E_j&=\log\sum_d\left(\sum_x W_j(x)W_j(x+d)\right)^3
                                            \quad(1\le j\le4),\\
    P_c&=\frac{\lambda E_0}2+
       \sum_{j=1}^4\frac{\sigma E_j}{6\cdot2^{j+1-1_{j=4}}}.
 \end{aligned}
$$
The second line sums over vector residues. We have
$$
 \boxed{\displaystyle
       \gamma\,\frac{\log p}{\log s}
            \le \sum_c\pi_c P_c-\lambda F+o(1).}                  \tag{5}
$$

### Records and selection

Use the reduction of RISES §1 on $L_0 N$ consecutive dates
for an arbitrarily large fixed $L_0$. The full-cycle mean
of the test defining F is the average of these window means
up to $o(1)$ from the two ends. Since the test is bounded,
for any fixed $\epsilon>0$ a positive fraction have window
mean at least $F-\epsilon+o(1)$. We can require low endpoints
and $o(N)$ marked dates as there. On regular blocks of length
at most $\sqrt N$ and consisting of complete letters, record
the counts of every tag word at every type c. Only $o(N)$
blocks are needed after the cuts at marks and calendar ends,
so by concavity of the log the records cost $o(N)$ bits.
Cut letters can be frozen at the same cost.

In addition to the windings and marks, fix the phase type
of each regular letter. This also costs $o(N)$ bits.
An ideal rotation word through a fixed number of phase cuts
has $O_{L_0}(N)$ possibilities, obtained by partitioning the
initial phase at the translated cuts. The actual phases
differ on the circle by $O_{L_0}(N/s)$ from the ideal ones,
hence give $o(N)$ changed symbols by uniform equidistribution
of long rotation words. In particular the type frequencies
throughout the selected windows converge to $\pi_c$.
We get a family of size at least $p2^{-o(N)}$, and a fixed
record for each complete block across the family.

### Using the weights

Use the cube invariant of [CUBES §6](CUBES.md#6-iterating-the-estimate).
Every vertex on a complete block satisfies the same recorded
counts. On a letter of nonzero activity, half the vertices
have x and half have $x'$. On an inactive letter all have
the same tag. Therefore on multiplying the two score weights
$2^{h_j M(x)}$ and $2^{h_j M(x')}$ at each letter, with
$x'=x$ on inactive letters, the product over a block equals
$2^{2\sum h_j M}$ on every actual cube. The sum here is over
the block's recorded tags with their types. Summing out
the choices on inactive letters gives the first factor of
(4) without $a_c^{1_{j=4}/3}$. This proves the analogue of
[CUBE_RISES (3)](CUBE_RISES.md#1-all-the-records-on-a-block),
with the inverse record factor $2^{-2\sum h_j M}$.
The other bound there, by the product of sizes of inactive
alphabets, is immediate.

Use the entropy iteration in CUBE_RISES §2 with potential
$\sigma x_{j,r,|d|}$ on active letters and zero otherwise.
For the prefix at each step the conditional entropy is bounded
by the log number of choices from the records. As in that
iteration the next potential vanishes on the new axis, so
the combined charge at an old active letter is
$\sigma z_{j,r,|d|}$. At stage four use the hereditary count
of [FREQUENCIES (6)](../cycles/FREQUENCIES.md#2-a-counting-inequality-for-common-calendars)
with coefficient $4/5$, splitting it as
$\sigma+\sigma/3$. Thus (4) includes the extra inactive
weight $a_c^{1/3}$ only there. At the root use $E_0$ with
the single score correction $-\sum h_0 M$ on each block.

The arithmetic estimate at each positive stage is
[PROJECTED (3)](PROJECTED.md#1-a-projection-bound-for-weighted-differences)
with moment three and letter weights (4). Its log contribution
is $\sigma/6$ times the date average of $E_j$, charged at
letter starts. Indeed for any prescribed translates the
one-letter moment is at most the central moment by Hölder.
Then subtract the actual carries and continue to earlier
letters. This needs no assumption on how the phase types
are ordered. The frequency correction at these stages is
$-2\sigma$ times the corresponding date average of $h_j M$.
The averaging over anchors transports the fixed records
and letter costs to the initial interval as in RISES §3,
since charges per letter are bounded and cut blocks cost
$O(\sqrt N)$ per boundary.

The root cost enters with coefficient $1/2$, the next three
costs with $2^{-j-1}$, and the last with $2^{-4}$, by the
conditional resampling identity of CUBES §6. Thus the score
corrections add to $-\lambda$ times the selected window mean
of $v_c M$. Replace this mean by its lower bound, choose the
nested fixed lengths from the innermost outwards to make the
end errors arbitrarily small and send $\epsilon$ to zero.
This proves (5).

## 3. Applying (5)

For the table use one R type and one T type, of frequencies
$2-\gamma$ and $2\gamma-3$. Give R score one at the desired tag
and zero at the other two. Set the T scores to zero. Use
$v_R=-3$ for the lower bounds and $v_R=12/5$ for the upper
bounds, with $v_T=0$. The script checks each endpoint by
(1) and (5).

For (2) use the R scores $0,2,5$ and the T scores $0,3$.
We want $\sum y_i M_{c(i)}(x(i))/p=Z$. Take $v=-7/10$ for
the lower bound and $v=3/5$ for the upper bound. For each fixed
$0\le t<1$ subdivide the two types by
$$
                         i=\lfloor48 y+t\rfloor
$$
where y is the phase variable $2^{-u}$. On such a subdivision
use multiplier $v_c=vi/48$. Index i runs from 32 to 36 for T
and 36 to 48 for R. Write $P_i$ for $P_c$ using this multiplier
on a given type.

Integrate (5) in t from zero to one. This is legitimate with
an $o(1)$ error along the cycle sequence. For each fixed t the
limsup of the left side minus the main right side is at most
zero, and the expressions are uniformly bounded, for instance
by [PROJECTED (1)](PROJECTED.md). Use the upper form of Fatou's
lemma. The mean of the rounded weight $i/48$ is y exactly,
so the score term becomes $-\lambda vZ$. The integrated cost
is obtained by linear interpolation of the $P_i$ on each
interval in y and integration against $dy/(y\ln 2)$. In detail,
on $[i/48,(i+1)/48]$ its contribution is
$$
         \big(P_i-i\Delta_i\big)\log_2\frac{i+1}{i}
                        +\frac{\Delta_i}{\ln 2},
                  \qquad \Delta_i=P_{i+1}-P_i .                  \tag{6}
$$
Sum over $32\le i<36$ with the T costs and $36\le i<48$
with the R costs. This is increasing in each price, as
seen from interpolation. Therefore upper bounds on the
individual prices suffice even if some $\Delta_i$ are negative.
Using (1) bounds Z from below for negative v and above for
positive v. Formula (3) now gives (2) with the strict
comparisons in the certificate.

## 4. Integer checks

Run with Python 3.10 or newer, assertions enabled.

~~~sh
python3 -B check_occupancy.py
~~~

The arrays in [check_occupancy.py](check_occupancy.py) have
four initial entries giving $h_1,\ldots,h_4$ in hundredths,
then the rows $y_1,y_2,y_3$ in hundredths. For (6) only, scale
the four initial entries by $i/42$ for R and $i/34$ for T
and round to the nearest integer, ties to even, before dividing
by 100. In all cases $h_0$ is chosen from the exact relation
in §2. The lower and upper multipliers for the table use the
corresponding pair in TAGS, with T_FIXED for T. The harmonic
test uses the pairs in HARMONIC, each ordered R then T.

The script rounds the exponential weights up to multiples of
$10^{-5}$ by integer powers, including the extra factor on the
inactive letters at stage four. It computes the third moments
by direct integer pair convolution. The logs are rounded up by
[check_rises.py](check_rises.py). It tests both endpoints of
$1.584962<\gamma<1.584963$ for the table after clearing positive
denominators. For (6) the logarithm of the ratio is bounded
from the required side by applying the upper log routine to
its 64th power or the reciprocal of that power, then dividing
by 64 with the corresponding sign. The natural logarithm
$\ln 2=2\operatorname{arctanh}(1/3)$ is bounded by ten terms
and a geometric remainder. Decimal outputs are for convenience.
All comparisons are by integers and fractions.
