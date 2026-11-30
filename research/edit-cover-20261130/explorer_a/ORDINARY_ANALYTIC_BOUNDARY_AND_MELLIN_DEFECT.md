# Boundary regularity and a one-sided Mellin identity for the ordinary positive eigenmeasure

Assume one ordinary escaping component has exponentially growing positive-grade height minima. With the notation of the [critical atomic eigenmeasure theorem](CRITICAL_ATOMIC_EIGENMEASURES_ON_POSITIVE_INTEGERS.md), write
\[
 a_s(n)=e^{s g(n)}/H(n)
\]
on this component and zero elsewhere. Extend from odd sources by \(a_s(2n)=a_s(n)/2\). For every sufficiently small \(s>0\), the full sequence has finite positive mass and a positive physical moment \(\sum n^{\eta_s}a_s(n)<\infty\), decreasing \(\eta_s\) below one for the dyadic extension. Put \(\lambda=e^s\) and \(G_s(z)=\sum_{n\ge1}a_s(n)z^n\). The earlier unweighted-grade series at \(s=0\) is treated in [PR224, ordinary Hardy and ternary Riesz](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/ORDINARY_HARDY_AND_TERNARY_RIESZ.md).

## A smooth boundary value with a full natural boundary

For every \(r\ge1\) with \(rs\) in the preceding moment interval, writing \(F(n)=n/H(n)\le1\) on the component gives
\[
 n^{r-1}a_s(n)^r=F(n)^{r-1}a_{rs}(n).
\]
Consequently \(\sum n^{r-1+\eta_{rs}}a_s(n)^r<\infty\). In particular when \(2s\) is in the interval the boundary value of \(G_s\) belongs to the circle Sobolev space of order \((1+\eta_{2s})/2>1/2\). Its Dirichlet integral on the disk is finite.

Nevertheless **every point on the circle is a singular point for analytic continuation of \(G_s\)**. Adjacent positive integers counted-fuse on a set of ordinary density one. Indeed fusion by fixed shortcut clock \(t\) is a union of whole binary source classes modulo \(2^t\): equal-count slopes cancel their unread high part. The two-adic failure probability tends to zero by the scalar pair estimate. Taking the ordinary density first at fixed \(t\) proves the assertion. At a counted merger both starts belong to the same component and have the same height and grade, or both lie outside the chosen component. Thus \(a_s(n+1)=a_s(n)\) on a set of density one. [Weaver 124/v1, Lemma 2](https://rstation.ai/problems/collatz/papers/124/v1) · [Ordinary octave transfer](../explorer_c/PHYSICAL_OVERLAP_OF_FIXED_TARGET_PRECURSORS.md).

The series \((1-z)G_s(z)\) has a zero-density set of nonzero coefficients. Its radius is exactly one: the dyadic copies \(a_s(2^j n_0)=2^{-j}a_s(n_0)\) at any supported \(n_0\) give radius one for \(G_s\), while \(G_s(1)<\infty\) makes a hypothetical singularity at \(1\) removable if its product by \(1-z\) extends to a larger disk. The infinitely many nonzero coefficient indices \(n_k\) of the product therefore satisfy \(n_k/k\to\infty\). Fabry's gap theorem gives the whole unit circle as its natural boundary, hence also for \(G_s\). Bell and Lagarias already use gap theorems for the *unweighted generating function of the precursor set of one target*. Here the sparse coefficients are the first differences of a weighted entire component. [Bell and Lagarias, *3x+1 inverse orbit generating functions almost always have natural boundaries*, §2](https://arxiv.org/abs/1408.6884).

The physical identities are the two coefficient filters
\[
 G_s(z)+G_s(-z)=G_s(z^2),\qquad
 \sum_{j=0}^{2}\omega^jG_s(\omega^j z^2)
  =\lambda z[2G_s(z^3)-G_s(z^6)],\quad \omega=e^{2\pi i/3}.
\]
The second filters positive roots \(2\bmod3\), using \(a_s(3n+2)=2\lambda a_s(2n+1)/3\). Neither a finite-dimensional simultaneous Mahler system nor analytic continuation across an arc follows from the filters. Unweighted Berg–Meinardus Hardy-space fixed-point and hypercyclicity results use different coefficient weights. [Neklyudov](https://arxiv.org/abs/2106.11859v9) · [Béhani](https://arxiv.org/abs/2303.03203).

## The signed physical correction has a Mellin transform beyond the initial moment range

Let
\[
 D_j(w)=\sum_{\substack{u\ {\rm odd}\\u\equiv j\ (3)}}a_s(u)u^w,\qquad
 E(w)=\sum_{u\ {\rm odd}}a_s(u)\big((3u+1)^w-(3u)^w\big),\quad t=2^{w-1}.
\]
For \(\Re w<\eta_s<1\) one has exactly
\[
 \frac3\lambda\frac{t^2D_1(w)+tD_2(w)}{1-t^2}
 -3^w\sum_{j=0}^2D_j(w)=E(w).                                      \tag{1}
\]
Indeed positive integers \(3u+1\) for odd \(u\) are exactly the positive even numbers \(1\bmod3\), and \(a_s(3u+1)=\lambda a_s(u)/3\). In the dyadic decomposition \(2^k v\), with \(v\) odd, those target integers have even \(k\ge2\) for \(v=1\bmod3\), odd \(k\ge1\) for \(v=2\bmod3\), and no representation for \(v=0\bmod3\). Summing their masses times \((2^kv)^w\) proves (1).

For every compact subset of \(\Re w<1+\eta_s\), the individual real-offset differences are \(O((1+u)^{\Re w-1})\), by the fundamental theorem of calculus with a locally uniform constant. Hence \(E\) is holomorphic on that larger half-plane. For real positive \(w<1+\eta_s\) it is strictly positive, and \(E(1)=\sum_{u\ {\rm odd}}a_s(u)>0\). Equation (1) continues one particular **combination** of transforms. Continuing any individual residue transform beyond its convergence abscissa remains unsupported.

A related physical Laplace correction needs no continuation. Put \(v(n)=2^{v_2(n)}\) and \(M_o=\sum_{u\ {\rm odd}}a_s(u)\). Then
\[
 \sum_{n\ge1}a_s(n)\left(e^{-3tn}-e^{-t(3n+v(n))}\right)
       \sim \frac{M_o}{\log 2}t\log(1/t)\qquad(t\downarrow0).         \tag{2}
\]
At \(n=2^j u\) the inner dyadic sum for each odd \(u\), divided by \(a_s(u)\), is
\(\sum_{j\ge0}2^{-j}e^{-3t2^ju}(1-e^{-t2^j})\). For \(j\le\lfloor\log_2(1/t)\rfloor\) every term is at most \(t\), and the larger-index tail is \(O(t)\). For fixed \(u\), uniformly through \(j\le(1-\epsilon)\log_2(1/t)\) the terms equal \((1+o(1))t\). Sending \(\epsilon\downarrow0\) gives the limit for each \(u\); the uniform upper bound permits summation. The sign in both (1) and (2) comes from actual positive \(3u+1\) edges.

## The ordinary essential spectrum already contains expansion at the available regularity scale

On odd positive sources define
\[
 (Lc)(y)=(3/2^{e(y)})c(Uy),\qquad
 \|c\|_\delta^2=\sum_{y\ {\rm odd}}y^{1+\delta}|c(y)|^2,\quad 0\le\delta<1.
\]
This is the singleton-coordinate operator for the atomic eigenproblem. Its essential spectral radius on this space is at least \((3/2)^{(1-\delta)/2}\). For boundedness, group by parents \(z\). The odd children \(y=(2^e z-1)/3\le (2^e/3)z\) give a squared norm ratio per parent bounded by \(\sum_{e\ge1}(3/2^e)^{1-\delta}<\infty\). Fix \(m\) and let \(z\to\infty\) through positive odd integers negative one modulo \(3^m\). Such \(z\) has the actual length-\(m\) all-exponent-one inverse child \(y=(2/3)^m(z+1)-1>0\). On the unit coordinate vector at \(z\), the norm of \(L^m\) is bounded below by \((3/2)^m(y/z)^{(1+\delta)/2}\). Those vectors are orthonormal, hence weakly null, and every compact perturbation of \(L^m\) acts on them with an error tending to zero. The essential norm is therefore at least \((3/2)^{m(1-\delta)/2}\). Taking \(m\)-th roots proves the claim.

A generic contraction or a quasi-compact trace estimate with essential radius at most one in this Sobolev coefficient norm would therefore fail on actual positive monomials. The individual monomials and their inverse paths change with \(m\). They do not establish the existence of a positive point-spectrum eigenvector. The ordinary support, the sign in (1), and simultaneous moment regularity are retained in the equations, but an argument excluding their nonzero positive solution is open.
