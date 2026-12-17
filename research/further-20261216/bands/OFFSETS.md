# Several terminal parity words at specified translations

**Proposed written theorem.** The datum here is a *single* random binary input, with every offset specified before sampling. We compare any fixed number of its affine images with independent fair walks, on the lattice of their odd counts, including logarithmic-length **terminal words**. Killing is imposed at the first equality of adjusted counts. For initially separated powers of three this gives a direct result for the actual dynamics without killing.

An intermediate result is exponential concentration of the Fourier energy on sets of arbitrarily small exponential size. It applies to each terminal character together with the count. The proof uses a near-two norm estimate for the whole Fourier operator. A sequence of different approximation cutoffs then handles products of many signs without a sum over translations.

This proof uses elementary arithmetic and probability, including the elementary pair synchronization argument in [PR 231, PAIR][pair], reviewed in §2. It does not assume EffectiveSubspace. The separate [BANDS](BANDS.md) estimate has a stronger decay rate on averaging translations and permits other tests. The references at the end identify the prior results used as models. Neither argument estimates the odd-count histogram on ordinary inputs substantially shorter than the binary period.

## 1. Statements

Let \(T(x)=(3^e x+e)/2,\ e=x\bmod2\), and let \(Q_t\) count odd departures through \(t\) steps. Binary Haar means uniformity modulo every power of two. All logs here are binary. Fix \(d\ge2,\ A\ge1\). Take **any**
\[
 0\le h_1<\cdots<h_d\le n^A,\qquad c_i\in\mathbb Z_2,\qquad
 Y_i=3^{h_i}X+c_i,\qquad X\ \text{binary Haar}.
\]
Put \(G_i(t)=h_i+Q_t(Y_i)\) and stop at
\(\tau=\inf\{t:G_i(t)=G_j(t)\text{ for some }i\ne j\}\).
Write \(M_{n,b}\) for the subprobability law of \(G(n)\) and the \(d\) residues \(T^nY_i\bmod 2^b\) on \(\tau>n\). The residues can equivalently be replaced by the next \(b\) parity bits in each arm. Write \(U_b\) for their independent uniform law. With \(\pi_t(k)=2^{-t}\binom tk\), zero outside \(0\le k\le t\), define
\[
 K_n(g)=1_{g_1<\cdots<g_d}
                   \det\big[\pi_n(g_i-h_j)\big]_{i,j=1}^d .
\]
This is the joint count law of \(d\) independent fair walks killed at first equality. For some \(\delta,\kappa>0\) and all integers \(0\le b\le\kappa\log n\),
\[
 \boxed{\qquad \|M_{n,b}-K_n\otimes U_b\|_1\ll_{d,A} n^{-\delta}.\qquad}       \tag{1}
\]
Here \(\|\cdot\|_1\) is sum of absolute masses. The error is **absolute**. The sharper relative two-arm result of [PR 237, REFLECTION][reflection] remains useful for rare survival.

If the consecutive gaps are at least \(\sqrt n\log n\), either process hits a wall with probability smaller than every inverse power by the binomial maximal bound on each arm. Thus without killing the law of the actual count increments and terminal words is within \(O_{d,A}(n^{-\delta})\) of
\[
             \pi_n^{\otimes d}\otimes U_b .                        \tag{2}
\]
The conclusion holds, for example, over any \(2^{n+b}\) consecutive ordinary inputs \(X\) with positive integer images. In (2), bounded tests of *all* the counts against any nonconstant product of terminal parity signs have expectation \(O_{d,A}(n^{-\delta})\) at every specified offset vector.

The one-arm estimate used below is as follows. Normalize Fourier transforms on a cyclic group of size \(2^k\) by \(2^{-k}\) on the spatial sum. For a length \(m\), an integer \(b\ge1\) and any frequency \(u\bmod 2^b\), set
\[
 F_{q,u}(x)=1_{Q_m(x)=q}\,e(uT^m x/2^b),\qquad
       e(z)=\exp(2\pi\mathrm i z),\qquad x\bmod2^{m+b}.
\]
For every fixed \(a>0\) there is a \(\zeta=\zeta(a)>0\) such that, uniformly in \(m,b,u\),
\[
 \boxed{\quad
 \sum_{q,k:\ |\widehat F_{q,u}(k)|<2^{-am}}
             |\widehat F_{q,u}(k)|^2\ll_a 2^{-\zeta m}.
 \quad}                                                            \tag{3}
\]
The retained set has at most \(2^{2am}\) entries. The character precision \(b\) need not be small in (3).

## 2. Synchronization input

We only need the following qualitative fact. For any fixed positive integer \(z\), the two arms \(X,X+z\) almost surely attain equal counts and equal states simultaneously in finite time. We include the argument of [PAIR][pair] to make explicit the integer-offset restriction in this input.

Use the parity bijection at each finite level. On a prefix of common binary bits, either current state is an odd affine function of the unread binary input, hence fresh Haar. Write the higher-count state as \(3^k\) times the lower-count state plus an **integer** \(c\), initially \(k=0,c=z\). Ties use any fixed orientation. The current parity bits \(e,f\) in this order disagree exactly when \(c\) is odd, a fact known before drawing \(e\). At positive gap the new gap and offset are
\[
             k'=k+f-e,\qquad 2c'=3^f c+f-3^{k'}e .
\]
The count gap at mismatches is a simple symmetric walk until returning to zero. At positive level \(i\) the mean waiting time through the next mismatch is at most \(v_2(3^i-1)+2\). Indeed a match of length \(j\) requires
\((3^i-1)X+c=0\bmod 2^j\) in the current chart. Also \(v_2(3^i-1)\le2+v_2(i)\) by repeated squaring. Thus the first tie from a positive gap is finite almost surely. The expected number of visits to level \(i\) of the embedded walk before the tie is at most \(2i\), since from \(i\) there is probability at least \(1/(2i)\) of absorption before a return, by gambler's ruin.

Let \(J=\sqrt{|c|/3^k}\). The one-step formula, including reorientation after leaving a tie, gives
\[
 \mathbb E[J'\mid\text{past}]\le\chi J+1,\qquad
               \chi=(1+\sqrt3)/(2\sqrt2)<1 .
\]
Choose \(\chi<r<1\). For the process \(r^kJ\), the drift before the tie is at most \(r^{k-1}\), whose total expectation is bounded absolutely by
\(\sum_{i\ge1}2i(v_2(3^i-1)+2)r^{i-1}\).
Stopping first at a bounded time and using Fatou gives an expected value at the tie at most \(r^kJ+C\). Thus at consecutive visits to zero gap, counting consecutive dates separately, the next conditional mean of \(J\) is at most \(\chi J+C+1\). Outside a fixed finite set of integer offsets this has drift at most \(-1\), so that set is reached almost surely in finite visits by summing stopped drifts.

From any offset in that set there is a finite positive-probability trial for fusion. Reverse the tied arms if needed to make \(c>0\). For even \(c\), take both bits even, halving \(c\). For odd \(c\), take \(e=0\) to reach gap one with offset \(u=(3c+1)/2\). Take even lower bits while \(u\) is even to halve it, then an odd lower bit to recover gap zero with offset \((u-1)/2<c\). Repeat. Trial lengths are bounded and success probability is bounded below over the finite set. Restart on returns to the set until fusion. This proves the asserted fact.

## 3. A uniform entropy increment for the Fourier operator

Use counting measure on \(\mathbb Z\times(\mathbb Z/2^b)\) for arrays \(a(q,k)\) of Fourier coefficients, initially of finite support. Define \(V_m a\) by taking the normalized Fourier transform in \(x\bmod2^{b+m}\) of
\[
                         f(q-Q_m(x),T^m x),
\]
where \(f\) is the inverse transform of \(a\) in the second variable. We suppress the starting precision \(b\). Then \(V_{j+m}=V_j V_m\) with the natural change of precision, and \(V_m\) is an \(\ell^2\) isometry. Indeed the parity word and the state modulo \(2^b\) are uniform independent on this larger group.

For a chronological word \(w\) of length \(m\), grade \(j\) and intercept \(D_w\) given by \(2^m T^m x=3^j x+D_w\), direct expansion gives
\[
 (V_m a)(q,h)
    =\sum_{j=0}^m B_j(h)\,a(q-j,3^{-j}h\bmod2^b),\qquad
 B_j(h)=2^{-m}\sum_{w:\,Q_m=j}
             e\big(h3^{-j}D_w/2^{b+m}\big).                       \tag{4}
\]
Use modular inverses of three. For any fixed \(c\bmod 2^b\), the columns \(B_j\) on the \(2^m\) lifts of \(c\) are orthogonal, of squared norms \(\pi_m(j)\). In fact the residues \(-3^{-j}D_w\bmod2^m\) are distinct for all words, by the parity bijection. In particular the projected energy at \((q,c)\) is
\[
         S(q,c)=\sum_{j=0}^m\pi_m(j)|a(q-j,3^{-j}c)|^2.           \tag{5}
\]

For a unit \(\ell^2\) vector write \(\mathcal H(a)\) for the Shannon entropy in bits of the squared magnitudes. We claim, uniformly over initial precision and all such inputs,
\[
                \mathcal H(V_m a)\le\mathcal H(a)+o(m).          \tag{6}
\]
Here and below \(o(m)\) means an upper error whose positive part divided by \(m\) tends to zero.

For each fixed integer \(D>0\), the final frequency of \(V_j a\), sampled with its squared weight, satisfies
\[
  \Pr\{\|h/2^{b+j}\|\ge2^{-D-1}\}=o_{j\to\infty,D}(1),             \tag{7}
\]
where the norm is distance to the nearest integer. The convergence is uniform in \(a,b\). To see this, use Parseval for a shift by one in the spatial variable. If the \(j\)-step words from \(x,x+1\) have fused in both grade and state, the difference vanishes for every \(q\). That event depends only on \(x\bmod 2^j\), because at equal grade the two affine slopes on the unread input agree. On every such prefix, either shifted or unshifted state is uniform modulo \(2^b\) on varying the high part. Hence
\[
 \sum_{h,q}|1-e(h/2^{b+j})|^2 |(V_j a)(q,h)|^2
                \le4\Pr\{\text{no fusion by }j\}.
\]
The right hand side tends to zero by §2, proving (7).

Now pass from \(V_j a\) to \(V_{j+D}a\). By (5) the entropy of the projected law increases by at most \(\log(D+1)\), since it is a mixture of permutations of the previous law with binomial weights. Given that projection, at most one of the \(2^D\) lifts satisfies \(\|h/2^{b+j+D}\|<2^{-D-1}\). Recording the exception bit and then, if necessary, the whole lift costs conditional entropy at most \(1+D\,o_{j\to\infty,D}(1)\) by (7). Sum over successive blocks of fixed length \(D\), bounding a final incomplete block by \(D+\log(D+1)\). The upper limit of the entropy gain per step is at most \((\log(D+1)+1)/D\) for every fixed \(D\). This proves (6).

## 4. From entropy to exponential concentration

We need uniformity in the input dimension in this passage. For every \(\epsilon>0\) there exist \(1<p<2\) and \(C_\epsilon\) such that
\[
 \|V_m a\|_p^p\le C_\epsilon
               2^{\epsilon(2-p)m}\|a\|_p^p\quad(m\ge0).            \tag{8}
\]
First fix a block length \(M\) large enough in (6) for error at most \(\epsilon M\). Put \(p=2-t\) and, preserving complex phases, parameterize the input by
\[
          a_j(t)=\mathrm{phase}(g_j)|g_j|^{2/(2-t)} ,
\]
using zero at zero. Here \(j\) abbreviates a full array index and \(\|g\|_2=1\). This parameterization covers all unit \(\ell^p\) inputs. Natural differentiation at \(t=0\) gives
\[
 \|V_M a(t)\|_{2-t}^{2-t}
  =1+\frac{\ln2}{2}t\big(\mathcal H(V_M g)-\mathcal H(g)\big)
          +O_M(t^2) .                                             \tag{9}
\]
For the derivative, the change in the exponent contributes the output entropy times \(\ln2/2\). The input derivative is \(g_j\ln|g_j|/2\), and isometry gives the negative input entropy times \(\ln2/2\).

We give a uniform justification of the remainder since the number of active grades and the terminal precision may be arbitrarily large. Apply (4) separately at each \((q,c)\) to its \(M+1\) input coordinates. For their values at \(t=0\), divide all by \(\sqrt S\) using (5), omitting zero blocks. The normalized inputs have modulus at most \(2^{M/2}\). Homogeneity of the parameterization followed by the \((2-t)\)-power restores exactly the factor \(S\). Both the first and second derivatives of the normalized inputs are bounded in terms of \(M\) for \(0\le t\le1/4\), by the boundedness of \(r^\alpha|\ln r|^k\) near zero for \(\alpha\ge1,\ k\le2\). For any of the \(2^M\) output coordinates \(z(t)\) of this normalized block, write
\[
 |z|^{2-t}=|z|^2-t|z|^2\ln|z|+O_M(t^2)
\]
using boundedness of \(r^{2-t}\ln^2r\) on the bounded range, with the continuous value at zero. The function \(r^2\ln r\) is Lipschitz there, so \(z(t)\) may be replaced by \(z(0)\) in the linear term. The squared modulus has a uniform second-order remainder. Thus each block's remainder is \(O_M(S t^2)\), summable since \(\sum S=1\). This proves (9).

Choose a fixed small \(t>0\) so that (9) is bounded above by \(2^{\epsilon t M}\), and iterate with the same \(M,t\), using (4) for the bounded-length remainder. This proves (8). Taking a single unit input at \((0,u)\) gives the coefficients of \(F_{q,u}\) in (3). On entries below \(2^{-am}\) use \(|z|^2\le2^{-a(2-p)m}|z|^p\) and take \(\epsilon=a/2\) to get (3).

## 5. The exceptional choices of slope

Take a vector of terminal frequencies \(u_i\bmod2^b\), not all zero, and any binary offsets \(z_i\). For exponents \(g_i\ge0\) consider
\[
 C(g,z;u)=\sum_{q_1,\ldots,q_d}
    \left|\mathbb E_W\prod_i F_{q_i,u_i}(3^{g_i}W+z_i)\right|,      \tag{10}
\]
with one Haar input \(W\). This sum is always at most one. Fix \(\alpha=1/16\). For some \(c_d>0\), uniformly in \(b\),
\[
                   C(g,z;u)\ll_d 2^{-c_d m}                       \tag{11}
\]
except for a set of \(g\) independent of \(z\). For an index \(i\) of least \(v_2(u_i)\), fixing all the other exponents, the exception is contained in at most \(2^{\alpha m}\) classes of \(g_i\) modulo \(2^{m-2}\), for \(m\ge3\).

To see this, for arm \(i\) keep only its Fourier entries of magnitude at least \(2^{-a_i m}\), with parameters chosen below. Each truncation has total support across the grades at most \(2^{2a_i m}\) and sup norm at each grade at most \(2^{a_i m}\), by Parseval and Cauchy–Schwarz. Its error at each grade has \(L^2\) norm \(O_{a_i}(2^{-\zeta(a_i)m/2})\) by (3). Replace arms in order \(1,\ldots,d\). At replacement \(i\) the earlier truncations cost at most \(2^{m\sum_{j<i} a_j}\), while later factors are still bounded by one. Choose \(a_d,\ldots,a_1>0\) successively in this reverse order, with
\[
        2\sum_i a_i\le\alpha,\qquad
        \sum_{j<i}a_j\le\zeta(a_i)/4 .
\]
For instance at each choice impose the bound \(\alpha/(2d)\) and all earlier determined bounds \(\zeta(a_k)/(4d)\) for \(k>i\). The total error summed over grades is exponentially small, since the number of grade tuples is at most \((m+1)^d\).

Every surviving product after averaging over \(W\) needs
\[
                  \sum_i 3^{g_i} k_i=0\pmod{2^{m+b}},              \tag{12}
\]
where \((q_i,k_i)\) is a retained entry in each arm. There are at most \(2^{\alpha m}\) tuples. By (4) we have \(k_i\equiv3^{q_i}u_i\bmod 2^b\). At an index of least \(v_2(u_i)<b\), fixing the other exponents gives at most one class of \(g_i\) modulo \(2^{m-2}\) per tuple. Indeed any two solutions give equal powers of three modulo at least \(2^{m+1}\), and the order of three modulo \(2^j\) is \(2^{j-2}\) for \(j\ge3\). Off these exceptions all truncated averages vanish, proving (11).

For two arms and \(b=1,\ u_1=u_2=1\), the exceptional condition can be given as at most \(2^{\alpha m}\) classes of the difference \(g_2-g_1\bmod 2^{m-2}\) alone. Here both frequencies are odd and one may cancel the first power of three in (12).

## 6. Distribution of the exponents before the terminal block

We prove the estimate
\[
   \sup_g \Pr\{G(n)=g,\ \tau>n\}
                    \ll_{A,d,\epsilon} n^{-d/2+\epsilon}
                               \qquad(\epsilon>0).                \tag{13}
\]
On the first count equality, switch to independent fresh fair bits on all arms for subsequent departures. Write \(\widetilde G\) for the switched counts, equal to the original up to and including the tie. We show (13) for the full switched distribution. Each centered count increment is bounded and has conditional mean zero. For \(t<\tau\), conditional on the first \(t\) input bits, the current states take the form
\[
             T^tY_i=3^{G_i(t)} W+z_i
\]
on the unread Haar input \(W\), with known binary offsets. In fact use \(X=x_0+2^tW\) and apply the affine formula on the given prefix. The parity signs at this date are all a common fresh sign times known signs. Therefore the conditional covariances off the diagonal are one quarter of the pair sign products, known before drawing that fresh bit. After switching the covariances off the diagonal vanish.

**Uniform approximation on long blocks.** For any fixed \(\lambda>0\) the centered switched increment on a block of \(R\ge n^\lambda\) dates divided by \(\sqrt R\) tends in law to \(N(0,I_d/4)\), uniformly over blocks within the horizon and histories at the start. It suffices to show that for each pair the predictable covariance sum is \(o_{\Pr}(R)\) uniformly. We give details using (11).

Consider the original pair stopped at its own first count equality, starting at a fresh history with distinct counts. Until its stop the positive gap is a simple symmetric walk at mismatch dates, with expected duration of each visit to a positive level at most \(O_A(\log n)\) by the congruence test of §2. That test works for arbitrary binary offsets. Each level has at most \(O(\sqrt R)\) expected visits in the first \(R\) jumps by summing the binomial atom bound for the embedded walk. The expected native occupation of each positive level through \(R\) dates is therefore \(O_A(\sqrt R\log n)\), using the conditional duration at each entrance. Outside a probability \(O_B(R^{-B})\) for any fixed \(B\), all visited levels lie within \(\sqrt R\log R\) of the starting value, by maximal Azuma.

Set \(m=\lfloor(\log R)/4\rfloor\). Let \(Z_j\) be the pair sign product on block date \(j\) times the indicator of being before the pair's first tie. For \(j\ge m\) condition at \(j-m\). If already stopped the answer is zero. If the gap then exceeds \(m\), a tie is impossible in those \(m\) steps. By (11) the conditional expectation is \(O(2^{-c_2 m})\) except on the indicated exceptional classes of the gap. Charge one also at the at most \(m\) levels near zero. The expected sum of absolute conditional means is bounded by a constant times
\[
 m+R2^{-c_2m}
 +\sqrt R\log n\left(m+2^{\alpha m}
                   (1+\sqrt R\log R/2^{m-2})\right)+o(1)=o(R).
\]
The \(o(1)\) covers the exceptional range event. Subtracting these conditional means and splitting into \(m+1\) time classes gives martingale differences. The expected maximal absolute sum is \(O(\sqrt{R(m+1)})\) by the \(L^2\) maximal inequality and Cauchy–Schwarz. Hence the maximal stopped sum of the \(Z_j\) is \(o_{\Pr}(R)\). A stop at the first tie of *any* pair takes an initial segment of this sum. This proves the covariance assertion.

For completeness, test any fixed vector of real Fourier parameters \(u\). For centered increments \(V_j\) and their predictable covariance matrices \(A_j\), the conditional expectation of
\[
 \exp\left(\mathrm i\,u\cdot V_j/\sqrt R+
                       u^\top A_j u/(2R)\right)
\]
is \(1+O_{u,d}(R^{-3/2})\) by Taylor expansion. Telescope products, whose moduli are bounded, and use convergence in probability of \(R^{-1}\sum A_j\) to \(I_d/4\). This gives the claimed normal approximation along every sequence of histories.

**From weak approximation to (13).** Let \(P(t,r)\) be the maximal mass of a sup-norm box of radius \(r\) at date \(t\) for the switched counts. For fixed large \(K\) and \(r\ge n^\lambda\), use \(R=\lfloor K^2r^2\rfloor\le t\). Conditional on the prefix at \(t-R\), the mass of a specified terminal box is \(O_d(K^{-d})\) by the uniform normal limit, for all sufficiently large \(n\). Uniformity in the box center follows by tightness and compactness of bounded centers. Tile the possible earlier positions around the target center corrected by \(R/2\) per coordinate, in boxes of side \(Kr\). At shell index \(j\ge0\) there are \(O_d((j+1)^{d-1})\) such boxes, with conditional bound also \(O_d(\exp(-c_d(j-1)_+^2))\) by Azuma. Sum the lesser bounds to get
\[
 P(t,r)\le C_d(\log K)^{d/2}K^{-d}P(t-R,Kr).
\]
Iterate from \(r=n^\lambda,t=n\) until \(r\) first exceeds \(\sqrt n/(2K)\). The lengths of all blocks sum to less than \(n\). There are \((1/2-\lambda)\log_K n+O(1)\) factors. Choosing \(K\) large and \(\lambda\) small proves (13).

## 7. Conditioning at a prescribed date

For nonzero vectors \(u\bmod2^b\) define
\[
 R_n(u)=\sum_g\left|
 \mathbb E\!\left[1_{\{\tau>n,G(n)=g\}}\,
                e\!\left(2^{-b}\sum_i u_iT^nY_i\right)\right]\right|.
\]
We claim that for some \(\delta_0>0\),
\[
                     R_n(u)\ll_{d,A} n^{-\delta_0}               \tag{14}
\]
uniformly in \(b,u\). Condition \(m=\lfloor(\log n)/4\rfloor\) steps before the end, keeping the survival restriction up to that date. If a consecutive gap is then at most \(m\), charge one. Otherwise all powers are still distinct through \(n\). With the prefix fixed the count increment and terminal characters are exactly the experiment in (10). Apply (11), charging one at exceptional prefix exponents. The triangle inequality allows these charges before summing over the final counts.

To bound the bad prefixes, discard deviations from the initial counts plus \((n-m)/2\) of more than \(\sqrt n\log n\) in any coordinate, at superpolynomially small cost. Let \(W=\sqrt n\log n\). In this range there are \(O_d(mW^{d-1})\) tuples near a wall. By §5 there are at most
\[
                  O_d\big(W^{d-1}2^{\alpha m}(1+W/2^{m-2})\big)
\]
exceptional tuples for a fixed \(u\). Apply (13) at \(n-m\) with an arbitrarily small fixed \(\epsilon\) and with height parameter \(2A\), and use (11) on the rest. This gives (14).

In particular for the actual terminal bits the law \(M_{n,b}\) differs in sum norm from \(M_{n,0}\otimes U_b\) by \(O(2^{bd}n^{-\delta_0})\) by Fourier inversion on the residues. This is small for \(b\le\kappa\log n\) with a sufficiently small fixed \(\kappa>0\).

## 8. Counts on the lattice

For \(S\subset\{1,\ldots,d\}\) let
\[
 D_{t,S}(g)=\mathbb E[1_{\{\tau>t,G(t)=g\}}
                          \prod_{i\in S}(-1)^{T^tY_i}].
\]
Thus \(D_{t,\varnothing}=M_{t,0}\). Singletons vanish by the fresh bit. For nonempty \(S\), (14) with \(b=1\) gives
\(\|D_{t,S}\|_1\ll t^{-\delta_0}\) for \(\sqrt n\le t\le n\), with height parameter \(2A\) and possibly decreased exponent.

Let \(P=(\delta_0^{\rm pt}+\delta_1^{\rm pt})/2\) and \(B=(\delta_0^{\rm pt}-\delta_1^{\rm pt})/2\) be measures on integer increments, with superscript denoting point masses. Let \(L_S\) be the tensor product with \(B\) on \(S\) and \(P\) elsewhere. The count recursion in the strictly increasing chamber is
\[
                         M_{t+1,0}=\sum_S L_S*D_{t,S}.             \tag{15}
\]
Indeed a prescribed next bit has indicator \((1\pm(-1)^{T^tY_i})/2\). Extend \(M\) by antisymmetry in the coordinates and extend the indexed \(D\)'s by
\(D_{t,\sigma S}(\sigma g)=\operatorname{sgn}(\sigma)D_{t,S}(g)\) from the chamber, taking zero on walls. Equation (15) now holds everywhere. The sum is alternating, and increments of zero or one cannot carry an input from another open chamber into this one.

Keeping only \(S=\varnothing\) in (15) gives the stated determinant law by convolving the alternating initial mass with independent binomial kernels. For the other terms,
\[
               \|L_\varnothing^{*j}*L_S\|_1\ll_d(1+j)^{-1}
                            \qquad(|S|\ge2).
\]
Indeed each \(B\) costs \(O((1+j)^{-1/2})\) by the sum norm of a binomial first difference, using unimodality. Antisymmetrizing multiplies sum norms by at most \(d!\). The accumulated error through \(n\) is bounded by
\[
 C_{d,A}\left(\sum_{t<\sqrt n}\frac1{n-t}+
          \sum_{\sqrt n\le t<n}\frac{t^{-\delta_0}}{n-t}\right)
                                     \ll_{d,A} n^{-\delta}
\]
for some \(\delta>0\). Together with §7 this proves (1).

## 9. Related work and scope

The scalar synchronization proof is from [PR 231, PAIR][pair]. The use of a Fourier operator on a count index comes from [PR 233, WIENER][wiener] and [PR 237, DUAL][dual]. [PR 237, ENTROPY][entropy] gives a sharper square-root Shannon entropy law for terminal sign spectra. Here we require a uniform entropy increment for arbitrary input arrays and use its near-two consequence (3) to obtain an exponentially small discarded mass. The nested order of truncations in §5 is important for more than two arms.

The coupling and pair estimates of [PR 237, WIDE][wide] give a Brownian comparison for fixed numbers of arms. The iteration for point masses and the reflection argument are adapted from the two-arm [REFLECTION][reflection]. The estimate here does not give a relative local limit at one lattice point or a relative error for rare survival. In particular a common binary tape of \(n+b\) bits is available in (1). Using it unchanged for \(n\) shortcut steps from an ordinary interval with only \(0.21n\) fresh bits would be unjustified.

[pair]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[wiener]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md
[dual]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/DUAL.md
[entropy]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/ENTROPY.md
[wide]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/WIDE.md
[reflection]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/REFLECTION.md
