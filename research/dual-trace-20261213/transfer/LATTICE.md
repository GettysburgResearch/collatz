# A sine product whose additional zeros are exactly the failing starts

**PROPOSED.** Use the shortcut map $T(2v)=v$, $T(2v+1)=3v+2$
on the signed integers. Write $F$ for the positive integers never
reaching 1, and $m=\min F$ with $m=\infty$ and $1/\infty=0$ when $F$ is empty.
Both an escape and an extra positive cycle count as failure.
The arguments below give exact limits. Showing that the excess
zeros are absent is **OPEN**.

## 1. Two descriptions of one product

For each length $n\ge1$ put $Q=2^n$, $u=u_n=1/(4\lceil\sqrt n\rceil)$.
Use **every** binary word $w=(w_0,\ldots,w_{n-1})$, in chronological order.
Write $q_i=\sum_{j<i} w_j$ and compute
$$
 r_w=\left[-\sum_{i:w_i=1}2^i3^{-q_i-1}\right]_Q,
 \qquad B_w=\sum_{i:w_i=1}2^{i-2q_i},\qquad y_w=r_w+u B_w.
$$
Brackets mean the representative in $[0,Q)$ using modular division.
The second sum is over the reals. It uses only powers of two.
In particular the construction uses no choices of first arrivals,
least launches or known cycles. The empty-support word is denoted by 0.

Define the entire function
$$
 P_n(z)=\frac{\sin(\pi z/Q)}{\pi z/Q}
 \prod_{w\ne0}
 \frac{\sin(\pi(y_w+z)/Q)}{\sin(\pi y_w/Q)}
 \exp\left(-\frac{\pi z}{Q}\cot(\pi y_w/Q)\right).
                                                               \tag{1}
$$
All the nonzero words have $0<y_w<Q$, as proved below.
The limit, locally uniformly on the whole plane, is
$$
 \boxed{\displaystyle
 P_n(z)\longrightarrow
   \frac{e^{\gamma z}}{\Gamma(1-z)}
          \prod_{x\in F}(1+z/x)e^{-z/x}.}                       \tag{2}
$$
Here $\gamma$ is Euler's constant. The positive zeros are the
positive integers. The negative zeros are exactly $-F$. All are
simple. Thus the logarithmic derivative of the limit has simple
poles with residue one at precisely these points.

For an **even** positive integer s form the real number
$$
 A_n(s)=-s[z^s]\log P_n(z)-\zeta(s).
$$
Use the local logarithm with value zero at zero. Then $A_n(s)\ge0$.
For any even sequence $s=s_n\to\infty$ with $s=o(\log n)$,
$$
                \boxed{\lim_n A_n(s_n)^{1/s_n}=1/m.}            \tag{3}
$$
More generally, for $s/\log n\to c\in(0,\infty)$,
$$
          \lim_n A_n(s)^{1/s}=\max\{1/m,\exp(-1/(2c))\}.         \tag{4}
$$
In fact for $s\asymp\log n$ there is a relative asymptotic
$$
           A_n(s)=(1+o(1))\left(m^{-s}+2s u_n\right).            \tag{5}
$$
All logarithms are natural. The extra term in (5) comes solely
from the signed input $-1$. It is important if trying to infer
absence of a pole from high moments.

These statements are also valid with an **entirely rational,
finite** expression replacing $A_n(s)$ in (3)–(5). Namely, with
$d_w=\min(y_w,Q-y_w)$, use
$$
           R_n(s)=\sum_{w\ne0}\left(d_w^{-s}-(Q-r_w)^{-s}\right).
                                                               \tag{6}
$$
Every summand is nonnegative. At the slower moment growth of (3)
it is enough for convergence to prove, for **each fixed integer**
$D>1$, $R_n(s_n)\le D^{-s_n}$ along some unbounded subsequence
which may depend on D. We have no such family of estimates.

## 2. A critical dyadic displacement

For $x\in\mathbb Z$ write $B_n(x)$ for $B_w$ on its first n parities,
and put $B_0(x)=0$. Peeling off the first bit gives
$$
 B_{n+1}(x)=
 \begin{cases}
   2B_n(Tx),& x\text{ even},\\
   1+B_n(Tx)/2,& x\text{ odd}.
 \end{cases}                                                    \tag{7}
$$
The powers in the definition make the two-step return at 1 a
translation by one. In fact $B_{2k}(1)=k$.
All negative x and all $x\in F$ satisfy the uniform bound
$$
                       0\le B_n(x)\le 2|x|.                      \tag{8}
$$
For the induction at an even step use $|Tx|=|x|/2$.
At an odd negative input use $1+|Tx|=(3|x|+1)/2\le2|x|$.
At an odd positive failure use $x\ge3$ and
$1+Tx=(3x+3)/2\le2x$. Both sets are forward invariant.
Conversely, if $T^t x=1$ then for $n\ge t$,
$$
 B_n(x)\ge 2^{-t}\lfloor(n-t)/2\rfloor .                        \tag{9}
$$
This follows by reading (7) for t steps, using monotonicity in n
and the formula at 1. Thus for a positive input the finite test
$B_n(x)>2x$ succeeds at some n exactly when the orbit reaches 1.

For completeness, $r_w$ is precisely the unique source residue of
the word. The affine expansion gives
$2^n T^n x=3^{q_n}x+\sum_{i:w_i=1}2^i3^{q_n-q_i-1}$.
The word map on residues is a bijection by induction, since adding
$2^n$ preserves n bits and changes the nth state by $3^{q_n}$.
This proves the formula, including at negative inputs. For $w\ne0$
one has $r_w>0$ by the zero word. Apply (8) at $r_w-Q$ to get
$B_w\le2(Q-r_w)$. Since $u\le1/4$, this proves $0<y_w<Q$.

[The Lean file](Lattice.lean) checks (7) in the integer normalization
$2^n B_n$, the positive and negative bounds, periodic lifting and
the relation between signed lifts, the computation at 1, the
lower bound (9) and the equivalence of the finite charge test with
arrival. It does not formalize the complex analysis or limits below.

## 3. Passing from the word product to its zeros

Let $Y_n(x)=x+u_n B_n(x)$. We have $Y_n(x)\ge x$ for $x>0$ and
$Y_n(x)\le-|x|/2$ for $x<0$. For $x\in F$ or $x<0$,
$Y_n(x)\to x$ by (8). At every other nonzero x it tends to
$+\infty$ by (9). These are statements about each **fixed** x.

The second description of (1) is the canonical product
$$
          P_n(z)=\prod_{x\in\mathbb Z\setminus\{0\}}
                (1+z/Y_n(x))e^{-z/Y_n(x)} .                    \tag{10}
$$
Indeed $Y_n(r_w+kQ)=y_w+kQ$. In the zero residue class, pairing
opposite multiples gives the first factor in (1) by Euler's sine
product. For $w\ne0$, pair $k$ and $-k$ for positive k, retaining
$k=0$ separately. The linear factors give the sine ratio by
the same product. Logarithmic differentiation of that sine
ratio at zero gives the subtracted linear coefficient
$(\pi/Q)\cot(\pi y_w/Q)$. The genus-one factors in (10)
are absolutely summable after subtracting 1, uniformly for z
in compact sets and uniformly in n, by the bound $|Y_n(x)|\ge|x|/2$
and the quadratic Taylor remainder. Thus finite parts converge
and the tails are uniformly negligible. The negative x give
$\prod_{k\ge1}(1-z/k)e^{z/k}=e^{\gamma z}/\Gamma(1-z)$
by the Weierstrass product. The positive x give precisely the
other product of (2). A locally summable product of this kind
has no zeros other than its factor zeros.

## 4. Extracting the nearest excess pole

For even $s\ge2$, (10) gives
$$
 A_n(s)=\sum_{x\ge1}Y_n(x)^{-s}
     +\sum_{j\ge1}\left(|Y_n(-j)|^{-s}-j^{-s}\right).           \tag{11}
$$
Both parts are nonnegative. For $s\to\infty$, $su_n\to0$,
the second part is $(2+o(1))su_n$. Indeed
$B_n(-1)=2(1-2^{-n})$ by (7) and $T(-1)=-1$.
All other negative inputs together cost at most
$((1-2u_n)^{-s}-1)(\zeta(s)-1)=o(su_n)$ by (8).

If $m<\infty$, the first sum is $(1+o(1))m^{-s}$.
The term at m has this size by (8) and $su_n\to0$.
All larger inputs cost at most $\sum_{x>m}x^{-s}=o(m^{-s})$.
The finitely many smaller ones have $Y_n(x)\to\infty$.
If $m=\infty$, the s-th root of the first sum tends to zero,
by the same tail bound after any fixed finite cutoff and
pointwise escape of the deformed locations up to that cutoff.
In particular for $s\asymp\log n$ the first sum in this case
is $o(n^{-K})$ for every fixed K. This proves (3)–(5).

The only difference in (6) is that (10) is represented using
one nearest translate of each nonzero $y_w$, and the subtracted
zeta is truncated after $Q-1$. The missing translates in each
class have total inverse s-th power $O((2/Q)^s)$ uniformly
for $s\ge2$, including a possible tie. The zero residue and
the zeta tail obey the same bound after paying for Q classes.
Thus $|A_n(s)-R_n(s)|\ll Q(2/Q)^s$. This is negligible both at
the root scales and relative to $su_n$ in (5).
Finally $d_w\le Q-y_w\le Q-r_w$ proves the claimed signs.

## 5. Method, comparison and remaining question

The inspiration is the [two trace formulas and pole argument in
Lichtman, §2](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
Here one description uses all parity words and periodic translates,
and the other isolates individual ordinary sources. Varying the
moment recovers a pole radius after controlling the signed background.
No geometric weight theorem for finite fields is being applied to
ordinary integers. Comparable earlier directions include
[PR 237, period traces](https://github.com/GettysburgResearch/collatz/blob/c94fe436ec675082be44a27f914552f376fce88f/research/delayed-parity-20261212/poles/TRACE.md)
and [PR 232, a return series](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/periods/RETURN_SERIES.md).
The present formula uses a critical dyadic displacement and needs
neither a component-density theorem nor any control of the distribution
of first arrivals. It recovers the least failure if there is one.

The algebra of (6) makes the gap precise. An average over the
distribution of $B_w$ alone cannot guarantee the necessary estimate.
For instance, the word consisting of a one followed by $n-1$
zeroes has $B_w=1$. Moving it to any fixed positive r by a
permutation of the words would give a term with s-th root tending
to $1/r$, regardless of the unchanged displacement distribution.
Even the constraint $B_w\le2(Q-r)$ can be preserved in this example
by swapping it with the word already at r if that word has
$B_w\le 2(Q-r_{\mathrm{old}})$, where $r_{\mathrm{old}}$ is the
original address of the one-letter support. For example at $r=1$
the original displacement grows at most n and the old address solves
$3r_{\mathrm{old}}+1\equiv0\pmod Q$, so $Q-r_{\mathrm{old}}\ge(Q-1)/3$.
What remains is a bound using the joint arithmetic of $B_w$ and the
modular residue $r_w$ on the same word.

### Replay

From the repository root use Lean 4.36.0 and Python 3.

```sh
lean -DwarningAsError=true research/dual-trace-20261213/transfer/Lattice.lean
python3 -B research/dual-trace-20261213/transfer/check_lattice.py
```

The Python control checks finite identities using integer arithmetic,
plus a separate numerical check of the trigonometric identity. Neither
control proves the limiting statements or universal convergence.
