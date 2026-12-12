# Inverse entropy when the number of triplings varies

**Proposed written theorem.** This is a relative version of
[PUNCTURE](PUNCTURE.md). It is used to sample a positive fraction
of rows in [INDIVIDUAL](INDIVIDUAL.md). The base transformation
records the date of the next sampled row.

Write \(T_a x=ax\) on \(\mathbb T=\mathbb R/\mathbb Z\), let m be
probability Lebesgue measure and put \(X=\mathbb T\setminus\{0\}\).
Take an invertible probability preserving transformation S of a
standard probability space \((\Omega,P)\). Suppose

* \(L=L(\omega)\) is a positive integer with finite expectation,
* \(\mu_\omega\) is a measurable family of Radon measures on X,
  invariant under doubling there, and
  \[
            \mu_{S\omega}=(T_{3^{L(\omega)}})_*\mu_\omega
                                 \quad\text{on X},                \tag{1}
  \]
* for fixed \(C<\infty,\ s>1\) we have the **uniform** bound
  \[
        \mu_\omega\{\|x\|\ge2^{-n}\}
                     \le C n/(1+\log n)^s\qquad(n\ge2).           \tag{2}
  \]

All statements on the base are up to null sets. The norm denotes
distance to 0. The equality in (1) initially tests sets away
from the omitted point, as in PUNCTURE.

**Conclusion.** For almost every \(\omega\),
\[
     \mu_\omega=\lambda_\omega m+\nu_\omega,\qquad
     \nu_\omega\perp m,\qquad h_2(\mu_\omega)=\lambda_\omega.     \tag{3}
\]
Here \(h_2\) is the integral of the entropy in bits of the binary
inverse branch given the image, as in PUNCTURE. Doubling on the
singular part is invertible modulo null sets. The value of
\(\lambda_\omega\) is finite and invariant under S.

We work with the measure
\(dM(\omega,x)=dP(\omega)d\mu_\omega(x)\) and the commuting maps
\[
     A(\omega,x)=(\omega,2x),\qquad
     B(\omega,x)=(S\omega,3^{L(\omega)}x).
\]
The main point is the entropy identity
\[
                       h_B=\log_2(3)\,
                       \mathbb E[L(\omega)h_2(\mu_\omega)],       \tag{4}
\]
where \(h_B\) is the integrated conditional entropy of a B-preimage
given the image. The number of branches is unbounded and the
measure M can be infinite. We do not assume a second moment of L.

## 1. Shell bounds and omitted cells

Set \(M_\omega(N)=\mu_\omega\{\|x\|\ge1/N\}\) for \(N\ge2\).
The increments of \(M_\omega(2^n)\) decrease by
[PUNCTURE (4)](PUNCTURE.md), which only needs doubling.
By (2) they are uniformly \(O((1+\log n)^{-s})\).
This also rules out atoms at the nonzero dyadic preimages of 0.
In particular the measures extended by zero at 0 are invariant
under doubling on the entire circle. Comparing radii gives
\[
     M_\omega(3^{n+l})-M_\omega(3^n)
                   \ll l (1+\log n)^{-s}
                              \qquad(n,l\ge1).                  \tag{5}
\]
Indeed the two bounding dyadic indices differ by \(O(l)\)
and the smaller index is at least n.

For \(a=3^{L(\omega)}\) define
\[
      E_\omega(n)=M_\omega(3^{n+L})-M_{S\omega}(3^n).
\]
By (1) it is nonnegative. It is exactly the mass in the open
neighborhoods of radius \(3^{-n}/a\) of the nonzero points
\(j/a\), by the disjoint union as in PUNCTURE (4).
Stationarity gives
\[
 \mathbb E E_\omega(n)
       =\mathbb E[M_\omega(3^{n+L})-M_\omega(3^n)]
       \ll \mathbb E L\,(1+\log n)^{-s}.                        \tag{6}
\]
Hence for almost every \(\omega\) no mass is lost at preimages
of 0 under \(T_a\). Iterating (1) then rules out atoms at all
ternary preimages of 0. The extended measure M is \(\sigma\)-finite
and invariant under A and B.

For an integer \(N\ge2\), partition \([0,1)\) into N equal
half-open cells and omit the first and last to get \(\mathcal I_N\).
Put
\[
     U_\omega(N)=\sum_{I\in\mathcal I_N}\phi(\mu_\omega(I)),
        \qquad \phi(t)=-t\log_2 t,\quad \phi(0)=0 .
\]
We use the following consequences of PUNCTURE §2 with only the
doubling action.
\[
 \begin{split}
     0\le h_2(\mu_\omega)&\ll 1,\\
         |U_\omega(3^n)|&\ll n,\qquad
         U_\omega(3^n)/n\longrightarrow
                        (\log_2 3)h_2(\mu_\omega).               \tag{7}
 \end{split}
\]
To check them at the weaker logarithmic bound (2), the mass
\(u_r\) of each side of a shell is uniformly bounded, and the
inverse probability outside the branch nearest 0 has integral
\(v_r\) with \(\sum_{r\ge R}v_r\ll(1+\log R)^{-s}\).
Here the shells are \(2^{-r-1}\le\|x\|<2^{-r}\).
One uses
\[
          v\log_2(C'/v)\le v\log_2(C' r^2)+O(r^{-2})              \tag{8}
\]
from the upper bound on \(u\log_2(1/u)\).
By summation by parts the right sides with \(v=v_r\) sum over
\(r\ge R\) to \(O((1+\log R)^{1-s})\).
This gives the uniform tail bound needed for PUNCTURE (6).
Consequently \(U_\omega(2^n)/n\to h_2(\mu_\omega)\), and all
the dyadic increments of U are uniformly bounded, including
the boundedly many extra cells away from 0. Refining partitions
at comparable scales as in PUNCTURE §2 gives (7). This refinement
only uses the mass bound and the bounded masses of the end cells
at comparable radii, independent of tripling invariance.

## 2. Entropy of one return

For each \(\omega\) use the conditional probabilities
\(K_\omega(y)\) on the a preimages \((y+j)/a\) of y under
\(T_a\), with source law \(\mu_\omega\) and target law
\(\mu_{S\omega}\). They can be obtained by the branch
Radon–Nikodym construction in PUNCTURE applied to B, since
S is invertible. Use \(H(p)=-\sum p_i\log_2 p_i\).
We will show
\[
 \lim_{n\to\infty}\mathbb E[
     U_\omega(3^{n+L})-U_{S\omega}(3^n)]
      =\mathbb E\int H(K_\omega(y))\,d\mu_{S\omega}(y)
      =h_B<\infty .                                               \tag{9}
\]

In each retained cell of \(\mathcal I_{3^n}\), take the entropy
of the averaged kernel times the mass of that cell. Denote the
sum by \(V_\omega(n)\). The chain rule gives the difference in
(9) as \(V_\omega(n)\) plus the sum of \(\phi\) on the extra
refined cells. Those extra cells are just the two adjacent
cells at each nonzero \(j/a\). We need estimates uniform in the
number of these cells.

### The cost of specifying noncentral branches

At \(0<y<1/2\) call branch 0 central and at \(1/2<y<1\)
call branch \(a-1\) central. The midpoint is null. Give a
noncentral branch the label consisting of its number and
the side of y. The noncentral label masses \(p_j\) at this
fixed \(\omega\) are the masses of the two halves of each
interior source cell of denominator a, together with the
halves farther from 0 of the two end cells. Thus their total v
satisfies
\[
          v\ll L/(1+\log L)^s,\qquad
          vH((p_j/v)_j)=\sum_j\phi(p_j)+v\log_2 v\ll L.          \tag{10}
\]
For the second estimate, splitting an interior cell into halves
costs at most its mass, the two other halves have bounded mass
by (5), and \(|U_\omega(a)|\ll L\) by (7).
If v vanishes all such costs are zero.

The extra refined cells in (9) are one subcell of each of these
labels. Their total mass \(v'\) tends pointwise to zero and
\(v'\le v\). For their masses \(p'_j\) the entropy cost
\(v'H((p'_j/v')_j)\) is at most
\(\sum p'_j\log_2(v/p_j)\le vH((p_j/v)_j)\), by the log-sum
inequality. Also \(|v'\log_2 v'|\ll L\) by (10).
The extra sum of \(\phi\) is bounded in absolute value by
\(O(L)\) and goes to zero for each fixed \(\omega\).
Dominated convergence removes its expectation.

### Convergence of the kernel entropies

Away from 0, on the retained region of any fixed ternary
partition, martingale convergence gives the limit of the cell
averages. The total entropy there is \(O_n(L)\) for a region
fixed at level n, since \(H\le L\log_2 3\).

In the remaining shells, with
\(3^{-r-1}\le\|y\|<3^{-r}\), split the entropy into the
central versus noncentral choice and the cost on the noncentral
labels. Each side of each shell is a union of whole cells
whenever it is retained. For the second cost, condition on
any of these cells and pay \(\log_2(v/p_j)\) for label j
on noncentral outcomes. This bounds its conditional entropy
there, and works also for conditioning on y itself.
The integrated cost over all such labels is \(O(L)\) by
(10). Its restriction to shells \(r\ge R\) tends to zero
for each fixed \(\omega\) by continuity from above of
finite measures and absence of atoms at the nonzero \(j/a\).
Dominated convergence applies again.

For the binary choice let \(v_r(\omega)\) be the noncentral
mass on one side of a shell. Its total over \(r\ge R\) is at
most \(E_\omega(R)\). The mass of each side of a shell is
uniformly bounded by (5) applied at \(S\omega\).
Concavity as in PUNCTURE §2 therefore bounds the integrated
binary cost by \(v_r(\omega)\log_2(C'/v_r(\omega))\).
By (8) and (6), the sum of the expectations over \(r\ge R\)
is \(O((1+\log R)^{1-s})\), with a constant depending on
\(\mathbb E L\). This proves the uniform tail control for
both cell averages and pointwise kernels, hence (9).

## 3. Telescoping and rigidity

By stationarity the expectation on the left side of (9) equals
\[
           \mathbb E[U_\omega(3^{n+L})-U_\omega(3^n)].
\]
Take Cesàro averages over \(1\le n\le N\). For fixed
\(\omega\), telescoping and (7) give the limit
\(L(\log_2 3) h_2(\mu_\omega)\). The averages are bounded in
absolute value by \(O(L)\). Indeed for \(L\le N\) only L terms
at each end survive, each \(O(N)\), and for \(L>N\) the
individual terms are \(O(L)\). This proves (4) by dominated
convergence. The proof applies unchanged to any joint invariant
restriction of M, using its restricted fiber measures. Such a
restriction inherits (2).

Now use the two conditional inverse kernels of A and B on M.
Each map carries a fiber of the other bijectively to the
corresponding fiber, since 2 is coprime to every possible a.
For B the numbers of branches over a point and its double are
the same. The proof of PUNCTURE (8)–(9) uses only these
bijections, commutation and finite integrated entropies. It
therefore shows that the entropy function \(f_B\) of the
B-inverse kernel is A-invariant. Both the inverse averaging
operator \(P_B\) and the composition operator \(C_B\) preserve
A-invariant functions.

If \(h_A=\mathbb E h_2(\mu_\omega)>0\), some finite A-invariant
restriction has positive integral of the A-inverse entropy.
Indeed form \(G=\sum_W 4^{-|W|}W f_B\) over words in
\(P_B,C_B\) as in PUNCTURE §3. It is integrable and A-invariant.
Its zero set is jointly invariant. On that restriction (4) and
\(L\ge1\) give zero A-inverse entropy. Therefore some
\(\{G>1/j\}\) is the desired finite restriction.

### Application of Host's theorem at the sampled times

Decompose M relative to \(P\times m\). Both parts are separately
invariant under A and B. In fact both maps preserve the
reference measure and send null sets to null sets, for B by
splitting according to L and using invertibility of S.
By Fubini this decomposition gives the fiberwise Lebesgue
decompositions as well. The absolutely continuous density is
constant in x almost surely by the doubling argument of PUNCTURE
§4, with constant \(\lambda_\omega\) invariant under S.

Write \(M_s\) for the singular part. Suppose its A-inverse
entropy is positive and use the finite A-invariant restriction
just obtained, now for \(M_s\). The projection of that
restriction to x, normalized to a probability, is a
doubling-invariant probability with positive entropy. To see
positivity, conditioning the inverse bit on x alone instead
of the pair \((\omega,x)\) can only increase its entropy.
The joint conditional entropy is positive since the restriction
is A-invariant. For the projection the conditional entropy is
the entropy rate for doubling, as in PUNCTURE §3.
By ergodic decomposition and
[Host's theorem](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2),
a positive mass of the restricted points are normal under
tripling. This condition is invariant under A in the forward
direction, since doubling sends m to m and commutes with
tripling. On a finite invariant restriction this implies
invariance modulo null sets.

Retain this normal part. Further restrict the base to the
points where
\[
          \lim_{j\to\infty} j^{-1}
                    \sum_{k=0}^{j-1}L(S^k\omega)\le K
\]
and where the fiber mass of the retained part is at most K.
For K large enough a finite **nonzero** A-invariant measure
\(N\le M_s\) remains, by the pointwise ergodic theorem and
integrability. Let \(g\) be its base density relative to P.
Then \(0\le g\le K\).

Consider \(N_j=j^{-1}\sum_{k=0}^{j-1}(B^k)_*N\).
Each is A-invariant and at most \(M_s\).
For any measurable base event E, project the restriction of
\(N_j\) to E onto the circle. Every weak subsequential limit
of these finite measures is dominated by \(K N(\Omega\times X)m\).
Indeed along almost every retained orbit the B-visit exponents
are distinct nonnegative integers, with the last of the first
j at most \((K+o(1))j\). The average of any nonnegative
continuous test function at those exponents is bounded in
limit superior by K times its Lebesgue integral, by normality
for all tripling times. Dropping the base test only enlarges
that upper bound. Boundedness of the test allows integration.

The projected measures are doubling-invariant, since A fixes
the base. Every limit is therefore a constant times m.
The base densities of \(N_j\) converge in \(L^1(P)\) to the
invariant projection \(\bar g\) of g by the ergodic theorem
for \(S^{-1}\) and boundedness. Thus the constant for event E
is \(\int_E\bar g\,dP\), independent of the subsequence.
Taking limits on nonnegative continuous tests supported away
from zero yields
\[
                       M_s\ \ge\ (\bar g P)\times m .
\]
For this last implication first obtain domination on rectangles
away from zero, then on their algebra and by a monotone class
argument on each finite restriction \(\|x\|\ge 1/n\).
The right side has positive mass, contradicting singularity.

Thus the singular part has zero A-inverse entropy. This holds
fiberwise almost surely by nonnegativity. The Lebesgue part has
the fair binary inverse kernel. Their respective kernels agree
with those of the full measure on their carriers, proving (3).

This proof uses only conditional probabilities on finite fibers
and the explicit truncated partition calculations above. In
particular no probability entropy formula is being assumed for
an infinite invariant measure.
