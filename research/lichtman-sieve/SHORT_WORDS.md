# Two short-word cutoffs for an inverse moment on the trit grid

**Proposed elementary theorem.** Both cutoffs use only the common
real and ternary offset of a finite gap word. No stationary real
density, natural density or quantitative arrival theorem is
assumed. The longer cutoff measures *all* failures of positive
Collatz and has exponentially summable upward variation. At the
shorter cutoff only escape remains in the limit. For the second
inverse moment the total shortfall below this latter limit is
summable over all depths, with an absolute bound. We do not prove
that either limit vanishes.

The input and output residue correspondence is the one used in
[PR 237, TRIT §1](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TRIT.md)
for binary words and
[PR 229, Diagonal §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md)
for odd starts. The emphasis here is on the tilted positive moment
and one-sided regularity of its actual finite cutoff sums.
Compare [Signed mesh](SIGNED_MESH.md) for a signed divisibility
filter and [Harmonic](HARMONIC.md) for a calculation on the other
side of the offset.

## 1. A finite observable

For $j\ge1$ form all gap words $g_1,\ldots,g_j\ge1$, with
$t_i=\sum_{h=1}^i g_h$, $t=t_j$. Write
$$
 B=\sum_{i=1}^j3^{i-1}2^{t-t_i},\quad R=B/2^t,\quad
 0<y<2\cdot3^j,\quad y\ {\rm odd},\qquad
                   2^t y\equiv B\pmod {3^j}.
$$
Use the unique such y, before making any comparison with the real R.
For $s>1$ let the letters be independent with
$\Pr_s(g)=(2^s-1)2^{-sg}$. Define
$$
\begin{aligned}
 P_j(s)&=\left(\frac{3^s}{2^s-1}\right)^j
             \mathbb E_s[(y-R)^{-s}\mathbf1_{4t\le7j}],\\
 Q_j(s)&=\left(\frac{3^s}{2^s-1}\right)^j
             \mathbb E_s[(y-R)^{-s}\mathbf1_{2^t\le3^j}].
\end{aligned}
$$
The two word sums are finite. Their summands in the expanded
expectation after normalization are $(3^j/(2^t y-B))^s$.
We prove $y>R$ below. In particular $P_j(2)$ uses rational
arithmetic with positive weights. The prefactor there is $3^j$.

Let $F$ be the positive odd integers never reaching one under
$Sx=(3x+1)/2^{v_2(3x+1)}$, and $D$ those tending to infinity.
Let $Z_A(s)=\sum_{x\in A}x^{-s}$, with empty sum zero. Then
$$
                 P_j(s)\to Z_F(s),\qquad Q_j(s)\to Z_D(s).        \tag{1}
$$
Consequently $P_j-Q_j$ detects exactly the starts reaching
nonstandard cycles in the limit. For **any** $s_j\to\infty$,
$$
 P_j(s_j)^{1/s_j}\to 1/\min F,\qquad
 Q_j(s_j)^{1/s_j}\to 1/\min D,                                   \tag{2}
$$
using zero on the right for empty sets.

Here are one-sided estimates without any stopping-time bound.
Set $\theta=2^{7/4}/(10/3)>1$ and
$L_j(s)=\sum_{n>\theta^j}n^{-s}$ over positive integers n.
$$
 \boxed{\begin{aligned}
     Z_F(s)&\le P_j(s)+L_j(s),\\
     P_{j+1}(s)&\le P_j(s)+L_j(s),\\
     \sum_{j\ge1}(Z_D(2)-Q_j(2))_+&\ll1 .
 \end{aligned}}                                                   \tag{3}
$$
In fact $P_j(s)+\sum_{i\ge j}L_i(s)$ is decreasing, with
an exponentially small added tail $O_s(\theta^{-(s-1)j})$.
The last bound in (3) holds for every s sufficiently close to
two, with a constant depending on s. The directions matter.
These estimates do not bound delays on trajectories that
eventually converge.

## 2. Decoding and the longer cutoff

Reverse the gaps on y by $p_0=y$, $p_i=(2^{g_i}p_{i-1}-1)/3$.
The congruence ensures each numerator is divisible by three,
by reducing modulo three and removing the first term successively.
Each output stays positive odd, since $2^{g_i}p_{i-1}-1$
is positive odd. Thus $x=p_j=(2^t y-B)/3^j$ is a positive
odd integer and $y>R$. Its first j odd gaps in forward order
are exactly $g_j,\ldots,g_1$, and $S^j x=y$.

For each word the possible positive odd endpoints are the progression
$y+2\cdot3^j\mathbb Z_{\ge0}$, hence its possible starts are
$x+2^{t+1}\mathbb Z_{\ge0}$. Also $x<2^{t+1}$ by minimality
of y in its class and $B>0$. Conversely any odd start whose
j gaps have sum $t=t_j(x)$ and with $x<2^{t+1}$ occurs in
the construction, since the other representatives all start
above this bound. In particular **every positive odd $x<2^{j+1}$**
is represented, and distinct words give distinct starts.
These observations identify each sum with a subseries of
$\sum_{x>0\ {\rm odd}}x^{-s}$ cut by the indicated clock.

Until reaching one all odd departures are from values at least
three. Thus, including the step into one,
$$
        2^{t_j(x)}S^j x\le(10/3)^j x.
$$
For $x\le\theta^j$ this gives the longer cutoff and the required
representative bound whenever the first j departures avoid one.
After arriving at one the excess $4t_j(x)-7j$ increases by one
per step. Hence for $x\le\theta^j$ membership cannot change
from absent at j to present at $j+1$. This proves the first two
lines in (3) and the first limit in (1) by dominated convergence.

As a finite implication, if $M^4 10000^j\le10368^j$ and
$P_j(s)<M^{-s}$, every positive integer at most M reaches one.
Indeed a failing odd part through M would itself supply a
term of at least $M^{-s}$, and $\theta^4=10368/10000$.
This certificate does not claim to be faster than forward testing.

## 3. The shorter cutoff

For any positive odd x put
$$
    U_j(x)=\prod_{i<j}\frac{3S^i x}{3S^i x+1},
    \qquad 2^{t_j(x)} S^j x =3^j x/U_j(x).
$$
On a bounded orbit $U_j(x)\to0$, so the shorter cutoff
$S^j x\ge x/U_j(x)$ eventually fails. On an escaping orbit
all states are distinct and $U_j(x)\ge c>0$ for an absolute c
by the elementary estimate below. Thus eventually the shorter
cutoff holds. Together with the representative bound this proves
the second limit in (1).

For clarity, use the shortcut $T(2v)=v,\ T(2v+1)=3v+2$.
On a simple escaping path all states are distinct and all
same-length forward images are distinct. In an octave
$2^k\le z<2^{k+1}$ count its states by the number q of odd
departures in the next k shortcut steps. Every k-bit parity
word occurs once on this full octave by induction, since
adding $2^r$ keeps r parities and flips the next one. Hence
$q>3k/5$ holds for at most $3^k/2^{3k/5}$ starts by summing
$2^q$. For $q\le3k/5$, every image is bounded above by
$2\cdot3^{3k/5}+(3/2)^k$, by summing the geometric majorant for
the successive additive corrections. Distinctness gives at most
that many such starts on the path. With
$$
          \delta=1-\log_2\max(3/2^{3/5},\,3^{3/5},\,3/2)>0,
$$
the number through Y is $O(Y^{1-\delta})$, uniformly in the path.
Thus the sum of reciprocals on the path is bounded by an
absolute constant by summing octaves. Since
$-\log U_j(x)\le\sum_{i<j}(3S^i x)^{-1}$, the stated lower
bound follows. This is the same octave mechanism as in the
[cutoff determinant](https://github.com/GettysburgResearch/collatz/blob/ed57295628b82c0c13f7120d83f627d3d4ee3bf2/research/dual-trace-20261213/README.md).

For $x\in D$ every missed shorter test has either $x\ge2^{j+1}$
or $S^jx<x/c$. The number of such j is
$O(1+\log x+x^{1-\delta})$, uniformly. Sum against $x^{-s}$
for $s>2-\delta$ and discard any surplus from nonescaping
starts. This proves the last assertion of (3).

Finally each fixed positive odd x has eventually constant
membership in the two word sums. For any fixed positive M
the contribution of $x>M$ to the power $1/s_j$ has upper limit
at most $1/M$ by comparison with the integer power sum.
For a nonempty limiting set include its minimum and take M
through all smaller candidates. For the empty set take $M\to\infty$.
This proves (2) without a restriction relating $s_j$ to j.

## 4. Two nested cutoffs with exponential upper errors

The same longer word list admits an additional test that selects
escape with **the same exponential one-sided error** as for $P_j$.
Keep only its terms with
$$
                  16B\le15\cdot2^t y,\quad\text{or}\quad
                           R\le15y/16.                           \tag{4}
$$
Write $V_j(s)$ for this smaller sum. Then
$$
 \boxed{\begin{aligned}
  V_j(s)&\longrightarrow Z_D(s),\\
  Z_D(s)&\le V_j(s)+L_j(s),\\
  V_{j+1}(s)&\le V_j(s)+L_j(s).
 \end{aligned}}                                                   \tag{5}
$$
In particular $V_j+\sum_{i\ge j}L_i$ decreases to the escape
mass. Both tests in (5) and (3) now have a decreasing envelope.
Only the simple octave argument is needed if one replaces $15/16$
in (4) by $1-2^{-200}$. The proof of the sharper constant uses
the small integer certificate [check_survival.py](check_survival.py)
in §5.

Indeed $(y-R)/y=U_j(x)$. On every escape $U_j(x)\ge1/16$ at
every j, as proved next. Along any path this product is
decreasing, and on bounded paths it tends to zero. Thus (5)
follows exactly as in §2, including the no-return assertion.
For the weaker elementary constant, the three bases in the
definition of $\delta$ in §3 are all below $2\cdot99/100$, as
is seen by taking fifth powers. The sum of reciprocals is at
most $4\sum_{k\ge0}(.99)^k=400$. Use $\log 2>2/3$.

## 5. A quantitative loss bound on a simple path

We bound the sum of reciprocals of *odd* states on a finite or
infinite simple shortcut path, taking just the states at least
$2^{20}$. First consider an
infinite simple path. We account for the missing images at the
end of a finite path below.

Partition the states at least $2^{20}$ by
$$
      a2^h\le z<(a+1)2^h,\qquad
          8\le a\le15,\quad h\ge17 .
$$
Among the odd z in this interval the number with q odd departures
in the next h dates is $\binom{h-1}{q-1}$. The affine expression
for the image puts it in
$$
          [a3^q,(a+1)3^q+(3/2)^h).
$$
It is a ternary unit because the first departure is odd.
Every interval of integral length M with integral endpoints,
right endpoint excluded, contains at most $2\lfloor M/3\rfloor+2$
units. As images are distinct, the count of odd path states
at this pair $(a,h)$ is at most
$$
 B_h=\sum_{q=1}^h\min\left\{
    \binom{h-1}{q-1},
    2\left\lfloor \frac{3^q+\lceil(3/2)^h\rceil}{3}\right\rfloor+2
                                    \right\}.                    \tag{6}
$$
An upper bound for the reciprocal sum is thus
$$
                 \left(\sum_{a=8}^{15}1/a\right)
                      \sum_{h\ge17}2^{-h}B_h.
$$
The first factor is below one. Through $h=900$ the product
is less than $8.150446$ by exact rational calculation in
[the certificate](check_survival.py).

For $h>900$ use $r=99/100$. In the part $q>3h/5$ the sum
in (6) is at most $3^h2^{-3h/5}$. For smaller q the second
bound summed over q costs at most
$3^{3h/5}+h(3/2)^h$ by the geometric sum, absorbing the rounding
in the second term. Hence $2^{-h}B_h\le4r^h$. Indeed
$3^5<2^8 r^5$, $3^3<2^5 r^5$, and $h(3/4)^h\le r^h$ holds at
901 and persists by the ratio test. The remaining contribution
is less than $0.046706$.

For a finite simple path, in the group indexed by h only use
states with at least h subsequent steps on the path in (6).
The remaining states, across all eight a at this h, are at most
h in number. Their additional reciprocal sum over all h is at
most $\sum_{h\ge17} h/(8\cdot 2^h)<0.000035$.
Thus in either case the reciprocal sum is less than
$207/25<12\log2$, using the first two terms of
$\log2=2\operatorname{atanh}(1/3)$ for the last strict inequality.

The same certificate follows each odd integer from 3 to $2^{20}-1$
until its first smaller odd value. The maximum number of odd steps
needed is 115. By induction all these values converge, so an
escaping trajectory lies above that range. The logarithmic loss
on all its odd departures satisfies
$$
           -\log U_j(x)
              \le \tfrac13\sum_{i<j}(S^ix)^{-1}
                < 4\log2 .
$$
This proves the bound in (4).


## 6. A finite certificate for a nonstandard cycle

Let G consist of one and the odd states, including endpoints,
on the first-smaller paths in §5. It is finite and forward
invariant under S, and every element reaches one. In particular
it contains all positive odd values below $2^{20}$.

For any word in the longer list the pair of comparisons
$$
                     y\notin G,\qquad 16B>15\cdot2^t y            \tag{7}
$$
**certifies an actual nonstandard cycle**. Indeed all the odd
states on the path through y lie outside G. If the shortcut
path up to y were simple, the finite-path bound in §5 would
give $U_j(x)>1/16$, contrary to (7). Thus there was a repetition,
and the endpoint y itself is periodic. Its cycle excludes one.
Conversely every odd start entering a nonstandard cycle eventually
supplies such a word at all large depths, since its product
tends to zero. This witness uses only the two comparisons after
the finite preparatory calculation of G. We have no word passing
(7).

For example form two partial sums $A_j,C_j$ with weight
$(3^j/(2^t y-B))^s$ from the longer list. In both require
$y\notin G$ and $x=(2^t y-B)/3^j\le\theta^j$. Use (4) for
$A_j$ and the strict opposite inequality for $C_j$.
Put $H_j=\sum_{x>\theta^j,\ x\ {\rm odd}}x^{-s}$. Then
$$
 \begin{aligned}
       C_j &\nearrow Z_{F\setminus D}(s),\\
       A_j+H_j &\searrow Z_D(s),\\
       A_j+C_j+H_j &\searrow Z_F(s).
 \end{aligned}
$$
Indeed, below the growing cutoff every odd x still outside G
at depth j appears in the longer list by §2. Entry to G is
irreversible, and (7) persists since it certifies a nonstandard
cycle and the product continues to decrease. Unseen x above
the cutoff are charged in full by $H_j$. Taking limits for each
x and then using summability proves all three limits. These
envelopes can also be implemented by subtracting the known small
odd-power sum from the full odd-power sum for $H_j$. No
quantitative upper bound on how long a path can stay unresolved
is obtained here.

## 7. A common clock bound for a whole family of cycles

The same estimate at a higher floor gives a constraint on the
**sum of periods**. Let A be any set of positive integers with
$T(A)\subseteq A$ and T injective on A. Then
$$
  \boxed{\displaystyle
   \sum_{\substack{x\in A,\ x\ {\rm odd}\\x\ge2^{68}}}
          \log_2\!\left(1+\frac1{3x}\right)<1.}                   \tag{8}
$$
In particular one may take the union of every periodic orbit and
one escaping ray from each escaping component, simultaneously.
Choose the least start of each such component, for instance.
Rays that have no common trajectory point are disjoint also
after every step.

For (8), each power of T is injective on A. Thus the proof of
(6) holds unchanged, starting the h sum at 65. The rational
calculation in [check_survival.py](check_survival.py) gives a
reciprocal sum below $2.027721$ through 900, plus a tail below
$0.046706$. Even adding the finite-path allowance of $0.000035$
gives a sum less than
$$
            3(2/3+2/81+2/1215)<3\log2.
$$
Use $\log(1+1/(3x))\le1/(3x)$. This proves (8), and also
gives $U_j>1/2$ on any simple segment with all odd departures
at least $2^{68}$.

Now choose any nonempty finite family of distinct positive
cycles all of whose odd points are at least $2^{68}$. Let
$q_i,n_i$ be their respective odd counts and primitive shortcut
periods. Multiplying the actual step ratios around each cycle,
then taking base-two logarithms, gives
$$
  0<\sum_i(n_i-q_i\log_2 3)<1,\qquad
  \boxed{\displaystyle
                \sum_i n_i=\left\lceil\log_2 3\sum_i q_i
                                             \right\rceil.}      \tag{9}
$$
Thus the individual ceilings add with no extra unit on any
finite subfamily. For example at most one such cycle can have
$\{q_i\log_2 3\}\le1/2$. Even if there are infinitely many, the
sum of their positive defects is strictly below one by (8).

The floor-qualified results above require no external
computational verification. If one takes the
[published verification of Bařina](https://doi.org/10.1007/s11227-025-07337-0)
through $2^{71}$ as an external input, every nonstandard
positive cycle and every escaping ray satisfies this floor.
Then one may also replace $15/16$ by $1/2$ in (4)–(5), using
$R\le y/2$. We did not replay that verification. The smaller
finite computation in §5 is independent of it.
