# Odd departures forced by two shifted squares and a full product grid

**Status.** Proposed elementary uniform theorem. It concerns initial segments of actual shortcut orbits. Changing the integer that generates the grid at each horizon is allowed. The proof also works for starting parameters in the 2-adic integers. The signed real positivity used below belongs to the parity correction, so this extension causes no conflict.

Write $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. Below $Q_x(t)$ counts the odd departures at raw dates $0,\ldots,t-1$. Fix distinct even shifts $h_1<\cdots<h_m$, $m\ge2$. For each odd integer $n$ take
\[
 v_{ij}=(n+h_i)(n+h_j),\qquad 1\le i\le j\le m,\qquad
 M=m(m+1)/2.
\]
Ordinary positive applications take all factors positive. Set $H=\max(2,|h_1|,|h_m|)$ and $q=\sum_{ij}Q_{v_{ij}}(t)$.

**Grid theorem.** Uniformly in the odd starting parameter and $t\ge3$,
\[
 q\ge (M-1)\log_2 t-O_{m,H}(\log\log(2t)).
 \tag{1}
\]
If all the counts are equal at date $t$, their common value satisfies
\[
 g\ge\log_2 t-O_{m,H}(\log\log(2t)).
 \tag{2}
\]
No shared endpoint is required. If two shifted squares alone are observed, the number of *distinct raw dates* with an odd departure on at least one arm is at least $\log_2 t-O_H(1)$. In particular, for any fixed $K$ there is a uniform date by which all but at most one of any bounded-diameter family of shifted odd squares have exceeded $K$ odd departures. This last statement follows by applying the two-square result to every pair, since two arms with at most $K$ departures occupy at most $2K$ dates.

## The positive rational obstruction

For an initial value $v$, with odd dates $d_1<\cdots<d_k<s$, write
\[
 S_v(s)=\sum_{a=1}^k 2^{d_a}/3^a.
\]
The shortcut identity is $v+S_v(s)=2^s T^s(v)/3^k$. Thus $S_v(s)\equiv-v\pmod {2^s}$ in the 2-adic integers. In particular, the congruence survives every odd denominator clearing.

First consider two shifted squares $p^2,(p+h)^2$ with nonzero even $h$ and odd $p$. Set $A=S_{p^2}(s)$ and $B=S_{(p+h)^2}(s)$. The exact identity for the squares gives
\[
 E(A,B)=(A-B-h^2)^2+4h^2 A
       =(A-B)^2+2h^2(A+B)+h^4\equiv0\pmod {2^s}.
 \tag{3}
\]
The rational on the left is strictly positive, including when both corrections vanish. If $s>0$, the initial date zero is occupied. Suppose the last occupied date is $d$ and the larger of the two counts is $k$. Each correction is less than $2^{d+1}$, and $3^{2k}E(A,B)$ is a positive integer divisible by $2^s$. Hence, with an absolute constant,
\[
 s\le 2d+2k\log_2 3+4\log_2(2+|h|)+O(1).
 \tag{4}
\]
This forces a last joint departure on a positive fraction of every long prefix having sublinear total odd count.

For clarity, if the distinct occupied dates are $0=d_1<\cdots<d_r<t$, put $d_{r+1}=t$. Use (4) with $s=d_{i+1}$. By then each arm has seen at most $i$ odd departures. Iterating $d_{i+1}\le 2d_i+2i\log_2 3+O(1+\log(2+|h|))$ gives
\[
 t\ll 2^r(1+\log(2+|h|)),
 \tag{5}
\]
since $\sum_{i\ge1} i2^{-i}<\infty$. This proves the asserted distinct-date estimate.

A qualitative argument illustrates why varying $p$ does not defeat (5). A binary limit of a sequence with bounded odd counts on both square arms would have finitely many odd departures on both arms, since any specified finite list persists on an open binary cylinder. Both limiting squares would equal the strictly negative rationals $-\sum 2^{d_a}/3^a$ in the 2-adic field. Subtracting their values gives $2hp+h^2\in\mathbf Q$, forcing $p\in\mathbf Q$, whose rational square is nonnegative. The effective argument replaces this compactness contradiction by (3).

## Linear relations across a long interval of even steps

For a cell $a=(i,j)$ put $u_a=h_i+h_j$, $w_a=h_i h_j$, and $Y_a=S_{v_a}(s)+w_a$. All the cells obey
\[
  Y_a\equiv -n^2-nu_a\pmod {2^s}. \tag{6}
\]
The least and greatest $u_a$ occur uniquely, at the two outside diagonal cells. Write their labels as $a_-,a_+$. For every other cell, eliminate the two coefficients of the line through these extremes. The quantity
\[
 D_a=(u_+-u_-)Y_a-(u_+-u_a)Y_--(u_a-u_-)Y_+
 \tag{7}
\]
is divisible by $2^s$ in the 2-adic integers.

Fix the entire horizon's total count $q$ and put
\[
 L=\left\lceil q\log_2 3+8\log_2(2H)+12\right\rceil .
\]
If the last occupied date among *all* cells before $s$ is $d$, then $|Y_a|<2^{d+1}+H^2$. The integer $3^qD_a$ has absolute value at most $12H3^q(2^{d+1}+H^2)<2^{d+L}$. Therefore $s-d>L$ forces $D_a=0$ for every cell. At such a date the points $(u_a,Y_a)$ lie on one exact rational affine line. Also, at every $s>0$, the outer two squares and (3) give the weaker universal estimate
\[
 s\le 2d+2L. \tag{8}
\]
Indeed, their shift difference has absolute value at most $2H$, the individual counts are at most $q$, and using the latest grid date as $d$ only increases the positive bound.

Group the distinct occupied dates in $[0,t)$ by splitting at consecutive gaps greater than $L$. Write $A_j,B_j$ for the first and last dates of the groups in order, $1\le j\le J$. Thus $A_1=0$ and $\sum_j(B_j-A_j)\le qL$. At every $A_j$ with $j\ge2$, the corrections calculated *before* the step at $A_j$ satisfy the exact affine-line identity. Consequently, for each $2\le j\le J-1$, the corrections accumulated in the entire $j$th group form a single rational affine function of $u_a$. Its values are nonnegative, and some value is positive because the group is occupied. Such a function is strictly positive on every interior argument and can vanish on at most one of the two extreme arguments. Both extremes have multiplicity one. The group thus contains an odd departure in every interior cell and at least $M-1$ distinct cells in total. This proves
\[
 q\ge (M-1)(J-2),\qquad
 Q_{v_a}(t)\ge J-2\quad\text{for every interior cell }a.
 \tag{9}
\]

Applying (8) before each new group and at the final horizon gives $A_{j+1}\le 2B_j+2L$ for $j<J$ and $t\le2B_J+2L$. Iterating from $A_1=0$ and using the span bound yields
\[
 t\le 2^J(q+2)L. \tag{10}
\]
If $q\ge(M-1)\log_2 t$, (1) is immediate. Otherwise $L=O_{m,H}(1+\log t)$ and the first part of (9) and (10) prove (1). If every cell has count $g$, either $g\ge\log_2 t$ or $q=Mg=O_m(\log t)$. The grid has an interior cell for every $m\ge2$. Its individual bound in (9) and (10) gives (2).

## Consequence for actual counted mergers

If two of the square arms reach the same state at the same raw date $t$ with equal odd counts, the exact shortcut identity gives
\[
  S_{p^2}(t)-S_{(p+h)^2}(t)=2hp+h^2.
\]
For positive $p,p+h$, the magnitude on the right grows linearly in $p$ for fixed nonzero $h$ and the left has magnitude less than $2^t$. Consequently a synchronized whole-grid merger with all factors growing forces both $t\to\infty$ and $g\ge\log_2\log_2 p-O_{m,H}(\log\log\log(16+p))$. This applies before reaching a prescribed later target and uses only the product structure and equality at the merger.

The estimates are logarithmic in the raw horizon. They leave open a positive-density component's supply of grids at growing, unanchored absolute grades, as well as the normal behavior of any one fixed escaping forward orbit. An upper bound of order $o(\log t)$ on the common counts for a family of mergers with unbounded $t$ would conflict with (2). No such upper bound is established here.
