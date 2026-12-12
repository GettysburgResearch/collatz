
# Counting opposite members across five differences

**PROPOSED written theorem with an integer certificate.** Take a
sequence of primitive odd cycles as in [PERIOD](PERIOD.md), with
minimum $s\to\infty$, least odd period $p$ and $o(p)$ visits at or
above $4s$. Write $f=p^{-1}\#\{i:a_i=3\}$ for the frequency of
dividing by exactly eight, and $d=\log p/\log s$. Then
$$
 \boxed{\quad d\le
     \min(0.31749+2.1296 f,\ 0.55120-1.2406 f)+o(1).\quad}         \tag{1}
$$
If $f=o(1)$ then $d\le 0.31161+o(1)$.
Under the additional premise $d\ge1/3-o(1)$ this gives
$$
           \liminf f>0.00743,\qquad \limsup f<0.17562.             \tag{2}
$$
One possible source of that premise is
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
on the irrationality exponent of $\log_2 3$, as in
[FREQUENCIES](../cycles/FREQUENCIES.md). We have not verified
this external result. The premise follows by multiplying the
cycle equations if the exponent is at most three.

This sharpens the bounds $1/300$ and $0.183$ there. The estimates
(1) and $0.31161$ themselves require no such exponent premise.
All statements allow $o(p)$ visits above $(4+o(1))s$ by the phase
argument of FREQUENCIES §4.

The main idea is to retain **both** of two opposite words in each
fibre of signed differences. The letters where they coincide still
give the full conditional alphabet. The letters where they differ
restrict the possible rises on adjacent edges, including edges
between successive letters. We count these restrictions using a
transfer with 35 endpoint states in addition to its arithmetic carry.
Taking the prefix length equal to the Fourier window length allows
the two words to enter the fourth moment exactly once each.

## 1. Blocks and conditional words

Use binary logs and let $\gamma=\log_2 3$,
$N=\lfloor\log_3 s\rfloor$. We use the family and letter convention
of [PERIOD §1](PERIOD.md#1-the-family-and-the-moments).
In particular we have distinct states at each date, pair dynamics
$2^{b_i}\Delta X_{i+1}=3\Delta X_i+\Delta w_i$, a common rotation
calendar in boundedly many pieces, and
$M\ge p2^{-o(N)}$ original paths on $L_0N$ dates for any sufficiently
large fixed integer $L_0$. The letters are $R$ with tags $00,01,11$
and $T$ with tags $0,1$. Each R uses windings $1,2$ and each T uses
winding $2$. Write $a_c$ for the number of tag choices at a letter c.

Use the selection and extra records of FREQUENCIES §4. Cut at
marks and calendar boundaries, freezing letters touched by a mark
or cut. Partition each remaining stretch into blocks of complete
letters with at most $\sqrt N$ dates. For example, take the
longest available such block at each step. There are $o(N)$ blocks,
with only $o(N)$ frozen dates. On a regular block B let $m(x)$ count
the rises $01$ on edges between letters of a word x. These are
exactly its internal winding-two rises, hence its internal
valuation-three departures. The common record $m_B$ gives this
count on every original path. The records cost $o(N)$ bits by
concavity of the log. Write $f_0=\sum_B m_B/(L_0N)$. For any fixed
$\epsilon>0$ we can use a family with
$f_0\le f+\epsilon+o(1)$ for the first line in (1), and separately
one with $f_0\ge f-\epsilon-o(1)$ for the second line. In the sparse
case cut at all such rises and freeze touched letters, so all
$m_B=0$. Whenever we restrict a family to a new interval we can
discard incomplete blocks from the estimates at cost $O(\sqrt N)$
in log counts per end. This convention also handles cut letters.

Fix the depth $K=5$ and set
$$
        \lambda=\sigma=\frac47,\qquad
        \sigma=\frac{4(1-\lambda)}3 .
$$
The initial paths will undergo K successive pairings at dates in
their common past. At stage $j$ let $A_j=(H_1,\ldots,H_j)$ be the
tuple of state differences at the selected dates. Each $H_r$
comes from a pair agreeing on the following $\lfloor\lambda N\rfloor$
tags. On the remaining common past the tuple specifies its signed
differences by successive reductions at three. On a letter c
at most one axis r is active. Its nonzero signed carry d is
$\pm1$ at T or one of $\pm2,\pm3,\pm5$ at R, determining the
ordered pair of letters uniquely. The R carry is $3d_0+2d_1$
for the two bit differences.

Here is the invariant used in the count. At any fixed tuple, all
remaining first members X have the same forced letters at the
active locations. On any complete block B each such X has an
**opposite** word y in the original alphabet, including its
record $m(y)=m_B$. In detail, if x is its word on B, y is
obtained by flipping **every** active letter from the first to
the second of the prescribed pair and leaving all other letters
unchanged. This holds initially with $y=x$. To extend, pair
two current first members X and Y with the same tuple and
a common next prefix. The new signed difference is zero on all
previously active letters. It fixes both labels at each newly
active letter in the earlier common past. The new opposite for
X is exactly the old opposite for Y on that past. This proves
the invariant without needing the anchors to be equal.

For a given vector string D of signed carries on B let
$$
    U_B(D;v)=\sum_{x,y} v^{m(x)+m(y)} .
$$
Here the pair of letters at a nonzero digit is prescribed by
the active signed carry. At zero choose any one common letter.
Do not impose the record in this sum. All tilts v are positive,
except when all $m_B=0$ where we may use zero with $0^0=1$.
If $b_B(D)$ counts possible x satisfying both records, then
$$
 b_B(D)\le v^{-2m_B}U_B(D;v),\qquad
 b_B(D)\le\prod_{c\in B:D_c=0}a_c.                                \tag{3}
$$
Here $D_c=0$ means zero activity at that occurrence of c.
At zero tilt omit the prefactor and all log-tilt costs.
For the initial case $j=0$ use a single-word sum
$U_B^0(v)=\sum_x v^{m(x)}$ and prefactor $v^{-m_B}$.

## 2. The pressure of opposite words

Choose positive nonzero-digit weights $w_{j,r,|d|}$ and a
zero-digit weight $w_{j,0,c}$ for each letter. The individual
weights are unchanged by d going to $-d$. For each block B
at stage j give a string D weight
$$
           W_B(D)=U_B(D;v_j)\prod_{c\in B} w_j(D_c).
$$
We use $E_j$ such that the total product weight of four
independent strings on B whose vector carries sum to zero
modulo $3^{|B|}$ is at most $2^{E_j|B|+O(1)}$, where $|B|$
counts dates. This same estimate bounds an arbitrary prescribed
sum by Cauchy on the two-copy histogram. Indeed reversing all
signs exchanges x and y and preserves the weight. Let $E_0$
analogously bound the single-word sum $U_B^0(v_0)$ in log units
per date.

For clarity we give the arithmetic step used with these weights.
As in [PERIOD §4](PERIOD.md#4-adjusted-parameters-in-the-counting-proof)
and [AXES §2](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md),
take four Fourier segments of length $\lfloor N/7\rfloor$.
The exponents in the rational Subspace Theorem list bound are
$(1-\lambda)N-4\lfloor N/7\rfloor=-N/7+O(1)$ and, after adding
one segment and the spacing saving $-\epsilon N$,
$-\epsilon N+O(1)$. Thus the same separation applies at these
lengths. For a window in the common past, use the whole-block
weight in each segment. On cut blocks allow unrestricted
individual digits, costing $2^{O(\sqrt N)}$ over the cuts.
Hölder and the arithmetic list bound leave a prescribed vector
carry for each segment up to $2^{o(N)}$ choices. Reduce from
the newest block and proceed backwards. Each prescribed
block residue costs at most its central fourth moment by the
preceding symmetry. The resulting bound on the sum of window
weights over **distinct** tuples is
$2^{N\sigma E_j/4+o(N)}$. Frozen dates cost $2^{o(N)}$ as well.

For a random tuple $A_j$ on an interval of $LN$ dates, let
$\langle h\rangle$ denote the sum of block charges h on complete
regular blocks, divided by $LN$. The geometric mean over windows
and the log-sum inequality now give
$$
 \frac{H(A_j)}N+\sigma\,\mathbb E\langle\log W_B(D)\rangle
      \le \frac{\sigma E_j}4+O(1/L)+o(1),                           \tag{4}
$$
with H denoting binary Shannon entropy. To see the window
averaging, the interior blocks occur in $\sigma N+O(\sqrt N)$
of the $LN-O(N)$ windows. End margins use $O(N)$ dates. On the
support of the law the weights are positive by (3), with
absolute log at most a fixed constant times block length.
Thus the change of log weight from averaging has the indicated
error. The entropy inequality is
$H(A)+\mathbb E\log g(A)\le\log\sum_a g(a)$, applied to the
geometric mean g. The estimate is uniform for fixed anchors in
the allowed range.

## 3. Entropy iteration

At stage j take a law of $(A_j,X)$ satisfying the invariant
on an interval $I_j$ of $L_jN$ dates. Here X is the index of
an original path. Initially the tuple is empty and X is uniform.
For $j<K$ fix a date t with $L_{j+1}N$ preceding dates and
$\lfloor\lambda N\rfloor$ following departures in $I_j$.
Write P for the tags of X on this prefix. Draw Y independently
from the conditional law of X given $(A_j,P)$. Take the next
difference $H_{j+1}=X_t-Y_t$, using the states at t. The new
law on $(A_{j+1},X)$ satisfies the invariant on the interval
$I_{j+1}$ immediately preceding t. Every state at t identifies
its path uniquely. Thus given $A_j$ the pair $(X,H_{j+1})$
and the pair $(X,Y)$ determine each other. Conditional
independence gives the exact identity
$$
 2H(A_j,X)=H(A_j)+H(P\mid A_j)+H(A_{j+1},X).                        \tag{5}
$$
Averaging over fixed t means taking the average of these
equalities for separate laws. The t choices are independent
of the law at stage j.

To record the weights, let the auxiliary arrays $y_j$ for
$j=1,\ldots,4$ be the rows in the chosen case of
[check_rises.py](check_rises.py), divided by 1000.
There are four entries per axis ordered by $|d|=1,2,3,5$.
Let $x_j$ be $y_{j-1}$ extended by four ones, with $y_0$ empty.
Set $\psi_j=\sigma\log x_{j,r,|d|}$ on active letters and zero
on inactive ones. The weight rules, rounded up to multiples of
$1/100000$, are
$$
\begin{array}{c|cc}
   &D_c=0 &D_c=d e_r\\\hline
 j<K &1& x_{j,r,|d|}^2/y_{j,r,|d|}\\
 j=K &a_c^{2/5}&x_{j,r,|d|}
\end{array}
$$
Define
$B_j=H(A_j,X)/N+\mathbb E\langle\sum_{c\in B}\psi_j\rangle$
for $1\le j\le K$ and let $B_0=H(X)/N$.

For $1\le j<K$, equation (5) bounds $2 B_j$ by the next $B_{j+1}$
and the following terms after averaging over t.
The prefix entropy is at most the sum of $\log b_B(D)$ over
its complete blocks, plus $O(\sqrt N)$ for cuts, in expectation.
Dividing by N and averaging gives at most
$\lambda\mathbb E\langle\log b_B(D)\rangle$ up to end errors.
In the next potential $\psi_{j+1}$ all new axes have entry zero
in logs. On old axes the charge is fixed by $A_j$. Therefore its
average over $I_{j+1}$ and t can be replaced by its average
over $I_j$ at the same cost in end errors. The combined charge
$2\psi_j-\psi_{j+1}$ is at most $\sigma\log w_j(D_c)$.
Since $\lambda=\sigma$, (3) and (4) then give
$$
  2B_j\le \frac{\sigma E_j}4
            -2\sigma\langle m_B\rangle\log v_j+
            \mathbb E_t B_{j+1}+\mathrm{err}_j .                   \tag{6}
$$
At the root (5) gives
$2B_0\le\sigma(E_0-f_0\log v_0)+\mathbb E_t B_1+\mathrm{err}_0$.

For the terminal stage apply the hereditary estimate
[FREQUENCIES (6)](../cycles/FREQUENCIES.md#2-a-counting-inequality-for-common-calendars)
with the arbitrary restricted block alphabets in (3), for
each fixed tuple. It bounds $H(X\mid A_K)/N$ by
$\frac45\mathbb E\langle\log b_B(D)\rangle$ up to arbitrary
positive error for sufficiently large fixed $L_K$.
Use the first bound of (3) with coefficient $\sigma$ and
the second with $\frac45-\sigma=\frac25\sigma$.
Adding the terminal potential and using (4) gives
$$
 B_K\le\frac{\sigma E_K}4
      -2\sigma\langle m_B\rangle\log v_K+\mathrm{err}_K.            \tag{7}
$$
The errors in (6) are $O(1/L_j+L_{j+1}/L_j)+o(1)$ and similarly
for the initial step. In averaging the successive inequalities,
the mean of each next interval's record density differs from
the current one by $O(L_{j+1}/L_j)+o(1)$, using the bounded
per-date counts and the two cut blocks. Choose lengths from
$L_K$ outward so that all these errors are arbitrarily small.
Equations (6) and (7) therefore yield
$$
 \gamma d\le \frac{\sigma}2(E_0-f_0\log v_0)
     +\sigma\sum_{j=1}^K
          \frac{E_j-8 f_0\log v_j}{2^{3+j-1_{j=K}}}
     +\text{arbitrarily small error}.                             \tag{8}
$$
Here $\log M\ge\log p-o(N)$ and $\log s=\gamma N+O(1)$.
Use the appropriate selection of $f_0$ from §1 and send its
error to zero. The tilts in each nonzero case are all on the
same side of one. In the sparse case every frequency term is
omitted.

## 4. Computing the pressure

A column at letter c consists of four independent choices
of an ordered pair of tags $(x,y)$ together with a difference
axis if they differ. A single choice has vector digit zero if
$x=y$ and otherwise $d e_r$ for the prescribed signed carry d.
Give the column mass $w(C)$ equal to the product of its four
digit weights. Let $D(C)$ be the **integer** sum of its four
vector digits. Encode the first and last bit pairs in each
copy by $2x_i+y_i\in\{0,1,2,3\}$. Write $s(C),e(C)$ for their
ordered four-tuples. On the edge between successive letters
write $T(e,t)=v_j^r$, where r counts the rises in all eight
bit tracks from e to t.

For a word U of letters let $b_U,m_U$ be the corresponding
powers of two and three. Thus $(b_c,m_c)$ is $(4,3)$ at T and
$(8,9)$ at R. Let $F_U(z,t)$ be the weighted four-copy sum
with total vector carry $-b_U z\bmod m_U$ and one extra terminal
edge to a specified tuple t included in the weight.
As in [PERIOD §2](PERIOD.md#2-an-upper-transfer-that-retains-the-incoming-carry),
$$
 F_{Uc}(z,t)=
  \sum_{C:\ m_c\mid b_c z+D(C)}
       w(C)T(e(C),t)
       F_U\left(\frac{b_c z+D(C)}{m_c},s(C)\right).                 \tag{9}
$$
The initial values are all one. For every terminal tuple t
and every integer vector z,
$$
                F_U(z,t)\le F_U(0,t_*),                            \tag{10}
$$
where $t_*$ has four states 0 for $v_j<1$ and four states 3
otherwise. Indeed $t_*$ maximizes the terminal weight for
each fixed preceding endpoint. With that choice the four
single-copy laws remain identical and invariant under exchange
of x and y, including the terminal edge. Cauchy as in §2
bounds all sums by the central sum. The terminal weight at
$t_*$ is at least one. Thus the desired moment without the
extra edge is bounded by this central component.

Retain all **signed** z with $\sum|z_i|$ at most
$5,4,3,3,2$ at the five stages respectively. In (9) redirect
all untracked arguments to $(0,t_*)$ by (10). This gives a
positive linear upper operator. Permuting the four copies
does not affect the state values if t is permuted accordingly.
There are just $\binom74=35$ unordered endpoint states.
To compute a row of (9), first accumulate the mass for each
sorted endpoint $e(C)$ by enumerating unordered column choices
with permutation multiplicities. Then apply the edge matrix
whose entry is the average of $T(e,t)$ over all distinct
orderings of e with t fixed. This is exact because the mass
at the first step is invariant under permutation of the four
copies. The code uses edge denominator $24q^8$ for tilt with
denominator q, and digit denominator $100000^4$ per letter.

For $E_0$ the two components simply count words by current
bit. At R first apply the winding-one update
$(l,h)\mapsto(l,l+h)$. Then at either letter apply
$(l,h)\mapsto(l+h,v_0 l+h)$ for the winding-two departure.
The initial pair is $(1,1)$. A final extra transition costs
nothing for terminal bit zero.

Use the same two return words, comparison vector and initial
long return argument as [PERIOD §3](PERIOD.md#3-return-words-and-pressure).
Let $E_{j,12}$ and $E_{j,41}$ be upper binary logs of the
componentwise growth factors for those two words after restoring
the step denominators. This proves the claimed estimates with
$$
           E_j=(65-41\gamma)E_{j,12}+(12\gamma-19)E_{j,41}
$$
uniformly for every regular block. The $O(1)$ per-block errors
contribute $o(1)$ after normalization.

## 5. Checks and limits

Run from this directory, Python 3.10 or newer, assertions on.

~~~sh
python3 -B check_rises.py
~~~

The script imports the calendar and one-sided log approximation
from [check_period.py](check_period.py). The cases in order have
tilts $(v_0,\ldots,v_5)$ in thousandths
$$
 (0,0,0,0,0,0),\quad(50,77,67,72,80,88),\quad
 (6560,4287,4595,4141,3732,3364).
$$
Each comparison vector is obtained by a 41-date return from
all ones. The checks use exact integers throughout, compare
every component including zeros, and apply the log bound to
$2^h$ times each positive ratio before subtracting h. The final
tests at both endpoints of $1.584962<\gamma<1.584963$ verify
the intercept and slope separately in (8) after division by
$\gamma$. Each comparison becomes linear after clearing this
positive denominator. The two strict threshold checks give (2).

As a cross-check the code also computes the central weighted
count for each one- and two-letter block in dimensions one and
two by direct enumeration and pair convolution. The truncation
is inactive in this comparison because one step backwards from
zero has total absolute carry at most two, and all components
for the empty word equal one.

The arithmetic separation, entropy identities and cycle
reduction are written arguments. No cycle search is involved.
The intermediate frequency range and the case of frequent
excursions above fourfold spread remain open.
