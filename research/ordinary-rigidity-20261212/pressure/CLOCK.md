# The exact critical clock law for a fair ternary collision

**Proposed written theorem.** Use [SPLIT](SPLIT.md), in particular
its full Haar normalization, outer-first convention, fair gaps P and
tilt \(Q(e)=3\cdot4^{-e}\). For a word w of length n write
\[
 K_n(w)=\#\{v: |v|=n,\ S_n(v)=S_n(w),\ Z_n(v)=Z_n(w)\}.
\]
In the terminology of
[PR 215, collision clocks, (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase11/COLLISION_CLOCK_LIMITS.md)
this is the integer-translate population at the boundary bias
\(3/4\). We obtain a matching asymptotic including a constant term,
\[
 \boxed{\displaystyle
 \mathbb E_Q K_n=\mathcal D\sqrt{\frac{n}{2\pi}}+C_0+O(n^{-1/2}).}    \tag{1}
\]
Here \(\mathcal D>0\) is the integrated ordered distinct-branch
forcing of [Weaver 146, (22)](https://rstation.ai/problems/collatz/papers/146/v1).
The same argument refines the
[linear collision slope](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase9/EXACT_COLLISION_ENERGY_SLOPE.md)
to
\[
 3^n\Pr_P(Z_n=Z'_n)=\mathcal D n+C_1+O_A(n^{-A})                 \tag{2}
\]
for all fixed \(A>0\), where the two P words are independent.
Both constants are given by absolutely convergent series below.
The convention for K includes w itself.

## 1. Signed renewal with all polynomial moments

Let \(g_{n,s}\) be the depth-n joint density for the residue and
the exact total s, with mass \(\Pr_P(S_n=s)\). In all convolutions
an array is zero outside its support. Write \(p(e)=2^{-e}\) for
\(e\ge1\), \(\pi_j=p^{*j}\), \(\pi_0=\delta_0\). Then
\[
 \sum_s\|g_{n+1,s}-(p*g_n)_s\|_{L^1(m)}\ll_A n^{-A}.             \tag{3}
\]
Indeed [Weaver 5, (1)](https://rstation.ai/problems/collatz/papers/5)
gives joint mixing retaining the exact sum, crediting Allikvere
and Leen. Apply it at length \(n+1\), retaining n trits and
randomizing the final trit. The first n trits do not see the last
gap, so the randomized law is exactly the independent clock
convolution in (3).

Let \(b_{n,e,s}\) further restrict \(g_{n,s}\) to first gap e.
Then \(b_{n,e,s}=L_e g_{n-1,s-e}\), where
\[
 L_e u(z)=3p(e)\mathbf1_{2^e z\equiv1\bmod 3}
                     u((2^e z-1)/3).
\]
This operator multiplies the \(L^1\) norm by \(p(e)\). Hence
(3) also holds summed over e for the arrays b, convolving in s
only. Introduce positive arrays for \(n\ge1\)
\[
 \begin{split}
 \Gamma_n(s,t)
  &=\int\sum_{e\ne e'} b_{n,e,s}(z)b_{n,e',t}(z)\,dm(z)\\
  &=3^n\Pr_P(Z_n=Z'_n,S_n=s,S'_n=t,e_1\ne e'_1),
                  \qquad \Gamma_0=0 .
 \end{split}
\]
The key conclusion is
\[
 E_j=\Gamma_j-(p\otimes p)*\Gamma_{j-1},\qquad
 \sum_{j\ge1,s,t}(1+j+s+t)^A |E_j(s,t)|<\infty                 \tag{4}
\]
for every \(A>0\).

To see this, compare the two distinct-letter products made
from b at level j and the convolved array of level \(j-1\).
On the region \(\max(f_j,f_{j-1})\le j^B\), telescope the factors.
The integrated absolute discrepancy summed over both clocks is
bounded by \(2j^B\) times the branch version of (3). On the
complement, bound by the sum of the two full distinct-letter
products *before* telescoping. Convolution in the clocks does
not alter the sum of the latter product. Their integrals over
this region are \(O(j^{-B\epsilon/(1+\epsilon)})\) by SPLIT (1)
and Markov's inequality, since both f have mass one. Choosing
B first, then the exponent in (3), gives arbitrary polynomial
decay of \(\|E_j\|_{\ell^1}\). For the weights, restrict first
to \(s+t\le Cj\). Outside this range, drop the collision test,
pay at most \(2\cdot3^j\), and use the exponential moment of
\(2j\) independent fair gaps, taking C sufficiently large.
This proves (4) also with the finitely many initial j.

We therefore have the exact representation
\[
       \Gamma_n=\sum_{j=1}^n E_j*(\pi_{n-j}\otimes\pi_{n-j}).       \tag{5}
\]
Its mass tends to \(\sum_{j,s,t} E_j(s,t)\) faster than any
negative power of n. This sum equals \(\mathcal D\). Indeed each
first-letter density and the total density are conditional
expectations of their limiting densities on the ternary
partitions. They converge almost everywhere. At such a point
the branch vectors converge in \(\ell^1\), by nonnegativity and
convergence of the sums. The products excluding equal letters
therefore converge pointwise, and SPLIT (1) gives uniform
integrability. The limiting integral is exactly the ordered
interaction in Weaver 146. Alternatively one can use the prior
linear slope together with the existence of the increment limit.

Peel one common outer letter of the two colliding words. It
costs \(3p(e)^2=Q(e)\) and preserves the clock difference, as
removing the common affine map removes precisely one trit.
Consequently the full depth-n collision mass is
\(1+\sum_{j=1}^n\|\Gamma_j\|_1\), proving (2) with
\(C_1=1+\sum_{j\ge1}(\|\Gamma_j\|_1-\mathcal D)\).

## 2. Difference walk and the diagonal

Write \(G_n(d)=\sum_s\Gamma_n(s,s+d)\). Let \(P_m(d)\) be the
probability that two independent m-gap totals differ by d,
second minus first. Its characteristic function is
\((5-4\cos u)^{-m}\). With
\(g_n(d)=(8\pi n)^{-1/2}\exp(-d^2/(8n))\) one has
\[
       \sup_d |P_m(d)-g_m(d)|\ll m^{-3/2},\qquad m\ge1.
\]
Indeed the log characteristic function per step equals
\(-2u^2+O(u^4)\) at zero. Integrating the Fourier error there
costs \(O(\int m u^4 e^{-cmu^2}\,du)\), and away from zero on
\([-\pi,\pi]\) the contribution is exponentially small, as is
the remaining Gaussian tail.

Each \(E_j\) is symmetric in the two clocks. In (5) average the
two shifts \(g_{n-j}(d\pm(t-s))\). For \(j\le n/2\), the cost
of removing the shifts and replacing the time by n is uniformly
\(O(((t-s)^2+j)n^{-3/2})\), by the spatial second derivative
and time derivative. Larger j are negligible by (4), even with
the point mass at time zero. Thus in fact
\[
        \sup_{d\in\mathbb Z}|G_n(d)-\mathcal D g_n(d)|
                      \ll n^{-3/2}.                                \tag{6}
\]
For every integer d the full weighted collision mass at clock
difference d is \(\mathbf1_{d=0}+\sum_{j=1}^n G_j(d)\), by the
same peeling. At zero it equals \(\mathbb E_Q K_n\), since for
a pair at identical total s we have \(3^n2^{-2s}=Q(w)\).
Summing (6) proves (1), with
\[
 C_0=1+\sum_{j\ge1}
 \left(G_j(0)-\frac{2\mathcal D}{\sqrt{8\pi}}(\sqrt j-\sqrt{j-1})\right).
\]
The series converges absolutely by (6) and Taylor's formula.
For \(d_n/\sqrt n\to a\), dividing the full mass at \(d_n\) by
\(\sqrt n\) gives the limit
\(\mathcal D\int_0^1 (8\pi x)^{-1/2}e^{-a^2/(8x)}\,dx\).
The part with \(j\le\eta n\) is \(O(\sqrt\eta)\) after scaling.

In particular among equal-total colliding pairs under the
normalized fair pair law, if k is the length remaining after the
whole initial common word, then \(k/n\) has limiting distribution
function \(\sqrt x\) on \([0,1]\). In the unrestricted case the
corresponding limit is uniform. The first assertion follows by
summing (6) at d zero through \(\lfloor nx\rfloor\), including the
mass one of identical words. The second follows from (2).
Neither selects a smaller ordinary start on a prescribed orbit.


## 3. Formal check of the product estimate

[SplitTransfer.lean](SplitTransfer.lean) proves a version of the
estimate for (4) on any finite set of indices, with any allowed
subset of ordered pairs and any nonnegative cell weights. Take
the indices to be (gap, clock), the allowed pairs to have different
gaps, and write \(U,V\) for the two mass functions and \(X,Y\)
for the corresponding sums of allowed products at each cell.
For \(B,T>0\) and the exponent of SPLIT (1), the total absolute
error **before** forgetting the indices and integrating in z is
bounded in integrated norm by
\[
 B \|\text{input discrepancy}\|_1+
 (2T/B)\int(U+V)\,dm+
 T^{-\epsilon}\int(X^{1+\epsilon}+Y^{1+\epsilon})\,dm.
\]
Use \(T=\sqrt B\) and \(B=j^K\) for sufficiently large K.
Exhaust the countable indices by finite subsets, using monotone
convergence on the left and the same full right hand bound.
Thus the transfer also holds while the residue and both first
letters are retained. The passage to the limit, SPLIT and the
mixing and Fourier arguments are written proofs.

[Fixed rows](ROWS.md) disintegrates the result by the common
clock. At typical totals under Q the conditional mean grows
only like \(n^{1/4}\).

