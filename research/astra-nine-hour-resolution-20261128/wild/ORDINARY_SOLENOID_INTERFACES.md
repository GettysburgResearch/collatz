# A finite-variation interface has only the ordinary signed origin

Let \(f:\mathbb N_{>0}\to\{0,1\}\) be invariant under the positive shortcut Collatz map. Choose \(N_i\to\infty\), converging at two and three to \(z=(z_2,z_3)\in\mathbb Z_2\times\mathbb Z_3\). Put \(A=\mathbb Z[1/6]\), \(\Gamma=2^{\mathbb Z}3^{\mathbb Z}\). After a subsequence all the limits
\[
    F(a,b)=\lim_i f(aN_i+b),\qquad a\in\Gamma,\ b\in A,
    \quad az_p+b\in\mathbb Z_p\quad(p=2,3),                         \tag{1}
\]
exist. These are eventually positive ordinary integer arguments: for admissible \((a,b)\) their possible finite denominator is supported on two and three, and the required congruences eventually hold. For fixed \(a\) the admissible offsets form one translate of \(\mathbb Z\). Variation on such a set means the number of changes of the Boolean value in the indicated ordered interval.

**Hypothesis on this limit.** For each \(v\in\mathbb Z\) and each compact interval \(I\subset\mathbb R\), the variations of all the charts \(b\mapsto F(2^k3^v,b)\) on \(b/(2^k3^v)\in I\) are bounded as \(k\to+\infty\). The bounds may depend on \(v,I\). There is no requirement that the finite-source approximants in (1) be monotone.

**Classification.** There is a common constant background, or \(z_2=z_3=c\) for the same ordinary integer \(c\) and the background has exactly one jump. In the latter case it is one constant on \(ac+b<0\) and the other on \(ac+b>0\), on every chart. Away from the jump, any exception to the indicated background requires
\[
                      az_2+b=0,\qquad az_3+b\in3\mathbb Z_3.          \tag{2}
\]
For the integer jump this restricts exceptions to \(ac+b=0\). In the constant case (2) can occur at at most one offset for every slope. Dyadic lifts keep its label. The pure signed half-line coloring really does preserve all the signed integer edges; its occurrence as a limit of a nonconstant *positive* basin is not established.

Kohl's class transpositions give an exact permutation-group version of the undirected ordinary graph, and show explicitly that its signed realization preserves each half-line. Here the local finite-variation statement on all rationally scaled charts comes from the actual native branch and circle rigidity. [Kohl, §2](https://stefan-kohl.github.io/articles/collatzgroups.pdf) · [Furstenberg, Theorem IV.1](https://doi.org/10.1007/BF01692494)

## A common real profile on the dyadic refinements

For a fixed ternary exponent \(v\), define the dense set
\[
             D_v=\{r\in A:3^v(z_3+r)\in\mathbb Z_3\} .
\]
It is a translate of \(3^{-v}\mathbb Z[1/2]\). For \(r\in D_v\) set \(L_v(r)=F(a,ar)\) with \(a=2^k3^v\) for any \(k\) large enough that \(a(z_2+r)\) is binary integral. The value is independent of \(k\) by \(f(2n)=f(n)\). Every finite ordered list in \(D_v\cap I\) occurs in some single refined chart. The hypothesis therefore gives finite variation of \(L_v\) on \(D_v\cap I\). A Boolean function on a dense ordered subset with finite variation has a constant one-sided value on each side of any point sufficiently close to that point. On compact subintervals of the real line it has only finitely many genuine jumps and removable point exceptions: otherwise one could order finitely many local changes to exceed its variation on a slightly larger interval.

When \(z_2+r\ne0\), let \(a=2^{-v_2(z_2+r)}3^v\), so the source is odd. The full odd move gives
\[
                     L_v(r)=L_{v+1}(r+1/(3a)).                        \tag{3}
\]
The common backgrounds at grades \(v\) and \(v+1\) agree away from their discrete exceptional coordinates. In fact, in any open interval of constancy after excluding the two finite lists, one can take \(r\in D_v\) with arbitrarily negative \(v_2(z_2+r)\) and with \(r+1/(3a)\) still in the interval. Use the dyadic refinements of the displayed translate describing \(D_v\) and take an odd numerator at high binary denominator. Equation (3) gives equality of the two constants. It follows that the one-sided limiting values, and hence all genuine jumps, are the same at every grade. Denote the common piecewise constant background by \(P\), specifying it away from its locally finite jump set \(J\).

A ternary unit is never a removable point exception. For \(r'\in D_v\setminus J\) with \(u=3^v(z_3+r')\in\mathbb Z_3^\times\), take \(a=2^k3^{v-1}\) with \(2^ku\equiv1\pmod3\). For all sufficiently large such \(k\), the point \(r_k=r'-1/(3a)\) has \(a(z_2+r_k)=a(z_2+r')-1/3\) binary odd and \(a(z_3+r_k)=(2^ku-1)/3\) ternary integral. Equation (3) supplies infinitely many distinct predecessors \(L_{v-1}(r_k)=L_v(r')\) tending to \(r'\). If the target differed from \(P(r')\), they would give infinitely many exceptions at one grade near a point of constancy. This also deals with a target of binary coordinate zero when its ternary coordinate is a unit.

## The crossing box and the arithmetic of a rational cut

For each \(j\in J\), use the point \(x=[-j,z_2,z_3]\) of the compact 6-solenoid
\[
                X=(\mathbb R\times\mathbb Q_2\times\mathbb Q_3)/A
\]
with diagonal translations by \(A\). If \(a x\), at arbitrarily large real \(a\in\Gamma\), meets the image of the open box
\[
    (-1/3,0)\ \times\ (1+2\mathbb Z_2)\ \times\ \mathbb Z_3^\times,     \tag{4}
\]
choose the diagonal translate \(b\in A\) putting it in that box. Then \(r=b/a<j<r+1/(3a)\), and these two points lie on the opposite sides of just this one jump for sufficiently large \(a\). The first is an odd ternary unit and the output of its full odd step is also a ternary unit. The preceding paragraph identifies them with the two distinct values of \(P\). Their actual labels agree by (3), a contradiction. Requiring a unit at the input of the box matters because removable point exceptions at varying grades have not been bounded uniformly.

Here every nontorsion \(x\in X\) does meet (4) at arbitrarily large real multipliers. We give details so that only the circle version of Furstenberg's theorem is needed. Let \(K\) be the compact set of limits of \(a x\) as the real \(a\in\Gamma\) tends to infinity. It is invariant in both directions under two and three. Projection \(\pi:X\to\mathbb T\) is obtained by translating the two finite coordinates into their integral rings and taking the real coordinate modulo one. The points \(\pi(6^{-k}x)\), \(k\ge0\), identify \(X\) with the inverse limit of circles under multiplication by six. Indeed they separate points: a vector in the kernel at all levels has real coordinate in \(A\), and subtracting it diagonally leaves finite coordinates divisible by \(6^k\) for every \(k\). The full inverse limit is obtained by compactness since every finite compatible list is realized by a real lift at its finest coordinate. By Furstenberg, \(\pi(K)\) is finite or the whole circle. All inverse-limit coordinate projections of \(K\) are the same set. Full projection gives \(K=X\). On a finite projection multiplication by six is surjective and hence a permutation, so the compatible sequences form a finite set and \(K\) is finite.

If \(K\) is finite, it is torsion (some dyadic power fixes each point). Choose an integer \(Q>0\) killing it. Then \(Qa x\) tends to zero uniformly as \(a\in\Gamma\) tends to infinity in the real order. For every sufficiently large \(a\), take its unique small lift \(X_a\) with real absolute value less than \(1/10\), binary coordinate in \(4\mathbb Z_2\) and ternary coordinate in \(9\mathbb Z_3\). For \(g=2,3/2,4/3\), the lifts \(gX_a\) and \(X_{ga}\) differ by a diagonal integer of absolute value less than one: their finite coordinates are integral and their real magnitudes sum to less than one. Thus they agree. Iterating \(2\) forces the real coordinate of \(X_a\) to vanish, iterating \(3/2\) forces its binary coordinate to vanish, and iterating \(4/3\) forces its ternary coordinate to vanish. All three multipliers exceed one in the real order. Hence \(x\) itself is torsion.

For torsion one has \(-j=z_2=z_3=c\in\mathbb Q\), with reduced denominator \(q\) prime to six because the finite coordinates are integral. Write \(c=p/q\). If \(q>1\), let \(t\) be the least positive residue in the coset \(-p\langle2,3\rangle\bmod q\). It is prime to six, since division by two or three when integral would decrease it inside the same coset. One has \(t<q/2\) (otherwise \(2t-q\) is smaller), then \(t<q/3\) (otherwise \(3t-q\) is smaller). Endpoint equalities are impossible as \(q\) is prime to six. Choose arbitrarily large \(a\in\Gamma\) with \(-ap\equiv t\pmod q\), using a positive power of two equal to one modulo \(q\) to enlarge \(a\). Now \(b=-t/q-ac\in A\), and the translated triple is diagonally \(-t/q\) in (4). This rules out \(q>1\). Consequently every \(j\in J\) must satisfy \(-j=z_2=z_3\in\mathbb Z\), and \(J\) has at most one member.

If \(J\) is empty, a binary-nonzero point reaches a ternary unit in one normalized odd departure. The unit takes the constant background, so the source does too. If \(J=\{-c\}\), the actual local coordinates \(a(c+r)\) at a binary-integral lift are ordinary integers. At a nonzero one, the even steps to its next odd departure and the full odd step preserve its nonzero sign, and the latter gives a ternary unit. The background therefore holds everywhere off \(-c\). This proves the classification, including (2).

## A consequence for actual finite clusters at infinity

Write \(B_f=\{n:f(n)\ne f(n+1)\}\). If both colors have positive lower natural density, then
\[
                \sup_{R\ge1}\limsup_{n\to\infty}
                      |B_f\cap[n,n+R]|=\infty.                       \tag{5}
\]
For a complete nonconstant ordinary invariant label, each occupied color contains the full precursor set of an odd unit and hence has positive lower natural density by the predecessor floor. Every positive component contains such a unit. [Wren, Theorem 1](https://rstation.ai/problems/collatz/papers/10/v3)

Suppose instead that the supremum in (5) is a finite \(K\). For any sequence of centers tending to infinity, each limiting chart in (1) has at most \(K\) changes on its entire integer-offset line: any fixed finite witness to more changes would recur in a fixed-length interval at ordinary centers tending to infinity. This bound is uniform over the countable charts, so the classification applies. A limit chart with boundaries therefore has either one transition across the integer origin, or two adjacent transitions around its sole point exception. In particular no fixed-length interval far enough out contains three boundaries. A pair at bounded distance greater than one, with no third in a surrounding interval, cannot persist either. These conclusions follow by recentering and taking a subsequence if the pattern recurs unboundedly.

Call a boundary single if neither neighbor is a boundary. For any diverging sequence \(n_i\) of singles, take its limiting charts and residues. The origin chart has a transition between offsets zero and one, with neither adjacent pair of offsets a transition. It is therefore the genuine sign interface. Its cut obeys \(z_2=z_3=0\) or \(z_2=z_3=-1\), since only the labels at the zero of the signed field are free. Thus, for every \(l\ge1\), all sufficiently large singles lie in the two classes \(0,-1\pmod{6^l}\).

Every boundary \(n\) has exactly one boundary child among \(2n,2n+1\), since \(f(2n)=f(n)\) and \(f(2n+2)=f(n+1)\). A sufficiently large single has a single child. Indeed, if a neighboring child across the parent interval is also a boundary, that child must come from the neighboring equal-colored parent endpoints. Both children of that parent must then be boundaries, yielding three boundaries in an interval of fixed length, which was just excluded. Choose the cutoff so all large singles are \(0,-1\bmod6\). For a single at \(n\equiv0\bmod6\) its child has to be \(2n\); repeated single descendants are \(2^k n\). They retain their fixed positive ternary valuation, contradicting the two classes modulo \(6^l\) for \(l>v_3(n)\). For a single at \(n\equiv-1\bmod6\) the child must be \(2n+1\), giving \(2^k(n+1)-1\) and the same contradiction with \(v_3(n+1)\). Thus only finitely many singles exist.

The remaining boundaries are disjoint adjacent pairs, separated by gaps tending to infinity (three boundaries in any fixed-length interval were excluded). Each pair changes the color once and immediately restores it. Beyond the final single, one color appears only at the isolated sites between adjacent transitions and consequently has density zero. This proves (5). The size \(R\) needed for \(K\) boundaries is uncontrolled; (5) imposes no positive lower bound for their upper Banach density. Clusters with ever more members and ever larger separations are compatible with this counting conclusion alone. Establishing stronger concentration from the exact native action remains open.
