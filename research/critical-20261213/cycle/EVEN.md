# Positive frequency of even valuations

**PROPOSED, ineffective.** Use the positive odd iteration
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. For every sufficiently
large $p$, on any path of $p$ distinct states,
$$
 \boxed{\quad
 \max\bigg(\#\{0\le i<p:x_i>p^{2.001}\},
           \#\{0\le i<p:2\mid a_i\}\bigg)>10^{-11}p .
 \quad}                                                        \tag{1}
$$
Here the even valuation class includes $2,4,6,\ldots$.
In particular every escape satisfying $x_i=O(i^\alpha)$ with
$\alpha<2.001$ must use this class with positive lower density,
also on the late intervals $[p,2p)$. This also applies to an
entire large primitive cycle subject to the indicated height
condition. It leaves high orbits open.

We count in the **forward shortcut parity word**. An odd valuation
is a 1 followed by an even number of zeros. Thus away from marks
the tokens are $1$ and $00$, with unrestricted repetitions.
We use the rational Subspace Theorem and the six-piece argument
of [DENSITY](DENSITY.md) with the roles of 2 and 3 exchanged.

## 1. Counting low launches

Write $T(z)=z/2$ on even $z$ and $(3z+1)/2$ on odd $z$.
For large $H$, put
$$
 \gamma=\log_2 3,\quad \eta=10^{-4},\quad \tau=2^{-18},\qquad
 l=\lceil(\log_2 H)/4\rceil,\quad n=6l .
$$
Consider $n$ shortcut steps through distinct positive integers
$z_0,\ldots,z_n$ with
$$
           z_i\le H,\qquad z_i\ge z_0 2^{-\eta l}
                 \quad(0\le i\le n).                            \tag{2}
$$
Suppose the $n$ parity bits $w_i=z_i\bmod2$ can be read as
tokens $1,00$ and at most $\tau n$ marked single zeros.
We show that **at most $H^{.4995}$ distinct launches** $z_0$
are possible.

Set $k=\lceil\log_2 z_0\rceil$, $D=4l-k$,
$J_t=\sum_{0\le i<t}w_i$, and $h_t=\gamma J_t-t$. By (2)
and the harmonic sum for distinct positive integers,
$$
 h_t=\log_2(z_t/z_0)-\sum_{i<t,\,w_i=1}\log_2(1+1/(3z_i)),
 \qquad -\eta l-O(\log l)\le h_t\le D+1 .                     \tag{3}
$$
Freeze $k$ and the marks. Their positions cost at most
$2^{21\tau n}$ choices for large $n$ by the binomial bound.

The two laws used below have token probabilities $P=u/(u+v)$
for 1 and $Q=v/(u+v)$ for 00. At a mark take a single 0
deterministically. In the ordinary free state, choosing 00
emits 0 and puts the process in a state forcing one more 0
before returning to free. At a mark always emit 0 and reset
to free, which includes every allowed parsing. The cost in
negative binary log probability on any stretch of $m$ bits,
with $j$ ones, under one law is at most
$$
 m h_*-\lambda(\gamma j-m)+O(1),\qquad
 h_*=-\frac{\log_2 P}{\gamma}
      -\frac{1-1/\gamma}{2}\log_2 Q,\qquad
 \lambda=\frac{\log_2(P/\sqrt Q)}{\gamma}.
$$
Indeed there are at most $(m-j+1)/2$ choices of a 00 token.
Use subscripts $a,b$ for $(u,v)=(9,4),(17,6)$ respectively.
Both have $h_*<.65$, $0<\lambda<1$, and
$\lambda_b-\lambda_a>2/15$.

If $k\le3l$, read the first $3l$ bits with law $a$. By (3)
their cost is at most $(1.95+\eta)l+O(\log l)$. The parity
prefix determines $z_0$ modulo $2^{3l}$, hence exactly, so
this already suffices even with the marks. Suppose $k>3l$
from now on.

## 2. Projection and its cost

Use six pieces from $u=il$ to $v=(i+1)l$ for $0\le i<6$.
Freeze $J_u,J_v$, a minimizer $t$ of $h$ on $[u,v]$, $J_t$
and the two-state token data at the cut points, at polynomial
cost. Put
$$
 R_i=h_v-h_t,\quad F_i=h_u-h_t,\qquad
 C_i=\sum_{u\le j<v,\,w_j=1}2^{j-u}3^{J_v-J_{j+1}} .
$$
The recurrence gives
$$
 0\le C_i\le l2^l 2^{R_i},\qquad
 -z_0\equiv\sum_i2^{il}3^{-J_{(i+1)l}}C_i\pmod {2^{6l}} .
$$
Replace $C_5$ by its residue in $[0,2^l)$.
Consequently in bounding the ranges we may take
$S_i=R_i$ for $i<5$ and $S_5=0$.
Let $D'=D+\eta l+O(\log l)$ bound all $R_i$ using (3).
For $j<r$ define
$$
 Q_{jr}=\begin{cases}
 S_j & r=j+1,\\
 (S_j+S_r-D')_+ & r\ge j+2 .
 \end{cases}
$$

Reduce each summand to $[0,2^{6l})$, divide by $2^k$ and take
the floor. The total has boundedly many possibilities modulo
$2^{6l-k}$. In a collision of rounded sums on any group of three
pieces, fix the difference of the two $C_i$ on one piece.
The number of pairs of differences on the two remaining pieces
$j<r$ is at most $2^{Q_{jr}+4\eta l}$.

Here are the details of the dual projection argument. Otherwise
bin those two ranges into $\lceil 2^{Q_{jr}+3\eta l/2}\rceil$
and $\lceil2^{3\eta l/2}\rceil$ intervals respectively and subtract
collisions with distinct pairs in a common box. Undoing the
rounding yields
$$
 z+T_j+T_r\equiv0\pmod{2^{6l}},\quad z\in\mathbb Z,\quad |z|\ll 2^k,
 \qquad T_i=2^{il}3^{-J_{(i+1)l}}d_i,\qquad
 |d_i|\ll l2^l2^{S_i-\mathbf1_{i=j}Q_{jr}-3\eta l/2},
$$
where $d_i$ are differences of differences. Among the surviving
$T_i$ the 2-orders are below $6l$ and separated linearly if both
are present. Indeed $D<l$ gives $|d_i|\le 2^{2l-\eta l/2+O(\log l)}$,
and for piece 5 or the first of adjacent pieces the leading $2l$
can be replaced by $l$. In particular $z\ne0$.
Also $|T_i|\le2^{-\eta l/2+O(\log l)}$ by (3).
Use the rational Subspace Theorem on the nonzero coordinates
among $z,T_j,T_r$ after clearing powers of three. Take coordinate
forms at infinity and three and replace the $z$ form by the sum
at two. Their product is at most
$$
     2^{-6l}|z|\prod_{d_i\ne0}|d_i|\le2^{-2\eta l+O(\log l)}
$$
using $Q_{jr}\ge S_j+S_r-D'$ for two differences or $S_i\le D'$
for one. As in DENSITY, heights tend to infinity and are
$2^{O(l)}$. The forced fixed relation contradicts the ordinary
size ratios to $z$ or the separated 2-orders. This proves the claim.

We can choose two groups of three with
$$
              \frac16\sum_{\text{within-group pairs}}Q_{jr}
                        \le \frac2{15}\sum_i R_i .              \tag{4}
$$
Scale to $D'=1$ and try the even and odd groups. Their totals
of $S_i$ are $A\le3$ and $B\le2$, respectively, since $S_5=0$.
By DENSITY §4 the charges sum to at most
$\max(0,A-1,2A-3)+(B-1)_+$.
This is at most $.8(A+B)$ for $A\le2$ or $B\ge1$.
A violation requires $B<1$ and $A>2.5+2B/3$.
Then use groups $\{0,3,4\},\{1,2,5\}$. The only even-even
pair costs at most one, and each remaining charge is bounded
by the mass of an incident odd index. Hence the total is at most
$1+2B<.8(A+B)$, as required.

## 3. The moment estimate

Let $P_i(d)$ count ordered pairs of words in the frozen class
on piece $i$ with difference of $C_i$ equal to $d$. Let $M_i$
count marks on it. We claim
$$
 \sum_d P_i(d)^3\ll
 2^{1.996l+6\lambda_a F_i-6\lambda_b R_i+30 M_i}.               \tag{5}
$$
Use law $a$ before the minimum and law $b$ afterwards, including
for random copies that need not respect the frozen sums.
The actual words have the cost from §1 with changes of $h$
given by $-F_i,R_i$ on the two stretches. Modulo $2^l$ remove
the common factor $3^{J_v-J_u}$ from $C_i$. The resulting word
residues have the recursion
$$
                 X=3^{-w}(w+2X')
$$
for first bit $w$ and tail $X'$. Three equal pair differences
must agree modulo $2^l$ too.

We bound the probability of this agreement for six independent
copies by a constant times
$$
        2^{30M_i}\prod_{\text{bits in the piece}}\rho,\qquad
        \rho_a=.26880,\quad \rho_b=.28680 .
$$
The certificate [check_even.cpp](check_even.cpp) verifies
$6h_*+\log_2\rho<1.996$ in both cases. Dividing by the lower
bound on each actual sextuple's probability proves (5).

### The finite test

Group six coefficients into three signed pairs $(+3^e,-3^f)$,
starting with all exponents zero. Record exponents modulo four
for units modulo 16, and the free or forced state of each copy.
The two target differences of pair sums from the third pair
are recorded modulo 8. Common multiplication by a signed power
of three, swapping both entries of every pair when negating,
and reordering pairs give equivalent tests. Normalize the six
entries to the lexicographically first tuple, coding a forced
state by adding four to its exponent. Some entry must become
the first entry with exponent zero, so six choices of entry,
each followed by sorting the pairs, suffice.

For each legal six-bit choice, the recursion subtracts $w$ from
each exponent. Compute the two differences of the three pair
digit sums with these new signed coefficients, obtaining
$(a,b)$ modulo 16. Normalize the new tuple and write $f$ for
the inverse common multiplier and $p_i$ for the old index of
new pair $i$. For next targets $r_0,r_1$ modulo 8 set
$t_{p_0}=r_0,t_{p_1}=r_1,t_{p_2}=0$. The corresponding old
targets modulo 16 are
$$
            (a,b)+2 f(t_0-t_2,t_1-t_2)\pmod {16}.
$$
These 64 lifts are distinct. Every other target fails the
current bit. Thus it suffices to bound every lift modulo 16
of the recorded targets, starting from full 2-adic targets
and dividing by two after each successful step.

For each law the checker finds positive integer weights $V\le10^8$
such that for every row and every lift
$$
 \sum_{\text{surviving choices}}
          \Pr(\text{choice})V(\text{next state})
                  \le\rho V(\text{current state}).
$$
At a mark use $10^8$ in place of $\rho$, costing at most $2^{30}$
extra. Iteration in expectation gives the stated probability
bound, with constant loss when switching laws and removing weights.
All inequalities are checked directly in integers, including
the rates via $1/\gamma>41/65$. The unscaled sums are bounded
by $10^8\cdot 23^6$ by distinctness of the lifts. Compile with
`g++ -O3 -std=c++17 check_even.cpp -o check_even` and run
`./check_even`. Our replay gave 5806 rows, 67217 edges, 3674 lift
tables and passed at iterations 29 and 26 respectively.

## 4. Conclusion

Apply Hölder to the three histograms in each group and Cauchy
between the two groups as in DENSITY §4. The binary log count
is at most one sixth of the six moment exponents plus one sixth
of the six projection exponents, and the cost of the frozen data.
Since $\sum(R_i-F_i)=h_n\ge-\eta l-O(\log l)$, (4) is paid for
by the terms in (5) up to $\eta l+O(\log l)$. The resulting bound
$$
        (1.996+5\eta+26\cdot6\tau)l+O(\log l)
                         <.4995\cdot4l
$$
has a strict linear margin. This proves the claim about (2).

Now take $H=2p^{2.0015}$ and $N=40001n$. If both counts in
(1) were at most $10^{-11}p$, more than half the windows of
$N$ consecutive **odd steps** would have all odd states at most
$H/2$ and at most $\tau n/2$ even valuations. Indeed discard
the first $r=\lfloor.0005\log_2 p\rfloor$ windows. Each other
window meeting an odd state above $H/2$ has at least $r+1$
states above $p^{2.001}$ after extending $r$ places left,
since $x_{i+1}\le2x_i$. The charging ratio is at most
$(N+r+1)/(r+1)<10^9$ for large $p$. For windows with too many
even valuations the ratio is at most $2N/(\tau n)<3\cdot10^{10}$.

Every retained window contains at least $N$ shortcut steps,
all states at most $H$. These states are distinct, since equal
even states lead to the same next odd state, and within one
halving run they strictly decrease. Any $n$ consecutive
shortcut bits there admit the required parsing. Each even
valuation can contribute one unmatched zero, and at most two
additional marks suffice at the ends.

From the first state of each window move forward at most $n$
shortcut steps to a state smaller by a factor greater than
$2^{\eta l}$ whenever (2) fails. Fewer than 40000 moves are
possible by $\log_2 H\le4l$, leaving a launch with a full
$n$-window satisfying (2). On this single simple path each
launch is charged by at most $N+1$ initial windows, since
their starts are within $N$ shortcut dates. Hence there are
at least $p/(2(N+1))$ distinct launches, contradicting
$H^{.4995}=o(p/\log p)$. This proves (1).

Together with [THREE](THREE.md), if at most $10^{-12}p$ states
are above $p^{2.001}$, the three sizes occurring at least
$10^{-24}p$ times each can include 1 and an even integer. Indeed
at most $3\cdot10^{-12}p$ valuations exceed $10^{12}$ by the
telescoping bound there. Take the most frequent even size up to
that cutoff for d in THREE and apply its last pigeonhole step
to the sizes outside $\{1,d\}$.
