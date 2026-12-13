# Two independent partitions in a Padé test for exceptional dates

**PROPOSED written theorems.** These give a rational rank condition
and a simultaneous matching condition on the even dates of the
shortcut map $T(2x)=x,\ T(2x+1)=3x+2$. They also apply to departures
from prescribed block grades, changes of equal-grade blocks, and
nearest-integer errors of $(3/2)^t$. There is no Diophantine
approximation input. No proof of convergence is claimed.

Here is one application. Take a fixed positive start and $N\to\infty$,
$b=\lceil N/1000\rceil$, and let $\mathcal E$ be the even departure
dates in $[b,N)$. Put $J=|\mathcal E|$. Take any **real** spacing d with
$$
      J+\log N=o(d),\qquad d=o(N).
$$
On the unit circle put $B_d=\{t/d\bmod1:t\in\mathcal E\}$.
Write $\alpha=\log_3 2,\ \beta=1-\alpha$. For **any** fixed
partition of $[0,1]$ into finitely many intervals, take the first $\beta$ fraction
of each interval and let $\mathcal A$ be their union. For normalized
Lebesgue measure,
$$
       \boxed{\quad |\mathcal A+B_d|
                   \ge \alpha-1/1000-o(1).\quad}                   \tag{1}
$$
For the one-interval test the late dates cannot all lie in an arc
of length $0.2608$ modulo d after division by d. Indeed the sumset
would have measure at most $\beta+0.2608<\alpha-1/1000$.
For every fixed $\kappa<2\alpha-1$ the same exclusion at length
$\kappa$ holds when the positive fraction $b/N$ discarded is
sufficiently small depending on $\kappa$.

Compare the clean Hankel grids of
[PR 242, REAL_GRID](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/escape/REAL_GRID.md),
where the stated arc length is $.01$. Its constants were not
optimized. The main point here is the rank condition below. It
tests nonperiodic sets of columns as well, and works directly
on the **weighted defects**. It does not require first finding
a long arithmetic grid of clean samples.

## 1. An integer convolution lemma

Take integers $A>B\ge2$, put
$$
        z=B/A,\qquad a=\log_A B,\qquad c=1-a.
$$
For a partition $\mathcal P$ of $[0,T)$ into integer intervals
define
$$
  I(\mathcal P,\theta,w)=
        \bigcup_{[s,s+l)\in\mathcal P}\{i\in\mathbb Z:
                              s\le i<s+\theta l-w\}.
$$
Fix an integer $T\ge1$, a real $U\ge1$, an integer $h\ge1$
and $H(X)=\sum_{i<T} h_i X^i\in\mathbb Z[X]$ with
$$
 \begin{split}
   &\sum |h_i|\le U A^h,\qquad \sum_{i>0}|h_i|\le A^h,\\
   &H(z)\in z^T\mathbb Z,\qquad |H(z)|\ge U A^{-h}.                \tag{2}
 \end{split}
$$
Assume $\gcd(A,B)=1$. Extend $h_i=0$ off $[0,T)$.
Choose **independent** partitions $\mathcal P,\mathcal Q$ and put
$$
 \begin{split}
  P_*&=I(\mathcal P,a,\log_A U),\qquad
          R=([0,T)\cap\mathbb Z)\setminus P_*,\\
  I&\subseteq I(\mathcal Q,c,0),\qquad
          V=(h_{t-i})_{t\in R,\ i\in I}.
 \end{split}
$$
For $U>1$ require also $I\subseteq P_*$. For $U=1$ this extra
condition is unnecessary. Write $m$ for the total number of
intervals in the two partitions. Then
$$
 \boxed{\qquad
   |I|-\operatorname{rank}_{\mathbb Q} V
       \ll \sqrt{m\,|I|\,h}.
       \qquad}                                                    \tag{3}
$$
All constants here are absolute. In particular all but
$O(\sqrt{m|I|h})$ columns can be matched to **distinct** rows with
$t-i\in\operatorname{supp} H$, by taking a nonzero determinant and
then a nonzero summand of its expansion.

### Excluding small coefficients in a narrower matrix

Take an integer $D\ge1$ and $W=D+2h+5$. Narrow both displayed
prefix sets by adding W to their third parameters. Keep only
columns of I still in the narrowed column set, and when $U>1$
also still in the narrowed $P_*$, calling the result $I'$.
Use all rows outside the narrowed $P_*$. We show that no nonzero
integer vector on these columns with entries of magnitude at most
$A^D$ gives zero.

Such a vector would give a polynomial Q supported on $I'$ satisfying
$$
              QH=P+X^T L
$$
with P supported on the narrowed $P_*$. Both P and L have
coefficient norm at most $U A^{D+h}$ in supremum. In particular
$$
                P(z)\in B^T\mathbb Z[1/A].                        \tag{4}
$$
Read P by blocks of $\mathcal P$ from left to right. At $[s,s+l)$
write the block as $X^s P_s(X)$. Given that the preceding blocks
vanish at z, (4) shows $P_s(z)\in B^l\mathbb Z[1/A]$.
The later terms start at $s+l$, and one cancels $B^s$.
If $P_s$ is nonzero with degree k, then $A^k P_s(z)$ is an
integer divisible by $B^l$ by coprimality. But
$$
       |A^k P_s(z)|\le A^k U A^{D+h+1}<B^l
$$
since $k<a l-\log_A U-W$ and $(1-z)^{-1}\le A$.
Thus every block vanishes at z.

Next $|Q(z)|=z^T |L(z)/H(z)|\le A^{D+2h+1}z^T$ by (2).
Read Q by the other partition. Given that all preceding blocks
vanish at z, a block $X^s Q_s(X)$ on $[s,s+l)$ satisfies
$$
             |Q_s(z)|\le A^{D+2h+2}z^l,
$$
by bounding the later coefficients by $A^D$ and summing a
geometric series. Since its degree, if nonzero, is below $cl-W$,
the same integer evaluation argument shows $Q_s(z)=0$.
Here $A^{cl}z^l=1$. We have obtained $L(z)=0$ as well.

Divide P and Q **block by block** by $AX-B$ and divide L by the
same polynomial. All quotients are integral by Gauss's lemma.
Their coefficient bounds do not increase. For $f=(AX-B)g$,
at an index i with largest $|g_i|$ use
$|f_{i+1}|=|A g_i-B g_{i+1}|\ge(A-B)|g_i|$.
The new P and Q are still supported in their respective narrowed
prefix sets, although Q may now occupy positions missing from $I'$.
The proof of block vanishing used only these prefixes, the norm
bounds and the polynomial identity, all preserved. Repeated division
is impossible for a nonzero Q.

### The rank bound

Let $r'$ be the rational rank in the narrowed test. Map vectors on
$I'$ with entries in $\{0,\ldots,A^D-1\}$ to their values on
$r'$ independent rows. The map is injective by subtraction and
the preceding argument. Each row has at most $A^{D+h+1}$ integer
outputs. Indeed the sum of absolute coefficients is at most $A^h$,
since for $U>1$ the diagonal coefficient is absent. Hence
$$
        D|I'|\le(D+h+1)r'.
$$
At most $mW$ columns were removed and at most $mW$ rows added.
In particular
$$
  |I|-\operatorname{rank} V\le 2mW+ |I|(h+1)/D .                   \tag{5}
$$
When $mh\le |I|$, take $D=\lceil\sqrt{|I|h/m}\rceil$.
Otherwise use the trivial bound $|I|$. This proves (3).

## 2. The Collatz matrix

Write $x_t=T^t x_0$ with $x_0>0$. Use any $0\le b<N$, $T=N-b$,
and $A=3,B=2$. Set $U=x_b+1$. Enumerate the even departure
dates in $[b,N)$ as $e_0<\cdots<e_{J-1}$. Use
$$
          H(X)=U+\sum_{j=0}^{J-1}3^j X^{e_j-b}.
$$
At an odd departure $x+1$ multiplies by $3/2$. At an even departure
the rescaled state $Y_t=3^{\#\{j:e_j<b+t\}}(x_{b+t}+1)$ satisfies
$Y_{t+1}=(3/2)Y_t+3^{j+1}/2$ when $b+t=e_j$.
Consequently
$$
             H(2/3)=(2/3)^T Y_T,\qquad H(2/3)\ge U .
$$
This gives (2) with $h=J+1$. Thus (3) applies to the indicated
weight $3^j$ at the j-th even date. The large constant term
does not enter the tested matrix, since $I\subseteq P_*$.

One example uses $\mathcal P$ with one interval. Put
$L=\max(0,\lfloor\alpha T-\log_3 U\rfloor)$.
All columns can be chosen from the first $\beta$ fraction of
each block in **any** integer partition of $[0,L)$. Append the
remaining interval to make $\mathcal Q$. The rows may be taken as
$L,\ldots,T-1$, possibly adding one to the test. The simultaneous
matching conclusion can only use differences $e_j-b$. When
$x_0$ is fixed we have
$$
  \log_3 U\le \beta b+O_{x_0}(1),\qquad
                         L\ge \alpha N-b-O_{x_0}(1),               \tag{6}
$$
since $x_t+1$ never multiplies by more than $3/2$.

In the whole-prefix case $b=0$, another option is $U=1$ in (2)
with $h=J+O_{x_0}(1)$. One may then take **both** partitions
to be the single interval $[0,N)$ and all columns $0\le i<\beta N$.
The matrix has rank at least
$$
                       \beta N-O_{x_0}(\sqrt{N(J+1)}).            \tag{7}
$$
In particular if $J=o(N)$, the sequence of weighted impulses
$3^j$ at $e_j$, zero elsewhere, cannot obey a rational linear
recurrence of order below $(\beta-o(1))N$ on this prefix.
In fact the columns can be reversed to a Hankel matrix on indices
strictly between 0 and N for large N. Any recurrence valid wherever
it fits on the prefix expresses each subsequent column as a linear
combination of earlier columns starting at its order.

## 3. Reading a real spacing off the matrix

We give the details in a form allowing a ratio $A/B$ varying
with N, always with $a=\log_A B\ge\alpha$ and $c=1-a>0$.
Suppose
$$
 \log_A U\le cb+O(h),\qquad
             h/c=o(d),\qquad d=o(cN),\qquad b/N\to\delta<\alpha .
                                                                    \tag{8}
$$
Here $d>0$ is real. Write $\mathcal D$ for the nonzero positions
of H of **positive** index, divided by d and taken modulo one.
For any fixed partition of $[0,1]$ into finitely many intervals of positive
length, take their first c fractions as $\mathcal A$. We claim
$$
                 |\mathcal A+\mathcal D|\ge a-\delta-o(1).         \tag{9}
$$
Take $L=\lfloor aT-\log_A U\rfloor\ge aN-b-O(h+1)$ and use rows
$L,\ldots,T-1$ as in Section 2. Make a column partition on complete
periods of real length d inside $[0,L)$, cutting at the integer
floors of d times the endpoints translated by the period number.
Append leftover intervals and choose no columns there. The
$c$-prefixes on the complete periods give
$$
   |I|=cL+O(cd+N/d+1),\qquad m=O(N/d).
$$
The number of intervals in the fixed partition is absorbed in
constants here. Each $i/d$ modulo one is within $O(1/d)$ of
$\mathcal A$. Thus all rows meeting a nonzero entry have their
phase in an $O(1/d)$ enlargement of $\mathcal A+\mathcal D$.
The latter set has $O(1/c)$ connected pieces since it is a
union of arcs each of length at least a fixed multiple of c.
This includes the empty case.

Counting integers one period at a time, the number of such rows
is bounded by
$$
    (T-L+2d)\big(|\mathcal A+\mathcal D|+O(1/(cd))\big).
$$
Indeed each complete period costs at most its length times the
enlarged measure plus $O(1/c)$, and we can include two partial
periods at this cost. We have $T-L\le cN+O(h+1)$.
By (3) the number of active rows is at least $|I|-o(cN)$, since
$\sqrt{m|I|h}=O(N\sqrt{ch/d})=o(cN)$ by (8).
Comparing gives (9). In the odd-even example the translation
by b does not change the measure of the sumset. Adding a missing
date at local index zero can only increase it. Thus (9) gives (1).

## 4. Other applications

### Nearest integers to powers of 3/2

For $1\le v\le2$ take $Y_i$ a nearest integer to $v(3/2)^i$,
and $f_i=2Y_{i+1}-3Y_i$. For $T=N-b$ use
$$
      H(X)=3Y_b+\sum_{j<T} f_{b+j} X^j,\qquad U=(3/2)^b .
$$
Then $|f_i|\le2$ and $H(2/3)=3(2/3)^T Y_N\ge U$. So take
$h=O(\log(2N))$ in (2). A nonzero $f_i$ requires
$\|v(3/2)^i\|\ge1/5$ or $\|v(3/2)^{i+1}\|\ge1/5$ by the
triangle inequality, where the norm denotes distance to integers.
Thus in (1) one may use
$$
 \mathcal E=\{b\le i\le N:\|v(3/2)^i\|\ge1/5\},
                 \qquad \log(2N)=o(d),\qquad d=o(N).
$$
The additional phase error $1/d$ is absorbed in the proof of (9).
In (7) the impulse sequence may be replaced by $(f_i)$, with
error $O(\sqrt{N\log(2N)})$.

### Nearly constant grades on successive blocks

Use the shortcut orbit with $x_0>0$ fixed. Form N successive
words $W_i$ of p bits and take $q\le p$ with $A=3^q>B=2^p$.
Write $q_i=|W_i|_1$ and let $J$ count blocks with $q_i\ne q$
over the **entire** prefix. Let
$$
 \mathcal E=\{b\le i<N:q_i\ne q\text{ or }i=N-1
                   \text{ or } W_i\ne W_{i+1}\},
$$
where the comparison of words is used only below $N-1$.
With $a=\log_A B,\ c=1-a$, conclusion (9) holds with
$\mathcal D=\mathcal E/d\bmod1$ whenever
$$
       (J+\log(2N))/c=o(d),\qquad d=o(cN),\qquad b/N\to\delta<\alpha .
$$
So when $c\to0$ and $b=o(N)$, these exceptional positions, thickened
by c on the circle, occupy measure tending to one for each such
spacing. This estimate charges changes of words only in the set
being tested. Its scale hypothesis uses J regardless of the number
of word changes.

Here is the calculation. With $X_i=x_{ip}$ write
$B X_{i+1}=3^{q_i}X_i+D_i$, where $0\le D_i\le3^p$
by comparison from zero with the all-odd word.
Set $E_i=D_i$ when $q_i=q$ and zero otherwise, also $E_N=0$.
Use the same alignment as
[PR 242, TRAJECTORIES](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/escape/TRAJECTORIES.md)
with the sign chosen for a positive state,
$$
 l_i=pJ+iq-\sum_{k<i}q_k,\qquad
 Y_i=3^{l_i}\big((A-B)X_i+E_i\big),\qquad f_i=B Y_{i+1}-A Y_i.
$$
Here $0\le l_i\le2pJ$, and
$$
 f_i=3^{l_{i+1}}\big((A-B)D_i+B E_{i+1}-3^{q_i} E_i\big),
$$
vanishing off the indicated exceptional positions after b.
Use $U=A Y_b$ and $H(X)=U+\sum_{j<T} f_{b+j}X^j$.
Then $H(z)=A z^T Y_N\ge U A^{-2}$, since
$Y_N\ge(A/B)^T 3^{l_b}(A-B)X_b$ by positivity of the affine
increments and $E_b\le3^p\le A^2-1$. All the $|f_i|$ and $Y_0$
are bounded by $A^{O_{x_0}(J+1)}$ uniformly in p by $3^p<A^2$.
Thus (2) holds with $h=O_{x_0}(J+\log(2N))$.
Telescoping up to b gives
$A z^b Y_b=A Y_0+\sum_{i<b}f_i z^i$, so
$\log_A U\le cb+O(h)$. Apply (9).

**First gap.** The rank test only rules out patterns giving large
rank loss in a specified family of matrices. A sparse set can
still hit many sumsets, as illustrated by
[PR 242, MASK](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/escape/MASK.md).
We have no deduction of a positive density of even dates or of a
general descent.

## Finite controls

Run `python3 -B check_pade_rank.py` for small exact tests and
`lean -DwarningAsError=true PadeRank.lean` with Lean 4.36.0 and Std
for the finite parts stated there. The asymptotic deductions and
rank bounds are written arguments.
