# A smaller integer trajectory forced by the same odd clock

**PROPOSED.** This is an elementary consequence of the mixed-radix geometry
of [Tile](TILE.md). The second sequence exists for every summable clock,
even without an ordinary launch. On an escape it gives two nearby
integer tracks with complementary additive terms. Their prime factors
can be followed across some steps exactly.

Use the notation $a_i,T_i,h_i$ of Tile (1), with
$$
 E_i=\frac1{3h_i}\sum_{j\ge i}h_j,\qquad
                  2^{a_i}E_{i+1}=3E_i-1.
$$
Here $E_i\ge1$ since $h_{i+1}/h_i\ge2/3$.
Call a sequence of positive integers $d_i$ a companion if
$$
   2^{a_i}d_{i+1}=3d_i+\epsilon_i,\qquad
    \epsilon_i\in\{-1,0,1\},\qquad h_i d_i\to0.                    \tag{1}
$$

**Theorem.** Every clock in Tile (1) admits a smallest and a largest
companion in the coordinatewise order, possibly equal. Write $D_i$ for
the largest. All companions satisfy $d_i\le D_i\le E_i$.
For an ordinary positive escaping orbit $x_i$ on this clock,
$$
       d_i\le x_i,\qquad d_i/x_i\to0,\qquad
 2^{a_i}(x_{i+1}\pm d_{i+1})=3(x_i\pm d_i)+(1\pm\epsilon_i).       \tag{2}
$$
The distance from the central binary point of the tile beginning at
date i to the first positive-width fiber in the positive integer
direction is exactly $2^{a_i}D_{i+1}$. Here distance means the smallest
positive integer translation, not the binary metric.

Let $\lambda=\liminf_n n^{-1}\log(1/h_n)$, equal on an escape to
$\liminf_n n^{-1}\log x_n$. Whenever $\lambda>0$, there are at most
$$
                     \left\lfloor \frac{1}{3(1-e^{-\lambda})}
                                     \right\rfloor                \tag{3}
$$
distinct companions. In particular for $\lambda>\log(6/5)$ there is
exactly one. Every companion, also for $\lambda=0$, satisfies
$$
 \sum_{\substack{0\le i<n\\ \epsilon_i=-1}}\frac1{d_i}
   \ \ge\ \frac{1}{\log(3/2)}
           \log\frac{3d_0}{\sum_{j\ge n}h_j}
                         \ \longrightarrow\ +\infty .              \tag{4}
$$
When $\lambda>0$, the lower limit of this sum divided by n is at
least $\lambda/\log(3/2)$. Thus on every exponentially escaping
ordinary orbit, a positive lower density of dates have both
$\epsilon_i=-1$ and bounded $d_i$ for **each** companion. More
precisely the lower density with $d_i\le M$ is at least
$\lambda/\log(3/2)-1/(M+1)$ for integral $M\ge1$.
At those dates all auxiliary-prime orders of $x_i+d_i$ transfer
unchanged to $x_{i+1}+d_{i+1}$.

## 1. Existence and extremality

The reverse step of (1) is deterministic:
$$
       d_i=P_{a_i}(d_{i+1}),\qquad
       P_a(k)=\left\lfloor\frac{2^a k+1}{3}\right\rfloor .
$$
This is a nondecreasing map of positive integers into positive
integers. For $N>i$ start at $d_N=1$ and apply the reverse maps down
to i. The result is nondecreasing in N since $P_a(1)\ge1$.
It is bounded above by
$$
         \frac{h_N}{h_i}+\frac{1}{3h_i}\sum_{j=i}^{N-1}h_j
$$
by telescoping $h_j d_j\le h_{j+1}d_{j+1}+h_j/3$. Hence these
integers stabilize at every fixed i. Their limits form a companion
since the limit is at most $E_i$ and $h_i E_i\to0$. They are
coordinatewise minimal by monotonicity. Also every companion
satisfies $d_i\le E_i$ by the same telescoping and (1).

To find the largest, use nonnegative integers k and
$$
 L_a(k)=\left\lfloor\frac{3k+1}{2^a}\right\rfloor,\qquad
 L_{i,j}=L_{a_{j-1}}\circ\cdots\circ L_{a_i},\qquad
 F_i(k)=\lim_{j\to\infty}\frac{h_j}{h_i} L_{i,j}(k).
$$
Take $L_{i,i}$ to be the identity. The successive differences of the
rescaled values are between $(2h_j/3-h_{j+1})/h_i$ and $h_j/(3h_i)$,
since the remainder upon division by $2^{a_j}$ is at most
$2^{a_j}-1$. These bounds are summable. Thus $F_i$ exists, is
nondecreasing with $F_i(0)=0$ and satisfies
$$
                  k+1-E_i\le F_i(k)\le k+E_i.
$$
Put $D_i=1+\max\{k\ge0:F_i(k)=0\}$. Then $1\le D_i\le E_i$.
The zeros at i are exactly the k with $L_{a_i}(k)\le D_{i+1}-1$,
giving $D_i=P_{a_i}(D_{i+1})$. Thus D is a companion.
For any other one, $L_{a_i}(d_i-1)\le d_{i+1}-1$ by (1).
Iterate to get $F_i(d_i-1)=0$, proving maximality.

On an ordinary escape $L_{a_i}(x_i)=x_{i+1}$ exactly, so
$F_i(x_i)=x_i+E_i>0$. In particular $x_i\ge D_i$. Also $h_i x_i$
has a positive limit by [Tile §4](TILE.md), proving the ratio
in (2). The remaining two equalities follow by addition and
subtraction.

## 2. Where the largest companion sits in the tile

For the clock beginning at i, normalize all its lengths by $h_i$.
Write $Z_i,f_i,W_i$ for its binary center, binary digit sum and
width function as in Tile. For $r\in\mathbb Z_{\ge0}$,
$$
 r-f_i(Z_i+r)+f_i(Z_i)
      =2^{a_i} F_{i+1}\left(\left\lfloor r/2^{a_i}\right\rfloor\right).
                                                                    \tag{5}
$$
Indeed the first binary digit block at $Z_i$ is zero and the next
remainder is $1+Z_{i+1}$ by (2) of Tile. Subsequent remainders are
$1+Z_j$, whose first block is 1. The remainder for a binary input z
with first block b is $3(z-b)/2^{a_i}$. Hence shifting the input by r
shifts the first remainder by $3\lfloor r/2^{a_i}\rfloor$. At each
subsequent index j a shift of $3k$ in the remainder becomes a shift of
$3 L_{a_j}(k)$. After j blocks the ordinary integer difference of the
two remainders, multiplied by the corresponding length ratio, is
exactly r minus the difference of the two real partial digit sums.
This finite equality follows by subtracting the two remainder
recursions, with every remainder difference an ordinary integer.
Passing to the limit gives (5) since $3h_{i+1}/h_i=2^{a_i}$.

Subtract (5) at $r-1$ from (5) at r. For positive r the left side
is $W_i(Z_i+r)$. The first strictly positive difference on the right
is at $r=2^{a_i}D_{i+1}$, as asserted.

## 3. Counting companions and following factors

Write $J_n=\sum_{j\ge n}h_j=3h_n E_n$. Then
$$
 \liminf_n\frac{-\log J_n}{n}=\lambda,\qquad
 \log(J_i/J_{i+1})=-\log(1-1/(3E_i)).
$$
The first equality follows from $J_n\ge h_n$ and the geometric
tail bound $h_j\le e^{-(\lambda-\delta)j}$ eventually for
$0<\delta<\lambda$. If $\lambda=0$ use $J_n\to0$.
Two distinct companions that have separated by some date can never
again coincide by the deterministic reverse step. Thus if there
are r distinct ones, eventually $E_i\ge r$ on all dates. Summing
the log increments shows $\lambda\le-\log(1-1/(3r))$, giving (3).

From (1),
$$
 \log\frac{d_0}{h_n d_n}
    =-\sum_{i<n}\log(1+\epsilon_i/(3d_i))
    \le\log(3/2)\sum_{i<n:\,\epsilon_i=-1}\frac1{d_i}.
$$
For the inequality, discard nonpositive terms and use
$-\log(1-t/3)\le t\log(3/2)$ on $[0,1]$ by convexity.
The bound $h_n d_n\le J_n/3$ proves (4). The lower density
statement follows by bounding the part with $d_i>M$ by $n/(M+1)$.

On any run $[i,j)$ with $\epsilon_k=-1$, (2) gives
$$
    2^{T_j-T_i}(x_j+d_j)=3^{j-i}(x_i+d_i).
$$
Consequently the transferred quantity is divisible by $2^{T_j-T_i}$
at the initial date and by $3^{j-i}$ at the terminal date, with the
same orders at all other primes. At a single date with $d_i\le M$
one also has $2^{a_i}\le3M-1$ from (1).
There must be infinitely many interruptions on a positive escape.
In fact $2^{j-i}\le x_i+d_i\le2x_i\ll(3/2)^i$, so
$j\le(\log_2 3)i+O(1)$ on every such run. Between date zero and n
the number of dates with $\epsilon_i\ne-1$ is at least
$\log n/\log(\log_2 3)-O(1)$ by iterating the bound on the lengths
between them. The same conclusion for $\epsilon_i\ne1$ follows from
$x_i-d_i>0$ eventually, using the other sign in (2).

## Limitation

If all $a_i$ belong to $\{1,2\}$ the constant sequence $d_i=1$
is already a companion whenever (1) of Tile holds. The extra track
alone need not be complex. Even exact transport of nearby factors
at a positive density of dates gives no assurance they cover most
entries of one common time-sum table. No contradiction with an
ordinary escape is claimed.

See [check_companion.py](check_companion.py) for finite checks.
