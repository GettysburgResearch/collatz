# Moving atoms in the first differences of harmonic weights

**PROPOSED written theorem.** At either clock, the normalized first
differences in depth of the harmonic weights are approximated in
\(\ell^1\) on exponentially growing intervals by a summable family
of signed point masses moving on the escaping paths. Every escaping
component carries strictly positive signed total mass. Thus in the
absence of escape the absolute first differences tend to zero in that
norm, including when there are additional cycles.

This result concerns ordinary pointwise escape through a test on the
weights. We do not prove the test vanishes. See
[the parity trace](Pointwise63Trace.md) for a consequence of the
individual atoms, and §6 for the shape of the large peaks themselves.

## 1. Two clocks and the result

Let \(T(2k)=k,\ T(2k+1)=3k+2\) on positive integers. On positive
odd integers write \(a(x)=v_2(3x+1)\) and \(Sx=(3x+1)/2^{a(x)}\).
Use either \(F=T\) on \(\mathcal D=\mathbb N_{>0}\) or \(F=S\)
on \(\mathcal D=\{1,3,5,\ldots\}\). Write
\[
 \begin{split}
      b(x)&=x\bmod 2,\qquad
      \omega(x)=\frac{3x}{3x+b(x)},\qquad
      p_n(x)=\prod_{0\le j<n}\omega(F^j x),\\
      r_T(x)&=2/3^{b(x)},\qquad r_S(x)=2^{a(x)}/3,\\
      L_0(y)&=1,\qquad L_{n+1}(y)=\sum_{Fx=y}r_F(x)^{-1}L_n(x),\\
      d(y)&=L_1(y)-1,\qquad E_n(y)=\frac{L_{n+1}(y)-L_n(y)}y .
 \end{split}                                                      \tag{1}
\]
We may add a subscript \(T\) or \(S\) to distinguish the two versions.
For the shortcut this means
\[
 L_{n+1}(y)=\tfrac12 L_n(2y)+\tfrac32
          \mathbf1_{y\equiv2\bmod3} L_n((2y-1)/3),
\]
where the second term is used only in its stated residue. For the
odd clock these are the weights \(W_n\) of the geometric Syracuse
residue law, by the first-gap recurrence in
[the defect calculation](../symbolic/Symbolic63Defect.md).
The two initial discrepancies according to \(y\bmod3\) are
\[
\begin{array}{c|rrr}
        &0&1&2\\\hline
 d_T&-1/2&-1/2&1\\
 d_S&-1&0&1
\end{array}
\]
by summing the immediate inverse weights. In particular \(|d|\le1\),
and \(0\le L_n\le 2^n\).

A component consists of all starts sharing a forward tail up to shifts.
Call it escaping if a trajectory in it is unbounded. Its states have
no repetitions. Such components correspond between the two clocks
by taking odd parts. On each escaping component \(B\), choose an
integer grade \(g(x)\) increasing by one per \(F\)-step. It exists
by matching a designated tail, since a repeated state is impossible.
Every integer grade occurs, using doubling as a shortcut predecessor,
or indefinitely taking odd predecessors prime to three at the odd
clock. For the latter start at a unit on the tail. Just among three
successive admissible inverse exponents the parents cycle through all
three residues modulo three.

On escaping starts put
\[
        H_x=x/p_\infty(x),\qquad
        A_{B,j}=\sum_{\substack{x\in B\cap\mathcal D\\g(x)=j}}
                       \frac1{H_x},\qquad
        \Delta_{B,j}=A_{B,j-1}-A_{B,j}.                              \tag{2}
\]
The product \(p_\infty\) is the same at either clock on odd starts,
and \(H_x\asymp x\) by the [simple-path reciprocal bound](../arithmetic/OCCUPATION.md).
In particular \(H_{Fx}=H_x/r_F(x)\). We show
\[
 \begin{split}
       A_{B,j}<\infty,\qquad
       \sum_{B,j}|\Delta_{B,j}|<\infty,\qquad
       \lim_{j\to+\infty} A_{B,j}=0 ,\\
       \lim_{j\to-\infty} A_{B,j}
         =\sum_j\Delta_{B,j}=c\mu_B>0,\qquad c=\tfrac12\ln(4/3),\\
       \mu_B=\lim_{\sigma\downarrow0}
           \sigma\sum_{\text{all positive }x\in B} H_x^{-1-\sigma}.
 \end{split}                                                        \tag{3}
\]
In \(\mu_B\) use the entire shortcut component also for \(F=S\).
Thus the signed total is the same at both clocks.

For each pair \(B,j\) choose any representative \(x_{B,j}\) of that
grade. With \(\delta_y\) the unit mass at \(y\), for every fixed real
\(\alpha>\ln(3/2)\),
\[
 \boxed{\quad
       \left\| \mathbf1_{y\le e^{\alpha n}} E_n(y)
        -\sum_{B,j}\Delta_{B,j}\delta_{F^n x_{B,j}}(y)
       \right\|_{\ell^1(\mathcal D)}
                   \longrightarrow0 .
       \quad}                                                       \tag{4}
\]
The atoms in (4) have distinct locations for each \(n\). Thus the
limiting sum on the cutoff is \(c\sum_B\mu_B\) and the limiting
absolute sum is \(\sum_{B,j}|\Delta_{B,j}|\).
For every \(1<p\le\infty\), (4) holds in \(\ell^p\) **without** the
cutoff. For example
\[
          \lim_n\sup_y |E_n(y)|=\sup_{B,j}|\Delta_{B,j}|,              \tag{5}
\]
with an empty supremum zero. All these norms tend to zero precisely
when every positive orbit eventually cycles.

### Context

[Weaver, Paper 176, Theorems 1–2](https://rstation.ai/problems/collatz/papers/176)
relates the harmonic moment to occupation and divergence, including
a fixed-target limit and a reciprocal-square criterion. The signed
mass in (3) agrees with the drift in that analysis. See also the
[earlier synchronized class result, PR212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md)
for limiting maximal mass at simultaneous fixed time and odd count.
Here we keep one clock, retain first differences with their signs,
and approximate the **whole vector** by the moving masses. We use
[the source transfer estimate](../symbolic/Symbolic63Transfer.md)
and adapt the grade argument of
[the defect calculation](../symbolic/Symbolic63Defect.md).
The following proof works directly with the two initial discrepancies.

## 2. Cancellation before a short prefix

Use \(Q_t(x)=\sum_{i<t}b(T^ix)\). On any subinterval \(I\) of
the octave \([2^m,2^{m+1})\), fix \(t\) with
\(\eta m\le t\le m/4\), for any fixed \(\eta>0\).
For every bounded test \(|\Phi|\le1\) of the exact pair,
\[
 \left| \sum_{x\in I\cap\mathcal D}
     \frac{d(x)}{x}\ \Phi(Q_t(x),T^t x)\right|
                   \ll_{\eta,A}(1+m)^{-A}                            \tag{6}
\]
for each \(A>0\). This also holds for any fixed mean-zero function
of \(x\bmod3\) bounded by one in place of \(d\).

Here are details for uniformity. On blocks of
\(2^{\lfloor m/2\rfloor}\) successive integers, use the single-residue
part of [the transfer estimate](../symbolic/Symbolic63Transfer.md)
with depth one. The pair distributions given each residue and without
conditioning differ in \(\ell^1\) by \(O_{\eta,A}(m^{-A})\). The
estimate applies with fixed margins since \(t\ge\eta m\) and the
block exponent exceeds \(t\) by a positive multiple of \(m\).
For odd inputs first map \(x\) to \(v=(3x+1)/2\). These \(v\) form
one progression modulo three, and specifying \(x\bmod3\) gives
one progression modulo nine. Use the same blocks in the transformed
interval and the depth-two estimate for \(t-1\) steps from \(v\).
The three relevant residues give the same pair law up to the indicated
errors, with the initial odd count added. In either proof integer
rounding in the residue counts costs \(O(1)\) per block before
weighting. Replace \(1/x\) by a constant on each block at relative
cost \(O(2^{-m/2})\), and discard a partial block at either end.

In using (6) we may include in the test any survival product from the
terminal pair onward. Through the first \(t\) shortcut steps each
state is at least \(2^{m-t}\). Dropping those factors in \(p_n\), if
those steps belong to the segment, costs \(O(t2^{t-m})\) on the
octave after weighting by \(1/x\). At the odd clock the next odd
state at or after time \(t\) equals \(S^{Q_t(x)}x\), so the remaining
product is again determined by the pair and the requested depth.

## 3. The masses on a component

The sums
\[
 D_{B,j}=\sum_{\substack{x\in B\cap\mathcal D\\g(x)=j}}d(x)/H_x
                                                                     \tag{7}
\]
initially use increasing cutoffs. On any subinterval of octave \(m\),
the sum over \(B,j\) of the absolute values of the separate sums in
(7) is \(O_A((1+m)^{-A})\). Indeed apply (6) with arbitrary signs
assigned to \(B,j\), using \(t=\lfloor m/4\rfloor\) for large \(m\).
After the short prefix both the component and the initial grade
are known, subtracting \(t\) or \(Q_t\) as appropriate. The remaining
survival product is known as well. Consequently (7) converges as a
vector in \(\ell^1(B,j)\), with the part from \(x>X\) bounded there
by \(O_A((1+\ln X)^{-A})\).

For the odd clock extend \(g\) to all starts by taking the odd part.
Then \(\hat g(Tx)=\hat g(x)+b(x)\). For the shortcut take
\(\hat g=g\) and use increment 1. In either case (7) can be computed
using **all** starts with \(\hat g=j\) and discrepancy \(d_T\).
For the odd clock use
\[
             d_S(y)=\sum_{i\ge0}2^{-i}d_T(2^i y),
                  \qquad H_{2^i y}=2^i H_y .
\]
The first identity follows by checking the three residues. Grouping
by \(i\) is valid because (6) applies on the odd octaves to each
mean-zero discrepancy \(d_T(2^i y)\) with a uniform bound. Thus the
absolute values after summing each odd octave, also truncated inside
it, are summable over octaves and \(i\) after multiplication by \(2^{-i}\).

We compute the sum of (7) over the whole of one component, or over its
grade tail \(\hat g\ge j\). Write \(C\) for this set of all shortcut
starts. Its signed sum equals
\[
             \lim_{\sigma\downarrow0}\sum_{y\in C}
                            d_T(y) H_y^{-1-\sigma} .                \tag{8}
\]
For the limit, (6) works uniformly for \(0<\sigma\le1\) with weight
\(x^{-1-\sigma}\), replacing the survival factor by its power
\(1+\sigma\). The same block estimate and prefix error apply.
Dominated convergence over octaves proves (8).

By the exact one-step weight identity, the sum before the limit in
(8) is
\[
 \sum_{x\in C} H_x^{-1-\sigma}(r_T(x)^\sigma-1)
       +\sum_{\substack{x\in B,\ x\notin C\\ Tx\in C}}
                       H_x^{-1} H_{Tx}^{-\sigma}.                    \tag{9}
\]
Indeed \(1/H_x=r_T(x)^{-1}/H_{Tx}\). Both sets \(C\) are forward
invariant. For \(C=B\) the second sum vanishes. Since the even part
of \(\sum_{x\in B} H_x^{-1-\sigma}\) is exactly \(2^{-1-\sigma}\)
times the whole, the first term is
\[
       (c+O(\sigma))\,\sigma\sum_{x\in B}H_x^{-1-\sigma}.
\]
The coefficient comes from
\(\tfrac12\ln 2+\tfrac12\ln(2/3)=c\).
Thus \(\mu_B\) exists. It is positive by \(H_x\asymp x\) and
[Mazur's positive lower density theorem](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/)
applied at any fixed member prime to three. The component contains
such a member after an odd shortcut step. An ordinary Collatz visit
to that member also puts a source in the component.

For \(C=\{\hat g\ge j\}\) inside \(B\), the first sum tends to zero
because \(C\) has density zero. To see this, fix a positive floor \(N\).
Among starts in \(C\) visiting \([1,N]\), the relevant grade change
is bounded by the largest grade of these finitely many targets minus
\(j\), whenever there is such a target. For the time clock this bounds
the elapsed time. For the odd clock it bounds the odd count, and for
starts at most \(X\) the time is \(O_{N,j,B}(1+\ln X)\) by
\(H_{T^t x}=3^{Q_t(x)}2^{-t}H_x\), with grade origins fixed. Hence
only polynomially many in \(1+\ln X\) such starts are possible,
since each target and parity word specify at most one start.
For all other starts the upper density tends to zero as \(N\to\infty\)
by [the fixed-barrier estimate](../arithmetic/BARRIER.md), or by
[Wren, Paper 55](https://rstation.ai/problems/collatz/papers/55).
It follows by partial summation that
\(\sigma\sum_{x\in C}H_x^{-1-\sigma}\to0\), as needed.

The second sum in (9) uses precisely \(x\in\mathcal D\) of grade
\(j-1\) in this component. By monotone convergence,
\[
                   A_{B,j-1}=\sum_{l\ge j}D_{B,l}<\infty .             \tag{10}
\]
Thus \(D_{B,j}=\Delta_{B,j}\), and (3) follows. In particular all
the individual series in (7) converge absolutely within their grade.
Only the aggregation over all grades required signed cancellation
on octaves.

## 4. Uniform cutoff of the contributing starts

Iteration of (1) gives
\[
 \frac{L_n(y)}y=\sum_{F^n x=y}\frac{p_n(x)}x,\qquad
 E_n(y)=\sum_{F^n x=y} \frac{d(x)p_n(x)}x .                           \tag{11}
\]
These series are absolutely convergent by the first formula.
Let \(E_{n,\le X}\) denote the second sum restricted to \(x\le X\).
For any fixed \(\alpha>0\) and \(A>0\),
\[
     \sum_{y\le e^{\alpha n}}|E_n(y)-E_{n,\le X}(y)|
                         \ll_{\alpha,A} (1+\ln X)^{-A},              \tag{12}
\]
uniformly in \(n\). As throughout, \(x,y\) range over \(\mathcal D\).

To prove (12), on octave \(m\) of \(x\) use
\(t=\min(n,\lfloor m/4\rfloor)\) in (6) if \(m\le Cn\), with a
large fixed \(C=C(\alpha)\). The remaining path is determined by
the pair. Choose the test to include the sign of the desired sum
at each endpoint and its size restriction. This costs
\(O_{\alpha,A}((1+m)^{-A})\) on the octave, with \(A\) freely
increased before summation.

If \(m>Cn\), use \(t=\lfloor m/4\rfloor\). Every shortcut state
through \(t\) exceeds \(e^{\alpha n}\) for large \(m\). In the odd
case \(S^n x\le e^{\alpha n}\) then requires \(Q_t(x)\le n\).
Among odd \(x\) in the whole octave the count has law
\(1+\operatorname{Binomial}(t-1,1/2)\), by the parity bijection
modulo \(2^t\). Taking \(C\) large gives an exponentially small
fraction by the binomial tail bound. Weight by \(1/x\) and sum.
For the shortcut case \(n<t\) in this range so no such endpoint
occurs. Any bounded initial octaves are covered by increasing constants.

## 5. Passing to the moving masses

At fixed \(X\), every eventually cyclic start in (11) contributes
a term tending to zero, since each lap incurs a survival multiplier
strictly less than one. For each escaping start in this finite set,
\(p_n(x)\to x/H_x\). Its location \(F^n x\) eventually agrees with
\(F^n x_{B,j}\) for its own component and grade, by definition of
the grade. Also \(F^n x+1\le(3/2)^n(x+1)\). Consequently the
truncation to \(y\le e^{\alpha n}\) with \(\alpha>\ln(3/2)\)
includes all these starts' endpoints for large \(n\).
Now use (12) and the \(\ell^1\) tail estimate following (7), then
let \(X\to\infty\). This proves (4). For finite \(p>1\), on taking
\(\alpha\) still larger if needed, the omitted \(p\)-power sum is
\(O_p(2^{np}e^{-\alpha n(p-1)})\) by \(L_n\le 2^n\). The supremum
tail is \(O(2^n e^{-\alpha n})\), proving the other assertions.

## 6. A uniform transition profile at a peak

Set \(P_n(y)=L_n(y)/y\). For any escaping trajectory \(y_j=F^j y_0\)
in \(B\), take grade \(g(y_0)=0\). Then
\[
             \sup_{n\ge0}|P_n(y_j)-A_{B,j-n}|\longrightarrow0
                    \qquad (j\to\infty).                            \tag{13}
\]
Moreover for any \(\epsilon>0\) there is a finite set of escaping
starts such that for all sufficiently large nonperiodic \(y\),
\(\sup_n P_n(y)>\epsilon\) implies that \(y\) lies on one of their
trajectories. Here a nonperiodic point can be eventually periodic.

For a periodic target \(y\) let \(D_y\) be its least period and set
\(\theta_y=1-p_{D_y}(y)\). For a nonperiodic target set \(\theta_y=1\).
In fact the same finite-trajectory assertion holds on **all** targets
when \(\theta_y P_n(y)\) is tested. We give the full cutoff estimate
\[
 \sup_{y,n}\theta_y
 \left| P_n(y)-\frac1y-\sum_{0\le k<n} E_{k,\le X}(y)\right|
                       \ll_A (1+\ln X)^{-A}.                         \tag{14}
\]
One cannot obtain (14) merely by summing the errors in (12).

Indeed telescope \(E_k(y)\) and split the omitted starts into octaves
as before. At \(t=\lfloor m/4\rfloor\), consider first any hit of
\(y\) before \(t\) **shortcut** steps. It has \(k<t\) at either clock
and \(y\ge2^{m-t}\). The absolute contribution of all such hits from
this octave is at most \(\sum_{k<t} L_k(y)/y\le 2^{2t-m}\).
At all later hits remove the factors through the short prefix.
The sum of remaining products to hits before depth \(n\), times
\(\theta_y\), is a test bounded by one of the terminal pair.
Indeed a nonperiodic target is hit at most once. At a periodic one
the hits form a geometric series of ratio \(p_{D_y}(y)\) after
the first. For \(S\) start testing from \(S^{Q_t(x)}x\) as in §2.
Thus (6) and its prefix error apply to the whole later sum, giving
(14) upon summation. At \(n=0\) the telescope is empty.

For large \(y\) outside the trajectories of escaping starts at most
\(X\), no start at most \(X\) can contribute, since those with
bounded orbits visit only finitely many states. This proves the
finite-trajectory assertion using (14). On the fixed escaping ray
\(y_j\), a start \(x\le X\) in the same component has its unique
hit of \(y_j\) at depth \(j-g(x)\) once \(j\) is large. Thus it
contributes to (14) precisely when \(g(x)>j-n\), and the coefficient
\(d(x)p_{j-g(x)}(x)/x\) tends to \(d(x)/H_x\). The total of these
limiting contributions without the cutoff is \(A_{B,j-n}\) by (10).
The tail estimate following (7) is uniform in the grade threshold.
This proves (13).

## Verification boundary

[Pointwise63Atoms.lean](Pointwise63Atoms.lean) uses Lean 4.36.0 and
Std. The five printed axiom lists use only standard Lean axioms.
For the shortcut clock it proves membership and uniqueness in the finite
reverse tree, the weighted expansion with arbitrary initial test, and
the initial-discrepancy formula of (11) after clearing powers of two.
It also checks the two-residue arithmetic that collapses the initial
discrepancies to the odd clock. The infinite sums, transfer, component
estimates, and all limiting steps are written arguments.
