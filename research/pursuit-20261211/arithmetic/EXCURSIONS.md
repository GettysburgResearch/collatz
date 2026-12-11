# A height cap from the length of a high excursion

**PROPOSED written result, conditional on the [Plücker support argument](../descent/PLUCKER.md).**
It applies in every carry rank. We use the qualitative p-adic Subspace Theorem there. We do not require an effective version.

Consider a sequence of primitive ordinary positive cycles with growing odd period \(p\). Use the odd map
\(2^{a_i}x_{i+1}=3x_i+1\), the normalized log heights \(p^{-1}\log_2 x_i\), and write \(\gamma=\log_2 3\), \(\beta=\gamma-1\). Suppose each cycle has a rotation of the valuation word of the same fixed order \(M\ge2\) differing in a bounded number of positions. Then
\[
 \limsup_{p\to\infty}\ \frac{\log_2\max_i x_i}{p}
                  \ \le\ \frac{\beta}{M}.                       \tag{1}
\]
Order need not be prime. For instance an order-two rotation with a bounded number of disagreements would limit the largest odd value to \(2^{(0.29248126\ldots+o(1))p}\). This does not control a general primitive word.

We prove a more local estimate. Fix \(\delta>0\) and consider any maximal consecutive run of odd states strictly above \(2^{\delta p}\), with its first state \(x\), followed just outside the run by \(y\). Denote its odd length by \(L\) and its total binary clock by \(A\). There is a state below the threshold for all sufficiently large \(p\), by the [elementary minimum bound](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/ELEMENTARY_CYCLE_CLOCK.md). Thus the run does not wrap more than once. Limits below are taken on subsequences on which the displayed parameters converge. Write \(\ell=\lim L/p\), \(a=\lim A/p\) and \(h_x,h_y\) for the endpoint heights in the limit. The inequality \(x_{i+1}+1\le(3/2)(x_i+1)\) gives \(h_x=\delta\), and \(h_y\le\delta\). All heights and clocks are \(O(p)\) in bits, by the minimum bound and the complete clock bound \(<2p\).

## Extracting the clock in the presence of arbitrary dependencies

Take any partition of this run into a bounded number of blocks. The carry of a block of length \(l\) with prefix clocks \(F_j\) is
\[
                     C=\sum_{j=0}^{l-1}3^{l-1-j}2^{F_j}.
\]
Equal carries may be grouped. For any chosen grouping of identical carries, write the unrolled equation as
\[
                    2^A y = 3^L x+\sum_i P_i C_i .                \tag{2}
\]
Every \(P_i\) is a sum of positive monomials in 2 and 3, one per occurrence, with exponents \(O(p)\). Denote by \(g_i\) its limiting normalized logarithm, and by \(k_i\) that of \(C_i\). We claim that for some subset \(J\) of the distinct carry indices,
\[
               a\le h_x+\sum_{i\in J} k_i,\qquad
               \gamma\ell\le h_y+\sum_{i\in J} k_i .             \tag{3}
\]
Indeed, each step contributes a relative correction at most \(1/(3\cdot2^{\delta p})\). Hence
\[
 0\le \frac{2^A y}{3^L x}-1
 \le (1+2^{-\delta p}/3)^p-1=O(p2^{-\delta p}).
\]
Positivity in (2) gives \(g_i+k_i\le\gamma\ell+h_x-\delta\) for **every** i, and \(a+h_y=\gamma\ell+h_x\).

For the field \(K\), include \(2^A,3^L\) and all monomials from the \(P_i\), using a Laurent basis modulo constants and a stabilized subsequence as in [Translated equations](TRANSLATES.md). Apply the support bound to the columns \(z=(x,y,C_1,\ldots,C_s)\), all integers prime to six. The end terms in each C give its coprimality. Use the primitive maximal minors \(\Delta_I\), writing \(w\) for the maximum of \(b+c\) on the support, and \(b_*,c_*\) for the two global support minima. We can suppose \(\ell>0\) since the second estimate is trivial for a sublinear run and the first then follows from the clock identity. Define
\[
                  \mu=\max_I\big(w(\Delta_I)-\sum_{j\in I} h_j\big),
\]
where \(h_j\) denotes the normalized height of \(z_j\).

Some maximizing basis contains x. Otherwise take a maximizing basis I and expand the **actual value** x over I by Cramer's rule. In each nonzero term the normalized real logarithm of the coefficient is at most \(w(\Delta_{I-j+x})-w(\Delta_I)\), by [the valuation estimate for Laurent polynomials](LOWER_RANK.md#two-facts-about-a-fixed-field-of-units). Maximality with strict inequality on every replacement makes the height of each resulting term strictly smaller than \(h_x\). The finite sum cannot equal x.

No maximizing basis contains both x and y. Substituting (2) for y in such a determinant kills the x term. For every remaining term, the bound on \(g_i+k_i\) makes its weight at most the weight of the left side minus \(\delta\), which is impossible. Thus choose a maximizing basis \((x,J)\), with J entirely made of carries. Apply the determinant with these same auxiliary columns to (2), with signs according to the displayed order. Again the terms involving \(P_i\) have weight at most \(w(\Delta_{x,J})+\gamma\ell-\delta\). Consequently the top parts satisfy the exact Laurent identity
\[
               2^A\operatorname{top}\Delta_{y,J}
                      =3^L\operatorname{top}\Delta_{x,J}.
\]
The top part consists of all terms of maximum \(b+c\). Here \(2^A,3^L\) stand for the corresponding Laurent monomials including their fixed constant factors. Every top exponent on the x side has \(b\ge b_*+a\), since the corresponding y exponent has \(b\ge b_*\). Also \(c\ge c_*\). The support bound on \(\Delta_{x,J}\) gives \(a\le h_x+\sum_J k_i\). This proves (3). In particular no independence or sparsity assumption on the distinct carries has been made.

## Pay for at most one row

Use the [aligned rows](BLOCKS.md), of length \(d=p/M\), starting at x. Mark the columns on which the M valuations differ, and cut after each such column and at every row end. Cut in every row also at the column boundary corresponding to y, so that the run is a concatenation of full blocks. There are a bounded number per row. For one row put
\[
       e_p=p^{-1}\sum_{\text{internal steps}}(a_j-1),\qquad e=\lim e_p .
\]
Internal means all steps except each block's last. The internal steps contribute identically in every row, independent of the last valuations. In (2) group by column position of the block. By the elementary carry bound \(C_i< 2^{R_i}3^{l_i}\), with \(R_i\) its internal excess, the total cost in (3) is at most \(\gamma/M+e\). Therefore
\[
                  \gamma(\ell-1/M)\le \delta+e .                  \tag{4}
\]
This uses a single row of carries even if the excursion traverses several rows.

Choose the run containing a maximum of the whole cycle, whenever that maximum exceeds the threshold. Pass to a subsequence realizing the upper limit H in (1), and write \(t\) for the limiting distance from x to the maximum, divided by p. If the distance is less than d, ordinary growth gives \(H\le\delta+\beta/M\). Otherwise the first d steps already pay the entire internal excess \(p e_p\). All pre-states up to the maximum are above the threshold, so the total logarithmic correction divided by p tends to zero. Thus
\[
 H\le\delta+\beta t-e
   \le \delta+\beta/M+\tfrac{\beta}{\gamma}(\delta+e)-e
   = \beta/M+(1+\beta/\gamma)\delta-e/\gamma.
\]
This also covers equality of the distance with d. Let \(\delta\) decrease to zero to prove (1). The cuts and fields were fixed separately for each positive \(\delta\). No uniformity of the Subspace Theorem over fields is required.

**What remains.** Shorter excursions can climb and fall many times. The proof does not add (3) over dependent excursions. It leaves both arbitrary bounded-mismatch cycles below the height cap and cycles having no such rotation open.

## The finite peak estimate in Lean

[Peak.lean](Peak.lean) verifies an alternative last step. Write \(B\) for a row layout starting at x, \(d\) for its width and \(\operatorname{mass}(B)\) for the product of its carries. For \(t\) odd steps from x to z followed by the rest of the run up to y, suppose
\[
           2^A\le x\operatorname{mass}(B)K .
\]
For \(t\ge d\) the first d departures form the prescribed row. Then
\[
             2^t z\le 3^d x y K .
\]
Indeed, the prefix clock pays the internal excess, and the suffix takes z to y. The factor paying for the excess cancels the corresponding factor in the row mass estimate. For \(t\le d\) the ordinary growth bound gives \(2^d(z+1)\le3^d(x+1)\) without any clock hypothesis. The file's parameter t in the late case counts only the steps after that first row.

For the written application take \(K=\max(1,\lceil 2^A/(x\operatorname{mass}(B))\rceil)\). The first part of (3) gives \(\log_2 K=o(p)\), since all selected carries occur in the row mass. This gives (1) again by letting \(\delta\) decrease to zero. Constructing such a subexponential K is the number-theoretic step and is outside Lean.
