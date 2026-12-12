# An alternating reciprocal sum on one central ternary grid

**PROPOSED written theorem.** This isolates escape in the *least
positive residues* of a finite law on trits. The law uses all the
binary words of one prescribed grade with equal weights. No real
affine mark, unknown trajectory or conditioned survival is required
to form the sum. We prove boundedness and a limit. The upper bound
that would rule out escape remains open.

Take all words \(w=(w_0,\dots,w_{n-1})\in\{0,1\}^n\) with
\(\sum_i w_i=k\). Starting at \(r=0\), read the word from left
to right, applying
\[
             r\ \longmapsto\ (3^{w_i}r+w_i)/2\pmod{3^k}
\]
using the inverse of two. Write \(r_w\in\{1,\dots,3^k\}\) for the
least positive representative of the final residue. Use \(r_w=1\)
at \(k=0\). Define
\[
                 P_n(k)=\frac{3^k}{2^n}\sum_{\sum w_i=k}
                              \frac{(-1)^{r_w+1}}{r_w}.
\]

With \(T(2u)=u,\ T(2u+1)=3u+2\), set
\[
 U_j(x)=\prod_{\substack{0\le i<j\\T^i x\ {\rm odd}}}
                   \frac{3T^i x}{3T^i x+1},
 \qquad U(x)=\lim_j U_j(x),\qquad
 \bar U=\lim_{X\to\infty}\frac1{\log X}
                      \sum_{x\le X}\frac{U(x)}x .
\]
The last limit exists. Put \(\nu=\log2-\tfrac12\log3\) and
\(\alpha=\log_3 2\).

## Theorem

On the central grade alone,
\[
 \boxed{\displaystyle
   \lim_{m\to\infty}
       \left(\frac34\right)^m
       \sum_{\substack{|w|=2m\\\sum w_i=m}}\frac{(-1)^{r_w+1}}{r_w}
                    =\nu\bar U .}                                 \tag{1}
\]
There are absolute constants \(c>0,\ C<\infty\) with
\[
          c\,d_\infty\le\bar U\le d_\infty,\qquad
                  \sup_{n,k}|P_n(k)|\le C,                         \tag{2}
\]
where \(d_\infty\) is the logarithmic density of escaping starts.
In particular all positive trajectories are bounded if and only if
the lower limit in (1) is at most zero. The positive density in case
of a single escape follows from [TAO (2)](TAO.md).

More generally, let
\(\pi_n(k)=2^{-n}\binom nk,\ p_n(k)=\sum_{h\ge k}\pi_n(h)\),
with zero point mass outside the usual range. On any sequence
\(0\le k\le \alpha n+O(1)\) of integer grades,
\[
                P_n(k)=2\nu\bar U(1-p_n(k))+o(1).                 \tag{3}
\]
Thus **every** fixed slope in \((1/2,\alpha]\) gives twice the
central limiting value, including slopes strictly below those
of possible nonstandard cycles. This cancellation of cycles comes
from the factor \(U_j\) in the proof. In contrast the *unweighted*
signed currents of [CURRENT](CURRENT.md) in the lower part of this
slope range detect all failures.

[PR230, physical-clock increments](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/INCREMENTS.md)
uses this same discrepancy D and identifies the surviving
signed mass without grade restriction.
The survival product is also used in
[PR232, Ternary potential](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_RIESZ.md)
and [PR233, Trit Poisson](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/TRIT_POISSON.md).
Here a finite reciprocal identity and a stopped binomial difference
give a signed formula at fixed grade and fixed total time.

## 1. Exact ordered sums

Write \(q_j(x)=\sum_{i<j}(T^ix\bmod2)\),
\(a_j(x)=2(T^j x\bmod2)-1\), and define
\[
        D(x)=\frac{3\mathbf1_{x\equiv2\bmod3}-1}{2x}.
\]
Let \(L_j(h)\) be the sum in increasing order
\[
               L_j(h)=\sum_{q_j(x)=h} \frac{U_j(x)a_j(x)}x
                           \qquad(x\ge1).
\]
Then
\[
        P_n(k)=\sum_{\substack{x\le2^n\\ q_n(x)=k}}
                    \frac{U_n(x)a_n(x)}x,\qquad
        |P_n(k)-L_n(k)|\le\pi_n(k).                               \tag{4}
\]

Indeed for a word w with k ones, the affine map has slope
\(\lambda=3^k/2^n\) and intercept \(\beta\) with
\(\beta\equiv r_w\bmod3^k\). Its positive integer inputs lie
in one residue class modulo \(2^n\) by the parity bijection, and
its possible positive integer outputs are **all** the positive
integers in the residue \(r_w\bmod3^k\). For the latter assertion
invert in reverse order. Each inverse odd step amounts to
\((2y-1)/3\), giving a positive odd integer whenever integral,
and each even inverse doubles. The trit congruence ensures
integrality at each odd inverse by successive reduction modulo
three and division, or by using the affine formula for each
shorter word. Thus the first positive input goes exactly to
\(r_w\), in particular \(\beta<r_w\). Subsequent inputs in the
same class add \(3^k\) each time to the output. Finally
\[
                   U_n(x)/x=\lambda/T^n x                         \tag{5}
\]
by telescoping the factors. Hence each residue contributes an
alternating series with first term as in \(P_n(k)\) and remainder
bounded by \(\lambda/3^k=2^{-n}\). This proves (4), including
convergence of the ordered series.

Splitting the first bit gives the exact identity
\[
 L_{j+1}(h)=\tfrac12[L_j(h)+L_j(h-1)]
        +\sum_{q_j(x)=h-1}D(x)U_j(x)a_j(x).
\]
Indeed the odd predecessor of x, when present, has
\(U_1((2x-1)/3)/((2x-1)/3)=3/(2x)\). The series of the
two branches converge separately by the alternating flip in (4).
For the odd branch the restriction on x modulo three can be
imposed by taking step \(3\cdot2^j\) on each allowed class,
still an odd number of flips. We have \(L_0(0)=\log2\).

## 2. The terminal factor and the loss of its mass

For fixed n,k set \(F_i(x)=p_{n-i}(k-q_i(x))\).
As in [CURRENT (4)](CURRENT.md),
\(2(F_{i+1}-F_i)=a_i\pi_{n-1-i}(k-1-q_i)\).
Thus iteration of the recurrence yields
\[
 \begin{aligned}
   L_n(k)&=(\log2)\pi_n(k)+2\sum_{x\ge1}D(x) G_{n,k}(x),\\
   G_{n,k}(x)&=\sum_{i<n} U_i(x)(F_{i+1}(x)-F_i(x))\\
       &= U_n(x)\mathbf1_{q_n(x)\ge k}-p_n(k)
            +\sum_{i<n}(U_i(x)-U_{i+1}(x))F_{i+1}(x).
 \end{aligned}                                                     \tag{6}
\]
The last line is a convex combination of numbers in \([0,1]\)
minus \(p_n(k)\), so \(|G_{n,k}|\le1\).
For fixed x, the losses \(U_i-U_{i+1}\) are summable and
\(F_{i+1}-p_n(k)\to0\) uniformly in k for fixed i, by the
binomial maximum. Thus
\[
   G_{n,k}(x)=
       U(x)\big(\mathbf1_{q_n(x)\ge k}-p_n(k)\big)+o_x(1).
\]
Every bounded positive orbit is eventually periodic with at least
one odd departure per period, hence has \(U=0\). Every escaping
orbit is simple, and has \(U\ge c>0\) uniformly by the simple-path
reciprocal packing argument of [CURRENT §4](CURRENT.md). Indeed
there the octave count is uniform for infinite simple paths.
By (5), \(q_n(x)-\alpha n\to+\infty\) on escape.
Consequently for the range of (3),
\[
               G_{n,k}(x)=U(x)(1-p_n(k))+o_x(1).                  \tag{7}
\]

## 3. Uniformity on the positive integers

For every \(A>0\) the sums weighted by D in (6) above \(x>X\)
are \(O_A((1+\log X)^{-A})\), uniformly in n,k. To see this, on
an octave \(Y\le x<2Y\) use \(r=\lfloor(\log_2 Y)/4\rfloor\).
For \(i\le r\),
\[
              1-U_i(x)\le\sum_{j<r}\frac1{3T^j x}
                             \le 2^r/(3Y).
\]
If \(n\ge r\), in the last line of (6) drop all losses before r
and replace \(U_r\) by one in the remaining products. The total
pointwise cost is \(O(2^r/Y)\), and the test left is a bounded
function of \(q_r,T^r x\) since every later loss factors as
\(U_r\) times the corresponding loss from this restart.
Apply [TAO (1)](TAO.md) to subintervals of the octave and use
partial summation as in [CURRENT §2](CURRENT.md). For \(n<r\)
the pointwise cost of dropping all losses is still \(O(2^r/Y)\)
and the remaining grade test uses period \(2^n\), coprime to
three. Summation over octaves gives the result. The same tail
bound holds for \(D(x)U(x)\) by replacing \(U(x)\) by \(U(T^r x)\).

Finally,
\[
          D(x)U(x)=\sum_{Ty=x} U(y)/y-U(x)/x .
\]
Thus the weighted reciprocal sum \(H(X)=\sum_{x\le X}U(x)/x\)
satisfies
\[
         2\sum_{x\le3Y}D(x)U(x)=2H(2Y)-H(Y)-H(3Y)
\]
for integral Y, and up to \(O(1/Y)\) for real \(Y\ge1\).
Indeed the even inflow through \(3Y\) is \(H(3Y)/2\) and the
odd inflow is \(H(2Y)-H(Y)/2\), using \(U(2x)=U(x)\) and the
odd predecessor identity in §1.
Integrate in \(\log Y\) as in [CURRENT §3](CURRENT.md).
It follows that \(\bar U\) exists and
\(\sum D(x)U(x)=\nu\bar U\). Now (4), (6), the tail estimate
and (7) prove (1)–(3).

[Finite controls](check_trit.py) check the trit representatives,
the survival product identity and the binomial loss expansion.
They do not test any limit or analytic input.
