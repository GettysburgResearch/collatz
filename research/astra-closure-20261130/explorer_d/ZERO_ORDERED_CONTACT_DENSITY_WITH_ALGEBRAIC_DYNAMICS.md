# Escaping integer trajectories have zero ordered contact density with algebraic dynamical sequences

**Written theorem.** Let \(x_i=T^i(n)\), where \(n\) is a fixed positive integer and \(T\) is the shortcut map \(x/2\) on evens and \((3x+1)/2\) on odds. Suppose the orbit is nonperiodic even after discarding a prefix. Let \(F:X\dashrightarrow X\) be a rational map on a complex quasi-projective variety, and let \(p_j=F^j(p_0)\) be an orbit on which every step is defined. Fix a closed algebraic relation \(V\subset X\times\mathbb A^1\) and a positive integer \(D\). At position \(j\), take as candidate values the fiber \(V_{p_j}\) if it contains at most \(D\) complex points, and take no candidates otherwise. The predictor, its initial point, its relation and \(D\) are fixed throughout.

Write \(L_N(a,b)\) for the largest \(L\) for which there are strictly increasing indices
\[
 a\le i_1<\cdots<i_L<a+N,\qquad b\le j_1<\cdots<j_L<b+N
\]
with \(x_{i_u}\) among the candidates at \(j_u\) for every \(u\). Then
\[
             \lim_{N\to\infty}\ \sup_{a,b\ge0} \frac{L_N(a,b)}{N}=0.       \tag{1}
\]
For a single rational observation \(\pi\) finite and regular along the model orbit, take its graph closure and \(D=1\). Thus every positive upper Banach density of exact synchronous contacts, even amid arbitrary errors at all other positions, forces eventual periodicity. Equation (1) also allows both clocks to skip positions independently, with arbitrary window translations. All comparisons are of the **integer state values themselves**. The ordinary parity edit-distance problem compares binary branch letters and allows the comparison source to vary with the window.

A nonperiodic positive orbit has pairwise distinct states and escapes every fixed finite interval. Conversely, if the orbit is eventually periodic, the constant predictor at any state on the eventual cycle has positive ordered contact density. The result applies to one specified positive source. It supplies no algebraic predictor with positive contact density for that source and does not identify the eventual cycle when there is one.

## Proof

For a closed \(Y\subset V\), let \(c(Y)\) be the left hand side of (1) with a limsup, counting only matches with \((p_j,x_i)\in Y\) and retaining the original bound on \(V_{p_j}\). A matching can be split into subsequences, so \(c(Y_1\cup Y_2)\le c(Y_1)+c(Y_2)\). If (1) fails, the descending chain condition for algebraic closed sets supplies a minimal closed \(Y\subset V\) with \(c(Y)>0\). Its irreducible components are finite in number, so it is irreducible by minimality.

Choose \(\eta>0\) such that arbitrarily large \(N\) admit a matching of at least \(\eta N\) points of \(Y\). For successive pairs put \(\ell=i_{u+1}-i_u\), \(d=j_{u+1}-j_u\). Both are positive. The sum of \(\ell+d\) over the matching is at most \(2N\). At least \(\eta N/2-O(1)\) pairs have \(\ell+d\le 4/\eta\). Such a pair comes with one of finitely many triples \((d,\ell,w)\), where \(w\) is the native length-\(\ell\) word executed by the physical source \(x_{i_u}\). Passing to a subsequence, fix a triple whose starting pairs constitute matchings of size \(\gg_\eta N\). The implicit constant can also depend on the finite number of words through the fixed length bound.

The branch map has the form
\[
      L_w(x)=\frac{3^k x+\beta}{2^\ell},\qquad k=|w|_1,\quad \beta\in\mathbb Z_{\ge0}.  \tag{2}
\]
Consider \(G(p,x)=(F^d(p),L_w(x))\) on the open set \(U\times\mathbb A^1\) where the successive \(d\) model steps are defined. All \(p_j\) lie in \(U\). Every selected starting pair belongs to \(Y\) and maps by \(G\) to \(Y\). Therefore the closed subset of \(Y\) obtained by taking the relative closure of
\[
                  Y\cap(U\times\mathbb A^1)\cap G^{-1}(Y)
\]
has positive \(c\), hence equals \(Y\). As \(G\) is regular on that open set and \(Y\) is closed, it follows that \(G\) sends **every** point of \(Y\) above \(U\) into \(Y\). This includes every fiber point above all future states of the marked model orbit. In particular,
\[
                     L_w^s(Y_{p_j})\ \subseteq\ Y_{p_{j+sd}}
                     \qquad(j,s\ge 0).                                  \tag{3}
\]
No assertion of regularity at unmarked indeterminacies is required.

There are infinitely many distinct physical states among all the successful matches in \(Y\), since a single matching can be arbitrarily long and the orbit is nonperiodic. Partition these pairs by \(j\bmod d\) and \(\#Y_{p_j}\in\{1,\dots,D\}\). One class contains infinitely many distinct physical states. Any fixed model date in this class covers at most \(D\) states. Choose an initial date \(j_0\) from the class and arbitrarily large later dates \(j=j_0+sd\) seeing pairwise distinct integer states. The two fibers in (3) have the same finite cardinality, and \(L_w\) is injective, so (3) is equality on each of these dates. Some \(z\in Y_{p_{j_0}}\) has \(L_w^s(z)\) equal to infinitely many distinct positive integers.

This is impossible. The fixed point \(b=\beta/(2^\ell-3^k)\) of (2) is rational with odd denominator, and
\[
                  L_w^s(z)-b=(3^k/2^\ell)^s(z-b).
\]
A single rational output already implies \(z\in\mathbb Q\). If \(z\ne b\), then \(v_2(L_w^s(z)-b)=v_2(z-b)-s\ell\) is negative at every sufficiently large \(s\), whereas an integer minus \(b\) has nonnegative valuation. If \(z=b\), all outputs coincide. This proves (1).

## Two consequences with variable observation times

1. Let \(0\le \tau_0<\tau_1<\cdots\) select physical dates with positive upper Banach density as a subset of raw time. If the series \(\sum_{j\ge0} x_{\tau_j}z^j\) is D-finite over \(\mathbb C\), the physical orbit is eventually periodic. Indeed its coefficients eventually satisfy a fixed linear recurrence with polynomial coefficients in \(j\) whose leading coefficient is nonzero at every sufficiently large integer. The time coordinate and a finite consecutive state vector give a rational dynamical predictor by the companion update. For every physical interval of length \(N\) containing at least \(\eta N\) selected dates, their consecutive sample indices lie inside a model interval of length \(N\). This contradicts (1) on a nonperiodic orbit. The same conclusion holds for an arbitrary rational dynamical predictor with finite algebraic readout of the selected physical values. In particular the selection may be adapted to the orbit. Odd departures have positive lower density on every escaping orbit, since after a sufficiently large fixed time each odd departure gains at most \(\log(3+1/B)\) after restoring the common division by two when all states exceed \(B\). Thus every fixed stride of odd departures is included. Explicitly, \(k\log(3+1/B)\ge m\log 2-\log x_0'\) for any \(m\)-step tail from \(x_0'\) above \(B\).

2. For every nonzero \(P\in\mathbb C[u,v]\), a nonperiodic ordinary trajectory has \(P(j,x_j)=0\) on a set of upper Banach density zero. More strongly the uniform two-window bound (1) holds for order-preserving matches with \(P(j,x_i)=0\). Take \(p_j=j\) under translation. There are finitely many exceptional \(j\) where \(P(j,v)\) is the zero polynomial. Including them adds at most that fixed number of positions to any matching. This includes algebraic multivalued functions of the index.

## Relation to existing results and the remaining implication

Berg and Meinardus introduced forward-orbit generating functions. Bell and Lagarias discuss the forward rationality question alongside their inverse-orbit natural-boundary theorem. Lyapunov Weaver's Paper 106 proves that P-recursive ordinary states for the unshortened map, or P-recursive fixed-stride Syracuse states, force eventual periodicity, including unbounded division exponents. Its finite recurrence estimates use additional arithmetic arguments. The fixed-stride D-finite consequence above belongs to this line of work. The argument here permits arbitrary finite-valued algebraic dynamical observations, sparse errors and arbitrary ordered comparisons between translated windows. [Bell and Lagarias, introduction](https://arxiv.org/abs/1408.6884) · [Weaver, Theorem 1 and Proposition 9](https://rstation.ai/problems/collatz/papers/106)

The minimal closed set and positive-density returns follow the Noetherian method of Bell, Ghioca and Tucker. Their Corollary 1.5 applies to rational maps defined along an orbit and gives a finite union of arithmetic progressions up to a remainder of zero upper Banach density. Here the physical Collatz graph has several branches and both clock gaps are selected from ordered matches. The proof establishes the required fiber propagation directly. [Bell, Ghioca and Tucker, Theorem 1.4 and Corollary 1.5](https://arxiv.org/abs/1401.6659)

An integer graph witness for convergence would require existence of a qualifying positive-density comparison on every ordinary orbit, followed by exclusion of nonstandard cycles. The finite-word identity does not supply the comparison. In particular there are positive integer sources with arbitrarily long initial all-odd words: \(n=2^s-1\) follows \(x_i=(3/2)^i(n+1)-1\) for its first \(s\) steps. Choosing the predictor's initial value after choosing \(s\) gives an exact match on that long window and gives no fixed predictor for all windows of a specified escaping orbit.
