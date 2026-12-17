# Several separated powers of three in the terminal parity spectrum

**Proposed written theorems.** The multi-term result assumes the rational case of the new EffectiveSubspace statement. For two terms an older theorem of Yu gives a stronger bound. All constants here are effective, including onset for fixed rational margins in the hypotheses. Their size makes the estimates asymptotic. These results concern large dyadic Fourier coefficients and averages over translations. They leave open correlations at specified translations and the ordinary Collatz problem.

Use the shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\), and write \(b_j(x)=T^j(x)\bmod 2\). The first \(n\) bits give a bijection on residues mod \(2^n\) by successively undoing the two affine steps at decreasing precision. All logs below are binary. Put
\[
 L=\log n,\qquad l=\log L,\qquad s=\lfloor n/L^{1/4}\rfloor.
\]
All statements use sufficiently large \(n\).

## 1. Result on correlations

Fix \(\Lambda>0\). Take integers
\[
 2\le r\le l/(100\log l),\quad 0\le D_i\le\Lambda n,\quad
 |D_i-D_j|\ge n/L^{1/32}\quad(i\ne j).
\]
Let \(a_i\) be odd with \(0<|a_i|\le 2^s\). Fix any functions \(f_i\) of modulus at most one on \(\mathbb Z/2^n\). Suppose each depends on the first \(n-s\) parity bits only through the **counts in consecutive pairs**, with the last unpaired bit, if any, unrestricted. Also allow arbitrary dependence on all of the final \(s\) bits. Suppose at least one function averages to zero over its final \(s\) bits at each fixed prefix.

Take \(X,t_1,\ldots,t_r\) independent uniform modulo \(2^n\). Under ES in §5, for some effective \(c>0\),
\[
 \boxed{\quad
 \mathbb E_{\mathbf t}
 \left|\mathbb E_X\prod_{i=1}^r
           f_i(a_i3^{D_i}X+t_i)\right|^2
 \le 2^{-c L l/r}.\quad}                                      \tag{1}
\]
One translation can be fixed by translating \(X\). Thus for bounded \(r\) the mean square decays faster than any inverse polynomial, and this remains true throughout the displayed growing range of \(r\).

For two functions the following version **does not require ES**. Fix \(0<\theta<\eta\le1\) with \(\eta>1/2\). Use \(s=\lfloor n^\theta\rfloor\) throughout this paragraph, and assume \(|D_1-D_2|\ge c_1 n^\eta\) for any fixed \(c_1>0\). Then the bound in (1) improves to
\[
                         2^{-c L^2/l}.                           \tag{2}
\]

**Example.** The terminal sign \((-1)^{b_{n-1}(x)}\) multiplied by any bounded test of the total grade through \(n-1\) has the required mean zero. For a fixed number of slopes, the signs remain nearly independent of one another and of the whole vector of those grades in the following precise sense. Write \(Z\) for the vector of final signs and \(G\) for the vector of grades through \(n-1\) at the indicated arguments. For each translation vector take the law over \(X\). The mean over translations of
\[
 d_{\rm TV}\!\left(\mathcal L(Z,G),\,
      \mathrm{Unif}(\{-1,1\}^r)\otimes\mathcal L(G)\right)
\]
is at most \(2^{-c'Ll}\) under ES. For two slopes it is at most \(2^{-c'L^2/l}\) under the assumptions of (2). Indeed, expand the indicator of a sign pattern in sign products. Each term with a nonempty set of signs, multiplied by the indicators of the specified grades on all coordinates, has the bound above by Cauchy–Schwarz. There are at most \(n^r\) grade patterns. The product measure includes the actual joint grade law. This estimate gives no independence of those grades among themselves.

The two-slope precedents are [PR 237, SEPARATION][separation] and [PR 243, ENERGY][energy], both using an ineffective Subspace Theorem. We adapt the logarithmic cost of long runs from [PR 243, DYADIC][dyadic]. The new argument uses a common cutoff among many frequency paths. Averaging the *sum* of coefficient costs across cuts keeps the loss linear in the number of paths. At the selected cutoff, one column per participating frequency suffices in ES.

## 2. A weighted spectral statement

Let \(I\) be a compact subinterval of \((0,\log_3 2)\) and \(p_i\in I\). Generate the \(n\) parity bits independently with bias \(p_i\), and let \(X_i\) be their source residue. Let \(F_i\) be bounded in modulus by one and obey the pair-count condition of §1. The mean-zero condition is unnecessary here. Define
\[
 U_i(v)=\mathbb E[F_i(X_i)e(-vX_i/2^n)],
               \qquad e(t)=\exp(2\pi\mathrm i t).
\]
We claim the following for residues \(v_i\) with at least one of order greater than \(2^{n-s}\). Now the \(a_i\) may be **any** nonzero integers of magnitude at most \(2^s\), and the spacing hypothesis applies to the adjusted numbers \(D_i+p_i n\). Under the multi-term assumptions and ES,
\[
 \sum_i a_i3^{D_i}v_i=0\pmod{2^n}
 \quad\Longrightarrow\quad
                 \min_i |U_i(v_i)|\le 2^{-cLl/r}.               \tag{3}
\]
Under the two-term assumptions, including adjusted spacing, the right side can be replaced by (2) without ES. Zero frequencies among the other terms are allowed in (3).

To deduce (1), use \(p_i=1/2\). The Fourier transform of the coordinate with the mean-zero condition vanishes at order at most \(2^{n-s}\), since these characters depend only on the prefix. By orthogonality in the translations the left side of (1) is
\[
           \sum_{\sum_i a_i3^{D_i}v_i=0\ (2^n)}\prod_i|U_i(v_i)|^2.
\]
On the support one factor is small by (3). Sum over which factor, use the small bound, and sum the others freely using Parseval. For fixed others the missing index is determined because its multiplier is odd. This gives \(r\,2^{-2cLl/r}\), which suffices after decreasing \(c\). The two-term case is identical.

## 3. A path from a coefficient

We give details of the probability estimate used below, to specify the uniformity when the saving grows. Omit the subscript \(i\). Let \(v=2^e w\) with \(w\) odd, \(N=n-e\), and \(e\le n/3\). Use
\[
 m=\min\{\lfloor(n-s)/2\rfloor,\lfloor(N-1)/2\rfloor\}.
\]
Let \(r_j\in\{0,1,2\}\) be the counts in these first \(m\) pairs, iid with law \(\operatorname{Bin}(2,p)\), and put \(R_j=\sum_{i<j}r_i\). Use the dyadic character group \(\mathbb Z[1/2]/\mathbb Z\). In this group division by three is unique. With centered representatives in \((-1/2,1/2]\) write
\[
 x_j=4^j3^{-R_j}w/2^N,\qquad
 3^{r_j}x_{j+1}=4x_j+d_j,\qquad d_j\in\mathbb Z,\quad |d_j|\le7.
\]
All \(x_j\) are nonzero dyadic rationals. Call a nonzero \(d_j\) a jump.

**Path lemma.** If \(0\le M\le L^2/l\) and \(|U(v)|\ge2^{-M}\), one can choose counts such that

* \(|R_j-2pj|\le \sqrt n L\) for every \(j\),
* there are \(O_I(1+M)\) jumps,
* there are \(O_I(1+M/L)\) maximal runs of zero labels of length at least \(2\sqrt n\).

All constants are independent of \(F,v,p\in I\) with the indicated restrictions.

**Proof.** Conditional on all counts and the remaining bits, swapping the two orders of a mixed pair changes the phase by \(3^{-1}x_j\) up to sign. Indeed the two chronological intercepts in \(4T^2x=3x+D\) are 1 and 2. The full intercept is the sum of pair contributions scaled by powers of two and by later grades, so the order averages factor. Thus
\[
 |U(v)|\le \mathbb E W,\qquad
 W=\prod_{j:r_j=1}|\cos(\pi(3^{-1}x_j))|.
\]
Here the division uses dyadic characters. If \(|x_j|\ge1/18\), the factor at a mixed pair is at most \(\cos(\pi/54)<1\). This condition is known before drawing the count and mixed pairs have probability bounded below on \(I\). At a jump one of \(|x_j|,|x_{j+1}|\) is at least \(1/18\), since \(4+3^{r_j}\le13\). Iterating conditional expectations gives \(\mathbb E[W2^{\delta J}]\le C\) for some \(\delta>0\), where \(J\) counts jumps and the final site costs a bounded factor. Thus we may discard \(J>C_0(1+M)\) at weighted cost less than \(2^{-M}/8\).

Choose a fixed \(\beta>0\) so that \(2p\ge 2\beta\) and \(2p\log 3\le2-2\beta\) on \(I\). By bounded-increment concentration and a union bound we may require the first bullet and also
\[
 \beta h\le R_{j+h}-R_j,\qquad
 (R_{j+h}-R_j)\log 3\le(2-\beta)h\qquad(h\ge n^{1/100})          \tag{4}
\]
on all available intervals. The exceptional probability is \(O(2^{-c_I L^2})\).

Scan from the first unused site \(z\) to the next jump \(t=z+h\), then include \(H=\lfloor n^{1/10}\rfloor\) steps beginning at that jump and resume. If there is no jump or insufficient room, finish the scan. There is at most one such final interval. Each actual zero run of length at least \(2\sqrt n\) followed by a jump gives a distinct interval with \(h\ge\sqrt n\), except possibly the final interval. The scan can have missed at most \(H\) initial zeroes of that run.

For these long completed intervals, write \(V_j=v_3(x_j)\) and \(b=R_t-R_z\). Before the jump
\[
                    x_t=4^h3^{-b}x_z,\qquad V_t=V_z-b.
\]
The following alternatives show that each such interval either contains \(\gg_I L\) jumps under (4) or has an exceptional outcome whose conditional probability at entrance is \(O_I(n^{-c_I})\) under the original count law.

1. If \(|x_t|\ge1/8\) and \(V_t\le2H\), then there are at most \(2H+1\) choices for \(b\), and at most two possible \(h\) per choice by real size. Each fixed count atom at fixed \(h\ge\sqrt n\) has probability \(O_I(n^{-1/4})\) by the binomial atom bound. Declare this alternative exceptional.

2. If \(|x_t|\ge1/8\) and \(V_t>2H\), define
\[
 A_j=4^j3^{-S_j}x_t-x_{t+j},\qquad S_j=R_{t+j}-R_t\quad(0\le j\le H).
\]
These are integers. The recurrence gives denominators dividing \(3^{S_j}\) and both terms are integral at three. They have magnitude at most \(4^j\) and are nonzero for \(j\ge n^{1/100}\) by (4). A zero run of length \(k\) from such a date forces \(3^{S_{j+k}-S_j}\mid A_j\), hence \(k\le C_I j\) by (4), also trivially for shorter runs. Advancing from \(\lceil n^{1/100}\rceil\) to \(H\) by one run and one jump at a time can increase the date by only a bounded factor per jump. Thus there are \(\gg_I L\) jumps.

3. If \(|x_t|<1/8\), a nonzero \(d_t\) has magnitude strictly less than \(3^{r_t}\). Trit integrality of \(x_{t+1}\) forces \(V_t<r_t\le2\). For \(P=\lceil C_1 L\rceil\), declare an exception if the first \(P\) steps from \(t\) contain fewer than \(\epsilon P\) jumps. For each possible \(h\) the future counts beginning at \(t\) are independent of the first \(h\) counts. In the union bound over \(h\), use a common independent string of \(P\) future counts, sum over the candidates, and then average that string. If its sum \(R\) is less than \(pP\), even the union bound costs at most \(n\exp(-c_I P)\).

   For any fixed future string of sum \(R\ge pP\), its labels give a known integer \(Z\) in \(3^R x_{t+P}=4^P x_t+Z\). Hence
   \[
     4^{P+h}3^{V_t}(3^{-V_z}x_z)\equiv-Z\pmod {3^R}.
   \]
   The parentheses give a known unit. For each \(V_t=0,1\) there is at most one candidate \(h\) since the order of four modulo \(3^{R-V_t}\) is \(3^{R-V_t-1}>n\) for large \(C_1\). The order follows by successive cubing. The count \(b\) is then specified as well. There are at most \(2^{o_\epsilon(1)P}\) strings of labels with fewer than \(\epsilon P\) jumps, by counting supports and using 14 nonzero labels. Take \(C_1\) large and then \(\epsilon\) sufficiently small. The same binomial atom bound for \(b\) proves the required estimate.

These exceptions are measurable by the end of each scan interval. If \(J\le C_0(1+M)\), the probability of \(k\) or more exceptional intervals is at most
\[
              \binom{\lceil C_0(1+M)\rceil+1}{k}
                                  (C_I n^{-c_I})^k
\]
by iterated conditioning at the specified entrances, padding the scan with empty intervals if needed. Take \(k=\lceil C_2(1+M/L)\rceil\). This bound is below \(2^{-M}/8\) for large \(C_2\) since \(M\le L^2/l\). Every other long interval costs \(\gg_I L\) jumps. The intervals used for charging are disjoint. Combining the discarded weights proves the path lemma.

## 4. The common cutoff

For each path from §3 put \(Z_j=2^{n-2j}x_j\), a nonzero integer of two-order \(e\). Then
\[
 v\equiv Z_0\pmod{2^n},\quad
 3^{r_j}Z_{j+1}=Z_j+2^{b_j}d_j,\qquad b_j=n-2j-2.                \tag{5}
\]
Let \(b_*=n-2m\), so \(e+1\le b_*\le\max(s+1,e+2)\). All jump positions \(b_j\ge b_*\) can be covered by \(O_I(1+M/L)\) clusters of diameter \(O_I(\sqrt n(1+M))\). Indeed split at zero runs of length at least \(2\sqrt n\).

For a positive integer \(H<n/3\) omit the path if \(e\ge H\), including a zero frequency by setting \(e=n\). Otherwise define
\[
 B(H)=\max\big(\{b_*\}\cup\{b_j:d_j\ne0,\ b_j<H\}\big).
\]
Let \(k\) be the first jump with \(b_k<H\), or \(m\) if there is none. Through the earlier steps (5) gives \(v\equiv3^{R_k}Z_k\pmod{2^H}\). Put \(R=R_k\). Then for any multiplier \(a\ne0\),
\[
 av\equiv 3^R C\pmod {2^H},\qquad
 C\in\mathbb Z\setminus\{0\},\qquad v_2(C)=e+v_2(a),
\]
\[
        \log|C|\le\log|a|+4(B(H)+L),\qquad
        |R-pn|\le B(H)+2+\sqrt n L .                            \tag{6}
\]
Indeed \(C=aZ_k\), \(n-2k\le B(H)+2\), and \(|Z_k|\le 2^{n-2k-1}\). The grade estimate is the first bullet of the path lemma.

For the multi-term case use all dyadic integer cutoffs
\[
                   n/L^{1/12}\le H\le n/L^{1/24}.
\]
There are \(\gg l\) choices. A path is only needed if \(e<n/L^{1/24}\), so §3 always applies when it is needed. On writing \(B(H)=0\) at omitted paths, we have
\[
                  \sum_H B(H)/H\ll_I 1+M/L.                     \tag{7}
\]
Indeed the terminal position costs \(O(1)\) by summing \((s+e+2)/H\) for \(H>e\). A cluster of minimum position \(b\) and width \(w\) costs at most \(\sum_{H>b}(b+w)/H=O(1)\) since \(w=o(n/L^{1/12})\). This also explains the use of the combined charge in (7), which need not locate a completely empty interval at any prescribed scale.

Suppose (3) fails with \(M=cLl/r\). Choose the paths and sum (6)–(7) over them. The sum over all cutoffs of \(H^{-1}\sum_{i:e_i<H}\log|C_i|\) is \(O_I(r+c l)\), since \(s\ll n/L^{1/12}\). As \(r=o(l)\), choosing \(c\) sufficiently small gives a cutoff with
\[
             \sum_{i:e_i<H}\log|C_i|\le H/4.                    \tag{8}
\]
There is at least one participating index by hypothesis. Write \(Y_i=3^{D_i+R_i}C_i\) on these indices. Their sum is divisible by \(2^H\). A singleton cannot satisfy this divisibility by (8). Furthermore their three-orders differ pairwise by at least \(n/(2L^{1/32})\) for large \(n\), by (6), (8), \(B(H)\le H+2\), and the assumed adjusted spacing.

## 5. The effective arithmetic step

Use the following rational hypothesis ES. It is the \(K=\mathbb Q\), \(T=\{2,3\}\) specialization of the published [EffectiveSubspace statement][es], with blob SHA \(\mathtt{d8bac596e7258b928c189842cb234cb181e6bb5d}\). The statement file declares the goal. This note does not check the Lean proof of that input. The [verification page][mit] describes the project.

Let \(x\) be a nonzero integer vector in dimension \(d\ge2\), \(h(x)\) the binary log of the largest coordinate magnitude after primitive scaling. At each of \(\infty,2,3\) choose an independent frame of \(d\) forms from the coordinate forms and their sum. Use \(|p|_p=p^{-1}\). For integral \(u\ge1\) put
\[
 B(d,u)=2^{(16(2d+2))^{3d+70}\,2^7 u^6
                              (\lfloor\log(2u)\rfloor+1)^7}.
\]
If
\[
 \prod_{v=\infty,2,3}\prod_{j=1}^d |L_{vj}(x)|_v\le2^{-h(x)/u},
       \qquad h(x)>6 B(d,u),
\]
then there is a nonzero integer vector \(y\) with
\[
                y\cdot x=0,\qquad
                \log\|y\|_\infty\le2\cdot4^d(d+1)^2 .            \tag{9}
\]
Indeed the listed forms have height zero. The source parameter is \(u-1\) and the field discriminant is 1. The product of the three sup norms of \(x\) is at least \(2^{h(x)}\) since the omitted finite norms are at most one. Normalizing the input inequality therefore gives the required exponent \(d+1/u\). Conversion from natural logs allows the constants 6 and 2, using primitive integer coordinates for the output.

Apply this statement to the \(d\) participating \(Y_i\) with coordinate frames, replacing the first coordinate form at two by the sum. At each coordinate
\[
           |Y_i|_\infty|Y_i|_2|Y_i|_3\le |C_i|.
\]
The replacement saves a factor at most \(2^{-H+v_2(Y_1)}\le 2^{-3H/4}\), even if the sum is zero. The product is thus at most \(2^{-H/2}\). The distinct three-orders and the ordinary size bound give
\[
            n/(2L^{1/32})\le h(Y)\le 4(1+\Lambda)n.
\]
For the lower bound the primitive vector still has a coordinate divisible by a power of three of exponent at least the indicated difference. Choose \(u=\lceil 10(1+\Lambda)L^{1/12}\rceil\). The product inequality follows from \(H\ge n/L^{1/12}\). Also
\[
 \log B(d,u)\le L^{1/2+3/100+o(1)}\le L^{3/4}
\]
since \(d\le l/(100\log l)\). Thus the height threshold is satisfied. By (9) the nonzero coefficients have three-orders at most \(2\cdot4^d(d+1)^2=o(n/L^{1/32})\). In a putative relation the term of least three-order is unique, which is impossible. This proves (3).

## 6. Two terms by a logarithmic form

Use [Yu's estimate, Theorem G in Bugeaud's notes][yu]. For nonzero odd integers \(u,v\), an integer \(E\ge1\) and \(3^E u\ne v\), it gives
\[
         v_2(3^E u/v-1)\le C(1+\log\max(|u|,|v|))\log(2+E)       \tag{10}
\]
with an effective absolute constant. This takes the two rational bases \(3,u/v\), exponents \(E,1\) and prime 2. It requires no multiplicative independence.

Assume both coefficients have magnitude at least \(2^{-M}\), with \(M=cL^2/l\). At least one \(e_i<s\). A relation forces
\[
              e_1+v_2(a_1)=e_2+v_2(a_2)\le 2s
\]
since the lesser order, if unique, would be below \(n\). Fix
\[
                 \max(1/2,\theta)<\alpha<\beta<\eta .
\]
Use contiguous annuli \([H/B,H)\) where \(B=\lceil C_3 L\rceil\), starting with lower endpoint \(\lceil n^\alpha\rceil\) and continuing while \(H\le n^\beta\). There are \(\gg_{\alpha,\beta}L/l\) annuli. The two paths together have \(O_I(1+cL/l)\) clusters, each shorter than the smallest annulus, and hence each meets at most two. Choose \(C_3\) sufficiently large for (10) and \(c\) sufficiently small. There is an annulus free of both sets of jump positions.

At that cutoff \(H\), (6) applies with \(B_i(H)\le H/B\) on both paths, since \(s,e_i=o(n^\alpha)\). Thus \(\log|C_i|\le 6H/B\) for large \(n\). The exponents \(D_i+R_i\) differ by \(E\ge c_1 n^\eta/2\), and \(E=O_\Lambda(n)\). After removing the smaller power of three and the common two-power we have
\[
       3^E u\equiv v\pmod {2^{H-2s}},\qquad
              0<|u|,|v|\le2^{6H/B},\quad u,v\text{ odd}.
\]
The sides cannot be equal as integers by size. Equation (10) bounds the order by \(O(H L/B)\), below \(H/2\) by our choice of \(C_3\). This contradiction proves (2) and the claimed weighted version.

## 7. Consequence for localization by grade

For iid Bernoulli-\(p\) source bits write \(Q_n\) for their sum and
\[
 P_{n,q}(v)=\mathbb E[1_{Q_n=q} e(-vX/2^n)].
\]
For every odd \(v\) and \(q,q'\) at distance \(D\),
\[
 \min(|P_{n,q}(v)|,|P_{n,q'}(v)|)
   \ll_I n^{-1/2}\,
  2^{-c_I(\log(4+D))^2/\log\log(4+D)} .                           \tag{11}
\]
In particular the grade envelope has a uniform effective tail about any maximizing grade. This quantifies [ENERGY (9)][energy].

For \(D\ge10\) take \(t=\lfloor D/5\rfloor\) and condition on the prefix of length \(n-t\). At prefix grade \(j\) the source residue is an affine function of the suffix source with linear coefficient \(2^{n-t}3^{-j}\). The modulus of the prefix average restricted to this grade is \(O_I(n^{-1/2})\) by the binomial bound. Therefore
\[
 |P_{n,q}(v)|\ll_I n^{-1/2}(t+1)
         \max_{0\le q-j\le t}|P_{t,q-j}(3^{-j}v)|.
\]
The two maximizing suffix arguments for \(q,q'\) differ by a factor of \(3^d\) in one direction, with \(4t\le d\le8t\). The two-term weighted statement applies at length \(t\) with the grade indicator tests and multipliers \(1,-1\), and with exponents 0 and \(d\) assigned to give the congruence. This proves (11), absorbing the polynomial factor by decreasing \(c_I\). Bounded \(D\) follows from the binomial bound.

[separation]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/SEPARATION.md
[energy]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/ENERGY.md
[dyadic]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/DYADIC.md
[es]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean
[mit]: https://math.mit.edu/~drew/alpoge-anon-claude/index.html
[yu]: https://www.birs.ca/workshops/2012/12ss131/files/bugeaud_LFL.pdf#page=6
