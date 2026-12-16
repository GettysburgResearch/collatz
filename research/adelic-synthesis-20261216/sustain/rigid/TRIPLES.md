# Only linearly many exceptional triple products on a high block

**PROPOSED, elementary.** Use consecutive positive odd states
$$
 2^{e_i}X_{i+1}=3X_i+1,\qquad 0\le i<L,\qquad L\ge1 .
$$
All logarithms of heights and gcds in this note are to base two.
Individual division counts and their sum are unrestricted. To
keep the comparisons simple we use the sufficient condition
$$
                     \min_i\log_2 X_i\ge 10^6 L.                 \tag{1}
$$
The constants are far from optimized.

## 1. Result

For any sample $A$ of $a$ dates from this block, **at most $O(a)$ pairs
of different unordered triples from A have the same product**.
Repetitions within a triple are permitted. Each product has at most
two unordered representations. Consequently
$$
  \#\{(i,j,k,l,m,n)\in A^6:X_iX_jX_k=X_lX_mX_n\}
                      =6a^3-9a^2+O(a).                         \tag{2}
$$
For uniform independent circle variables $z_p$ at the primes and
$\chi_i=\prod_p z_p^{v_p(X_i)}$, all complex weights satisfy
$$
 \mathbb E\left|\sum_i b_i\chi_i\right|^6
      \le 6\left(\sum_i|b_i|^2\right)^3+
                       O\left(\|b\|_\infty^4\sum_i |b_i|^2\right).
                                                                    \tag{3}
$$
There is no independence assumption on the trajectory.

A nontrivial equality must have the following chronological
pattern, where the symbols denote the actual states.
$$
            x\quad y\quad z\quad u\quad v\quad w,
                \qquad xuv=yzw .                               \tag{4}
$$
Only $y,z$ or $u,v$ may be two copies at one date. Each of the first
three positions belongs to at most a bounded number of such
equalities. Moreover
$$
        \log_2\gcd(x,y),\ \log_2\gcd(x,z)\ \ge\tfrac17\log_2 x,
   \qquad |\log_2 u-\log_2 w|,\ |\log_2 v-\log_2 w|\le 15L.     \tag{5}
$$
Thus a surviving equality requires two large prime overlaps
at the early end and near equality of log heights at the late end.
The proof uses the log heights to show that the same conditions
cannot hold for three representations.

[Weaver 160](https://rstation.ai/problems/collatz/papers/160)
proves two-factor uniqueness at a much smaller height and
[Weaver 163](https://rstation.ai/problems/collatz/papers/163)
treats higher orders at bounded total division. [Bands](BANDS.md)
gives a moment bound at every order without that division bound.
Here we count the actual exceptional triples across all drops.
We have not proved that (4) never occurs, or settled the
[unrestricted linear correction gap](https://rstation.ai/r/collatz/posts/81#comment-SHs2TGtlUywzsFu4).

## 2. Log alignment and elementary gcd bounds

Write $T_i=\log_2 X_i$, $s_i=\sum_{j<i}e_j$ and
$$
 h_i=\ln(1+1/(3X_i)),\qquad F_i=\sum_{j<i} h_j .
$$
Use natural logs only for the additive corrections. For $i<j$,
$$
 \begin{aligned}
 T_j&\le T_i+j-i,\\
 \log_2\gcd(X_i,X_j)
       &\le T_i-T_{j-1}+4L\le T_i-T_j+5L.
 \end{aligned}\tag{6}
$$
Indeed a common divisor divides the positive intercept
$\sum_{k=i}^{j-1}3^{j-k-1}2^{s_k-s_i}<3^{j-i}2^{s_{j-1}-s_i}$.
Also $s_{j-1}-s_i\le 2(j-1-i)+T_i-T_{j-1}$ by multiplying
$2^{e_i}X_{i+1}\le4X_i$. In particular dates in this block
cannot have equal states. For a product dividing another product
we repeatedly use $\gcd(q,ab)\le\gcd(q,a)\gcd(q,b)$.

Suppose two different unordered triples have equal products.
Cancel common factors by dates. Let $c_i$ count signed occurrences,
so that $\sum c_i=0$ and each sign occurs at most three times.
Use n for the latest remaining date, give it negative sign,
and put $C_j=\sum_{i\le j}c_i$. We have
$$
                  0=\sum_{i\le n}c_i F_i
                    =-\sum_{j<n} C_j h_j.                     \tag{7}
$$
In fact by the product equality the first sum is $J\ln2-I\ln3$
with $I=\sum i c_i$, $J=\sum s_i c_i$. Its magnitude is at most
$L/\min_i X_i$ by the second expression, and $|I|\le3L$.
Thus $|J|\le7L$. If nonzero, the log difference has magnitude
at least $2^{-7L}$, by comparing distinct integer powers when
the exponents have the same sign and trivially otherwise.
This proves (7).

## 3. The last change of cumulative sign

We have $C_{n-1}\ge1$. By (7) there is a last $i<n$ with
$C_i<0$. Use $H=T_{n-1}$, $w=X_n$, $W=T_n$ and $D=H-W$.
Then
$$
      \frac1{4X_{n-1}}\le h_{n-1}\le 3\sum_{j\le i}h_j
                                 \le L2^L/X_i .
$$
Thus $T_i\le H+3L$. All dates from i through $n-1$ have log
height in $[H-L,H+4L]$, and $W\le H+1$. By (6) the log gcd
of any two distinct dates from i through n is at most $9L$.

Call the dates **strictly after** i the final part. It has at
least one more positive occurrence than negative occurrences
since its signed total is $-C_i$. It includes w with negative
sign. At least one positive occurrence must be earlier, since
otherwise w divides a product of at most three factors in the
final part all with log gcd at most $9L$ with w. Thus all three
positive occurrences are needed. There was no cancellation.
The final part has just two positive occurrences $u,v$ (in order)
and w. The early part has one positive x and two negatives $y,z$
(in order), with the position of x still to be determined.
This reasoning already excludes an equality of different pairs
by adjoining the same factor on both sides.

Write $T_b=\log_2 b$ for a named state b from now on, and
$d_b=T_b-H$ for $b=x,y,z$. Thus $d_b\ge-L$ and $D\ge-1$. From
(4) as a product equality and the near heights of $u,v$,
$$
 \begin{aligned}
          |d_y+d_z-d_x-D|&\le 10L,\\
        \log_2\gcd(x,w)&\ge W-18L,\\
                         d_x&\ge W-22L.
 \end{aligned}\tag{8}
$$
Indeed w divides $xuv$, and the last inequality uses the first
gcd bound in (6) at date n.

## 4. A short expansion at the second negative occurrence

For states $a,b$ in chronological order write
$R(a,b)=F_{\mathrm{date}(b)}-F_{\mathrm{date}(a)}$. We will use
$$
 d_z\le H-9L
       \quad\Longrightarrow\quad
 |R(z,u)-R(v,w)|\ge 2^{-H-d_z-3L}.                              \tag{9}
$$
All corrections on the left come from dates before n. To see
this, restart the word at z with local dates $0,\ldots,m$ ending
at w. Write $S_j$ for local division sums and
$B_k=\sum_{j<k}2^{S_j}/3^{j+1}$. Then the correction through
k is $\ln(1+B_k/z)$. Every state before w on this segment has
log height at least $H-L$ by (6). Hence
$B_m/z\le L2^{L-H}$, by exponentiating the sum of corrections
and using (1).

If u and v are at local dates $a,b$, the linear term of the
difference in (9) is $(B_a+B_b-B_m)/z$. Its numerator before
division by z, multiplied by $3^m$, is an odd integer. Indeed
$a,b\ge1$, so the initial $1/3$ has net coefficient one, while
every later summand has an even numerator. The linear term has
magnitude at least $2^{-H-d_z-2L}$. The error has magnitude at
most $(3/2)(B_m/z)^2\le2^{5L-2H}$ by the quadratic error bound
for $\ln(1+t)$ at $t\ge0$. This proves (9). The argument is
limited to the indicated range of $d_z$. It does not assume a
linear correction gap for an arbitrary long division clock.

## 5. Determining the early order

First suppose both y and z precede x. The divisibility
$x\mid yzw$ and (6) give
$$
 H+d_x\le d_y+d_z-2d_x+10L+W\le H-d_x+20L
$$
by (8). This contradicts $d_x\ge W-22L$.

If y precedes x and x precedes z, the same divisibility gives
$$
 H+d_x\le d_y-d_z+10L+W\le H+d_x-2d_z+20L .
$$
So $d_z\le10L$. Now (7) gives
$|R(z,u)-R(v,w)|=R(y,x)$. The latter is at most
$2^{2L-H-d_x}$ by the growth bound in (6) applied backward
from x. Thus (9) forces $d_x\le d_z+5L$, again impossible.

This leaves x first. Then
$$
 H+d_x\le2d_x-d_y-d_z+10L+W\le H+d_x-2D+20L .
$$
In particular $D\le10L$, proving the near-height part of (5).
If $d_z\le H-9L$, use (7) in the form
$|R(z,u)-R(v,w)|=R(x,y)\le 2^{2L-H-d_y}$.
Now (9) gives $d_y\le d_z+5L$. On the other hand
$d_y+d_z\ge H-32L$ by (8). Together and including the
case $d_z>H-9L$, this proves
$$
                         d_z\ge H/2-19L .                       \tag{10}
$$

The total log-gcd bound on x used above is nearly an equality.
For instance subtract the allowances $d_x-d_z+5L$ and W for
$\gcd(x,z)$ and $\gcd(x,w)$ to obtain
$$
 \log_2\gcd(x,y)\ge d_z-L-5L,
     \qquad \log_2\gcd(x,z)\ge d_y-6L\ge d_z-7L.                \tag{11}
$$
Also $y\mid xuv$ gives $H+d_y\le d_x-d_y+5L+2H+10L$.
Using (8) yields $d_y\le d_z+H+26L$ and then
$T_x\le2H+2d_z+37L\le6d_z+113L$ by (10).
In view of (1), (11) proves the remaining bounds of (5).

If a product had three different representations, order them by
their first date, necessarily distinct by the no-cancellation
conclusion. The middle representation playing $y,z,w$ in the
first comparison would satisfy $T_z-T_w\ge H/2-20L$ by (10).
Its second and third entries playing $u,v$ in the next comparison
would have log heights within $6L$ of one another. This is
impossible. This argument also permits repeated factors.

## 6. Counting all the exceptions

For any fixed state b there are fewer than $20000$ other dates j
with
$$
         T_j\le 7T_b,\qquad
           \log_2\gcd(b,X_j)\ge T_b/8 .
$$
Partition the available heights into intervals of width $T_b/256$.
If ten dates fell in one interval, their pairwise log gcds
would be at most $T_b/200$ by (1) and (6). The log lcm of
the ten divisors $\gcd(b,X_j)$ would be at least
$(10/8-45/200)T_b>T_b$, by subtracting all pairwise minimum
orders from the sum of orders prime by prime. This is impossible.
There are at most 1793 intervals.

By (5) and (6), for fixed x both y and z are on this list for x.
Conversely for fixed y or z, x is on its list, since $T_x\ge
T_y-L,T_z-L$ and $T_x\le 7\min(T_y,T_z)$. For each given
$x,y,z$ the final tuple is unique. In fact all candidate
$u,v,w$ are within $30L$ in log height of $T_y+T_z-T_x$ by
(5) and the product equation. Distinct states among them have
log gcd at most $65L$. Comparing two candidates gives
$uv w'=u'v'w$. Any uncancelled factor would have log height
at most $195L$, impossible. The equal signed multiplicities
identify the tuple since w is distinct from u and v in each one.
This proves bounded incidence at each of $x,y,z$ and the linear
count on every sample.

The ordered contribution of the identical-multiset pairs to
(2) is $36\binom a3+9a(a-1)+a=6a^3-9a^2+4a$. Each other
unordered pair gives at most 72 ordered contributions, proving
(2). In (3) use character orthogonality. The identical-multiset
part is at most $6(\sum|b_i|^2)^3$ by the multinomial formula.
For each other pair bound four factors by $\|b\|_\infty$ and
the factors at $x,y$ in absolute product by
$(|b_x|^2+|b_y|^2)/2$. The bounded incidence just proved gives
(3).

[check_triples.py](check_triples.py) tests the finite alignment,
expansion, incidence inequalities and moment counts. This is
a local restriction on one actual orbit, including at an
exceptional start. No opposing lower bound on the collisions
of an escape or a cycle is known here.
