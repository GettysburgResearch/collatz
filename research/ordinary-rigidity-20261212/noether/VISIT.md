# Rare environmental intervals cannot carry the entropy

This proposed lemma concerns **any** probability on a finite family
of paths in a fixed environment. The exceptional set of environments
works simultaneously for all lengths and all such probabilities.
Use natural logarithms in this file.

## 1. Statement

Let \(D_1,D_2,\ldots\) be iid on a finite set, and let a bounded
function a have \(\mathbb E a(D_i)>0\). Extend to a two-sided iid
sequence. Number path sites in **decreasing** order \(n,\ldots,1\).
At site i an integer symbol \(e_i\) is chosen from a fixed bounded
alphabet containing zero. Write
\[
 \sigma_i=-\log\Pr(e_i\mid e_n,\ldots,e_{i+1}),\qquad
 b=\sum_{i=1}^n\Pr(e_i\ne0).
\]
The conditional probability is evaluated at the observed symbol.
Fix a sufficiently small constant \(c>0\) and a constant \(C_0>0\).
Assume the following reconstruction property. For consecutive sites
J followed by I, if \(|J|\le c |I|\) and
\[
             \sum_{i\in I}a(D_i)\ge C_0 |J|,                       \tag{1}
\]
the symbols in J are determined by their earlier history and
the symbols in I. Assume \(c C_0<\mathbb E a(D_i)\).

For each sufficiently large integer parameter M let
\(\mathcal B_0(M)\subset\mathbb Z\) be a predetermined translation
covariant family of candidate sites determined at i by D within
distance \(M^C\), and with
\[
                    \Pr(i\in\mathcal B_0(M))\le e^{-c' M}
\]
for fixed \(c'>0,C<\infty\). For each \(s>0\), almost surely in D
and all sufficiently large M,
\[
 \boxed{\displaystyle
 \sum_{i\in[1,n]\cap\mathcal B_0(M)}
   \mathbb E\!\left[{\bf1}_{\sigma_i\ge s}\min(\sigma_i,M^{1/8})\right]
                            \ll_s \frac b{\log M}.}                \tag{2}
\]
The constants may depend on the fixed parameters. The result does
not require the distribution of the path to be independent of D.
All path probabilities and expectations in (2) are for this
distribution after fixing D.

An example is \(Q_i x_{\rm out}=P x_{\rm in}+e_i\) with centered
half-open representatives, fixed starting state, \(P=2^t\),
\(Q_i=3^{r_i}\) with a known sequence \(0\le r_i\le D_i\le t\).
Use \(a(D_i)=\log P-D_i\log3,\ C_0=t\log3+1\). The endpoint
of J given its input lies on a grid of spacing
\(1/\prod_{i\in J}Q_i\). The following symbols in I place it in
an interval of length at most
\(\exp(-\sum_{i\in I}a(D_i))\), strictly smaller by (1) when
\(|J|\ge1\). A start and an endpoint determine the centered path
between them: two candidates at an intermediate site differ by a
number killed modulo one by the preceding product of Q's and by
a power of P. The two integers are coprime.

## 2. Removing the additive loss in an interval forecast

For \(L=|I|\), \(K\ge1\) and (1) we have
\[
 \sum_{i\in J}\mathbb E[{\bf1}_{\sigma_i\ge s}\min(\sigma_i,K)]
   \le C_s(K+\log(2+L))\sum_{i\in I}\Pr(e_i\ne0).                  \tag{3}
\]
Fix the history before J. There is at most one word on J compatible
with all zeros on I. When there is none, the entropy on J is at
most the entropy on I by reconstruction. A nonempty word on I can
be coded at cost \(O(\log(2+L))\) per nonzero entry, using its
position, symbol and an end bit. This proves (3) in that case.

Otherwise call that one word w. On realizations agreeing with w
through a given digit, the digit's surprise is fixed. The sum of
the expected charges at such digits before any first divergence is
at most one: with \(u_j\) the successive cumulative surprises
along w, the upper bound is
\(\sum_j (u_j-u_{j-1})e^{-u_j}\le1\).
If this actually charges a digit, some \(u_j\ge s\), so the
probability of a nonempty I is at least \(1-e^{-s}\).
A first divergence costs at most K and forces I nonempty.
Condition on the first divergence up to and including its symbol.
The remaining expected sum is bounded by the remaining entropy,
which is at most the conditional entropy of I by reconstruction,
and the same nonempty code applies. Averaging proves (3).
This argument also covers a deterministic path. The factor b
in (2) would be lost by paying a fixed cost on empty intervals.

## 3. A hierarchy of deterministic exceptional sets

Put \(A_0=c'M\), \(A_{j+1}=A_j^{17/16}\). At stage j test
integer scales
\[
                A_j^{6/25}\le l\le A_j^{1/4},\qquad L=2^l.
\]
Their sum of \(1/l\) is at least \(\delta\log A_j\) for a fixed
\(\delta>0\) and all large \(A_0\). Choose a small
\(0<d<\min(c/8,1/16)\).
Call l bad at a site i of \(\mathcal B_j\) if either

* there exists another point of \(\mathcal B_j\) at distance
  between \(dL/4\) and \(8L\) of i, or
* some interval I of length L within distance \(8L\) of i on
  the **later** side, all of whose sites have distance at least
  \(dL/4\) from i, has \(\sum_I a(D)<c C_0 L\).

Put i in \(\mathcal B_{j+1}\) if i belongs to \(\mathcal B_j\)
and the sum of \(1/l\) over nonbad scales is less than
\((\delta/2)\log A_j\).

Inductively the determination radius of \(\mathcal B_j\) is at most
\(2^{A_j^{0.238}}\), and \(\Pr(i\in\mathcal B_j)\le e^{-A_j}\).
The radius bound follows from \(0.238\cdot17/16>1/4\), starting
with the polynomial radius. To check the probability, test each
of the two bad conditions without requiring membership of i.
Each union has probability at most \(e^{-A_j/2}\) for large \(A_j\),
by the induction bound with \(O(L)\) choices, or the iid bounded
large-deviation bound on I with \(O(L)\) choices. The joint test
of either event uses only coordinates at distances between
\(dL/8\) and \(10L\) for large \(A_j\), since \(0.238<6/25\).
After thinning scales with spacing a fixed sufficiently large
integer these tests are independent. Membership in
\(\mathcal B_{j+1}\) requires at least \(A_j^{6/25}\) bad scales,
so there are \(\gg_d A_j^{6/25}\) such independent bad tests.
Even paying \(2^{O(A_j^{1/4})}\) choices of scales, the probability
is at most \(e^{-A_{j+1}}\) for large j or large \(A_0\).
This proves the assertions.

Almost surely for all sufficiently large M and every j, no site
of \(\mathcal B_j(M)\) lies in
\([1,20\cdot 2^{A_j^{1/4}}]\). This follows by summing the union
bound over j and M and applying Borel–Cantelli. Also each fixed
site eventually leaves the nested sets, by their probability
bounds. The use of the **fixed terminal boundary at 1** here is
important for the uniformity in n.

## 4. Using the empty annuli

Fix j and l and put \(r=\lfloor dL\rfloor\). Partition the index
line into cells of r consecutive sites. For each cell containing
a point \(i\in\mathcal B_j\cap[1,n]\) with nonbad l, take J to
be that cell extended by r sites on its later side and intersected
with \([1,n]\). Take I immediately following J, length L.
The terminal boundary observation ensures I lies in range. Each
of its sites is at a distance between r and \(L+2r\) from i.
Thus (1) holds and \(|J|\le cL\). Every site in I has distance
between \(dL/2\) and \(3L\) from \(\mathcal B_j\) for large
\(A_0\): all other points of that set are either closer than
\(dL/4\) to i or farther than \(8L\). Consequently each site
appears in only \(O_d(1)\) such I over **all** tested l at this
stage. Indeed its distance to the fixed set determines l up to
\(O_d(1)\), and each l has bounded overlap by the cell spacing.

Apply (3) with \(K=M^{1/8}\le l\), divide by l, and sum over the
cells and scales. Every point of \(\mathcal B_j\setminus
\mathcal B_{j+1}\) in range has its left side in (2) counted with
weight at least \((\delta/2)\log A_j\). The right sides sum to
\(O_s(b)\). Finally \(\sum_j 1/\log A_j=17/\log A_0\), which
gives (2).
