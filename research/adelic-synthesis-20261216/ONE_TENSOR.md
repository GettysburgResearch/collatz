# What the simultaneous comparison charges to a single orbit tensor

**PROPOSED.** We use the tensor functional axioms and the simultaneous law in [OpenAI, Simultaneous adelic comparison and arithmetic tensor geometry, §§1.1–1.2][A]. Existence of that law is an external input. All inequalities below for an individual functional follow from the stated axioms. We obtain a sharp obstruction to one approach to Collatz.

Fix a positive odd launch and any finite number of odd steps
$$
 2^{a_i}x_{i+1}=3x_i+1,\quad T_i=\sum_{j<i}a_j,\qquad
 (A_i,B_i)=(3^i,2^{T_i}x_i).
$$
Use dates $0,\ldots,n$ and the ordinary anchor $O=(1,0)$, so $m=n+2$. For each label i put
$$
 v_i=(A_i^{m-1}, A_i^{m-2}B_i,\ldots,B_i^{m-1})^t,\quad
 V=[v_i]_{i},\qquad
 \mathcal T=\sum_i e_i\otimes e_i\otimes v_i.                       \tag{1}
$$
The three registers are at P, Q, R with $PQ=QR=1$, $PR=2-2\delta$, $0\le\delta<1$. Thus the width is $w=2-\delta$. The two date labels are at distinct sites. This is a shared label with a nonunimodular local operation on its third leg.

One column recovers $B_i/A_i$. Its real log relative to $x_0$ is the cumulative error in the logarithmic rotation, namely $\sum_{h<i}\log(1+1/(3x_h))$. Its 2-adic order is $T_i$ and its 3-adic order is $-i$ for $i>0$. At the other primes the anchor records the state itself, including its full valuation, and the date-date brackets record the affine intercepts. All of these data are in one integer tensor.

## A per-prime estimate

This part works for **any** nonsingular integer matrix V in (1). Write $d_{p,i}$ for its Smith orders, $u_{p,i}=d_{p,i}\log p$, $\mu_p=m^{-1}\sum_i u_{p,i}$, $b_p=\max_i u_{p,i}-\min_i u_{p,i}$. The local loss is $\ell_p=H(\mathcal T)-P_\lambda(\mathcal T)$ for any functional in the support at p, at scale $\lambda>0$. Then
$$
\boxed{
 \max\left(0,-\log\left(m^{-1}\sum_i e^{-\lambda u_{p,i}}\right)
                -\delta\log m\right)
 \le \ell_p\le
 \lambda\left(\mu_p+b_p\sqrt{\delta\log m/2}\right).
}                                                               \tag{2}
$$
In particular with the three sites in order on a line, for **every** scale,
$$
              \sum_p \ell_p/\lambda \le \log|\det V|/m,
 \qquad
      \lim_{\lambda\downarrow0}\sum_p\ell_p/\lambda
                          =\log|\det V|/m .                        \tag{3}
$$
The same limit holds for noncollinear triangles with $\delta=o(\lambda)$ as $\lambda\downarrow0$ at fixed V. Both bounds are uniform in the choice of local functional, so they also apply to expectations. Only primes of the determinant contribute.

**Lower bound on loss.** Over the geometric field V is invertible, hence $H=w\log m$ by the shared-label rule. At p transmit an independent m-wire on PQ and the matrix V on QR. At Q send $e_i\otimes e_j\mapsto{\bf1}_{i=j}e_i$, taking the column-index leg of V at Q. This integral restriction produces (1). The wire and Smith rules give cost $\log m+\log\sum_i e^{-\lambda u_{p,i}}$. Also (1) is an integral image of the shared label itself. This proves the left side.

**Upper bound on loss by keeping typical Smith directions.** Use integral unimodular maps on the last leg to write $\mathcal T=(1,1,D)U$ up to integral equivalence. Here D is the Smith diagonal and U is the shared label with a unimodular last-leg transformation. Thus $P_\lambda(U)=w\log m$. A constant list of Smith orders causes exactly the scalar loss $\lambda\mu_p$, so assume $b_p>0$.

Take the l-th tensor power, grouping legs at each point. Retain just the last-leg coordinates $(i_1,\ldots,i_l)$ with
$$
                 \sum_{s=1}^l u_{p,i_s}\le l(\mu_p+t),
 \qquad t>b_p\sqrt{\delta\log m/2}.
$$
There are at most $m^l\exp(-2lt^2/b_p^2)$ discarded coordinates by Hoeffding's inequality for uniform independent **coordinate indices**. No orbit randomness is assumed. If there are d discarded coordinates, the projection of $U^{\otimes l}$ onto them has local value at most $l\log m+\log d$ (zero tensor if $d=0$). Indeed use an $m^l$-wire on PQ and a d-wire on QR, with the corresponding integral submatrix of the transformed label applied at Q. This value is at most
$l(2\log m-2t^2/b_p^2)$, strictly below $lw\log m$ by a fixed linear margin.

The retained projection must therefore have value at least $lw\log m-O(1)$. To see this, sum both projections back into the full space using the integral fold of a direct sum at the three points. This costs at most $w\log 2$ over the larger value. On the retained coordinates invert the diagonal product after multiplying by $p^{\lfloor l(\mu_p+t)/\log p\rfloor}$. The map is p-integral. Applied to $\mathcal T^{\otimes l}$ and discarding all other coordinates it recovers the retained projection times this scalar. Hence
$$
 lP_\lambda(\mathcal T)\ge lw\log m-O(1)-\lambda l(\mu_p+t).
$$
Divide by l, pass to infinity, then take t down to the threshold. This proves (2). At $\delta=0$ the derivative at zero of the lower expression before the positive part is $\mu_p$. The integer product formula finishes (3).

## Exact orbit bill and obstruction

By [the bracket computation](adelic/WINDOWS.md), with
$C_{ij}=\sum_{i\le k<j}3^{j-1-k}2^{T_k-T_i}$,
$$
 m\sum_p\mu_p=
 \sum_{i=0}^n(T_i\log2+\log x_i)
 +\sum_{0\le i<j\le n}(i\log3+T_i\log2+\log C_{ij}).              \tag{4}
$$
In particular all auxiliary-prime losses in the small-scale limit of (3) total
$$
 \frac1m\left(\sum_i\log(x_i)_{(6')}+\sum_{i<j}\log C_{ij}\right),
$$
where the subscript removes all twos and threes. There is no accounting twice for primes shared by two different arcs: the formula is additive in their orders. The estimate of [Four flags](powers/FOUR_FLAGS.md) also gives a lower bound on the contribution of simple prime factors of reduced arcs.

For every fixed ordinary launch with distinct iterates the first term in the second sum of (4) alone forces a budget growing quadratically after division by m. But even with P,Q,R distinct the entire bill in (3) is paid in advance:
$$
 h_\infty(\mathcal T)=\log\|V\|_F
              \ \ge\ \tfrac12\log m+\frac{\log|\det V|}{m}
$$
by the arithmetic-geometric mean on squared singular values. This holds after **any** unimodular integral basis change on the third register as well. For genuinely triangular placements, (2) shows that the loss divided by $\lambda$ can exceed the determinant term by at most $\sqrt{\delta\log m/2}\sum_p b_p$. Hence every placement with this correction below $\frac12\log m$ still has unavoidable slack. One can choose positive $\delta$ satisfying that condition at every length.

This disproves the attempted inference that the launch height alone pays for all simultaneous readings of (1). Already $x_0=1$ gives increasing slopes $B_i/A_i$ and the same cubic term before normalization. The argument does **not** bound general planar arrays by their flattened determinants or rule out an estimate exploiting a genuinely different ordinary realization constraint. The target remains to force an inexpensive integral realization *from non-descent* while preserving local costs. A p-dependent change of basis with no common archimedean realization cannot do this.

[A]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L117-L295
