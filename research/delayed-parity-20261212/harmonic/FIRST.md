# First visits, stationary mass and the correction around a cycle

**PROPOSED written theorem.** The pointwise saving of [TARGET](TARGET.md)
holds at **every** positive address if one counts first visits.
There are two further consequences. The raw and geometric trit
rows have the same limit at every odd address, with total
variation controlled by this limit at ternary units. Every
periodic point has stationary mass bounded below by an absolute
positive constant. The latter bound has no claimed useful
numerical constant. The arguments do not settle escape or
exclude extra cycles.

Use \(T(2u)=u,\ T(2u+1)=3u+2\), and the notation of TARGET,
including the products \(U_n\), the rows \(A_n(k,y)\),
\(h_n(y)=\sum_k A_n(k,y)\), \(h(y)=\lim_n h_n(y)\),
\(H_y=\{x:T^j x=y\text{ for some }j\ge0\}\) and \(m=\min H_y\).
Put \(\nu=\frac12\log(4/3)\). Write \(\delta_y\) for the
natural density of \(H_y\), also its logarithmic density. At periodic y let L be the
least positive period, p its number of odd departures and
\(v=U_L(y)=3^p 2^{-L}<1\). At all other y put \(v=0\),
omitting terms multiplied by v. Set
\[
 \begin{aligned}
 B_n(k,y)&=A_n(k,y)-v A_{n-L}(k-p,y),\\
 b_n(y)&=\sum_k B_n(k,y),\qquad b(y)=(1-v)h(y),\\
 d&=b(y)+1/y .
 \end{aligned}
\]
Negative dates or grades always give zero. For odd y use the
geometric-gap row \(W_j\) of [INCREMENTS](INCREMENTS.md) and
put
\[
                w_j(y)=(W_j(y)-v W_{j-p}(y))/y .
\]
Both subtractions remove exactly all subsequent visits, by
deleting the last lap. Define \(\Delta f_n=f_{n+1}-f_n\).

## 1. Results

The estimate of [TARGET (1)](TARGET.md) extends as follows,
uniformly in y. Take \(\eta=0.06500\) with the inputs specified
there, or any \(0<\eta<1-H_2(\log_3 2)\) with only [TAO](TAO.md).
Omit terms in w at even y. Then
\[
 \begin{gathered}
     1/m\ll d\ll m^{-\eta},\qquad
     \sum_{n\ge0}(|\Delta b_n(y)|+|\Delta w_n(y)|)\ll d,\\
 \boxed{\displaystyle
     \sup_{n,k} B_n(k,y)
       +\sup_n (|\Delta b_n(y)|+|\Delta w_n(y)|)
                 \ll d(md)^{-\eta}\ll m^{-(2\eta-\eta^2)} .}       \tag{1}
 \end{gathered}
\]
[TARGET (2)](TARGET.md) holds as well with \(B_n,b(y)\)
in place of \(A_n,h(y)\). In particular the estimates do
not incur a constant growing with the period.

At every ternary unit y we have \(d\asymp b(y)\),
\[
 \boxed{\begin{gathered}
     \lim_{j\to\infty} W_j(y)/y=h(y) \quad (y\text{ odd}),\\
     \sum_{n\ge0}\left(|\Delta h_n(y)|+
                  |\Delta W_n(y)|/y\right)\ll h(y).
 \end{gathered}}                                                  \tag{2}
\]
Again omit W at even y. In particular both rows have maximal
value comparable with their limit when normalized as in (2).
At multiples of three the first displayed limit is also valid,
since \(h_n(y)=2^{-n}/y\) and \(W_j(y)=0\) for \(j>0\).

The density \(\delta_y\) exists at every address. We obtain
\[
 \boxed{\begin{gathered}
   0\le \nu\delta_y-(1-v)h(y)\ll\delta_y^2,\qquad
                  (1-v)h(y)\asymp\delta_y,\\
              h(y)\gg1\qquad(y\text{ periodic}).
 \end{gathered}}                                                  \tag{3}
\]
In particular all sites on any cycle have
\(h(y)=(\nu\delta_y/(1-v))(1+O(\delta_y))\). The error
in this **relative** approximation tends to zero along
any sequence of distinct cycles by disjointness of their
basins. In the static threshold test of
[FLUX (1)](../slopes/FLUX.md), the formula holds at **every**
sufficiently small \(t>0\), even at the mass of an escaping
component. A variant with \(\delta_y\) holds at every positive
threshold. See §5.

## 2. Controlling the roots with a first-visit condition

Write \(r(x)\) for the **first** time to y on \(H_y\). Every
stopped path is simple. The rows \(b_n(y)\) tend to b by
[FLUX](../slopes/FLUX.md). Choose \(\beta>11/20\) close
to \(\log_3 2\) as in TARGET, and put
\[
   {\cal R}_y=\{z\in H_y:q_i(z)\ge\beta i\ (1\le i\le r(z))\},
               \qquad R_y=\sum_{z\in{\cal R}_y}1/z .
\]
As before cut at the first maximum of \(\beta i-q_i\)
through the time to y. The prefix is a strict record path
to a root. Conversely in concatenating such a prefix and
the fixed segment from the root to y we must exclude visits
to y strictly before the end of the prefix.

We claim
\[
          1/m\ll R_y\ll d,\qquad R_y\ll m^{-\eta}.                \tag{4}
\]
The last bound follows from [FLOOR §4](../slopes/FLOOR.md),
since all these roots satisfy the grade restriction through
some time to y. Cutting the path from m gives a root z
with \(m\gg z\) by the simple-path product bound of TARGET
and \(2^i3^{-q_i}\ge1\) on its strict prefix. This proves
the first inequality. For nonperiodic y the remaining bound
is [TARGET (3)](TARGET.md), so suppose y is periodic.

For each root \(z\ne y\) use \(u=Tz\), since z is odd
and \(u\equiv2\bmod3\). In row \(b_n(y)\) take the strict
cone for the score \(11i-20q_i\) to u at time \(n-r(u)\),
then the fixed part from u to y. If u is nonperiodic the
cone cannot contain a visit to y. If z itself is periodic
the cone cannot have visited y before reaching u either.
Indeed the final step of every nonempty strict word is even,
whereas the periodic predecessor of u is z, which is odd.
Thus in both cases these are first visits at n. As in TARGET,
each such cone gives \(\gg1/z\) in the limit inferior by
[TAO §4](TAO.md), and any finite selection of these families
overlaps at most ten times by the integer score after u.
Their total root sum is \(O(b)\).

To bound the missing roots, first note
\[
               \sum_{x\ \mathrm{on\ the\ cycle}}1/x
                 \ll \sum_{z\in{\cal R}_y\ \mathrm{on\ the\ cycle}}1/z
                 \ll b+1/y.                                      \tag{5}
\]
Indeed assign each x on the cycle to the root obtained by
cutting its path through its first visit to y. If the prefix
has length i, then \(x\gg e^{\gamma i}z\) for
\(\gamma=\log2-\beta\log3>0\). For fixed z and i the
corresponding x is unique on the cycle, giving the geometric
sum. Any missing root is nonperiodic with periodic successor u.
Charge \(1/z\le 2/u\) to that successor, using injectivity on
odds. This proves (4).

At a ternary unit, \(b\gg1/y\). For nonperiodic y the
strict cone at y suffices. For periodic y choose the first
odd z starting from y, allowing \(z=y\). Then \(z\le y\).
Apply a single cone to \(u=Tz\) followed by the segment
to y as above. The final even departure again rules out
an earlier visit, with no score requirement after u when
using just one cone. In particular (5) is \(O(b)\), and
\[
      1-v\le\sum_{\substack{x\ \mathrm{on\ the\ cycle}\\x\ \mathrm{odd}}}
                   \frac1{3x+1}\ll b .
\]
This proves the periodic lower bound in (3).

## 3. Signed cells and the two time coordinates

Keep the notation of TARGET with the new first-visit
time, so \(\ell(x)=(-r(x),q_{r(x)}(x))\) and
\[
 \begin{split}
 G(t,a)&= B_{-t}(a,y),\\
 P(t,a)&=\sum_{\ell(x)=(t,a)}
       \frac{3\mathbf1_{x\equiv2\bmod3}-1}{2x}\, U_{r(x)}(x).
 \end{split}
\]
By assignment along any simple stopped path as in (5),
\[
                   1-U_{r(x)}(x)\ll R_y\ll d.                    \tag{6}
\]
Thus the width and short-segment argument proving
[TARGET (4)](TARGET.md) holds without change.

The signed strict-cell estimate [FLOOR (5)](../slopes/FLOOR.md)
also persists after forbidding visits to y before the prefix
endpoint. Indeed its small-final-score case uses an unsigned
upper bound. In its other case one observes the prefix of length i
at an early date \(i'=\lfloor a'i\rfloor\), with \(2^{i'}/R\)
exponentially small for \(R=2^i3^{-q_i}\). Requiring avoidance
of y from that early date through date \(i-1\) is a test of
\(T^{i'}x\). Earlier visits affect at most
\(\sum_{j<i'}2^j<2^{i'}\) starts. So the same bound holds
uniformly in y.

This gives exactly [TARGET (5)](TARGET.md), with the sum-norm
bound \(O(R_y)\). To account for the birth at time zero and
the one prohibited predecessor, replace P by
\[
         P'=P+\tfrac1y\mathbf1_{(1,-1)}
                   -\tfrac vy\mathbf1_{(1-L,p-1)}
\]
where the indicators denote single positions. Then
\[
 G(t,a)=\tfrac12[G(t+1,a)+G(t+1,a-1)]+P'(t+1,a-1).
\]
Indeed prepending one step to a first-visit path fails to give
a first visit only when the new start is y. In that case the
complete path has length L, grade p and weight \(v/y\).
Both boundary entries meet the same estimates, by (4) and
\(1/y\le1/m\). Thus the propagation and squared-norm argument
at the end of TARGET proves the claims about B and its energy.

Summing the recurrence over a gives
\(\Delta b_n(y)=\sum_a P'(-n,a)\) for \(n\ge0\).
This also gives \(d\ll R_y\) by telescoping and
\(b_0=1/y\). For odd y, summing G over t at grade j
gives exactly \(2 w_j(y)\). Indeed the odd starts contribute
\(w_j(y)\) by the geometric word formula, and all \(2^i\)
multiples of an odd start have the same grade, with weight
scaled by \(2^{-i}\). The initial halvings cannot hit the odd
target earlier. These are finite sums in mass by the finite
geometric transfer. Hence for \(j\ge0\)
\[
       \Delta w_j(y)=\sum_t P'(t,j),\qquad
             \lim_j w_j(y)=\sum_{t,a}P'(t,a)=b(y).
\]
This proves (1). Inserting the repeated laps means convolving
the two first-visit rows with masses \(v^i\) at shifts \(iL\)
and \(ip\), respectively. The total variation bounds include
the initial \(1/y\) on extending by zero. Convolution therefore
costs a factor at most \(1/(1-v)\), and the limit is multiplied
by the same factor by dominated convergence. Since \(d\asymp b\)
at units, (2) follows.

## 4. The ordinary density

For the uncorrected first visits put
\(C_n=\sum_{r(x)=n}1/x\), and
\(F(Y)=\sum_{x\le Y,\ x\in H_y}1/x\).
By [SHELL (4)–(5)](SHELL.md) at the singleton target,
or its fixed-target proof using only the large octaves,
\[
     \lim_n C_n=
       \sum_{x\in H_y}\left(\sum_{Tu=x}1/u-1/x\right)
                         +(1-\chi)/y ,
\]
where \(\chi=1\) for periodic y and zero otherwise.
The series is ordered by increasing x. Its value through
\(x\le3Y\), including the boundary term, is precisely
\[
              F(2Y)-\tfrac12 F(Y)-\tfrac12 F(3Y)
\]
for sufficiently large integers Y. Indeed the even inflow
is \(F(3Y)/2\), and the odd inflow is \(F(2Y)-F(Y)/2\)
less \((1-\chi)/y\), since \(Tu\in H_y\) holds on
\(H_y\) with the sole possible exception of \(u=y\).
The averaging argument [CURRENT §3](CURRENT.md) gives
existence of the logarithmic density \(\delta_y\) and \(\lim C_n=\nu\delta_y\).
All stopped products are bounded below by an absolute
constant, so \(b\asymp\delta_y\). At units, (6) now gives
\(0\le \nu\delta_y-b\ll d\,\delta_y\ll\delta_y^2\).
At nonunits both sides are zero. This proves (3).

For completeness the natural density interpretation follows
directly by the following argument suggested by the author of
[FLUX](../slopes/FLUX.md). The stronger ordinary entrance law of
[PR234, HEAT](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/HEAT.md)
also suffices. Put \(A=\log2,\ B=\log3\). Along any sequence
\(u\to\infty\), pass to a locally uniform subsequential limit
\[
             f(t)=\lim (F(e^{u+t})-F(e^u)-\delta_y t).
\]
This is possible by the harmonic interval bound
\(|F(e^x)-F(e^z)|\le |x-z|+O(e^{-\min(x,z)})\), using first
a diagonal subsequence at rational points. The limit is
Lipschitz. The boundary identity above, valid to \(O(1/Y)\)
on rounding real Y, gives
\[
       f(t)=\tfrac12[f(t-A)+f(t+B-A)] .
\]
For fixed w, \(g(t)=f(t+w)-f(t)\) is bounded and satisfies
the same equation. Iterate n times and compare \(g(t+B)\)
with \(g(t)\). Their difference is bounded by \(\|g\|_\infty\)
times the sum norm of the first difference of a fair binomial
row, which tends to zero. Thus g is B-periodic and then
A-periodic by the equation. Hence g is constant by irrationality.
Since \(f(0)=0\), this makes f linear. Its equation forces slope
zero because \(2A\ne B\). Therefore all these limits vanish,
giving convergence of reciprocal mass on each fixed
multiplicative interval. Partial summation on
\([\epsilon X,X]\), then \(\epsilon\downarrow0\), gives
natural density.

## 5. Two monotone threshold tests

There is an absolute constant \(c>0\) for which
\[
                  \min(c,h(Tx))\ge\min(c,h(x)).                   \tag{7}
\]
Indeed if x is even we have \(h(Tx)\ge h(x)\) by the stationary
row equation of FLUX. For odd x the sibling \(u=3x+1\) is
a ternary unit. We proved \(h(u)\ge c/u\) in §2, so
\[
                 h(Tx)-h(x)=h(u)-h(x)/u\ge(c-h(x))/u .
\]
Take c small enough that every periodic point also has
\(h(y)\ge c\). For each \(0<t<c\), \(\{h>t\}\) is forward
invariant and contains every cycle. Its nonperiodic vertices
are covered by a finite set of trajectories by
[FLOOR (2)](../slopes/FLOOR.md), since \(m\ll t^{-1/\eta}\).
On each escaping ray the limiting h is \(L_C\) by FLUX.
It can exceed t anywhere on the ray only if \(L_C>t\),
by (7), and then exceeds t eventually.
This proves [FLUX (1)](../slopes/FLUX.md) at **all** these t,
including \(t=L_C\), by the same finite-path summation.
More explicitly, after merging the finite list of trajectories,
each remaining infinite ray contributes one. Closed cycles have
net zero, and the finitely many incoming trees cancel between
their starts and their merges.

There is a version with the uncorrected first visits. For
**every** \(t>0\) the following sum has finite support after
the indicated subtraction:
\[
 \boxed{\displaystyle
 \sum_y \left[\mathbf1_{\delta_y>t}
         -\sum_{Tx=y}\mathbf1_{\delta_x>t}\right]
    =\#\{C\text{ escaping with density }d_C>t\}.}                   \tag{8}
\]
Indeed \(\delta_{Tx}\ge\delta_x\) by containment, and
\(\delta_y\ll m^{-\eta}\) by (1) and (3), so the selected
vertices lie on finitely many trajectories. Along each escaping
trajectory \(y_i=T^ix\) in C, the sets \(H_{y_i}\) increase to C.
Their densities tend to \(d_C\). To justify this step, the
series for \(\nu\delta_{y_i}\) in §4 have a uniform tail
in the limit \(i\to\infty\), by [SHELL (4)](SHELL.md) with
one target at height \(y_i\to\infty\). Truncate, use the
setwise increase on a finite list, then remove the cutoff by
[CURRENT (6)](CURRENT.md). Thus exactly the rays counted in
(8) survive, proving the formula by finite-path summation.
In each of these formulas finiteness of the support gives no
explicit bound on its largest element.

[Finite controls](check_first.py) compare first visits with
deletion of the last lap, check the signed recurrence including
the endpoint correction, and check the harmonic boundary identity
on both periodic and nonperiodic inputs.
