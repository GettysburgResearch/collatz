# Near-linear chronological rank from a positive annihilator

**PROPOSED written theorem.** This strengthens the square-root estimate
in [CycleChronology](CycleChronology.md) for the same matrix. It applies
to **every** choice of origin, including one chosen to minimize rank.
Its key step is finite. A restriction from the positive halving counts
holds on a consecutive interval in rotation order, and a product of
positive boxes would give an impossible cancellation there.
The product is the finite version of the period-averaging construction in
[CompactWindows §3](CompactWindows.md#3-a-nonnegative-average-and-the-equality-case).

## 1. The bound

Use a primitive odd positive integer cycle
$2^{a_i}x_{i+1}=3x_i+1$ of period $p$, with $A=\sum_{i<p}a_i$,
$g=\gcd(A,p)$, $e=A/g$, $q=p/g$. All $a_i\ge1$. Choose any origin.
Extend cyclically the list
$$
 k_i=\sum_{j<i}a_j-\lfloor ie/q\rfloor,\qquad
 K_i=k_i-\min_j k_j,\qquad y_i=2^{K_i}.
$$
Put $R=\operatorname{rank}_{\mathbb Q}(y_{i+j\bmod p})_{0\le i,j<p}$.
For $q>1$ and $q<e<2q$, one of the following holds, with $r$ as in
CycleChronology (the active frequencies of order dividing $q$).
$$
 \begin{array}{ll}
 \text{Nonconstant phase sums:}&
 R\ge r\ge 1+(2q-e)\,\varphi(q)/q,\\[2mm]
 \text{Constant phase sums:}&
 R\ge 1+\log_2\!\big((2^e-3^q)/g\big) .
 \end{array}                                                       \tag{1}
$$
In particular with $\gamma=\log_2 3$,
$$
     \boxed{\displaystyle R\ \ge\ (2-\gamma-o(1))\varphi(q)
                              =q^{1-o(1)}}                        \tag{2}
$$
along any such family with $p\to\infty$. In the last equality the
right side indicates the growth order of the lower bound. $R$ itself
can be larger than $q$. No spread assumption or recent irrationality
exponent is needed.

## 2. Positive boxes on the phase circle

Label phase by $s_i=ie\bmod q$, in $\{0,\ldots,q-1\}$. This reverses
the list indexed by $j_i=q-1-s_i$ in CycleLayers. Put
$$
    b_s=\sum_{i:s_i=s}y_i,\qquad
    z_s=b_{s+e\bmod q}-b_s=\sum_{i:s_i=s}(y_{i+1}-y_i).
$$
The number of active Fourier frequencies of $b$ is exactly $r$.
Indeed summing the chronological series at $i,i+q,\ldots,i+(g-1)q$
retains precisely the characters whose $q$-th power is one.
Reindexing modulo $q$ by the unit $e$ permutes them.
The sequence $z$ therefore has exactly $r-1$ frequencies, because
translation by $e$ is transitive. On the **consecutive** phases
$$
                      0\le s<2q-e
$$
the step of $\lfloor ie/q\rfloor$ equals one. Since $a_i\ge1$,
each term of $z_s$ is nonnegative there.

Suppose $z$ is not identically zero. Let $\mathcal D$ be the set
of orders of its active characters. All are divisors of $q$ greater
than one. By Galois invariance of nonvanishing,
$\sum_{d\in\mathcal D}\varphi(d)=r-1$. With $E$ denoting the
one-place cyclic shift on the phase list,
$$
              \prod_{d\in\mathcal D}(1+E+\cdots+E^{d-1})z=0 .
$$
Each mode is killed by its own factor. The polynomial has strictly
positive coefficients in every degree from zero to
$h=\sum_{d\in\mathcal D}(d-1)$, and $h\ge r-1$. If $h<2q-e$,
evaluation at phase zero forces $z_0=\cdots=z_h=0$.
A nonzero combination of $r-1$ distinct exponentials cannot
vanish on $r-1$ consecutive positions by the Vandermonde determinant.
Thus
$$
      2q-e\le\sum_{d\in\mathcal D}(d-1)
          \le \frac q{\varphi(q)}\sum_{d\in\mathcal D}\varphi(d),
$$
using $d/\varphi(d)\le q/\varphi(q)$. This proves the first case.
The annihilation argument works for rational valuation words too.

If $z=0$, all phase sums equal the same positive integer $C$.
The coefficient polynomial of the averaged layer is then
$C(1+U+\cdots+U^{q-1})$. Integrality gives zero modulo
$D_1=2^e-3^q$ at $u=2^v3^w$ with $vq+we=1$ by
[CycleLayers §2](CycleLayers.md#2-one-integral-map-and-its-restrictions).
Multiply by $u-1$ and use $u^q=2$ there. This gives $D_1\mid C$.
But $C\le g\,2^{R-1}$ by the consecutive-even argument of
[CycleChronology §1](CycleChronology.md#1-a-range-bound-in-time-order).
This proves the second case of (1).

Finally [CycleLayers §6](CycleLayers.md#6-separating-the-coefficient-and-degree-costs)
gives $q\to\infty$, $e/q\to\gamma$, $\log g=O(\log q)$ and
$\log D_1\ge q\log3-O(\log q)$ using classical linear forms in
logarithms. Thus eventually the second case forces $R>q$.
For each $\epsilon>0$ we have $q/\varphi(q)\ll_\epsilon q^\epsilon$
by bounding $(1-1/\ell)^{-1}\le\ell^\epsilon$ for sufficiently
large primes $\ell$ in the product. This proves (2).

## 3. A restriction on constant phase sums

In the constant case let $s$ count the ones in the binary expansion
of $C$. A representation as $g$ powers of two becomes the canonical
expansion after exactly $g-s$ carries joining two equal powers.
Any initial exponent must therefore lie in $[b-(g-s),b]$ for
some occupied final bit $b$. Since $K_{i+1}\ge K_i-1$, every
level from zero to $L=\max K_i$ occurs during a lap. All are
present in some such representation. Thus
$$
    1+\log_2(D_1/g)\le L+1\le s(g-s+1)\le (g+1)^2/4 .
$$
In particular $g\ge(2\sqrt\gamma-o(1))\sqrt q$ in this case
on primitive integer cycles. Bounded $g$ precludes this exception
asymptotically.

## 4. Scope

Positivity handles the nonconstant case for any positive valuation
word in this clock range. The essential arithmetic issue is the
exceptional constant average. For instance the word
$a_i=\lfloor(i+1)e/q\rfloor-\lfloor ie/q\rfloor$ for $g=1$
has $R=1$, and usually describes only a rational cycle. For
$2^e-3^q>1$ it cannot describe an integer cycle by the constant
case. The mean rank over origins can be large for reasons already
explained in CycleChronology §5. There is no opposing general upper
bound that contradicts (2). Nor does a high chronological cyclic
rank imply a comparable lower bound for the separate ordinary
Hankel matrices in [CycleInverse](CycleInverse.md).

[Finite controls](check_cycle_box.py) compute the active orders,
the entire positive-interval test and the divisibility in the
exceptional case for bounded words.
