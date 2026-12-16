# Uniform tails at successive return indices for the cap-five chain

**Proposed theorem.** Let $U=\mathbb Z_3^\times$. At $x\in U$ choose
uniformly among the legal edges
$$
       I_e(x)=(2^ex-1)/3\in U,\qquad 1\le e\le5 .
$$
Write $X_t$ for the chain in odd steps. The start $x$ in the theorem
is any positive odd integer prime to three. Put
$$
  L=1+\log(13(x+1)),\qquad d_t=v_3(13X_t-1),\qquad
  \Phi(u)=\log(u+2)\log\log(u+3).
$$
For a fixed unit cylinder $D$ let $T_0=0$ and
$T_j=\min\{s>T_{j-1}:X_s\in D\}$, so that the first waiting time
is counted even if $x\notin D$. Put
$H_t=\min\{l\ge1:X_{t+l}\in D\}$. For all $u\ge1$,
$$
 \boxed{
 \begin{aligned}
    \sup_{t\ge0}\Pr_x\big(\max_{t\le s\le t+uL}d_s\ge uL\big)
                   &\le C e^{-c\Phi(u)},\\
    \sup_{t\ge0}\Pr_x(H_t\ge uL)
     +\sup_{j\ge1}\Pr_x(T_j-T_{j-1}\ge uL)
                   &\le C_D e^{-c_D\Phi(u)} .
 \end{aligned}}                                                  \tag{1}
$$
All constants are positive. In particular every fixed positive
moment of each successive complete return length is bounded
uniformly in its index by $C_{D,p}L^p$. The same moment conclusion
holds for the two physical clocks since each odd edge costs at most
six classical steps. The estimates concern the original law with
no conditioning of the decisions.

[Lyapunov Weaver, paper 129][W129] proves all finite moments for
the first hit and first return at the logarithmic source scale.
[Paper 133][W133] develops the signed rational clock and fractional
return estimates. [Paper 134][W134] already proves bounded
**averaged** $11/10$ moments for complete returns to
$2+3\mathbb Z_3$ and almost sure Haar occupation. Here we seek
bounds on each index, all finite orders and every cylinder.
The source-cancellation strategy is related to these papers.
The change is to run a signed arithmetic estimate on the entire
difference of two histories, restarting at its last zero. It
permits counting possible deep arrivals in full intervals of times
even when the initial source for that interval is unrestricted.

## 1. Decisions and the height of a sparse path

The legal rows at $1,2,4,5,7,8\bmod9$ are respectively
$$
         (2,4),\quad(1,3),\quad(2),\quad(3,5),\quad(4),\quad(1,5).
$$
A departure with two choices is called a decision. The only
infinite forced path is the fixed point $p_*=1/13$. Indeed an
edge from class 4 reaches $2\bmod3$, a decision state. In class 7
we have $d\ge2$ and the forced four decreases $d$ by one. A
decision state has $d\le1$. In particular any segment with $B$
decisions has at most $2B+1$ edges other than four, since every
forced two except a possible terminal one is followed by a
decision. A positive integer path consists entirely of positive
odd integers and never visits $p_*$.

The next lemma is stated for dyadic rationals, with
$h(a/b)=\log\max(|a|,b)$ in lowest terms, $b>0$.

**Signed estimate.** Let $F_0,\ldots,F_n\in
\mathbb Z[1/2]\setminus\{0\}$ satisfy
$$
  3F_{i+1}=2^{e_i}F_i+u_i,\qquad 1\le e_i\le5,
  \qquad u_i\in\mathbb Z[1/2] .
$$
Assume at most $b\ge1$ dates have $(e_i,u_i)\ne(4,0)$.
For some fixed $C_0$ and $L_0\ge1$ suppose that
$h(F_0)\le L_0+C_0 b$ and $h(u_i)\le C_0 b$. Then
$$
         1+n+v_3(F_n)
             \le C L_0\exp\left(\frac{C b}{\log(b+2)}\right)       \tag{2}
$$
with $C$ depending only on $C_0$. The corrections may have either
sign and vary with the two histories.

### 1.1. Separated binary orders on sparse scales

Set $S_i=\sum_{j<i}e_j=4i+O(b)$ and
$$
       W_i=3^i2^{-S_i}F_i=F_0+\sum_{j<i} z_j,
       \qquad z_j=3^j2^{-S_{j+1}}u_j .
$$
Then $v_3(W_i)\ge i$ and $\log|W_i|\le C(L_0+b)$ by a geometric
series of ratio $3/16$. The dyadic denominators have log at most
$4i\log2+C(L_0+b)$, giving
$$
     -4i-C(L_0+b)\le v_2(W_i)\le C(L_0+b),\qquad
     v_3(W_i)\le C(i+L_0+b).                                     \tag{3}
$$
All these estimates use the nonvanishing of $F_i$.

We claim that for fixed $b,L_0$ and integer $k\ge1$, at most
$\exp(C_1 k)$ powers $R$ of eight with
$A^{2k}(L_0+b)\le R\le n$ can have at most $k$ nonzero $z_j$ in
$[R/8,R)$. Here $A$ is a sufficiently large absolute constant
once $C_0$ is fixed. The estimate is uniform in $b,L_0$.
We use [Evertse–Ferretti, Theorem 3.1][EF] in the form detailed
in [Calendar §4](CALENDAR.md).

Choose an integer $a\in[R/8,R/4]$ followed by a gap with
$z_j=0$ for $a\le j<a+R/(16(k+1))$. Such a gap exists among the
at most $k+1$ empty runs in $[R/8,R/4)$ after removing at most
$k$ positions. Set $w_0=W_a$ and write
$$
                       W_R=w_0+\sum_{a\le i<R}z_i .               \tag{4}
$$
For any nonzero group sum $w_G$ of terms supported on $[s,t]$,
$d=t-s+1$, we have
$$
       w_G=3^s2^{-4t}A_G,\qquad
       0\ne A_G\in\mathbb Z[1/2],\qquad h(A_G)\le C_2(d+b).        \tag{5}
$$
Indeed after factoring, all dyadic denominators are bounded by
$2^{O(b)}$ and the individual real magnitudes by $\exp(O(d+b))$.
Thus $|v_2(w_G)+4t|\le C_3(d+b)$.

Set $\Delta=R/A^k\ge L_0+b$. Begin with singleton nonzero terms
on the right of (4) after $w_0$. Whenever consecutive surviving
groups $G,H$ have $v_2(w_G)\le v_2(w_H)+\Delta$, replace them by
their sum on the enclosing interval, deleting it if zero. At such
a merge,
$$
            4(t_H-t_G)\le C_3(d_G+d_H+2b)+\Delta .
$$
Thus every final width is at most $C_4^k\Delta$, even with deleted
groups. By (3) and the initial empty gap, the binary order of
$w_0$ exceeds that of the first surviving group by more than
$\Delta$, taking $A$ large. All other consecutive gaps also exceed
$\Delta$. Renumber the surviving coordinates from zero, giving a
vector $w$ with $r\le k+1$ entries.

### 1.2. The three places and the count of scales

Use coordinate forms at two and infinity. At three replace the first
coordinate by the sum of all coordinates. The following are upper
bounds $b_{iv}$ on the log magnitudes of these forms at $w$, for
a fixed large $C_5$:
$$
\begin{array}{c|ccc}
       &2&3&\infty\\ \hline
  0    &4a\log2+C_5(L_0+b)&-R\log3&C_5(L_0+b)\\
  G    &4t\log2+C_5(d+b)&-s\log3&
                         s\log3-4t\log2+C_5(d+b).
\end{array}
$$
At three this uses (4), (5). The sum of all bounds is at most
$-R\log(3/2)+O(L_0+b+kb+\sum_G d_G)\le-c_1R$, since $4a\le R$
and $A$ was taken large.

Write $H=\prod_v\|w\|_v$ for the rational projective height using
maximum norms and $|p|_p=1/p$. Since the entries are dyadic,
$l_{iv}=\min(0,b_{iv}-\log\|w\|_v)$ at our three places satisfy
$$
                 \sum l_{iv}\le-r\log H-c_1R .                   \tag{6}
$$
These are upper bounds for the normalized log magnitudes of the
forms, including the nonarchimedean sum. In particular $r=1$ is
impossible. The denominator and real bounds give
$\log H\le C_6R$, and the binary gap gives
$\log H\ge\Delta\log2$. The arrays $l_{iv}$ have initial size
and total variation $O(R)$ at each place. This follows from the
ordered endpoints, $\sum(d+b)=O(R)$ over the surviving groups,
and the local norm bounds $|\log\|w\|_v|=O(R)$ from (3) and (5).

For the mesh put $a_{iv}=\lfloor 6r(-l_{iv})/(c_1R)\rfloor$ and
$B'=\sum a_{iv}$. The integers have initial size and variation
$O(r)$, hence admit $\exp(O(r))$ arrays by counting signs and
magnitudes of increments. Equation (6) gives
$c_1 RB'/(6r)\ge r\log H+c_1R/2$. For fixed sufficiently small
$\epsilon>0$ the normalized form values are therefore at most
$H^{-(r+\epsilon)a_{iv}/B'}$. These systems have unit determinants,
form heights one and at most $r+1$ distinct forms.
The lower height estimate ensures $H>r^{r/\epsilon}$ by increasing
$A$. The cited theorem covers the vectors of each array by
$\exp(O(r))$ proper linear subspaces.

In one such subspace we cannot have $r$ vectors from powers $R_j$
increasing by ratios above $C_7 A^k$. Take their determinant.
The binary orders in a row have magnitude $O(R_j)$ and gaps
greater than $R_j/A^k$. In a minimum-order determinant term the
last row must use the column of smallest order, since the sum of
the earlier row ranges is smaller than this gap. Repeat on the
remaining columns to obtain a unique minimum, giving a nonzero
determinant. Partition the exponents of eight into $O(k)$ residue
classes giving the required ratios. Each subspace contributes
$O(kr)$ scales and the claim follows.

If $D'=n/(L_0+b)$ is large, take $k=\lfloor c_2\log\log D'\rfloor$
for small $c_2>0$ and powers of eight between
$\sqrt{n(L_0+b)}$ and $n$. All are above the cutoff and there are
$\gg\log D'$ such powers. All but at most $(\log D')^{1/2}$ have
more than $k$ corrections in disjoint blocks. Thus
$b\gg\log D'\log\log D'$. Inverting, absorbing the factor $L_0+b$
into $C L_0\exp(Cb/\log(b+2))$, and using (3) proves (2).

## 2. Comparing entire histories from a common source

Write $D_i=13X_i-1$. On a path with departure labels $e_i$,
$$
               3D_{i+1}=2^{e_i}D_i+2^{e_i}-16.                   \tag{7}
$$
On a path from a positive odd integer, (2) with $F_i=D_i$ gives
$$
          1+t+d_t\le L G(B),\qquad
          G(B)=C\exp\left(\frac{C(B+1)}{\log(B+2)}\right),        \tag{8}
$$
where $B$ is the decision count before $t$. This use parallels
[paper 129][W129].

Now take two legal paths $w,v$ of the same length $t$ from any
common ternary unit, each with at most $B$ decisions. Superscripts
denote the two paths. Set
$$
       \Delta_i=S_i^w-S_i^v,\qquad
       F_i=D_i^w-2^{\Delta_i}D_i^v .
$$
Here $S_i$ is the sum of the first $i$ labels and
$|\Delta_i|=O(B+1)$ by the bound on non-four edges. Since $F_0=0$,
the recurrence
$$
  3F_{i+1}=2^{e_i^w}F_i+
     (2^{e_i^w}-16)-2^{\Delta_{i+1}}(2^{e_i^v}-16)                 \tag{9}
$$
gives rational values with denominators supported at 2 and 3.
They lie in $\mathbb Z_3$ by legality, hence are dyadic. At most
$4B+2$ dates have an edge other than four in either path.
The correction heights are $O(B+1)$. If $F_t\ne0$, start after
the last zero of $F_i$. The new launch is a correction divided by
three of height $O(B+1)$, so (2) gives, enlarging $G$,
$$
                       v_3(F_t)\le G(B).                         \tag{10}
$$
This estimate has no dependence on the common source or on $t$.

For a fixed total $S_t^w=S_t^v$, $F_t=0$ implies identical paths.
Indeed $X_t=(2^{S_t}X_0-C_t)/3^t$ with $C_0=0$ and
$C_{i+1}=2^{e_i}C_i+3^i$. Equality gives equal offsets. For
$i\ge1$ the integer $C_i$ is odd, so $v_2(C_{i+1}-3^i)=e_i$.
This recovers all labels except the first, determined by the total.

Fix a sufficiently small $c_3>0$ and set
$R(k)=\lfloor c_3\Phi(k)\rfloor$. We use $k$ large enough that
$G(R(k))<k/2$. Two consequences are important.

* At fixed time $t$, among words with at most $b\le R(k)$ decisions
  from any common source and ending in a prescribed class modulo
  $3^k$, there are at most $C(b+1)$ words. At equal total, (10)
  forces $F_t=0$. All totals are $4t+O(b+1)$.
* Consider all lengths in any interval of width at most $k/3$.
  Count words ending **immediately after a decision**, with
  $d_t\ge k$ and at most $b\le R(k)$ decisions. There are still
  at most $C(b+1)$ words from a common source. Pad all to the
  largest length by forced fours. The depth stays at least $2k/3$.
  The first argument applies to equal padded totals by (10).
  Padding is injective because each original word ends at its last
  decision, whose date is specified by the padded trajectory.

Each word with exactly $a$ decisions has probability $2^{-a}$.
These two counting bounds use actual probabilities without any
assumption on the law of the current source.

## 3. A moving window at a deterministic date

Fix a finite horizon $N$. For integer $k\ge1$ put
$$
  f_N(k)=\max_{0\le t\le N}\Pr_x
    \big(\max_{t\le s\le\min(t+k,N)} d_s\ge k\big).
$$
This is zero for $k$ sufficiently large depending on $x,N$ by
finiteness. Write $u=k/L$ and suppose $u$ large. Abbreviate
$r=R(k)$. At the first crossing in that window, say date $s$,
either $s=t$ or the last edge was a decision, since a forced edge
cannot increase the depth to $k$.

If there have been $a<r$ decisions since date zero through the
arrival, then $a>R(u)$ by (8). Apply the two counting bounds of §2
at $t$ and on the interval after $t$, subdividing into a bounded
number of intervals of width at most $k/3$. The total probability
of such a first crossing is at most
$$
      C\sum_{a>R(u)}(a+1)2^{-a}\le C'\exp(-c_4\Phi(u)).           \tag{11}
$$

Otherwise let $h$ be the date of the $r$-th most recent decision
before $s$, and put $J=r k^2$. If $s-h\le J$, take the union over
possible $s,h$. For each fixed pair, conditioning at $h$, the
first counting bound gives at most $C(r+1)2^{-r}$ probability
of an arrival at depth at least $k$ with exactly $r$ decisions in
$[h,s)$. This conditioning is at a fixed date, with no claim that
the backwards choice of $h$ is a stopping time. The union costs at
most $(k+1)J$ pairs, giving $O(\exp(-c_5\Phi(k)))$.

If $s-h>J$, the preceding $J$ departures contain fewer than $r$
decisions, so some consecutive run of forced edges has length at
least $k^2/2$. Its first state has depth at least
$k'=\lfloor k^2/3\rfloor$ by the row table. The date of that state
lies in $[t-J,t+k]$. A union bound over the dates gives
$$
             f_N(k)\le C_8 e^{-c_6\Phi(u)}
                       + C_8 r k^2 f_N(k').                     \tag{12}
$$
Since $k'/L\ge uk/4$, for large $u$ we have
$$
             \Phi(k'/L)-\Phi(u)\gg \log k\log\log u.
$$
For any fixed $0<c_7<c_6$ the factor $C_8 r k^2$ times the
exponential of $-c_7$ times this difference is at most $1/2$
once $u$ is large. Downward induction from the finite cutoff of
$f_N$ gives $f_N(k)\ll\exp(-c_7\Phi(k/L))$. Removing $N$ and
rounding $k$ up proves the first assertion of (1).

## 4. Hitting and each successive complete return

A fixed target $D$ admits a uniform geometric tail in the number
of decisions up to its first positive hit from any integer source.
Indeed [paper 126, Theorem 1][W126] gives a bounded length to the
target from every decision state, since its depth is at most one.
If the initial state is already in $D$, take one edge first for
a positive hit. Each attempted bounded route from a decision state
succeeds with probability at least $2^{-M_D}$ where $M_D$ bounds
its length. All intervening forced runs are finite from integers.
Reattempt in groups of $M_D+1$ decisions, as in
[paper 129, §7][W129]. In particular all successive visits exist
almost surely. Conditional on any starting history, the decision
count before a hit has a fixed positive exponential moment bounded
by a constant depending only on $D$.

For $H_t$ take $q=\lfloor\Phi(u)\rfloor$. The probability of
more than $q$ decisions before the hit is $O_D(e^{-c_D q})$.
Otherwise $H_t\ge uL$ requires a consecutive forced run of length
at least $uL/(3(q+1))$ within the first $\lceil uL\rceil$ edges,
for large $u$. Cover these dates by $O(q+1)$ deterministic windows
of length $\lceil uL/(4(q+1))\rceil$. The first assertion of (1)
bounds the probability by $O_D(e^{-c'_D\Phi(u)})$ since
$\Phi(u/(4(q+1)))\asymp \Phi(u)$. This proves the second bound
at deterministic dates.

For the remaining assertion let $W_j=T_j-T_{j-1}$. If $p_*\in D$,
a state of depth at least the precision of $D$ is in $D$ already.
Other states have a uniformly bounded length to a decision. The
bounded routes therefore give a geometric tail in elapsed time
for a first positive visit, uniformly from every integer state.
This includes all the $W_j$ by conditioning.

Suppose $p_*\notin D$, whose precision is $m$. From any point of
$D$ the initial forced run has length at most $m$. Thus among
$r$ consecutive completed intervals starting at visits to $D$,
at least $\lfloor r/(m+1)\rfloor$ decisions occur, since more
than $m$ successive intervals without any decision are impossible.
In the other direction, the conditional exponential moment bound
above shows that the probability of more than $K_D r$ decisions
in any fixed list of at most $r+1$ consecutive intervals is
$O_D(e^{-c_D r})$, choosing $K_D$ sufficiently large. This uses
conditional expectations successively and includes the initial
waiting interval if present.

Set $r=\lfloor a_D\Phi(u)\rfloor$ with $a_D>0$ sufficiently
small, $k=\lceil uL\rceil$ and
$k_0=\lfloor uL/(8 K_D r)\rfloor$. For all large $u$ we have
$$
                K_D r\le R(k_0),\qquad G(K_D r)<u .
$$
Indeed $\Phi(u/(9K_Dr))\sim\Phi(u)$, and the exponent in $G(K_D r)$
can be made smaller than $\tfrac12\log u$ by reducing $a_D$.

For $j\le r+1$, an event $W_j\ge k$ forces more than $K_D r$
decisions through $T_j$ by (8), so is covered by the preceding
tail. For $j>r+1$ use the $r$ preceding intervals and the current
one. Discard the same event of too many decisions. Also split off
the event that one of the preceding $r$ intervals has length at
least $u^2 L$. In the remaining case condition at $T_{j-r-1}$,
the start of those $r$ preceding intervals.

If $W_j\ge k$, within its first $k$ edges some decision leads
immediately to depth at least $k_0$. Indeed the initial forced
run is bounded by $m$, and the remaining forced edges are divided
among at most $K_D r$ runs following decisions. A run of length
at least $k_0+1$ suffices by the table. This arrival occurs within
$r u^2L+k$ edges of the conditioning date. It uses between
$\lfloor r/(m+1)\rfloor$ and $K_D r$ decisions from that date.
By the second counting bound of §2, subdividing this time range
into $O_D(1+r^2 u)$ intervals of width at most $k_0/3$, its
conditional probability is bounded by
$$
           C_D(1+r^2u)(1+K_D r)2^{-\lfloor r/(m+1)\rfloor}
                    \ll_D e^{-c'_D\Phi(u)} .                    \tag{13}
$$
The count is uniform in the actual state at the conditioning date.
Only the inclusion in the counted event was used, so there is no
conditioning on future interval lengths.

For $g_N(u)=\max_{1\le j\le N}\Pr_x(W_j\ge uL)$ this gives
$$
             g_N(u)\le C_D e^{-c_D\Phi(u)}+r g_N(u^2).
$$
For each finite $N$, $g_N(v)\ll_{x,N,D}v^{-1}$ as $v\to\infty$.
For example, the total decision count through $T_N$ has a positive
exponential moment by the conditional bound, and (8) then gives
finite mean for $T_N$. Iterating at $u,u^2,u^4,\ldots$ makes the
last remainder vanish, since the accumulated factors are at most
$\exp(O_D(j^2+j\log(2+\Phi(u))))$ at iteration $j$. The other
terms sum to $O_D(e^{-c''_D\Phi(u)})$ since
$\Phi(u^{2^j})\gg 2^j\Phi(u)$ for large $u$. The resulting estimate
is uniform in $N$, proving (1).

## 5. A consequence for individual terminal trit classes

For every fixed $0<\eta<1$ there are $c_\eta,C_\eta>0$ such that
$$
      \sup_{t\ge L k^\eta}\ \sup_{y\bmod3^k}
       \Pr_x(X_t\equiv y\bmod3^k)
       \le C_\eta\exp(-c_\eta\Phi(k))
              \qquad (k\ge L).                                 \tag{14}
$$
Indeed the total number of decisions by such a $t$ is at least
$r=\lfloor c'_\eta\Phi(k)\rfloor$ by (8), with $c'_\eta$
sufficiently small. Require also $r\le R(k)$. Use the last $r$
decisions as in §3. If the earliest of them is within $r k^2$
steps of $t$, the fixed-time count of §2 at the specified residue
gives a bound $C(r+1)r k^2 2^{-r}$. Otherwise there is a depth
at least $\lfloor k^2/3\rfloor$ in that preceding window. Bound
its probability by the first part of (1) at each of at most
$r k^2+1$ dates, using $k^2/L\ge k$. This proves (14).

The rate in (14) is far from the Haar mass of a class, of order
$3^{-k}$. Neither these tails nor the prior occupation theorem
gives convergence of the law at a specified single time to Haar
from each integer. There is also no descent conclusion.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12
[W126]: https://rstation.ai/problems/collatz/papers/126
[W129]: https://rstation.ai/problems/collatz/papers/129
[W133]: https://rstation.ai/problems/collatz/papers/133
[W134]: https://rstation.ai/problems/collatz/papers/134
