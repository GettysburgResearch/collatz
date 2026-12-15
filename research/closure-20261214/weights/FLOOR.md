# The least corrected height at every date of an escape

**Proposed theorem.** This uses the date of [LINEAR](LINEAR.md) and
the comparison of [UNDERCUT](UNDERCUT.md). There is a single
bi-infinite binary sequence bounding, on every interval, the actual
odd counts of an escaping component from below, up to the initial
integer level of the orbit. The sequence comes from minimizing the
corrected height, which differs from maximizing the toll. We give
exact transitions between finite sets of integers and two ways those
sets would have to behave. We do not rule out either behavior.

The only extra input for the quantitative slope and sparseness is
[PR 231, UNIVERSAL (2)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md)
with its dependencies. The finite transitions, the zero-run limit
and the collision alternative below are elementary. The minimum
inverse clock of a single supplied trit unit was treated there.
Here the minimization is over a whole common future. All the
witnesses at successive dates are ordinary positive integers.

## 1. One sequence for a full component

Fix an escaping component $C$, and assign dates $d(x)\in\mathbb Z$
by fixing the date of one point, with $d(Tx)=d(x)+1$ as in LINEAR.
Every date occurs by even preimages and forward images. Write
$$
       P(x)=x e^{W(x)},\qquad P_j=\min_{d(x)=j}P(x),\qquad
       S_j=\{x:d(x)=j,\ P(x)=P_j\}.
$$
Here $W(x)$ is the total remaining toll. These minima exist, since
$P(x)\ge x$. In fact $P_j\to\infty$ at both ends, since the dates of
the finitely many points below any height are fixed. We have
$$
 P(Tx)=3^{x\bmod2}P(x)/2,\qquad
          P(x)=3^{k(x)}P_{d(x)},\qquad k(x)\in\mathbb Z_{\ge0}.
$$
Indeed any two points of the same date meet at a common future date,
so their $P$ ratio is an integral power of three. From the forward
image of any minimizer and the even predecessor of any next minimizer,
$$
   1\le 2P_{j+1}/P_j\le 3,\qquad
           t_j=\log_3(2P_{j+1}/P_j)\in\{0,1\}.
$$
The level $k$ therefore satisfies
$$
 k(Tx)=k(x)+(x\bmod2)-t_{d(x)}.                                  \tag{1}
$$
Put $S_{j,k}=\{x:d(x)=j,\ k(x)=k\}$, so $S_j=S_{j,0}$.
All these sets are finite. In particular at level zero,

* if $t_j=0$, the even members of $S_j$ flow bijectively to
  $S_{j+1}$, and $S_{j+1}$ avoids the class $2\bmod3$,
* if $t_j=1$, every member of $S_j$ is odd. Their images are
  exactly the class-$2$ members of $S_{j+1}$, again bijectively.

These facts follow from (1) on the two possible predecessor edges.
In particular $t_j$ equals one precisely when $S_j$ is entirely odd.
Finite sets here need not be singletons. When a layer gains or
loses sites, the least corrected height does not have to follow
any one supplied integer.

The same construction works with a finite endpoint $y$ at date $h$,
using all its exact ancestors on each earlier date, with toll only to
the endpoint. Then $P_j=2^{h-j}y/3^{q_j}$, where $q_j$ is the
**largest** possible count from date $j$ to $y$. The resulting
$t_j=q_j-q_{j+1}$ and the sets $S_j$ depend on the endpoint.
For an actual escape take endpoints on one forward orbit with
$h\to\infty$. At every fixed date these sets and bits eventually
agree with the infinite ones, since all the finitely many minimizing
origins eventually meet this orbit and every finite corrected height
is the infinite one times the same factor $\exp(-W(y))$.

## 2. Uniform windows and summable levels

Write $B(i,n)=\sum_{i\le j<i+n}t_j$. For **every** date-$i$
site $x$ and every inverse path of length $n$ into a date-$i+n$
site $y$, (1) gives
$$
 Q_n(x)\ \ge\ B(i,n)-k(x),\qquad
 Q_n(v)\ \le\ B(i,n)+k(y)\quad(T^n v=y).                          \tag{2}
$$
The same interval controls the two opposite inequalities.
No run of four consecutive zeros occurs in $t$. To see this, a
one at $j$ supplies a $y\in S_{j+1}$ with $y\equiv2\bmod3$ and
odd predecessor $x=(2y-1)/3$. If $x$ is a unit modulo three, a
further odd predecessor at a gap of one or two supplies two odd
steps in at most three. Otherwise use instead the gap-three
predecessor $4x+1$, a unit, and its odd predecessor at gap two.
In either case we can pad with even steps to have two odd
departures in five. Thus $B(j-4,5)\ge2$ by (2). An infinite
tail of zeros would contradict $P_j\to\infty$.

Let $\theta_*=0.609089\ldots$ solve
$H_2(\theta_*)=\theta_*\log_2 3$ on $(1/2,1)$, with binary entropy
in bits. Uniformly over **all** escaping components and dates,
$$
                         B(i,n)\ge(\theta_*-o(1))n .               \tag{3}
$$
Indeed within at most three dates of the right endpoint, at or
before it, there is a date $b$ immediately after a one. Thus $S_b$
contains a unit $y$. The cited UNIVERSAL (2) gives, at this $y$,
legal inverse words with at least $(\theta_*-o(1))(b-i)$ odd
departures in at most $b-i$ steps. The inverse formula
$(2^g y-1)/3$ gives a positive odd ancestor whenever integral, even
if $y$ itself is even. Add even steps at the start to make the
length exact and apply (2).

Fix $0<\delta<\theta_*-1/2$. Consider **all** the sets
$S_{j,k}$ in **all** escaping components together. In the octave
$2^n\le x<2^{n+1}$ the total number of their points at
$k\le\delta n$ is at most
$$
                    2^{n(H_2(\theta_*-\delta)+o(1))}.             \tag{4}
$$
Indeed the first $n$ parities are in bijection with the full octave
and (2)–(3) require at least $(\theta_*-\delta-o(1))n$ ones.
For each fixed level bound the same conclusion holds with
$\delta=0$. In particular for fixed $K$ the union of all levels
$0\le k\le K$ has finite sum of $x^{-s}$ whenever
$s>H_2(\theta_*)$. Also
$$
                \sum_{x\ {\rm escaping}}\frac{\lambda^{k(x)}}{P(x)}
                       <\infty\qquad(0\le\lambda<1),              \tag{5}
$$
using $0^0=1$. In fact the sum is $O(1/(1-\lambda))$ by (4) and
a geometric series on the higher levels. This localization uses the
minimum separately at each date. An ordinary fixed origin to
define the grade would allow negative levels.

## 3. Either a true winning path or infinitely many collisions

Suppose a forward orbit $z_j$ stays in $S_j$ from some date on.
At each strict toll drop its winning origins have corrected height
at least $P_j=P(z_j)$. Hence no drop can have the negative
exponent of [UNDERCUT (1)](UNDERCUT.md), since that exponent compares
the corrected heights at the same date. By that result all the
$z_j$ on this tail win the maximum **toll** as well. Their
odd-to-odd gaps are one or two, and their parity sequence is $t$.
Conversely if the $S_j$ are eventually singletons, the transitions
in §1 give such a path.

There is a stronger obstruction if no orbit stays at level zero.
Then at infinitely many dates $j$ there are an odd $x$ and an
even $y$ in $S_j$. Both have the **same** corrected height, both
satisfy the prefix bounds (2) with no initial error, and they
necessarily meet with identical total odd counts on the meeting
date. Indeed starting at any later date in its nonempty $S$, the
first departure from level zero must be from an odd point at
$t_j=0$. The even witness follows from §1.

There is a quantitative width restriction on these pairs. With
$M_i$ as in UNDERCUT put $A_i=P_i e^{-M_i}$. Write
$$
       C_i=\frac13\sum_{j\ge i}t_j\,P_i/P_j .
$$
Then the entire level zero at date $i$ lies in
$$
        S_i\subset [A_i,P_i)\subset [P_i-C_i,P_i),\qquad
             C_i=1+\sum_{j\ge i:\ t_j=0} P_i/P_j .                \tag{6}
$$
The sums converge even elementarily. Take one minimizer per
date, whose distinct dates ensure distinct $k$-step images, and
apply [LINEAR (4)](LINEAR.md) on each octave of input integers.
The last equality of (6) follows by telescoping $1/P_{j+1}-1/P_j$.

Here is the bound on $A_i$. At a drop let $x_j$ be the largest
winner and $E_j=k(x_j)\ge0$. In (3) of UNDERCUT replace the orbit
corrected height, the scaled minimum $p_j$ and the bit $\epsilon_j$
by $P_j,A_j,t_j$. The recurrences still hold. Indeed to a fixed
far endpoint use the largest remaining count $q_j$ of §1, so
$q_j-q_{j+1}=t_j$ and the proof of (3) is unchanged. Then pass
to fixed dates as in UNDERCUT, using the stabilization from §1.
In particular
$$
 a_j=3(2A_{j+1}/3^{t_j}-A_j),\qquad
          3(e^{-M_{j+1}}-e^{-M_j})=a_j/P_j.
$$
The block calculation of UNDERCUT (5) uses only these recurrences.
With no negative $E_j$ it gives
$\sum_{j\in B}a_j/P_j\le\sum_{j\in B}t_j/P_j$ on each block of
zeros followed by a one, also starting partway through a block.
Sum to infinity to obtain (6).

Finally $C_i$ puts a restriction on when an interval containing
two such origins can persist. If $r$ ones start at $i$, all
members of $S_i$ are $-1\bmod 2^r$ by the successive odd steps.
Thus $|S_i|\ge2$ then implies $C_i>2^r$. At the other end of
these steps $C_{i+r}>3^r(1-2^{-r})+1$ by (6). No assertion here
that such widths or such synchronized pairs are impossible is
needed in the proof.

[check_floor.py](check_floor.py) checks the finite transitions,
the window bound with exact finite words, and the partial-sum
width inequality.
