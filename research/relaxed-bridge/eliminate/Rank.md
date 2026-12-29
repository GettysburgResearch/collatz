# Ordinary minimum-rank diagrams with one clock unrestricted

**Explore · PROPOSED.** We use the arithmetic rank and the precise
meaning of an ordinary merger from
[MINIMUM_RANK](../../astra-critical-mass/MINIMUM_RANK.md). This is a
relative-density extension of
[T-ASTRA-030](../../astra-critical-mass/CLOCK_DEFECT.md) in a different
clock regime. No edit is allowed on either arm.

Write $T_0(x)=x/2$, $T_1(x)=(3x+1)/2$, and $T(x)=T_{x\bmod 2}(x)$.
For positive integers put

$$
       Z(x)=2x+1,\qquad h(x)=v_3(Z(x)),\qquad P(x)=Z(x)^2/3^{h(x)}.
$$

A reduction at forward date $b$ means
$T^b(n)=T^L(m)$ with $P(m)<P(n)$ and $m>0$. Both clocks may be zero.
The donor $m$ can exceed $n$. A complete family for all $n>1$ would
settle ordinary Collatz by induction on $P$. We obtain a classification
in thin progressions and a lower bound on one clock in a family where
reduction is guaranteed.

## 1. Classification

Take $X\to\infty$, a fixed $0<\eta<1$, and integers satisfying

$$
 H\longrightarrow\infty,\qquad H\le (\log_2 X)/200,\qquad
 0\le B\le C\le (\log_2 X)/500.
$$

Sample uniformly from a single class

$$
             X\le n<2X,\qquad n\equiv r\pmod {2^C},\qquad h(n)=H.
                                                               \tag{1}
$$

The class fixes the first $C$ parities. Let $a_b$ count the odd
ones through $b$ departures. Require just

$$
           4^B/(18/5)^{a_B}\le (6/5)^{(1-\eta)H}.              \tag{2}
$$

For a parity word $v$ in chronological order, let $T_v$ apply those
formal affine branches and write $|v|$ for its length and $q_v$ for
its odd count. The shifted offset $B_v$ is defined by

$$
              2^{|v|}Z(T_v(x))=3^{q_v}Z(x)+B_v.
$$

**Theorem.** With relative probability $1-o(1)$ in (1), every reduction
at any date $b\le B$, even allowing **arbitrary finite** $L$, has the
following form. With $v$ the actual source prefix and $w$ the donor word,

$$
 L=b,\qquad B_w=B_v,\qquad d=q_w-q_v>0,\qquad
 Z(m)=Z(n)/3^d.                                               \tag{3}
$$

Conversely every word satisfying the first three conditions in (3)
gives that physical reduction on the **entire** class. The error is
uniform for fixed $\eta$. Thus the existence question through $B$ has a
finite test which is exact up to a vanishing relative exception. One can
check just date $B$ for existence by continuing both arms ordinarily.

Condition (2) is monotone in the forward date since its left side grows
by $4$ or $10/9$ at each step. In particular $B<2H$ and $B-a_B<H$.
This permits $B=\lfloor1.7H\rfloor$ for a prefix of all ones when
$\eta=1/100$ and $C$ is large enough. Such a prefix cannot admit (3),
since already $a_b=b$.

## 2. Long comparison paths and very large donors

Set $T_* = \lfloor 0.6\log_2 X\rfloor$, $R=\lfloor X^{0.98}\rfloor$,
$U=X^{1.003}$ and $V=100X^{1.006}$. By [AllClocks](AllClocks.md), among
all starts up to $V$, only $O(X^{0.989})$ fail to visit $[1,R]$ by
$T_*$. A lower-rank donor need not lie in this range. However, for
$m>U$ write $Z(m)=3^j u$ and use $P(m)<P(n)$. Then

$$
       1\le u<5X\cdot 3^{-(H+j)/2},\qquad
       3^{(j-H)/2}>2U/(5X).
$$

Summing the first upper bound for the number of positive $u$ over
all such $j$ gives $O(X^2/(U3^H))=O(X^{0.997}/3^H)$ possible large
donors, uniformly over all $n$ in (1). There is no rounding term
per $j$ since positive integers below a real threshold are at most that
threshold in number.

Take as seeds those possible large donors, the exceptional starts up to
$U$, and every start up to $R$. Every point reached from any eligible
$m$ after $L\ge T_*$ steps belongs to their forward union. As in
[AllClocks](AllClocks.md), follow each seed up to but excluding its
next positive-time visit to $[1,R]$, possibly forever. These segments
cover the union. Above $R$, only the last $T_*$ positions of a finite
segment can be within $T_*$ steps of a low visit. All other points
up to $V$ above $R$ count against the $O(X^{0.989})$ exceptions.
Hence at most

$$
              O\big(T_*(X^{0.989}+X^{0.997}/3^H)\big)
$$

distinct points of the union lie up to $V$. Every $Y=T^b(n)$ is
at most $(3/2)^B(n+1)\le V$, and is injective in $n$ with $b$ fixed
in (1). The class has size $(2/3)X/(2^C3^H)+O(1)$ by CRT. Since
$2^C3^H\le X^{0.010}$ and $2^C\le X^{0.002}$, a union bound over
$b\le B$ removes a fraction $o(1)$. This deals with every $L\ge T_*$.

## 3. The defect of a short comparison

Fix $b\le B$ and abbreviate $a=a_b$, $K=H+a$. Consider $L<T_*$,
$p=q_w$ and $t=\min(b,L)$. By the shifted identity,

$$
 2^{b-t}3^p Z(m)=2^{L-t}3^a Z(n)+\Delta,\qquad
 \Delta=2^{L-t}B_v-2^{b-t}B_w.                              \tag{4}
$$

Appending bit $e$ at depth $i$ replaces the offset by $3^e B+2^i$,
starting at zero. Nonempty offsets are odd and between $2^i-1$ and
$3^i-2^i$ at length $i$. Both terms in the difference are nonnegative
and below $3^{\max(b,L)}$, so $|\Delta|<3^{\max(b,L)}$.

If $\Delta=0$, oddness forces equal clocks, also when one word is
empty. Then $P(m)/P(n)=3^{a-p}$ exactly. Conversely for (3),
$d\le b-a\le B-a_B<H$ ensures that $Z(n)/3^d$ is an odd integer
at least three. This defines a positive $m$. The formal terminal
$T_w(m)=T_v(n)$ is integral, which forces every prescribed parity
of $w$ to be correct. Indeed the first incorrect parity would introduce
a dyadic denominator that can never disappear under either affine
branch. This proves the deterministic assertion.

Suppose now $\Delta\ne0$ and write
$\alpha=2^{L-b}3^{a-p}$, $\lambda=\log_3 2$. Then

$$
    Z(m)/Z(n)\ge\alpha/2,\qquad
    h(m)>H+2\log_3\alpha-\log_3 4.                         \tag{5}
$$

For the first inequality note $B_w/2^L\le (3/2)^L\le X^{0.36}$,
whereas $Z(Y)\ge Z(n)/2^b\ge X^{0.998}$. The donor's linear term
thus contributes at least half of $Z(Y)$. The second inequality follows
by rank reduction. Since $p\le L$, (5) implies

$$
 p+h(m)>K+(2\lambda-1)L-(2\lambda b-a)-\log_3 4.
$$

But (2) implies
$2\lambda b-a\le (\log_3(6/5))(K-\eta H)$, and
$2\lambda-1=\log_3(4/3)>\log_3(6/5)$. Consequently **$L>K$**.
Indeed $b<K$, and if $L\le K$ then the displayed lower bound exceeds
$L$ for large $H$, by taking its difference with $L$ at $L=K$.
It also exceeds $b$ for any $L$, since
$(2\lambda-1)b\le 2\lambda b-a$ gives
$b\le (\log_{4/3}(6/5))K<0.64K$ and $\log_3(6/5)<0.17$.
Thus if $L\le K$, both terms defining $\Delta$ via the two $Z$ values
in (4) would be divisible by $3^{\max(b,L)}$, a contradiction.

Let $h_0=\max(0,\lceil H+2\log_3\alpha-\log_3 4\rceil)$. For each
word, (4) modulo $3^{p+h_0}$ forces at most one class of $Z(n)$ modulo
$3^{p+h_0-a}$ when the exponent is positive. Conditional on (1) the
relative cost is at most a constant times

$$
       3^{K-p-h_0}+2^C3^H/X.                                \tag{6}
$$

This is trivial when $p+h_0\le K$. Otherwise use CRT and the length of
(1). The rounding term summed over all $b$ and all comparison words
is $O((B+1)2^{T_*}2^C3^H/X)=o(1)$. By the two lower bounds on $h_0$
the main term in (6) is at most

$$
             \min\left(4\frac{4^b}{3^a}\frac{3^p}{4^L},\quad
                        3^{K-p}\right).                    \tag{7}
$$

## 4. Counting allowed inverse paths

Read $w$ backwards in $p$ blocks. Each block consists of $h_i-1$
even inverses followed by an odd inverse, $h_i\ge1$. After the last
block there are $j\ge0$ remaining even inverses. Thus
$L=j+\sum_i h_i$. On shifted coordinates one block is

$$
               z\mapsto (2^{h_i}(z-1)+1)/3.
$$

Start the backwards calculation at $z_*=B_v/2^b$ instead of $Z(Y)$.
In $\mathbb Z[1/2]$ their difference is divisible by $3^K$. Since
one block consumes at most one power of three and the physical inverse
path is integral, the first $\min(p,K)$ blocks from $z_*$ must stay in
$\mathbb Z[1/2]$. At each such block at most one parity of $h_i$
can work, independently of the unknown high digits of $n$. The allowed
parity may depend on all preceding blocks.

The weight $3^p/4^L$ factors as $4^{-j}\prod_i 3\cdot 4^{-h_i}$,
with one factor $3\cdot4^{-h_i}$ for each block. Unrestricted block
weights sum to one, and over one parity they sum to at most $4/5$.
The trailing even weights sum to $4/3$.

* For $p<K$, all blocks are restricted and $L>K$. Tilt the weights
  by $(6/5)^L$. A restricted block now has total weight at most
  $3(3/10)/(1-(3/10)^2)=90/91$, and trailing even weights sum to
  $10/7$. Summing the geometric series over $p$ and removing the tilt
  bounds the original weight sum by $130(5/6)^K$.
* For $K\le p\le100H$, at fixed $p$ the weight sum is at most
  $(4/3)(4/5)^K$ using the first $K$ restrictions.

Multiplying these bounds by $4\cdot4^b/3^a$ costs at most
$4(6/5)^{K-\eta H}$ by (2). The resulting sum, even over all $b$,
is $O((H+1)^2(5/6)^{\eta H})=o(1)$.

For $p>100H$ use both terms of (7), raising the first to the power
$2/3$ and the second to $1/3$ and multiplying. Since $b<2H$ and
$K<3H$, the result is

$$
           O\left(4^{4H/3}3^H\cdot 3^{p/3}4^{-2L/3}\right).
$$

Ignoring all parity restrictions, sum the final factor over $j$ and
the $p$ blocks. The result for fixed $p$ is $O(\rho^p)$ with

$$
             \rho=3^{1/3}/(4^{2/3}-1)<0.96.
$$

Since $4^{4/3}\cdot 3\cdot 0.96^{100}<1$, this tail also costs
$o(1)$ after summing over $b$. The tail estimate avoids a factor
$\log X$ when $H$ grows slowly. This proves the theorem.

## 5. A bounded-run ordinary family with a matching upper order

Take $H\to\infty$, $H\le (\log_2 X)/2000$,
$B=\lfloor31H/100\rfloor$ and $C=B+3H$. Prescribe the first $B$
parities by the negative rational orbit of
$x_*=-195045/117733$ from [First](First.md), then append $H$ copies
of `001`. This specifies a unique residue modulo $2^C$ by the parity
bijection. Impose $h(n)=H$ as in (1).

**Corollary.** For a fraction $1-o(1)$ of this class the least forward
date of a reduction, allowing every comparison clock, lies in

$$
                        (B,\ B+3H].
$$

Every member has odd runs of length at most nine and even runs of
length at most six through the entire indicated horizon.

Indeed the signed numerator recurrence from [First](First.md) has
preperiod `11111111101111111100` and period `1011011011000011111101`.
This short calculation can be checked by starting at $195045$ and
applying $x/2$ for even $x$ or $(3x-117733)/2$ for odd $x$. The
numerator at steps 20 and 42 is $9173827$, and all are above $117733$.
Thus $a_B=(7/11)B+O(1)$, and (2) holds for large $H$ with
$\eta=1/100$ because

$$
    0.31\big(\log 4-(7/11)\log(18/5)\big)<0.99\log(6/5).
$$

No cancellation (3) is possible through $B$. Such a formal identity
would still hold on replacing $n$ by $x_*$ and $m$ by
$(3^{-d}Z(x_*)-1)/2$. The former arm stays strictly below $-1$.
The latter starts above $-1$, since $-2<x_*<-1$ and $d\ge1$,
and stays above $-1$ under either formal branch. This proves the lower
bound by the theorem, without the signed potential computation of
[First](First.md).

For the upper bound `001` sends $x$ to $3x/8+1/2$. Therefore

$$
        m=T^C(n)\le (3/8)^H(3/2)^B(n+1)+4/5.
$$

Here $P(m)/P(n)\le 3^H(Z(m)/Z(n))^2=o(1)$ since
$3(3/8)^2(3/2)^{0.62}<1$ and $3^H/X^2=o(1)$. This is an ordinary
reduction at forward date $C$ with comparison clock zero, for every
member at sufficiently large $H$.

The family verifies a linear lower bound in ternary depth for the
**forward** clock alone. It neither rules out adaptive linear-time
rank reductions in general nor proves that any exceptional Collatz
trajectory exists.
