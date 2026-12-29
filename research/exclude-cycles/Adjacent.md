# Every gap restricted to a prescribed adjacent pair

**Explore · PROPOSED, source-qualified.** Use ordinary odd steps
$2^{g_i}x_{i+1}=3x_i+1$, $g_i\ge1$, with positive odd $x_i$.
All logs are binary and $\gamma=\log 3$.
The arithmetic count uses the finite-place Subspace Theorem
through [Cubes](../escape-dec29/Cubes.md),
[Boxes](../escape-dec29/Boxes.md) and
[Runs](../escape-dec29/Runs.md). The application to cycles
uses in addition the external irrationality input of
[Cubes §5](../escape-dec29/Cubes.md).

## 1. Statements

There is a fixed positive integer $L$ with this property.
Given $M\to\infty$, write $N=\lceil\log_3 M\rceil$ and $H=LN$.
For **any** list of positive integers $b_i$ at $0\le i<H$,
at most $M^{.4989}$ distinct odd starts can satisfy
$$
 \begin{aligned}
         g_i&\in\{b_i,b_i+1\}                    &&(0\le i<H),\\
         M\le x_i&\le M^{1+o(1)}                 &&(0\le i\le H).
 \end{aligned}                                                       \tag{1}
$$
The bound holds eventually for every sequence of upper bounds
with the indicated exponent. One may allow $o(H)$ exceptional
gap positions that vary with the start. No joint orbit or
common endpoint is required.

Consequently consider any sequence of primitive cycles with
odd periods $k\to\infty$, odd minima $M$ and odd maxima
$M^{1+o(1)}$. Take the start uniformly on the odd clock.
Each of the following stationary processes has entropy rate
at least $.001\,\gamma/L$ in every subsequential limit:
$$
       \left\lfloor\frac{g_i-1}{2}\right\rfloor,\qquad
       \left\lfloor\frac{g_i}{2}\right\rfloor,\qquad
       \lfloor\log v_{i+1}\rfloor-\lfloor\log v_i\rfloor .          \tag{2}
$$
Here $v$ is the periodic list of smaller odd integers provided
by [Semigroup §1](Semigroup.md). In particular the fraction
of dates with $g_i\ge3$ has positive lower limit, as does the
fraction with $v_i>1$. These conclusions leave open positive
entropy with many such dates and cycles of larger height ratio.

## 2. Arithmetic count with common block totals

We recall the arithmetic ingredient in the form used here.
For a finite set $A$ in an additive group, $B_{r,s}(A)$
counts the choices of $s$ origins $y_i$ and $r$ directions
$h_j$ such that all
$y_i+\omega\cdot h$ belong to $A$ for $\omega\in\{0,1\}^r$.
Put $C_j=B_{j,1}$, the ordinary additive cube count.
Write $P(A)$ for the dot product of the binary logs of
$$
 \big(|A|,\ B_{1,3}(A),\ C_3(A),\ C_4(A),\
                           C_5(A),\ C_6(A),\ C_7(A)\big)           \tag{3}
$$
with
$$
               (2218,341,255,126,60,24,48)/6144 .
$$
This is precisely the recursion of Boxes (1) with the six
successive choices $2,2,2,2,2,3$ as in
[Width](../escape-dec29/Width.md). Here
$B_{r,2}=C_{r+1}$ by differencing the two origins.

For paths in (1), every interval $[s,t)$ has
$$
      G_{s:t}:=\sum_{s\le l<t}g_l=\gamma(t-s)+O(E_N),
                        \qquad E_N=o(N),
$$
by telescoping logs, uniformly for the fixed $L$. In particular
the total exponent is $O(H)$. If exceptional gap positions
are permitted, freeze both positions and values. This uses
$2^{o(N)}$ possibilities by the binomial bound for positions
and the weak-composition bound with $o(N)$ parts of total
$O(H)$ for values. We may now choose pairs covering these
fixed values as well.

Take blocks of $K=\lceil\sqrt{N(E_N+\log N)}\rceil$ departures
on the odd clock and one possible final shorter block.
Increase $E_N$ to be nonnegative. On each block freeze the total
$G_{s:t}$, with $2^{o(N)}$ possibilities overall. Its possible
integer offsets form a set $A_{s:t}$:
$$
 D_{s:t}=\sum_{s\le j<t}3^{t-1-j}2^{G_{s:j}},
 \qquad
             2^{G_{s:t}}x_t=3^{t-s}x_s+D_{s:t}.                 \tag{4}
$$
Keep one representative per terminal state of the entire
interval, costing only $2^{o(N)}$ by the common total and
$D_{0:H}\le3^H2^{O(E_N+\log N)}$. The retained $m$ states
are distinct at each date by determinism.

The raw odd-clock count of [Runs §1](../escape-dec29/Runs.md)
then gives, for any $\eta>0$ and all sufficiently large fixed $L$,
$$
               \frac{\log m}{N}
                     \le \frac1{LN}\sum_{[s,t)}P(A_{s:t})
                              +\eta+o(1).                         \tag{5}
$$
To specify the cited version, the arithmetic step there uses
distinct integer states at the cut dates, diameter
$\le 3^N2^{o(N)}$, common totals at block boundaries and
the offset estimate in (4) on every interval, with
$K=o(N)$, $E_N+\log N=o(K)$. The same holds here.
These are the hypotheses of the block adaptation of Cubes (5)
in Runs, independently of its choice of local alphabet.
The differences at boundaries require
$O(E_N+\log N)$ bits per boundary, and recovery on a short
window there uses the stated Subspace Theorem. There are
at most $2^{t-s}$ available offset values on a block
under the pair restriction. No single exponent per
individual date has been frozen.

## 3. Six-digit boxes in the inverse trits

For a block of length $l=t-s$, multiply (4)'s offset by the
common ternary unit $2^{-G_{s:t}}$ modulo $3^l$. It becomes
$$
                 \sum_{j=1}^l3^{j-1}2^{-g_t^*(1)-\cdots-g_t^*(j)},
             \qquad g_t^*(j)=g_{t-j}.                             \tag{6}
$$
The last gap is read off from its parity modulo three through
$2^{-g_{t-1}}$. There are two possible gaps of opposite parity.
Successively subtracting known terms and dividing by three
recovers the entire list. In particular the transformation
is injective on the block offsets.

Read (6) in groups of six from low trits upward. At each
new group, after fixing earlier trits, the available six
digits at a vertex of a box lie in an affine copy of
$$
 A(q)=\left\{\sum_{j=1}^6 3^{j-1}
                 \prod_{h=1}^j2^{-q_h-d_h} \bmod 729:
                                 d_h\in\{1,2\}\right\},             \tag{7}
$$
where $q_h=b_{t'-h}-1\ge0$ uses the right cut $t'$
of this group. The affine multiplier is a unit. Indeed known
earlier digits determine the earlier gaps and their exact
summands, so both the carry and the initial power of two
are fixed. The frozen block total can only restrict the
options further.

For an additive box, fixing lower trits in the origins and
directions also fixes them at every vertex. On the next six
trits the vertices are given by the usual affine box forms
in the next origin and direction digits, plus known constants.
The box inequality of Boxes §3 bounds the number of lifts
by the corresponding count on $A(q)$. Explicitly one can
write each vertex as $y_i+\sum_j z_{j,\omega_j}$ with independent
uniform variables before applying the tests. Hölder in the
other variables successively replaces each axis by copies
of one of its slices, taking a geometric mean. Every resulting
box uses one common affine copy of the set, with the same
count by an invertible change of variables. The argument
also applies when there is only one origin. Multiplying the
group bounds and paying $O(1)$ bits per block for any final
partial group gives the required bounds on (3). Integer
boxes inject into the ternary test since the array determines
the origins and directions, and each individual block
offset is recovered. Using the larger full alphabet at
each group is valid regardless of realizability between groups.

### Why only 11,664 cases occur

Label vertices by their six choices $d_1,\ldots,d_6$. A box
is characterized by square-face equations, with faces
between the two levels of distinct binary directions and
between any two origins and a binary direction.
For each face the alternating sum of the first summands
$2^{-q_1-d_1}$ vanishes *as a rational number*: it vanishes
modulo three and is a common unit times the difference
of two sums of two values from $\{1,1/2\}$. Those three
possible sums are distinct modulo three. Thus after fixing
the first choices meeting this test, the entire first
summand drops out of the face equations. The remaining
summands have a common unit factor $2^{-q_1-q_2}$ that can
also be removed. The second summand retains its dependence
on $d_1,d_2$.

For $j=3,\ldots,6$ the shift $q_j$ matters only through
$2^{-q_j}$ modulo $3^{7-j}$, by its first appearance in
(7). Euler's theorem permits the respective periods
$54,18,6,2$. Hence $q_1=q_2=0$ and these four ranges suffice
for every face test, and therefore every count in (3).
For the size itself there are always $64$ distinct labels.

### Finite bounds

The exhaustive calculation in [gap_boxes.cpp](gap_boxes.cpp)
gives the componentwise upper bounds
$$
             (64,668452,126496,299680,589824,1032976,1668640).
$$
For clarity, for each nonempty subset $U$ use the slices
$U[d]=\{u\in U:u-d\in U\}$. The recursion is
$$
 B_{1,3}(U)=\sum_d |U[d]|^3,\qquad
 C_j(U)=|U|^2+\sum_{d\ne0}\sum_{h=1}^{j-1} C_h(U[d]).
$$
The second identity follows from
$C_{h+1}(U)=\sum_d C_h(U[d])$ by expanding the zero direction
and using $C_1(U)=|U|^2$. A nonempty slice for $d\ne0$
is proper: otherwise $U$ would contain a full orbit of the
order-three subgroup, giving three lifts above some prefix
of five trits. There are at most two by (6).
The code uses 64-bit masks and unsigned counts.
The counts through $C_7$ are at most $64^8$ since the base
and its one-direction neighbors determine a cube.

For that row of upper bounds the cost $P$ satisfies
$P/(6\gamma)<.4988$ by the integer check in
[check_gaps.py](check_gaps.py). Use this estimate in (5),
take $\eta$ sufficiently small and restore the
$2^{o(N)}$ choices to obtain (1). To replay both checks
with assertions enabled use the following commands in this
directory. The C++ output also includes the unused $C_2$
bound $37680$ between the second and third entries.
The Python script samples individual cases independently
and checks the cost inequality from the listed maxima.

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic gap_boxes.cpp -o /tmp/collatz_gap_boxes
/tmp/collatz_gap_boxes
python3 -B check_gaps.py
```

## 4. Entropy and the smaller signed list

Now take the cycles of §1. Distinctness gives $M\to\infty$.
With $\mu(\gamma)=2$ as in Cubes §5, telescoping
$g_i-\gamma$ over a period gives $M\le k^{2+o(1)}$.
Thus for a uniform cyclic start, any event (1) using one
fixed list of pairs has probability at most
$M^{-.0011+o(1)}$. The same applies with $o(H)$ exceptions.

Each prescribed word of length $H$ of any process in (2)
specifies pairs covering the gaps. For the first two this
follows by definition, enlarging a singleton at gap one
if necessary. For the third put $\ell_i=\lfloor\log v_i\rfloor$.
Equation (1) of Semigroup implies
$$
 \ell_{i+1}-\ell_i
    =\left\lfloor\log\big((3v_i+h_i)/2^{\ell_i}\big)\right\rfloor
                       -g_i,\qquad h_i\in\{-1,1,3\}.
$$
The floor is either one or two. Indeed for $v_i=1$ the
three numerators are $2,4,6$, and for $v_i\ge3$
the ratio lies in $[2,8)$. This calculation works even
if the $v_i$ stay bounded.

The maximum atom bound on each word gives entropy at least
$.001\log M$ for large $M$. By stationarity and subadditivity,
for every fixed $h$ the block entropy per letter at length
$h$ is bounded below by $.001\log M/(h\lceil H/h\rceil)$.
These bounds pass to distributional limits of fixed blocks:
the one-letter absolute first moments are bounded by
$2+\mathbb E g_i=O(1)$, giving a uniform vanishing entropy
tail. For instance on a fixed block $Z\in\mathbb Z^h$
with $\mathbb E\|Z\|_1\le C_h$, the probability $p$
of $\|Z\|_1>R$ is $O_h(1/R)$. The conditional entropy there
is at most $O_h(1+\log(1+C_h/p))$, by the sign bits and the
geometric maximum entropy bound for each absolute value.
The contribution of the discarded tail tends uniformly to
zero. Taking the infimum over fixed $h$ proves the stated
rate $.001\,\gamma/L$.

If the density of $g_i\ge3$ tended to zero, the first
process would have a constant limit along that sequence.
Likewise vanishing density of $v_i>1$ would make the last
process converge to the constant zero process. These
contradictions prove the positive lower limits.
