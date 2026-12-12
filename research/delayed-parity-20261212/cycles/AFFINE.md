# A finite set of shifted valuations cannot give a low-entropy affine prediction away from rational phases

**PROPOSED written theorem.** This result uses classical finite Diophantine type for \(\log_2 3\). It does not use a recent preprint assumption.

On a primitive positive ordinary cycle take odd states \(x_i\) with \(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\), least odd period p, minimum s and \(A=\sum_{i<p}a_i\). Consider a sequence with \(s\to\infty\) and only \(o(p)\) odd states at or above \(4s\). Their heights are unrestricted.

For every fixed \(m\ge1\) there are constants \(C_m,\delta_m>0\) and a positive integer \(B_m\) with the following property. Take **any** chronological shifts \(h_1,\ldots,h_m\) satisfying
\[
      \min_{1\le d\le B_m}\left\|d\,h_j A/p\right\|_{\mathbb R/\mathbb Z}
                   > C_m(p/s)^{1/m}\qquad (1\le j\le m).           \tag{1}
\]
Only the shifts relative to the predicted column must pass this test. They may coincide with each other. Let the prediction error be
\[
                U_i=a_i-b-\sum_{j=1}^m b_j a_{i+h_j},
\]
where all the real coefficients, including b, may vary with the cycle. For uniform cyclic I and every fixed \(k\ge1\), the binary entropy satisfies
\[
 \boxed{\quad
   \liminf \frac1k H(U_I,U_{I+1},\ldots,U_{I+k-1})\ \ge\ \delta_m .
 \quad}                                                          \tag{2}
\]
In particular no such predictor can even approximate the native valuations within a sufficiently small fixed tolerance on all but \(o(p)\) dates. A uniformly positive fraction of errors exceeds that tolerance. Also a zero-entropy correction word cannot make the identity exact, in the sense of the fixed block entropies in (2).

Write \(g=\gcd(A,p)\). The excluded shifts number
\(O_m(g+p(p/s)^{1/m})=o(p)\). Indeed the phases are a grid repeated g times, \(A/p\to\log_2 3\) is irrational in the limit, and \(p=o(s)\) by the elementary parity-word count in [RAYS §3](RAYS.md#3-one-slope-and-few-shifts), which is independent of the arithmetic geometry in that note. A useful special case is that any fixed list of distinct nonzero **bounded chronological offsets** passes (1) for all large s.

The method first eliminates the affine predictor by dilating shifts modulo large primes. A product of differences then gives an integer measurement on a common calendar. Its size is large because of (1), while the angular region where its tags still need separate encoding is short. This extends [MIXED §5](MIXED.md#5-unbounded-excursions-on-a-vanishing-proportion-of-dates) to arbitrary fixed numbers of shifts and to entropy. The order cutoffs for small mixed products there give different information close to rational phases.

## 1. A bounded integer observable

Put \(h_0=0\), \(T^h z_i=z_{i+h}\), \(\Delta_h=T^h-1\). Replace each \(a_i>3\) by one to obtain \(a'_i\). This affects only \(o(p)\) dates because any valuation above three requires \(x_i\ge4s\) for large s. For a cyclic array z denote its length-n block entropy by \(H_n(z)\).

There are integers \(c_0,\ldots,c_m\), \(c_0\ne0,\ |c_j|\le K=m!\,2^m\), such that
\[
 Z=\sum_{j=0}^m c_j T^{h_j}a',
       \qquad H_n(Z)\le H_n(U)+o(n) .                              \tag{3}
\]
The error divided by n tends to zero uniformly in n. To see this, take the differences of all pairs of vectors in \(\{1,2,3\}^{m+1}\) giving the same affine error. Form a matrix with those differences as rows. Its first column is in the span of the others since the real coefficient of the first coordinate is one. Solve that dependence using an independent sublist and a nonsingular minor, and clear by the determinant. The resulting integer dependence c has the stated bound by determinant expansion, also allowing a zero first column with \(c_0=1\). On the finite alphabet the c-combination is a function of the affine error. It predicts Z correctly except on \(o(p)\) dates, where a bounded alphabet suffices to repair it. Recording the exceptional locations by their binary indicators and using subadditivity of entropy costs at most n times the entropy of one indicator plus \(o(n)\). This proves (3).

**Finite fields.** The entropy conclusion (2) and the obstruction to exact prediction hold also over any field of characteristic \(\ell>(m+1)!\,2^{m+1}\), with valuations reduced into that field. In fact form the same integer matrix of pattern differences for pairs with equal errors in the field. Every minor has absolute value at most \((m+1)!\,2^{m+1}\), so the matrix and its submatrix without the first column have their rational ranks unchanged on reduction. The first column is in the span of the others over the field, hence over the rationals. Thus (3) again gives a bounded **integer** observable determined by each nonexceptional error. Everything after (3) works over the integers. This does not give a prediction test in small characteristic, in particular at two or three.

## 2. From a sum of translates to a product of differences

Let \(L\) be the product of the primes at most \(3(m+1)K\). For every integer \(d\ge1\) put
\[
                         P_d=\sum_{j=0}^m c_j T^{d h_j}.
\]
For \(d=1,1+L,\ldots,1+mL\), the array \(P_d a'\) is a deterministic function of boundedly many translates of Z, pointwise. The bound depends only on m, though it can be extremely large.

Indeed for every prime \(\ell>3(m+1)K\) the Frobenius identity in characteristic \(\ell\) gives \(P_{\ell d}\equiv P_d^\ell\bmod\ell\) in the ring of cyclic operators. Knowing \(P_d a'\) at the translates used in \(P_d^{\ell-1}\) determines \(P_{\ell d}a'\) modulo \(\ell\). Its possible values lie in an interval of length at most \(2\sum|c_j|<\ell\) since \(1\le a'_i\le3\). Thus the residue determines the integer. Every prime factor of \(1+jL\) is greater than the cutoff. This proves the assertion by finite iteration from \(P_1a'=Z\).

In the same commutative ring write
\[
            \prod_{j=1}^m (X-T^{Lh_j})=\sum_{\ell=0}^m Q_\ell X^\ell .
\]
Then
\[
       \sum_{\ell=0}^m Q_\ell P_{1+\ell L}
            =c_0 \prod_{j=1}^m (1-T^{Lh_j}).                        \tag{4}
\]
This is evaluation at each \(T^{Lh_j}\), with all terms except \(j=0\) killed. No division by a difference of shifts is required. The right-hand output on \(a'\), divided by its nonzero scalar and with the sign adjusted, is therefore determined by boundedly many translates of Z. We may also take a further difference at shift 1 and replace any of the \(m+1\) shifts by a nonzero bounded signed multiple. The identity \(T^{dt}-1=(T^t-1)\sum_{j<d}T^{jt}\) for positive d and its negative-shift version justify this assertion.

Consequently for any fixed M and shifts
\[
 t_0=d_0,\qquad t_j=d_j Lh_j\quad(1\le j\le m),\qquad
                     0<|d_j|\le M,
\]
we have
\[
 W=\left(\prod_{j=0}^m\Delta_{t_j}\right) a',
      \qquad H_n(W)\le C(m,M) H_n(Z) .                             \tag{5}
\]
Here each n-word of W is a function of at most \(C(m,M)\) translated n-words of Z. This proves (5) by subadditivity and translation invariance. None of these steps assumes that the unshifted valuations are independent.

## 3. Choice of small positive angular steps

Put \(\gamma=\log_2 3\) and use a fixed finite \(\mu\ge2\) with
\[
              \|j\gamma\|\gg_\epsilon j^{1-\mu-\epsilon}.
\]
This is the classical [Baker–Wüstholz input cited in ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md#why-the-finite-hypothesis-holds-for-large-minima). The cycle product gives \(0<A/p-\gamma\ll1/s\), hence \(p\ge s^{1/\mu-o(1)}\).

Fix \(r=m+1,\ \alpha=1/(2\mu)\), and a sufficiently large constant integer M such that
\[
                   r/M<1/2,\qquad \kappa=2^r r/M<\alpha\gamma.
\]
Use \(B_m=LM\) in (1). Take
\(\nu=\tfrac12\min_{1\le j\le M}\|j\gamma\|>0\).
For large s, \(\min_{1\le j\le M}\|j A/p\|>\nu\). By taking the shortest circular gap between the first M multiples, including zero, of each of \(A/p,Lh_1A/p,\ldots,Lh_mA/p\), choose the signed multipliers of (5) so that
\[
 u_j=\{t_j A/p\}\in(0,1/M],\qquad
 u_0\ge\nu,\qquad u_j>C_m(p/s)^{1/m}\quad(j>0).
\]
The points in each gap calculation are distinct by (1) and the choice of \(\nu\). With \(R=s\prod_{j=0}^m u_j\), this gives \(R\ge\nu C_m^m p\). Take \(C_m\) sufficiently large in terms of these fixed constants.

## 4. Recovering an integer from few additional bits

Use the folded calendar in [MIXED §5](MIXED.md#5-unbounded-excursions-on-a-vanishing-proportion-of-dates), recalled here. Start at \(x_0=s\) in the original cycle. Let
\[
 \theta_i=\{iA/p\},\quad b_i=\lfloor(i+1)A/p\rfloor-\lfloor iA/p\rfloor,
 \quad g_i=1+\sum_{j<i}a_j-\lfloor iA/p\rfloor.
\]
Then \(Y_i=2^{g_i}x_i=2s\,2^{\theta_i+E_i}\) with \(|E_i|\le p/s\) from the accumulated logarithmic corrections over a lap. Extend periodically. For each subset J of the r directions put \(t_J=\sum_{j\in J}t_j,\ z_J=\sum_{j\in J} u_j\in[0,r/M]\), with sign \(\epsilon_J=(-1)^{r-|J|}\). Define
\[
 I_{i,J}=\lfloor\theta_i+z_J\rfloor,\quad
 g_{i,J}=I_{i,J}+g_{i+t_J},\quad
 D_i=\sum_J\epsilon_J 2^{I_{i,J}}Y_{i+t_J},\quad
 G_i=\sum_J\epsilon_J g_{i,J},\quad
 F_i=\sum_J\epsilon_J 2^{g_{i,J}} .
\]
The lifted recurrence and the floor identity give
\[
       2^{b_i}D_{i+1}=3D_i+F_i,\qquad
            G_{i+1}-G_i=\left[\left(\prod_{j=0}^m\Delta_{t_j}\right)a\right]_i .
\]
All F are bounded in terms of m, since \(g_i\le2\) for large s. Also
\[
          D_i=2s\,2^{\theta_i}\prod_{j=0}^m(2^{u_j}-1)+O_m(p)
                        \asymp_m R .                              \tag{6}
\]
Indeed each summand before taking signs is \(2s\,2^{\theta_i+z_J+E_{i+t_J}}\). The total error is at most \(12\cdot2^r p\) for large s. The main term is at least \(2(\ln 2)^r R\), so \(C_m\) in §3 can be chosen to make it dominate.

Every \(T_0=\lfloor R^\alpha\rfloor=o(p)\) consecutive dates have distinct D values. A repeat with spacing \(t<T_0\) would imply \(\|t\gamma\|\ll_m t/R\) by iterating the recurrence with bounded F and bounded winding discrepancy, contradicting the choice of \(\alpha\). Take \(n=\lceil\log_3 R\rceil+C\) with C large enough that \(3^n/2>2\max_i|D_i|\).

Mark base dates with \(x_i\ge4s\) or \(\theta_i\) within \(2p/s\) of either endpoint. There are \(o(p)\) of them by the phase grid. At other dates \(g_i\in\{0,1\}\). Mark a column J at i if its base date \(i+t_J\) is marked. By averaging, \(1-o(1)\) of n-windows have all columns unmarked at both endpoints and only \(o(n)\) marks inside, with a cutoff tending to zero sufficiently slowly as a fraction of n. Use these good windows.

Given a fixed n-word of W, the number of possible n-words \((b,F)\) on good windows is at most
\[
                           2^{(\kappa+o(1))n}.                     \tag{7}
\]
Indeed the b word and all wrap masks \(I_{i,J}\) cost \(O_m(\log(n+1))\) bits by the translated angular cuts. Give all the marked positions and the grades there, and also the grades in all columns at dates adjacent to or meeting a mark. This costs \(o(n)\) bits. A run of q marks in one column starts with underlying grade between \(-1\) and 2 and the grade falls by at most one at each step. Thus the total excess above a fall of one in the run is at most \(q+3\), giving \(O(1)^q\) choices by compositions. Use the binomial bound on the sparse positions and record the bounded initial grades as well.

On the remaining edges the increments of G are W, since all relevant valuations are at most three. This determines G throughout each remaining piece from the given boundary grades. Whenever no column wraps and no column is marked, \(F_i=G_i\), because \(2^{g_{i,J}}=1+g_{i,J}\) and the signs sum to zero. All wraps are confined to \(\theta_i\ge1-r/M\). This interval occurs on at most \((r/M+o(1))n\) dates uniformly in the starting phase. Indeed the geometric sum for any fixed nonzero Fourier mode divided by n tends to zero since \(A/p\to\gamma\) irrational, and interval indicators can be bounded by continuous approximations. Give every remaining grade on those dates at cost at most \(2^r\) bits per date. This proves (7).

Each n-word of \((b,F)\) identifies at most one good start per \(T_0\)-interval. For two such occurrences their D values at both endpoints are integers, so their initial difference is divisible by \(2^{\sum b}\ge3^n/2\). The choice of n forces equality, and local distinctness excludes it. Splitting a lap into at most \(\lceil p/T_0\rceil\) intervals, (7) bounds the probability of each W word conditional on a good start by \(O(2^{(\kappa+o(1))n}/T_0)\). Thus
\[
            H_n(W)\ge(\alpha\gamma-\kappa-o(1))n .
\]
Use (5), (3), and \(H_n(U)\le\lceil n/k\rceil H_k(U)\) by stationarity and subadditivity. This proves (2) with any fixed \(\delta_m<(\alpha\gamma-\kappa)/C(m,M)\).

## 5. Fixed tolerance and scope

For the tolerance assertion, suppose along a sequence that \(U_i\to0\) in probability. The laws of the vectors of truncated letters lie on a fixed finite set, so take a convergent subsequence. On every vector of positive limiting mass the affine errors tend to zero, since the fraction altered by truncation is negligible. The corresponding finite system of affine equations must admit an exact solution. Indeed the range of a real matrix is closed, even if the sequence of proposed coefficients is unbounded. With those fixed exact coefficients, the modified residual is zero except on \(o(p)\) dates and takes values in a bounded finite set on the truncated alphabet. Its entropy there tends to zero, contradicting (2) applied to the **truncated** residual, which follows by the same proof because (3) then holds without the error term. A diagonal choice proves the existence of a positive uniform tolerance and a positive lower fraction. This does not bound nonlinear prediction rules or exclude a shift close to one of the finitely many rational phases.


## 6. Sharper exception count for tuples

The proof actually needs only
\[
 \prod_{j=1}^m \sigma(h_j)>C_m^m p/s,\qquad
 \sigma(h)=\min_{1\le d\le B_m}\|dh A/p\| .                          \tag{8}
\]
Indeed use \(u_j\ge\sigma(h_j)>0\) in §3 and take the product, obtaining the same lower bound on R. Thus if all but one shift stay a fixed distance from the indicated rational phases, the remaining shift need only avoid their neighborhoods of radius \(O(p/s)\).

Among ordered m-tuples of shifts the fraction failing (8) is at most
\[
 O_m\!\left(g/p+(p/s)(1+\log_2(s/p))^{m-1}\right).
\]
For uniform h, \(\Pr(\sigma=0)=O_m(g/p)\) by counting solutions of the finitely many congruences. Also \(\Pr(0<\sigma\le t)=O_m(t)\) for all \(t>0\). Below \(g/p\) there are no positive grid values, and above it the ordinary grid count absorbs its own endpoint error. For independent uniform shifts classify each positive value in a dyadic interval \((2^{-j-1},2^{-j}]\). The probability of a given tuple of indices with sum k is \(O_m(2^{-k})\), and there are \(O_m((1+k)^{m-1})\) tuples with that sum. A failing positive product requires \(k\ge\log_2(s/p)-O_m(1)\). Summing proves the estimate.

In particular if \(p\le s^{0.39}\), as in [GROUPED](GROUPED.md) with the additional classical Subspace Theorem, only \(O_m(g p^{m-1})\) tuples fail, and among those with all \(\sigma(h_j)>0\) only \(o(p^{m-1})\) fail. For strict fourfold spread \(g=1\) by the elementary rank rotation of ORDER.

## Finite check

The accompanying Python script check_affine.py verifies the dilation congruence and the exact elimination identity on 2,178 cyclic arrays, including repeated shifts and signs. It separately checks the lifted grade-increment formula on 1,836 examples using arbitrary grades. These checks exercise the algebra. The asymptotic entropy estimate is a written argument.
