# A quantitative two-track inequality for actual odd trajectories

**PROPOSED written theorem.** Compare two sequences of positive odd
integers
\[
        2^{a_t}X_{t+1}=3X_t+1,\qquad 2^{b_t}Y_{t+1}=3Y_t+1
                   \qquad (a_t,b_t\ge1).
\]
Use base-two logs and put $\gamma=\log 3$, $\beta=\gamma-1$.
In the first n dates require distinct pre-states on each track
separately, and $X_t\ne Y_t$ at aligned dates. For every $k\ge1$ the
following configuration occurs on **at most $2^{2^{100k}}$ dyadic
scales** $2^j\le n<2^{j+1}$ in total, allowing arbitrary changes of
both starts and all other data.
\[
 \log(X_0+1)+\log(Y_0+1)\le n/8,\qquad
                  \#\{0\le t<n:a_t\ne b_t\}<k.                      \tag{1}
\]
This is a count of exceptional scales, with no location bound.
In particular it gives an explicit lower bound at **every length**
after summing over disjoint windows. The multiplier over a single
logarithm grows like the third iterated logarithm of the length.

The proof adapts the two bases from
[PR 229, BINARY_BASES](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/BINARY_BASES.md).
We use the interval theorem as in [SPANS](../section/SPANS.md),
but the exceptional subspace need not be defined by vanishing
subsums here. We will descend through that subspace. Separated
powers of two preserve the rank needed at every descent step.

Our external input EF is Evertse and Ferretti,
[*A further improvement of the quantitative Subspace Theorem*](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf),
Annals of Mathematics 177 (2013), specifically Theorem 2.3 with
(2.4)–(2.24), and Proposition 17.5 as applied to (2.21).

## 1. Blocks and binary shifts

Suppose (1) holds. Split at the end of each disagreeing departure,
with a final cut at n if needed. Write $0=t_0<\cdots<t_s=n$ for
the cuts, $s\le k$. Put $L_i=t_i-t_{i-1}$ and
\[
 A_i=\sum_{t<t_i}a_t,\qquad B_i=\sum_{t<t_i}b_t,\qquad
 \Delta_i=A_{i-1}-B_{i-1}.
\]
Thus $A_0=B_0=0$. The two block equations are
\[
 \begin{split}
  2^{A_i-A_{i-1}}X_{t_i}&=3^{L_i}X_{t_{i-1}}+C_i,\\
  2^{B_i-B_{i-1}}Y_{t_i}&=3^{L_i}Y_{t_{i-1}}+C_i.
 \end{split}                                                       \tag{2}
\]
Carries agree because they use only the internal valuations before
the last departure. If $R_i^X=A_i-A_{i-1}-L_i$ then
$0<C_i\le2^{R_i^X}3^{L_i}$ by bounding the binary prefix at j
by $j+R_i^X$ and summing the geometric series. The same holds on
Y with $R_i^Y$. Both total clocks are at most $3n$ by $3x+1\le4x$.
More precisely
\[
   \log X_n+\sum_i R_i^X
         =\log X_0+\beta n+\sum_{t<n}\log(1+1/(3X_t)),              \tag{3}
\]
and likewise on Y. The two correction sums together are at most
$2(1+\log n)$ by distinctness.

Take
\[
 D=2k64^k,\qquad F=2^{20D^2},\qquad n\ge2^{100D^5}.
\]
Smaller scales will be counted at the end. We need an integer
$\ell$ with $1\le\ell\le F^{D^2}$ and a nonempty set
$U\subset[0,384kn]$ of at most $64^k$ integer shifts. Distinct
members must be at distance more than $F\ell$. Write $m=|U|$ and
\[
 P_i=\{(u,v)\in U^2: |u+\Delta_i-v|\le2\ell\},
 \qquad m_i=|P_i|.
\]
Each $P_i$ is a partial matching. We require
\[
                         \sum_i L_i m_i\ge (63/64)mn.              \tag{4}
\]

Here is the construction. Use all tuples $0\le e_i<64$ and take the
multiset of $192kn+\sum_i e_i\Delta_i$, which lies in the stated
interval. Among $\ell=F^j$, $0\le j\le D^2$, one has no pair distance
in $(\ell,F\ell]$, since there are fewer than $D^2$ pairs. Distance
at most $\ell$ is therefore an equivalence relation. Replace each
class by a representative with its full multiplicity. For each
positive integer r let $U_r$ consist of the representatives of
multiplicity at least r. For a fixed i, incrementing $e_i$ matches
$63/64$ of the tuples to distinct tuples. Every such edge goes between
representatives satisfying the defining inequality of $P_i$.
The edges between two representatives are bounded in number by the
smaller multiplicity. This minimum is exactly the number of levels r
at which that representative pair is counted. Summing the level
counts with weights $L_i$, and using $\sum_r |U_r|=64^s$, proves
(4) at some nonempty level. Use that level for U.

## 2. An integer column and its low-height restrictions

Use a column W with $d_0=2ms\le D$ coordinates, namely
\[
 W^X_{i,u}=2^{u+A_i}3^{n-t_i}X_{t_i},\qquad
 W^Y_{i,u}=2^{u+B_i}3^{n-t_i}Y_{t_i}
                \qquad(1\le i\le s,\ u\in U).                     \tag{5}
\]
We work in successive rational coordinate charts of the form
\[
                     Pz=qW,\qquad z\in\mathbb Z^d,\qquad
                          1\le d\le d_0,                           \tag{6}
\]
where P is a $d_0$ by d integer matrix of rank d and $q\ge1$ is an
integer. Initially $P=I$, $q=1$, $z=W$. In a descent of depth j,
starting at zero, we maintain
\[
 \log\max(1,q,\max|P_{ab}|)\le H_j:=2^{4D(j+1)}\ell,\qquad j<D.    \tag{7}
\]
An ambient form f is used as the integer form $fP$ on z, with
value $q f(W)$. In addition to coordinate forms use their differences
and the following paired differences.

For $(u,v)\in P_i$, let $a=u+A_{i-1}$, $b=v+B_{i-1}$, $c=\max(a,b)$.
Use the form
\[
          f(W)=2^{c-a}W^X_{i,u}-2^{c-b}W^Y_{i,v}
                =2^c 3^{n-t_{i-1}}(X_{t_{i-1}}-Y_{t_{i-1}}).       \tag{8}
\]
The equality follows from (2). Its two coefficients have absolute
value at most $2^{2\ell}$. For each fixed i **all $m_i$ forms in
(8) remain independent** after applying P.

Indeed, coefficients of each restricted form are bounded by
$2^{2H_j}$ by (7). Any dependence gives an integer relation with
nonzero coefficients of magnitude at most $2^{3D H_j}$, taking
signed minors on a minimal dependent subfamily and omitting zero
coefficients. This includes a zero row with coefficient one.
Evaluating at z and cancelling the common nonzero factor in (8)
would give a relation of those sizes between powers $2^c$.
Distinct exponents differ by more than $(F-4)\ell>3D H_j$ since
the u's are distinct and each c lies between a and $a+2\ell$.
Divide by the smallest power in the relation and reduce modulo
the ratio to the next one. Its first coefficient would vanish.
A one-term relation is already impossible.

## 3. The estimates at the three places

All spaces here are spans of rows after restriction by P. Write
$V_i$ for the span of coordinate rows of blocks i through s,
$q_i=\dim V_{i-1}-\dim V_i$ for $2\le i\le s$, and
$\lambda_i=\gamma(n-t_{i-1})$. In particular $\dim V_1=d$.

At infinity and two use the **same** basis. Start with a basis of
$V_s$ chosen among the terminal rows. To extend $V_i$ to $V_{i-1}$
use $q_i$ rows among the differences at fixed shift and track
between block i and block $i-1$. These suffice by subtraction.
For example,
\[
             W^X_{i,u}-W^X_{i-1,u}
                    =2^{u+A_{i-1}}3^{n-t_i} C_i .
\]
Use the displayed binary power for the two-adic valuation lower
bound, and the entire integer for the real height, including q.
Terminal rows are handled the same way. Consequently the sum of
the upper bounds on the logs of absolute values at these two places
is at most
\[
  d\log q+\sum_{i=2}^s q_i\lambda_i+
   m\left(\log X_n+\log Y_n+\sum_i(R_i^X+R_i^Y)\right).             \tag{9}
\]
Each excess has been charged at most m times per track, and we
overestimate by including the first block.

At three scan $i=1,\ldots,s$. Offer all coordinate rows of blocks
strictly before i and all differences (8) from block i. Keep rows
greedily whenever independent of those retained so far. At this
stage all offered rows have values divisible by $3^{n-t_{i-1}}$.
The earlier coordinates project onto $V_1/V_i$, while the $m_i$
differences are independent in $V_i$. Thus by stage i the number
of retained rows is at least
$\sum_{j=2}^i q_j+m_i$. Complete if necessary by further coordinate
rows. Each row retained at stage j saves $\lambda_j$ bits, hence
the lower bound on total savings by summation is
\[
            \sum_{i=2}^s q_i\lambda_i+\gamma\sum_i L_i m_i.         \tag{10}
\]
Use just the indicated savings as negative upper log bounds at
three, and zero for the completion.

Subtracting (10) from (9) and using (1), (3), (4) gives sum of
upper log bounds at the three places at most
\[
 d\log q+m\big(n/8+2(1+\log n)
                    +(2\beta-63\gamma/64)n\big)\ \le\ -mn/5.        \tag{11}
\]
Here $63\gamma/64-2\beta>3/8$ by $\gamma<8/5$, and
$D H_j+2(1+\log n)<n/100$ by our size choices.
Independence, equal carries and the paired nonzero evaluations are
all used before any application of EF.

## 4. Descending through the exceptional subspace

For $d=1$ the bases at infinity and two consist of the same nonzero
integer coefficient times z, and at three another nonzero integer
coefficient times z. The product formula for the nonzero integer z
gives a lower log bound $-4H_j$ for this product over the three
places. This contradicts (11). Now assume $d\ge2$.

Use EF over the rationals with its dimension parameter equal to d,
with the three listed bases and with the coordinate basis at every
other place. There are at most $4d$ different forms, so take
$R=4D$. At infinity, two and three divide each indicated upper log
bound by n and round **up** to the nearest multiple of $1/(100D)$,
calling the result $w_{iv}$ for row i and place v. Elsewhere put
zero. By (5), the shift range, the clock bounds and (7), each
$|w_{iv}|\le16D$. For instance the largest ambient state log is
at most $(384k+8)n$ since each state grows by at most one bit
per step. The rounding costs at most $3d/(100D)$, so
$S=\sum_{i,v}w_{iv}\le-1/8$. Put
\[
 \bar w_v=d^{-1}\sum_i w_{iv},\qquad
 c_{iv}=(w_{iv}-\bar w_v)/(128D),\qquad
 Q=2^{128Dn},\qquad \delta=1/(4096D^2).
\]
The weights sum to zero at each place, and the sum of the maxima
is at most $96D/(128D)$. Thus EF (2.4)–(2.10) hold. The twisted
height in EF (2.13) is at most $2^{nS/d}\le2^{-n/(8D)}$ since z
is integral at the other places.

Every determinant of d forms has absolute value at most
$2^{3D H_j}$ by the coefficient bounds, and each local basis
determinant is a nonzero integer. Thus in EF (2.11)–(2.12)
\[
           \Delta_{\mathcal L}\ge2^{-6D H_j},\qquad
           \mathcal H_{\mathcal L}\le 2^{3D H_j}.
\]
Only two and three can reduce the first product. In particular the
twisted height is at most $\Delta_{\mathcal L}^{1/d}Q^{-\delta}$.
Also $Q>\max(\mathcal H_{\mathcal L}^{1/R},d^{1/\delta})$ by
$n\ge2^{100D^5}$.

For any fixed system of forms and weights there are now two
possibilities.

* If z is outside the proper subspace T of EF (2.21), Theorem 2.3
  puts Q in one of at most
  $1+10^5 4^d d^{10}\delta^{-2}\ln(3\delta^{-1}R)$ intervals
  $[Q_i,Q_i^\omega)$ with $\omega=\delta^{-1}\ln(3R)$.
  Each such interval meets at most $2+\log\omega$ dyadic n-scales.
* Otherwise T is defined over the rationals and has dimension
  $1\le d'<d$. Its Euclidean height by EF Proposition 17.5 is at
  most $2^{3H_j4^D}$, since each form has Euclidean height at most
  $2^{3H_j}$. In particular primitive integral Plücker coordinates
  of T have absolute values at most $2^{3H_j4^D}$. Choose a fixed
  nonzero minor in this description. Projection onto its $d'$
  coordinates gives a subtuple $z'$ of z. By the ratios of minors
  there is an integer matrix B of rank $d'$ and integer $b>0$,
  both bounded entrywise by $2^{3H_j4^D}$, such that $Bz'=bz$.
  Use $(PB,qb,z')$ as the new data in (6). Since
  \[
             H_j+\log D+3H_j4^D\le H_{j+1},
  \]
  (7) persists. Rechoose the bases from §3 in this new chart.
  In particular one need not inherit the ranks of the previous
  bases, as (8) is still independent for each i by its separation.

The descent has depth less than D. A nonzero point cannot descend
into the zero space. Thus every configuration ends in the interval
case.

## 5. Counting systems

All counts here are upper bounds. The size $D=2k64^k$ is fixed
before counting scales. There are at most D initial dimensions.
At any step the current chart can be taken as determined by earlier
choices, since T is unique and one can always use the first
nonzero minor in a fixed order. To specify the next three bases it
suffices to give their ambient forms, before multiplying by the
current matrix. Each entry is zero or $\pm2^e$ with
$0\le e\le2F^{D^2}$. Thus there are at most $2^{22D^4}$ choices
per entry and at most $3D^2$ entries. The rounded weights require
at most $3D$ numbers, each with at most $1+3200D^2$ choices.
The other bases and weights are fixed. Allowing for the length
of the chain and the initial dimension, at most $2^{100D^7}$
systems are encountered. This count does not enumerate all
possible integral charts by height, which would give a much
larger bound.

For each system the interval count times the scale count per
interval is below $2^{D^2}$ by the displayed formulas and $D\ge128$.
Adding the $100D^5$ initial scales costs little. In total there
are at most
\[
               2^{200D^8}\ \le\ 2^{2^{100k}}
\]
scales supporting (1). No simultaneous theorem in unbounded
dimension was used.

## 6. Consequences and limits

For two tracks as above through N dates, put
\[
 H=\lceil\log(1+\max(X_0,Y_0))\rceil,\qquad
 J=\#\{j\in\mathbb Z_{\ge0}:H\le32^j,\quad32^{j+1}\le N\}.
\]
On each window $[U,32U)$, $U=32^j$ as counted here, the two starting
log costs sum to at most $2H+2\beta U\le31U/8$ by
$X_{i+1}+1\le(3/2)(X_i+1)$ and its analogue. The lengths $31U$ lie
on different dyadic scales. Hence for every $k\ge1$,
\[
         \#\{t<N:a_t\ne b_t\}\ \ge\ k(J-2^{2^{100k}}).               \tag{12}
\]
For sufficiently large J, taking
$k=\lfloor(\log\log J)/200\rfloor$ gives a lower bound
$J\log\log J/800$. This works with arbitrary displacement between
two pieces of the same orbit, and even with **unrelated starts**.
For a small displacement [PIECES](PIECES.md) gives a stronger rate
by exploiting literal periodicity.

On a primitive ordinary cycle of odd period p take $X_i=x_i$ and
$Y_i=x_{i+h}$ at any proper shift. Start at a minimum, put
$A_*=\max a_i$, and let $K=\#\{i<p:a_i\ne a_{i+h}\}$. A second
application of the clock identity bounds H in (12) by
\[
                          H=O(\log p+K A_*).                        \tag{13}
\]
Indeed the differences $d_i=\log Y_i-\log X_i$ sum to zero and
\[
 \sum_{i<p}|d_{i+1}-d_i|
      \le\sum_{i<p}|a_i-a_{i+h}|+2(1+\log p).
\]
The minimum has $O(\log p)$ bits by the finite irrationality exponent
used in [SPACING §3](SPACING.md#transferring-counts-without-dividing-by-the-multiplier).
This proves (13), even with $K A_*$ replaced by the actual sum
of absolute valuation differences.

For instance, if $A_*\le p^{1-\epsilon}$ for fixed $\epsilon>0$,
then **every** proper shift satisfies
\[
                  K\gg_\epsilon\log p\ \log\log\log p.              \tag{14}
\]
For $K\le p^{\epsilon/2}$ this follows from (12) and (13), while
larger K suffice directly. In particular, along any sequence with
$K=O(\log p)$ there must be at least one individual difference
$|a_i-a_{i+h}|\ge p^{1-o(1)}$ in addition to the arithmetic spacing
restriction in [SPACING](SPACING.md). More generally, (12) forces
a large opposing bit length at every cyclic start when the count
is small. Neither (12) nor (14) excludes cycles with many scattered
disagreements. The case of large individual jumps and arbitrarily
chosen displacements remains open beyond these restrictions.

## 7. Finite checks

[Lift.lean](Lift.lean) verifies the choice of a common weighted
level given the multiplicity bounds in §1, and exclusion of bounded
integer relations among the separated power evaluations in §2.
[test_lift.py](test_lift.py) builds actual finite odd paths by
inversion and recomputes the paired evaluations and greedy rank
estimates, both on all coordinates and after imposing equal-carry
linear relations. Small boxes and distances in the tests exercise
the identities. The descent, EF input, full size estimates and
asymptotic applications remain written arguments.
