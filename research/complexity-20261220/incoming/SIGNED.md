# A complete incoming test after a long initial odd run

**PROPOSED.** One short rational tape decides *all* ordinary
smaller-source meetings at the stated excess budget, with no
bound on the competing time. It also decides the maximizer test
of [Product](PRODUCT.md) at odd endpoints. The tape length can grow
linearly with the initial run. The proof is elementary.

[PR #196, two-anchor barrier](https://github.com/GettysburgResearch/collatz/blob/27d03cfe902660e06604eb55bb28ca3d2754ff48/research/astra-orbit-cycle-20261124/mergers/TWO_ANCHOR_MERGERS.md)
already treats the initial all-odd segment, the first halving and
a good exit. [PR #125](https://github.com/GettysburgResearch/collatz/blob/081dd4fb8af75b3b237a5eb4cef28b84bb5329be/research/paired-comparison/valuation-ladder/PROOF.md#L41-L62)
credits the good exit to earlier work. We extend the obstruction
to **arbitrary tapes** in a growing postpeak window, giving a
necessary and sufficient condition for meeting. The signed
comparison here uses formal affine operations on dyadic rationals.
Branch bits on those rationals need not be physical parities.

## 1. The result

Write $T$ for the shortcut on integers and $p_t(x)$ for the
number of ones among its first t departure parities. For a bit
tape $w$ of length h and weight q define $F_w$ by reading left
to right, applying $v\mapsto v/2$ on a zero and
$v\mapsto (3v+1)/2$ on a one. Use the signed endpoint

$$
     B(w)=F_w(-1),\qquad
     Q(w)=\max\{|v|_1:v\in\{0,1\}^h,\ v\ \text{starts with }10,
                                                \ B(v)=B(w)\}.
$$

Take $h\ge2$, $r\ge12h$ and

$$
 x=2^r u-1,\qquad u>0,\quad u\equiv2\bmod4.
$$

Equivalently $r=v_2(x+1)-1$. The first r steps are odd, and the
next h physical bits form a word w starting with $10$. Put
$q=|w|_1$, $A=v_3(x-1)$, $y=T^{r+h}x$ and $n=r+q$.

**Theorem.** The following are equivalent.

1. There are $0<z<x$ and $t\ge0$ with
   $T^t z=y$ and $p_t(z)\le n+A$.
2. There is such a meeting with **exactly** n odd departures.
3. $q<Q(w)$.

If $s=Q(w)>q$, a witness is $z=2^{r+q-s}u-1$ with
$t=r+q-s+h$. If $q=Q(w)$, the exclusion also holds at every
earlier date $j\le r+h$ with the corresponding budget
$p_t(z)\le p_j(x)+A$. A meeting earlier would persist by
appending the rest of the trajectory.

Furthermore, if $3\nmid x$ and $y$ is odd, then

$$
        X_n(y)=x \quad\Longleftrightarrow\quad q=Q(w),             \tag{1}
$$

where $X_n$ maximizes the incoming affine intercept over all
positive odd unit launches at n odd returns. This optimization
does allow launches larger than x.

## 2. A competing tape from a signed collision

For any binary tape of length t with p ones its affine map is
$F(v)=3^p 2^{-t}v+V$, with $0\le V\le (3/2)^p-1$.
For the upper bound delete all the halvings on zeros when
evaluating at zero. Write $l=r+h$, $e=h-q$, $g=3^n2^{-l}$ and
$B=B(w)$. Then

$$
    y=3^n 2^{-h}u+B=g(x+1)+B,\qquad
            -1\le B\le (3/2)^h,\qquad V_{\rm actual}=g+B.         \tag{2}
$$

For a tape v in the maximum with weight $s>q$, start at the
stated z and follow $r+q-s$ ones and then v. The formal endpoint
is the same integer y by (2). Every intermediate value is integral
because a nontrivial binary denominator could never be canceled by
a later odd numerator multiplier. Integrality enforces the branch
parities, proving the witness direction.

## 3. A long suffix with few zeros

Consider any competing tape from $0<z<x$ as in item 1. Write
$p=p_t(z)$, $d=p-n$, $b=t-l$,
$g'=3^p2^{-t}$, $V'=y-g'z$. We show that its last $L=9h$
bits exist and have at most e zeros. Note

$$
     g=(3/2)^l 3^{-e}>(3/2)^L,\qquad
     1\le e\le h-1.                                              \tag{3}
$$

If $p\le n$, the bound $V'\le(3/2)^n-1$ in (2) gives
$g'z>gx/2$, since $2^e<x/2$. Thus
$g'/g=(3/2)^d 2^{e-(t-p)}>1/2$, so $t-p\le e$ and
$d>-2h$ (use $(3/2)^2>2$). This gives $t\ge L$.
If $p>n$ and $t<l$, then $t\ge p>L$ and $t-p<e$ directly.

Suppose $p>n$ and $b\ge0$. The second anchor is

$$
         z_0=z-\frac{2^b(x-1)}{3^d}.
$$

This is integral by $d\le A$. Run the same affine tape from
$z_0$. Its endpoint is $E=2g+B$, by subtraction in (2).
If $z_0\ge3$ then $z<x$ forces $g'>g$, impossible since
$E<3g$ by (3) and $V'\ge0$. Hence $z_0\le2$. Its first $b+1$
steps are physical since $z_0\equiv z\bmod2^{b+1}$. They end
at a value at most two, using invariance of the nonpositive
integers and of the set $\{1,2\}$. After another $l-1-L$ formal
steps the value is at most $3(3/2)^{l-1-L}-1$.
Indeed the envelope $R\mapsto(3R+1)/2$ bounds either branch
from above at every nonnegative upper bound R.
With f the number of zeros in the last L steps we obtain

$$
    2g-1\le E\le 2(3/2)^l 3^{-f}+(3/2)^L-1 .
$$

If $f\ge e+1$, the right side is below $2g-1$ by (3), as required.

The same few-zeros conclusion holds for **any** competitor of
exactly n ones with $V'\ge g+B$, whatever the size of z.
Indeed $t\ge n>L$ and cutting before the last L steps gives

$$
     g-1\le V'\le (3/2)^n 2^{-f}+(3/2)^L-1 .
$$

Here the first part of the intercept is bounded using its
$n-L+f$ ones, then multiplied by $3^{L-f}2^{-L}$. For
$f\ge e+1$ this is impossible since $g= (3/2)^n2^{-e}$
and $g>2(3/2)^L$ by $l-L\ge4h$ and $e\le h-1$.

## 4. The last h bits must come from the same signed point

For the competing tape of §3 let $q_j$ count ones in its
last j bits. Set
$$
        w_j=T^{t-j}z-3^{n-q_j}2^{j-h}u,\qquad 0\le j\le L.
$$

Then $w_0=B$. These are the formal reverse states from B.
For $h\le j\le L$, $w_j$ is an integer of the same parity
as $T^{t-j}z$, since $n\ge L$ and u is even. Thus
$w_{j-1}=T(w_j)$ at those j. Also

$$
    |w_h|\le \frac{2^h}{3^{q_h}}\big(|B|+(3/2)^h-1\big)
                   \le 2\cdot 3^e
$$

because $q_h\ge h-e$. We claim $w_h=-1$.

* If $w_h>0$, all the reverse integer states remain positive.
  An odd inverse multiplies by at most $2/3$ and an even one by
  two. Hence $w_L\le 2\cdot 3^e (2/3)^{8h}3^e<1$, impossible.
* If $w_h\le-2$, the positive quantity $-w_j-1$ is multiplied by
  $2/3$ on an odd inverse and by at most three on an even one.
  This would give $-w_L-1\le2\cdot3^e(2/3)^{8h}(9/2)^e<1$.
  For the last inequality use $e\le h-1$ and
  $(27/2)(2/3)^8<1$.
* If $w_h=0$, its only integral predecessor is zero. That would
  require $L-h>e$ zeros.

Consequently the last h bits begin with a one. They begin with
$10$ because B has exact reduced denominator $2^{h-1}$.
Indeed the physical w starts with $10$ at the signed input, giving
$-1/2$, and either subsequent branch doubles the reduced
denominator of a noninteger dyadic. Two initial ones would leave
$-1$ after the first two steps, giving denominator at most
$2^{h-2}$. Thus the competing last h bits have signed endpoint B
and weight at least q.


## 5. Rigidity at a maximal word

Suppose $q=Q(w)$. Section 4 now forces $q_h=q$, so the
competing path at time $t-h$ is at the actual point
$P=3^r u-1$. The last h bits must be w by physical parity.

For a smaller launch the prefix up to P has $r+d$ odd steps
and length $r+b$. In the shifted coordinate $v+1$, every odd
step multiplies by $3/2$ while every even step weakly decreases
the coordinate on positive integers. Since
$P+1=(3/2)^r(x+1)$, necessarily $b\ge d\ge1$.
Apply the two-anchor argument again, now at P. The integral
$z_0=z-2^b(x-1)/3^d$ follows the prefix physically for $b+1$
steps and has formal endpoint $2(3/2)^r-1$.

* For $z_0\le0$ the first $b+1$ steps stay nonpositive and
  the remaining $r-1$ give at most $(3/2)^{r-1}-1$.
* For $z_0\ge1$ the inequality $z<x$ implies $2^b<3^d$.
  If $z_0\ge2$ the formal endpoint is at least
  $2(3/2)^r 3^d 2^{-b}$, impossible. If $z_0=1$ then
  the initial $b+1$ steps alternate, and
  $r+d\le\lceil(b+1)/2\rceil+r-1$. Thus
  $d\le\lfloor b/2\rfloor$, inconsistent with $2^b<3^d$.

For a launch with n ones and $V'\ge g+B$, the prefix to P has
r ones. Its intercept is at least the actual one, namely
$(3/2)^r-1$, by stripping off the identical suffix. Equality
with this maximum requires all zeros to precede the first one,
since every halving after a one strictly decreases the intercept.
An odd launch has no such initial zeros, so it is x.

Conversely, if $s>q$, the constructed witness has intercept
$V'=B+g2^{s-q}$. If it is divisible by three, replace z by
$4z+1$. This positive odd unit takes two more halvings at the
first odd return, with the rest unchanged. Its intercept drops by
$g2^{s-q}/4$, leaving it still strictly above $B+g$.
This proves (1).

## 6. An exact algorithm and arbitrary lifts

Compute $B=B(w)$ by the two maps. For each $1\le s<h$,
a putative word of weight s has intercept numerator
$C=2^hB+3^s$. Its first bit is fixed by the parity of C.
For an even C emit zero and halve C. For an odd C, require
positive remaining weight s, emit one, replace C by
$(C-3^{s-1})/2$ and decrease s by one. These are forced by
composing the first branch with the remaining tape. Require
$10$ initially and $C=s=0$ after h bits. So there is **at
most one** word at a given B and s. Taking the largest
successful s computes Q in $O(h^2)$ integer operations on
$O(h)$-bit integers with precomputed powers. In particular the
competing time need never be searched. See
[check_signed.py](check_signed.py).

Every word starting with $10$ occurs, even with $A\ge0$ fixed
arbitrarily and y odd. Write $C=2^h B+3^q$ for this word.
Choose u modulo $2^{h+1}$ by
$$
        3^{r+q}u\equiv2^h-C+3^q\pmod{2^{h+1}}.
$$
The formal endpoint is now odd integral and all parities
follow automatically, forcing $u\equiv2\bmod4$.
Independently choose $2^r u\equiv2+3^A\bmod3^{A+1}$, ensuring
$x$ is a unit and $v_3(x-1)=A$. The Chinese remainder theorem
gives infinitely many positive lifts.

For $h=3$ the words $100$ and $101$ both end at $-1/4$.
This recovers the first good exit and protects the other branch.
At $h=9$ already four weights can share $B=125/256$.

