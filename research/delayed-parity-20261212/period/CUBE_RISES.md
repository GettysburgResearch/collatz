# Counting the rises of every cube vertex

**PROPOSED written theorem with integer certificate.**
Use positive odd cycles $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$.
Let s be the minimum, p the least odd period,
$d=\log p/\log s$ and $f=\#\{i:a_i=3\}/p$.
Along any sequence with $s\to\infty$ and $o(p)$ visits
at or above $4s$, we have
$$
 \boxed{\begin{aligned}
    d&\le\min(0.31160+2.06946 f,\ 0.54333-1.22672 f)+o(1),\\
    f=o(1)&\quad\Longrightarrow\quad d\le0.30221+o(1).
 \end{aligned}}                                                   \tag{1}
$$
Under the additional premise $d\ge1/3-o(1)$ this gives
$$
           \boxed{\quad 0.0105<\liminf f
                            \le\limsup f<0.17119 .\quad}           \tag{2}
$$
A possible source of that premise is the unverified external result
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
The bounds (1) require no numerical irrationality exponent.
As in [RISES](RISES.md), one can allow a threshold $(4+o(1))s$
in the visit hypothesis.

These improve $0.31161$ for sparse rises and the interval
$(0.00743,0.17562)$ in RISES. The general upper bound
$0.38344$ of [PROJECTED](PROJECTED.md) remains available for
intermediate frequencies. We do not exclude those frequencies.
The change here is to use all vertices from [CUBES](CUBES.md)
in the transition count. For example, if the two ends of a
winding-two transition are controlled by different active
directions, exactly one quarter of all vertices make a rise.
Two opposite vertices alone might miss that rise altogether.

## 1. All the records on a block

Use the cycle reduction and records of
[RISES §1](RISES.md#1-blocks-and-conditional-words).
Logs are binary, $\gamma=\log 3$, $N=\lfloor\log_3 s\rfloor$.
We recall the data. On $L_0N$ dates, with $L_0$ arbitrarily
large and fixed, we have at least $p2^{-o(N)}$ distinct paths
with common windings. Their integer states have size $O(s)$
and pair differences obey
$$
          2^{b_i}\Delta X_{i+1}=3\Delta X_i+\Delta w_i
$$
with binary tags w. The calendar consists of boundedly many
mechanical pieces. There are $o(N)$ frozen exceptional dates.
On regular blocks B of at most $\sqrt N$ dates, use R letters
of windings 12 and T letters of winding 2 with respective tag
alphabets $\{00,01,11\}$ and $\{0,1\}$. Blocks use complete
letters and there are $o(N)$ blocks. On each block every path
has the same count $m_B$ of rises $01$ on the edges **between**
letters, precisely the internal valuation-three steps.
For either line in (1) we can take records with overall density
$f_0=\sum_B m_B/(L_0N)$ arbitrarily close to f on the required
side, as in RISES. In the sparse case cut also at the rises
so that $m_B=0$.

Take five successive differences at fixed anchors in nested
pasts as in [CUBES §6](CUBES.md#6-iterating-the-estimate).
Use equal prefixes of length $\lfloor\lambda N\rfloor$ at
every anchor, with
$$
           \lambda=\sigma=4/7,\qquad \sigma=4(1-\lambda)/3 .
$$
After j differences the tuple $A_j$ gives the vector D of
signed carries on each earlier complete block, by reduction
modulo three on the past bits. At each letter there is at
most one active axis. A nonzero digit $d e_r$ specifies both
letters on the two faces normal to r. The signed digits are
$\pm1$ on T and $\pm2,\pm3,\pm5$ on R. A zero digit permits any
one common letter at all vertices.

In fact any remaining first member on a complete block B is
the base $x^0$ of a cube of original words $x^\omega$,
$\omega\in\{0,1\}^j$, with directions D. In particular
**every** vertex has the record $m(x^\omega)=m_B$.
This follows by induction. On forming the next pair, the old
cubes with the same directions on B become the two faces of
the next cube. The records hold on the new face as on the old
one. The signed difference of the two base words determines
the difference on every corresponding edge between the faces.

For fixed D sum over all choices of common letters at the
zero digits, without imposing the record, and define
$$
 U_B(D;v)=\sum_{(x^\omega)}
        v^{\,2\cdot 2^{-j}\sum_\omega m(x^\omega)} .
$$
If $b_B(D)$ counts the possible base words satisfying all
records, then
$$
 b_B(D)\le v^{-2m_B}U_B(D;v),\qquad
 b_B(D)\le\prod_{c\in B:D_c=0} a_c,\qquad a_R=3,\ a_T=2 .          \tag{3}
$$
For $v=0$ use $0^0=1$, with $m_B=0$ and the prefactor omitted.
At stage zero use the single-word sum $\sum_x v_0^{m(x)}$
with prefactor $v_0^{-m_B}$ as in RISES.

## 2. Entropy iteration and charges

For each letter take the numbers $y_{j,r,|d|}$ for $j=1,\ldots,4$
from the case's auxiliary rows in
[check_cube_rises.py](check_cube_rises.py), divided by 10000.
Each row runs over the j axes, with four entries $|d|=1,2,3,5$
per axis. Put $x_j=(y_{j-1},1,1,1,1)$, with $y_0$ empty.
Use the potential $\psi_j=\sigma\log x_{j,r,|d|}$ on active
letters and zero on inactive letters. Use weights
$$
\begin{array}{c|cc}
     &D_c=0 &D_c=d e_r\\\hline
 1\le j<5&1& x_{j,r,|d|}^2/y_{j,r,|d|}\\
 j=5&a_c^{19/50}&x_{5,r,|d|}
\end{array}
$$
rounded up to multiples of $10^{-5}$. Write $w_j(D_c)$ for
the resulting weight. Let $E_j$ bound the log per date, up to
bounded total error per block, of the fourth moment of
$$
                 W_B(D)=U_B(D;v_j)\prod_{c\in B}w_j(D_c).
$$
Here the moment sums the product weight over four independent
choices of D whose block carries sum to zero coordinatewise
modulo $3^{|B|}$, where length counts dates. The same bound
holds for any target residue by Cauchy on the two-copy sum
histogram. Indeed each sign flip on one direction simply
permutes vertices, preserving the weights. Let $E_0$ bound the
single-word sum in the same log convention.

For clarity, the arithmetic estimate of RISES (4) takes
the form
$$
    \frac{\mathsf H(A_j)}N+
             \sigma\,\mathbb E\langle\log W_B(D)\rangle
                   \le\frac{\sigma E_j}4+O(1/L_j)+o(1) .          \tag{4}
$$
Here brackets sum complete block charges over the current
$L_jN$ dates and divide by $L_jN$. This also follows directly
from [CUBES §5](CUBES.md#5-from-the-finite-group-to-the-calendar)
with moment power **two** for the two-copy difference
histogram, identical to the fourth moment here by symmetry.
It uses the classical Subspace Theorem through PROJECTED.
There are $o(N)$ blocks so errors bounded per block are
harmless. The positive weights on the actual support have
absolute logarithms bounded by a constant times block length.

Use the iteration of
[RISES §3](RISES.md#3-entropy-iteration) with (3) and (4).
The identity
$$
       2\mathsf H(A_j,X)=\mathsf H(A_j)+
               \mathsf H(P\mid A_j)+\mathsf H(A_{j+1},X)
$$
uses conditional resampling given the prefix P and $A_j$.
The conditional prefix count on a block is at most $b_B(D)$
by the cube invariant. The next potential on old axes is
fixed by $A_j$ and is zero on the new axis, so
$2\psi_j-\psi_{j+1}\le\sigma\log w_j$ there using the old
activity. Thus the same inequality as RISES (6) follows
from the first bound in (3), since $\lambda=\sigma$.

At stage five use **(1) of CUBES** on the remaining base
words for a fixed tuple, with restricted block alphabets of
size at most $b_B(D)$. This bounds $\mathsf H(X\mid A_5)/N$
by $0.7877\,\mathbb E\langle\log b_B(D)\rangle$ up to
arbitrarily small error. Apply the two parts of (3) with
coefficients $\sigma$ and $0.7877-\sigma$ respectively.
Since $0.7877-\sigma<(19/50)\sigma$, this gives RISES (7)
with the weights above. End errors and record averaging are
as in that proof, since there are five fixed stages and
incomplete blocks cost $O(\sqrt N)$ in log counts. The result is
$$
 \gamma d\le \frac{\sigma}2(E_0-f_0\log v_0)
   +\sigma\sum_{j=1}^5\frac{E_j-8 f_0\log v_j}{2^{3+j-1_{j=5}}}
   +\text{arbitrarily small error}.                              \tag{5}
$$
Terms involving the logs of zero tilts are omitted. In each
other case the tilts are on one side of one, so the selection
of $f_0$ gives (5) with f instead.

## 3. The endpoint transfer

On each letter the first and last bits are functions on the
cube. Use $2+2j$ labels for these functions. The first two
are the constant bits 0 and 1. For $1\le r\le j$, labels
$2r,2r+1$ mean $\omega_r,1-\omega_r$. Even when a letter
is active, one of its two endpoint bits may be constant.
For a transition from endpoint label e to label t define
$$
        q(e,t)=4\cdot2^{-j}\sum_\omega
                       1_{\{e(\omega)=0,\ t(\omega)=1\}} .
$$
This belongs to $\{0,1,2,4\}$, with value one on two
different nonconstant axes. Put $z_j=\sqrt{v_j}$. Its
edge factor is exactly $z_j^{q(e,t)}$ by §1.

A column C consists of the four independent letter choices.
Use its sum D of signed vector digits, product w of letter
weights and four initial and four final labels $s(C),e(C)$.
For a tuple of successor labels t let
$$
               T(e,t)=z_j^{\sum_{i=1}^4 q(e_i,t_i)}.
$$
As in [RISES §4](RISES.md#4-computing-the-pressure), on
a string U let $F_U(u,t)$ count the fourth moment with
the last edge to t included, and target residue $-b_Uu$
instead of zero. Here $b_U$ is the product of the binary
powers on U. Appending letter c gives
$$
 F_{Uc}(u,t)=
   \sum_{C:\, m_c\mid b_cu+D}
          w T(e(C),t)\,
        F_U\left((b_cu+D)/m_c,s(C)\right),                         \tag{6}
$$
with $(b_R,m_R)=(8,9)$ and $(b_T,m_T)=(4,3)$.
The initial entries are all one. The reduction in (6) follows
from the carry recursion $C_{Uc}=m_c C_U+b_U d_c$.

Let $t_*$ have four constant zero entries for $z_j<1$ and
four constant one entries otherwise. For every preceding
column, $t_*$ maximizes the extra terminal factor, which is
at least one there. The four single-copy weights with this
choice are identical and symmetric under all digit sign
reversals. Therefore
$$
                    F_U(u,t)\le F_U(0,t_*)                         \tag{7}
$$
by Cauchy on translates of the two-copy histogram. In
particular the central component bounds the desired moment
without the extra terminal edge.

Retain nonnegative u with $\sum_r u_r\le l_j$, where
$(l_1,\ldots,l_5)=(12,7,5,4,3)$. To transform a negative
coordinate to its absolute value, reverse that axis simultaneously
in the four input labels, swapping its labels $2r,2r+1$.
This is exact by the vertex symmetry, including the terminal
edge. If the sum of absolute values exceeds the cutoff use the
central component by (7). The resulting upper maps are positive
linear. The endpoint lists can be sorted since permuting the
four copies preserves (6) with the labels permuted accordingly.

The certificate computes the digit part of (6) using unordered
columns with their permutation multiplicities. For a fixed
multiset of end labels, before the outgoing edge their mass
is equally distributed among orderings by the same symmetry.
The edge step therefore takes the average over all 24 permutations
of the end labels against any fixed sorted list of successor
labels. To do this efficiently it pairs one end label at a
time to the next successor in order, using the multiplicity
of that end label in the remaining multiset. Each ordering
of the four indexed copies is counted exactly once.

The calculation shares a sum among all nonconstant target
labels. For $z_j=a/b$ write $c_r=a^r b^{4-r}$, and let
$q_x$ denote the current mass after including the multiplicity
of removing the previous label x. For a nonconstant target
label t the resulting sum is
$$
   c_2 q_0+c_0 q_1+c_1\sum_{x\ge2} q_x
        +(c_0-c_1)q_t+(c_2-c_1)q_{t'},
$$
where $t'$ is the other label on the same axis.
This is the expansion of $\sum_x c_{q(x,t)}q_x$ directly
from the definition of a rise. The script also checks this
identity coefficient by coefficient. Only the resulting
nonnegative sum is unpacked in the implementation.

## 4. Certificate and checks

Run with Python 3.10 or newer, assertions enabled.

~~~sh
python3 -B check_cube_rises.py
~~~

The default check uses up to four worker processes. Add
`--jobs 1` for a serial run of the same comparisons.
The script imports the return words and comparisons from
[check_period.py](check_period.py), the integer power rounding
of [check_projected.py](check_projected.py) and the letter and
single-word routines of [check_rises.py](check_rises.py). It
checks the rise formula by evaluating all endpoint pairs on
all vertices in each of the five dimensions. For one- and
two-letter words up to dimension three it compares the
unrounded central transfer with direct residue convolution.
Truncation is inactive on those tests since the total absolute
carry formed in one step from zero is at most two.

The three rows of $(10000v_0,1000z_1,\ldots,1000z_5)$ are
$$
 \begin{array}{rrrrrr}
  0&0&0&0&0&0\\
  681&318&242&207&203&224\\
  60598&1906&2236&2396&2327&1995
 \end{array}
$$
For $z_j=a/b$ in lowest terms the common denominator per
letter is $10^{20}\,24 b^{16}$. The edge step uses packed
integers, one field per carry vector. If the largest sum of
digit outputs over end labels at one vector is R, each field
throughout all four partial assignments is at most
$24 R\max(a,b)^{16}$. Indeed at most 24 assignments from
each starting multiset contribute to any intermediate entry.
The radix strictly exceeds this bound.

For faster integer computation the test may divide the output
by a power of two after each digit step or edge step, rounding
each component **up** and remembering the total divisor.
Thus the computed
entries times the divisor bound the exact unscaled entries
above. Use the computed vector after the long return from ones
as the comparison vector V. Start the pressure bound with the
first actual long return, so the output from ones there is
bounded by a fixed multiple of V even at zero entries. Test
both return words from V, restoring the remembered divisor and
the common denominators. Since the short return is a prefix
of the long one, both are read off a single run from V.
The comparison checks every component including zeros. As in [PERIOD §3](PERIOD.md#3-return-words-and-pressure)
this proves the required per-block rates
$$
           E_j=(65-41\gamma)E_{j,12}+(12\gamma-19)E_{j,41}.
$$
The one-sided log rounding and rational endpoint tests in
RISES §5 then bound the intercept and slope in (5) separately.
The three bounds of (1) and both strict margins in (2) are
checked using integers and fractions. The arithmetic, entropy
and cycle arguments remain written proofs.
