# Shared prime factors between two distant parts of the same cycle

**PROPOSED, conditional on an external preprint.** Use the effective truncated Vojta inequality as stated in [OpenAI, Theorem A, December 11, 2026 version](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L252-L266). The argument below uses its statement on \(\mathbb P^1\times\mathbb P^1\) and \(\mathbb P^1\) over \(\mathbb Q\), without needing the effectiveness. We have not verified the external proof. No numerical bound on the irrationality exponent of \(\log_2 3\) is used.

Write \(R(n)\) for the product of the distinct prime divisors of n. Consider a primitive positive ordinary cycle
\[
     2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\qquad
                   s\le x_i<4s
\]
with odd period p and actual minimum s. All logarithms are binary. For a nonzero chronological shift h and \(0<\delta<1\), call a date bad if
\[
                    R(x_i x_{i+h})\le s^{2-\delta}.                 \tag{1}
\]
In particular a date with \(\gcd(x_i,x_{i+h})\ge s^\delta\) is bad at threshold \(\delta/2\) for large s.

**Theorem.** Fix \(0<\epsilon<1\). For all sufficiently large s, depending on \(\epsilon,\delta\), any shift h with at least \(\epsilon p\) bad dates satisfies the following.

* There is a single positive rational \(q\ne1\), with numerator and denominator prime to six, such that
  \[
            x_{i+h}=q x_i                                          \tag{2}
  \]
  on all but at most \(\epsilon p/2\) of the bad dates. Along any such sequence, the exceptions among the bad dates can in fact be taken to be \(o(p)\).
* The possible q belong to the following **finite list independent of** \(\delta\). Take \(1\le t\le\lceil 2/\epsilon\rceil\), two length-t words u,v over \(\{1,2,3\}\) with the same sum, and
  \[
      C(u)=\sum_{j=0}^{t-1}3^{t-1-j}2^{\sum_{\ell<j}u_\ell}.
  \]
  Use \(q=C(v)/C(u)\ne1\). One may restrict to \(1/4<q<4\).
* The number of these shifts h is bounded solely in terms of \(\epsilon\). None has bounded additive order as \(s\to\infty\). More precisely, let \(A=\sum_i a_i\) and let H be the least nonnegative residue of \(h A\bmod p\). Then
  \[
          \left\|H/p-\log_2 q\right\|_{\mathbb R/\mathbb Z}
                              \ll p/s=o(1) .                      \tag{3}
  \]
  In particular for any fixed order bound, all shifts below that bound have \(o(p)\) bad dates.

The estimate quantifies over shifts as large as a whole lap. [PR 235, Moving marks](https://github.com/GettysburgResearch/collatz/blob/2afd0c294da4464481592de4910168cf8a9ca3c6/research/orbit-arithmetic-20261212/marks/MARKS.md) and [Ball](https://github.com/GettysburgResearch/collatz/blob/2afd0c294da4464481592de4910168cf8a9ca3c6/research/orbit-arithmetic-20261212/marks/BALL.md) instead apply the proposed moving binary form bound, or ordinary abc, within a short clock radius. Here each of two windows is short, while the separation between them is unrestricted. The contact count on the product counts a prime once even when it occurs in both windows.

## 1. Truncated counting on a surface

Fix \(0<\rho<1\). Choose m with \(m\delta>3\), then an integer \(L>4m/\rho\). The period tends to infinity with s, since \(0<A/p-\log_2 3\ll1/s\) by multiplication of the cycle equations. At most \(2mp/L\) bad dates lack m bad dates, including themselves, on the next L dates starting there. Indeed order the bad dates cyclically and sum over starts the lengths to the m-th hit. This sum is \((m-1)p\) allowing repeated laps. The case of no bad dates is empty.

At any other bad date i, choose m distinct such offsets \(j\in[0,L)\). Put \(x=x_i,\ y=x_{i+h}\). Successive affine branches give
\[
   2^{A_j}x_{i+j}=3^j x+C_j,\qquad
   2^{B_j}x_{i+h+j}=3^j y+E_j
\]
where \(A_j,B_j\) are the corresponding partial clock sums and the intercepts are the C values of the two prefixes, including zero for the empty one. Since \(1\le a_i\le3\), only finitely many word pairs arise, independent of h and s.

On \(X=\mathbb P^1\times\mathbb P^1\) use the divisor D consisting of both infinity fibers and the selected m vertical and m horizontal fibers
\[
              3^j X_1+C_j=0,\qquad 3^j X_2+E_j=0
\]
in affine coordinates. The offsets \(C_j/3^j\) strictly increase with j, and so do \(E_j/3^j\). Thus D has geometric normal crossings, with no triple intersections. With \(\mathcal O(1,1)\) as ample bundle we have \(K_X+D=\mathcal O(m-1,m-1)\). Exclude the places \(2,3,\infty\) and any fixed bad model primes. The integer coordinates never reduce to infinity. Hence
\[
 N^{(1)}(D,(x,y))
 \ \le\ \log R\!\left(\prod_j x_{i+j} x_{i+h+j}\right)+O(1)
 \ \le\ m(2-\delta)\log s+O(1).
\]
In the units used here all heights and the truncated count are divided by \(\ln2\). The rational discriminant term is zero. Off the fixed proper exceptional subset for Theorem A with rational tolerance \(1/4\), we obtain
\[
      (m-1-1/4)(\log x+\log y)\le m(2-\delta)\log s+O(1),
\]
impossible for large s by the choice of m. Taking the finite union over selections and branches, the remaining bad points \((x_i,x_{i+h})\) lie in finitely many fixed algebraic curves and points. The finite list can depend on \(\delta,\rho\).

## 2. Repeated visits to a fixed curve force lines

Here is a useful independent observation. On two synchronized columns of distinct integers in the stated range, any **fixed irreducible plane curve** over \(\overline{\mathbb Q}\) other than a line captures \(o(p)\) of their paired visits. This is uniform in the separation h. Suppose a fixed positive fraction lies on a curve Z. Then a fixed positive fraction has another visit to Z within a bounded positive number of steps by the same gap count. There are only finitely many choices of the length t and the two words of length t. Some fixed pair of affine maps
\[
           (x,y)\longmapsto
             \left(3^t2^{-a}x+c,\ 3^t2^{-b}y+d\right)               \tag{4}
\]
takes arbitrarily many **distinct** points of Z back to Z. Here a,b are the total clocks of those words. The invertible map must preserve Z by finite intersection of distinct irreducible plane curves.

Both multipliers differ from one. Translate their fixed points to zero. An irreducible defining polynomial of the translated curve must be an eigenvector of the resulting diagonal substitution, by invariance and unique factorization. If \(a\ne b\), the multipliers are multiplicatively independent. Indeed a relation first forces the sum of exponents to vanish by taking the 3-adic valuation, then forces both to vanish at 2. Every monomial has distinct eigenvalue, so the polynomial is a monomial and irreducibility makes the curve a line. If \(a=b\), the polynomial is homogeneous since the common positive multiplier is not one. Over the algebraic closure it factors into linear factors. Again Z must be a line.

In the application, a line containing at least two rational points is rational. Vertical or horizontal lines meet the synchronized columns at most once each. Write any other line as \(u x+v y=w\) with fixed integers. If \(w\ne0\) this already bounds the gcd by \(|w|\). For the full radical test (1) we need one more argument. Each of the two individual states has radical \(>s^{1-\delta/4}\) except on \(o(p)\) dates. Indeed apply the same counting argument of §1 in **one** projective line to the individual marks with threshold \(\delta/4\), using \(m'\delta/4>2\), infinity and \(m'\) fibers, and then any sufficiently long fixed window. The exceptional subset is finite. The gap count leaves an arbitrarily small proportion. Since \(R(xy)=R(x)R(y)/R(\gcd(x,y))\), a line with nonzero w contributes \(o(p)\) bad dates.

Consequently, for any fixed \(\rho>0\) there is a finite list of positive rational slopes for which all but at most \(\rho p\) bad dates satisfy (2) for a listed slope, uniformly in h for large s. The loss in §1 was less than \(\rho p/2\), leaving room for the finitely many \(o(p)\) terms. Every actual ratio has numerator and denominator prime to six, since both coordinates are odd and every odd cycle successor is prime to three.

## 3. One slope and few shifts

For every fixed h and i, summing the real identity for the next \(0<h<p\) steps gives
\[
 \log_2(x_{i+h}/x_i)
      \equiv h\log_2 3 +O(p/s)
      \equiv hA/p+O(p/s) \pmod1 .
\]
For the last estimate in (3) there is a short elementary argument. Set \(n=\lceil\log_2(4s)\rceil,\ m=\lceil3n/5\rceil\). At a uniform start the next m native valuations sum to \(m A/p\) in expectation, which is less than \(0.96n\) for large s. At least \(0.04p\) starts therefore have at least m odd departures in their first n shortcut steps, each step being \(x/2\) at even x and \((3x+1)/2\) at odd x. The number of such parity words is at most \(2^{H_2(3/5)n}\), where \(H_2\) is binary entropy. A word determines the launch modulo \(2^n\) by iterating the difference of two realizations and using coprimality with three. Hence each word accounts for at most one launch below \(4s\), and \(p=O(s^{H_2(3/5)})=o(s)\).

Different positive ratios of odd integers cannot have the same logarithm modulo one. Thus for large s there is at most one occurring ratio for h in any fixed finite list.

Apply §2 first with \(\rho=\epsilon/2\). At least \(\epsilon p/2\) of the bad dates have the same ratio q, with \(q\ne1\) by primitivity. A pair of these dates has positive spacing \(t\le\lceil2/\epsilon\rceil\) on the cycle. Their two values initially satisfy \(y=qx\), and after t odd steps satisfy the same relation. For the finite set of pairs of words and slopes, any such two-hit solution at arbitrarily large x requires equal multipliers in (4), because otherwise the relation determines x uniquely. With equal multipliers the intercepts have ratio q, giving the displayed list. Repeating §2 with any smaller fixed \(\rho\) and taking a union of its slopes with the first list forces the same ratio q by (3). This proves the \(o(p)\) improvement.

For each fixed q, the sets \(\{i:x_{i+h}=q x_i\}\) are disjoint across shifts h, since the odd states on the cycle are distinct. Thus at most \(2/\epsilon\) shifts per listed q have the required number of hits. If the shift order were bounded, the limiting fractional logarithm of q would be rational. A positive rational with rational binary logarithm must be an integral power of two by prime factorization, incompatible with odd numerator and denominator and \(q\ne1\).

## Limitation

The exceptional ratios are genuine short-word possibilities. For example the words \(1,2\) and \(2,1\) have carries 5 and 7. From \(x=5z,\ y=7z\) with \(z\equiv15\bmod16\), both words occur and the terminal ratio is again \(7/5\). These local returns do not furnish a cycle. Excluding positive-density recurrence of all the surviving rational ratios on one cycle remains open.

## Extension to a vanishing proportion of large visits

Suppose only \(o(p)\) odd states are marked, with a mark at \(x_i\ge4s\). All the claims persist, including the bound on the number of exceptional shifts in terms of \(\epsilon\) alone. No assumption on maximum height is needed.

For the proof, ignore dates with a mark in either of the fixed-length windows in §1. This costs \(o(p)\) uniformly in h, since the window length is fixed before the cycle tends to infinity. The same deletion applies to the bounded-length returns in §2 and to the proof for individual radicals. Thus the finite slope conclusion is unchanged. Apply it with \(\rho=\epsilon/4\). Among at least \(3\epsilon p/4\) hits at the common ratio q, at most \(\epsilon p/2\) consecutive gaps have length exceeding \(\lceil2/\epsilon\rceil\). The remaining gaps include some with no marks in either column, so the same finite list applies. The gcd-to-radical implication is used only when both endpoints are unmarked, also losing \(o(p)\) dates.

For §3 the real logarithmic summation uses only \(x_i\ge s\). In the parity count discard the \(o(p)\) marked launches from the \(0.04p\) or more with many odd steps, preserving the bound \(p=o(s)\). The disjointness for each q uses only primitivity, and the denominator of \(hA/p\) divides the order of h as before.
