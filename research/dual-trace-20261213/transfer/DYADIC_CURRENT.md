# Reading a parity table from one exact-clock slice

**PROPOSED written theorem, source-qualified.** Consider the shortcut
$T(2x)=x$, $T(2x+1)=3x+2$. Let $Q_n(x)$ be the number of odd
inputs among the first n steps. Use the first-hit notation of
[ONE_OCTAVE](ONE_OCTAVE.md). In particular B is a fixed nonempty
finite set of odd positive integers prime to three, $q(x)$ counts
odd departures **before first visiting B**, and $q(x)=\infty$ on a
miss. Let d be the natural density of hits. The signed comparison is
$$
 J_h(x)=\operatorname{sgn}(q(2x+1)-q(x))
                         1_{\min(q(x),q(2x+1))=h},
$$
with zero on ties and $\infty$ last. Computing this integer takes
at most $h+1$ odd departures per input.

For a binary residue $a\bmod 2^n$ form the ordinary integer
$$
 S_{K,n}(a)=\sum_{\substack{2^K\le x<2^{K+1}\\x\equiv a\bmod 2^n}}
                          J_h(x).
$$
Write $S_{K,0}$ for the sum on the whole octave. Fix any constant
$A>0$ and use
$$
    \gamma=\log_2 3,\quad \mu=1-\gamma/2,\qquad
                      h=K/(2\mu)+O(1)
$$
with integral h. We will use *only this one clock* for each K.
The same index h is used on both children, their parent and
the whole octave.

## 1. Exact recovery by rounding

As K tends to infinity one has $S_{K,0}\asymp_B 2^K/K$.
For **all sufficiently large K** simultaneously at every
$0\le n\le A\log_2 K$ and $0\le a<2^n$ the nearest integer to
$$
 \boxed{\displaystyle
        \frac{2^n(S_{K,n+1}(a)-S_{K,n+1}(a+2^n))}{S_{K,0}}}       \tag{1}
$$
equals
$$
               (T^n(3a+2)\bmod 2)-(T^n(a)\bmod 2).
$$
This integer lies in $\{-1,0,1\}$. The distance from the quotient
to the indicated integer is $o(1)$ uniformly.

In particular these comparisons recover **every value of
$Q_n(a)$** through this range, from the integers $S_{K,j}$ alone.
To see this put
$$
       M_n(a)=1+Q_n(3a+2)-Q_n(a).
$$
The displayed parity difference is the increment $M_{n+1}(a)-M_n(a)$.
The other child has its negative, since adding $2^n$ to the
base flips both of the next parity bits while retaining the
previous n. This follows immediately by lifting an affine branch
of odd numerator slope through n steps. Start with $M_0(0)=1$.
After recovering the M table by this rule, use $Q_0(0)=0$ and
$$
        Q_{n+1}(2a)=Q_n(a),\qquad
        Q_{n+1}(2a+1)=Q_n(a)+M_n(a).                              \tag{2}
$$
In fact the first shortcut step from $2a+1$ is $3a+2$.
This procedure does not check the large-K hypothesis from the data.
No claim of computational efficiency is made. The recovery applies
also at markers B other than $\{1\}$.

### Inputs and relation to other results

* [ONE_OCTAVE §4, (9)](https://github.com/GettysburgResearch/collatz/blob/6313b32d39ebc8872ad0f2a0f932cd93ef75e7fa/research/dual-trace-20261213/transfer/ONE_OCTAVE.md)
  is used at real starting heights, with its listed dependencies.
* For comparison on short blocks we use
  [INVERSE_EXCESS §§1–2](https://github.com/GettysburgResearch/collatz/blob/ef9efc2f23623daad661823a9f33e3cd43e07776/research/dual-trace-20261213/labels/INVERSE_EXCESS.md)
  and the exponential-moment estimate for white points in
  [WHITE_EPOCHS](https://github.com/GettysburgResearch/collatz/blob/6b746cbaab3c05d39c27bf4df8300d81072f9f2f/research/dual-trace-20261213/labels/WHITE_EPOCHS.md).
  The extension to more trits is detailed below.
* We use [POPULATION (1)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/POPULATION.md)
  at $d=3$, moment order zero and exponent $4/3$.
* [INTERFACE (5)–(6)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
  already gives low-bit capacities for nonconstant patterns of
  ordinary labels and convergence in total variation. We use it
  for the application in §5. Here the observable has one exact
  first-hit clock. The estimates below are per cylinder, fine
  enough to determine every parity difference after rounding.

## 2. Comparison on a growing trit modulus

For any constants $C,D>0$, any $1\le i\le C\log(2+l)$, any
$r\bmod 3^i$, any interval I of $2^l$ consecutive positive
integers and $|g|\le1$ we claim
$$
 \left|\sum_{y\in I}(3^i1_{y\equiv r\bmod3^i}-1)
                    g(Q_l(y),T^l y)\right|
                          \ll_{C,D} 2^l(1+l)^{-D}.                \tag{3}
$$
Increasing D absorbs any polynomial loss in l.

Here is the modification to INVERSE_EXCESS. Use the gap variables
$S_j,Z_j$ of that proof. For $m=\lfloor l/32\rfloor$ use the
modulus $Q=3^{m+i}$, with $M=3^m$. In its §1 compare the measure
of $(S_m,[Z_m]_Q)$ to its average over lifts of each class modulo
M. The Fourier modes that remain have order $3^{m+b}$ for
$1\le b\le i$. Stop at the first k with
$S_k\ge\log_2 Q-L\log_2 m$ just as in that proof, with L large
depending on C and the required savings. Its good prefix estimates
are unchanged. In particular $k\le0.9m$, the binary numerators are
distinct and less than Q on each retained prefix group, and for
$l'=S_k$ the factor $\sqrt{Q2^{-l'}}$ is polynomial in m.

For one of the remaining characters the suffix needs the
WHITE_EPOCHS estimate at order $3^{m-k+b}$ with $m-k$ gaps.
The proof there bounds the modulus by the expectation of
$\exp(-cW)$, where W counts successful tests among consecutive
gap pairs. In the full estimate there are $m-k+b-1$ gaps.
Delete the last $b-1$ gaps. One loses at most b tests, with
the same successful tests up to the last complete retained pair.
The pairing argument on the retained gaps still works with any
bounded test of their total. Extending the shorter list by fresh
gaps therefore bounds its exponential-moment majorant by
$e^{cb}$ times the full one. This is only a polynomial loss.
The sum-norm estimate (1) of INVERSE_EXCESS follows to arbitrary
polynomial precision, with the average over $3^i$ lifts in place
of the average over three. Parseval applies to the union of the
remaining orders with the same supremum bound.

In §2 there replace the trit test by
$3^i1_{u\equiv 2^{-a}r\bmod3^i}-1$ after extracting $2^a$.
At a fixed final odd state z and total time s the tested lift is
$Z_m\equiv z-M2^{-s-a}r\bmod 3^{m+i}$.
The multiplicity of each argument still has the upper bound
$1+2^{l-a-s}$. The extra factors $3^i$ on the sum-norm bound
and on all discarded events are polynomial in l. This proves
(3), allowing an enlarged constant for small l.

## 3. Edges between two specified trit progressions

Use an antisymmetric scalar edge
$$
    J(u,v)=\operatorname{sgn}(v-u)1_{\min(u,v)=h}
$$
with the same conventions. Write $R=K-n$ and let w be uniform
on $[2^R,2^{R+1})\cap\mathbb Z$. We use integers $0\le i\le n+1$,
$0\le b\le K^C$ with fixed sufficiently large C, and labels
$$
                     U_{i,b}(w)=i+q(3^i w+b).
$$
All constants in this section may depend on A, B and C. We claim
$$
     \mathbb E_w J(U_{i,b},U_{i,b'})=O(K^{-10/9})                  \tag{4}
$$
uniformly in the indicated parameters and in h.

Take $l=\lfloor K^{1/12}\rfloor$ and partition w into blocks of
$2^l$ integers. If a block contains at most two distinct labels
among these two progressions, its edge sum can be computed as a
difference of potentials with the anchor c any one of these labels.
Indeed $J(u,v)=J(c,v)-J(c,u)$ on two vertices. On such a block the
potential at an integer y is the bounded function
$F_c(y)=J(c,i+q(y))$. The integer y is too large for any visit to B
in its first l steps. Hence $F_c(y)$ has the form
$g(Q_l(y),T^l y)$ of (3), for the fixed anchor on this block.

For a block starting at $w_0$ put $N=3^i$. Each progression
$Nw+b$ selects one class on the interval of length $N2^l$
starting at $Nw_0+b$. By (3) on its N pieces of length $2^l$,
the sum of $F_c$ on this progression is the sum over the interval
divided by N, up to $O_D(2^l l^{-D})$. At $i=0$ this is exact.
Changing b to $b'$ costs only $O(K^C)$ for the endpoints of
the averaged interval. Thus the contribution of all such blocks
to (4) is negligible on taking D sufficiently large.

The proportion of w in other blocks is $O(K^{-10/9})$.
Indeed for every w in one of them the affine family with slope
$3^i$ and offsets $b+3^i u,b'+3^i u$, $|u|\le 2^l$,
exhibits at least three distinct clocks. No three representing
these clocks could have had a counted merger in their first
$\lfloor R/3\rfloor$ steps, since they stay above B that long.
The merger test depends on that many low bits of w, exactly
uniform on the original octave. The parameter S in POPULATION
is $O(l+\log K)$ using center zero. Thus the proportion is
$$
             O(((l+\log K)^2/K)^{4/3})=O(K^{-10/9}).
$$
This argument bounds bad blocks by counting all their members,
avoiding any assumption on the low bits of aligned block starts.
It proves (4).

The same POPULATION argument for any fixed three of the indicated
affine arms, now with $S=O(\log K)$, shows that their mean
oriented edges satisfy the triangle identity to $O(K^{-10/9})$.
In particular changing an endpoint offset while keeping its grade
changes the mean of *any* edge by $O(K^{-10/9})$, by (4).
For consecutive grades $i,i+1$ use the offsets $r,3r+2$
and average over $0\le r<3^i$. The resulting edge is exactly
$J_{h-i}(3^i w+r)$, since $q(2y+1)=1+q(3y+2)$ on these inputs.
Consequently the common mean for an upward edge at i, within
the same error, is
$$
   L_{R,i}=\frac1{3^i2^R}
       \sum_{3^i2^R\le y<3^i2^{R+1}} J_{h-i}(y).                  \tag{5}
$$
All the extra offsets used here fit a fixed polynomial bound.
By the triangle identity, for a pair of grades $e,e'$ the mean
is the oriented sum of the terms (5) along the integer segment
from e to $e'$, with error $O((1+n)K^{-10/9})$. For a descending
segment take the negative sum in the opposite direction.

## 4. A common leading value and subtraction of siblings

Lift $x=2^n w+a$. After n steps the first arm has grade
$e=Q_n(a)$ and state $3^e w+T^n a$. The second arm $2x+1$,
after $n+1$ steps, has grade $e'=1+Q_n(3a+2)$ and state
$3^{e'}w+T^n(3a+2)$. The offsets are polynomial in K by the
elementary bound $T^j y+1\le(3/2)^j(y+1)$. The actual large
inputs cannot yet have visited B. Thus
$$
 R_{K,n}(a):=\frac{K2^n}{2^K}S_{K,n}(a)
       = K \sum_{i=e}^{e'-1} L_{K-n,i}
                               + O((1+n)K^{-1/9})                \tag{6}
$$
using the oriented sum convention also when $e'<e$.

In (5) use [ONE_OCTAVE (9)](ONE_OCTAVE.md) at real starting
height $s=R+\gamma i$, with exact clock $h-i$.
The standardized argument is $O((1+\log K)/\sqrt K)$.
Since $2^s$ is an integer, the same unweighting as there uses the
test $u\mapsto 2^{\{u-s-\gamma(h-i)\}}=2^{\{u-\gamma h\}}$.
With $D'$ and $\lambda$ from that note, this gives uniformly
$$
 K L_{K-n,i}=c_{K,h}+o(1),\qquad
 c_{K,h}=2\log 2\sqrt{\mu/\pi}\,D'(0)
               \int_{\mathbb T}2^{\{u-\gamma h\}}d\lambda(u).
$$
Here $D'(0)=d f_L(0)>0$, the measure has mass d, and d is
positive. In particular $c_{K,h}$ is bounded above and bounded
away from zero. The case $n=0$ proves the claim about $S_{K,0}$.
We also have the uniform per-class formula
$$
     R_{K,n}(a)=c_{K,h}M_n(a)+o(1)(1+|M_n(a)|).                    \tag{7}
$$

For the asserted rounding we go back to **(6)**. At depth $n+1$
the two children of a have first grades $e+p,e+1-p$ and second
grades $e'+p',e'+1-p'$ for $p=T^n(a)\bmod2$,
$p'=T^n(3a+2)\bmod2$. On subtracting, all except two end terms
cancel, leaving
$$
   R_{K,n+1}(a)-R_{K,n+1}(a+2^n)
       =K\big((2p'-1)L_{K-n-1,e'}-(2p-1)L_{K-n-1,e}\big)+o(1)
       =2c_{K,h}(p'-p)+o(1).
$$
This uses the estimate with A increased by one if necessary.
Divide by $2R_{K,0}$ to obtain (1). Direct subtraction of (7)
would permit an accumulated error that need not tend to zero.

## 5. Spikes at the positive integer end of the table

Set $n=\lfloor\log_2 K\rfloor$, $m=\lfloor n/512\rfloor$.
The following is one consequence for $B=\{1\}$. Recover the
table of Q from (1)–(2). Count the integers $2^m\le a<2^{m+1}$
passing the two tests
$$
      Q_n(a)<17n/32,\qquad
                       16 S_{K,n}(a)> S_{K,n}(0).
$$
Let $N_K$ be the count. If a rounded table is undefined, set
$N_K=0$ on that K. With $H=\lim_j\mathbb E|M_j|$ on the binary
Haar tape,
$$
       \boxed{\displaystyle
          \lim_{K\to\infty}\frac{\sqrt m}{2^m}N_K
                   =2\sqrt{\mu/\pi}\,H d(1-d).}                    \tag{8}
$$
The factor H is positive since $\mathbb E M_j=1$, and finite by
INTERFACE §1. We first justify the separation by the two tests.

On a miss all states are at least 5, so an odd step grows by a
factor at most $(3+1/5)/2$. As $3+1/5<2^{7/4}$, an input of
size at most $2^{m+2}$ on a miss has
$Q_n\ge4(n-m-2)/7\ge9n/16$ for large m. On a hit with
$q\le4m$, the date of the hit is at most $10m$ for large m,
by [ONE_OCTAVE §2, (4)](ONE_OCTAVE.md) and its uniform reciprocal
bound for the simple segment before the hit. Thereafter the
two-cycle alternates, so $|Q_n-n/2|\le5m+1$. These statements
apply to a and $2a+1$. Also
$$
     M_n(a)=Q_{n+1}(2a+1)-Q_n(a),\qquad M_n(0)=n/2+O(1).
$$
By (7) the second test compares $2M_n(a)/n+o(1)$ with $1/16$
uniformly. With the bounds just given, two early hits fail this
test, a miss on a fails the first one, and an early hit on a with
a miss on $2a+1$ passes both.

The remaining cases need only be counted among inputs with no
counted merger between a and $3a+2$ (initial grades 0 and 1)
through $\lfloor m/4\rfloor$ steps. A merger by then guarantees
both the same hit status and $M_n(a)=0$, so the second test fails.
The surviving fraction is $O(m^{-1/2})$ by INTERFACE §1.
On those prefixes the additional requirement of a hit with
$q>4m$ costs $o(m^{-1/2})$ in the original sample. Indeed
apply the one-arm landing argument of [CLOCK_SLICE §§2–3](CLOCK_SLICE.md)
with m in place of K. Discard grades outside the prefix mean
by $2\sqrt m\log m$ and intercepts above $m^5$, a total cost
$o(m^{-1/2})$. For each remaining prefix, including those selected
by survival, the quotient log size is $m-\lfloor m/4\rfloor+O(1)$
and the current log height is this plus $\gamma$ times the
current grade and $O(1)$. A finite clock including that grade
lies at $m/(2\mu)+o_{\Pr}(m)$ uniformly. This gives the claim
since $1/(2\mu)<4$.

The counted event therefore differs from a hit on a and a miss
on $2a+1$ by $o(m^{-1/2})$ in probability. Apply INTERFACE (6)
to $a,3a+2$ with the binary hit label and no prescribed prefix.
The two orientations have combined capacity H. This proves (8).

Thus absence of a positive leading term in (8) is equivalent to
universal convergence, by the positive density of the precursor
set of any odd trit unit. This absence remains **open**.
At a fixed positive address a, the quantity $R_{K,n}(a)$
in (6) is bounded as K grows under universal convergence, since
both arms eventually alternate. A least failure would be odd,
say $2a+1>1$, and would give $R_{K,n}(a)\gg n$ at that fixed a
for all large K by the same parity bounds. The address zero has
a linear contribution even under universal convergence.

## 6. Arithmetic replay

[DyadicCurrent.lean](DyadicCurrent.lean) proves the raw grade
increment, recovery recursions, subtraction of sibling sums with
a common primitive, and uniqueness within the strict rounding
window after clearing denominators. [The checker](check_dyadic_current.py)
recovers every grade and gap through depth 14 from the actual
increments. It also computes the first-hit signed sums on two
small octaves and checks addition of the children in each.
The actual whole sums at $(K,h)=(12,29),(15,36)$ are $-15,6$.
The checker does not assume uniform rounding on these octaves.

The asymptotic statements are written arguments. The same files
check finite steps for [CURRENT_SPECTRUM](CURRENT_SPECTRUM.md).
Using Lean 4.36.0 with Std, the nine printed results use at most
`propext`, `Classical.choice` and `Quot.sound`. Replay here with

```sh
lean -DwarningAsError=true DyadicCurrent.lean
python3 -OB check_dyadic_current.py
```
