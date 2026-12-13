# Projecting the two-copy carry differences

**PROPOSED written theorem, with integer certificate.**
For positive odd primitive cycles $2^{a_i}x_{i+1}=3x_i+1$,
$a_i\ge1$, denote the minimum by s and the least odd period by p.
Along a sequence with $s\to\infty$,
$$
 \boxed{\quad \#\{i:x_i\ge4s\}=o(p)
  \quad\Longrightarrow\quad \limsup\frac{\log p}{\log s}
                                                    <0.38344 .\quad} \tag{1}
$$
This improves the exponent $0.38887$ of [PERIOD](PERIOD.md).
It still leaves a gap to $1/3$. No lower bound on p in terms
of s is assumed in (1).

The key modification uses the collision argument from
[BALANCE](../tensor/BALANCE.md) in the setting of several
different anchored differences. After one Cauchy step, **one
piece out of k** suffices to bound the number of possible
lists of integer carries. This allows moments of order three
and four of the pair histogram for each piece, at different
parameters from the earlier fourth moment of a Fourier product.

## 1. A projection bound for weighted differences

Use [PERIOD §1](PERIOD.md#1-the-family-and-the-moments), with
binary logs, $\gamma=\log 3$ and $N=\lfloor\log_3 s\rfloor$.
Recall the family of $M\ge p2^{-o(N)}$ distinct paths on $LN$
dates for arbitrarily large fixed L, and the pair rule
$$
 2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)+w_i(X)-w_i(Y).
$$
The windings $b_i$ have bounded discrepancy from $\gamma$,
with boundedly many mechanical calendars and $o(N)$ marked
letters frozen. For each tuple of j anchored differences, take
a common past I of $LN$ dates with the anchors at most $CN$
dates to its right, where C is also fixed. As in
[PR 233, AXES §§2–3](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md),
each difference $H_r$ arises from two paths agreeing for
$\lfloor\lambda N\rfloor$ dates starting at anchor $t_r$,
$0<\lambda<1$. Thus
$$
 H_r=Q_r h_r,\qquad Q_r\asymp s^\lambda,\qquad |h_r|\ll s^{1-\lambda},
$$
with $Q_r$ the accumulated power of two on that prefix. The
anchors are fixed throughout this estimate and may be different.
The tuple determines every past signed bit difference by
reduction modulo three.

Suppose there is at most one nonzero signed carry on each letter
in I. For each letter type $c=R,T$, use any fixed positive weights
on the vector alphabet
$$
 0\ \text{of weight }w_{c,0},\qquad
 d e_r\ \text{of weight }w_{c,r}\quad (d\in D_c,\ 1\le r\le j),
$$
where $D_R=\{\pm2,\pm3,\pm5\}$ and $D_T=\{\pm1\}$.
Here e denotes a coordinate vector. Use one as the weight on
frozen letters. For any string on an interval U write $m_U=3^{|U|}$
for the modulus using its length in dates, $b_U$ for the
accumulated power of two and $C_U$ for its integer vector carry.
Thus
$$
                C_{UV}=m_V C_U+b_U C_V.
$$
All carries have magnitude $O(Nm_U)$ in each coordinate. Let
$P_U(d)$ count ordered pairs of such strings whose **integer**
carry difference is d, with product weights. Write $R_U(x)$ for
the same histogram taken modulo $m_U$.

Take an integer $k\ge2$. Suppose that on every regular stretch
U of a mechanical calendar
$$
 \log\sum_{x\bmod m_U} R_U(x)^k\le E|U|+O(1),                    \tag{2}
$$
with x ranging over j coordinates. Then
$$
 \boxed{\displaystyle
 \frac1N\log\sum_{\mathbf H}
   2^{N\sigma\overline{\log w}(I)}
       \le \frac{\sigma E}{2k}+O(1/L)+o(1),
        \qquad\sigma=\frac{2k(1-\lambda)}{k+1}.}                 \tag{3}
$$
The sum ranges over distinct tuples, with the tuple's actual
active axis or zero used on each letter. A letter is charged at
its first date.

First note that the same upper bound (2) holds for k residues
with any prescribed relative translations, by Hölder on the
k translates of $R_U$. For a concatenation, a prescription of
relative residues for the whole string first prescribes relative
residues in the newest stretch, since all binary powers are units.
Subtracting the chosen carries and dividing by the modulus of
that stretch gives the next prescription. Thus (2) applies over
our whole partition with additive error $o(N)$ for marks and a
bounded number of cuts. We may take cut letters as unrestricted
signed bits in each coordinate with bounded weights. This costs
a bounded factor per cut. The integer moment of $P_U$ is bounded
by the residue moment by positivity.

### Two groups and one prescribed piece

Take a window J in I consisting of $2k$ consecutive pieces of
length $\ell=\lfloor(1-\lambda)N/(k+1)\rfloor$ each. Leave at
least N dates after J in I. Split J into two groups A and B of
k pieces each. The gap $G_r$ from the end of J to $t_r$ has
length $T_r\ge N$. The tuple satisfies
$$
        b_{G_r}Q_r h_r\equiv F_r+3^{T_r}b_J^{-1}C_{J,r}
               \pmod{3^{T_r+|J|}},\qquad F_r=C_{G_r,r}.           \tag{4}
$$
In the product of these residue groups, majorize the weighted
count as in AXES §2 by a convolution at zero. Use triangular
weights $(1-|t|/R)_+$ on each $h_r,F_r$, with integer radii
twice fixed upper bounds on their magnitudes, of orders
$s^{1-\lambda}$ and $N3^{T_r}$ respectively. Push those
weights to the residues on the left of (4) after moving $F_r$
there. On A and B take the two measures summing weighted strings
at their negative contributions to the right of (4). Each
tuple appears with at least a fixed fraction of its weight, and
different tuples have different vectors of h's.

The auxiliary triangular weights have nonnegative transforms by
autocorrelation. Use Fourier inversion with the normalized sum
on the dual and apply Cauchy to the two group transforms against
this common positive weight. The square moment for group A counts
(4) with $C_J$ the difference between two strings on A, the
digits on B set to zero, and the same auxiliary weights. The
analogous assertion holds with the groups interchanged.

For a contributing term of the square moment on A, let $d_i$
be the vector of **integer** carry differences on piece i of A.
Fix $d_i$ for **one** i. We claim there are at most $2^{o(N)}$
possible lists of
$$
                   (\mathbf h,\mathbf F,(d_u)_{u\in A}).
                                                                    \tag{5}
$$
The bound is uniform over the prescribed value.

Indeed, work in one coordinate. Any witness to (4) in this
moment gives an integral trajectory
$$
          2^{b_i}y_{i+1}=3y_i+e_i
$$
from the start of J to the anchor, with final value $Q_rh_r$.
The errors on A are differences of the signed bits, and on B
they vanish. An arbitrary $F_r$ of size $O(N3^{T_r})$ in the gap
can be realized by errors $O(N)$. Choose the newest error in
$\{-1,0,1\}$ to match the residue modulo three after multiplying
by the appropriate power of two. Subtract and divide by three,
and continue until one date is left. At each step the magnitude
normalized by three to the remaining length increases by at most
a constant, so the first date can absorb the remaining integer.
The entire congruence gives integrality when working backwards,
since binary powers are units at three. Finally continue through
the prefix with zero errors using $Q_r\mid y_{t_r}$.

If two such witnesses have
$0<|h_r-h'_r|\le s^{1-\lambda-\epsilon}$ for some fixed small
$\epsilon>0$, subtract them. At the anchor the magnitude of
the difference is $\gg s^\lambda$ and $\ll s^{1-\epsilon}$.
Every state of the difference trajectory is nonzero, since all
multiplicative factors over intervals are bounded above and
below and accumulated errors are $O(N^2)$. Its initial magnitude
is at most $s^{1-\epsilon/2}$ for large s. On the prescribed
piece the difference of the integer carries vanishes. Replace
the errors of the difference trajectory there by zero, preserving
both endpoints. This gives integral intermediate states since
the initial state on the piece is divisible by its accumulated
power of two, by coprimality with three.

The resulting nonzero trajectory has zero errors on B, on
the prescribed piece, and on the prefix, a bounded union of
intervals of total length
$$
                (k+1)\ell+\lfloor\lambda N\rfloor=N+O(1).
$$
This contradicts
[PR 234, SHORT_BLOCKS §1](https://github.com/GettysburgResearch/collatz/blob/17d1dc737afc8eab95520fcb704542381b964528/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md)
using the classical rational Subspace Theorem. Explicitly the
full length n here is between N and a fixed multiple of N. Pass
to a subsequence with $N/n\to\theta>0$ and take the exponent
$\rho$ of that lemma strictly between $(1-\epsilon/2)\theta$
and $\theta$. Its error allowance may be any fixed positive
number less than $\theta-\rho$.

Spacing for every such $\epsilon$ leaves $2^{o(N)}$ possible
$h_r$. For given $h_r$, reading (4) from the newest interval
fixes $F_r$ modulo $3^{T_r}$, giving $O(N)$ integer choices.
Each successive $d_u$ in this coordinate is prescribed modulo
$3^\ell$ after later choices, with at most $O(N)$ lifts. Taking
products over the fixed number of coordinates proves (5).

### The projected moment

Discard the auxiliary weights, which are at most one, keeping
their supports. Hölder on (5), once for each piece of A, bounds
the square moment by
$$
 \sum_{\text{lists in (5)}}\prod_{i\in A}P_i(d_i)
      \le 2^{o(N)}\prod_{i\in A}
                   \left(\sum_d P_i(d)^k\right)^{1/k}
      \le 2^{\ell E+o(N)}.
$$
Indeed each individual projection has multiplicity $2^{o(N)}$
by (5). Group B satisfies the same bound. Cauchy now gives
$2^{\ell E+o(N)}$ for the original weighted window. Take the
geometric mean over windows and apply Hölder on tuples. Each
interior date is covered $2k\ell$ times, up to a bounded number
of cuts of its letter. The $O(N)$ boundary dates cost $O(N/L)$
in log weight, with constant independent of the gap lengths.
This proves (3).

## 2. Carry transfer for equal residues

For $v=(v_1,\ldots,v_k)$ with each $v_a\in\mathbb Z^j$, form
$$
       F_U(v)=\sum_{x\bmod m_U}\prod_{a=1}^k R_U(x+b_U v_a).
$$
Then $F_U(0)$ is the moment in (2), and $F_U(v)\le F_U(0)$
by Hölder. We may permute the k vectors, translate them all by
a common vector and reverse the sign on any one axis across
all k vectors. These symmetries preserve the count since each
vector letter admits independent sign changes on every axis.
Normalize so $v_1=0$.

For a regular letter c with binary power $b_c$ and modulus $m_c$,
$$
 F_{Uc}(v)=
  \sum_{\substack{d_1,\ldots,d_k\\b_cv_a+d_a\equiv d_1\bmod m_c\ \forall a}}
      \left(\prod_{a=1}^k P_c(d_a)\right)
       F_U\left(\left(\frac{b_cv_a+d_a-d_1}{m_c}\right)_{a=1}^k\right).
                                                                    \tag{6}
$$
For the last letter write the carry differences as $-d_a$,
using the symmetry of $P_c$. The k carries then have form
$m_c C_{U,a}-b_Ud_a$ for previous carry differences $C_{U,a}$.
The first copy prescribes $x\bmod m_c$, and after removing that
digit the translates on the earlier word are exactly those
of (6).

Keep representatives under the above symmetries for states with
$$
             \sum_{r=1}^j(\max_a v_{a,r}-\min_a v_{a,r})\le l_j,
 \qquad (l_1,\ldots,l_8)=(10,6,4,4,3,3,2,2).
$$
Apply (6) using the value at zero for every untracked successor,
and cap each output at the output at zero. The resulting positive
homogeneous, monotone maps preserve componentwise upper bounds.
Start at the all-ones vector corresponding to the empty string.
Use precisely the return-word test of
[PERIOD §3](PERIOD.md#3-return-words-and-pressure) with these new
maps. In particular the comparison vector is the image of ones
under the long return, the comparison is checked also on any zero
entries, and the first actual long return absorbs the initial
bounded part. This gives (2) with
$$
 E_j=(65-41\gamma)E_{j,12}+(12\gamma-19)E_{j,41},
$$
where the two upper log bounds are computed in
[check_projected.py](check_projected.py).

## 3. The eight stages

Use $\lambda=3/5$ and take $k_1=4$, $k_j=3$ for $2\le j\le8$.
The coefficients $\sigma_j$ from (3) are $16/25$ at the first
stage and $3/5$ thereafter. For each letter separately let
$y_j$ be row j of AUX in the certificate, divided by $10^5$,
with row zero empty. Let
$$
 x_j=(y_{j-1},1),\qquad
 \psi_j(0)=0,\qquad \psi_j(r)=\lambda\log x_{j,r}\quad (r>0).
$$
For $j<8$ take the weights
$$
 w_{c,j,0}=a_c^{\lambda/\sigma_j},\qquad
 w_{c,j,r}=(x_{j,r}^2/y_{j,r})^{\lambda/\sigma_j}\quad(r>0),
$$
where $a_R=3,a_T=2$. At stage eight use
$$
 w_{c,8,0}=v_c^{7/(15\sigma_8)},\qquad
 w_{c,8,r}=x_{8,r}\quad(r>0)
$$
with $v_R=5746/1000,v_T=3215/1000$ from AXES (3). Round all
weights up to multiples of $10^{-5}$. They satisfy
$$
\begin{aligned}
 2\psi_j(r)+\lambda(\log a_c)1_{r=0}-\psi_{j+1}(r)
       &\le \sigma_j\log w_{c,j,r} & (j<8),\\
 \psi_8(r)+(7/15)(\log v_c)1_{r=0}
       &\le \sigma_8\log w_{c,8,r}.
\end{aligned}
$$
Apply the nested equal-prefix Cauchy proof of
[PERIOD §4](PERIOD.md#4-adjusted-parameters-in-the-counting-proof)
using (3) as the joint estimate. The change of $\sigma_j$ is
local to (3). In detail, the sums on tuples with weights
$2^{N\bar\psi_j}$ times the number of remaining first members
have normalized log costs
$$
 d_8=\sigma_8 E_8/(2k_8),\qquad
 d_j=\sigma_j E_j/(4k_j)+d_{j+1}/2\quad(j<8).
$$
The last stage uses the original AXES (3) on unused letters
only. At every previous stage the prefix count on unused
letters yields the term with $\log a_c$ above. The new axis
has charge zero at stage $j+1$, so insertion of its weight
and reciprocal into Cauchy gives the first inequality for
the tuple factor. The second Cauchy factor is the next stage
with one extra disjoint axis, since nonzero difference fixes
both original letters. The errors can be made arbitrarily small
as in AXES §3 by taking successively larger fixed lengths from
the innermost stage out.

A final application at the original family gives
$$
 \limsup\frac{\log p}{\log s}\le
 \frac1\gamma\left(
    \frac{\lambda}{2}\big((2-\gamma)\gamma+2\gamma-3\big)
     +\sum_{j=1}^8\frac{\sigma_j E_j}{k_j\,2^{2+j-1_{j=8}}}
             \right)<0.38344.
$$
The final strict comparison uses the rational endpoint test in
PERIOD §5. The larger of the two upper bounds is
$194475746927799/507187840000000$.

## 4. Reproducing the certificate

Run with Python 3.10 or newer and assertions enabled.

~~~sh
python3 -B check_projected.py
~~~

The script imports the calendar test, positive-map evaluation
and upper log routine of [check_period.py](check_period.py).
It uses exact integer powers for all weight comparisons and
restores the denominator $10^{5\cdot 2k_j}$ per letter map.
For both letters at every stage and three two-letter examples
at each of the first two stages, it checks the computed central
moment against direct residue convolution. The strict endpoint
test uses fractions. The decimal printed alongside each endpoint
is for convenience only.
