# Inverse entropy for a measure on the punctured circle

**Proposed written theorem.** Let \(T_a x=ax\) on the circle
\(\mathbb T=\mathbb R/\mathbb Z\), write \(m\) for probability Lebesgue
measure and put \(X=\mathbb T\setminus\{0\}\).
Suppose \(\mu\) is a Radon measure on X satisfying
\[
     \mu(E)=\mu(T_a^{-1}E)\qquad(a=2,3,\ E\subset X\text{ Borel}).
                                                                    \tag{1}
\]
No finite total mass or ergodicity is assumed. The formulation even
leaves open initially the possibility of mass at preimages of 0.

* For \(n\ge2\) one has
  \[
        \mu\{\|x\|\ge 2^{-n}\}
                 \ll \sqrt n\,\mu([1/4,3/4]).                     \tag{2}
  \]
  All iterated preimages of 0 have zero mass.
* Write the Lebesgue decomposition as \(\mu=\lambda m+\nu\). The
  density of the absolutely continuous part is indeed a finite
  constant, and **both maps are invertible modulo null sets on the
  singular part** \(\nu\).
* In bits, the integral of the conditional entropy of the inverse
  branch of \(T_a\), given the image, is exactly \(\lambda\log_2 a\).

For finite measures the entropy conclusion follows from
[Rudolph's theorem](https://www.cambridge.org/core/journals/ergodic-theory-and-dynamical-systems/article/2-and-3-invariant-measures-and-entropy/64243AD8323B37089540F911F8CC77EB). Our use of an infinite measure comes from normalizing digit
windows by the number of changes instead of the total number of
digits in [PATTERNS](PATTERNS.md). We use the uniform power estimate
in [RUNS (4)](RUNS.md) and
[Host's equidistribution theorem, as stated by Hochman, pp. 1–2](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2).
The only case of Host used is that an ergodic probability for
doubling of positive entropy gives full measure to the points
equidistributed for Lebesgue measure under tripling.

## 1. A bound near the missing point

Write \(H=[1/4,3/4]\) and \(A_j=\{x:|x-1/2|\le 2^{-j}\}\)
for integer \(j\ge2\), using representatives in \([0,1)\).
We prove
\[
                    \mu(A_j)\ll j^{-1/2}\mu(H).                  \tag{3}
\]
Take \(l=\lfloor j/6\rfloor\), and assume j is sufficiently large.
For every \(y\in T_2^{-l} A_j\) we have
\[
             y=2^{-l}(k+1/2+s),\quad k\in\mathbb Z,\quad
                  0\le k<2^l,\quad |s|\le2^{-j}.
\]
At dates \(0\le t<l\) and shifts \(0\le i<l\),
\[
       T_2^i T_3^t y
          = \frac{3^t(2k+1)+2\cdot3^t s}{2^{l+1-i}}
                              \pmod{1}.
\]
For \(b=l-i\ge2\), membership in H is exactly a change between
bits \(b-1,b\) of \(3^t(2k+1)\). Indeed the numerator before
perturbation is odd, both thresholds multiplied by \(2^{b+1}\)
are even integers, and the perturbation has magnitude less than
one. Dropping at most two columns in RUNS (4) leaves
\(\gg l^{3/2}\) visits to H for every such y.

Integrate this lower bound over \(T_2^{-l} A_j\), of mass \(\mu(A_j)\).
For fixed t an image \(z=T_2^i T_3^t y\) in H must satisfy
\[
                   T_2^{l-i} z\in A_{\lfloor j/2\rfloor}.
\]
This follows from \(3^t|s|\le2^{-j/2}\). Those restrictions on z are
pairwise disjoint for different i. After a point is within
\(2^{-\lfloor j/2\rfloor}\) of \(1/2\), its next l doubles are all
within \(2^{l-\lfloor j/2\rfloor}\) of zero.
By (1) the integrated count for this t is at most \(\mu(H)\).
Thus \(l^{3/2}\mu(A_j)\ll l\mu(H)\). Bounded j are covered by
\(A_j\subset H\). This proves (3).

Let \(M_a(n)=\mu\{\|x\|\ge a^{-n}\}\), where \(\|x\|\) denotes
distance to 0. For \(a=2,3\) and \(n\ge2\),
\[
 M_a(n+1)-M_a(n)
     =\mu\left(\bigcup_{b=1}^{a-1}
                  \{|x-b/a|<a^{-(n+1)}\}\right).                 \tag{4}
\]
In fact the set at level \(n+1\) is the disjoint union of the
inverse image of the level n set and those neighborhoods.
For \(a=2\), summing (3) proves (2), and then
\(M_3(n)\ll\sqrt n\,\mu(H)\) by comparing radii. The increments
in (4) decrease, so are \(O(n^{-1/2})\) for both bases, with
constants hereafter allowed to depend on \(\mu\).
This removes all atoms at the nonzero preimages of 0.
Iteration of (1) removes all higher preimages. Extending \(\mu\)
by zero at 0 now gives a \(\sigma\)-finite measure on the whole
circle preserved by both maps.

The same argument with [DENSE (1)](DENSE.md) in place of RUNS (4)
gives \(M_a(n)\ll_{\epsilon,\mu}n^\epsilon\) for every \(\epsilon>0\).
We only need the elementary bound (2).

## 2. Computing the entropy in both bases

For \(a=2,3\) let \(K_a(x)\) be the conditional probability vector
on the a points \((x+b)/a\), \(0\le b<a\), given image x, with
representatives in \([0,1)\). Concretely the b-th weight is the
Radon–Nikodym derivative with respect to \(\mu\) of the pushforward
under \(T_a\) of the restriction of \(\mu\) to
\([b/a,(b+1)/a)\). The weights sum to 1 almost everywhere.
For a probability vector p write
\(H(p)=-\sum p_i\log_2p_i\) with \(0\log_2 0=0\), and put
\[
            f_a(x)=H(K_a(x)),\qquad h_a=\int f_a\,d\mu .
\]
We show that
\[
              h_2,h_3<\infty,\qquad h_2=h_3/\log_2 3.             \tag{5}
\]

Let \(I_{a,n,j}=[j/a^n,(j+1)/a^n)\) be the base-a partition.
Omit its first and last cells to leave the family \(\mathcal P_{a,n}\).
For \(\phi(s)=-s\log_2 s\), \(\phi(0)=0\), set
\[
  U_a(n)=\sum_{I\in\mathcal P_{a,n}} \phi(\mu(I)),\qquad
  V_a(n)=\sum_{I\in\mathcal P_{a,n}}
                   \mu(I) H\big(\mu(I)^{-1}\!\int_I K_a\,d\mu\big).
\]
Null cells contribute zero. In the average of vectors the entries
are indexed by b. We claim
\[
       V_a(n)\longrightarrow h_a,\qquad
       U_a(n+1)-U_a(n)=V_a(n)+o(1).                               \tag{6}
\]
The second assertion uses the chain rule within the a inverse
branches of each I. The refined cells left over are those mapping
into one of the two omitted cells, while away from the two new
omitted cells. They lie next to the nonzero \(b/a\). There are
\(2(a-1)\) such cells and each has mass tending to zero by (4).

For the first assertion, on each fixed union of interior cells at
level \(n_0\), martingale convergence on a finite measure space
and boundedness of H give the desired limit. We justify uniform
tail control. Split each side near zero into the successive shells
\[
                a^{-(r+1)}\le \|x\|<a^{-r}
                    \qquad (r\ge n_0).
\]
The endpoints carry no mass. At level \(n>n_0\) the retained
cells in these shells are whole cells and cover exactly the
shells with \(n_0\le r<n\). For one side of a shell let its
mass be \(u_r\). It is bounded by (4). Let \(v_r\) be the
integral there of the inverse probability outside the branch
nearest zero. By (4),
\[
                 \sum_{r\ge R} v_r \ll R^{-1/2}.                 \tag{7}
\]
Indeed all those other inverse images are within
\(a^{-(R+1)}\) of the nonzero \(b/a\).
By concavity, the contribution of that side of the shell to
\(V_a(n)\) or to \(h_a\) is at most
\[
         u_r H_2(v_r/u_r)+v_r\log_2(a-1)
                    \le v_r\log_2(C/v_r)
\]
for fixed sufficiently large C, where \(H_2\) is binary entropy.
On \(R\le r<2R\) the sum of these bounds is
\(O(R^{-1/2}\log(2R))\) by concavity again and (7).
The dyadic sum tends to zero as \(n_0\to\infty\).
This proves (6), including finiteness.

It follows that \(U_a(n)/n\to h_a\).
Compare \(U_2(n)\) and \(U_3(k)\) when
\(2^n\le3^k<3\cdot 2^n\). On the common retained region,
refining by the other partition splits each cell into at most
five, so the increase in the sum of \(\phi\) is at most
\(O(M_2(n)+M_3(k))\) by the chain rule. Cutting off the
two unmatched end regions affects only boundedly many cells of
bounded mass, by (4) and the comparable radii. Its cost is
\(O(1)\) since \(\phi\) is bounded on bounded intervals.
The resulting difference is \(o(n)\), proving (5).

## 3. From the integrable functions to finite restrictions

Write \(P_a g(x)=\int g(y)\,dK_a(x)(y)\), and
\(C_a g=g\circ T_a\). These positive operators preserve the
integral on nonnegative functions.

For distinct \(a,b\in\{2,3\}\), the map \(T_b\) sends each fiber
of \(T_a\) bijectively onto the fiber over the transformed image,
by coprimality. One has
\[
     K_a(x)=\int (T_b)_*K_a(z)\,dK_b(x)(z)                        \tag{8}
\]
almost everywhere. Indeed the right hand side is supported on
the correct fiber by commutation and integrates to \(\mu\)
by invariance under \(T_b\). These two properties give uniqueness
by the branch Radon–Nikodym description.

Thus \(f_a\ge P_b f_a\) by concavity. Both functions are integrable
with the same integral. Equality almost everywhere and strict
concavity give
\[
        K_a(T_b z)=(T_b)_*K_a(z),\qquad f_a(T_b z)=f_a(z)         \tag{9}
\]
almost everywhere. In particular both \(P_a\) and \(C_a\) send
\(T_b\)-invariant functions to \(T_b\)-invariant functions.

We now prove that if \(h_2>0\) there exists a finite
\(T_2\)-invariant restriction with positive entropy.
Sum over **all finite words of operators** L in \(P_3,C_3\),
including the identity, to form
\[
                         G=\sum_L 4^{-|L|} L f_3.
\]
By (5), (9) this function is integrable and \(T_2\)-invariant.
Both \(C_3G\le4G\) and \(P_3G\le4G\) hold. Hence the zero set
Z of G is invariant modulo null sets under both maps. For
tripling the first inequality gives forward invariance, while
the second says almost every inverse branch from Z remains in Z.
The restriction to Z satisfies (1), and its inverse kernels on Z
agree with those of \(\mu\). There \(f_3=0\), so (5) for that
restriction gives \(f_2=0\) almost everywhere on Z.
It follows that some finite-measure \(T_2\)-invariant set
\(\{G>1/j\}\) has positive integral of \(f_2\).

After normalization, this restriction has positive ordinary
entropy for doubling. Indeed the usual binary partition is a
generator. The conditional entropy of its first bit given all
later bits is precisely the integral of \(f_2\) under the
normalized restriction, since the later bits determine the image.
This is also the entropy rate by the finite-partition chain rule
and martingale convergence.

## 4. Singularity and the Lebesgue part

Both parts in the Lebesgue decomposition are invariant separately,
since each map is a finite collection of affine branches with
nonzero slope. The absolutely continuous part is \(g m\) with
\(g<\infty\) almost everywhere by local finiteness. Its invariance
under doubling gives
\[
                   g(x)=\tfrac12(g(x/2)+g((x+1)/2)).
\]
The truncation \(g\wedge M\) is at least the corresponding
average of its two values. Integrating against m gives equality,
so each truncation gives a finite absolutely continuous invariant
measure. It is a constant multiple of m by ergodicity of doubling
on Lebesgue measure. Letting M grow gives \(g=\lambda<\infty\)
almost everywhere.

Apply §3 to the singular part \(\nu\). If it has positive
\(h_2\), take a finite invariant restriction of positive entropy.
By ergodic decomposition for the normalized restriction and
affinity of entropy, a positive mass of its doubling components
have positive entropy. Host's theorem gives a positive mass c
in the **unnormalized** restriction that is equidistributed under
tripling. For each nonnegative continuous test function supported
away from zero, the averages of its iterates under tripling have
integral against the restriction at most its integral against
\(\nu\). Fatou's lemma therefore gives \(\nu\ge c m\) on X,
contradicting singularity. Thus \(h_2=0\) on the singular part,
and (5) gives \(h_3=0\) there too.

Zero inverse entropy makes each kernel a point mass almost
everywhere, giving measurable inverses on full-measure sets.
Finally, the two mutually singular invariant parts have their
own conditional kernels almost everywhere on their respective
carriers, by uniqueness of disintegration. Lebesgue measure
has the uniform inverse kernel in each base, proving the claimed
formula for the entropy integrals.

This conclusion leaves open the nature of singular invariant
measures with invertible actions. It does not prove the
measure-theoretic Furstenberg conjecture.

### Verification boundary

[Puncture.lean](Puncture.lean) checks the perturbed
change test and disjointness calculation in §1 over an arbitrary
ordered field. In its notation `nearHalf x r` uses an open
neighborhood of radius \(2^{-r-2}\). Take \(r=l\) in §1, which
contains the displayed closed neighborhood for all large j.
The power estimate has its separate scope in RUNS. The measure
bounds, entropy calculation and rigidity argument are written proofs.
