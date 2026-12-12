# The distribution just below 1 on a ternary residue class

**Proposed written theorem.** Put \(D=\ln(4/3)\) and \(c=D/2\).
Let h be the logarithmic density of starts that reach 1.
Take independent positive integer gaps of probabilities
\(\Pr(g_i=b)=2^{-b}\). Use **exactly j terms** in the real and
ternary sums
\[
       Z_j=\sum_{i=1}^j 3^{i-1}2^{-g_1-\cdots-g_i},
       \qquad v=1-Z_j,\qquad B_j=\{Z_j\equiv1\bmod 3^j\}.
\]
The denominators are units modulo three. On \(B_j\), v is always
strictly positive. Write \(z=-\ln v/D\) there. We claim that
uniformly for real \(t\ge3000\) as \(j-t\to+\infty\),
\[
 \begin{split}
 A_j(t)&=3^j\,\mathbb E\left[
                v^{-1}\mathbf1_{B_j,\ t\le z<t+1}\right]
                                      \longrightarrow c h,\\
 P_j(t)&=3^j e^{Dt}\Pr(B_j,\ v\le e^{-Dt})=F(t)+o(1).               \tag{1}
 \end{split}
\]
Here F is positive, continuous, **nonconstant**, of period one,
and has mean \(h/2\). It satisfies \(F'=D F\) off a closed null
set. A fixed large t and \(t=\lfloor j/2\rfloor\) are both allowed.
The constant 3000 just avoids an initial region and is far from
optimized.

For a finite version take \(t=\lfloor j/2\rfloor\) and list the
positive j-tuples of sum \(s\le8j\). Define the integer
\[
             b=2^s-\sum_{i=1}^j 3^{i-1}2^{s-g_1-\cdots-g_i}.
\]
Sum \(3^j/b\) over the tuples with
\[
           3^j\mid b,\qquad (3/4)^{t+1}< b/2^s\le(3/4)^t.           \tag{2}
\]
**This sum has limit \(c h\).** Showing that its upper limit is
at least \(c\) would prove Collatz, by positivity of every component
in [One bit, §2](ONEBIT.md). We do not have this lower bound.

In [the joint cell test](DIAGONAL.md), one instead takes the
**stationary** real law, retaining the tail beyond j gaps.
That limit weighs individual odd starts by a real density.
Here the oscillation and the constant in (1) use only finite
sums, the residue transfer input and the first-visit geometry.
No density theorem for the stationary real series is required.

## 1. Exact decomposition into first visits

Write \(U(x)=\operatorname{oddpart}(3x+1)\) on the positive odd
integers. For an odd x reaching 1 let k be the first odd depth
with \(U^k x=1\). Include x equal to 1 with k zero. Write s for
the total number of shortcut steps to that first visit, and set
\[
          H_x=2^s/3^k,\qquad u_x=x/H_x,\qquad r_x=-\ln u_x/D.
\]
Use \(k(x)\) when the argument needs to be explicit. The product
of \(1+1/(3y)\) over the odd departures equals \(H_x/x\).
As the states before arrival are all distinct, the
[reciprocal bound](OCCUPATION.md) gives
\[
                0\le r_x\le 2204/(3D)<3000=:B,\qquad
                   x\le H_x\le e^{DB}x .                          \tag{3}
\]
Define on \([0,B]\)
\[
                   \mu_k=\sum_{x:\ k(x)=k}\frac{\delta_{r_x}}{x}.
\]
All sums indexed by x in the first three sections are over odds
reaching 1 unless a different domain is specified.

By [the inverse gap identity](DIAGONAL.md), a j-tuple satisfying
\(B_j\) is the reversal of the unique forward gaps from an odd
positive x with \(U^j x=1\), and conversely. Its residual is
\(3^j x/2^{\sum g_i}\), so its probability times \(3^j/v\)
equals \(1/x\). The \(j-k\) additional gaps of size two at the
outer end give \(v=(3/4)^{j-k}u_x\). Thus
\[
      3^j\mathbb E[v^{-1}\mathbf1_{B_j}\delta_z]
                =\sum_{k=0}^j (r\mapsto j-k+r)_*\mu_k.             \tag{4}
\]
In particular each \(\mu_k\) has finite mass by taking \(j=k\)
and using (3). [Lean](Annulus.lean) checks the residual and lap
formulas using [the positive inverse](Diagonal.lean).

## 2. A continuous distribution on first visits at a prescribed depth

We show that \(\mu_k\) converges to an atomless measure \(\mu\)
of mass \(c h\), supported on a compact set of Lebesgue measure zero.
It is convenient to work in coordinate u for now.

Use on all odds the weights of [Sibling, §1](SIBLING.md)
\[
   l(x)=\lfloor(\log_2 x)/200\rfloor,\quad
   W_i(y)=3^i\Pr(Z_i\equiv y\bmod3^i),\quad
   w(x)=W_{l(x)}(x)/x,\quad J(y)=w(y)-\sum_{Ux=y}w(x).
\]
We use the following facts from that section, with the same
coarse-to-fine smoothing input.
\[
      w(x)\le x^{-1+\delta},\quad \delta=(\log_2 3)/200,\qquad
      \sum_{y\ {\rm odd}} |J(y)|<\infty .                         \tag{5}
\]
Remove the loop at 1 in the tree of first visits, so the defect
there is now \(J'(1)=J(1)+w(1)\) and elsewhere \(J'=J\).
On each remaining edge \(x\to Ux\) we have
\[
              u_{Ux}=u_x+1/(3H_x).
\]
For v real the following identity is exact for \(k\ge1\):
\[
 \begin{split}
 \sum_{k(x)=k}w(x)\mathbf1_{u_x\le v}
   ={}&w(1)\mathbf1_{1\le v}
      -\sum_{k(y)<k}J'(y)\mathbf1_{u_y\le v}\\
      &+\sum_{1\le k(x)\le k} w(x)\mathbf1_{u_x\le v<u_{Ux}} .      \tag{6}
 \end{split}
\]
Indeed subtract consecutive depths and sum. Each fixed depth has
finite total w by (5) and induction from the root. This is the
first-visit version of the [crossing identity](../symbolic/Symbolic63Defect.md).

For each fixed numerical H, the intervals in the last term of (6)
are disjoint. At a crossing one must have \(x\le vH<x+1/3\).
Furthermore the number of different heights with \(X\le x<2X\)
is \(O(X^\rho)\) with \(\rho=(8\log_2 3)/13<0.976\).
For this, use the elementary distinct-pair bound in
[Crossings, (3)](../symbolic/Symbolic63Crossings.md) with one
representative per height. The length \(13\lfloor\log_2 X/13\rfloor\)
fits before or at first arrival since no step decreases by more than
a factor two. Split the octave into at most a bounded number of
intervals of the corresponding binary length. Equal landing and
odd count at this time determine equal H. This proves the bound.

It follows that the crossing sum over \(x\ge X\) is uniformly
\(O(X^{\rho+\delta-1})\) by (5). Since the minimum x at depth at
least k tends to infinity, (6) converges uniformly in v as
\(k\to\infty\). The largest jump on the left tends to zero.
Indeed at one depth equal \(x3^k2^{-s}\) determine equal odd x
by removing powers of two. [Lean](Annulus.lean) checks both this
uniqueness and disjointness at a fixed height. The uniform limit
therefore has no jumps.

## 3. Removing the weight and finding the mass

For a bounded Lipschitz function \(\varphi\) on \([0,1]\),
\[
 \sum_{k(x)=k} (w(x)-1/x)\varphi(u_x)\longrightarrow 0.              \tag{7}
\]
Here are details of the smoothing needed for (7).
On \([2^m,2^{m+1})\) take \(t=\lfloor m/16\rfloor\). Up to t
there is no visit to 1 for m large. The terminal pair consisting
of the odd count and landing determines the mark \(k(x)=k\),
by continuing from the landing. Also u changes by \(O(2^{t-m})\)
through the prefix, by summing the log corrections using the
lower bound \(2^{m-i}\) for state i. Use the same definition of
u on even starts by ignoring the initial halvings. Thus the
test can use the terminal u to this accuracy.

On each block of \(2^{\lfloor m/2\rfloor}\) consecutive inputs,
replace \(1/x\) by its value at the left endpoint and condition
on the first bit being odd. After the first shortcut step the
image is an arithmetic progression of stride three. Prescribing
\(x\bmod 3^l\), \(l=\lfloor m/200\rfloor\), selects one of
stride \(3^{l+1}\). Apply the
[specified-residue estimate](../symbolic/Symbolic63Transfer.md)
to these two progressions in the same image interval, at time
\(t-1\). Indeed \((l+1)/(t-1)\to0.08<1/\log_2 3-1/2\),
and there is more than enough unused binary length for the
second margin. One may split the image interval greedily into
binary lengths down to \(2^{\lfloor m/3\rfloor}\), discarding
the smaller remainder. The error after division by the relevant
progression size is \(O_A(m^{-A})\) for any fixed A, uniformly
in the specified residue. The rounding and discarded remainder
cost exponentially less. Average with weights \(3^{-l}W_l(r)\)
whose sum over residues is one. Replacing the slowly varying
factor \(1/x\) and the terminal u costs exponentially little,
since \(W_l\) has mean one on a period. This proves an
\(O_{\varphi,A}(m^{-A})\) bound per octave. Sum it, using
the growth of the least input at large k, to get (7).

It remains to identify the mass. On **all** positive integers y
write \(b_k(y)\) for eventual arrival at 1 using at most k odd
departures, with no limit on the number of even steps. For
\(e(y)=\sum_{Tx=y}1/x-1/y\) as in [One bit, §1](ONEBIT.md),
\[
                 \sum_{y\ge1}e(y)b_k(y)=\sum_{k(x)=k+1}1/x.        \tag{8}
\]
Here each set with \(b_k=1\) has finite harmonic mass by the
finite number of depths and the geometric sum over initial
halvings. Now \(b_k(Tx)-b_k(x)\) vanishes on even x and at 1,
and otherwise equals the first-visit indicator on the right.
This proves (8).
For large m the mark on octave m is readable from the exact
landing and odd count at time \(\lfloor m/4\rfloor\). The
[short-prefix estimate](../pointwise/Pointwise63Atoms.md)
therefore gives the summable tail bound of [One bit, (4)](ONEBIT.md)
uniformly in k. Pass to the limit in (8) and use (5) of that
note on the whole basin of 1. This gives \(ch\) as claimed.

Finally (6) and (7) prove weak convergence in coordinate u,
and (3) allows the continuous change to r. The limiting measure
is atomless. Its support is contained in the image of the closed
first-visit correction set under \(a\mapsto-\ln(1-a)/D\).
On the relevant compact interval this is Lipschitz. Hence the
support is null by [the first-visit cover](TUBES.md).
Only this last assertion uses the cover and its pair estimate.

## 4. The two limits

Write \(t=m+\theta\), m integral and \(0\le\theta<1\).
Set \(i=j-k-m\) in (4). A unit interval in z captures the masses
of the intervals \([\theta-i,\theta+1-i)\) under the corresponding
\(\mu_{j-m-i}\). Only \(-B\le i\le1\) matter and these k are
available for \(m\ge B,\ j-m\) large. The intervals partition
the possible r values. Since the limiting distribution is continuous,
the interval errors tend uniformly to zero. This proves the first
limit of (1).

For the second limit one gets
\[
     F(\theta)=\sum_{i\in\mathbb Z}
          \int_{i+r\ge\theta} e^{-D(i+r-\theta)}\,d\mu(r).           \tag{9}
\]
Indeed \(i<-B\) contributes nothing. The positive tail is bounded
by a geometric sum uniformly in all indices by boundedness of
the masses of \(\mu_k\). On the finite remaining range use
convergence of the distribution functions, or integration by parts.
This proves uniformity. Formula (9) is continuous by atomlessness
and periodic by reindexing. For every fixed r, integrating the
sum of kernels over one period gives \(1/D\), so its mean is
\(ch/D=h/2\). It is strictly positive since \(h>0\).
Off the projection of the support of \(\mu\) modulo one, no
cutoff changes locally and \(F'=DF>0\). The projected support
is compact null. In particular a phase-free constant in the
second limit would be incorrect.

For (2), the omitted probability of \(s>8j\) is at most
\(3^j(3/2)^{-8j}\) by the exponential moment of one gap.
On the stated annulus \(3^j/v\le4^j\) for \(j\ge2\), so the
weighted error tends to zero geometrically.

**Boundary.** The finite residual identities are formal. The
passages to the limit, cancellation against residue classes,
support and positivity inputs are written arguments. The
oscillation describes the shape of the limit even when its
total mass is unknown.
