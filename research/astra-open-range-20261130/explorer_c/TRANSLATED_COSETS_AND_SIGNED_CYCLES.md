# Which translations of an odd trajectory can have positive density in a group of bounded rank?

**PROPOSED written theorem.** The source is always a positive ordinary integer. Let
\(U(x)=(3x+1)/2^{v_2(3x+1)}\) on odd positive integers. A simple segment consists of distinct consecutive odd states \(x_0,\ldots,x_{N-1}\). Groups and cosets below belong to the positive real multiplicative group. Rank is rational multiplicative rank. A multiplicative coset and a simple segment may be selected together after inspecting the whole segment.

For a real \(c>0\) and an integer \(r\ge1\), let \(M_N(c,r)\) be the supremum, over all simple segments of length \(N\) and all cosets \(hG\) of rank at most \(r\), of the fraction of indices with \(x_i+c\in hG\). Define \(p(c)\) to be the least odd-map period of \(-c\) if it is an odd rational on a signed periodic orbit, and infinity otherwise. The signed map uses the same valuation-selected rule on odd rationals of odd denominator.

\[
                 \lim_{N\to\infty} M_N(c,r)=1/p(c),\qquad 1/\infty=0.   \tag{1}
\]

For a periodic point, a fixed rank-one group with a moving coset realizes the lower bound. A single fixed rank-two coset also realizes it, and the fixed/moving distinction is sharp. At rank zero the count is at most one. The finite upper estimates below are uniform in the real shift, coset and source. For example, **all** shifts \(0<c<1\), all positive irrational shifts, and all positive rationals of even reduced denominator can be postselected along with a bounded-rank coset and the maximum fraction still tends to zero, uniformly. No prior inventory of signed integer cycles is assumed. Signed rational cycles of unbounded periods are included.

## Comparison and inputs

The unshifted problem is already treated in Weaver, *Multiplicative rank, height, and energy of odd Collatz trajectories*, §§1, 5, and the coset/postselection question appears in Yueer Yang, *Multiplicative Rank and Quantitative Return Bounds for Collatz Orbits*, DOI `10.5281/zenodo.22554650`. We do not claim unshifted sparse visits. The prior project treats the special shift \(c=1\) and fixed smooth prime pools: `research/source-rigidity-20261120/SPARSE_SMOOTH_EXCURSIONS.md` at `4a0536b587fc91ee0c7bb1b160c06dda16ddbf23`. Its elementary \(c=1\) rays underlie one exceptional case of (1). Our statement treats arbitrary real shifts, identifies every exceptional shift, and gives the sharp temporal density for each. [Weaver 137/v1](https://rstation.ai/problems/collatz/papers/137/v1)

The earlier fixed rational affine-chart theorem proves the bounded-gap dichotomy, including distinct source and target centers, for fixed groups and scales. It also identifies non-returning centers as having gaps tending to infinity along an infinite simple orbit and excludes bounded gaps for any fixed finite union of rational charts. The current bounded-gap upper bound makes the number of exceptional endpoints uniform even when the real translation and group move with the segment. Equation (1) adds the sharp periodic density and its lower construction. [Earlier fixed rational charts, commit bf1acce](https://github.com/GettysburgResearch/collatz/blob/bf1acce5dfcedf037b581cff5611b2360002caee/research/multiplicative-rank/AFFINE_RETURNS.md)

The external arithmetic input is Evertse, Schlickewei and Schmidt, *Linear equations in variables which lie in a multiplicative group*, Annals of Mathematics 155 (2002), Theorem 1.1. Nondegenerate solutions of \(\sum_{j=1}^n a_j u_j=1\) in a rank-\(R\) subgroup of \((\mathbb C^*)^n\) are bounded in number by \(\exp((6n)^{3n}(R+1))\), independent of coefficients and group. Nondegenerate means that no nonempty subsum on the left vanishes. One variable causes no difficulty. We use this external theorem as published, with no local formal verification. [Original paper](https://annals.math.princeton.edu/2002/155-3/p04)

## The bounded-gap estimate

Fix \(d\ge1\). On an actual word of \(d\) odd steps let \(a_i\ge1\) be the exponents, \(A_j=\sum_{i<j}a_i\), \(A=A_d\) and \(B=\sum_{j=0}^{d-1}3^{d-1-j}2^{A_j}\). Denote its endpoints by \(x,y\). Call the word resonant for \(c\) precisely if
\[
                             B+c(2^A-3^d)=0.                    \tag{2}
\]
There is a constant \(K(d,r)\), independent of \(c>0\), the coset, and the segment, bounding the **number of nonresonant pairs of marked endpoints** at distance \(d\) inside one simple segment. The statement in fact bounds the number of their distinct endpoint values across all words and sources for a single choice of \(c,h,G\).

Since \(2^Ay=3^dx+B\), divide the following identity by its positive left side:
\[
  2^A(y+c)=3^d(x+c)+\sum_{j=1}^{d-1}3^{d-1-j}2^{A_j}
               +c 2^A+3^{d-1}(1-3c).                           \tag{3}
\]
Omit any zero term. Among the right-side terms only the last can be negative. If a nonempty subsum is zero, delete it. It contains the unique negative term, so no second deletion is needed. This deletion can never remove the term involving \(x+c\), since \(3^d(x+c)>3^{d-1}(3c-1)\).

If the term \(c2^A\) survives, the normalized retained equation is nondegenerate. With positive endpoints marked, after fixed coefficients are removed all its variables lie in \(\Gamma=\langle G,h,2\rangle\), of rank at most \(r+2\), and the vector lies in \(\Gamma^n\) of rank at most \(n(r+2)\), with \(n\le d+2\). To see this explicitly, the endpoint term contributes \((x+c)2^{-A}/(y+c)\), intermediate terms contribute \(2^{A_j-A}/(y+c)\), the distinguished term contributes \(1/(y+c)\), and the constant gives \(2^{-A}/(y+c)\). The distinguished coordinate recovers \(y\) exactly. For each choice of retained terms ESS therefore bounds the number of possible endpoint values independently of the actual coefficients, even when \(c\) is transcendental.

If \(c2^A\) was deleted, then \(c>1/3\) and \(c2^A\le3^{d-1}(3c-1)<3^dc\). Thus \(A<d\log_2 3<2d\). Fewer than \(2^{2d}\) words of positive exponents satisfy this (encode by cuts in a row, and sum over totals). On a fixed nonresonant word put \(D=B+c(2^A-3^d)\ne0\). The equation \((2^A/D)(y+c)-(3^d/D)(x+c)=1\) is nondegenerate with two nonzero terms. ESS in \(\langle G,h\rangle^2\) bounds its pairs uniformly. This finishes the bounded-gap estimate. For example one can take, with \(E(n,R)=\lceil\exp((6n)^{3n}(R+1))\rceil\),
\[
 K(d,r)=2^{d+2}E(d+2,(d+2)(r+2))+2^{2d}E(2,2(r+1)).
\]
Inside a simple segment a given endpoint \(y\) occurs just once. Without simplicity the number of visits could exceed the number of possible values.

## Physical resonance and density

Equation (2) forces \(3^d>2^A\) and \(-c=B/(2^A-3^d)\), an odd rational of odd denominator. The fixed affine word is physically realized there. Indeed the full identity \(2^A(-c)=3^d(-c)+B\) modulo \(2^{A_j+1}\) for \(0<j<d\), after removing the invertible \(3^{d-j}\), gives \(v_2(3^j(-c)+B_j)=A_j\), where \(B_j\) is the prefix constant. The first omitted term at index \(j\) has valuation exactly \(A_j\) and every later term higher. At \(j=d\) the odd endpoint gives the same exact valuation. Hence every indicated exponent is actual and the endpoint returns. Conversely any signed odd return supplies (2). Determinism implies all resonant return lengths are multiples of \(p(c)\). For \(0<c<1\) the one-edge shifted intercept \(1+c(2^{a_i}-3)>0\) at every step, proving there is no resonance.

Fix a window size \(L\). Delete from the entire marked index set the later endpoints of all nonresonant marked pairs at spacing \(1,\ldots,L-1\), losing at most \(K_{L,r}=\sum_{d<L}K(d,r)\) indices. Every pair of retained marks in the same length-\(L\) window now has a resonant intervening word. In the nonperiodic case at most one can remain per window. In the periodic case all lie in one residue class modulo \(p(c)\) inside that window. Partition into consecutive windows to obtain
\[
 \#\{i:x_i+c\in hG\}\le K_{L,r}+\lceil N/L\rceil
 \begin{cases}1,&p(c)=\infty,\\ \lceil L/p(c)\rceil,&p(c)<\infty.\end{cases}
\]
First send \(N\to\infty\) for fixed \(L\), then \(L\to\infty\). This proves (1)'s upper bound, and supplies the uniform variant where \(p(c)\) tends to infinity. Also after deleting that fixed number of marks, any two surviving marks in one window have the *actual signed-cycle word* between them, not just its length.

For \(p=p(c)<\infty\), write \(c=b/e\) in lowest terms, with \(b,e\) odd positive. Write \(A\) for the total division exponent of one signed period and \(g=3^p/2^A>1\). Choose arbitrarily large \(k\) divisible by the order of \(2\bmod e\) (any \(k\) for \(e=1\)) and set \(x_0=c(2^k-1)\), a positive odd integer for large \(k\). Its 2-adic difference from \(-c\) has valuation \(k\). Taking \(k\) strictly greater than the total raw divisions needed ensures the signed and positive inputs follow the same finite sequence of prescribed exponents, including oddness at all endpoints. The translated values at the returning phase are
\[
                    x_{jp}+c=g^j2^kc\in c\langle 2,3\rangle.
\]
For a fixed segment length, any equality of two intermediate states excludes at most one \(x_0\), since distinct prefix slopes \(3^i/2^{A_i}\) cannot agree by unique factorization. Avoid these finitely many values. The same displayed expression belongs to the moving coset \(2^kc\langle g\rangle\) of a fixed rank-one group. Thus genuine simple segments attain the lower density \(1/p\) in (1) already for rank one, and also for a single fixed coset of rank two. This changes the ordinary start with the length. It makes no all-time shadow claim.

## How many generators must stay fixed?

At an exceptional shift, fixing a coset of rank one changes the answer back to zero, even with the source moving freely with \(N\). To prove this it is enough to consider a coset containing a resonant pair. Then a positive power of \(g=3^p/2^A>1\) belongs to the group. Every ratio of two marked values is rational (\(c\) is rational) and multiplicatively dependent on \(g\). If \(a=\gcd(p,A)\), every such positive rational ratio is an integral power of \(t=3^{p/a}/2^{A/a}>1\), by prime valuations and primitivity of the two exponents. Fix one value \(v=x+c\) in the coset. Every other marked value equals \(vt^k\). As \(k\to-\infty\) these tend to zero, whereas \(x+c>c\). As \(k\to+\infty\) their 2-adic valuations tend to minus infinity, whereas all \(x+c\) have denominator dividing the fixed odd denominator of \(c\). Only finitely many marks are possible in this coset. If it contains no resonant pair, the bounded-gap proof already gives zero limiting density. This also proves the sparse conclusion for *all* rank-one groups with one fixed representative \(h\) for the cosets simultaneously: those admitting a resonance are contained in the same divisible real rank-one group \(g^{\mathbb Q}\), so that their union lies in the single fixed coset \(h g^{\mathbb Q}\). The bound can depend on \(h,c\).

If the coset representative is required to equal one and the subgroup must stay fixed, the least rank attaining density \(1/p\) is **two for an integral signed anchor and three for a nonintegral rational signed anchor**. In the integral case choose \(x_0=2^k-c\) instead, using the fixed group \(\langle2,3\rangle\). In the nonintegral case the existing construction lies in \(\langle2,3,c\rangle\). For necessity let \(\ell\mid e\) be a prime of the reduced denominator of \(c=b/e\), so \(\ell\nmid6\) by (2). For every ordinary state, \(v_\ell(x+c)=-v_\ell(e)\ne0\). The rational part of a rank-two subgroup containing any such value has nonzero \(\ell\)-valuation image, so the valuation kernel has rank at most one. All its marked values belong to one fixed coset of this kernel. The preceding rank-one argument yields zero density. This proves both the obstruction and its sharpness without controlling later orbits of the chosen sources.

**OPEN.** On a fixed escaping trajectory, exact visits after translation by a negative-cycle anchor can occupy long signed-shadow runs in principle; construction of arbitrarily long segments here does not settle their occurrence at one source. More fundamentally there is no theorem placing a positive fraction of a least counterexample's odd states into a bounded-rank coset at a nonresonant fixed shift. This is a structural restriction, not an exclusion of all trajectories.

## Local checks

The companion [Lean kernel](TranslatedCoset.lean) was compiled locally with Lean 4.36.0 and Std. Its five printed roots check the centered rational affine identity, the sign-separated expansion, exact resonance equivalence, the bounded-total inequality in the cancelled case, and the strict one-edge sign for \(0<c<1\). Each `#print axioms` lists only `propext`, `Classical.choice`, `Quot.sound`. ESS, window counting, the all-period classification, and sharpness are written proofs. The [Python checker](check_translated_cosets.py) replayed 64,800 shifted identities, 17,754 candidate cancellation inequalities, and four physical signed laps plus ordinary positive lifts for 396 resonant exponent words of lengths 1–7 with each exponent in 1–3. The direct CRT lifts used by that finite checker test a moving rank-one coset; the fixed rank-two construction above is analytic.
