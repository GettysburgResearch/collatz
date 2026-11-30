# The component incidence graph of squaring and the criterion for any even power

**Source-qualified written theorems.** A positive ordinary component consists of starts whose forward shortcut trajectories meet, allowing different dates. Write \(C(n)\) for the component of \(n\). Take two copies of the set of components, and for each \(n>0\) join \(C(n)\) on the left to \(C(n^2)\) on the right. This bipartite graph is connected even when its two copies are kept distinct. In particular a nonconstant binary coloring of the *right* components takes both values among the square outputs of at least one *single left component*. A nonconstant coloring of the left components admits the quantitative conclusion below.

For every fixed positive even integer \(d\),
\[
  (\forall n\ge1,\ R(n))\quad\Longleftrightarrow\quad
  (\forall n\ge1,\ R(n)\leftrightarrow R(n^d)),                         \tag{1}
\]
where \(R(n)\) is actual finite reachability of 1. More generally (1) holds with \(n^d\) replaced by \(An^d+B\), for fixed integers \(A>0,B\) such that \(An^d+B>0\) for all \(n\ge1\). The square case of (1) itself already has a [complete local Lean proof](FULL_SQUARE_CRITERION.md). The graph and the other-power statements here use outside written inputs.

## A uniform lower bound against any decoder of a square's component

Let \(F\) be any nonconstant binary coloring constant on ordinary components, and let \(G\) be an arbitrary binary function of the whole square component. At the fixed class \(I=\{q:q\equiv67\bmod 2^{20}\}\), the positive states \(q^2,(3q)^2\) reach an identical state at date 13, whereas the date-20 endpoints from \(q,3q\) are different affine functions of the unread integer. The first statement is an [all-variable exact polynomial lift checked by Lean](SQUARE_COMPATIBILITY_RIGIDITY.md). For \(q=67+2^{20}v\) the latter endpoints are \(2+3^9v,1+3^8v\).

The fixed-class directed cut theorem supplies a finite \(B_0\) depending only on this class. The count through \(X\) of \(q\in I\) with \(F(q)=1,F(3q)=0\) exceeds every fixed multiple of \(X/(\log X)^{B_0}\) on a subsequence. On each such pair the two square components are the same. At least one of \(n=q,3q\) has \(F(n)\ne G(C(n^2))\). The two source progressions are disjoint modulo four and each is parametrized injectively. Thus
\[
 \limsup_{X\to\infty}
   \frac{(\log X)^{B_0}}{X}
   \inf_G \#\{n\le 3X:F(n)\ne G(C(n^2))\}=\infty .                    \tag{2}
\]
The optimizing decoder can vary with \(X\). The split pairs depend on \(F\) only. This is the same directed counting input and finite collision as the [earlier two-progression test](../explorer_a/DIRECTED_SPARSE_SQUARE_TESTS.md), now allowing independent labels on the two sides and optimization over all square-component decoders.
[Paper 225/v1, prescribed-class branch comparison](https://rstation.ai/problems/collatz/papers/225/v1) · [Paper 227/v1, “Supplying many failures across every cut”](https://rstation.ai/problems/collatz/papers/227/v1)

Every left vertex has a neighbor. Every right vertex also has one: it contains an odd ternary unit (from any odd multiple of three, the next odd iterate is a unit), and the [fixed-target square theorem](PRIME_SQUARE_FIXED_TARGETS.md) supplies an actual prime square reaching that unit. If the graph had multiple connected components, coloring one connected component 1 and the others 0 would give left and right binary colorings that agree across every edge. Each graph component has a left vertex, making the left coloring nonconstant, in contradiction with (2). If a particular nonconstant right coloring took a single value among the squares of every left component, this would likewise give two colorings agreeing on each edge, contradicting connectivity.

A one-way comparison has a different graph requirement. For example the abstract two-vertex directed incidence pattern \(A\to A,\ B\to A,\ B\to B\) has connected bipartite incidence and a proper forward-closed set \(\{A\}\). Neither (2) nor the connectedness assertion rules out an analogous one-sided cut for the actual component graph.

## A signed pivot constructs a varying cylinder for every even power

Write \(P(x)=Ax^d+B\) as in (1), and assume \(R(n)\leftrightarrow R(P(n))\) for all positive \(n\). The positive starts 5 and 15 reach 1 by direct finite iteration, so \(P(5)\) and \(P(15)\) reach 1 under this hypothesis. This use of the hypothesis matters for arbitrary \(d\). No outside convergence claim for individual high powers is being presumed.

For a negative signed pivot \(a=-5\), one has \(P(a)=P(5)>0\) and \(P(3a)=P(15)>0\). The signed *linear* trajectories have very different odd counts. The pivot repeats \(-5,-7,-10\); its triple follows
\[
 -15,-22,-11,-16,-8,-4,-2,-1
\]
and then stays at \(-1\). Thus \(Q_h(a)=2h/3+O(1)\), \(Q_h(3a)=h+O(1)\), where \(Q\) counts odd departures. On the class \(n=a+2^h v\), the two linear endpoints at date \(h\) have slopes \(3^{Q_h(a)}\) and \(3^{1+Q_h(3a)}\) in \(v\). Their grade difference is at least \(h/3-O(1)\).

Put \(e=v_2(P'(a))=v_2(Ad)\), and take \(h>e\). On this same cylinder the \(P\)-arm can be followed for \(h+e\) fixed dates. Indeed
\[
 W(v)=\frac{P(a+2^hv)-P(a)}{2^{h+e}}
\]
is an integral polynomial with odd linear coefficient and all higher coefficients even. Its divided difference at two inputs is odd, so \(W\) permutes every binary quotient. For the \(P(3n)\)-arm the corresponding polynomial increment is exactly \(3^d W(v)\), because \(P(3n)=3^dP(n)+(1-3^d)B\). With \(p=Q_{h+e}(P(a)),r=Q_{h+e}(P(3a))\), the two endpoints are
\[
 U=u_0+3^pW(v),\qquad V=v_0+3^{r+d}W(v).
\]
For all sufficiently large \(h\), the positive pilot states \(u_0,v_0\) belong to \(\{1,2\}\), and \(p-r\) stays bounded because both pilots run on that same cycle. The bounded set of possible integer differences and the two possible pilot states define finitely many residual affine pairs, normalizing by either \(U\) or \(V\). With \(D=r+d-p\ge0\) the normalized relation is \(V=3^D U+v_0-3^D u_0\); when \(D<0\), interchange the arms. The normalized reference input is a permutation of every binary quotient in \(v\).

The counted-fusion theorem for a fixed resonant affine pair gives a positive-measure binary prefix on which its two endpoints coincide with matching effective slopes. There is one common finite upper bound \(K\) on the additional date needed to obtain *some* such cylinder for each of the finitely many residual pairs. To see that an actual all-lift equality is involved, counted fusion gives equal final slopes of the two affine prefix formulas, and equality at one point then gives equality on every lift in the cylinder. Equivalently apply the [uniform counted affine tail, Paper 21/v2 §7 (23)](https://rstation.ai/problems/collatz/papers/21/v2) to make its failure probability less than one. Equal states remain equal after any further common dates. This is a fixed finite use of the source theorem, with no assertion of computable uniformity in \(d,A,B\).

Choose \(h\) large enough that the linear grade difference at \(h\) exceeds \(K\). Pull back one of these fusion prefixes through the permutation in \(v\), refining to a single residue modulo \(2^K\). At depth \(\ell=h+K\), the two *linear* affine functions on the resulting class still have different slopes because each further tick changes the relative grade by at most one. On every positive lift in that class, however, \(P(n),P(3n)\) actually meet at date \(h+e+K\). The biconditional therefore gives \(R(n)=R(3n)\) throughout a fixed class with distinct linear branches. Were \(R\) nonconstant, the same fixed-class directed theorem used in (2) would force a strictly unequal pair there. Hence \(R\) is constant, and \(R(1)\) yields convergence everywhere. The converse in (1) follows from positivity of \(P(n)\).

The signed evaluations certify finite binary branches and never transfer a negative fate label to a positive number. The new criterion is conditional on the displayed comparison all along. Its proof does not establish a one-way square implication or an independent proof of convergence.
