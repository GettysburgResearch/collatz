# The closed sets of ordinary first-hit corrections have zero length

**Alternate physical-source proof of prior repository theorems, using the cited outside inputs.** At every fixed positive odd root \(a\), the closure of the real intercepts of *all* finite first-hit inverse words has Lebesgue measure zero. This includes the closed terminal support at \(1\). On a hypothetical escaping component the closure of the full log corrections at *all* its ordinary sites also has measure zero. The latter assertion allows the joining site on the forward ray to go to infinity.

The fixed-root and whole-component conclusions, including the finite-crossing proof, are due to the earlier [PR193 closed-support note, archived head](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md). The all-simple-segment extension and the same split at a low intermediate site appear in [PR212, fair clock diffusion, archived head](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-infinite-descent-20261127/escape/FAIR_CLOCK_DIFFUSION.md). The distinct point here is the dominating measure: actual finite source floors and translates of the first-minimum cell laws suffice. This avoids an explicit fixed-target canonical inverse-path disintegration and bilateral grade-flux coupling in this proof. The crossing, gap, compactness and nullity conclusions are reconstructions. No priority for them is claimed.

Weaver's Paper 175 proves singularity of the natural minimum-cell laws. Its Theorem 2 derives consequences under positive length of the closed first-hit intercept set, and §6 explicitly distinguishes this closed-set question from singularity of a measure. We use the singular law together with the physical bounded-intercept source floor at a moving unit target. The key step is that every high ordinary edge supplies source mass on the scale of its own real length. The outside analytic and density inputs have not been rebuilt here. [Weaver, Paper 175/v1, §§1, 6, 8–9](https://rstation.ai/problems/collatz/papers/175/v1) · [Freelan, Paper 200/v1, Input 3.3, equation (3.4)](https://rstation.ai/problems/collatz/papers/200/v1) · [physical bounded-intercept floor used below](HIGH_CORRECTED_HEIGHT_MOMENTS.md)

## The two inputs and coordinates

Write \(U(x)=(3x+1)/2^{v_2(3x+1)}\) for \(x\) positive odd. An odd departure from \(x\) contributes
\[
                    \ell(x)=\log(1+1/(3x))
\]
in natural logarithms. For any positive source \(v\) let \(m(v)\) be the minimum of its entire forward orbit and \(t_*(v)\) the sum of these contributions strictly before its first minimum. Leading even halvings contribute zero. Paper 175's minimum-cell law gives weak convergence of the unnormalized natural empirical measures of \(t_*(v)\) on each class \(m(v)=m\), to a finite singular measure \(\nu_m\) of mass \(p_m\). This is its logarithmic coordinate multiplied by \(\log2\). A cell of natural density zero has the zero limit. In particular \(\sum_m p_m\le1\).

At each nonperiodic positive odd unit \(s\) there are odd positive predecessors \(v\) of lower natural density at least \(c/s\) whose correction before \(s\) is at most \(C/s\), with absolute constants. In detail the [bounded-intercept construction](HIGH_CORRECTED_HEIGHT_MOMENTS.md) gives inverse intercept \(0\le\beta\le1/32\) at \(s\) on that many sources. The log correction is \(-\log(1-\beta/s)\le 2\beta/s\). Every proper reverse state on such a path is greater than \(s\): the intermediate reverse slope \(A_j\) satisfies \(A_j/3\le\beta\) since it is a summand of the increasing intercept, and the intermediate state equals \((s-\beta_j)/A_j\). In particular these sources share \(s\)'s eventual minimum. Call this set \(G_s\).

For a fixed odd root \(a\) and any odd \(x\) hitting \(a\), let \(t_a(x)\) be the sum of \(\ell\) before the first \(a\). A first-hit edge from \(x\ne a\) to \(y=Ux\) has
\[
                t_a(x)-t_a(y)=\ell(x),\qquad t_a(a)=0.             \tag{1}
\]
If \(R_w\) denotes the real inverse intercept of this word in Paper 175, then \(R_w=a(1-e^{-t_a(x)})\). This follows by multiplying the forward step factors. The change of coordinate is Lipschitz on \([0,\infty)\). Uniform orbit packing gives a uniform upper bound on log corrections on any simple path, including all first-hit paths; this is also Paper 175, §§3 and 6.

## Every high edge carries nearby mass

There is a finite *singular* measure \(\mu_a\) such that for every sufficiently large source vertex \(x\) in the first-hit tree and **every** \(\tau\in[t_a(Ux),t_a(x)]\),
\[
          \mu_a\bigl([\tau-K/x,\tau+K/x]\bigr)\ \ge\ c'/x.        \tag{2}
\]
The constants in the radius and lower bound can be absolute. The finite vertex cutoff can depend on \(a\).

Here is a construction which does not require a separate limiting law at the arbitrary target \(a\). For a positive \(v\) hitting \(a\), one has \(m(v)\le a\). If its first minimum \(m\) is before its first \(a\), then \(t_a(v)=t_*(v)+t_a(m)\). If its first \(a\) comes first, then \(t_a(v)=t_*(v)-t_m(a)\). Equality of the two sites uses shift zero. Only include a displayed shift when the indicated first hit exists. Let \(\mu_a\) be the sum over \(m\le a\) of the corresponding translates of \(\nu_m\), including the zero-shift case. It is finite and singular. On a closed interval \(I\), the upper natural density of the sources hitting \(a\) with \(t_a(v)\in I\) is at most \(\mu_a(I)\). Indeed partition according to \(m\) and the first-visit order, enlarge to the whole cell at the indicated translate, and use weak convergence and the closed-set upper bound in each of the finitely many terms.

If \(x\) is a unit, use \(s=x\). If \(3\mid x\), use the odd unit sibling \(s=4x+1\), so \(U(s)=Ux=y\). In both cases \(x\le s\le5x\). Exclude the finitely many \(x\) for which \(x\) or \(s\) lies on a cycle through \(a\), and the root itself. A remaining \(s\) is nonperiodic and every \(v\in G_s\) hits \(s\) before its first \(a\). Indeed if the first \(a\) preceded \(s\), then \(a\) would reach \(s\) while \(s\) also reaches \(a\). Consequently
\[
       t_a(v)=t_a(y)+\ell(s)+O(1/s)
\]
with an absolute bound. Equation (1) puts this inside \([\tau-K/x,\tau+K/x]\) for every point of the entire edge interval. The lower density of \(G_s\) proves (2). Nonunit leaves have thus also been included.

## Finite crossings and the right gap

By Lebesgue differentiation of the finite singular measure \(\mu_a\), its symmetric upper density is zero at Lebesgue-almost every \(\tau\). For such a \(\tau\), (2) forbids infinitely many distinct first-hit edges crossing \(\tau\): their positive integer source indices would go to infinity along a subsequence, giving radii tending to zero and a positive lower density there. Remove also the countable set of vertex values.

For any remaining \(\tau>0\), every finite vertex value strictly above \(\tau\) is reached from the root value zero along increasing edge values, hence must lie at or above the upper endpoint of some edge crossing \(\tau\). If there are no crossings, there are no such larger vertex values. If there are finitely many, their least upper endpoint lies strictly above \(\tau\). In both cases an open interval immediately to the *right* of \(\tau\) contains no finite value or limit value in its interior. In the closed set
\[
                       K_a^{\log}=\overline{\{t_a(x):x\to a\}},
\]
a point with such a right gap is a left endpoint of a connected component of its open complement. There are only countably many of these endpoints. Together with the differentiation-null and vertex exceptions this proves \(|K_a^{\log}|=0\). Compactness and the Lipschitz change from \(t_a\) to \(R_w\) give
\[
             \boxed{\ |\overline{\{R_w:w\text{ finite first-hit at }a\}}|=0.\ } \tag{3}
\]
In particular the positive-length hypothesis of Paper 175, Theorem 2, cannot hold under the combined inputs above. Paper 175, §6, places the closed natural terminal support at one inside the corresponding Lipschitz image of \(K_1\). On the compact range in that section both changes of coordinate are bi-Lipschitz, so the support itself has Lebesgue measure zero.

## The whole escaping component

Let \(C\) be an escaping component and let \(L(x)=\sum_{j\ge0}\ell(U^j x)\) at odd \(x\in C\). The sum is uniformly bounded by simple-orbit packing, and tends to zero along every forward ray in \(C\). Initial even halvings preserve \(L\). For any source in \(C\) one has \(L(v)=t_*(v)+L(m(v))\). Form the finite singular measure
\[
                    \mu_C=\sum_{m\in C}(\cdot+L(m))_*\nu_m.
\]
Every edge from odd \(x\in C\) to \(Ux\) spans \([L(Ux),L(x)]\) of length \(\ell(x)\). Use the same \(s\) and \(G_s\) as above. They lie in \(C\) and all \(v\in G_s\) have the single minimum \(m(s)\), since the proper predecessors in their bounded-intercept words exceed \(s\). The closed-set upper bound on just that cell gives \(\mu_C([\tau-K/x,\tau+K/x])\ge c'/x\) at every level of the edge, with the same absolute constants. This argument avoids any interchange of infinitely many target limits.

Hence almost every positive level has finitely many crossing edges in the *entire component*. For each \(L(x)>\tau>0\), its own forward ray eventually goes below \(\tau\), so its value is at or above an upper endpoint of a crossing edge. The same right-gap argument gives
\[
                         \boxed{\ |\overline{\{L(x):x\in C\}}|=0.\ } \tag{4}
\]
In fact on every open interval of levels disjoint from this compact null set the crossing-edge list is constant. Every crossing edge there has to span that interval.

The component's loss values tend to zero along its spine and satisfy the annular mass and possible endpoint-tangent bounds in [the additive-defect note](ADDITIVE_DEFECT_AND_ENDPOINT.md). A compact null set can become arbitrarily fine compared with the scale of annuli shrinking to a single point. Thus (4) and those endpoint bounds have not contradicted each other. A mechanism forcing an interval or other positive-length subset in the *unscaled* component loss closure would now rule out escape.

## A single closed null set for every simple segment

In fact one compact null set works simultaneously for *every* finite simple positive odd-orbit segment with both endpoints arbitrary. Let \(\mathcal S\) consist of the sums \(\sum_{i=0}^{k-1}\ell(x_i)\), where \(x_{i+1}=U(x_i)\) and the displayed states \(x_0,\ldots,x_k\) are distinct; include zero. Then
\[
                               |\overline{\mathcal S}|=0.          \tag{5}
\]
For a simple segment all of whose departure states exceed \(M\), uniform orbit packing as in Paper 175, §3, gives \(\sum_i\ell(x_i)\ll M^{-\delta}\) for a fixed \(\delta>0\). Fix \(\epsilon>0\) and choose \(M\) so this bound is less than \(\epsilon/2\). Every segment of sum at least \(\epsilon/2\) therefore contains an odd state \(a\le M\). Its sum splits into a first-hit correction ending at \(a\) and a simple forward-prefix correction starting at \(a\). The former lies in \(K_a^{\log}\). The latter prefix sums have a *countable compact closure* \(P_a\): before any repeat the forward orbit is fixed, so the prefix sums form a finite list or a bounded increasing sequence with its one limit. The set \(K_a^{\log}+P_a\) is compact, and is null as a countable union of translates of \(K_a^{\log}\). A finite union over \(a\le M\) contains \(\overline{\mathcal S}\cap[\epsilon,\infty)\). Letting \(\epsilon\downarrow0\) proves (5), with compactness following from the uniform simple-path bound. Leading even halvings add no correction. Every infinite simple ray's total correction is also in \(\overline{\mathcal S}\) by taking prefixes. The restriction to segments before a repeat matters, since unrestricted repetitions of a cycle add its positive lap correction each time.
