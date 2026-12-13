# Counting escaping components from a single stationary row

**PROPOSED written theorem.** Use the shortcut \(T(2x)=x,\ T(2x+1)=3x+2\)
and the finite trit rows \(A_n(k,y)\) of [ENERGY](../harmonic/ENERGY.md).
Sum out the grade before passing to a limit. Put
\[
 b_x=U_1(x)=
 \begin{cases}3x/(3x+1)& x\text{ odd},\\1&x\text{ even},\end{cases}
 \quad h_n(y)=\sum_k A_n(k,y),\qquad h(y)=\lim_n h_n(y).
\]
The limit exists and is finite for every positive integer y. It satisfies
\[
        h(y)=\sum_{Tx=y}b_xh(x),\qquad h_0(y)=1/y .
\]
Write \(\nu=\tfrac12\log(4/3)\), and \(L_C=\nu\bar U_C\) for each
escaping component C as in ENERGY. Every \(L_C>0\) and \(\sum_C L_C\le\nu\).

For **almost every** \(t>0\) only finitely many summands below are nonzero,
and
\[
 \boxed{\displaystyle
 \sum_{y\ge1}\left(\mathbf1_{h(y)>t}-\sum_{Tx=y}\mathbf1_{h(x)>t}\right)
         =\#\{C\text{ escaping}: L_C>t\}.}                       \tag{1}
\]
The subtraction at a vertex precedes the infinite sum. The separate
counts can be infinite. No test for periodicity enters the formula.

For a convex function \(\phi\) on \([0,\infty)\) with bounded slopes
and \(\phi(0)=\phi'_+(0)=0\), put
\[
 C_\phi(y)=\phi(h(y))-\sum_{Tx=y}\phi(b_xh(x)),\qquad
 K_\phi(x)=\phi(h(x))-\phi(b_xh(x)).
\]
These quantities are nonnegative by convexity and the row equation.
Both sums in the following balance converge absolutely,
\[
 \boxed{\displaystyle
        \sum_y C_\phi(y)-\sum_x K_\phi(x)=\sum_C\phi(L_C).}        \tag{2}
\]
For \(p=3/2\) or 2 use \(\phi(u)=u^p\) through \(\nu\), extended
by its tangent line. This recovers respectively the coefficient in
[ENERGY (1)](../harmonic/ENERGY.md) divided by its Gaussian factor
and the limit in [SQUARE (2)](../harmonic/SQUARE.md) divided by four.
Compare [BRANCHES](../harmonic/BRANCHES.md) for a balance over all
dates and grades. Here the tangent extension controls potentially
large values on hypothetical long cycles.

For \(\phi_t(u)=(u-t)_+\), \(t>0\), we also obtain
\[
 \sum_x(1-b_x)h(x)=\nu-\sum_C L_C,\qquad
              \lim_{t\downarrow0}\sum_y C_{\phi_t}(y)=\nu .        \tag{3}
\]
Thus the last limit alone cannot distinguish escape. We have no
upper bound ruling out a positive right hand side in (1) or (2).
Even finiteness of the support in (1) gives no certified cutoff.

## 1. Pointwise limits and the total loss

Let \(U_j(x)=\prod_{i<j}b_{T^ix}\), \(U=\lim_jU_j\),
\(D(x)=(3\mathbf1_{x\equiv2\bmod3}-1)/(2x)\). By
[ENERGY (2)](../harmonic/ENERGY.md),
\[
 h_n(y)=\frac1y+\sum_{x\ge1}D(x)
              \sum_{j<n} U_j(x)\mathbf1_{T^jx=y}.                  \tag{4}
\]
The recurrence \(h_{n+1}(y)=\sum_{Tx=y}b_x h_n(x)\) follows from
the same endpoint identity.

Here are two uniform estimates for the part \(x>X\) of (4).
Its supremum over **nonperiodic** y and its weighted sum seminorm
\(\sum_y(1-b_y)|\cdot|\) are both \(O_B((1+\log X)^{-B})\)
for every B. For any fixed periodic y the pointwise bound holds
with a constant depending on its cycle.

Indeed, in a dyadic octave \([Y,2Y)\) take \(r=\lfloor(\log_2Y)/4\rfloor\).
For each \(j<r\) the supremum costs \(O(2^j/Y)\) since each output
has at most \(2^j\) ancestors at that date. The weighted seminorm has
the same bound by \(T^jx\ge Y/2^j\). For the later dates group once
by \(T^rx=z\). The sum of the absolute grouped coefficients
\(\sum_{x:T^rx=z}D(x)U_r(x)\), restricted to the octave or a
subinterval, is smaller than every inverse power of \(1+\log Y\)
up to constants by [ENERGY §3](../harmonic/ENERGY.md), which even
keeps the grade. From z a nonperiodic y occurs at most once.
For y periodic the sum of the weights of visits is at most
\((1-v)^{-1}\) where \(v<1\) is the survival product around its cycle.
The entire restarted row has weighted seminorm at most one by
\(\sum_{i\ge0} U_i(z)(1-b_{T^iz})=1-U(z)\).
Summing octaves proves the estimates.

Finite source lists now give pointwise convergence and the row equation.
In the weighted seminorm convergence follows from the same telescoping,
so (4) gives, with sums in increasing order,
\[
  \sum_y(1-b_y)h(y)=\sum_y\frac{1-b_y}y+\sum_x D(x)(1-U(x)).
\]
The first sum plus \(\sum D(x)\) equals \(\nu\). Indeed
\(1/y+D(y)=\sum_{Tx=y}b_x/x\), while
\(\sum_{Tx\le X}1/x-\sum_{x\le X}1/x\to
(\log2+\log(2/3))/2\) by separating even and odd inputs.
Also \(\sum D(x)U(x)=\sum_C L_C\) by
[ENERGY §4](../harmonic/ENERGY.md), proving the first part of (3).

## 2. Thresholds on nonperiodic vertices

For any fixed \(t>0\) the nonperiodic vertices with \(h(y)>t\)
are covered by the forward trajectories of a finite set of starts.
Indeed outside the trajectories from \(x\le X\) the supremum
estimate and \(1/y\le1/X\) suffice. Along every escaping trajectory
in C we have \(h(T^j x)\to L_C\). In (4) after taking \(n\to\infty\),
each fixed source in C visits all sufficiently late outputs once,
with weight tending to its U. Other components never visit them.
Apply the same uniform tail estimate and ENERGY §4.

Use \(g(y)=(h(y)-t)_+\), or \(g(y)=\mathbf1_{h(y)>t}\), excluding
the countably many \(t=L_C\) for the indicator. Put
\[
             J_g(y)=g(y)-\sum_{Tx=y}g(x).
\]
Among nonperiodic vertices, the support of g consists of finitely
many initial pieces and subsets of finitely many disjoint escaping
rays. This follows by merging the finite list of trajectories at
their first common states and stopping at the first periodic state.
Far enough along each remaining ray, \(J_g(y)\) is just the current
value of g minus the preceding one. Thus summation on nonperiodic
vertices, truncating the rays, gives their limiting values plus
\(\sum_{x\ {\rm nonperiodic},\,Tx\ {\rm periodic}}g(x)\).
This last sum has only finitely many nonzero terms. Every component
with \(L_C>t\) is represented. For the indicator, \(J_g\) vanishes
eventually on each ray.

For the positive part, \(J_g(y)=C_{\phi_t}(y)-\sum_{Tx=y}K_{\phi_t}(x)\).
The negative part is therefore summable by the first part of (3),
since \(K_{\phi_t}(x)\le (1-b_x)h(x)\). The finite limit of the
truncated sums proves absolute convergence as well.

## 3. Including all cycles

On each cycle the sum of \(J_g\) is minus the contribution of
incoming nonperiodic x. For the positive part, the preceding
negative-part bound makes this summation absolutely convergent
over all cycles. For the indicator, the total variation of h around
all cycles is at most \(2\sum_x(1-b_x)h(x)\). Indeed every downward
step costs at most \((1-b_x)h(x)\) by the row equation, and upward
and downward variations agree on each cycle. Integrating the number
of crossings of t on cyclic edges gives this total variation. Thus
for almost every t only finitely many such edges cross the threshold.
Together with §2 this proves (1) and (2) for positive parts.

Every convex function specified above is an integral of the
\(\phi_t\) against the finite positive measure of increments of its
right derivative on \((0,\infty)\). Tonelli and the loss bound
give (2) in general. Finally, as \(t\downarrow0\),
\(K_{\phi_t}(x)\to(1-b_x)h(x)\). Dominated convergence in (2)
gives the remaining claim of (3).

[Finite checks](check_flux.py) test the arithmetic of transported
rows, the threshold balance on finite sets and the cycle variation
bound. They cannot establish the limiting statements.
