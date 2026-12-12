# Concentration at zero on every binary and ternary cut

**PROPOSED written theorem with an integer certificate.** We sharpen [PR 234, WIENER](https://github.com/GettysburgResearch/collatz/blob/a2a9f86386104868e86467ff9da79f3a6c3ed86f/research/integer-fibres-20261212/cycles/WIENER.md). The bound for the full mean drops from exponent 0.2284 to 0.211. The forcing estimate works on a wider range of lengths, and at every cut between the binary and ternary factors simultaneously. There is a limitation on using both primes. On the short interval the two versions of each phase agree to exponential precision.

Consider \(M\) successive **distinct** positive odd integers, with \(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\), on a segment or a primitive lap. Suppose
\[
 x_i\ge S,\qquad \#\{i:x_i\ge4S\}\le10^{-6}M,\qquad
               M\ge S^{1/3-o(1)},\qquad S\to\infty.
\]
For any n with
\[
 Q=3^n,\quad S=Q^\lambda,\qquad 0.640\le\lambda\le0.715,\qquad
                          K=\lfloor Q/(32S)\rfloor
\]
the following holds. There is a winding calendar \(b_i=B_{i+1}-B_i\), where
\[
  B_i=\lfloor u+i\gamma+e_i\rfloor,\qquad
  \gamma=\log_2 3,\quad 0\le u<1,\quad e_0=0,\quad
                          0\le e_{i+1}-e_i\le1/S .
\]
Join every winding one with the next date if present. Leave other dates as singletons. For each letter start i with length l put
\[
  A_i=3^{i+l},\quad D_i=2^{B_n-B_i},\qquad
    t_i(k)=k\frac{D_i^{-1}\bmod A_i}{A_i},\quad
    z_i(k)=-k\frac{A_i^{-1}\bmod D_i}{D_i} .
\]
Write \(p_1(X)=1+X, p_2(X)=1+X^2+X^5\),
\(P_l(v)=|p_l(\exp(2\pi\mathrm i v))|+2^{-18}\). At a letter boundary j, including both ends, define
\[
    W_j(k)=\prod_{i<j}P_l(t_i(k))\prod_{i\ge j}P_l(z_i(k)),
                 \qquad M_j=3^j2^{B_n-B_j}.
\]
All products are over letter starts. Then simultaneously at **every** boundary
\[
   \boxed{\quad
   \frac1K\sum_{1\le k<K}W_j(k)> Q^{\lambda/3-0.0005},
    \qquad
   \frac1{M_j}\sum_{k\bmod M_j}W_j(k)<Q^{0.211}.
   \quad}                                                         \tag{1}
\]
The second bound is uniform over every calendar above. When all states are below \(4S\) the first holds for **every** mechanical calendar (all \(e_i=0\)), with \(0.0005\) replaced by any fixed positive number, using finite Diophantine type for this last quantifier as in WIENER §4. In particular when \(\lambda\) is within 0.001 of 0.715 the ratio exceeds \(Q^{0.026}\) eventually.

Applying the test to distinct primitive cycles with minimum S satisfying the marked proportion hypothesis uses the extra external hypothesis \(\mu(\log_2 3)\le3\) stated in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11), only to ensure the length lower bound. Indeed the total valuation divided by the period exceeds \(\gamma\) by at most \(1/S\). No such input is needed under the displayed length hypothesis.

## 1. The two prime directions

With \(Y_i=2^{g_i}x_i\in[2S,4S)\) the update is \(2^{b_i}Y_{i+1}=3Y_i+2^{g_i}\). The windings come from the given calendar, since the fractional parts of \(\log_2(Y_i/(2S))\) advance by \(\gamma+\log_2(1+1/(3x_i))\). On dates with \(x_i<4S\), the tags are \(1+w_i\) with a bit \(w_i\). A winding one requires \(w_i\le w_{i+1}\) when both dates are low, since \(a_i=b_i+g_{i+1}-g_i\ge1\). On these pairs the variable carry \(3w_i+2w_{i+1}\) runs over \(0,2,5\). The singleton variable carry is 0 or 1.

To explain the mixed product, first suppose all dates are low. For the residue of \(Y_j\bmod 3^j\) read a letter to the left through the forward recurrence. Its coefficient is \(3^{j-i-l}2^{B_i-B_j}\). For \(Y_j\bmod 2^{B_n-B_j}\), reading backwards from n, the corresponding right coefficient is \(-2^{B_i-B_j}3^{j-i-l}\). Apply the Chinese remainder theorem to the character \(\exp(2\pi\mathrm ikY_j/M_j)\). On the two sides its arguments per unit carry are precisely \(t_i(k)\) and \(z_i(k)\), respectively. Constant tags contribute a common phase. This is the unregularized product for a free list of letter choices.

In fact for every i
\[
                    t_i(k)-z_i(k)\equiv k/(A_iD_i)\pmod1,           \tag{2}
\]
since the numerator at k equal to one reduces to 1 modulo both coprime factors. Here \(A_iD_i\asymp Q\). Each \(\log P_l\) is Lipschitz with an absolute constant, by the positive regularizer. For \(|k|<K\), (2) gives
\[
          W_j(k)/W_n(k)=\exp(O(n/S))                               \tag{3}
\]
uniformly, even if the choice between the two arguments is made separately at every letter. This blocks a shortcut that treats the two short products as independent witnesses. Over the full period the two halves really are independent by the Chinese remainder theorem.

## 2. A complete first moment at either prime

Write R for the pair with windings 12, and T for the singleton with winding 2. Up to bounded ends the calendar splits into blocks RTR and RTRR. Indeed the patterns 11, 222, 22122 and 1212121 are forbidden by the winding sums over 2, 3, 5, 7 dates, respectively. A T occurs at the second 2 in 22. Between successive T's lie two or three R's. Allocate the R immediately before each T to start its block. This is a shift of the partition in [PR 229, MASK](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/MASK.md). For an interval of m dates the respective block counts are
\[
                         (7\gamma-11)m+O(1),\quad (8-5\gamma)m+O(1).
\]
This follows by counting total length and the number of singleton twos.

For a block of length h, let \(B'_i\) be the winding sums from its start, reindex its dates from zero, set \(q=3^h\) and put
\[
       G(v)=\prod_{i\text{ in the block}}P_l(3^{h-i-l}2^{B'_i}v).
\]
Uniformly in the real parameter v the integer checks give
\[
       \frac1q\sum_{k=0}^{q-1}G(v+k/q)
          \le\begin{cases}3.192085<q^{423/2000}& h=5,\\
                           5.044935<q^{421/2000}& h=7.
             \end{cases}                                            \tag{4}
\]
To use this, on an arbitrary consecutive segment of m dates take the product G with the same definition, using its own internal calendar and replacing h by m. Its average on any translate of the grid with denominator \(3^m\) is bounded by the product of (4) over its blocks up to a fixed constant. To see this, average first over increments \(k/3^h\) for the **last** block. All earlier factors are unchanged, and the common power of two multiplying the last block's argument merely permutes the grid. Upon removing this block the earlier argument is multiplied by \(3^h\), leaving exactly the grid of denominator \(3^{m-h}\). Cut fragments at the ends may be bounded trivially. The resulting estimate is
\[
       O(3^{\rho m}),\qquad
       \rho=\frac{5\cdot423(7\gamma-11)+7\cdot421(8-5\gamma)}{2000}
                     <0.211.                                       \tag{5}
\]
In particular the same estimate holds for the circle integral by averaging over the translate.

Now take a grid with denominator \(D=2^{B'_m}\asymp3^m\). Its complete mean is \(O((m+1)3^{\rho m})\). Indeed the log of the product has Lipschitz constant \(O((m+1)3^m)\) by the bounded winding discrepancy. Around each grid point an interval of radius \(c/((m+1)3^m)\), with c a sufficiently small absolute constant, has product within a fixed factor of the sampled value. The intervals are disjoint, so the circle integral gives this estimate.

The left part of \(W_j\) is the ternary grid sample of its internal product, since the extra multiplier on k is the unit \(2^{-B_n}\) modulo \(3^j\). The right part is the binary grid sample with extra multiplier \(-3^{-n}\) modulo \(2^{B_n-B_j}\). The separate upper bounds multiply over a full period. Their product is \(O((n+1)Q^\rho)\), proving the second half of (1) by strictness in (5).

### Integer certificate for (4)

Run `python3 -B check_wiener.py`. Here are the error details. Without the regularizer, G is the magnitude of a polynomial whose exponent list H starts at 0. Append a letter of length l by replacing each old exponent a by \(3^l a+2^{B'_i}d\) for each allowed carry d. For both block lengths write \(D=\max H\). Center the complex polynomial by shifting all its frequencies by \(-D/2\), which leaves its magnitude unchanged. Its second derivative has magnitude at most
\[
                       10\sum_{a\in H}(2a-D)^2
\]
using \(\pi^2<10\). Interpolating the centered polynomial linearly between samples at spacing \(1/(96q)\) thus costs at most this quantity divided by \(8(96q)^2\), by the integrated second derivative remainder. The magnitude of the interpolant is bounded by the interpolation of the two magnitudes. Apply this to the entire translated average, retaining the largest of 96 sampled means.

The sample values use fixed-point integer complex arithmetic at scale \(10^{19}\). Machin's formula and the alternating series for arctangent enclose \(\pi\), and the first five Taylor terms of cosine and sine give a root to within two units in each coordinate. Each further power adds at most ten units of error in absolute value by the triangle inequality and the bound two on the previous approximate modulus. The bound is preserved by induction for the entire table. Integer square roots rounded up and the accumulated errors majorize the sampled means. Restoring the regularizer \(u=2^{-18}\) costs at most \((2+u)(3+u)^{\#R}-2\cdot3^{\#R}\), by expanding out every term containing u. The final power comparisons are integer inequalities.

## 3. Forcing the short average

We recall the [WIENER](https://github.com/GettysburgResearch/collatz/blob/a2a9f86386104868e86467ff9da79f3a6c3ed86f/research/integer-fibres-20261212/cycles/WIENER.md) count with the changes of length and regularizer made explicit. Mark dates with \(x_i\ge4S\). At least \(0.8 M\) windows of length n have low endpoints and at most \(d n\) marked departures for \(d=10^{-5}\), by averaging. There are \(2^{o(n)}\) calendars. For example, split into pieces of length at most \((\log_3 S)/2\), each giving an ordinary mechanical word since the accumulated error is smaller than the separation of any two unperturbed cuts. This separation is \(\gg S^{-1/2}\) by the difference of unequal powers. A phase adjustment can cross at most one cut, and the zero cut cannot be crossed because the initial error is zero. There are a bounded number of pieces with linearly many choices each.

Specify marked positions and their grades as well. A run of r marks starts at grade \(-1\), with each subsequent fall by at most one. The nonnegative deficits from a fall of one total at most r, giving at most \(4^r\) possibilities per run. Including the binomial position choices, the total class count is at most \(2^{n(d\log_2(3/d)+2d+o(1))}<Q^{0.0002}\). Fix a largest class. Freeze the at most \(dn\) remaining low bits paired with a mark, at cost \(2^{dn}\). There remain \(H\ge Q^{\lambda/3-0.0002-d/\gamma-o(1)}\) distinct folded endpoints. Their residues modulo Q are distinct since \(4S<Q\).

The terminal residue is determined by the tags, since the coefficient of the initial state vanishes modulo Q. Intermediate dyadic rationals are allowed in this forward calculation, with powers of two invertible modulo Q. Enlarge the word list by taking every free letter independently, retaining the common translation from the frozen and constant terms. The list length L satisfies
\[
                  L\le Q^{4-\gamma-3/\gamma+o(1)}<Q^{0.5223}
\]
by the two letter counts. The absolute value of its exponential sum at k is at most \(2^{18dn} W_n(k)\), since each deleted factor costs at most \(2^{18}\).

The Fejér kernel \(K^{-1}|\sum_{j<K}\exp(2\pi\mathrm i jv)|^2\) is nonnegative and at least \(K/2\) on \([0,1/(8K)]\), which contains all retained endpoint fractions. Summing over the expanded list and using its Fourier coefficients yields
\[
             HK/2\le L+2^{1+18dn}\sum_{1\le k<K} W_n(k).
\]
The zero term L is negligible because \(1-2\lambda/3-0.0002-d/\gamma>0.5223\). Hence the lower exponent on the short average is at least \(\lambda/3-0.0002-19d/\gamma-o(1)\), giving the claimed margin via (3).

When there are no marks, any mechanical calendar occurs on \(M/n^{O(1)}\) windows. Indeed the uncorrected phase cells have polynomially bounded reciprocal length by finite Diophantine type of \(\gamma\). A segment of polynomial length hits the middle third of any such cell by taking multiples of a Dirichlet approximation step with polynomially bounded inverse error. The accumulated phase correction over that segment and the subsequent n dates is smaller than the cell margin. See [WIENER §4](https://github.com/GettysburgResearch/collatz/blob/a2a9f86386104868e86467ff9da79f3a6c3ed86f/research/integer-fibres-20261212/cycles/WIENER.md) for the details. With no class or freezing loss the margin in the exponent can be made arbitrarily small.

## Open step

The full-period estimates only bound the number of exceptional translates. They do not rule out the designated short interval at zero. Equation (2) shows why choosing a different cut and multiplying independent probabilities for the two short products would overstate the available cancellation. The full-period bounds, the reciprocal comparison and the orbit implication are written arguments. The script checks the local estimates and rates.
