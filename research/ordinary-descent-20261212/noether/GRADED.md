# Ordered heights, finite cuts and automatic inverse cones

**PROPOSED.** Assume there is a positive integer whose shortcut trajectory escapes. The argument below applies at once to any nonempty union of escaping components, with an independent choice of the integer origin for each odd-step clock. No existence of such a component is asserted.

[PR227, Fixed ordinary minima on entire dyadic towers](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_c/FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md) already proves the single-component accumulation, closure, isolation and intersection identities. Here a right-gap argument gives the well-ordering, extends those identities to arbitrary unions with independent grade origins, and leads to finite cuts and a [grammar-size obstruction](GRADE_GRAMMAR.md). The normalized height and sparse crossing estimates in [PR229, Symbolic63Crossings](https://github.com/GettysburgResearch/collatz/blob/cc972f505ce06909c8179ea77178ea89b14a7e83/research/pursuit-20261211/symbolic/Symbolic63Crossings.md) are useful background. The conclusions here concern an exact order and accumulation structure after imposing a **lower bound on the grade**, finiteness of the cuts at **every** real threshold at that grade bound, and a description of the resulting portions by regular languages with exact leading counts. There is no effective bound here on the sizes of the roots of those languages.

## Statements

Write \(T(2x)=x,\ T(2x+1)=3x+2\). On odd positive integers write \(Sx=(3x+1)/2^{a(x)}\) with \(a(x)=v_2(3x+1)\). Throughout the statements \(x\) ranges over the **odd units** (odd integers prime to three) of the chosen escaping components. Use the grade \(g\) that rises by one at odd departures and stays fixed at even departures. Put
\[
 H_x=\lim_{n\to\infty}2^n3^{-Q_n(x)}T^nx,\qquad
 u_x=x/H_x,\qquad
 K_j=\{1\}\cup\{u_x:g(x)\ge j\}.
\]
Here \(Q_n\) counts odd departures in the first \(n\) steps. The grade can be any integer.

1. For each \(j\in\mathbb Z\), \(K_j\) is a **compact well-ordered** subset of \((0,1]\) in the usual order. It is already the closure of the single grade \(\{u_x:g(x)=j\}\). Its set of accumulation points is **exactly** \(K_{j+1}\), and \(\bigcap_{n\ge0} K_{j+n}=\{1\}\). Its order type is \(\omega^\omega+1\). On a single component the finite Cantor–Bendixson rank of each \(u_x\) in \(K_j\), starting at zero for isolated points, is \(g(x)-j\).

2. For every real \(t<1\), the cut
   \[
   C_{j,t}=\{x:g(x)\ge j,\ u_x\le t<u_{Sx}\}
   \]
   is **finite**. Every odd unit with \(g(x)\ge j,\ u_x\le t\) belongs to the disjoint union
   \[
   A_{j,t}=\bigsqcup_{y\in C_{j,t}}\ 
       \bigsqcup_{d=0}^{g(y)-j}\{x:S^dx=y\}.                 \tag{1}
   \]
   Conversely every positive odd unit in the right side belongs to the portion on the left. In particular for any fixed \(t\) all but finitely many crossings of \(t\) must lie **below any prescribed grade**.

3. The canonical binary words of \(A_{j,t}\) form a regular language. Its count through \(2^N\) is eventually a quasipolynomial in \(N\). For a nonempty portion put
   \[
     D=\max_{y\in C_{j,t}} (g(y)-j),\qquad
     M=\#\{y\in C_{j,t}:g(y)-j=D\}.
   \]
   For \(D>0\) the count through a general \(X\) is
   \[
     \frac{M}{3^D D!}(\log_2 X)^D+O_{j,t}((1+\log X)^{D-1}),       \tag{2}
   \]
   allowing dependence on the chosen components and grade origins. For \(D=0\) the count is eventually \(M\). For \(t\uparrow1\) with \(j\) fixed the degrees are unbounded.

The lower grade restriction is essential. The negative-grade current in [PR229, Symbolic63Defect](https://github.com/GettysburgResearch/collatz/blob/cc972f505ce06909c8179ea77178ea89b14a7e83/research/pursuit-20261211/symbolic/Symbolic63Defect.md) concerns a different limit, allowing grades to run down to \(-\infty\).

## 1. The real and arithmetic inputs

On a simple forward path the odd-step grade is well-defined by choosing a reference vertex and comparing odd counts up to a common future. A later common future adds the same amount to both counts. There is no cycle to make the grade ambiguous.

Here is an elementary version of the reciprocal tail input. On any simple path the number of distinct states \(x\le 2^m\) is \(O(2^{\rho m})\) for some absolute \(\rho<1\). The words of length \(m\) of their shortcut parities are distinct since such a word determines one initial residue modulo \(2^m\). To see this, the low bit is fixed and extending any legal prefix of length \(k\) by changing the input by \(2^k\) changes the \(k\)-step endpoint by \(3^{Q_k}\), which is odd. Hence \(\sum_x2^{Q_m(x)}\le3^m\). For \(Q_m(x)\le q\), the affine formula gives \(T^m x\le2\cdot 3^q\). Indeed the normalized initial term is at most \(3^q\) and the sum of the additive terms is at most \(\sum_{r=0}^{q-1}3^r\). All the \(m\)-step images are distinct by simplicity. Thus the count is at most \(2\cdot3^q+3^m2^{-q}\). Take \(q=\lfloor8m/13\rfloor\), using \(3^8<2^{13}\) and \(3^{13}<2^{21}\).

It follows by summing over octaves that
\[
 \sum_{\substack{v\text{ on the path}\\v>L}}\frac1v\ll L^{\rho-1}.
\]
In particular \(H_x=x\prod_{v\text{ odd on the path}}(1+1/(3v))\) exists, satisfies \(x<H_x\ll x\), and obeys
\[
 H_{Sx}=3H_x/2^{a(x)},\qquad
 u_{Sx}-u_x=\frac{1}{3H_x}=\frac{u_x}{3x}.                    \tag{3}
\]
Thus jumps of size at least any fixed positive number occur at only finitely many states. Also for each \(t<1\), all paths with \(u_x\le t\) visit a common bounded interval. Otherwise the reciprocal tail would make their products uniformly as close to one as desired. For odd starts one may take the visit to be odd, by descending the remaining even steps. The next odd state after an odd unit is again an odd unit. Since the bounded interval contains only finitely many eligible states, we have
\[
      \forall t<1\quad \exists J\in\mathbb Z\quad
                  g(x)\ge J\ \Longrightarrow\ u_x>t.          \tag{4}
\]
This works simultaneously for all the components, even if the grade origins were chosen with no uniform bound.

Each odd unit \(y\) has arbitrarily large odd unit parents \(x\) with \(Sx=y\). Indeed exactly two of the six classes of exponents \(a\bmod6\) give \(2^a y\bmod9\in\{4,7\}\). These are precisely the choices for a positive odd unit parent \((2^a y-1)/3\), with \(a\ge1\). They remain in the chosen component. By (3), their values approach \(u_y\) strictly from the left.

## 2. Right gaps and accumulation points

Fix \(t<1\). At a sufficiently high grade \(J\), all the values in \(K_J\) exceed \((t+1)/2\) by (4). We claim that for every \(j\) there is \(r>0\) with
\[
                         K_j\cap(t,t+r)=\varnothing.            \tag{5}
\]
Descend one grade at a time. If \(K_{k+1}\) has such a gap of length \(r\), and \(t<u_x<t+r/2\) with \(g(x)\ge k\), then \(u_{Sx}>t\) and belongs to \(K_{k+1}\). Consequently the jump at \(x\) is at least \(r/2\), which permits only finitely many possibilities for \(x\). Shrinking the interval gives the gap for \(K_k\). The infimum of any nonempty subset of \(K_j\) is now attained, since an unattained infimum below one would have arbitrarily close points on its right.

A two-sided version gives \(K_j'\subset K_{j+1}\). For \(t<1\) outside \(K_{j+1}\), start high as before. If all values in \(K_{k+1}\) are at distance at least \(r\) from \(t\), then values of \(K_k\) within \(r/2\) of \(t\) can only come from the finitely many jumps of size at least \(r/2\). For \(k>j\) this gives a neighborhood disjoint from \(K_k\), since \(t\) itself cannot occur. At \(k=j\) it gives a **punctured** neighborhood disjoint from \(K_j\). This suffices, and the cases \(t\ge1\) are immediate.

Conversely \(1\) is a limit from below along any forward path. At a value from grade at least \(j+1\), use the large parents of Section 1. This proves \(K_j'=K_{j+1}\) and closedness, hence compactness. Iterating the large-parent argument finitely many times with an arbitrarily small total loss gives the asserted closure of the single grade. The intersection identity follows from (4).

In a single component \(H_x=h2^{p(x)}3^{g(x)}\) with \(h>0\) fixed and integer \(p(x)\), by comparison to a common future. For odd units, equality \(u_x=u_y\) forces
\(x/y=2^{p(x)-p(y)}3^{g(x)-g(y)}\). The valuations at two and three force \(x=y\). Hence in that case the successive derivatives give the stated individual ranks.

For clarity, the order type follows without a classification of countable compact spaces. Every point in the \(n\)-th derived set with \(n\ge1\) is approached from the left by points of the \((n-1)\)-st derivative by (5). Inductively every left neighborhood of such a point has order type at least \(\omega^n\), by taking an increasing sequence of those points and using successive disjoint neighborhoods. Apply this to \(1\) for every \(n\). Conversely each compact initial segment below one has empty \(n\)-th derivative for some finite \(n\) by (4). A compact well-ordered set with empty \(n\)-th derivative has order type less than \(\omega^n\) for \(n\ge1\). For \(n=1\) it is finite. For the induction, its \((n-1)\)-st derivative is finite, and the intervals between those finitely many points can be exhausted from the left by a sequence of compact pieces with the \((n-1)\)-st derivative empty. Such pieces exist by (5), stopping short of the next exceptional point. Their order types are less than \(\omega^{n-1}\) by induction, so each interval has type at most \(\omega^{n-1}\). Adding finitely many such intervals and endpoints gives the claim. This proves the upper bound \(\omega^\omega\) strictly before the final point.

## 3. The finite cones

By (5) at grade \(j+1\), every successor value \(u_{Sx}>t\) of a crossing of grade at least \(j\) lies above \(t\) by some fixed positive amount. Thus the crossing jump is at least that large. Finiteness follows even when \(t\) itself is an accumulation point.

Starting in the portion \(A_{j,t}=\{x:g(x)\ge j,\ u_x\le t\}\), follow \(S\) to the unique last point at or below \(t\). Existence follows from (4), uniqueness from (3). This gives (1), since \(d\) inverse steps drop the grade by \(d\) and decrease the normalized value. Distinct depths or exit points cannot represent the same start.

Each fixed-depth inverse language is regular by induction on depth. Begin with a singleton. For each input word for an odd unit \(y\), append a positive number \(a\) of zeros, subtract one, divide exactly by three and keep only the odd units. The first operation is concatenation by a regular language. Subtraction by one and multiplication by three have finite carry automata when read from the low end, so exact inverse images and images of regular sets under these relations are regular. Explicitly one can read padded pairs of binary digits, updating the carry in \(3x+1=2^a y\) from the initial carry one by testing the output bit and retaining the quotient by two. The carry stays in \(\{0,1,2\}\). Project away the second tape, discard the high zero padding and reverse the words if necessary. Residue filters require only finitely many states. This proves regularity for each depth and the finite union.

For a root \(y\) and depth \(d\) count parent chains by their ordered positive gaps \(a_i\). For each previous choice there are exactly two available residues in the next block of six. Write \(a_i=6b_i+r_i\) with \(b_i\ge0,\ 1\le r_i\le6\). Every fixed vector of the \(b_i\) therefore gives exactly \(2^d\) different chains, and distinct chains give distinct starts by determinism. With \(L=\sum a_i\) each start satisfies
\[
                  2^L y/4^d\le x\le 2^L y/3^d,
\]
using \(2^{a_i} y_i\ge4\) at a legal inverse step from \(y_i\). If \(N=\log_2 X\), the resulting count lies between
\[
 2^d { \left\lfloor (N-\log_2 y+d\log_2 3)/6\right\rfloor \choose d}
 \quad\text{and}\quad
 2^d {\left\lfloor (N-\log_2 y+d)/6\right\rfloor+d\choose d},       \tag{6}
\]
with a zero binomial when the upper index is too small. The lower estimate allows all vectors with \(6\sum b_i+6d\le N-\log_2 y+d\log_2 3\). The upper one requires \(6\sum b_i+d\le N-\log_2 y+2d\). Counting nonnegative vectors by their sum gives (6). Formula (2) follows. As \(t\) tends up to one, the portion includes arbitrarily high grades along any forward path. Thus its maximal depth tends to infinity.

Finally a deterministic finite automaton for this language, trimmed to vertices on accepting paths, has only simple cycles as its cyclic strongly connected components. Two internal outgoing edges at a vertex would give distinguishable return words with different first digits, each repeatable to the same length. Arbitrary concatenations between fixed entrance and exit words would violate polynomial growth. Thus each accepting path has one of finitely many fixed routes between components, with arbitrary nonnegative numbers of full turns on the cycles encountered. For each route the generating function by word length is a monomial divided by a product of factors \(1-z^\ell\), one per such cycle. Summing the routes and multiplying by \(1/(1-z)\) gives the counts through length \(N\). Replacing all exponents in the denominators by a common multiple with polynomial numerators proves eventual quasipolynomial behavior. For positive odd integers, length at most \(N\) counts exactly through \(2^N\) when \(N\ge1\).

## 4. Boundary of the argument and replay

If the portion contains any point of grade \(j\), it also has arbitrarily large incoming parents of grade \(j-1\). Assigning the same small rank to everything outside the portion would therefore spoil monotonicity at those inputs. Keeping \(j\) fixed and letting \(t\) approach one gives a growing union of regular languages with no common finite-state bound from this proof. In fact (2) implies that every nonempty grade tail through \(u<1\) has growth faster than every fixed power of \(\log X\) in its count through \(X\), by taking \(t<1\) sufficiently close to one and then sending \(X\) to infinity. No exclusion of a positive escape or a finite cycle follows.

[GradedCut.lean](GradedCut.lean) checks right gaps, well-ordering, the finite cut, both accumulation and closure identities in explicit \(\epsilon\) form, and the intersection identity. [GradedWalk.lean](GradedWalk.lean) checks the passage from data for a positive odd unit system to these hypotheses, including large unit parents and the deduction of (4) from visits to bounded intervals. [GradedCones.lean](GradedCones.lean) checks the decomposition into finite bounded-depth cones and uniqueness of the exit. The existence of the heights, reciprocal estimates, grade assignment, order-type calculation, automata and enumeration arguments are written proofs. No formal conclusion about actual escape is claimed. With Lean and Mathlib v4.36 on the search path, run `python -B replay.py` here. [check_graded.py](check_graded.py) independently compares inverse cones with forward evaluation through \(2^{18}\) at six ordinary target roots and depths zero through four, then checks (6) at 1,050 dyadic cutoffs. The tests do not require an escaping target.
