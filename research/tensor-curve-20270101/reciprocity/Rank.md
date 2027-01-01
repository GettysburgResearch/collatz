# Multiplicative rank near a large state and two signs at one prime

**Explore · PROPOSED written proof.** Sections 1–3 are elementary.
Section 4 uses classical character orthogonality and the prime number
theorem. Only the joint assertion with elliptic signs in §5 uses
[Signs S1](../Signs.md), conditional on [Curves C2](../Curves.md)
and its stated preprint inputs. No result about random signs is
assumed of the parities of an ordinary trajectory.

Use the ordinary odd map $2^{a_i}x_{i+1}=3x_i+1$ for positive odd
states and $a_i\ge1$. Write
$$
 X=x_0,\qquad H=\log_2 X,\qquad A_i=\sum_{j<i}a_j,\qquad
 r_i=1+\frac1{3x_i},\quad j_i=r_i^2.
$$
All unmarked logs are binary. Rank of positive rationals means the
rank of their prime valuation vectors over $\mathbb Q$. The $j_i$
are the invariants used in Curves.

## 1. A short product cannot be exactly one

Choose any $h\ge1$ distinct indices $i$ with $A_{i+1}\le L$.
Let $B,K\ge1$ be integers with
$$
 B<3^{K(K+1)/2},\qquad
 H>(K\log 3+K+1)L+\log(4KhB).                                  \tag{1}
$$
For any integers $|e_i|\le B$, some nonzero, supported on these
indices,
$$
                  \prod_i r_i^{e_i}\ne1 .                         \tag{2}
$$
The same applies to $j_i$ by positivity. The clock condition
is checked through the **end** of the last selected departure.
There is no preceding minimum, no assumption of typicality and
no hypothesis that the states are distinct.

Put $c_0=0$ and
$$
        c_i=\sum_{s<i}2^{A_s}/3^{s+1},\qquad
        2^{A_i}x_i=3^i(X+c_i).
$$
Then $r_i=(X+c_{i+1})/(X+c_i)$ and for $j>i$,
$$
          v_3(c_j-c_i)=-j .                                      \tag{3}
$$
This follows from the last summand. For all dates in use,
$c_i$ lies in $[0,2^L]$ and has denominator dividing
$3^{\lfloor L\rfloor}$.

Extend the exponents by zero and set $u_i=e_{i-1}-e_i$ with
$e_{-1}=0$. Let $t$ be the last index with $u_t\ne0$. In
particular $u_t=e_{t-1}$ and $\sum |u_i|\le2hB$. The moments
$M_k=\sum_i u_i c_i^k$ satisfy $M_0=0$, with the zeroth power
interpreted as one. Some $M_k\ne0$ for $1\le k\le K$.
Indeed if all vanished, $t>K$ by Vandermonde. Use the polynomial
$$
                Q(z)=\prod_{j=t-K}^{t-1}(z-c_j).
$$
In $\sum u_i Q(c_i)=0$, (3) gives $v_3(Q(c_t))=-Kt$.
At every $i<t-K$ the valuation is
$-\sum_{j=t-K}^{t-1}j=-Kt+K(K+1)/2$. All other terms vanish.
Hence $3^{K(K+1)/2}$ divides $u_t$, contradicting (1). The
quadratic power of $K$ here is useful when $B$ grows.

For the first nonzero such $k$, $|M_k|\ge3^{-kL}$.
The natural log of the product in (2) is
$$
      \sum_i u_i\ln(1+c_i/X)
         =\frac{(-1)^{k+1}M_k}{k X^k}
               +\mathcal E,\qquad
       |\mathcal E|\le 4hB (2^L/X)^{k+1}.
$$
Use $2^L/X<1/2$ and the power series for the logarithm.
The error is smaller than the displayed main term by (1).
This proves (2).

For comparison, the rational height of the nontrivial product
in (2) is at least $2^{H-L}/(4hB)$. This part just uses
closeness to one. Indeed $x_i\ge X2^{-L}$, so the absolute log
is at most $hB 2^{L-H}/3$ in natural units, and a nonzero
difference from one is at least the reciprocal of the denominator.

## 2. Rank, deletions and a count of products

Fix $D>0$. For all sufficiently large $H$ take
$$
      B=\lceil H^D\rceil,\qquad
      L\le c_D H/\sqrt{\log H}.
$$
With $K=\lceil2\sqrt{(1+D)\log H}\rceil$ and $c_D>0$
sufficiently small, (1) holds since $h\le L$. The rank $R$
on **any** such list of $h$ departures satisfies
$$
               R\ge\left(\frac{D}{D+2}-o(1)\right)h.              \tag{4}
$$
In particular one can approach full rational rank to any fixed
accuracy by adjusting the clock constant.

To prove this, take all $(B+1)^h$ products of the $r_i$ with
exponents in $[0,B]$. They are distinct by (2). Project the
valuation vectors injectively on their span to $R$ pivot
coordinates. Each projected entry is an integer of magnitude
$O(hB(H+L+1))$ since $x_i\le X2^i$. Hence
$$
           (B+1)^h\le (1+C hB(H+L+1))^R
$$
for an absolute $C$, giving (4). Squaring preserves rank.
Deleting any $b$ prime coordinates decreases it by at most $b$.
In particular the states at the selected dates and their next
odd states have rank at least $R-2$ outside two and three by
$r_i=2^{a_i}x_{i+1}/(3x_i)$.

There is also a version with a fixed exponent budget. Taking
$B=K=1$ in (1) gives **all distinct subset products** of the
$r_i$ on a clock interval of length $H/4$ for large $H$.
For general $B$ in (1), even after deleting $b$ primes there
is a set of at least
$$
       (B+1)^h/(1+C h B(H+L+1))^b
$$
products from the preceding box with pairwise distance at least
$H-L-\log(4hB)$ in the norm $\sum_{p\text{ retained}} |v_p|\log p$.
Group them by equality on the deleted coordinates and take the
largest group. Each quotient of two distinct members has the
height bound in §1, entirely on the retained coordinates.

## 3. Record windows

Suppose $Y$ is a record maximum reached along a fixed escaping
positive odd orbit, or the maximum on a cycle of least odd
period. Put $V=\log Y$, and look back $n$ odd steps. Use this
window's first state as $X$. Since each step increases by at most
a factor two, $V-n\le H\le V$. The total division clock is at
most $2n$, by multiplying $2^{a_i}x_{i+1}\le4 x_i$ and using
$X\le Y$. Consequently for large $V$ the rank of the states
in the window of length $n=\lfloor c V/\sqrt{\log V}\rfloor$
is $\gg V/\sqrt{\log V}$ for small absolute $c>0$, even after
deleting a sufficiently small multiple of this many primes.
With $n=\lfloor V/10\rfloor$ the correction factors have
$2^n$ distinct subset products. There are enough preceding dates
on an escape since $V\le\log x_{\rm start}+$ the date of the
record. On a cycle one may simply take dates cyclically. Equation
(2) itself prevents repetitions within the stated lists.

These are bounds in terms of the **maximum**. In [PR 237][orbit],
[Classes][classes] uses a Taylor argument for rank modulo powers on
a shorter clock range, [Private][private] obtains private primes
at typical low dates, and [Quadratic][quadratic] gives much larger
ranks in the log of a floor on long paths with enough low tests.
The estimates here concern rational rank, including at individual
high records. They give no lower bound for rank modulo two.

## 4. Simultaneous character signs

Take $h$ distinct dates as in §1 with
$L\le c H/\sqrt{\log H}$ for a sufficiently small absolute $c>0$.
Use the smooth prime law of Curves at scale
$$
                         P\ge H^{C(h+1)}                         \tag{5}
$$
for an absolute sufficiently large $C$. At the chosen prime $p$
take one uniform multiplicative character $\chi$ of
$\mathbb F_p^\times$, including the trivial character in the draw.
Read a bit at each date according as $\operatorname{Re}\chi(j_i)>0$.
At a nonunit or undefined reduction use bit zero. Then every
specified word has probability
$$
                    2^{-h}(1+O(H^{-2})).                         \tag{6}
$$
The character is common to every date. Even the conditional
version given $p$ holds outside a set of primes of probability
$O(4^{-h}H^{-10})$.

Indeed take $B=\lceil H^6\rceil$ in §2. For each nonzero
integer vector with $|e_i|\le B$, the numerator of
$\prod j_i^{e_i}-1$ is a nonzero integer by (2), with log
magnitude $O(h B H)$. The smooth law assigns total weight
$O(h B H/P)$ to its prime divisors by the prime number theorem
and boundedness of the smooth weight. Include also the primes
dividing any numerator or denominator of $j_i$ in the excluded
set. Thus the total exclusion probability is
$$
             O\big((2B+1)^h h B H/P\big)\ll4^{-h}H^{-10}.
$$
At every remaining prime, character orthogonality gives exact
agreement of the joint moments with independent Haar circle
points for all these frequencies. This also proves agreement
for every trigonometric polynomial of coordinate degrees at
most $B$.

Here is the box approximation for a relative error in (6).
For a half circle $I$ use angles in $\mathbb R/\mathbb Z$
and let $I^+$ enlarge both ends by $\epsilon=B^{-1/2}$.
Convolve its indicator with the Fejér kernel
$$
       K_B(t)=B^{-1}\left|\sum_{j=0}^{B-1} e^{2\pi i jt}\right|^2.
$$
Its integral is one and its integral on $\|t\|>\epsilon$ is
$O(1/(B\epsilon))$ by the geometric sum formula. Adding this
tail integral to the convolution gives a nonnegative upper
polynomial $U$ for $1_I$ including both endpoints, with
integral $1/2+O(B^{-1/2})$. Subtract the corresponding upper
polynomial for the complement from one for a lower polynomial
$V$. These bounds cover either convention at zero real part.
For $f_i$ the desired indicators,
$$
   0\le\prod U_i-\prod f_i
        \le\sum_i (U_i-V_i)\prod_{j\ne i}U_j .
$$
Apply the moment agreement to the polynomials. The integral of
the upper product is $2^{-h}(1+O(h B^{-1/2}))$ and that of the
last bound is $O(2^{-h} h B^{-1/2})$. This proves the relative
error at good primes since $h\le H$, and the exclusion probability
is small enough to give (6).

## 5. Two simultaneous tests at the same prime

Assume [Signs S1](../Signs.md) with the cited inputs. Require
$3\nmid x_i$ at the selected dates, automatic for $i\ge1$. Use
at each date both the bit of §4 and the sign bit of the normalized
elliptic trace $z_p(x_i)$ in Curves. Under (5), increasing $C$
if necessary, **every specified pair of words** has probability
$$
                         4^{-h}(1+O(H^{-2})).                     \tag{7}
$$
The $x_i$ at selected dates are distinct by (2), since equality
would give $r_i=r_j$. Apply Signs (3) with accuracy exponent
three, list size $h$, and expansion budget $h+\lceil8\log H\rceil$.
The log input size in that estimate is $O(h H)$. Its error
is $O(2^{-h}H^{-2})$ by (5), using $\log^2(2P)\ll P^{1/4}$.
Now condition on the very same prime. Outside the small exclusion
of §4 the conditional character probability is (6) regardless
of the elliptic signs. The omitted mass is $O(4^{-h}H^{-10})$.
This proves (7).

These tests randomize the prime and character **after fixing**
the ordinary orbit. They give no randomness estimate for the
actual valuations $a_i$ and no exclusion of a cycle or escape.

## 6. Endpoint divisibility and bounded checks

The endpoint divisibility in §1 is sharp for the moment problem.
Take $K+1$ successive unit gaps, realized, for instance, by a
large $X\equiv-1\pmod{2^{K+2}}$. Then $c_i=1-(2/3)^i$.
Define the $u_i$ by
$$
        \sum_{i=0}^{K+1}u_i z^i=\prod_{j=0}^{K}(3^j z-2^j).
$$
The right side vanishes at $(2/3)^j$ for $0\le j\le K$.
Expanding $c_i^k$ now gives $M_0=\cdots=M_K=0$ and
$M_{K+1}\ne0$. The last coefficient is exactly
$3^{K(K+1)/2}$. This example only concerns the moment test.

Run `python -B check_rank.py` here. The [script](check_rank.py)
constructs large ordinary starts with prescribed short gap lists,
checks 9,172 signed products and their moments using rational
arithmetic, and checks the endpoint examples through $K=12$.
It does not test an asymptotic estimate.

[classes]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/divisors/CLASSES.md
[private]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/divisors/PRIVATE.md
[quadratic]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/divisors/QUADRATIC.md
[orbit]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/fields/ORBIT.md
