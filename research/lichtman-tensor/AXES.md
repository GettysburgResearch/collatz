# Five successive differences and the period exponent 0.3797

**PROPOSED written theorem with integer certificate.** For distinct
primitive cycles of the positive odd Collatz recurrence
$2^{a_i}x_{i+1}=3x_i+1$ with minimum s and least odd period p,
$$
  \#\{i:x_i\ge4s\}=o(p)
       \quad\Longrightarrow\quad
           \limsup_{s\to\infty}\frac{\log p}{\log s}<0.3797 .       \tag{1}
$$
There is no restriction on the heights of the exceptional states.
The argument gives the same bound for the number of distinct states
in a segment staying in $[s,4s)$ as $s\to\infty$.
We use the [recursive projection](README.md#2-a-recursive-inequality)
and its classical Subspace Theorem input. This refines the 0.38344
in [PR 237, PROJECTED](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/PROJECTED.md).
The gap to the exponent $1/3$ discussed there remains. Neither a
general exclusion of positive cycles nor a result on escape follows.

## 1. The common calendar

Write $\gamma=\log_2 3$, $N=\lfloor\log_3 s\rfloor$ and use binary
logs below. Take arbitrarily large fixed integer L. We recall the
reduction of
[PR 233, AXES §4](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md).
We obtain $M\ge p2^{-o(N)}$ paths of integers $|X_i|\le8s$ on LN
departures, distinct across paths at every date. There are bits
$w_i(X)$ for which all pairs satisfy
$$
  2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)+w_i(X)-w_i(Y) .              \tag{2}
$$
The windings b have bounded discrepancy from $\gamma$ on all
intervals and are mechanical calendars on boundedly many pieces.
Apart from $o(N)$ frozen dates the letters are the R and T of the
[Fourier calculation](README.md). Their data are

| Type | Windings | Allowed words | Alphabet size $a_c$ | Power of two | Power of three | Nonzero signed digits $D_c$ |
|---|---|---|---:|---:|---:|---|
| R | 12 | 00, 01, 11 | 3 | 8 | 9 | $\pm2,\pm3,\pm5$ |
| T | 2 | 0, 1 | 2 | 4 | 3 | $\pm1$ |

Indeed lift $x_i$ by the integral grade $g_i$ to
$Z_i=2^{g_i}x_i\in[4s,8s)$. Then
$2^{b_i} Z_{i+1}=3Z_i+2^{g_i}$, $a_i=b_i+g_{i+1}-g_i$.
Logarithmic phases advance by $\gamma+O(1/s)$ with nonnegative
error. Over a piece of at most $N/2$ dates the cumulative error
is smaller than the separation of distinct phase cuts
$\{-h\gamma\}$, by the difference of unequal integer powers of two
and three. Therefore the floors agree with a mechanical word by
slightly increasing the initial phase if a cut is crossed. There
are only polynomially many winding choices over LN dates.

Mark $x_i\ge4s$. Averaging over cyclic starts retains a positive
fraction with low first and last states and $o(N)$ marks. Mark
locations have $2^{o(N)}$ possibilities. Each run of h marks starts
at grade zero. Its grades are nonpositive with
$1+g_{i+1}-g_i\ge0$ and these increments inside the run sum to at
most $h-1$. This gives at most $4^h$ grade strings. Keep one largest
class with all these data fixed. On low states use $2^{g_i}=2+2w_i$.
On marks put $w_i=0$. Subtract one reference trajectory and divide
the lifted differences by two to give X. The marked contributions
cancel. The dyadic states are integral at the endpoint and then
backwards by (2), since three times a dyadic rational is integral
only when it is integral. Unique odd parts give distinctness.
On a winding one, $a_i\ge1$ rules out $10$ on two low sites.
Freeze all letters touching a mark or an incomplete end by a further
choice costing $o(N)$ bits. For a segment instead of a cycle, the
same reduction discards $O(LN)$ end positions, negligible along any
putative violation of (1), and has no marks.

## 2. Vector projections

Take $\lambda_0=621/1000$ and $k=\lfloor\lambda_0 N\rfloor$.
At a fixed anchor t, an ordered pair agreeing on the k tags starting
at t has difference
$$
 H=X_t-Y_t=Q_t h,\quad Q_t=2^{\sum_{i=t}^{t+k-1} b_i},\qquad
                  |h|\ll s^{1-\lambda_0}.                         \tag{3}
$$
This follows by coprimality in (2). On its entire past H determines
the signed tag differences by reducing (2) modulo three. In
particular a nonzero signed digit on R or T determines **both**
letters of the pair.

On a common past interval I of $L' N$ dates consider any set of
distinct tuples $A_j=(H_1,\ldots,H_j)$ with fixed anchors at or to
the right of its endpoint, within $O(N)$ dates of I for fixed L.
We require that on every letter at most one of these differences
has a nonzero digit. Write v for the index of that coordinate, or
zero if all vanish. On a letter of type c the admissible digit
vector is zero or $d e_v$ for $d\in D_c$, with positive weight
$w_{c,v}$ in either case. On frozen letters only zero occurs,
with weight one. Charges on a letter or a block are assigned to
its first date. Let $\langle a\rangle_I$ denote the sum of charges
divided by the length of I.

Form blocks W of boundedly many letters. A vector of digits d
is mapped to the vector carry by appending one letter c at a time,
$$
 C_{\varnothing}=0,\qquad C_{Wc}=m_c C_W+b_W d ,
$$
where $m_c$ is the letter power of three and $b_W$ the preceding
product of powers of two. Let $m_W$ be the product of the powers
of three. On $G_W=(\mathbb Z/m_W)^j$, let $f_{j,W}$ be the
histogram of the carries with product weights. It is even in
each coordinate separately. Using the recursive price (4) in
[README](README.md) with convolution in $G_W$, put
$$
        P_j(W)=C_{1-\lambda_0}(f_{j,W};V_j)
$$
with sequences $V_j$ specified in §4. For **any law** on the
indicated tuples we have the entropy bound
$$
 \frac{\mathsf H(A_j)}N+
       \mathbb E\langle\log w_{c,v}\rangle_I
              \le \langle P_j\rangle_I + O(1/L')+o(1).            \tag{4}
$$

Here are details justifying the changes to the projection argument.
Use a window J of N dates anywhere in I, cutting blocks at ends at
bounded cost. In each coordinate fix the anchor. Its gap G from the
end of J is free with an arbitrary integer carry of size
$O(N3^{|G|})$. The congruence in this coordinate is now
$$
 b_G Q_t h\equiv C_G+3^{|G|} b_J^{-1} C_J
                                      \pmod{3^{|G|+|J|}} .         \tag{5}
$$
Each tuple gives a witness with its own h vector. Thus to bound
the sum of products of window weights one may sum over the
solutions of these j congruences with all auxiliary h and gap
variables. Use triangular weights on h separately, on the free
gaps, and in every coordinate of newly freed intervals. The
Fourier proof works on the product of these j groups, even when
the anchor positions differ.

The terminal list estimate now fixes vector carries on
$(1-\lambda_0)N+O(1)$ dates of J in boundedly many intervals.
For each coordinate, realizations as in README §1 extend from J
through G to $Q_t h$, then through k dates with zero errors, since
$Q_t$ divides that value. Two realizations with different h's at
distance $\le s^{1-\lambda_0-\epsilon}$ give a difference trajectory
through length $N+|G|+k$ with anchor magnitude at least $Q_t$ and
at most $O(s^{1-\epsilon})$. Thus all states are nonzero for large s
and the initial size is at most $s^{1-\epsilon/2}$. The prescribed
intervals and the prefix give $N+O(1)$ dates of zero errors.
[SHORT_BLOCKS §1](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md)
rules this out, by passing to a subsequence where
$N/(N+|G|+k)\to\theta>0$ and using an exponent between
$(1-\epsilon/2)\theta$ and $\theta$. There are therefore $2^{o(N)}$
choices of h and then only polynomially many interval carries by
reading (5) backwards. Products over fixed j preserve this estimate.

The recursive proof requires no regular frequencies of block types
when the **mean** over all cyclic selections is kept. At each
inductive step add the costs for the two Cauchy groups and divide by
two. This charges every selected block once with coefficient $1/2$.
Average over the cyclic selections in Hölder, which select each
block a fraction t of the time. This gives the factor $t/2$ in (4)
of README for every block, also with arbitrary masks. In the base
case the selection frequency is r. The cuts leave boundedly many
intervals because the number of steps and all rational parameters
are fixed. In particular one can use frozen letters as blocks of
price zero.

The resulting log bound for the window sum is $\sum_{W\subset J}
P_j(W)+o(N)$. Apply
$\mathsf H(A_j)+\mathbb E\log f(A_j)\le \log\sum_{A_j} f(A_j)$
to its weight function f. Average over J in I and divide by N.
All charges are bounded, so the end losses are $O(1/L')+o(1)$.
This proves (4).

## 3. Passing the estimates through the anchors

Use the entropy construction of
[PR 237, CUBES §6](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/period/CUBES.md)
with an additional charge. Set $u_c=\log a_c$. On a frozen letter
use zero for every log charge. At stage j consider a law of
$(A_j,X)$ on an interval $I_j$ of $L_jN$ dates. Given $A_j$ the
path X has fixed letters at every position with $v\ne0$.
Initially $A_0$ is empty and X uniform over the paths.

Choose a fixed anchor t in $I_j$ with the k following departures
and at least $L_{j+1}N$ preceding dates in that interval. Let P
be X's k-letter prefix of bits at that anchor. Resample Y
independently from X's law conditional on $(A_j,P)$ and put
$A_{j+1}=(A_j,X_t-Y_t)$. Keep X as the first path. This gives
the next law on the immediately preceding $L_{j+1}N$ dates.
Indeed, (3) holds and the old active letters cannot give any new
nonzero digit. Each new one fixes X there. At a cut R the signed
bits themselves are determined. One may split a boundary letter
into single bits, paying bounded end errors. The old tuple and the
new difference together with X determine Y by distinctness at t.
Consequently
$$
  2\mathsf H(A_j,X)=\mathsf H(A_j)+\mathsf H(P\mid A_j)
                                      +\mathsf H(A_{j+1},X).
$$
The prefix entropy conditional on $A_j$ is at most the expected
sum over prefix letters of $u_c 1_{v=0}$ up to bounded end costs.

Put $x_{j,j}=1$ and define
$\psi_j(c,v)=\log x_{j,v}$ for $v\ne0$, zero at $v=0$.
The $x_{j,v}$ may depend on c, with values given below.
Use $\psi_0=0$ and write
$$
 B_j=\mathsf H(A_j,X)/N+\mathbb E\langle\psi_j\rangle_{I_j}.
$$
The new coordinate costs zero in $\psi_{j+1}$. Hence its average
there may be evaluated using the old v label alone. Average the
entropy identity over all admissible choices of t, keeping each
t fixed inside its own identity. By counting appearances away
from the ends this gives
$$
 \begin{aligned}
 2B_0&\le\lambda_0\langle u_c\rangle_{I_0}+\mathbb E_t B_1+e_0,\\
 2B_j&\le\langle P_j\rangle_{I_j}+\mathbb E_t B_{j+1}+e_j
                                                    \quad(1\le j<5).
 \end{aligned}                                                     \tag{6}
$$
Indeed (4) pays for $\mathsf H(A_j)/N$ and the remaining charges
by taking
$$
 w_{c,0}=a_c^{\lambda_0},\qquad
        w_{c,v}=x_{j,v}^2/x_{j+1,v}\quad (1\le v\le j).
$$
The errors are $e_j=O(1/L_j+L_{j+1}/L_j)+o(1)$. The same
end estimate applies when replacing a mean block cost in a
subinterval averaged over its anchor by its parent interval mean.

To terminate at depth five, first work with arbitrary frozen masks
and **individual letters** as blocks. Put $b_R^*=2.22$ and
$b_T^*=1.71$. We will prove
$$
 \log M/N\le\langle\log b_c^*\rangle_I+\eta+o(1)                   \tag{7}
$$
for each $\eta>0$ and every sufficiently large fixed interval
multiple L. As usual the charge is zero on a frozen letter.
This is true initially with $\eta=2$ by the size of the states.
Given it with error $\eta$, take $L_5$ large enough to apply it
to each conditional family at $A_5$, freezing also the letters
with $v\ne0$. This bounds $\mathsf H(X\mid A_5)/N$ by
$\mathbb E\langle(\log b_c^*)1_{v=0}\rangle_{I_5}+\eta+o(1)$.
Use (4) with weights $w_{c,0}=b_c^*$ and $w_{c,v}=x_{5,v}$ to get
$$
           B_5\le \langle P_5\rangle_{I_5}+\eta+O(1/L_5)+o(1).
$$
The iteration (6) charges an individual letter
$$
 c^*=\lambda_0 u_c/2+ P_1/4+P_2/8+P_3/16+(P_4+P_5)/32 .          \tag{8}
$$
The checks give $c^*<\log b_c^*$ for both types. Thus (7) holds
with any error greater than $\eta/32$ by first fixing $L_5$ large,
then $L_4,\ldots,L_0$ with sufficiently large successive ratios.
The estimate used on all conditional families is uniform by the
fixed shape and size bounds. Finite iteration proves (7) for every
positive error.

Finally use the same proof with **blocks** in (4) and with (7)
available at depth five. The P terms in (8) now denote the total
costs over the corresponding block partitions. Use the following
partitions immediately around each singleton T, with remaining R's
charged individually.

| j | Blocks and counts per date, up to vanishing error |
|---|---|
| 1 | RRT at $7\gamma-11$, RRTR at $8-5\gamma$ |
| 2 | RRT at $2\gamma-3$, R at $8-5\gamma$ |
| 3 | RT at $2\gamma-3$, R at $5-3\gamma$ |
| 4, 5 | R at $2-\gamma$, T at $2\gamma-3$ |

These are valid by the calendar facts in README §3. Blocks touching
one of the $o(N)$ initially frozen exceptions may be split into
letters at bounded cost each. A later active direction does not
change the original partitions. For each j let $p_j$ be the sum of
its block prices times their counts per date divided by $\gamma$.
The certified comparison is
$$
 \frac{\lambda_0}{2\gamma}\big((2-\gamma)\gamma+2\gamma-3\big)
            +p_1/4+p_2/8+p_3/16+(p_4+p_5)/32<0.3797.
$$
This proves (1), since $\log s=\gamma N+O(1)$ and the remaining
errors can be made arbitrarily small.

## 4. Certificate

Each displayed integer parameter in the table is divided by 1000.
For each c the x list gives $x_{j,1},\ldots,x_{j,j-1}$, followed
implicitly by $x_{j,j}=1$.

| j | Sequence $V_j$ in (4) of README | x on R | x on T |
|---|---|---|---|
| 1 | 269, 282, 284, 278, 246 | empty | empty |
| 2 | 335, 308, 238, 204, 239 | 1114 | 1149 |
| 3 | 386, 365, 306, 206, 171 | 1225, 1101 | 1271, 1088 |
| 4 | 415, 389, 339, 265, 247 | 1347, 1207, 1100 | 1385, 1172, 1078 |
| 5 | 434, 403, 359, 297, 249 | 1511, 1354, 1235, 1124 | 1514, 1274, 1171, 1087 |

Run the [integer certificate](check_axes.py) with assertions enabled.

~~~sh
python3 -B check_axes.py
~~~

It imports the integer power and log bounds of
[check_projection.py](check_projection.py). For one axis it uses
integer packing. For j larger than one it computes the cyclic
convolution on $(\mathbb Z/q)^j$ by an exact finite Fourier
transform. Choose a power of two B so that
$m=1+B^{q/3}+B^{2q/3}$ exceeds $q^j$ times the square of the
maximum input and is coprime to three. With $B^q=1\bmod m$,
the code verifies the zero geometric sums at every nonzero
frequency modulo q. Thus applying the transform twice gives
reflection times $q^j$, invertible modulo m. Independent sign
symmetry permits a cosine transform on the half interval along
each coordinate. Squaring between the two transforms gives
the convolution, recovered as an integer since m exceeds the
bound. Small direct convolution tests check the indexing.

The baseline upper bit prices at (8) are below 1.141051 on R and
0.768277 on T. The grouped exponent is below 0.379646. All
comparisons checked by the script use rational arithmetic, with a
strict 0.3797 comparison at both rational endpoints enclosing
$\gamma$. The final value is affine in $1/\gamma$. The finite
calculation does not verify the Subspace Theorem or the entropy
argument.
