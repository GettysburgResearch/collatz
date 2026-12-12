# Arithmetic tensor geometry on the high-output grid

**PROPOSED application G8, conditional on recent preprint
statements.** We use exactly the indicated statements below,
without claiming an independent verification of either preprint.
Both files are pinned at openai/math commit
0a7d702ba75db81ba09de7600adeefcd637588c1.

* [Arithmetic tensor geometry, #0](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex)
  gives a sharp asymptotic lower bound for representing the
  predicate that several affine histories coincide on the high
  grid. This allows an arbitrary divisible error simultaneously
  with a small relative Frobenius error.
* [Adelic comparison for tensors and Hodge filtrations, #1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex)
  has an exact obstruction on this encoding. Its product
  inequality follows from Jensen and the scalar product formula
  for **every** assignment of histories to labels, even after
  weighting histories separately at every register.

The first result supplies a new formulation of the ordinary
boundedness question. We have no construction meeting the
strict cost bound for arbitrary ordinary starting points.

## 1. A finite predicate and the cost dichotomy

Take \(0<\alpha<\rho=\tfrac34\log3-\log2\), with natural
logs here. Write \(Y=e^{\alpha n}\),
\(\nu=\log2-\tfrac12\log3\). Given a positive integer v, map
each n-bit word w to \(F_w(v)\) as in [MOVING_TAIL](MOVING_TAIL.md).
Accept labels in \([Y,8Y)\) with exact denominator \(2^n\).
Write \(r_n(v)\) for the number of distinct accepted labels.
For a fixed finite set S of at least two distinct points in the
plane, one history register at each point, define
\[
 T_{v,n}\big((w_s)_{s\in S}\big)
   =1_{\{\text{all histories give the same accepted label}\}} .
\]
In particular the registers range over raw words, and the
Frobenius norm counts all coincidences with multiplicity.

Use binary logarithms for costs. Let \(\Delta(I)\) be half the
perimeter of the convex hull of I, with a segment contributing
its length. A shared index of dimension d on
\(\varnothing\ne I\subseteq S\) is the tensor
\(\sum_{i=1}^d\bigotimes_{s\in I} e_i\), with trivial factors
elsewhere. Its cost is \(\Delta(I)\log_2 d\).
We allow \(Z\) that is a sum of \(2^{o(n)}\) restrictions of
products of shared indices. Restriction means a complex linear
map at each point acting jointly on its registers. For each
summand add the costs of its indices and let W be the maximum
over summands. Assume
\[
 T_{v,n}=Z+G+E,\quad Z\in 2^{-b}\mathbb Z\text{ entrywise},\quad
 G\in 2^q\mathbb Z\text{ entrywise},\qquad
 b/q\to0,\quad \|E\|_F=o(\|T_{v,n}\|_F)
\]
with integers \(b\ge0,\ q\ge1\). Require exactness for a zero
target. Then uniformly along any sequence of nonzero targets,
\[
             W\ \ge\ \Delta(S)\log_2 r_n(v)-o(n).                  \tag{1}
\]
A single shared index attains the leading term exactly even
with no error.

Consequently fix x positive and require this representation
for each v in the finite list
\[
          x,Tx,\ldots,T^{\lceil e^{(\nu+\alpha)n}\rceil}x ,
\]
where T without subscripts is the ordinary shortcut. Require
uniform error and summand bounds within the list. The least
achievable asymptotic maximum W over the list, divided by
\(n\Delta(S)\), tends to
\[
 \begin{cases}
        1-\alpha/\log 2,&\text{if the orbit of x is bounded},\\
        1,&\text{if it escapes}.
 \end{cases}                                                       \tag{2}
\]
More precisely every family has liminf at least the displayed
number and one exact family achieves the limit. To see this,
for bounded x the fixed finite set of v satisfies
\(r_n(v)\asymp_v 2^n/(Y\sqrt n)\) by differencing (1) of
MOVING_TAIL at Y and \(8Y\). For escape there are no repeats,
so the list reaches the first crossing of
\(e^{(\nu+\alpha)n}\). At that v the wrong-first-bit grade
batch of [MAXIMAL_GAIN §7](MAXIMAL_GAIN.md) gives
\(r_n(v)\gg 2^n/\sqrt n\), while always \(r_n(v)\le2^n\).
The estimate for the crossing source uses just its height.

### Proof of (1)

For each accepted label y let \(I_y\) be its history fibre.
Then
\[
  T_{v,n}=\sum_y\ \bigotimes_{s\in S}\Big(\sum_{w\in I_y}e_w\Big),
  \qquad 1\le m_y=|I_y|\le n+1 .
\]
The upper bound on fibre size follows from injectivity at
each fixed grade, by the first different bit of the intercept
numerator. This expression gives the exact representation by
one shared index.

For the lower bound put \(d=|S|,\ r=r_n(v)\).
Group labels by \(M\le m_y<2M\) for dyadic M, and denote the
group size by \(r_M\). Keep the groups with
\(r_M\ge r/(n+1)^{d+2}\). The discarded groups carry
\(o(r)\) of the squared target norm \(\sum_y m_y^d\ge r\).
The blocks restricting every register to histories from the
same group have disjoint entries. Hence some retained group
has squared error \(o(r_M M^d)\) on its entire block.
Independently at each point and for each y in that group,
choose one uniform representative in \(I_y\). Restrict each
register to the selected coordinates and index them by y.
Each block entry survives with probability at most \(M^{-d}\),
so some selection has squared error \(o(r_M)\).
The target is now an exact shared index of size \(r_M\).
All entrywise denominator and divisibility conditions persist.

Apply the theorem **Planar spectral functionals and the two-error
bound** of #0 (source label thm:geometric-cost).
Indeed its error parameters are \(o(1)\), and the logarithm
of the number of entries of the restricted target is
\(d\log_2 r_M=O(n)\). Therefore the supremum \(\mathcal P\)
of the planar spectral values on the restricted Z is at least
\(\Delta(S)\log_2 r_M-o(n)\). Conversely a sum is obtained
by restriction from the direct sum of its summands. The
direct sum, product and restriction rules in that theorem
bound \(\mathcal P\) by W plus \(\Delta(S)\) times the
logarithm of the number of summands. Since
\(\log_2 r_M\ge\log_2 r-O_d(\log n)\), this proves (1).
For two points a rank estimate suffices. With more points
the theorem handles summands whose high ranks occur at
different cuts.

## 2. Exact limitation of the adelic inequality

Now use natural logs as in #1. Work over \(K=\mathbb Q(i)\),
or any totally imaginary number field. Give each register s
its own arbitrary finite nonempty sets \(I_{s,y}\), disjoint
as y varies for that register, and nonzero vectors \(a_{s,y}\)
over K supported inside those sets. Put
\[
            A=\sum_{y=1}^r\bigotimes_{s\in S}a_{s,y}.
\]
This includes history weights such as \(C_w\), sources with
different sets of allowed words, and any multiplicity of
collision tests on the same output. Write \(H,P_v,\lambda,n_v\)
as in the **Adelic comparison theorem for tensors** of #1
(source label thm:Aprices), where v now denotes a place.
Put \(D=\Delta(S)\), \(\tau_v=D+\lambda/2\) at infinity and
\(\tau_v=D\) otherwise. Define
\(u_{v,y}=\prod_s\|a_{s,y}\|_v\), using the Euclidean norm
at infinity and the maximum norm at finite places.

Every functional in the stated support must have
\[
          H(A)=D\log r,\qquad
          P_v(A)=\tau_v\log\sum_{y=1}^r u_{v,y}^{\lambda/\tau_v}.
                                                                    \tag{3}
\]
Indeed over K the factors can be restricted to a shared index
and recovered from it. At infinity a unitary in each block
takes each vector to a scalar times a coordinate vector.
At a finite place one can pivot at a largest coordinate and
clear the others by integral shears. Both the map and its
inverse have norm at most one. Blockwise application therefore
preserves the local value, which is then fixed by the scalar
and direct sum rules.

It follows identically for every assignment of histories that
\[
 \sum_v n_v(P_v(A)-H(A))
 \ \ge\ \frac{\lambda}2\log r
          +\frac{\lambda}{r}\sum_y\sum_v n_v\log u_{v,y}
 \ \ge\ \frac{\lambda}2\log r.
\]
The first inequality is Jensen applied to (3). The second
follows by comparing each vector norm with any one nonzero
coordinate and applying the scalar product formula. The
other comparison \(P_v(A)\le H(A)+\lambda\log F_v(A)\)
is also automatic. At finite places take a maximum in (3).
At infinity use the power mean bound with
\(\lambda/\tau_v<2\) and \(F_v(A)^2=\sum_y u_{v,y}^2\).

Thus both inequalities already hold for arbitrary partitions
of the histories, including partitions with just one label
or with every history separate. To distinguish them via this
route one would need additional structure, for instance a
factorization involving shared intermediate states that
cannot be reduced blockwise to (3).
