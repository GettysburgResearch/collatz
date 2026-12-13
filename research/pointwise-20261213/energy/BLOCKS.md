# The two scales 9/2 and 81/16

**PROPOSED finite counting lemma with integer certificate.** Write
$\gamma=\log_2 3$. Consider a positive odd cycle
$$
 2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad \min_i x_i=s\ge 2^{2048}.
$$
The period $p$ counts distinct odd states. Index dates cyclically.
Use $R_1=9/2$ and $R_2=81/16$. At level $j$ mark every $x_i>R_js$,
with no upper bound. The estimates below concern actual integers.

[PR 228, BEYOND_FOUR](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/BEYOND_FOUR.md)
records a set of dates where the third dyadic grade is used. Here
all three grades stay in one calculation. The two thresholds force
restrictions in the **preceding** two or four windings. A short
group includes that history and the native transition rule. Its
signed sums can coincide modulo powers of three. We count the
carries between successive groups explicitly.

## 1. Where a third grade is possible

Choose $c_i=2^{g_i}$ with integer $g_i$ and
$Y_i=c_i x_i\in[4s,8s)$. Write
$$
 \theta_i=\log_2(Y_i/(4s)),\quad b_i=a_i+g_i-g_{i+1},
 \quad \epsilon_i=\log_2(1+1/(3x_i)).
$$
Then
$$
 2^{b_i}Y_{i+1}=3Y_i+c_i,\quad 2^{b_i}c_{i+1}\ge2c_i,\quad
 \theta_{i+1}=\theta_i+\gamma+\epsilon_i-b_i,\quad
 0<\epsilon_i<1/(2s).
$$
Consequently $b_i\in\{1,2\}$. An unmarked date has $c_i\in\{1,2,4\}$.
Whenever its tag is one,
$$
 \theta_i\le\log_2(R_j/4)=j(2\gamma-3).
$$
This forces $b_i=1$. It also precludes the preceding $2j$ windings
from being $(12)^j$. Such a past has winding sum $3j$ and gives
$\theta_i>j(2\gamma-3)$ by strict positivity of the corrections,
even if the phase at its start were zero.

On windows of at most $10^8+14$ windings, summing the phase equation
gives exactly a rotation calendar
$$
 b_i=\lfloor u+(i+1)\gamma\rfloor-\lfloor u+i\gamma\rfloor .
$$
The thresholds $\{-i\gamma\}$ including $i=0$ are separated by
more than $10^{-20}$ by [the arithmetic replay](arithmetic.py).
The total forward correction is smaller. Thus at most one
threshold can be reached from the initial phase. One common
displacement toward that threshold reproduces all actual floor
choices. If the sole threshold is at the unit cut, no positive-date
floor changes, and the initial phase itself works. A window of
$m$ windings has at most $m+1$ calendars.

Write $T$ for a two not paired with a preceding one, and $B$ for
the pair $12$. There are no successive ones. From one $T$ up to
but excluding the next $T$ one reads
$$
                         TBB\quad\text{or}\quad TBBB.
$$
Indeed the phase after a $T$ is in $[0,d)$ with $d=2\gamma-3$,
and each $B$ increases it by $d$ until reaching $2-\gamma$.
Here $2d<2-\gamma<3d$. These observations use the rotation
calendar, which extends in both directions. Seven windings of
padding at each end suffice to decide the surrounding groups.
In a group allow the extra choice $c=1$ just at the **first**
$j$ occurrences of a one in the calendar. Elsewhere allow
$\{2,4\}$. Within a group impose $2^b c'\ge 2c$ on adjacent tags.
No test across groups is needed.

Replace every marked tag by 2. A marked tag was at most one,
so an incoming edge from an unmarked site remains valid. On an
edge leaving a replacement, a two permits every following tag.
A one requires the following tag to be at least two, which holds
since that next winding is two. Thus every actual window gives an
allowed word, including across consecutive marks. Once the marked
positions and their grades are fixed, the replacement changes the
affine numerator by a fixed additive quantity.

## 2. Signed sums on one segment

On a segment $W$ of $14\le l\le10^8$ departures put $m_W=3^l$ and
$h_W=2^{\sum b_i}$. For each allowed tag word set
$$
 C_W=\sum_{i=0}^{l-1}3^{l-1-i}2^{\sum_{t<i}b_t}c_i ,
$$
indexing locally. For a signed quadruple use
$D_W=C_{W,1}+C_{W,2}-C_{W,3}-C_{W,4}$.
A partial group uses only the restrictions on its included dates.
Concatenation obeys $D_{UV}=m_VD_U+h_UD_V$.
For either $j$ and **every integer** $D$ we obtain
$$
  \#\{\text{ordered quadruples}:D_W=D\}
   \le 2^{r_j l+f_j},\quad
   (r_1,f_1)=(2.226,6),\qquad (r_2,f_2)=(2.366,7.5).             \tag{1}
$$
We allow independent choices at the group cuts. The autocorrelation
inequality for the histogram of $C_1+C_2$ makes zero the largest entry.

Write $P_V(d)$ for the signed histogram of one full or partial
group. Put $H_U(t)=\#\{D_U=h_U t\}$. Then $H_U(t)\le H_U(0)$, and
$$
 H_{UV}(u)=\sum_t P_V(h_Vu-m_Vt)H_U(t).
$$
Indeed $m_V$ is odd, so divisibility by $h_U$ forces $h_U\mid D_U$.
Use the positive symmetric vector $w_j(t)$ given by dividing
the weight function in [transfer.py](transfer.py) by a million,
equal to one at zero and outside $|t|\le23$. For either full group
with $k$ pairs $B$ the script verifies
$$
 \sum_t P_V(h_Vu-m_Vt)w_j(t)
   \le 6\cdot15^k\,2^{a_j^*}w_j(u),\qquad
 (a_1^*,a_2^*)=(.970,1.790),\qquad |u|\le23.
$$
An upper bound by a multiple of this vector propagates, using
the bound at zero for all untracked outputs. For an initial proper
suffix of length $b$ the script bounds $H$ directly by
$2^{r_j b+1}w_j$, including the empty suffix. For a final proper
prefix of length $b$ it checks the map on $w_j$ at zero is at most
$2^{r_j b+1.5}$. All power comparisons clear denominators.

In $l'$ dates of complete groups let $g$ be their number. Then
$g=2\sum b_i-3l'\le.169926l'+2$, and there are $(l'-g)/2$ pairs.
The full-group cost in binary logarithms is at most
$$
 \tfrac12 l'\log_2 15+g\big(\tfrac12\log_2(36/15)+a_j^*\big)
 \le r_j l'+2(.632+a_j^*).
$$
Including the two partial groups gives (1).

## 3. Recording unrestricted visits above the threshold

Fix $t\ge8$, $\tau=2^{-t}$ and an $n$-date departure window,
$n\ge1600$. If at most $\tau p/4$ dates in the cycle are marked,
more than half the launches start and end unmarked and have at most
$\tau n$ marked departures in the window. This follows by
counting each mark $n$ times and discarding marked endpoints.

Mark sets cost at most $2^{n(t+2)\tau}$ choices by the binomial
bound with parameter $\tau$, using
$-(1-\tau)\log_2(1-\tau)<2\tau$. For a run of $k$ marks the
nonnegative depths $d_i=-g_i$ have $d_1\le1$ and
$d_{i+1}\le d_i+1$ by the incoming winding. With $d_0=0$, the
nonnegative values $1+d_{i-1}-d_i$ sum to at most $k$. There
are at most $\binom{2k}{k}\le4^k$ lists. This is the grade
argument of [PR 228, PHYSICAL_OUTLIER_OCCUPATION](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/PHYSICAL_OUTLIER_OCCUPATION.md).
Hence all lists of marks and grades together cost at most
$2^{n(t+4)\tau}$. No control on a peak or a downward step is assumed.
