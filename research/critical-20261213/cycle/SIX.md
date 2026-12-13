# A six-copy bound through spread 4096/729

**Proposed written theorem, with integer certificate.** In the odd dynamics
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, put
$$
 \gamma=\log_2 3,\quad R=4096/729=5.61865\ldots,\quad
 \tau=2^{-16},\quad l=\lceil (\log_2 S+14)/(4\gamma)\rceil,\quad n=6l.
$$
For all sufficiently large real $S$ there are at most $S^{.4999}$
distinct positive odd starts with $x_0,x_n\in [S,RS]$ and at most
$\tau n$ exceptions to that interval among $x_0,\ldots,x_{n-1}$.
The proof uses the classical rational Subspace Theorem.

Consequently, with [CLOCK](CLOCK.md), in every sufficiently large
primitive cycle of $p$ distinct odd states with harmonic mean $X$,
**more than $p/262144$ dates lie outside $[S,RS]$** for every
$1\le S\le X^{1.0001}$. Take $S=s$, the minimum, to count states
above $Rs$. Indeed a failure gives more than $p/2$ admissible launches
by counting exceptional endpoints and applying Markov's inequality.
Then $S$ must grow by distinctness, but
$p/2\le S^{.4999}\le X^{.49994999}$ contradicts CLOCK.
The open-path argument of [BANDS](BANDS.md) applies with this
interval and exponent as well.

## 1. The alphabet

Use the folding and marking of BANDS §1 with this $n$ and interval.
Thus $c_i=2^{g_i}$ lifts $x_i$ to $Y_i=c_ix_i\in[4S,8S)$,
$2^{b_i}Y_{i+1}=3Y_i+c_i$, $b_i\in\{1,2\}$, and
$g_{i+1}\ge g_i+1-b_i$. Fixing marks and marked grades costs
at most $2^{24\tau n}$ choices by the same run count. We have
$x_i\ge S2^{-\tau n}$, so the sum of phase errors is
$O(n2^{\tau n}/S)$. As in BANDS, choose a phase $u$ giving
exactly the windings of the orbit with the mechanical calendar
$$
 f_i=\{u+i\gamma\},\qquad b_i=\lfloor f_i+\gamma\rfloor .
$$
The phase $f_i$ differs from $\log_2(Y_i/(4S))$ by at most the
total error in the ordinary interval metric, since the floors
match. Put
$$
 \beta=\log_2(R/4)=10-6\gamma=\{-6\gamma\},\qquad
 \alpha=\gamma-1>\beta .
$$
The finite calendars including tests $f_i<\beta$ have $O(n)$
possibilities by cutting at $\{-j\gamma\}$ through $n+6$.

Replace marked grades greater than two by two and all other marked
grades by one. For unmarked dates $g_i=0$ implies
$f_i\le\beta+O(n2^{\tau n}/S)<\alpha$. At most one date with
$g_i=0$ has $f_i\ge\beta$ among these, by the inverse polynomial
spacing in BANDS. Record that index or its absence, then change
its grade to one. The tag changes are identical within each group.
The resulting words on the $n$ departures satisfy
$$
 c_i'\in\{1,2,4\},\qquad c_i'=1\Rightarrow f_i<\beta,\qquad
 c_{i+1}'\ge 2^{1-b_i}c_i'.                                      \tag{1}
$$
Indeed an unmarked zero grade has preceding winding two when
there is a predecessor. On a winding one neither the original
grades nor their clipping to $[1,2]$ can decrease, and an unmarked
zero source retained as zero only weakens the requirement. On
winding two an output zero needs an input at most one, which the
replacements preserve.

## 2. A third moment, and two groups of three

For a word on an interval $W$ with local indices put
$$
 C_W=\sum_{i=0}^{|W|-1}3^{|W|-1-i}2^{\sum_{j<i} b_j}c'_i,\qquad
 P_W(d)=\#\{(w,v): C_W(w)-C_W(v)=d\}.
$$
Count all words satisfying (1) internally. We prove in §3 that
$$
                  \sum_d P_W(d)^3\ll 2^{3.1667|W|}.               \tag{2}
$$
This uses three ordered pairs of words. For the projection step
we specialize the balanced collision method of
[BALANCE](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/BALANCE.md).

Write $K=\sum_{i<n} b_i$, $L=\lceil\log_2(4S)\rceil$.
Split into six pieces of length $l$. For piece $i=0,\ldots,5$
let $B_i=\sum_{j<il}b_j$, $r_i=(i+1)l$ and $C_i$ its numerator.
As in BANDS, the word specifies the launch and within each group
the residues
$$
           \sum_i V_i \pmod{2^K},\qquad
 V_i=[-2^{B_i}3^{-r_i} C_i]_{2^K}
$$
lie on one translated arc of length at most $2^L$. Thus
$U_i=\lfloor V_i/2^L\rfloor$ have boundedly many possible totals
modulo $2^{K-L}$. By Cauchy on the two groups of three pieces
the number giving a fixed total is at most the geometric mean
of the collision counts of the two group sums.

In a group collision let $d_i$ be the three differences of integer
numerators. **Fixing any one of them leaves at most $2^{o(l)}$
choices for the other two.** Indeed, subtract any two such
collisions. With $D_i$ the differences of differences on the
two remaining pieces the floors give
$$
          z+\sum_{i}2^{B_i}3^{-r_i}D_i=0\pmod {2^K},
           \quad |z|\ll S,\quad |D_i|\ll l3^l.                   \tag{3}
$$
The last bound follows from bounded winding discrepancy. If at
least $2^{\eta l}$ choices were possible infinitely often,
subdivide the two $d_i$ ranges into $\lfloor2^{\eta l/3}\rfloor$
equal bins each and subtract two distinct tuples in one box.
Then at least one $D_i$ is nonzero and both bounds on $D_i$
improve by a factor $O(2^{-\eta l/3})$.

Write $T_i=2^{B_i}3^{-r_i}D_i$, discarding any zero terms.
Their 2-orders are in disjoint intervals $[B_i,B_{i+1})$
with $B_6=K$, so $z\ne0$. Apply the rational Subspace Theorem
to the vector of $z$ and these $T_i$, clearing denominators by a
power of three. Use coordinate forms at infinity and three.
At two replace the $z$ coordinate by the sum of all coordinates.
The product of absolute values is unchanged by the clearing
and bounded by
$$
      |z|2^{-K}\prod_i |D_i|\ll l^2 2^{-\eta l/3},
$$
since $2^K\asymp S3^{2l}$. Heights are at most $2^{O(l)}$.
Therefore a fixed rational linear relation holds along a subsequence.
But the 3-order of $T_i$ lies in
$[-(i+1)l,-il-\Omega(l)]$, and that of $z$ is nonnegative.
No fixed nontrivial relation can hold since the smallest 3-order
of its nonzero terms is eventually unique. This proves the assertion.

For a group let $D$ be the set of occurring triples $(d_i)$.
The collision count is at most
$$
 \sum_{D}\prod_{i}P_i(d_i)
 \le\prod_i\left(\sum_D P_i(d_i)^3\right)^{1/3}
 \le 2^{3.1667l+o(l)}
$$
by Hölder, the preceding assertion and (2).
Including frozen data and the bounded totals gives an upper
exponent in $S$ at most
$(3.1667+6\cdot24\tau)/(4\gamma)+o(1)<.4999$.

## 3. Integer transfer

It suffices to bound the third moment after reducing $d$ modulo
$3^{|W|}$. This modular moment is submultiplicative over cuts.
For concatenation $UV$ one has $C_{UV}=3^{|V|}C_U+2^{B_U}C_V$
where $B_U$ sums the windings of $U$. The three pair differences
must first agree modulo $3^{|V|}$ on $V$. For each such choice
the three differences on $U$ have prescribed relative translations
modulo $3^{|U|}$. The translated count is bounded by the unshifted
moment by Hölder. Dropping the transition at the cut only enlarges
the count.

For a prefix of length $j$ and winding sum $B$ let $H_0,H_1,H_2$
be the three integer pair differences. Track the count with
$$
 H_0-H_1+2^B u=H_0-H_2+2^B v=0\pmod{3^j}.
$$
A six-bit mask records where the prefix may end in tag four.
The bound without restrictions at $(0,0)$ dominates every count
by Hölder. All counts start at one for the empty word.
Append tags having pair differences $d_0,d_1,d_2$ on winding $b$.
The old residuals must be
$$
     ((2^b u+d_0-d_1)/3,\ (2^b v+d_0-d_2)/3).
$$
Reject nonintegral values. The previous mask is determined by
the following three cases, where the previous winding is fixed
by $f$.
* Type 0 has $f\ge\alpha$, previous winding one. Tags two
  and four are allowed. Previous tag four requires current four.
* Type 1 has $f<\beta$, previous winding two. All tags are
  allowed. Previous four requires current tag at least two.
* Type 2 has $\beta\le f<\alpha$, previous winding two.
  Tags two and four are allowed, with no previous restrictions.

[check_six.cpp](check_six.cpp) implements this sum. It tracks
$\max(|u|,|v|,|u-v|)\le20$, using the unrestricted bound at
$(0,0)$ elsewhere. It sums over subsets of the current mask
and caps each bound by that unrestricted bound. Entries start
at scale $2^{48}$ and each step divides by $2^e$ rounding up,
normalizing the maximum into $[2^{48},2^{49}]$. Each raw sum
has at most $729$ contributions of size at most $2^{49}$,
so all arithmetic fits in 64 bits.

It remains to specify the two calendars checked. Put
$$
  q=665,\quad Q=15601,\quad a=\{q\gamma\},\quad
  b=\{-Q\gamma\},\qquad 0<b<a .
$$
For phases in $[0,b)$ take a word of length $q$, and for
$[b,a+b)$ take one of length $Q$. Their final phases are
$f+a$ and $f-b$, respectively, again in $[0,a+b)$.
The calendars on these two starting intervals are constant.
Indeed cuts for length $j$ are among $\{-k\gamma\}$,
$-1\le k\le j+5$. The script checks the only cuts in
$[0,a+b]$ for the longer interval are $0,b,a+b$, and that
the shorter word has no cut in $(0,b)$. It uses
$G=158496250072115$, $D=10^{14}$ and
$G<D\gamma<G+1$, for example by
[the atanh bounds](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/energy/arithmetic.py).
The possible numerator errors are less than $20000$ per phase.
Equalities at the endpoints follow from the identical indices
or $\{-(Q-q)\gamma\}=a+b$.

Every orbit enters $[b,a+b)$ within boundedly many dates by
irrational rotation and compactness. Each long word is followed
by another long word or by exactly one short word before the next
long word. Therefore up to bounded ends it suffices to check
lengths $Q,Q+q$, starting at phase $b$. The replay
`c++ -O3 -std=c++17 check_six.cpp -o /tmp/check_six && /tmp/check_six`
prints length, sum of normalization shifts and final unrestricted
entry:
~~~
15601 49402 343436617818850
16266 51507 541171357149100
~~~
For each length $j$ the sum of shifts plus one is below $3.1667j$.
Submultiplicativity now proves (2).
