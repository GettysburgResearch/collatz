# One omitted shift per scale

**Status.** [Shift.lean](Shift.lean) checks this sufficient criterion for ordinary Collatz. Showing that the required shift exists is open.

## The finite question

For each power of two $d\ge256$, find **one** integer $0\le r\le d/4$ for which the following test has no hit. Use a reversed positive gap word $w$ of length $g$, total $t$ and numerator $C(w)$ as [before](README.md). The conditions are

$$
\begin{gathered}
d<4g,\qquad g+r\le 2d,\qquad r<g,\qquad
D\text{ odd},\qquad d<2D,\qquad g+r\le2D,\qquad D<3^g,\\
2^tD\equiv C(w)\pmod{3^g},\qquad
(g+r-1)3^g<2^tD<(g+r)3^g.
\end{gathered}
$$

These are the predicates `ShiftHit` and `MissingShift`. No source or orbit history is specified. The scan is finite since $g\le t$ and $2^t<2\cdot3^g$. The decoder gives an odd source $x<g+r\le 2d$.

For fixed $g,D,t$ the shift is unique. For fixed $g,r,D$ the clock is unique. Write $n=g+r$.

| Condition on the endpoint | Possibilities for the pair $(D,t)$ at fixed $g,r$ |
|---|---|
| $D\le n-1$ | At most one |
| $D\le2(n-1)$ | At most two |

Indeed, $D\le c(n-1)$ forces $3^g<c\,2^t$, while $n\le2D$ gives $2^t<2\cdot3^g$. For $c\le2$, the open interval for $D$ has length $3^g/2^t<2$ and contains at most one odd integer. Thus the first row admits only $t=\lceil g\log_2 3\rceil$ and the second row adds just the preceding total.

## Why a whole interval of shifts matters

Use a least failure $m$ and set $d$ to the first dyadic at least $m$. Let $D_i$ be its $i$-th odd state, $t_i$ the clock so far, and $V_i=2^{t_i}D_i/3^i$. The increments are $2^{t_i}/3^{i+1}>0$. The [price bound](Window.lean) yields $V_{2m}<2m$.

For **every** integer $0\le r\le m/2$, choose the first $g$ with $V_g<g+r$. This occurs by $g=2m-r$ because $V_{2m-r}\le V_{2m}<2m$. Also $V_0=m$ and $V_g>V_{g-1}\ge g+r-1$. Thus

$$
m<g+r\le2m,\qquad g+r-1<V_g<g+r.
$$

The different shifts have different crossing lengths on this one orbit. Since $d<2m$ and $D_g\ge m$, every $0\le r\le d/4$ gives a hit in the stated box. In particular the lengths each exceed $d/4$, and $D_g<3^g$ follows from $g+r<2g\le 2^g\le 2^t$. This proves `First.shifts`, then `of_missing_shift`.

This shifts the target from forbidding every address to showing that the set of represented shifts cannot cover an interval. For instance, an upper bound of $d/4$ on the total number of admissible address triples $(g,w,D)$ across all shifts would suffice. That last counting implication is a pigeonhole observation outside the formal reduction. No such bound is asserted.

Run `bash replay.sh` for the Lean proofs and axiom report.
