# A width-independent bound from tilted box counts

**Explore · PROPOSED, written proof.** This is a variant of the
arithmetic argument in [Cubes §§1–3](Cubes.md). We now count
images of arbitrary families on one **common clock of shortcut
steps**, with no prescribed itinerary, scale, or bound on the
number of height levels. Our arithmetic input is again the
[finite-place Subspace Theorem][sub].

Write $T(x)=(3^e x+e)/2$ on nonnegative integers, $e=x\bmod 2$,
$J_j(x)$ for the number of odd departures in the first $j$
steps, and $\gamma=\log 3$. All logs are binary.

**Theorem.** There exist a fixed positive integer $L$ and
$\delta>0$ with this property for all sufficiently large $m$.
In any interval of $m$ consecutive nonnegative integers put
$N=\lceil\log m\rceil$ and select starts satisfying
$$
               |\gamma J_j(x)-j|\le\delta N
                  \qquad(0\le j\le LN).
$$
Then **at most $m^{.908}$ starts** are selected. The same bound
holds for the number of distinct pairs $(T^D(x),J_D(x))$ at
any single later date $D$.

In particular, suppose $k$ successive distinct states in
positive integer dynamics satisfy
$$
        x_i\in[M,M^{1+o(1)}]\quad\text{with }o(k)
                    \text{ exceptions},\qquad M\to\infty .
$$
Then $\limsup(\log k)/(\log M)\le .908$ on either the shortcut
or the odd clock. This improves the .9104 bound for strips
without exceptions in [Recycling §1][recycling]. Our proof
does not require shift invariance of the law of the starts.
It does require a long enough multiple of the bit length.
The bound still leaves a gap to $1/2$, relevant to ruling
out cycles by the irrationality estimate in [Cubes §5](Cubes.md).

## 1. Extending the recursion to boxes

For a finite nonempty set $A$ in an additive group let
$B_{r,s}(A)$ count tuples of $s$ origins $x_i$ and $r$ directions
$h_j$ with
$$
       x_i+\omega\cdot h\in A\qquad
           (1\le i\le s,\ \omega\in\{0,1\}^r).
$$
Zero and repeated directions are allowed. With
$A[d]=\{x\in A:x-d\in A\}$ we have
$$
 \sum_d |A[d]|^s=B_{1,s}(A),\qquad
 \sum_d B_{r,s}(A[d])=B_{r+1,s}(A).
$$
Begin with $P_0(A)=\log|A|$. At each iteration choose an integer
$s_0\ge 2$. Write $P=P_i$ and define $P'=P_{i+1}$ by
$$
 \begin{aligned}
 P(A)&=\alpha\log|A|+\sum_{r,s} b_{r,s}\log B_{r,s}(A),
 &\tau&=\alpha/s_0+\sum_{r,s}b_{r,s},\\
 R(A)&=(\alpha/s_0)\log B_{1,s_0}(A)
                    +\sum_{r,s} b_{r,s}\log B_{r+1,s}(A),\\
 2P'(A)&=(1-\tau)\log|A|+R(A).
 \end{aligned}                                                       \tag{1}
$$
As in Cubes all coefficients are nonnegative, $0<\tau<1$,
and Hölder with the weights of $R$ divided by $\tau$ gives
$$
            \sum_{d:A[d]\ne\varnothing} 2^{P(A[d])/\tau}
                                   \le 2^{R(A)/\tau}.               \tag{2}
$$
All these costs are $O_i(\log|A|)$ for any fixed choices
through stage $i$.

## 2. Synchronizing on growing blocks

It suffices to bound the count at $LN$ under the assumption of
a common discrepancy bound $E_N=o(N)$ in place of $\delta N$.
Failure at arbitrarily
large $m$ for every $\delta>0$ would give such a sequence for
each fixed $L$, with counts larger than $m^{.908}$.

Take one representative per pair at $LN$. This loses a factor
$2^{o(N)}$ at most. Indeed when both $T^{LN}$ and $J_{LN}$ are
fixed, formula (3) below shows that the diameter of the starts
is $2^{o(N)}$, since $3^{J_{LN}}=2^{LN+o(N)}$. Partition the dates
into consecutive blocks of length
$$
          K=\lceil\sqrt{N(E_N+\log N)}\rceil
$$
and a possible shorter final block. Thus $K=o(N)$ and
$E_N+\log N=o(K)$. Keep a largest class with the same odd
count $q_B$ on each block $B$, at a loss factor $2^{o(N)}$
for fixed $L$. The states at each block boundary are distinct,
since a merger would give identical terminal pairs.

On any interval of $k$ dates starting at $X$ with $q$ odd
departures, ending at $X'$, we have
$$
 2^k X'=3^q X+C,\qquad
 C=\sum_{i=0}^{k-1}e_i 2^i 3^{q-J_{i+1}(X)},\qquad
 0\le C\le 2^{k+O_L(E_N+\log N)} .                                 \tag{3}
$$
Indeed $\gamma q=k+O(E_N)$ also holds on every subinterval.
At all boundaries the diameter of the states is at most
$2^{N+O_L(E_N+\log N)}$ by (3) with common $q$ and the initial
diameter bound. This allows the location of the original
interval to be arbitrary.

For each block let $A_B$ be the integer offset set in (3)
allowed there, of size at most $2^{|B|}$. We may impose
arbitrary further restrictions on these sets. For any family
of $F$ retained paths with the prescribed offsets and any
fixed iteration $i$, we claim that for each $\eta>0$ and
all sufficiently large fixed $L$,
$$
       \frac{\log F}{N}\le \frac1{LN}\sum_B P_i(A_B)+\eta+o(1).
                                                                        \tag{4}
$$
We detail the adaptations of [Cubes §2](Cubes.md) since counts
can now vary **within** a block and the diameter can be larger
than $2^N$.

Use the same claim on any subinterval of $L_0N+O(K)$ dates
with endpoints on block boundaries, replacing $L$ by $L_0$
in (4). The diameter and offset errors can use the original
fixed $L$ throughout, since these errors contribute only to
$o(1)$ after normalization. When averaging over windows, expand
each to block boundaries. For the base case a window of at least
$N$ dates determines its last state modulo $3^q$ from its offset
list. There are at most $2^{o(N)}$ lifts by the diameter bound.
Averaging over windows of nominal length $N$ counts each block
at most $N+2K$ times and proves (4) with error $O(1/L)+o(1)$.

For the induction take $\epsilon>0$ small,
$k_0=\lceil(1-\tau+\epsilon)N\rceil$ and
$n=\lceil(\tau+\epsilon)N\rceil$. For each trial date $t$ with
room on both sides, take the first boundary $t'$ at or after
$t$. Use the $L_0N$ dates preceding $t'$ as $I_t$ and the
$k_0$ dates following it, starting at $t'$, as $J_t$.
Expand outer endpoints to boundaries. Use $L_0$ sufficiently
large for (4) at $P$ and $L$ large compared to $L_0$.
Order pairs of paths that agree in offsets on every block
of $J_t$. Their state differences at $t'$ are
$H=Qh$ with $Q=2^{|J_t|}$ and $|h|\le2^{N-k_0+o(N)}$, by (3).
Write $F_H$ for the number of ordered pairs for each $H$.

In any window of length at least $n$ in $I_t$ with endpoints
at boundaries, the difference of offsets over the whole window
determines $H$. Indeed if two pairs have the same signed offset,
their differences at the window end differ by a multiple of
$3^{q_1}$, where $q_1$ counts odd departures in the window.
Across a gap of $T$ dates with odd count $q_2$ to $t'$ we get
$$
       V=2^T Q(h-h'),\qquad W=3^{q_1+q_2}w,\quad w\in\mathbb Z,
       \qquad |V-W|\le 2^{T+o(N)} .
$$
For $h\ne h'$ we would have $W/V\to1$ but $V\ne W$ since
$|h-h'|<3^{q_1}$. The product of forms in the Subspace Theorem
argument of Cubes §2 is at most
$$
      |V|\,|V-W|\,2^{-T}Q^{-1}3^{-q_1-q_2}
                                  \le 2^{N-k_0-n+o(N)} .
$$
Use $V,V-W$ at infinity and the two coordinates at 2 and 3.
The bound persists on making the point primitive and is
exponentially small, while the height is at most exponential
for fixed $L_0$. The resulting finite union of lines precludes
unequal ratios tending to one.

For each $H$ keep a largest class of pairs with fixed state
differences at all boundaries in $I_t$. At distance $T$ to
$t'$ the difference is $2^T3^{-q_2}H+O(2^{O_L(E_N+\log N)})$
by (3). The choices cost $O_L(E_N+\log N)$ bits per boundary,
hence $o(N)$ bits altogether. On each block the signed offset
$d_B(H)$ is now fixed. First paths in the class are distinct,
since $H$ determines the second state at $t'$ given the first.
By induction
$$
       \log F_H\le \frac1{L_0}\sum_{B\subset I_t}
                   P(A_B[d_B(H)])+(\eta+o(1))N.
$$
As in Cubes §2, average over length-$n$ windows inside $I_t$
expanded to boundaries. Interior blocks occur with probability
at least $\tau/L_0$, while margins in the last display cost
$O_i(N/L_0)$. On each expanded window its list of $d_B(H)$
determines $H$, so (2) bounds the sum over $H$ of products
of $2^{P(A_B[d_B(H)])/\tau}$ by the product of $2^{R(A_B)/\tau}$.
Hölder over the windows, counting each block at most $n+2K$
times, gives
$$
        \log\sum_H F_H\le \frac1{L_0}\sum_{B\subset I_t}R(A_B)
             +N\big(\eta+O_i(\epsilon+1/L_0)+o(1)\big).
$$
Finally $F^2\le(\prod_{B\subset J_t}|A_B|)\sum_H F_H$ by
Cauchy. Averaging the logs over $t$ counts each block at
most $k_0+O(K)$ times in $J_t$ and $L_0N+O(K)$ times in $I_t$.
This gives (4) at $P'$ by (1), with error at most
$\eta/2+O_i(\epsilon+1/L_0+L_0/L)+o(1)$. The choices of small
$\epsilon$, then large $L_0$, then large $L$ prove the claim.

## 3. Local costs via a binary tilt

For a full block put $q=q_B$ and choose $A_B$ from all offsets
of words with this count. The map $C\mapsto -3^{-q}C\bmod 2^K$
identifies them with the start residues $x$ having $J_K(x)=q$.
Indeed each parity word determines one such residue by (3),
and conversely each residue gives exactly one word, by forward
iteration. The $2^K$ residues give $2^K$ words since two starts
with the same word differ by a multiple of $2^K$.
Any integer box injects into a box in this cyclic group, as the
full array of values recovers the tuple, and the map is reduction
followed by multiplication by a unit.

For fixed $\rho>1$ and integer $\ell\ge1$ define
$$
 \mathcal T_{r,s,\ell}(\rho)=
       \sum_{h\in (\mathbb Z/2^\ell)^r}
       \left(\sum_{x\bmod 2^\ell}
       \rho^{\sum_{\omega}J_\ell(x+\omega\cdot h)}\right)^s .
$$
Then the following bound is uniform on full blocks:
$$
       \frac{\log B_{r,s}(A_B)}K
       \le\frac{\log\mathcal T_{r,s,\ell}(\rho)}\ell
                 -s2^r\frac{\log\rho}\gamma+o(1).                 \tag{5}
$$
To see this, majorize the count by
$\rho^{-s2^rq}\mathcal T_{r,s,K}(\rho)$. We show
$\mathcal T_{r,s,K}(\rho)\le
\mathcal T_{r,s,\ell}(\rho)^{\lfloor K/\ell\rfloor}O_{r,s,\ell,\rho}(1)$.

Here is the box inequality used in this assertion. For a
finite abelian group, consider the average of
$\prod_{i,\omega} f_{i,\omega}(x_i+\omega\cdot h)$ over all
tuples, with nonnegative functions. It is at most the geometric
mean of the $s2^r$ averages where a single function has been
copied everywhere. Indeed one can sample the entries as
$y_i+\sum_j z_{j,\omega_j}$ with independent uniform variables,
by setting $h_j=z_{j,1}-z_{j,0}$ and
$x_i=y_i+\sum_j z_{j,0}$. In each of these $r+1$ axes, condition
on the variables in the other axes. The conditional expectation
is a product of one average for each letter on this axis.
Applying Hölder in the remaining variables with exponent equal
to the axis size replaces the array by copies of each slice
and takes the geometric mean. Repeat across all axes.
If each function is one common function composed with a unit
affine transformation of a cyclic group, all resulting averages
are equal by the change of origins and directions.

Now reveal $\ell$ bits at a time in the low-to-high order
of all the variables $x_i,h_j$. After $u$ bits the next
$\ell$ bits $x_i^*,h_j^*$ are independent uniform residues.
At each vertex the state after $u$ steps modulo $2^\ell$ has
the form
$$
           3^{J_u}(x_i^*+\omega\cdot h^*)+c_{i,\omega}
                                                     \pmod{2^\ell}
$$
by (3), with the exponent and constant including carries
determined by the exposed low bits. Hence the next factor
of the product has conditional average at most
$2^{-(r+s)\ell}\mathcal T_{r,s,\ell}(\rho)$ by the box inequality
with the function $x\mapsto\rho^{J_\ell(x)}$. Iterate conditional
expectations from the final chunk backwards, paying a bounded
factor for an incomplete chunk. This proves (5), since
$q/K=1/\gamma+o(1)$. For the singleton term we use
$$
        \frac{\log|A_B|}K
             \le\log(1+\rho)-\frac{\log\rho}{\gamma}+o(1)
             \le .9500+o(1),\qquad \rho=12/7,
$$
by summing weights over all binary words.

## 4. Finite parameters and orbit application

Use successive choices $s_0=2,3,3,5,7$ in (1). The coefficient
of $\log|A_B|$ at stage 5 is $44/105$. The other terms are

| $r$ | $s$ | coefficient | $\ell$ | $\rho$ | upper bound in (5) before the error |
|---:|---:|---:|---:|---:|---:|
|1|7|$71/2520$|12|$13/8$|7.33424|
|2|5|$13/720$|8|$29/20$|6.17624|
|3|3|$1/72$|7|$27/20$|5.14903|
|4|3|$1/192$|6|$6/5$|5.82363|
|5|2|$1/64$|6|$23/20$|5.74627|

The weighted sum including the singleton is less than .90789,
as checked by [check_boxes.py](check_boxes.py) in Python 3
using rational arithmetic and integer powers. The script checks
the finite constants only. The short final block costs $O(K)$.
Use (4) with $\eta$ sufficiently small, taking account of the
$2^{o(N)}$ loss in selecting representatives and synchronizing paths. This proves the theorem.

For the orbit application we need only consider $k/\log M\to\infty$.
Take $m=\lceil M^{1+o(1)}\rceil$ large enough to cover the good
states from 1 to $m$ and $N=\lceil\log m\rceil$. Among length-$LN$
windows with both endpoints included on the given clock, all
but $o(k)$ have good endpoints and $o(N)$ exceptions uniformly,
by averaging. Every internal exceptional state is then within
$o(N)$ steps of both a preceding and a following good state.
Since one step increases the value by a factor at most two
on either clock, all these states lie in
$[M^{1-o(1)},M^{1+o(1)}]$. On the odd clock the same holds on
inserting the intermediate even states, since they decrease
to their next odd state after the initial multiplication and
division by two.

Each window thus supplies at least $LN$ shortcut steps with
$\max_{j\le LN}|\gamma J_j-j|=o(N)$ by telescoping logs in
(3), or directly by summing the corrections
$e\log(1+1/(3x))$ per step. The starts themselves are
distinct on either clock. The theorem now bounds
$k-o(k)\le m^{.908}$, proving the application.

This argument gives a count of possible starts, with no
exclusion of a single path that grows indefinitely. A cycle
with period between $M^{1/2-o(1)}$ and $M^{.908+o(1)}$ in a
fixed but wide strip remains compatible with the estimates.

[sub]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
[recycling]: https://github.com/GettysburgResearch/collatz/blob/68f93ad036f1c0d7c345322bccd6c55eab2022fa/research/tilted-compression/Recycling.md
