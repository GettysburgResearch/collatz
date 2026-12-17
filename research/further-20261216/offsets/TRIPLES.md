# A product of any three prefix offsets stays far from a square

**PROPOSED, written deduction.** Use the [odd map and offset notation](CLASSES.md). Assume the first, bounded-degree assertion in [VojtaBothDegrees](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean), in its rational-point case, and the arithmetic inputs to [Distance](DISTANCE.md) and [Private](PRIVATE.md). We give the geometric argument in standard height language. This is not a formal verification of its translation into the external definitions. Logs are binary.

For each fixed positive odd integer X there is \(\eta_X>0\) such that, for all sufficiently large N,
\[
   \boxed{\qquad
   \log \operatorname{sf}\!\left(\prod_{i\in I}C_i\right)\ge\eta_X N
   \quad\text{if}\quad
   \max I=N,\quad I\subset\mathbb Z_{>0},\quad 1\le |I|\le3 .
   \qquad}                                                     \tag{1}
\]
Here \(\operatorname{sf}\) is the product of primes of odd valuation. The dates need not be consecutive, generic or comparable. In particular even after discarding primes of total log weight \(o(N)\), no nonempty product of at most three distinct late offsets is a square. The argument below concerns the squarefree part.

## 1. Setup and scope of the geometric input

Write \(\gamma=\log 3\), \(h\) for absolute projective log height, \(h(t)=h(1:t)\), and put
\[
       z_i=\frac{2^{A_i}x_i}{3^i}=X+\frac{C_i}{3^i}.
\]
One offset is covered by [Classes](CLASSES.md) and two by [Distance](DISTANCE.md). For an eventually periodic orbit, [Private §2](PRIVATE.md) already proves (1), even with any fixed number of dates. Thus we only need a path of distinct positive odd integers. On this path, uniformly for \(1\le i\le N\),
\[
 \begin{split}
 &0<\log(z_i/X)\le (\log e)(1+\ln N)/3,\qquad
 h(z_i)=\gamma i+O_X(\log N),\\
 &\log C_i=\gamma i+O_X(\log N),\qquad
 v_2(z_i)=A_i\ge i,\quad v_3(z_i)=-i .                           \tag{2}
 \end{split}
\]
Use the same harmonic sum as in Private, \(3\nmid x_i\), and \(C_i\ge3^{i-1}\).

Suppose (1) fails along triples \(i<j<N\), with log squarefree part \(o(N)\). We may assume \(i\gg N\), since otherwise along a subsequence \(\log C_i=o(N)\) and the remaining pair contradicts Distance. Here we use
\(\operatorname{sf}(u)\le\operatorname{sf}(uv)\operatorname{sf}(v)\) for positive integers. Pass to a sequence generic in its smallest irreducible algebraic locus over \(\mathbb Q\), by minimizing dimension among closed sets containing infinitely many terms. Thus every fixed proper subvariety of this locus contains only finitely many terms. The same holds on the closure of a projection and on a birational lift. Dense rational points ensure geometric irreducibility in characteristic zero.

On any of the fixed smooth projective varieties below, for a reduced normal crossings boundary D, use
\[
                  h_{K+D}\le N_D^{(1)}+o(N).                    \tag{3}
\]
Indeed the chosen big height is \(O(N)\), and for each fixed positive error the exceptional set is eventually avoided. The ground and point fields are rational, so the discriminant term is zero. We omit a fixed finite set of places including \(2,3,\infty\) and primes of bad reduction. Outside these places the truncated count charges \(\log p\) once when the reduction hits the boundary. Enlarging this fixed finite set changes the truncated count by \(O(1)\).

## 2. When the last two coordinates are generic in the plane

The following bound is also useful on its own. For **any fixed number** of dates \(i_1<\dots<i_r=N\) whose z-coordinates are generic in the full product, set \(P=\prod C_{i_a}\). Then
\[
            \log(P/\operatorname{rad} P)\le(\gamma-1)N+o(N).     \tag{4}
\]
No requirement on local minima or return heights is needed.

Here we use the forest argument of [PR 244, Forest §§1–2](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/orbit/FOREST.md). For clarity, on \((\mathbb P^1)^r\) resolve the boundary consisting of coordinates at \(0,X,\infty\) and all diagonals. Choose a projective resolution with reduced inverse boundary D normal crossing, unchanged on its open complement. The pullback of the product polarization is big and has height \(O(N)\). Use two roots with values 0 and X. An edge from coordinate \(y_i\) to a root or to another coordinate has difference f of their values. On the resolution, the wedges of \(df/f\) for forests rooted at these two roots are sections of \(K+D\), since f is locally a boundary monomial times a unit. Relative to the standard volume form the coefficient is \(\pm\prod f^{-1}\), by triangularity. The projective height of the section values is at most \(h_{K+D}+O(1)\), also with base points, by multiplying by generators of a sufficiently ample bundle and subtracting its height.

At \(p>3\) all values are integral. The maximum order sum of a forest is at least \(v_p(P)\) by the star at X. Whenever any boundary contact occurs it is at least one, since any single contact edge extends to a forest. Thus after subtracting the truncated count we retain at least \(\log(P/\operatorname{rad}P)-O(1)\) over these places. At 2 and 3 use the star at 0 and at infinity use the increasing path from 0 through the selected dates. Equation (3) gives
\[
 \log(P/\operatorname{rad}P)
 \le \log x_N+\sum_{u<v\ {\rm consecutive}}
         \log\frac{x_u(z_v-z_u)}{z_v}+o(N).
\]
The consecutive pairs here are in the selected list. With \(F=C_{u,v}\) as in [Distance (3)](DISTANCE.md), we have
\[
    \frac{x_u(z_v-z_u)}{z_v}
       =\frac{x_u F}{3^{v-u}x_u+F}
       < F/3^{v-u} < 2^{A_v-A_u-(v-u)}.
\]
The **whole sum telescopes**, leaving at most
\(\log x_N+A_N-N=\gamma N-N+\log z_N\), which proves (4). In particular a prime occurring exactly once in P and dividing \(C_N\) carries, together with all such primes, at least \((2-\gamma)N-o(N)\) bits of log weight: repeated primes in P cost at most twice the left side of (4) in full log weight, while \(\log C_N=\gamma N+O(\log N)\).

Apply (4) just to \(j,N\) if that pair is generic in the plane. Then
\[
 \log\operatorname{sf}(C_j C_N)
    \ge\log(C_j C_N)-2\log\frac{C_j C_N}{\operatorname{rad}(C_j C_N)}
    \ge\gamma j+(2-\gamma)N-o(N).
\]
Multiplication by \(C_i\) can remove at most \(\gamma i+O_X(\log N)\). This excludes the proposed failure.

## 3. Integral points on an exceptional curve

We record precisely the parameter forced by (3). Suppose a list containing \(z_N\) and one or both of \(z_i,z_j\) is generic on an irreducible curve. After taking a subsequence, all coordinates in the list are
\[
                         z_u=P_u(t),\qquad P_u\in\mathbb Q[T],
              \quad P_u(0)=0.                                   \tag{5}
\]
The parameter t is rational and integral outside a fixed finite set S. With \(b=\deg P_N\), putting \(H=h(t)\), we have
\[
                 H=\gamma N/b+O_X(\log N),\qquad
                 v_2(t)\ge N/b-O(1).                            \tag{6}
\]
Here and below the polynomials are fixed along the subsequence.

To prove this, take the smooth projective normalization. Let B be the reduced union of all poles of the coordinates, of degree d. The points lift outside finitely many exceptions. The count at B away from S is zero, by integrality of the coordinates. More explicitly each coordinate defines a morphism to the projective line, and after excluding finitely many primes the reduced union of the inverse images of infinity has this same support on the model. Choose the pullback by \(z_N\) of the degree-one polarization as the big height. It tends to infinity and is \(\asymp N\). Equation (3) forces \(2g-2+d\le0\), by positivity of heights for positive-degree divisors relative to this ample height. Thus \(g=0\) and \(d\le2\). Rational points identify the curve with \(\mathbb P^1\).

In a rational parameter \(t'\), the function giving \(z_N\) has degree b, so \(h(t')=h(z_N)/b+O(1)\). After passing to a subsequence in the compact 2-adic projective line, the parameters converge to a common zero of all the coordinate functions by (2), hence outside B. Let E be the reduced preimage of zero for \(z_N\) with every point of B removed. The 2-adic local height at E is at least \(A_N/b-O(1)\), since the pullback divisor has multiplicities at most b. The truncated count for \(B+E\) is at most
\[
               (\deg E)h(t')-A_N/b+O(1).
\]
Indeed the poles have no count, and for E use its full height less its proximity at two, with the other omitted local heights bounded below. For \(d=2\) this contradicts (3). Hence there is a single rational pole. Moving it to infinity makes the coordinates polynomials and the rational parameter integral outside fixed S (for example by the leading coefficient test on \(P_N\)).

Pass to a convergent subsequence of parameters in \(\mathbb P^1(\mathbb Q_2)\). Its limit is a common finite zero \(\tau\) of all the coordinate polynomials by (2). Let m be the multiplicity at this zero of \(P_N\). The same calculation for \(B+E\) now gives
\[
             A_N/m\le h(t')+o(N)
\]
because \(v_2(t'-\tau)=A_N/m+O(1)\) and E is reduced. Thus \(m\ge b/\gamma>b/2\). The root is rational, since otherwise a distinct conjugate would have the same multiplicity. Translating it to zero gives (5)–(6), allowing a further fixed enlargement of S. This argument uses the large 2-adic order in addition to integrality.

## 4. Counting the factors left after deleting squares

Suppose \(z_j,z_N\) are on a curve. There are two cases. If the full triple is on a curve, apply §3 to all three. Otherwise apply §3 to the last pair and keep \(y=z_i\) as an independent variable. In the latter case \((t,y)\) is generic on the product of two lines. Use \(e=0\) in the curve case and \(e=1\) in the product case, and let J denote the parametrized dates.

Factor over \(\mathbb Q\)
\[
       \prod_{u\in J}(P_u(T)-X)=c F(T)G(T)^2
\]
with \(c\ne0\), F squarefree of degree f and \(F(0)\ne0\). **For the full triple we have \(f\ge1\).** The value at zero is \(-X^3<0\), whereas every sampled value is strictly positive. A constant times a polynomial square cannot change sign. For a parametrized pair we allow \(f=0\).

Use points \(0,\infty\) and the zeros of F on the t-line. In the product case add the three points \(0,\infty,X\) in the second coordinate, taking inverse images of both lists. This is a reduced normal crossings divisor with
\[
                h_{K+D}=fH+e\,h(z_i)+O(1).
\]
The terms at infinity have no count. The t-zero contributes at most \(H-N/b+O(1)\) by (6), and the y-zero contributes at most \(h(z_i)-i+O(1)\) when present. The other contacts outside S are primes dividing
\[
                          F(t)(z_i-X)^e .
\]
These count with multiplicity truncated at one across the entire divisor. Their total log weight is at most
\[
                 \tfrac12(fH+e\,h(z_i))+o(N).
\]
Indeed the sum of valuations with multiplicity times log prime is at most \(fH+e\,h(z_i)+O(1)\), by integrality away from S and the usual height bound. At primes outside S the parity is that of \(C_i C_j C_N\), by the displayed factorization and \(C_u=3^u(z_u-X)\). The odd-valuation corrections thus cost \(o(N)\) by the assumed failure. Combining with (3) yields
\[
            \tfrac12(fH+e\,h(z_i))
                \le (\gamma-1)(N/b+e i)+o(N).                   \tag{7}
\]
If \(f\ge1\), (7) is impossible since \(\gamma/2>\gamma-1\). For \(f=0\) we are in the product case, and the t-line can simply be dropped. The parametrized pair contributes even valuations away from S, so \(\log\operatorname{sf}(C_i)=o(N)\), contradicting [Classes](CLASSES.md) and \(i\gg N\). This proves (1).

**Limit.** The same sign argument works for any fixed odd number of dates tending to infinity whose coordinates lie together on a curve. With four or more dates, higher-dimensional exceptional loci need additional analysis. Even independence of every finite set of offset classes would still need a separate dynamical argument forcing a multiplicative relation on a nonconvergent orbit.
