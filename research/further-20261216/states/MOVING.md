# Integral points with parameter height negligible beside the coordinates

**Proposed auxiliary lemma for [PC9](CURVES.md).** The arithmetic hypothesis is the bounded-degree part of VojtaBothDegrees in [VojtaConjecture.lean at 91ea0fd9](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean), with both fields $\mathbb Q$ and degree cutoff one. See [the verification report](https://math.mit.edu/~drew/alpoge-anon-claude/index.html). We use standard characteristic-zero [resolution and principalization](https://www.math.purdue.edu/~wlodarcz/singularities/Resolution.pdf) and [Weil functions and heights](https://math.berkeley.edu/~vojta/cime/cime.pdf). This application is written mathematics.

## Statement

Consider a sequence
$$
     (\theta_\nu,[X_\nu:Y_\nu:1])\in
                 \mathbb P^a(\mathbb Q)\times\mathbb P^2(\mathbb Q),
     \qquad X_\nu,Y_\nu\in\mathbb Z,
$$
with $H_\nu=\log\max(2,|X_\nu|,|Y_\nu|)\to\infty$ and $h(\theta_\nu)=o(H_\nu)$. Here $h$ is ordinary logarithmic projective height. Among closed subvarieties over $\mathbb Q$ containing infinitely many terms, choose one $W$ of least dimension and restrict to those terms. Let $S$ be its image under projection to the parameter space. Suppose the generic fiber of $W\to S$ has dimension at most one.

Then the generic fiber is a curve. On its smooth proper model over an algebraic closure of $\mathbb Q(S)$ at least one component has
$$
                         2g-2+b\le0,                             \tag{1}
$$
where $g$ is the genus of the component and $b$ is the number of distinct points on it above the line at infinity. In particular if every component has at least three distinct points above that line, no such sequence exists with this $W$.

## 1. The model and its generic fiber

Use reduced structures. Minimality makes $W$ integral, and the selected sequence eventually avoids each fixed proper closed subset. Its rational points are Zariski dense. In characteristic zero it is also geometrically integral, since otherwise the rational points would belong to the proper intersections of conjugate components. The image $S$ is projective and integral.

In relative dimension zero the coordinate functions $X,Y$ on the affine chart are algebraic over $\mathbb Q(S)$. Each satisfies a nonzero polynomial with coefficients rational functions of the parameters. Off a proper closed subset the leading coefficient does not vanish. The specialized coefficients have heights $O(1+h(\theta_\nu))$ by evaluating fixed homogeneous forms and their ratios. Clearing denominators and using the ordinary root bound gives $H_\nu=O(1+h(\theta_\nu))$, a contradiction.

In relative dimension one take a smooth projective resolution $V\to W$ with the reduced inverse image $D$ of the line at infinity a simple normal crossings divisor. Take no other exceptional divisors in $D$. The lifts $P_\nu$ of the selected points exist eventually on the dense isomorphism locus and still eventually avoid every fixed proper closed subset of $V$. Write $\pi:V\to S$ for the projection. The generic fiber is the smooth proper model of the generic curve. Indeed it is birational to that curve, regular by localization and smooth in characteristic zero. After passage to the geometric generic fiber the components are the normalizations of the geometric curve components. The restriction of $D$ is exactly the reduced set of points above infinity.

## 2. Why relative positivity suffices

Let $K_V$ be canonical, $A$ very ample on $V$, and $B$ the hyperplane divisor on $S$. If every component violates (1), the restriction of $K_V+D$ to each has positive degree. For $K_V$ this is the usual restriction to the generic fiber, using the smooth locus of the base and generic smoothness. The canonical factor from the base restricts to a constant line.

For a large fixed integer $q$, the bundle $q(K_V+D)-A$ has a nonzero section on the generic fiber, by Riemann–Roch on the geometric components and base change for sections over fields. Treat the section as rational on $V$. Its finitely many pole divisors are vertical. A hypersurface on the base containing their proper closed images and not containing $S$ itself, taken with sufficient multiplicity and pulled back, clears the poles. Normality extends the resulting section everywhere. Thus for some fixed $q,c>0$,
$$
                      q(K_V+D)+c\,\pi^*B-A
$$
has a nonzero global section. The lower bound for the height of an effective divisor away from its support and functoriality of heights give
$$
      h_A(P_\nu)\le q h_{K_V+D}(P_\nu)+c h(\theta_\nu)+O(1).      \tag{2}
$$
Also $H_\nu\ll 1+h_A(P_\nu)$ by projection to $\mathbb P^2$, for example by representing it on a dense open by homogeneous forms in the very ample coordinates.

## 3. Checking the Vojta specialization

The variety $V$ is smooth, proper and integral over $\mathbb Q$. A nonzero rational top differential defines a canonical divisor. A reduced simple normal crossings divisor satisfies the local parameter condition in the statement, and $A$ is big by the growth of sections of its powers. Apply the first part of VojtaBothDegrees with degree bound one. For a fixed finite set of places $\Sigma$ containing infinity it gives, off a proper closed subset,
$$
       h_{K_V+D}(P)\le N_D^{(1)}(P;\Sigma)+\epsilon h_A(P)+O(1).
                                                                    \tag{3}
$$
Both degree normalizations are one and the root-discriminant term is zero.

Here one may use the standard max-norm Weil functions. To match the local boundedness condition of the source, express each line bundle as a difference of very ample bundles with generating sections. In local trivializations on an affine chart the error after removing the log of the local equation is a difference of log maxima of regular tuples generating the unit ideal. Express these tuples and the coefficients of their unit-ideal identities as polynomials in generators of the affine coordinate ring. A bound on the generators by Place.bound at $N$ bounds both maxima above and below by Place.bound at a suitable $N'$ and its reciprocal. Use factors from $N$ and the coefficient denominators in $N'$, and enlarge it for the archimedean constants and all required powers. This also bounds the ratio of the two maxima after another enlargement, uniformly under field extensions with the place multiplicities of the statement. These metrics agree with integral models outside a fixed finite set.

Enlarge $\Sigma$ once so the proper models, morphism to $\mathbb P^2$ and containment of the image of $D$ in the line at infinity extend away from $\Sigma$. At a prime outside $\Sigma$, the point $P_\nu$ extends by properness and cannot reduce to $D$, since its image $[X_\nu:Y_\nu:1]$ has integral affine coordinates. Thus the local term, the minimum of the local Weil function and $\log p$, is zero. The truncated count in (3) vanishes on our points.

Take $\epsilon=1/(2q)$. Combining (2) and (3) yields $h_A(P_\nu)\le2c h(\theta_\nu)+O(1)$, contradicting the bounds on $H_\nu$. This proves (1). The argument does not assume that exceptional sets or constants from separate fibers are uniform in the coefficients.
