# A local packing estimate for the simultaneous two-place approximation regions

**Proposed written theorem.** The arithmetic assumption is the rational case of the [EffectiveSubspace statement][es] from the [MIT project][mit]. For the limiting assertions an ordinary qualitative rational S-adic Subspace Theorem also suffices. We have not verified the external proof. This note uses the approximation triangles and the moving line of [PR 244, Diagonal frequencies][diag], based on [the reciprocal argument of Cinna Davis's project][rec]. The new ingredients here are an affine rank estimate using **different bases at all three places**, its iteration down to smaller boxes, and construction of measures with a power bound on every time interval. The application to translated arguments on a trit grid is in [Shifts](SHIFTS.md).

## 1. Regions and results

Use binary logarithms. Set \(\gamma=\log_2 3\), \(s=\gamma/2\), \(w=1-s\). Given an integer D and any finite family of **distinct** \(\xi\in\mathbb Z[1/3]\setminus\{0,D\}\), put
\[
 R_\xi=v_2(\xi),\qquad B_\xi=-\gamma v_3(\xi),\qquad
 C_\xi=\log_2(8|D-\xi|),\qquad L_\xi=R_\xi-B_\xi-C_\xi .
\]
Take only \(L_\xi>0\). The open triangle corresponding to \(\xi\) has horizontal section
\[
     \max\left\{\frac{B_\xi-y}{s},\frac{C_\xi+y}{w}\right\}
                      <x<R_\xi .                                 \tag{1}
\]
Its largest horizontal length is \(L_\xi\), at \(y=wB_\xi-sC_\xi\). Its left vertex there is \((B_\xi+C_\xi,wB_\xi-sC_\xi)\). These triangles are disjoint. At a common interior point the difference of two records would have absolute values at two, three and infinity at most \(2^{-x},2^{sx+y},2^{wx-y}/4\), contrary to the product formula.

**Local packing estimate.** For each fixed \(K\ge2\) and \(\epsilon>0\), if L is sufficiently large depending only on these parameters, then in *every* square of side \(KL\),
\[
   \boxed{\quad
     \#\{\text{triangles meeting the square},\ L\le L_\xi\le2L\}
           \ll_\epsilon K^{1+\epsilon} .
        \quad}                                                     \tag{2}
\]
In particular the implied constant is independent of K. The elementary disjoint-area estimate gives only \(O(K^2)\). No size bound on D or the absolute coordinates of the square is imposed. The cutoff on L can depend strongly on K.

**Measures on the remaining set.** Write \(E_y\) for the real line outside all the open sections (1) at height y. Put \(B_0=\max(1/s,1/w)\), \(W=10(1+B_0)\), and \(P=4W\). Suppose \(J\) is a y-interval of length T, with midpoint \(y_0\), and \(x_0\in E_{y_0}\). For any fixed \(0<\alpha<1,\ \eta>0\), outside a subset of J of length at most \(\eta T\) there exists a probability measure \(\nu_y\) on
\[
                E_y\cap[x_0-PT,x_0+PT]
\]
such that for every real interval I,
\[
  \boxed{\qquad
       \nu_y(I)\le C_{\alpha,\eta}
          \left(\frac{1+|I|}{T}\right)^\alpha .
      \qquad}                                                     \tag{3}
\]
This assertion includes any finite selection of large arithmetic squares. In particular the smaller scales of a proof of (3) only need (2) at **fixed** K. In (3) one can move from a good y to any \(y'\) at a bounded distance, increasing the support margin and the constant by amounts depending on that distance. The last assertion follows from the continuation argument in §4.

## 2. A rank and exchange inequality for the records

We prove (2). At first keep only records of the indicated size meeting the original square. There are \(O(K^2)\) by disjointness and bounded geometry. Write
\[
          a_{i2}=R_i,\qquad a_{i3}=-B_i,\qquad
                    a_{i\infty}=-C_i
\]
for the three weights at index i. Thus their sum at i is \(L_i\). Across the family each weight has oscillation \(O(KL)\), by the coordinates of the left vertices and the bound on \(L_i\).

Start with the free rational vector space on symbols \(v_i\), one for each record. We will impose relations, always respecting the two linear maps
\[
             v_i\longmapsto 1,\qquad v_i\longmapsto \xi_i.
\]
All bounds called fixed in this section may depend on K, including bounds on heights of rational relations. For any nonempty subset J let d be the dimension of the span of its current images \(v_i\). For each place \(p=2,3,\infty\) take a basis \(I_p\) from J with largest sum of the p-weights. It may be taken to include an element \(b_p\) of maximum p-weight in J, by taking that element first and using basis exchange. We aim to enforce
\[
   \sum_p \left(\sum_{i\in I_p}a_{ip}-\max_{i\in J}a_{ip}\right)
                                                          \le L/4 . \tag{4}
\]
If this fails, another independent relation of bounded height can be imposed. We give the details of this step.

For every p, the \(d-1\) differences \(v_i-v_{b_p}\) for \(i\in I_p\setminus\{b_p\}\) form a basis of the same subspace, the kernel of the first map on the span of J. Evaluate the second map there. Starting from the coordinates given by one such difference basis, we have three independent frames of rational linear forms. Their coefficient heights are bounded in terms of the previous relations, since there are only finitely many possibilities under any fixed height bound. Each evaluated form is nonzero by distinctness. At the corresponding place p,
\[
                   |\xi_i-\xi_{b_p}|_p\le 2^{-a_{ip}} .
\]
At infinity subtract D from both records before using the triangle inequality. Thus the product over all these forms is at most \(2^{-L/4}\) if (4) fails.

Multiply the coordinate vector by the S-unit
\[
              2^{-\min_J R_i}3^{\max_J (B_i/\gamma)} .
\]
The entries are now integers of binary log-size \(O(KL)\). Indeed before rescaling their absolute values are at most \(2^{\max_J C_i}\), and
\[
 -\min_J R_i+\max_J B_i+\max_J C_i\ll KL
\]
by the weight oscillations and positivity of \(L_i\). The rescaling leaves the product unchanged. Removing a common divisor cannot increase that product, by the product formula at the omitted primes. Thus the primitive vector has the same required bound.

Here is precisely the consequence of [EffectiveSubspace][es] being used. For fixed dimension \(r\ge2\), fixed rational frames at \(2,3,\infty\), fixed \(c,C>0\), and a primitive integer vector of log-size at most \(CL\), if the product is \(\le 2^{-cL}\) then there is a nonzero rational linear relation on its coordinates of bounded height for sufficiently large L. In the statement take \(K=\mathbb Q\), the two finite places 2 and 3, and list the three frames. Choose the natural parameter n so that \(1/(n+1)\le c/C\). Dividing by the product of the three coordinate sup norms to power r gives the required normalized inequality because this product of norms is exactly the ordinary maximum for the primitive vector. If its height exceeds the fixed threshold, the conclusion bounds the projective height of the relation. Otherwise there are only finitely many primitive integer vectors to consider and each has a bounded-height relation. In dimension one the failure of (4) with large L is impossible, since the product for the fixed nonzero forms is bounded below by a positive constant on nonzero integers. For \(d=1\) the left side of (4) is zero.

A supplied relation on the evaluated differences kills a **nonzero** vector in the present quotient. Its expression in the original \(v_i\) gives the next relation preserving both maps. This decreases dimension. At most \(O(K^2)\) such operations can occur. The choices at each operation range over a finite set of bounded-height rational data, by induction with the preceding bound. All the thresholds on L can therefore be met at once for fixed K. We obtain a single quotient with (4) on **every subset** J.

For any basis I of J chosen from its elements, put
\[
         G_p=\max_{\text{basis }I'\subset J}\sum_{i\in I'}a_{ip}
                           -\sum_{i\in I}a_{ip}\ge0 .
\]
Equation (4) gives
\[
          dL+\sum_p G_p
              \le \max_J R_i-\min_J B_i-\min_J C_i+L/4 .          \tag{5}
\]
In particular if the points \((B_i,C_i)\) of J are in a square of side \(kL\), \(k\ge1\), then \(d+\sum_p G_p/L\ll k\) with an absolute constant. This last estimate applies to every smaller square using the **same quotient**.

A second fact in this quotient is
\[
                       |J|\ll d^2 .                               \tag{6}
\]
Indeed any sublist with one weight pairwise spaced by \(L\) is independent for sufficiently large L. If dependent, a dependence of fixed height exists because the quotient relations range over only a finite set for fixed K. Its coefficients sum to zero and give a relation on the actual \(\xi_i\). At the chosen finite place the term of largest absolute value before inserting the coefficients dominates. At infinity use \(\xi_i-D\) in the relation, with the same domination. Both contradict the fixed bound on the coefficients as L tends to infinity. Partition the \(B_i\) and \(C_i\) axes into intervals of length L. On either axis one may retain at least half the occupied bins with a full vacant bin between retained ones, meaning a bin omitted in this selection. Take one point per retained bin. Thus each axis has \(O(d)\) occupied bins. In each pair of bins there are \(O(1)\) triangles by area, since their left vertices and diameters vary over \(O(L)\). This proves (6) with an absolute constant.

## 3. Iterating the rank estimate

In the \((B,C)\) plane take a parent square of side \(kL\), partitioned into \(H^2\) children, where H is a large fixed integer and \(k/H\ge1\). Take J to be its records, choose a basis I, and write \(d=\dim\langle J\rangle\). For a child A of side \(rL,\ r=k/H\), let \(j_A\) count elements of I in the child enlarged by \(20rL\) on all four sides. We claim
\[
                   d_A=\dim\langle A\rangle\le j_A+O(H).         \tag{7}
\]
Use the matrix whose columns express the \(v_i\) in A in basis I. Each row index b outside the enlarged child satisfies at some place p
\[
                    a_{bp}\le \min_{i\in A}a_{ip}-rL .
\]
For this, a B or C coordinate too large works at its own finite or infinite weight. If one coordinate is too small and the other is not at least \(rL\) above the child's upper edge, use \(R=B+C+L_i\) and \(L\le L_i\le2L\). The fixed enlargement is more than enough for both cases. For a specified p, the rows satisfying this display have submatrix rank at most \(G_p/(rL)\). A nonsingular minor of size q would permit replacing those q basis rows by its q columns for gain at least \(qrL\). Sum over p using (5), and count the nearby rows trivially. This proves (7).

Since each basis point occurs in a bounded number of enlarged children, we have
\[
                       \sum_A d_A\le C d+C H^3
\]
for an absolute C. Stop subdividing a square whenever \(d\le H^3\) or \(k<H\). It contains at most \(O(H^3)d\) records by (5)–(6), also treating a side below L by enlarging it to L. For every other square the sum of the child ranks is at most \(C' d\) with \(C'\) absolute. Begin in a square of side \(O(KL)\) containing all the points, with rank \(O(K)\) by (5). The number of generations is at most \(\log_H K+O(1)\). Keep the rank of each stopped square unchanged through subsequent generations. The total final rank is at most \(O((1+C')^{\log_H K+O(1)}K)\). Taking H large in terms of \(\epsilon\) and counting the terminal squares proves (2).

## 4. Horizontal sections and a moving point

We now prove (3). Every point \(x_0\in E_{y_0}\) extends to a \(B_0\)-Lipschitz curve \(x(y)\in E_y\) with the prescribed value. Move y in either direction with x fixed until an open interval is about to cover x. That approach must come from a moving left endpoint because each right endpoint is fixed. Follow the left endpoint of the approaching interval until it stops moving to the left, then continue with x fixed. While following this boundary no other open triangle can contain the point by disjointness. At a change of direction choose any next approaching interval. This uses finitely many pieces, as each left endpoint can be followed only on its unique decreasing part in the chosen direction. Motion outside the triangles has speed at most \(B_0\). For a finite atomic measure this construction transports atoms individually and changes every horizontal position by at most \(B_0|y-y'|\). The measures below can be taken finite atomic.

In a parent y-interval of length T with such a point at its center, translate the center and divide both coordinates by T. For this section use these normalized coordinates, with J of length one and with horizontal interval \(I=[-W,W]\). Let \(g_i(y)\) denote the length of the intersection of its i-th open section with I. The functions \(g_i\) are \(B_0\)-Lipschitz. Our moving point ensures that every one of these lengths is at most \(W+B_0/2\). Put
\[
 M_y(t)=2W-\sum_i(g_i(y)-t)_+,\quad
 n_y(t)=\#\{i:g_i(y)>t\},\quad q_y(t)=\frac{t\,n_y(t)}{M_y(t)}
                       \qquad(0<t\le1).                           \tag{8}
\]
The value \(M_y(t)\) counts the uncovered length plus the section lengths capped at t, so \(0\le q_y(t)\le1\). It is positive and
\[
 |\partial_y\ln M_y(t)|\le B_0/t,\qquad
          \partial_{\ln t}\ln M_y(t)=q_y(t)
\]
almost everywhere. The first estimate uses that only lengths exceeding t contribute to the derivative. Throughout the proof \(\ln\) denotes natural logarithm.

For \(0<\delta<1/100\) the following bound holds uniformly in all scales:
\[
                |\{y\in J:q_y(t)>1-\delta\}|\ll \delta .          \tag{9}
\]
Here is the geometric argument. At such a y there must be at least two sections of length greater than t, by the upper bound \(W+B_0/2\) on any one length and \(t\le1\). List these sections from left to right. The sum of gaps between them is at most \(M_y(t)-t n_y(t)\le2\delta\,t n_y(t)\). Thus at least a quarter of the list, as right members of consecutive pairs, have preceding gap \(\le16\delta t\). For a pair with gap e this small, the apex height of the right-hand triangle is within \(O(\delta t)\) of y. Indeed its left endpoint is not clipped at the left wall of I, and the right endpoint of the left-hand section is fixed and not clipped. Moving y toward the right triangle's apex moves its left endpoint leftwards at speed at least one. If the apex were farther away than e, there would be a common interior point for a sufficiently small further displacement beyond first contact. The left-hand triangle still has positive length then, since it started above t and has endpoint speed at most \(B_0\). This argument holds for \(16 B_0\delta<1\), and (9) at larger \(\delta\) follows by increasing the constant.

On any y-interval of length t, the maximum of \(M_y(t)\) is at most \(e^{B_0}\) times the minimum \(M_*\). Only \(O(M_*/t)\) triangles can have a clipped length above t somewhere on this interval. In fact each such length exceeds \(t/2\) on a subinterval of length at least \(t/(2B_0)\), and at any height there are at most \(2M_y(t)/t\) such lengths. Each candidate's apex is within \(O(\delta t)\) only on a set of length \(O(\delta t)\). At a marked height at least \(cM_*/t\) candidates must qualify. Integrating their count gives (9) on the interval with upper bound \(O(\delta t)\). Cover J by such intervals to conclude. One may extend the last short interval when counting candidates, using the same derivative estimate.

## 5. Keeping positive length down to a fixed relative scale

For every \(\eta'>0\) there is \(c_{\eta'}>0\) such that for every fixed sufficiently large integer H and then every sufficiently large T,
\[
             \big|\{y\in J:M_y(1/H)<c_{\eta'}\}\big|
                       \le\eta'.                                  \tag{10}
\]
All notation here is still normalized. The cutoff on T may depend on H and \(\eta'\). To see this, for any \(0<\zeta<1\), at \(1/H\le t\le1\) the number of triangles with clipped length exceeding t somewhere on J satisfies
\[
                         \ll_\zeta t^{-1-\zeta}.                  \tag{11}
\]
Group by the full normalized side length \(L_i/T\), in dyadic ranges between t and 1. Use (2) in the fixed rectangle \(I\times J\) after undoing the normalization. It suffices to apply it to finitely many dyadic ranges chosen independently of t and reaching below \(1/H\). The triangles of side length at least one meeting the rectangle are bounded in number by area. Each contains, in a fixed enlargement of the rectangle, a subtriangle of unit side length up to a fixed factor. For instance use a homothety centered at a point of intersection, shrinking the full triangle to maximum horizontal length \(1/2\). This proves (11).

For any measurable \(A\subset J\) of length at least \(\eta'\), use its normalized average \(\mathbb E_A\). From (9), choosing \(\delta\) small in terms of \(\eta'\) gives
\[
              \mathbb E_A q_y(t)\le1-c\qquad(0<t\le1)
\]
with \(c>0\) depending only on \(\eta'\). Since \(M_y(1)\ge1\), integration yields
\[
       \mathbb E_A M_y(t)\ge\exp\big(\mathbb E_A\ln M_y(t)\big)
                                              \ge t^{1-c}.
\]
On the other hand (11) gives
\[
  0\le M_y(t)-M_y(1/H)
         =\int_{1/H}^t n_y(u)\,du .
\]
For the expected count we have the sharper estimate
\[
                    \int_J n_y(u)\,dy\ll_\zeta u^{-\zeta}.
\]
Indeed a triangle of normalized side length l meets a set of heights of length at most l, since \(s+w=1\). Use the same dyadic count as in (11), weighting each by its upper side length and capping this length at one. Thus
\[
     t^{1-c}\le\mathbb E_A M_y(1/H)
                          +C_{\zeta,\eta'}t^{1-\zeta}.
\]
Take \(\zeta<c\) and then fix t sufficiently small. For \(H\ge1/t\), the required uniform lower bound on \(\mathbb E_A M_y(1/H)\) follows. Taking A inside the putative exceptional set proves (10).

## 6. Branching on successive y-digits

Return to original units. Fix a sufficiently small \(\eta'\) depending on \(\alpha\), then fix a large integer H. At every parent interval of length T to which (10) applies, subdivide it into H equal y-intervals. For each child use its center as height. Take a maximal separated finite list of points of \(E_y\) at that height within the horizontal interval of radius \(WT\) around the parent point, with separation \(10PT/H\). Include the point on the parent's moving curve so the list is nonempty. Each child point is the center of a new construction in its y-interval, using its own moving curve.

For all but at most \(\eta'H\) of the children the list has size at least \(c'_{\eta'}H\), with \(c'_{\eta'}>0\) independent of H. Indeed, if a child contains any good height in (10), the derivative bound in §4 transfers the lower bound to its center with a factor \(e^{-B_0}\). In normalized coordinates, inside I the set within \(1/H\) of \(E_y\cap I\) has length at least \(M_y(1/H)\). Each clipped hole has at least one endpoint in the complement inside I, so it contributes at least its capped length. The maximal separated list covers this set with intervals of radius \((10P+1)/H\), proving the bound.

Choose y uniformly in the original parent J, successively revealing its child indices. At each generation, after revealing the next index, choose a point uniformly from the associated list using fresh independent randomness. Continue until the parent length is below the fixed applicability cutoff \(T_0\) for (10). Take \(T_0\ge H\). Finally follow the last point's curve to the sampled height. This gives a point of \(E_y\) within \(PT\) of the initial center when the starting interval had length T, by geometric summation. If two paths choose different child points at a parent of length t, their final x positions differ by at least \(8Pt/H\), by the separation and the same bound on subsequent motion.

At each nonterminal step let X be the base-H logarithm of the list size. The variables X are bounded between zero and two for large H, by the separation. Given the past, their conditional expectation is at least
\[
                     (1-\eta')\log_H(c'_{\eta'}H)>\alpha
\]
with a fixed positive gap, taking \(\eta'\) small and H large. The bounded-increment martingale inequality therefore gives, for a sufficiently large constant A, probability at least \(1-\eta/2\) that at every generation j,
\[
                         \sum_{i=1}^j X_i\ge\alpha j-A .
\]
For example the failure probabilities are at most
\(\exp(-c_1(c_2j+A)^2/j)\) with \(c_1,c_2>0\), summable over j and tending to zero in sum with A. By averaging, outside y-measure at most \(\eta T\), the conditional probability of successful paths is at least \(1/2\). For each such y restrict the conditional point law to successful paths and normalize. Every cylinder at depth j now has mass at most \(2H^{A-\alpha j}\). Distinct cylinders at this depth have horizontal separation at least \(8PT/H^j\). For an interval of length at least \(T_0\), take the last depth with \(T/H^j\) at least its length, using the trivial bound when the interval exceeds T. For smaller intervals use the final depth and enlarge the bound by a constant depending on \(H,T_0\). This gives (3), with bounded T covered by the moving point alone. Transport of the finite atomic measure along the curves proves the last assertion of §1.

[es]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean
[mit]: https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html
[diag]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/DIAGONAL_FREQUENCIES.md
[rec]: https://itsdavis.com/solved-conjectures/results/erdos-1146-expansion/reciprocals/
