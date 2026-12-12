# Exactly which absorption patterns occur, and how many shifts give them?

**PROPOSED written results.** This answers a converse question for
[CROSSOVER](../grid/CROSSOVER.md) and [ABSORPTION](../grid/ABSORPTION.md).
The arithmetic classification and counting in §§1–5 use the classical
rational S-adic Subspace Theorem and Poisson summation. The application
in §6 also uses G14 of ABSORPTION with its stated inputs. These results
do not require the December 11 preprint.

## 1. Two tests and the exponential count

Use the shortcut map \(T(2u)=u,\ T(2u+1)=3u+2\). For binary Haar
x compare x and \(x+2^a g\) with g an odd positive integer. Write
\(b_*=\lfloor a/2\rfloor,\ \gamma=\log_2 3\). Consider k steps after
the initial a shared parities, with \(k\to\infty,\ b_*/k\to\infty\).
All arithmetic assertions below hold along any such sequence.

For each \(q\ge0\) integral and signed integer u prime to six, put
\[
 Q=(q-b_*)/k,\qquad r=k^{-1}\log_2 |u|,\qquad
 p=\min(1,k^{-1}v_2(g3^q-u)).
\]
Use \(v_2(0)=+\infty\). Retain the triples with \(r<p\).
The resulting list \(\mu_k(g)\) depends only on g modulo \(2^k\).
As in CROSSOVER §1 use local convergence of lists on
\(\mathcal D=\{(Q,r,p):Q\in\mathbb R,\ 0\le r<p\le1\}\), i.e.
vague convergence of their counting measures, tested against continuous
functions of compact support. Triples can escape to infinity in Q
or disappear at \(r=p\).

For each proposed limiting triple i let
\[
 \alpha_i=r_i-\gamma Q_i,\qquad \beta_i=\gamma Q_i,\qquad
 d_i=p_i-r_i .
\]
In coordinates \(t,\ h=\gamma(z+t/2)\) its open triangle is
\[
            t<p_i,\qquad h>\beta_i,\qquad t-h>\alpha_i .
\]
Thus \(d_i\) is its height. For any nonempty finite sublist I write
\(P(I)=\max_{i\in I}p_i\).

**Realization theorem.** A finite or countable list \(\mu\) on
\(\mathcal D\) is a limit of \(\mu_k(g_k)\) for some odd shifts if and
only if every nonempty finite sublist satisfies both inequalities
\[
 \boxed{\quad
 \sum_{i\in I} d_i\le P(I),\qquad
 \sum_{i\in I} d_i\le
   P(I)-\min_{i\in I}\alpha_i-\min_{i\in I}\beta_i .
 \quad}                                                        \tag{1}
\]
Call these lists admissible. The second bound is the height of
the smallest triangle of this orientation containing the sublist.
For two triangles with overlapping time interiors and
\(\beta_i\le\beta_j\), it forces
\(\min(p_i,p_j)\le r_i+\beta_j-\beta_i\). Indeed the two minima
cannot both be attained at i in this case. Thus interiors are
disjoint, and repetitions are excluded.

The second test can fail even if interiors are disjoint and the
cumulative bound of CROSSOVER holds. Take triples
\[
       (0,1/2,3/4),\qquad (0,3/4,1),\qquad
       (1/(4\gamma),3/4,1).
\]
Their total height \(3/4\) exceeds their enclosing height \(1/2\).

**Counting theorem.** Set \(M(\mu)=\sum_i d_i\) for admissible lists
and \(M(\mu)=+\infty\) otherwise. For a uniformly random odd g modulo
\(2^k\) there is a large deviation principle with base-two logarithms.
For closed F and open U in the space of locally finite lists,
\[
 \begin{split}
  \limsup_k k^{-1}\log_2\Pr(\mu_k(g)\in F)
       &\le-\inf_{\mu\in F} M(\mu),\\
  \liminf_k k^{-1}\log_2\Pr(\mu_k(g)\in U)
       &\ge-\inf_{\mu\in U} M(\mu).
 \end{split}                                                   \tag{2}
\]
In particular any admissible list can be approached by families
of \(2^{(1-M(\mu)+o(1))k}\) distinct odd residues, with convergence
for **every** selection from the families. This exponent is optimal.
The empty list has cost zero.

## 2. Necessity

We record the compactness used below. On each compact subset of
\(\mathcal D\) the number of triples is uniformly bounded. As in
CROSSOVER §1, two actual triangles cannot overlap with slacks
larger than \(3/k\) in its coordinates (3). With j nearest to
\(b_*+k(z+t/2)\), each would give \(j\ge q\) and a signed
\(u3^{j-q}\) of size less than \(2^{kt-2}\) congruent to \(g3^j\)
modulo \(2^{\lfloor kt\rfloor}\). Equality forces identical q
by ternary order and then identical u. Shrunk triangles of height
bounded below have area bounded below for large k. This gives
the local bound, and diagonal extraction gives subsequential limits
with disjoint interiors. Every finite sublist of a limit is
approximated simultaneously. These statements also follow from
the corresponding compactness criterion for point measures on the
locally compact second countable space \(\mathcal D\).

The first bound of (1) is CROSSOVER §2 applied at \(t=P(I)\).
Its proof only needs \(b_*/k\to\infty\) here. We prove the second
by keeping the common additive direction in that argument.
The singleton case is immediate. Fix a finite list of at least two
indices and approximating actual triples, suppressing their dependence
on k. Write
\[
          q_*=\min_i q_i,\qquad Y_i=3^{q_*-q_i}u_i .
\]
Choose a rational subspace W of least possible dimension R containing
the all-ones direction and containing \(Y=(Y_i)\) along an infinite
subsequence. Pass to it. The coordinates of Y are pairwise distinct
by normalization at three, so \(R\ge2\). In the quotient of W by
the all-ones direction the projected vectors cannot lie infinitely
often in any fixed proper rational subspace.

Here and below we use the following consequence of the rational
S-adic Subspace Theorem at infinity, two and three. In fixed rational
coordinates, take vectors integral outside these places, with common
denominators supported at two and three and with both cleared
coordinates and clearing factors of size \(2^{O(k)}\). If no fixed
proper rational subspace contains infinitely many of the vectors,
the product of absolute values of any fixed basis of forms at each
place, taken over the three places, cannot be \(\le2^{-\epsilon k}\)
infinitely often for fixed \(\epsilon>0\). Clearing by a common S-unit
preserves the product and division by a common integer gcd can only
decrease it. Primitive heights are at most \(2^{O(k)}\), so the stated
implication follows from the theorem, with bounded primitive height
giving only finitely many lines. In dimension one use the product
formula for the nonzero scalar, with the fixed forms contributing
only a constant.

Call an R-element basis of coordinate forms on W a basis B.
For any such basis, the \(R-1\) differences from a single chosen
anchor in B form a basis on the quotient. Fix one such coordinate
system there. Denominators can be cleared by
\(3^{\max q_i-q_*}\), which has size \(2^{O(k)}\) since all Q
are bounded. At each place use its own choice of B and anchor.

* At infinity minimize the sum of \(\alpha_i\) on B and include
  an anchor attaining the overall minimum \(\alpha_i\).
* At three do the same with \(\beta_i\).
* At two maximize the sum of \(p_i\) and take an anchor attaining
  the overall maximum \(p_i\).

Greedy basis selection gives these choices since all coordinate
forms are nonzero. At infinity and three the normalized base-two
logarithms of \(|Y_i|_v\) approach \(\alpha_i,\beta_i\) up to
opposite common offsets \(\pm\min_i\beta_i\). Thus differences
from the anchor have upper bounds given by the other coordinate,
up to the common offset and \(o(1)\) in the normalized logarithm.
At two all \(Y_i\) agree with \(g3^{q_*}\) to their respective
precisions, so the difference for i has order at least
\(kp_i-o(k)\). Applying the theorem on the quotient yields
\[
 \max_B\sum_{i\in B}p_i-P(I)
 \ \le\ \min_B\sum_{i\in B}\alpha_i-\min_I\alpha_i
      +\min_B\sum_{i\in B}\beta_i-\min_I\beta_i
 \ \le\ \min_B\sum_{i\in B}r_i-\min_I\alpha_i-\min_I\beta_i .
                                                               \tag{3}
\]

For completeness, the passage from bases to all indices still works
on W. For almost every s, put
\(L_s=\{i:p_i>s\},\ H_s=\{i:r_i>s\}\).
The coordinate forms on \(L_s\setminus H_s\) are independent.
Their active triangles have distinct left edges \(\beta_i\)
by disjointness, so the ternary orders of their values on Y
are separated by \(\gg k\). A fixed rational relation would
have a unique term of minimum ternary order. Consequently relations
supported in \(L_s\) project injectively onto their coefficients
in \(H_s\). The dimension of the projection of all relations
there is \(|H_s|-R+\operatorname{rk}(H_s^c)\), with ranks on W.
Hence
\[
 |L_s|-\operatorname{rk}(L_s)\le |H_s|-R+\operatorname{rk}(H_s^c).
\]
Integrate on \([0,1]\). Greedy bases by decreasing \(p_i\) and
increasing \(r_i\) respectively have \(\operatorname{rk}(L_s)\)
members in \(L_s\) and \(R-\operatorname{rk}(H_s^c)\) in \(H_s\).
This gives
\[
  \sum_i p_i-\max_B\sum_{i\in B}p_i
       \le \sum_i r_i-\min_B\sum_{i\in B}r_i .
\]
Combining with (3) proves the second bound of (1).

## 3. The lattice for strict finite lists

Call a finite list strict if every first bound in (1) is strict,
and every second bound with at least two indices is strict.
In particular every \(r_i>0\). In any finite admissible list
one can raise all \(r_i\) by the same sufficiently small positive
amount to get a strict list. For a sublist of size m the left
sides fall by m times this amount and the second right side
falls by just the amount itself.

Fix a nonempty strict list of n triples. Take integers \(q_i,h_i\)
with \(q_i\ge0,\ 1\le h_i\le k\) and
\[
         (q_i-b_*)/k\to Q_i,\qquad h_i/k\to p_i .
\]
Here \(h_i\) denotes a binary precision. Put \(H=\max_i h_i\)
and \(P=\max_i p_i\). Form
\[
 \Lambda=\left\{u\in\mathbb Z^n:
       u_i\equiv3^{q_i}g\bmod 2^{h_i}\ \text{for some common integer }g
            \right\},\qquad D=\operatorname{diag}(2^{-kr_i}).
\]
The covolume of \(D\Lambda\) is
\[
         2^{\sum h_i-H-k\sum r_i}
             =2^{k(\sum d_i-P)+o(k)},                             \tag{4}
\]
since the common g gives an injective image of residues modulo
\(2^H\) in the product of residue groups.

**Dual bound.** The shortest nonzero vector of \((D\Lambda)^*\)
has length tending to infinity. Otherwise along a subsequence
there are integers \(a_i\), with a fixed nonempty support I, such
that
\[
  |a_i|\ll 2^{h_i-kr_i}, \qquad
  \sum_{i\in I}a_i 2^{-h_i}3^{q_i}\in\mathbb Z .
\]
Indeed \(\Lambda\) is generated by the vectors \(2^{h_i}e_i\)
and \((3^{q_i})_i\), giving this description of bounded dual
vectors. Put \(q_*=\min_{i\in I}q_i,\ \beta_*=\min_{i\in I}\beta_i\)
and
\[
                Z_i=a_i 2^{-h_i}3^{q_i-q_*}\quad(i\in I).
\]
Then \(\sum Z_i\) is integral, since it is dyadic and becomes
integral upon multiplication by an odd number. Clearing by \(2^H\)
gives integer coordinates of size \(2^{O(k)}\).
Upper bounds for \(k^{-1}\log_2 |Z_i|_v\) up to \(o(1)\) are
\[
  \begin{array}{c|ccc}
        v&2&\infty&3\\ \hline
          &p_i&-\alpha_i-\beta_*&-\beta_i+\beta_*
  \end{array} .                                                   \tag{5}
\]

If there is no fixed nonzero rational relation on these coordinates
along an infinite subsequence, use all coordinates at infinity and
three. At two replace the coordinate of largest \(p_i\) by
\(\sum Z_i\), which has binary absolute value at most one.
By (5) the normalized logarithm of the product is at most
\(\sum_{i\in I}d_i-P(I)+o(1)\), strictly negative in the limit.
This contradicts the Subspace Theorem in the form used above.

Otherwise take a smallest sublist J with a fixed nonzero rational
relation on an infinite subsequence, and pass to it. Every
coefficient is nonzero and \(|J|\ge2\). On the corresponding
hyperplane any \(|J|-1\) coordinates give a basis, and there
is no further fixed relation on an infinite subsequence by
minimality. Indeed a second independent relation would allow
elimination of a coordinate. At two omit an index maximizing p,
at infinity one minimizing \(\alpha\), and at three one minimizing
\(\beta\), all on J. The normalized logarithm is at most
\[
   \sum_{i\in J}d_i-P(J)+\min_J\alpha_i+\min_J\beta_i+o(1).
\]
Now strictness of the **second** test gives the contradiction
on this hyperplane. This proves the dual bound.

## 4. Counting boxes and capturing finite sublists

For any fixed nonnegative smooth compactly supported function f
on \(\mathbb R^n\) of positive integral, Poisson summation gives
\[
       \sum_{x\in t+L} f(x)
          =\frac{\int f+o(1)}{\operatorname{covol}(L)}             \tag{6}
\]
uniformly in t for \(L=D\Lambda\) or \(6D\Lambda\).
Indeed the minimum dual length tends to infinity for both.
If this length is R then the dual shell of radii \(jR,(j+1)R\)
has \(O_n((j+2)^n)\) points by packing balls of radius \(R/2\).
Rapid Fourier decay makes the sum away from zero \(o(1)\).

For the upper count, allow \(|u_i|\le C2^{kr_i}\) for fixed C.
A smooth majorant of the scaled box, (4) and (6) bound the number
of lattice vectors by \(2^{k(P-\sum d_i)+o(k)}\).
Each determines g modulo \(2^H\), so at most
\[
                      2^{k(1-\sum d_i)+o(k)}                      \tag{7}
\]
residues modulo \(2^k\) work.

For the matching lower count use \(1<2^{-kr_i}u_i<2\) and the
coset
\[
                 u\in (3^{q_i}+2^{h_i})_i+6\Lambda .
\]
A smooth minorant of the open scaled box in (6) gives at least
\(2^{k(P-\sum d_i)+o(k)}\) points. Here \(q_i\ge1\) for large k.
Every coordinate is odd and prime to three. The corresponding
common g can be taken odd with
\(v_2(g3^{q_i}-u_i)=h_i\) for all i by the coset formula.
When \(H<k\), keep all lifts modulo \(2^k\) fixing g modulo
\(2^{H+1}\). When \(H=k\), retain the residue modulo \(2^k\),
which preserves the capped precisions. Different vectors cannot
give the same residue because \(2^{kr_i+1}<2^{h_i}\) for large k.
Thus (7) also gives the lower exponent for actual triples
converging to the prescribed strict list. Its triples are distinct,
so the corresponding labels in the actual lists are distinct for
large k. For the empty list the same exponent one is immediate.

**Upper count for arbitrary finite captures.** Suppose every
member of a family of shifts has distinct labeled actual triples
converging to a given finite list, uniformly over the family.
Then the upper bound (7) still holds. The targets are admissible
by §2 if the family is nonempty infinitely often. For each
member choose the labels. The integers \(q_i,h_i\) of these
labels have only \(O(k^{2n})\) joint possibilities, since the Q
are bounded and \(h_i\) is the capped precision. Pick the largest
class. Raise each limiting \(r_i\) by an arbitrarily small fixed
amount \(\epsilon>0\), making a strict target. Apply the upper box
bound there along the selected classes, as their coordinates are
eventually below the enlarged sizes. The loss in the exponent
is at most \(n\epsilon\). Let \(\epsilon\downarrow0\).

## 5. Completion of the proof

By the local bounds in §2 the closure of all the actual lists
is compact in the vague topology. Any limit along \(k\to\infty\)
is admissible. Admissibility is closed under list convergence
by the finite tests. Admissible lists themselves form a compact
set, since \(\sum_i d_i\le1\) bounds their counts on compact
windows. The cost M is lower semicontinuous there by considering
finite sublists, hence is a good rate function on the full space.

For the upper bound in (2) fix a list in F and a finite sublist
of it. On a sufficiently small neighborhood the upper count
exponent is at most one minus the sublist's total height plus
any prescribed positive error. Otherwise shrinking neighborhoods
would give a sequence violating the upper count for finite captures.
A nonadmissible list has a neighborhood containing no actual
lists for sufficiently large k. Take a finite subcover of F
intersected with the compact closure above, choosing finite sublists
to approximate M. Dividing by \(2^{k-1}\) gives the closed upper
bound, including the case of no admissible list in F.

For the lower bound first take a strict finite target \(\nu\in U\).
Use the lower box construction with
\(q_i=b_*+\lfloor kQ_i\rfloor,\ h_i=\lfloor kp_i\rfloor\).
All the designated labels converge uniformly. We must exclude
unexpected extra triangles. Among constructed shifts whose lists
are outside U, each must have an **additional** triangle with
\[
                   |Q|\le C,\qquad p-r\ge\delta
\]
for some fixed \(C<\infty,\ \delta>0\) and all sufficiently
large k. Otherwise one could take a subsequence with no
additional triangles on exhausting compact windows, so that
the lists converge to \(\nu\), a contradiction.

Select such an extra label for each offending shift. There are
only polynomially many choices for its q, capped precision and
\(\lfloor\log_2 |u|\rfloor\). Take a largest class, and pass to
a subsequence where the extra triple converges, starting from
a subsequence attaining the upper count exponent. Apply the
upper count for finite captures including this extra triple.
The exponent is at most \(1-M(\nu)-\delta\), strictly smaller
than that of the constructed family. Discarding these shifts
therefore leaves the same lower exponent in U. This argument
also applies to the empty target.

Finally every admissible \(\mu\in U\) can be approximated in U
by strict finite lists with cost at most \(M(\mu)\), by taking
finite truncations and slightly raising the r's. This proves
the open lower bound. Taking a sequence of shrinking neighborhoods
and letting their index increase sufficiently slowly gives
families converging to \(\mu\) at exponent \(1-M(\mu)\), with
the reverse bound by finite captures. This proves both the
realization and counting assertions.

## 6. Consequence for the joint process

Assume now \(k/\sqrt a\to c\in(0,\infty)\). For each g take the
law, over binary Haar x, of the centered and scaled common grade,
the two interpolated released count processes in ABSORPTION (1),
and the interpolated disagreement clock divided by k. Use weak
convergence of probability laws on the resulting product of
real and continuous path spaces. By G14, convergence of the
lists forces convergence of these laws to the Brownian construction
there, denoted \(\mathcal B_c(\mu)\). Thus (1) gives the exact
range of possible subsequential laws.

**The law identifies the list.** Write L for the limiting clock and
\(J(t)=t-2L(t)\). Conditional on the limiting common grade \(Z=z\),
the mean of \(dJ\) has positive density precisely in the vertical
sections of the triangles, up to time-null sets. Indeed, almost surely
there are only finitely many active intervals at z by G14. At each
interior date of one of them, a Brownian motion starting from any
finite value at the left endpoint has positive probability of hitting
zero by that date. In the construction it then stays frozen. Outside
these intervals there is no freezing. Since the density of Z is
strictly positive, the law determines the triangle union up to
planar null sets.

In the coordinates \(t,h\) of §1 this union determines the list.
The distributional gradient of its indicator is the sum of the
oriented edge measures, by disjoint interiors and absolute
summability of the perimeters, which are constant multiples of
the heights. Parallel edges have the same orientation, and
nonparallel edges intersect in at most countably many points
over all pairs. Thus no edge length cancels. If two such unions
agree almost everywhere, the interior of any triangle in one
list contains no edge segment from the other, since the gradient
there is zero. Consequently two triangles from opposite lists
with overlapping interiors must coincide. Otherwise the boundary
of one would enter the interior of the other. Each triangle
overlaps some triangle of the opposite list by equality of areas
on its interior. This proves injectivity.

For a uniformly random odd shift the **law conditional on the shift**
is itself a random element of this space of laws. It satisfies (2)
with rate at a law \(\rho\) given by
\[
          \begin{cases}
             M(\mu)&\rho=\mathcal B_c(\mu)\text{ for an admissible }\mu,\\
             +\infty&\text{otherwise}.
          \end{cases}
\]
Indeed the map on admissible lists is continuous by realization,
G14 and a diagonal argument. For a convergent sequence of admissible
lists choose one realizing experiment per list at increasing k,
approximating both that list and its limiting law to vanishing
error. Apply G14 to the diagonal. For an open set of laws containing
\(\mathcal B_c(\mu)\), G14 puts all experiments from some neighborhood
of \(\mu\) there for sufficiently large k. For a closed set, every
limiting list of experiments with laws in the set belongs to the
compact inverse image under \(\mathcal B_c\). Apply (2) to shrinking
closed neighborhoods of that inverse image, using compactness and
lower semicontinuity. The empty inverse image gives eventual absence.

These are changing positive ordinary shifts, selected before drawing
the Haar input. The construction gives no control of the count paths
of a prescribed ordinary start and no all-time descent conclusion.
