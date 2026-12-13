# Escape of the correction sums at every increasing length

**Proposed written theorem.** The order of limits matters here. We
take a limiting process of long ordinary integer paths first, as in
[Corrections §1](CORRECTIONS.md). We then let the observation length
grow in that process. The conclusion holds at **every** such length,
including sparse subsequences. It sharpens the Cesàro conclusion in
Corrections (4). The analytic input is [Rajchman](RAJCHMAN.md) and
hence [Endpoint](ENDPOINT.md) with its stated counting input.

## 1. A moving center

Take the integer labels, angles and finite integer alphabet of
Corrections (1). Use a two-sided limiting law $\mu$ and write
$$
 b_i=\lfloor u_i+\log_2 3\rfloor,\qquad y_i=2^{u_i},\qquad
 R_h=\sum_{0\le i<h}\frac{C_i}{3y_i}.
$$
The angles obey $u_i=\{u_0+i\log_2 3\}$. Let $\mathcal Z$ be any
zero entropy factor containing the angles. Assume the label process
$(u_i,C_i)_{i\in\mathbb Z}$ has entropy less than $\log 3$ on every
positive invariant restriction. It suffices to have a common
two-symbol forcing alphabet. Additional marks need not have small
entropy.

For any fixed $B\ge0$ and any fixed finite real measurable function
g on this system we have
$$
 \boxed{\quad
 \lim_{h\to\infty}
 \sup_{a\ \mathcal Z\text{-measurable}}
       \mu\{ |R_h-g-a|\le B\}=0 .
 \quad}                                                          \tag{1}
$$
Here a can be any finite real function and can be chosen afresh for
each h. In fact the statement with g follows from that without g
by truncation and enlargement of B. In particular one can subtract
the whole sum of a zero entropy process before testing any interval.
To do so use the joint factor of this process and the angles.

In the ordinary odd fourfold band $s\le x_i<4s$,
$2^{a_i}x_{i+1}=3x_i+1$, the normalization is $X=2s$,
$Y_i=2^{g_i}x_i\in[X,2X)$, $C_i=2^{g_i}\in\{1,2\}$. Thus the
summand in $R_h$ is the limit of $2s/(3x_i)$ or, equivalently,
of $2s\log(1+1/(3x_i))$. This case requires no entropy hypothesis
beyond the two-symbol observation itself. The finite paths used to
obtain the limit have length at least $s^\eta$ for some fixed $\eta>0$.

## 2. A uniform circle test

Retain also the limiting residues of $Y_i$ in the profinite integers.
One can pass to a further subsequence for this purpose and lift the
factor $\mathcal Z$ by pullback. Write $Y$ for the coordinate at
zero and $Y^{(h)}$ for the coordinate at h. Put
$$
 L_h=\sum_{0\le i<h} b_i,\qquad
 \Gamma_h=3^h2^{-L_h}=y_h/y_0.
$$
The quantity $y_h R_h$ is real. For any fixed integer M, $M\ge1$,
we have the identity on the circle
$$
      (Y^{(h)}\bmod M)/M
       = \frac{\Gamma_h}{M}Y+\frac{y_h R_h}{M}\pmod1 .            \tag{2}
$$
The first term on the right is a character argument, evaluated by
taking the residue of Y at the reduced denominator. Indeed, at a
fixed h the iterated integer recurrence before passage to the limit
has affine correction
$$
             \sum_{i<h} 3^{h-i-1}2^{L_i-L_h} C_i.
$$
This is exactly $y_h R_h$ on the limiting angle calendar. Formula
(2) follows using only the finite residues and that calendar.
There is no multiplication of a profinite integer by a real
irrational number here.

For this fixed M, the first term on the right of (2) tends to
uniform measure on the circle conditionally on $\mathcal Z$, in
the following strong sense. For each $h$ allow an arbitrary
$\mathcal Z$-measurable union $A_h$ of at most J arcs, for any
fixed J. Then
$$
   \mu\{ (\Gamma_h/M)Y\in A_h\}
          =\int |A_h|\,d\mu+o(1),                                \tag{3}
$$
uniformly over all such choices, with circle length normalized
to one. To see this, $L_h$ has at most two possible values,
determined by the angle. For either value, every nonzero fixed
integer multiple of $\Gamma_h/M$ has reduced denominator tending
to infinity because $L_h\to\infty$ and $3^h$ is odd.
Rajchman (2) gives convergence in $L^1$ of all the conditional
Fourier coefficients to zero. Continuous majorants and minorants
of a fixed interval, approximated by trigonometric polynomials,
give the corresponding $L^1$ convergence for that interval. Apply
this to a fixed fine grid. The maximum errors for **any** unions
of its cells are bounded by the sum of the finitely many errors.
The two grid approximations to $A_h$ differ in length by at most
$4J$ times the mesh. Let the mesh decrease after $h\to\infty$.

## 3. The missing terminal residues

For $M=3^k$, the last k forces and windings determine
$Y^{(h)}\bmod M$. This follows by forward iteration since the
coefficient of the earlier state vanishes modulo M and powers of
two are units there. The windings are already known in $\mathcal Z$.
If there are only two possible forces per date, there are at most
$2^k$ candidate residues given this factor. On $|R_h-a|\le B$,
equation (2) puts $(\Gamma_h/M)Y$ in the union of arcs of radius
$2B/M$ centered at these residues divided by M and translated
by $-y_h a/M$. Consequently
$$
 \limsup_{h\to\infty}\sup_a\mu\{|R_h-a|\le B\}
                      \le 4B(2/3)^k .
$$
Letting k tend to infinity proves (1) in this case.

More generally it suffices that the terminal forces of length k
are covered up to probability $o(1)$ by $o(3^k)$ words. The entropy
assumption in §1 gives this by the Shannon–McMillan–Breiman theorem
for the finite force partition. In detail, the almost sure limiting
information per symbol is invariant. On an invariant event of
positive probability its conditional average is the entropy rate
of that partition after restriction. Hence it is strictly less than
$\log 3$ almost surely. There are numbers $t_k\to\infty$ tending
to infinity slowly enough that words of probability at least
$e^{t_k}/3^k$ have total probability tending to one. These
$\le 3^k e^{-t_k}$ words work at the terminal position by
stationarity, uniformly in h. Use their candidate residues in
(3), adding the exceptional probability to the length bound.

## 4. Several horizons

There is also a joint version of the circle test. Fix r and M.
For $0<h_1<\cdots<h_r$ with $h_1$ and every consecutive
difference tending to infinity, the vector
$$
              \big((\Gamma_{h_j}/M)Y\big)_{j=1}^r
$$
tends to uniform measure on the r-torus, in the same sense as (3)
for any bounded number of boxes. Indeed consider a nonzero integer
vector of Fourier indices, and let j be its last nonzero index.
After clearing the power $2^{L_{h_j}}$, the contribution at j has
bounded 2-adic valuation whereas all earlier contributions are
divisible by powers of two tending to infinity. This gives the
denominator condition uniformly in the at most $2^r$ winding lists.
In the two-symbol case, for any fixed $k,r$ the joint event
$|R_{h_j}-a_j|\le B$ for all j therefore has upper limit at most
$$
                  \big(4B(2/3)^k\big)^r
$$
for arbitrary $\mathcal Z$-measurable centers. This argument is
about conditional Fourier tests. It does not assert statistical
independence of the actual correction sums.

**Scope.** The proof uses $h\to\infty$ in a fixed limiting system.
It supplies no bound uniform at, for example, a whole primitive
period chosen on each finite cycle before taking limits. Such
a bound would require a further argument.
