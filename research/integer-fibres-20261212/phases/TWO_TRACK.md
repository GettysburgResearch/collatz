# Two paths under a variable alignment

**Proposed written theorem.** Use the shortcut map $T(2x)=x$,
$T(2x+1)=3x+2$. Write $X_i=T^i X_0$, $Y_j=T^j Y_0$ for two
positive integral paths and take base-two logs. Their tapes are
the successive parities. Put $U(x)=2x+1$ and
$H=\log U(X_0)+\log U(Y_0)$.

An alignment of n columns consumes one departure on one or both
paths per column. Charge one error whenever a column has a gap
or has two different parities. Write $(u_j,v_j)$ for the two
numbers of departures consumed after j columns, starting at $(0,0)$.
Require

* the pre-states consumed on each path separately are distinct,
* $X_{u_j}\ne Y_{v_j}$ for $1\le j\le n$.

For integer $k\ge1$, consider all alignments with fewer than k
errors and $H\le n/16$. **The number of dyadic scales**
$[2^j,2^{j+1})$ **containing any such n is at most** $2^{O(k)}$.
This counts scales over all inputs and all alignments at once,
without bounding the largest exceptional n.

Thus for any fixed $\theta<1$ and $H\le N^\theta$, every
admissible alignment of N columns costs at least
$c_\theta\log N\log\log N$ errors for N sufficiently large.
For two disjoint paths of N departures each with distinct pre-states
and no common state even at their endpoints, this applies to full
Levenshtein distance. For rotations the alignment restriction matters.
In particular one cannot infer a growing Levenshtein distance from
the shift by one of a cyclic word.

**Corollary.** On every primitive positive integral cycle of
shortcut length N, *every* nonzero shift costs at least
$c\log N\log\log N$ parity disagreements (Hamming distance),
for N sufficiently large. No order, coprimality, spread, or
maximum valuation restriction is required.

The proof changes clocks in
[PR 233, LIFT](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/returns/LIFT.md).
On this clock the difference between the two remaining counts of
ones is small. We can maintain a nonzero direction at each cut
without making exponentially many copies of the coordinates. A
single rounded record determines the whole exceptional subspace
descent. This also allows insertions and deletions. LIFT treats
the distinct question of **odd-clock** division counts.

## 1. The column vector

Cut immediately **before** each erroneous column, with the two ends
included, removing duplicate cuts. The resulting $s\le k$ blocks
each consist of exact agreement except possibly at the first
column. Denote the elapsed times on track $a\in\{X,Y\}$ after block
i by $t_i^a$, starting at zero, and the length and number of ones
consumed there by $l_i^a=t_i^a-t_{i-1}^a$ and $q_i^a$. Use
$R_i^a=\sum_{j>i}q_j^a$, $Q^a=R_0^a$ and
$U_i^a=U(a_{t_i^a})$. Differences between tracks in t, R, Q have
absolute value at most k. Write $\gamma=\log 3$ and $\beta=\gamma-1$.

A departure of parity e satisfies $2U'=3^e U+1$. Therefore
$$
  2^{l_i^a}U_i^a=3^{q_i^a}U_{i-1}^a+C_i^a,\qquad
  0\le C_i^a\le n\,2^{l_i^a-q_i^a}3^{q_i^a}.                    \tag{1}
$$
In fact the term for position j, counted from zero inside the
track block, is $2^j$ times three to the number of ones strictly
after j. Use $j\le(l_i^a-q_i^a)+\#\{\text{ones before j}\}$
for the bound. The empty block has zero carry. Let $m_i$ count
the ones in the matching suffix obtained by excluding the first
column. Subtract the unrolled equations **just on this suffix**.
Coprimality removes its power of two, giving
$$
           3^{m_i}\mid U_i^X-U_i^Y,\qquad m_i\ge q_i^X-1.           \tag{2}
$$
The difference is nonzero. This suffix argument works even for a
gap or for a block of one column.

For each track the total logarithmic correction is at most
$\sum_{j=1}^n\log(1+1/j)=\log(n+1)$ by distinctness. Hence
$$
  \log U_s^a\le \log U_0^a+\gamma Q^a-t_s^a+\log(n+1),\quad
  \gamma Q^X\ge n-k-H-\log(n+1).                                  \tag{3}
$$

Use $2s$ integer coordinates
$W_i^a=2^{t_i^a}3^{R_i^a}U_i^a$ for $1\le i\le s$.
They have two useful families of forms. First, for $2\le i\le s$,
$$
      W_i^a-W_{i-1}^a=2^{t_{i-1}^a}3^{R_i^a} C_i^a.                 \tag{4}
$$
Second, for $1\le i\le s$, put $T_i=\max_a t_i^a$ and
$B_i=\max_a R_i^a$. Then
$$
 f_i(W)=2^{T_i-t_i^X}3^{B_i-R_i^X}W_i^X-
        2^{T_i-t_i^Y}3^{B_i-R_i^Y}W_i^Y
       =2^{T_i}3^{B_i}(U_i^X-U_i^Y).                              \tag{5}
$$
The coefficients have at most $3k+1$ bits. By (2) this is a
nonzero multiple of $3^{\max(0,R_{i-1}^X-1)}$.

## 2. The gain survives restriction

Let $D=2k$. A restriction has an integral $2s\times d$ matrix P
of rank d and an integer $h\ge1$ such that $Pz=hW$ for a
nonzero integral d-vector z. Start at $(I,1,W)$. Write all
the following rows in z-coordinates by composing with P.
Let $V_i$ be the span of the coordinate rows of blocks i through
s, $r_i=\dim V_{i-1}-\dim V_i$ for $2\le i\le s$, and
$\lambda_i=\gamma R_{i-1}^X$. Then $\dim V_1=d$.

At infinity and two choose the same basis. Choose independent
terminal rows spanning $V_s$, then work backwards extending from
$V_i$ to $V_{i-1}$ by $r_i$ of the differences (4). This suffices
since the later rows are already spanned. The following are upper
bounds on the two log absolute values of each evaluated row, with
$H_a=\log U_0^a$ and $b=\log(n+1)+\log h$.
| Row | Infinity | Two |
|---|---|---|
| Terminal a | $\gamma Q^a+H_a+b$ | $-t_s^a$ |
| Difference $(i,a)$ | $t_{i-1}^a+\gamma R_{i-1}^a+l_i^a-q_i^a+b$ | $-t_{i-1}^a$ |

These follow from (1), (3) and (4), including for a zero value.
The combined upper bounds for a terminal row can be taken
nonnegative, since (3) bounds its state log. The excesses
$l_i^a-q_i^a$ are also nonnegative. Charge all of these once
per track and the main cost only on the chosen rows. Thus the
sum is at most
$$
  \sum_{i=2}^s r_i\lambda_i+H+\beta(Q^X+Q^Y)+O(D(k+b)).             \tag{6}
$$

At three offer rows in stages $i=1,\ldots,s$. At stage i offer
all coordinates strictly before i and the single row $f_i$.
Keep rows greedily when they increase rank. The old coordinates
span the quotient $V_1/V_i$. By (5) the offered new row is a
nonzero member of $V_i$, even on this restriction, because its
evaluation on z is nonzero. Therefore at least
$1+\sum_{j=2}^i r_j$ rows have been retained by stage i.
For each row retained at stage i use the upper bound
$-\lambda_i+\gamma k$ on its log absolute value at three, by
(5) and the powers of three on earlier coordinates. Complete
by any independent coordinate rows, with upper bound zero.
Since the $\lambda_i$ decrease weakly to $\lambda_{s+1}=0$,
summing the cumulative counts against $\lambda_i-\lambda_{i+1}$
gives an upper bound on the sum at three of
$$
             -\gamma Q^X-\sum_{i=2}^s r_i\lambda_i+O(Dk).
$$
The total over all three bases is thus at most
$$
       H-(2-\gamma)Q^X+O(D(k+b))\le -n/6                           \tag{7}
$$
for $D(k+b)=o(n)$ using (3) and $\gamma<8/5$. Indeed
$1/16-(2-8/5)(15/16)/(8/5)=-11/64<-1/6$.

## 3. One record for all the bases

We use Evertse and Ferretti,
[*A further improvement of the quantitative Subspace Theorem*](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf),
Annals of Mathematics 177 (2013), called EF below. We use
Theorem 2.3 over the rationals, with its prescribed subspace T
of (2.21), and the height bound of Proposition 17.5.

Discard first the dyadic scales meeting $n<2^{C D^4}$, for a
sufficiently large absolute constant C. There are $O(D^4)$ of
these. During descent the bit lengths of P and h will be bounded
by $2^{O(D^2)}$ as shown below. Thus the error requirement in (7)
holds uniformly and $b\le n/(10^5 D)$ by the choice of C.

Record s and the two first-column symbols of each block, from
$\{0,1,\text{gap}\}$. This gives **exactly** the small exponent
differences in (5), as the rest of each block matches. Also record
the following numbers rounded down to multiples of
$\eta=1/(10^5D)$.
$$
         t_i^a/n,\qquad R_i^a/n,\qquad H_a/n
         \qquad (0\le i\le s,\quad a=X,Y).
$$
Each list for t or R is monotone in an alphabet of size
$1+10^5D$, so there are at most $\binom{1+10^5D+s}{s+1}$
possibilities per list. There are only $2^{O(k)}$ records.

Fix such a record and a chart $(P,h)$. All the rows and all the
basis choices are now determined, using fixed ordering for ties.
Compute upper bounds $w_{iv}$ on the log absolute values divided
by n at the three places, indexing the chosen local bases by i.
Use exactly the expressions in section 2 with each normalized
number replaced by its rounded value, $b/n$ and $\gamma k/n$
replaced by zero, and add $10\eta$ to each bound. The total
absolute rounding loss per expression before adding is at most
$8\eta$, since $l,q$ are differences and $k\gamma/n<\eta$.
Hence these are valid bounds, $|w_{iv}|\le 8$, and by (7)
$S=\sum_{iv} w_{iv}\le-1/8$. No basis weights need to be
guessed again after restriction.

For $d=1$ this is already impossible. Each form used is a
nonzero integer coefficient of bit length $2^{O(D^2)}$ times
the same nonzero integer z. The product of the three absolute
values of z is at least one and only the finite places can cost
bits from coefficients. This contradicts the upper log sum $nS$.

For $d\ge2$ take the coordinate basis at every other place with
zero weights. Put $R=4D$, $\delta=1/(4096D)$ and set
$$
  \bar w_v=d^{-1}\sum_i w_{iv},\qquad
  c_{iv}=(w_{iv}-\bar w_v)/128,\qquad \mathcal Q=2^{128n}.
$$
The coefficients $c_{iv}$ sum to zero locally, the sum of their
local maxima is at most $48/128$, and there are at most $4d$
forms. This meets EF (2.4)–(2.10). At place v the twisted maximum
has log at most $n\bar w_v$ by construction, including at the
other places since z is integral. Thus
$$
  H_{\mathcal L,c,\mathcal Q}(z)\le 2^{nS/d}\le
  2^{-n/(8D)}\le\Delta_{\mathcal L}^{1/d}\mathcal Q^{-\delta}.
$$
For the last inequality use that every nonzero determinant of d
forms has $2^{O(D^2)}$ bits. The local basis determinants are
nonzero integers and only two and three can reduce
$\Delta_{\mathcal L}$. Also $\log\mathcal H_{\mathcal L}\le
2^{O(D^2)}$ by integrality and the same determinant bound.
In particular $\mathcal Q$ exceeds EF's initial cutoff
$\max(\mathcal H_{\mathcal L}^{1/R},d^{1/\delta})$.

If z is outside T, EF Theorem 2.3 puts $\mathcal Q$ in one of
$O(4^d d^{10}\delta^{-2}\ln(3\delta^{-1}R))$ intervals
$[Q_*,Q_*^{\,\omega})$ with $\omega=\delta^{-1}\ln(3R)$.
Each meets only $O(1+\log\omega)$ dyadic scales of n.

If z is inside T, EF gives a rational subspace of dimension
$1\le d'<d$. Fix the first nonvanishing minor in its Plücker
description. Projection to those coordinates gives an integral
subtuple $z'$ of z and $Bz'=a z$, where B is a rank $d'$
integral matrix and a is positive, with entries and a bounded by
the Euclidean height of T. This follows by taking ratios of
primitive Plücker coordinates and clearing the chosen denominator.
Then the next restriction is $(PB,ha,z')$. If the prior bit
bound was M, the Euclidean heights of all forms are at most
$2^{O(M+D)}$ by (5). By EF Proposition 17.5 the new bit bound
is at most $O(4^D(M+D))$, including matrix multiplication.
Starting at M equal to two for at most D steps proves the claimed
$2^{O(D^2)}$ bound. This argument is inductive, since the size
cutoff was imposed for all these bounds at the outset.

The next chart depends only on the fixed record and its preceding
chart. At each level count the intervals for points outside T,
then follow the **one** T for all others. Thus per record there
are at most D collections of $2^{O(D)}$ dyadic scales. This
proves the scale assertion.

## 4. From exceptional scales to every length

Use disjoint column windows $[U,64U)$ for powers U of 64 with
$U\ge\max(H,1)$ and $64U\le N$. Their number J is
$\gg_\theta\log N$ under $H\le N^\theta$. Each path gains at
most one bit of log U-state per departure. Thus combined starting
height is at most $H+2U\le 3U<63U/16$. Each window inherits the
two distinctness requirements and has its own dyadic scale.
For $k=\lfloor c_0\log J\rfloor$ with sufficiently small
absolute $c_0>0$, fewer than half of these scales are exceptional.
The resulting cost is at least $kJ/2$. This also works for two
equal-length tapes with any permitted gaps, since the number of
columns then lies between the tape length and twice that length.

For the corollary take a primitive cycle, start X at its minimum
m, and Y at any nonzero shift with K disagreements in one lap.
Write Q for the common number of ones. By (1) on a full lap
$(2^N-3^Q)U_0^a$ is a sum of positive carry terms. Their ratios
are at most $3^{K/2}$ since there are $K/2$ changes in each
direction. Thus $H\le 2\log(2m+1)+\gamma K/2$.
The classical finite irrationality measure for $\log_3 2$ gives
$\log m=O(\log N)$ by the lap product, as detailed in
[ALL_SHIFT_HEIGHTS](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/cycles/ALL_SHIFT_HEIGHTS.md)
using [Lagarias, Lemma 2.2](https://arxiv.org/abs/math/0512006).
If $K\ge\sqrt N$ we are done. Otherwise $H\le N^{2/3}$ eventually
and we may apply the window argument to the gapless alignment.
All its aligned states differ by primitivity.

These conclusions do not rule out a cycle with a tape having
large distance from all its shifts, or a simple divergent path
with well separated later segments.

## Scope of the machine check

[TwoTrack.lean](TwoTrack.lean) in Lean 4.36.0 with Mathlib proves
the branch identity, (1), the common-suffix divisibility, (4) and
the nonvanishing and divisibility assertion for (5). It checks
the discrete partial summation inequality on the integral counts
and remaining numbers of ones (divide the weights by $\gamma$).
The logarithmic estimates, ranks, scale count and imported analytic
theorems are written arguments. Run
`lean -DwarningAsError=true TwoTrack.lean` with Mathlib in the search path.
