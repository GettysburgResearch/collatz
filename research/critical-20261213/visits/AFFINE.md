# An elementary effective version via simultaneous swaps

**Proposed theorem.** Use the notation and equations of
[OVERLAP](OVERLAP.md). In any interval of $2^K$ consecutive positive
integers, the number satisfying (1) is at most
$$
         8(K+1)^2 2^{(h-\eta)K}
$$
with the following parameters, for every $K\ge10^{15}$.
$$
 r=10^{-5},\qquad d=3\cdot10^{-7},\qquad
 \eta=\epsilon=10^{-12}.
$$
The only separation of powers used below is the elementary
[LOG estimate](https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md).

Fix $u,Q,l$ as in OVERLAP and suppose $M\ge2^{(h-\eta)K}$.
Throughout, $\log_2(100K)<10^{-13}K$. By (5),
$-\epsilon\le t<2.1\cdot10^{-12}$ and $g<4\cdot10^{-9}$.
If $A$ is injective on the used middle words modulo $2^s$,
the count in §4 applies directly. In (8), the first left side
is at most $d\log_2(e/d)<7\cdot10^{-6}$ while the right side
exceeds $9\cdot10^{-6}$. The second left side exceeds
$1.5\cdot10^{-8}$ while the right side is below $7\cdot10^{-9}$.
Thus the two ratios to the Cauchy lower bound sum to at most
$(1+4K)2^{-8\cdot10^{-9}K}<1$.

## 1. If two middle words give the same shift

By (6), reducing by the gcd, there are coprime positive $a,c$ with
$$
 3^Q a-2^K c=D\ne0,\qquad a,c,|D|\le 2^{\sigma K},
 \qquad \sigma=2\cdot10^{-5}.
$$
Indeed $0<a<2^{v+1}$ before reduction and $c\le2^{v+tK+2}$.
We have $c/a\ne2^i3^j$ for all integers $i,j$. Otherwise
$|i|,|j|\le\sigma K$ and
$$
 |2^{K+i}3^{-(Q-j)}-1|=|D|/(3^Q a)<2^{-0.9K}.
$$
Since $1\le Q-j\le K+i\le2(Q-j)$ and $Q-j\le K$, LOG gives
a lower bound $2^{-378}K^{-52}$, a contradiction.

For each start $n$, put $x=n\bmod 2^K$ in $[0,2^K)$, and write
$n=x+2^K H$. There are at most two $H$. Let $z=T^K n$.
Using the parity word $UV$ of $x$ gives
$$
             a z-c x = a3^Q H + w,
 \qquad w=\frac{D x+aD_{UV}}{2^K}.
$$
By (1), $D_{UV}/3^Q\le K2^{\epsilon K}$, so at most
$2^{3\cdot10^{-5}K}$ integers $w$ occur. Fix $H,w$.
The pairs $(x,z)$ lie on the integer line
$$
                   x=x_*+a y,\qquad z=z_*+c y .
$$
The parameter $y$ lies in an interval with at most $2^K$ integers.

Set $A_0=v_2(a)$ and $C_0=v_2(c)$. The first $A_0$ parities of $x$
are fixed, as are the first $C_0$ parities of $z$. After these steps,
$$
       X=T^{A_0}x=X_*+a' y,\qquad Z=T^{C_0}z=Z_*+c' y,
$$
where $a',c'$ are odd and at most $2^{10^{-4}K}$. Indeed the slopes
are $a,c$ divided by their powers of two and multiplied by powers of
three of exponent at most $\sigma K$. Thus $c'/a'$ is not a power
of three. The integer $w'=a' Z-c' X$ is fixed, of arbitrary size.

## 2. Comparing parity words on the line

Let $L=K-v-\lceil\sigma K\rceil$, so $K-L<4\cdot10^{-5}K$.
Read the length-$L$ parity words $E,F$ at $X,Z$, of grades $p,q'$.
All their prefixes have log slopes at least $-3\cdot10^{-5}K$,
by (1), since the omitted pieces can add at most $\sigma K$ to
the drift and the drift at $K$ is $tK$. The $X$ word is inside
the first $K$ bits of $x$ and hence of $n$. The $Z$ word ends
by step $K+s$. With $\mu(P)=\alpha^{|P|_1}(1-\alpha)^{L-|P|_1}$
we get
$$
 \mu(E),\mu(F)\ge2^{-hL-2\cdot10^{-5}K},\qquad
 D_E/3^p, D_F/3^{q'}\le L2^{3\cdot10^{-5}K}.
$$
Each $E$ fixes $y\bmod 2^L$, leaving at most $2^{4\cdot10^{-5}K}$
choices in the interval. Equation (7) of OVERLAP applies to the
paired words as $y$ runs modulo $2^L$, since both slopes are odd.
Thus pairs at Hamming distance at least $.004K$ contribute, after
summing over $H,w$ and lifts, at most
$$
  2\cdot2^{hK+(3+4+2)10^{-5}K-.05\cdot.004K}\le2^{(h-.0001)K}.
$$

Pair the positions $(0,1),(2,3),\ldots$ of $E$ and count the
mixed pairs $01,10$ by $J$. The sum of $\mu(E)2^{-J}$ over all
words is $(1-\alpha(1-\alpha))^{\lfloor L/2\rfloor}$ by plain
multiplication. Hence the $\mu$-mass with $J<.16K$ is at most
$2^{.16K}(.77)^{\lfloor L/2\rfloor}<2^{-.02K}$, since
$1-\alpha(1-\alpha)<.77$. Including the same factors as above,
these contribute at most $2^{(h-.019)K}$.

## 3. Recovering swap choices from two valuations

It remains to count pairs with $J\ge .16K$ and fewer than $.004K$
disagreements. Fix their disagreement set, with at most
$2^{H_2(.004)K}<2^{.038K}$ choices. Then $F$ is determined by $E$.
Put $P=\max(p,q')$. Since $p\le Q$ and $P\le p+.004K$,
we have $3^P/2^L\le2^{.0065K}$. Define the integer
$$
 J_* = a'3^{P-q'} T^L Z-c'3^{P-p} T^L X .
$$
For fixed grades $p,q'$ this lies in an interval with at most
$2^{.007K}$ integers. Indeed
$$
 2^L J_* =3^P w' + a'3^{P-q'}D_F-c'3^{P-p}D_E,                    \tag{A}
$$
and after division by $2^L$ the last two terms have total absolute
value at most $2L\cdot 2^{(.0065+.0001+.00003)K}$.

At least $.156K$ of the mixed pairs have no disagreement.
For each such pair at $i$, one may swap $01$ with $10$ in both
words while keeping the disagreement set. Write $p_i,q'_i$ for
the grades before $i$. They are unchanged at all pair boundaries.
A swap changes the right side of (A) by plus or minus
$$
     2^i\big(a'3^{P-q'_{i+2}}-c'3^{P-p_{i+2}}\big).              \tag{B}
$$
This follows since the local $D$ values for $01,10$ are $2,1$.
There is no zero factor since $c'/a'$ is not a power of three.

Separate the eligible pairs according as the two summands in
parentheses have different or equal 3-adic valuations. In the first
group the valuation of (B) is the smaller of the two, and these
minima strictly decrease with the pair index, since each matched
mixed pair uses an odd bit on both sides. In the second group
$q'_{i+2}-p_{i+2}=v_3(a')-v_3(c')$ is constant, so the
2-adic valuation of (B) is $i$ plus a fixed number.

Take the larger group, with a fixed rule at ties. All its
$\ge.078K$ orientations are uniquely determined by $J_*$ and the
other positions. Indeed the difference of two distinct choices
would sum nonzero signed terms (B) with distinct valuations at
the same prime and hence could not vanish.

For clarity, at a fixed disagreement set take the full classes
of binary words $E$ obtained by varying these orientations.
The eligible set, both groups and the larger-group choice are
unchanged under the swaps. Each class has at least $2^{.078K}$
words of equal $\mu$-weight, whether or not every word occurs.
The grades are constant in a class. Thus for each $H,w$ and
disagreement set there are at most
$$
          2^{hL+2\cdot10^{-5}K-.078K+.007K}
$$
admissible words $E$, using the weight lower bound on classes
containing any admissible word. Including the disagreement sets,
lifts, $H,w$ gives at most $2^{(h-.032)K}$ starts. Together the
three bounds contradict $M\ge2^{(h-\eta)K}$. Summing over the
at most $8(K+1)^2$ parameter choices proves the theorem.
