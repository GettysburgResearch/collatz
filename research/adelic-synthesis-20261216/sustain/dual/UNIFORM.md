# Every large integer displacement forces many count excursions

**PROPOSED.** The external theorem used here is
[Evertse–Ferretti, Theorem 3.1][EF]. The proof of the lower
bound does **not** require the uniform synchronization estimate,
the asymptotic mixed clock, or a mixing assertion about ordinary
Collatz trajectories. We use the quantitative subspace argument
of [Calendar §4](../orbit/CALENDAR.md) and [Wait §1](../orbit/WAIT.md)
on a pair of words read **backward from their first counted merger**.
The individual inverse exponents can be unbounded.

## 1. A lower bound on the whole integer line

Let X have Haar law on the binary integers, D a nonzero ordinary
integer, and $p_t$ the count of odd steps through t shortcuts.
Write
$$
       \Delta_t=p_t(X+D)-p_t(X),\qquad
       K(D)=\lim_{t\to\infty}\mathbb E|\Delta_t|,
       \qquad L=\log_2(2+|D|).
$$
The limit is allowed to be infinite for this argument. The upper
bound $K(D)\ll\sqrt L$ under the affine pair theorem is recalled
in [Haar offset §2](../renewal/HAAROFFSET.md). Let J count the
departures of $\Delta$ from zero over all dates, including the
first. For every fixed $0<\epsilon<1/2$ and all sufficiently
large L, with a constant $c_\epsilon>0$,
$$
 \boxed{\qquad
      \Pr\{J\le c_\epsilon(\log L)\log\log L\}
                          \ll_\epsilon L^{-1/2+\epsilon}.
       \qquad}                                                  \tag{1}
$$
In particular
$$
                   K(D)\gg(\log L)\log\log L.                  \tag{2}
$$
This proves divergence even along any unspecified exceptional
subsequence of [Levels](LEVELS.md). The gap to the square root
of L remains large. In the original displacement variable (2)
is of order $\log\log |D|$ times $\log\log\log |D|$.
There is no implication about a single prescribed binary source.

## 2. Active intervals

Given the first t bits of X the two next parities are predictable
permutations of the next fair bit, since each endpoint has odd
slope in the unread quotient. Thus the count gap is a martingale.
The conditional drift of its absolute value is one at a departure
from zero and zero otherwise. The decision to depart is known
before the bit. Monotone convergence of the departure counts gives
$$
                            K(D)=\mathbb E J .                  \tag{3}
$$

An active interval starts at a departure from zero and includes
all steps up to the first return to zero. Its length has conditional
tail $O(1/\sqrt n)$ at n, uniformly in the history. Here is
an elementary verification, also implicit in
[Two pair §5](../bridge/TWO_PAIR.md). After one step the absolute
gap is one. Until its first hit of zero, the gap at mixed steps
is a simple symmetric random walk killed at zero. At gap $g>0$
the current higher arm is $3^g x+c$ for Haar lower arm x and
integer intercept c. This follows by cancellation of slopes.
A shared word of length h requires
$(3^g-1)x+c\equiv0\bmod2^h$ by the parity bijection.
Hence the expected duration through the next mixed step is
at most $4+v_2(g)$, using $v_2(3^g-1)\le2+v_2(g)$.
This argument holds after every finite stopping history.

For the killed walk from one the probability of still being
at $k>0$ after j mixed steps is
$\psi_j(k-1)-\psi_j(k+1)$, where $\psi_j$ is the symmetric
walk mass from zero, by reflection. This is bounded by
$C k(1+j)^{-3/2}\exp(-c k^2/(1+j))$ by the ratio of consecutive
binomial masses and Stirling. Sum against $4+v_2(k)$ using
$\sum_{k\le H}(4+v_2(k))\le5H$ to get $O((1+j)^{-1/2})$.
The expected time through n mixed steps or absorption, whichever
is first, is therefore $O(\sqrt n)$. Markov and the reflection
bound on survival through n mixed steps give the asserted tail.

At a zero gap the signed difference of the two states is
an ordinary integer: the affine slopes cancel and the dyadic
rational result is binary integral. Unless the difference
is zero it allows exactly its binary valuation many consecutive
shared steps before a departure. Indeed each shared step divides
the difference by two and multiplies by one or three. It follows
that on $J<\infty$ there is almost surely a finite **first**
counted merger at date T, meaning agreement in count and value.
The last step before T must be mixed, since a shared step cannot
produce the first such agreement.

Let $U$ be the total active length. For every integer $k\ge1$
and $V\ge1$,
$$
                \Pr(J\le k,\ U>V)\le Ck/\sqrt V .              \tag{4}
$$
Indeed sum the first k active lengths, truncated individually
at $\lceil V\rceil$, using zero for intervals never begun. Each
has expectation $O(\sqrt V)$ by its conditional tail. On the
specified event the sum is at least V.

## 3. An integer table at a random reverse date

Use any finite first merger as above. Necessarily
$|D|\le2^T$, since the two forward words have equal total
odd count q and their normalized offsets (divided by the
slope) have size at most
$\sum_{j<T}2^j<2^T$ and are nonnegative.

Read the bits of the two words **backward**. At reverse index i
let $u_i,v_i$ be the departure bits at ordinary date $T-1-i$
of the first and second arm, and let $a_i,b_i$ be their respective
sums on earlier reverse indices. Write $x_i=T_{\rm map}^{T-i}X$
and $y_i=T_{\rm map}^{T-i}(X+D)$ for the two states, where
$T_{\rm map}$ denotes the shortcut. Although these states are
binary integers, define ordinary rational numbers by
$$
 \begin{split}
       F_i&=3^{b_i}y_i-3^{a_i}x_i,\qquad W_i=2^{-i}F_i,\\
       F_0&=0,\qquad
       F_{i+1}=2F_i+3^{a_i}u_i-3^{b_i}v_i .                     \tag{5}
 \end{split}
$$
The recurrence follows by solving the two steps backward and
shows that the $F_i$ are ordinary integers. At every reverse tie
$a_i=b_i$ with $i>0$,
$$
                F_i\ne0,\qquad v_3(W_i)\ge a_i .                \tag{6}
$$
Indeed the corresponding **forward** counts are equal since
the total counts agree. Thus $y_i-x_i$ is an ordinary integer
as in §2, and is nonzero by first merger. This is essential:
ternary divisibility is only invoked at a count tie.

At every reversed shared step with tied counts, $W_i$ does
not change. The active intervals of §2 reverse into excursions
of the reversed gap, with the same lengths. For each such
interval $[s,t)$ the jump
$$
      z_{s,t}=W_t-W_s
          =3^{a_s}2^{-t}A_{s,t},\qquad
       A_{s,t}\in\mathbb Z\ \text{odd},\qquad
                          |A_{s,t}|\le 2\cdot 3^{t-s}          \tag{7}
$$
follows by summing (5). In fact the end step is mixed, so the
last summand after clearing denominators is odd and every
earlier one even. The bound follows by summing
$2^{t-1-j}3^{j-s}$ over $s\le j<t$. In particular the binary
orders are exactly $-t$ and are distinct for different jumps.

Fix $\epsilon$ as in (1). Except on a set of probability
$O(L^{-2})$, for every possible merger time $T\ge \log_2|D|$
the two reversed words satisfy simultaneously for all $0\le i\le T$
$$
       0.4i-C\log T\le a_i,b_i\le0.55i+C\log T .               \tag{8}
$$
Indeed at each **deterministic** terminal time, the reversed
suffix of either arm has fair binomial count on a Haar input.
Apply the exponential binomial tail to suffixes of length at
least $C'\log T$, choose $C'$ sufficiently large, and sum the
errors over all suffix lengths and all possible terminal dates.
Shorter suffixes satisfy (8) deterministically with a larger C.
No independence at the actual merger time is assumed. By (5),
since $3^{0.55}<2$, (8) gives
$$
                         \log^+|W_i|\ll\log T                   \tag{9}
$$
uniformly. The convention at zero in this display is zero.

## 4. Few excursions on a scale force a subspace

We show deterministically that a pair as in §3 satisfying (8)
and $U\le T^{1-\epsilon}$ has
$$
                         J\gg_\epsilon\log T\log\log T .        \tag{10}
$$
Take powers R of eight in $[T^{1-\epsilon/2},T]$, and let
$k=\lfloor c_0\log\log T\rfloor$ for a sufficiently small
absolute $c_0>0$. We bound the number of such scales on which
at most k excursions have end index in $(R/8,R]$.

On any such scale find a tie a in $[R/8,R/4]$ followed by
at least $R/(100(k+1))$ shared steps at a tie. Indeed at most
$k+1$ active stretches meet this interval, including one that
could continue past R. Their total length is $o(R)$, and
a longest inactive interval suffices. Similarly choose a tie
b in $[0.9R,R]$. All excursions used between a and b are
complete. Write
$$
              W_b=W_a+\sum_{a\le s<t\le b} z_{s,t},             \tag{11}
$$
summing over these excursions. Put $\delta=R/(1000(k+1))$.
Group consecutive terms whenever their end indices differ
by at most $\delta$, taking connected groups. If a group G
runs from s to t and has span $d_G=t-s$, its sum is
$$
       w_G=3^{a_s}2^{-t}A_G,\qquad
       A_G\ \text{an odd integer},\quad
                  |A_G|\le 2\cdot3^{d_G}.
$$
This is the same recurrence (5) over the enclosing interval.
The sum of the spans is at most $U+k\delta$. The vector
$w=(W_a,w_{G_1},\ldots)$ has $r\le k+1$ entries. All are
nonzero by (6)–(7). Their binary orders are strictly decreasing
with gaps greater than $\delta$: the first order is at least
$-a$ and the others are the negatives of the group end dates.

Use coordinate forms at two and infinity. At three replace
the first coordinate form by the sum. With natural logarithms
the following bounds $B_{iv}$ hold for the log sizes of these
forms on w, for a suitable fixed C.
$$
 \begin{array}{c|ccc}
       &2&3&\infty\\ \hline
   0   &a\log2&-0.4b\log3+C\log T&C\log T\\
   G   &t\log2&-a_s\log3&a_s\log3-t\log2+d_G\log3+\log2
 \end{array}                                                     \tag{12}
$$
At three this uses (6) at b. Their sum is at most
$$
       (R/4)\log2-0.36R\log3+(U+k\delta)\log3
                                +O(k+\log T)<-c_1R
$$
for an absolute $c_1>0$ at large T. The real size bounds on
$W_a$ and $w_G$ have logs $O(R)$ and their denominators divide
$2^R$. Thus their rational heights have logs $O(R)$.
In particular each local vector norm at these three places
has log of absolute value $O(R)$.

## 5. Counting the scales

For completeness these are the hypotheses and quantitative
steps in the [Calendar](../orbit/CALENDAR.md) argument. Write
$H=\prod_v\|w\|_v$ for the rational projective height using
maximum norms, and take
$$
         l_{iv}=\min(0,B_{iv}-\log\|w\|_v)
$$
at the three places. These bound the normalized log sizes of
the forms, since each is a coordinate or a nonarchimedean sum
at three. The entries are dyadic, so the other local vector
norms are at most one. Hence
$$
                   \sum_{i,v} l_{iv}\le-r\log H-c_1 R .         \tag{13}
$$
A single coordinate is impossible by the product formula.
For $r\ge2$ the binary order separation gives
$\log H\ge\delta\log2$ by using the height of a ratio of two
coordinates. Clearing all denominators simultaneously by $2^R$
also gives $\log H\le C_2R$ with absolute $C_2$.
At each place the list $l_{iv}$ has initial magnitude and
total variation $O(R)$. Indeed the t and $a_s$ lists are
nondecreasing and the sum of the nonnegative spans is $O(R)$.
Subtracting a common value and clipping preserves this bound.

Set $m_{iv}=\lfloor6r(-l_{iv})/(c_1R)\rfloor$ and $M=\sum m_{iv}$.
The arrays of nonnegative integers have initial magnitude and
total variation $O(r)$, so there are $\exp(O(r))$ possibilities
by counting signs and compositions of the absolute increments.
Rounding loses at most $c_1 R/2$ in (13). For a fixed sufficiently
small $0<\eta\le1$ we obtain normalized form bounds
$H^{-(r+\eta)m_{iv}/M}$ since
$c_1RM/(6r)\ge r\log H+c_1R/2$. The forms have unit determinant
at all places, inhomogeneous height one, rational coefficients,
and at most $r+1$ distinct forms. We have $H>r^{r/\eta}$ for
large T. [Evertse–Ferretti, Theorem 3.1][EF] therefore covers
the vectors for each array by $\exp(O(r))$ proper linear
subspaces. Here the dimension dependence uses the theorem with
fixed local exponents, not its product-inequality corollary.

One such subspace cannot contain r rows coming from scales
increasing by factors larger than $C_3(k+1)$ for sufficiently
large absolute $C_3$. In the determinant the unique term of
least binary order uses the last column in the largest row,
since its order gap exceeds the sum of the earlier row ranges,
each $O(R)$ at its own scale. Continue backward with the remaining
columns. Thus the determinant is nonzero. Splitting powers of
eight into $O(\log(k+2))$ lists with these separation ratios
bounds the total number of sparse scales by $\exp(O(k))$,
including all choices of r and arrays. Choose $c_0$ so small
that this is $O((\log T)^{1/2})$. There are
$\gg_\epsilon\log T$ candidate scales and their end-index
intervals are disjoint. Summing the other scales proves (10).

## 6. Conclusion

On $J\le c_\epsilon\log L\log\log L$ there is almost surely
a finite T. If $U\le (L/2)^{1-\epsilon}$ then
$U\le T^{1-\epsilon}$ for large L since $T\ge\log_2|D|$.
Under (8) this contradicts (10) for sufficiently small
$c_\epsilon$. Equation (4) bounds the probability of the
remaining length exception by
$O_\epsilon((\log L)(\log\log L)L^{-1/2+\epsilon/2})$.
Including the regularity exception proves (1), and (3) gives
(2). The estimate comes from imposing nonzero differences
at **each reverse tie**, with exact binary valuation at the end
of every excursion. Merger at a later date chosen after the first
one could lose the nonzero condition.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12

The exact check [check_uniform.py](check_uniform.py) verifies the
finite drift identity over complete binary periods through length
ten, and checks (5)–(7) including all consecutive groups on 9,789
first mergers from the small periods and a signed sample. It
does not check the asymptotic or the external input.
