# Simultaneous fourth sums on prescribed ranks

Consider positive ordinary cycles with odd minimum \(m\), odd maximum \(X\), primitive odd period \(p\to\infty\), and \(X/m\le3+o(1)\). Let \(\xi=2^{1/p}\) and \(W=\lfloor p/(\log p)^5\rfloor\). Set
\[
 \gamma=\log_2 3,\qquad \lambda=\frac{\gamma-1}{\gamma}\log_2(256/70)
       =0.69042597\ldots.
\]
For every such cycle of sufficiently large period there are eight distinct offsets in \([0,W]\) whose two exponential fourth sums differ by a positive amount of magnitude at most
\[
                     p^{-5.49956+o(1)}.
\]
The same two four-sums of actual folded integer labels agree at rank zero. Any \(k\) further spatial ranks can be prescribed simultaneously, at the cost of a factor \(21^k\) in the displayed gap. This holds for moving sets of prescribed ranks, provided \(21^k\le p^{0.4676-\epsilon}\) for some fixed \(\epsilon>0\). More generally, on every such cycle a single four-sum class contains \(p^{0.46764-o(1)}\) pairwise disjoint quadruples, on which every translated actual sum has integer range of length at most twenty.

These deductions use the earlier width-three comparison and collision theorems, including their cited two-logarithm estimate. They strengthen the earlier bound on the smallest geometric gap, which was \(p^{-4.84397+o(1)}\), by exploiting the common physical sum of many disjoint quadruples. They leave the existence of the required growing family undecided. [Earlier hypotheses, estimates and external sources](https://github.com/GettysburgResearch/collatz/blob/7307fb0ecd756a4affc4c831f5bef4279ac5d3fe/research/astra-critical-rigidity-20261128/cycles/FOUR_SUM_GEOMETRIC_SPACING.md)

## A class of disjoint quadruples

Use the earlier ordinary folded chart \(Z_r\) with \(L\le Z_r<2L\) on \(0\le r<p\), \(L\asymp m\), and \(Z_{p+r}=2 Z_r\). For an unordered four-element subset \(T\) of \([0,W]\), put
\[
 U_T(r)=\sum_{i\in T}Z_{r+i},\qquad v_T=\sum_{i\in T}\xi^i .
\]
Classify these subsets by the actual integer \(U_T(0)\), writing \(b_j\) for the class sizes. The final section of the cited fourth-sum theorem supplies at least \(p^{8-o(1)}m^{-\lambda}\) ordered eight-distinct code collisions after subtracting \(O(p^4)\) permutations and repetitions. This subtraction preserves the exponent because \(m\ll p^{5.116201}\). Every such collision belongs to one class. Unordering the two four-tuples loses a factor at most \((4!)^2\), hence
\[
 \sum_j b_j(b_j-1)\ \ge\ p^{8-o(1)}m^{-\lambda},\qquad
 B=\max_j b_j\ \ge\ p^{4-o(1)}m^{-\lambda}.
\]
Here \(\sum_j b_j\le(W+1)^4\le p^4\) for large \(p\). Different members of any one class are disjoint. If they shared an offset it could be canceled from their equality at rank zero, contradicting uniqueness of the remaining physical three-sums in this width. In particular the largest class comprises \(B\ge p^{0.4676419-o(1)}\) disjoint four-element subsets.

For any \(T,T'\) in a class, the bounded physical comparison of the cited theorem gives
\[
 |U_T(r)-U_{T'}(r)|\le20 \quad(0\le r<p),\qquad |v_T-v_{T'}|\le20/L .
\]
This includes the spatial seam in the translated sums. Thus on each prescribed fundamental rank at most 21 integer sums occur within the class. Partitioning the largest class on the \(k\) prescribed ranks leaves at least \(B/21^k\) members of one common group. The real numbers \(v_T\) are distinct since \(X^p-2\) is Eisenstein at two and the difference has degree at most \(W<p\). Ordering them inside their interval of length \(20/L\) gives a consecutive pair at distance at most \(20/[L(B/21^k-1)]\). Their eight offsets are distinct. For the stated range of \(k\),
\[
 |v_T-v_{T'}|\ \le\ 21^k p^{-4+o(1)}m^{-(1-\lambda)}
           \le 21^k p^{-5.4995679+o(1)}.
\]
The final inequality uses the earlier physical triple-sum lower bound \(m\ge p^{4.8439723-o(1)}\). This calculation keeps the same physical minimum in the size of the class and in its real interval.

## Frequent exact equalities and a counting tradeoff

For each spatial rank in any designated nonempty set \(D\), the \(B\) members of the largest class occupy at most 21 values. Cauchy–Schwarz gives at least \(B^2/21-B\) ordered pairs of distinct members agreeing at that rank. Averaging over ranks and then over the \(B(B-1)\) ordered pairs yields one pair agreeing on at least \((1/21-o(1))|D|\) designated ranks. It is possible to prescribe another finite number of exact equalities first, by applying the same averaging inside the group sharing those values.

For a count of many geometric near-coincidences, partition the real \(v_T\)-interval in every nonempty class into \(Q\ge1\) half-open intervals of equal length, closing the final one. Simultaneously partition by the \(k\) prescribed actual sums. The total number of ordered pairs of distinct quadruples in the resulting groups is at least
\[
 \frac{\sum_j b_j^2}{Q\,21^k}-\sum_j b_j
 \ \ge\ \frac{p^{8-o(1)}m^{-\lambda}}{Q\,21^k}-p^4 .
\]
All such pairs satisfy \(|v_T-v_{T'}|\le 20/(LQ)\) and all the prescribed actual equalities. For example, \(Q=\lceil p^{1/4}\rceil,\ k=0\) gives at least \(p^{4.21764-o(1)}\) ordered eight-distinct pairs at scale \(p^{-5.09397+o(1)}\). A positive proportion of zeros in a moving set of ranks does not give a consecutive macroscopic interval of zeros. The effective rank-recurrence exclusion uses the latter property.
