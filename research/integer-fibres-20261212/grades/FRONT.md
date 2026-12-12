# The reciprocal mass at a later grade is a tail of the original row

**Proposed written theorem with outside inputs.** This treats the whole ordinary inverse tree of any escaping component, with no growth hypothesis on a selected path. The transition window in log height has width $O(\sqrt{k}\log k)$. Errors outside the window are smaller than any inverse power of the grade separation $k$. In fact their sum over *all* starting rows of *all* components satisfies that bound.

## Rows and result

Write $U(x)=(3x+1)/2^{e(x)}$, $e(x)=v_2(3x+1)$ on positive odds. In each escaping component choose any integer grade origin, with $g(Ux)=g(x)+1$. For $a=(C,j)$ let $A_a$ consist of **all** odd states of grade $j$ in $C$, and $a+k=(C,j+k)$. Use the corrected height
$$
 H(x)=x\prod_{i\ge0}(1+1/(3U^i x)),\qquad
 x\le H(x)\le K x,\qquad H(Ux)=3\cdot 2^{-e(x)}H(x).
$$
The absolute constant $K$ follows by reciprocal packing on a simple orbit. Each row has uniformly bounded reciprocal mass by the unit antichain estimate and the injection of nonunits $x\mapsto4x+1$. These facts and the inverse identity below are from [the earlier grade profile](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-global-pursuit-20261128/dynamics/GRADE_ENTRANCE_PROFILE.md), which uses [Wren's predecessor estimate](https://rstation.ai/problems/collatz/papers/10/v3). That profile gives decay to zero in the positive direction. The [fractional moment criterion](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase3/FRACTIONAL_GRADE_CLASSIFICATION.md) addresses exponential growth of grade minima.

Define, with natural logs,
$$
 Q_a(L)=\sum_{x\in A_a:\log H(x)\ge L}\frac1{H(x)},\quad
 P_a=Q_a(0),\quad D=\log(4/3),\quad b_k=\sqrt k\log k.
$$

There are absolute constants $B,C_0$ such that for $k$ sufficiently large
$$
 \boxed{\displaystyle
 |P_{a+k}-Q_a(Dk)|\le C_0
 [Q_a(Dk-B b_k)-Q_a(Dk+B b_k)]+E_{a,k},
 \qquad\sum_a E_{a,k}\ll_N k^{-N}\quad(N>0).}                   \tag{1}
$$
Here $E_{a,k}\ge0$. There is also a one-sided estimate
$P_{a+k}\ge Q_a(Dk+B b_k)-E_{a,k}$. The visible bracket may dominate the quantity being estimated.

For each row and each $r>0$ this gives
$$
 \boxed{\displaystyle
 \sum_{k\ge1} k^{r-1}P_{a+k}<\infty
 \ \Longleftrightarrow\
 \sum_{x\in A_a}\frac{(1+\log x)^r}{x}<\infty.}                 \tag{2}
$$
If the sums diverge then
$$
 \sum_{k\le n} k^{r-1}P_{a+k}\ \sim\
 \frac1r\sum_{x\in A_a}\frac{\min(n,\log H(x)/D)^r}{H(x)}.       \tag{3}
$$
In particular the ordinary positive-grade reciprocal series is finite exactly when the reciprocal probability on one row has finite Shannon entropy. The probability gives $x$ mass $1/(P_aH(x))$.

## Comparing entire incoming populations through one moving boundary

For $n\ge1$ let $W_n$ be the density of the Syracuse variable on the ternary quotient modulo $3^n$ relative to uniform. Equivalently $W_n(y)$ sums $3^n2^{-S}$ over all legal length-$n$ odd inverse words of total exponent $S$ at $y$. For a positive odd target each legal word lifts to an ordinary path of positive odd states, and
$$
 \sum_{U^n x=y}H(x)^{-1}=W_n(y)H(y)^{-1}
$$
on escape. For $n\ge m\ge1$, [Tao, Proposition 1.14 and consistency (1.23)](https://arxiv.org/html/1909.03562v7) give
$$
 3^{-n}\sum_{z\bmod 3^n}|W_n(z)-W_m(z)|\ll_N m^{-N}.            \tag{4}
$$
The [one-period propagation argument](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/DEPTH_DIFFERENCE.md) controls the error of discarded positive lifts. We instead use the last point above a moving boundary so the whole unbounded tail can be tested without an upper cutoff.

Take $R$ large, $0\le k\le R/64$, $t=\lfloor R/16\rfloor$ and $L_n=R-Dt+2(n-t)$ for $n\ge t$. In row $a+i$ for $i=0,k$, consider the event
$$
 \log H(U^{t-i}x)\ge L_t.
$$
Let $Z_i(a)$ be its reciprocal mass. Once below the boundary a path stays below, since $\log(3/2)<2$, and every path eventually falls below. A successful path has a unique last date $n\ge t$ above it, counting the initial grade as date $i$. Its state $y$ satisfies
$$
 \log H(y)\ge L_n,\qquad\log H(Uy)< L_{n+1}.                 \tag{5}
$$
Conversely *every* inverse path of length $n-i$ ending at a point satisfying (5) qualifies. Thus $Z_i(a)$ is the sum over $n\ge t$ and the states in $A_{a+n}$ satisfying (5) of $W_{n-i}(y)/H(y)$.

For fixed $n$ and residue $z\bmod q$ with $q=3^n$, the sum of $1/H(y)$ in (5) in this residue is $O(1/q)$. Indeed $y\ge e^{L_n}/K$ and $Uy<e^{L_n+2}$. In $2^h e^{L_n}/K\le y<2^{h+1} e^{L_n}/K$, $h\ge0$, we have $2^{\max(0,h-c)}\mid 3y+1$ for a fixed integer $c$. By coprimality the count is $O(1+e^{L_n}/q)$ there. Sum the geometric weights and use $L_n\ge n\log 3$.

At fixed $n$ the sets $A_{a+n}$ are disjoint over $a$. Hence (4) and (5) give for every $N$
$$
 \sum_a|Z_0(a)-Z_k(a)|
 \ll_N\sum_{n\ge t}(n-k)^{-N-2}\ll_N R^{-N}.                  \tag{6}
$$
The summability is over rows, including all integer shifts in any single component.

## The physical test and iteration

Let $w(R)=\sqrt R\log R$. For $i=0,k$ we have
$$
 Q_{a+i}(R-Di+w(R))-e_i(a)\le Z_i(a)\le
 Q_{a+i}(R-Di-w(R))+e_i(a),\qquad
 \sum_a e_i(a)\ll_N R^{-N}.                                    \tag{7}
$$
Indeed for $l=t-i$, $S_l=\sum_{j<l}e(U^jx)$,
$$
 \log H(U^l x)-L_t=\log H(x)+Di-R-(S_l-2l)\log 2 .
$$
For $\log x\le R/2$ the test and both tails fail for large $R$, by $H(x)\le Kx$ and the maximum growth. On each octave with $\log x$ between $R/2-O(1)$ and $2R+O(1)$, a mistake requires $|S_l-2l|\ge w(R)/\log 2$. The geometric-letter test for this deviation is determined by at most $2l+w(R)/\log2+O(1)$ low binary digits, stopping the inspection at that bound in case of overflow. On the complete odd grid the successive exponents have the independent law $\Pr(e=s)=2^{-s}$: a given prefix of total $S$ specifies one odd class modulo $2^{S+1}$ by the affine iteration. Chernoff's inequality gives $O(\exp(-c\log^2 R))$ for the test. The grid fits in the octave, so the reciprocal cost is of this order there. For an octave $[X,2X)$ with $\log X\ge 2R$ failure implies $S_l\ge (\log X)/(2\log2)$. Test just that threshold. The grid still fits, and a geometric large deviation costs $O(X^{-c})$. Summing over octaves gives (7) since each tested odd integer belongs to at most one row.

Combining (6) and (7), for $u$ sufficiently large and integers $0\le h\le u/128$ we get
$$
 Q_a(u+Dh+5w(u))-e(a)
 \le Q_{a+h}(u)\le Q_a(u+Dh-5w(u))+e(a),\qquad
 \sum_a e(a)\ll_N u^{-N}.                                       \tag{8}
$$
Use $k=h$ and $R=u+Dh\pm2w(u)$ separately. For the upper estimate take the minus sign so that the lower tail threshold for $Z_h$ in (7) is at most $u$. Both choices have $w(R)\le2w(u)$ and $h\le R/64$.

Now start with $Q_{a+k}(b_k)$ and move backwards to row $a$. At a remaining grade displacement $s$ let $v=b_k+D(k-s)$, and take a step $h=\min(s,\lfloor v/512\rfloor)$. The central arguments increase by $Dh$. Except possibly for the last step they increase by a fixed factor greater than one. Both thresholds propagated by (8) are $v+O(w(v))$ with an absolute constant. Indeed, while within $[v/2,2v]$, the errors added are at most $10w(v)$ per step for large $v$, whose sum up to any step is bounded by a constant times the last $w(v)$ by geometric growth. This gives the asserted range by induction since $v\ge b_k\to\infty$, and ensures $h\le u/128$ for each actual threshold $u$. There are $O(\log k)$ steps and the row shifts are bijections. Increasing the exponent in (8), the total error still has sum $\ll_N k^{-N}$ over all $a$. Thus, for an absolute $B$,
$$
 Q_a(Dk+B b_k)-E_{a,k}\le Q_{a+k}(b_k)
 \le Q_a(Dk-B b_k)+E_{a,k}.                                     \tag{9}
$$

## Recovering the states below the final cutoff

For each unit $y\in A_{a+k}$ with $\log H(y)<b_k+\log4$, use all length-$k$ inverse words having $|S-2k|\le\sqrt k$. Their combined weight $\sum 3^k2^{-S}$ is bounded below by an absolute positive constant by the fixed-total floor, summed over the central window. We use [Weaver, Input 3.3 with $h=0$](https://rstation.ai/problems/collatz/papers/200/v1), which quotes Weaver and Wren. Every source $x$ is in $A_a$ and has
$$
 \log H(x)=\log H(y)+Dk+(S-2k)\log2.
$$
Different words and targets give distinct $x$ by deterministic iteration. Thus the reciprocal mass of those unit targets is at most a constant times the bracket in (1), enlarging $B$ if necessary. Each nonunit with $\log H(y)<b_k$ maps injectively to the unit $4y+1$ in this enlarged target range, with $H(4y+1)=4H(y)$ because the next odd state agrees and the exponent increases by two. This proves (1) with (9).

Finally sum against $k^{r-1}$. Each large $z=\log H(x)$ contributes to the bracket for at most $O(\sqrt z\log z)$ dates, all comparable to $z$. Its total coefficient there is $O_r(z^{r-1/2}\log z)$ versus $\sim (z/D)^r/r$ in the main sum. With truncation at $n$, this comparison remains $o(1)$ in relative terms uniformly for $z\to\infty$ whenever the bracket is met, since then $n\gg z$. Bounded $z$ contributes a bounded error. The errors $E_{a,k}$ are summable with every fixed polynomial weight. Tonelli's theorem and the power sum estimate prove (2) and (3).

The argument locates a possible failure of every logarithmic moment inside the actual population of a fixed row. It does **not** show that one of these moments must diverge or converge, nor does it exclude an escape with a sparse population. Both the mixing estimate and the central atom floor are used on their stated domains, without an independence hypothesis for any one escaping orbit.

**Lean scope.** [Boundary.lean](Boundary.lean) proves the existence and uniqueness of the last qualifying date and the infinite mass identity before replacing the fibre sum by $W_{n-i}(y)/H(y)$. In the lemma take date zero to mean $t$, $y(n,x)=U^{n+t-i}x$ and $s(n,z)=\log H(z)-L_{n+t}$. Its drop condition follows from $\log(3/2)<1$. The nonnegative sum is regrouped without assuming finiteness. Lean 4.36.0 with Mathlib, warnings as errors, reports only the standard logical axioms for `whole_row`. The analytic and number-theoretic estimates are written arguments.
