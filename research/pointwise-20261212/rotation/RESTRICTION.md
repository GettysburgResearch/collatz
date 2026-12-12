# Quantitative Fourier restriction on a single orbit

**Proposed written theorem.** There is no upper height hypothesis. Let \(x_1,\ldots,x_N\) be successive positive shortcut states or successive positive odd states under the accelerated map. Take either case below.

* **Floor.** Allow repetitions. Assume \(S\to\infty,\ x_i\ge S,\ N\ge S^\eta\) with fixed \(\eta>0\). Set \(\gamma=1\).
* **Distinct.** Assume the states are distinct and \(N\to\infty\), without a common floor. Take \(\rho=H_2(\log_3 2)\), \(S=N^{1/\rho}\), \(\gamma=\log 2/\log(1+\rho)\), where \(H_2\) is binary entropy in bits.

For \(0<\epsilon<1/4\) take the least even integer r at least
\[
                  C\epsilon^{1-\gamma}\log(2/\epsilon)              \tag{1}
\]
with C sufficiently large depending only on the fixed parameters. For all complex weights, with \(e(v)=\exp(2\pi i v)\),
\[
 \boxed{\displaystyle
 \int_0^1\left|\sum_i w_i e(t x_i)\right|^r dt
        \ll_\epsilon S^{-1+\epsilon}
                          \left(N\sum_i|w_i|^2\right)^{r/2}.}      \tag{2}
\]
Implicit constants also allow the fixed \(\eta\).

This strengthens the near-full sumset exponent and concentration bounds of [PR 230, SUMPRODUCT §§6–7](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SUMPRODUCT.md) by specifying a moment order, allowing arbitrary weights, and removing the comparable-height restriction. We start instead from the frequency estimate for binary mantissas in [ROTATION](ROTATION.md) and its clipped version in [SIMPLE](SIMPLE.md). [Sieve.lean](Sieve.lean) checks the finite separated-frequency inequality. The remaining argument is written.

## Independent samples

Take independent \(Z_1,\ldots,Z_r\) from any r such paths with the same S and case. Let \(p_{ji}\) be the probability of drawing index i on path j of length \(N_j\). For arbitrary nonzero integer coefficients \(c_j\), Fourier inversion and Hölder give
\[
          \sup_z\Pr\left\{\sum_j c_j Z_j=z\right\}
       \ll_\epsilon S^{-1+\epsilon}\prod_{j=1}^r
                               (N_j\sum_i p_{ji}^2)^{1/2}.         \tag{3}
\]
Multiplication by any nonzero integer preserves uniform measure on the circle. The same upper bound holds after adding further independent terms.

For A consisting of the values at any \(N S^{-o(1)}\) indices of one path, uniform sampling on the indices gives
\[
                         |rA|\ge S^{1-\epsilon-o(1)}.
\]
In the distinct case this is \(N^{(1-\epsilon)/\rho-o(1)}\), without controlling the heights even by an exponential. In the floor case with heights at most \(S^{1+o(1)}\), the guaranteed exponent approaches one exponentially fast in r.

## 1. The unweighted input

Use the odd observations, with \(y_i=x_i/2^{\lfloor\log_2 x_i\rfloor}\in[1,2)\). Let M be their number. They are successive under the odd map. **Retain N as denominator.** With natural logarithms put
\[
      \Phi(d)=d^\gamma/\log(2/d),\qquad 0<d\le1/2.
\]
For fixed d, uniformly in \(1\le |v|\le S^{1-d}\), we have
\[
          \left|\frac1N\sum_{i:\ x_i\ {\rm odd}} e(v y_i)\right|
              \le C_0\left(|v|^{-1}+S^{-c_0\Phi(d)}\right).         \tag{4}
\]
The constants are independent of d. For the odd map this follows from ROTATION (1) or SIMPLE (6), since the gap is at least \(d\log S\).

For the shortcut map in the floor case, if \(M\ge S^{\eta/2}\) apply ROTATION with \(\eta/2\) and multiply by \(M/N\). Otherwise \(M/N\le S^{-\eta/2}\) suffices. For the distinct case the occupation inequality of SIMPLE holds for the M observations. Its normalized clipping bounds (2)–(3) hold with N in the denominator and \(S=N^{1/\rho}\), since their proofs use absolute counts. For angular discrepancy split the M dates into the same blocks as in SIMPLE. The last partial block costs at most its length divided by N. An error proportion in the good blocks only improves on multiplying by their total length divided by N. In the shift argument pad the M dates by zeros to N rows. A correlation at shift h has at most M active terms, with an end loss at most \(h/N\). The discarded rows, interval errors and clipped cost are all estimated with denominator N. Thus the identical recurrence (5) of SIMPLE, including coefficient one on the maximum, holds with normalization N. Its remaining proof gives (4).

## 2. A sparse set of large frequencies for every mask

For any real mask f on the odd rows satisfying \(\sum_i f_i^2\le N\), put
\[
              G(v)=N^{-1}\sum_i f_i e(v y_i).
\]
We have \(|G|\le1\). Take a fixed sufficiently small \(c>0\), and put \(\alpha=S^{-c\Phi(d)}\), \(W=S^{1-d}\), \(B=\alpha^{-3}\). For all sufficiently large S, (4) is at most \(\alpha^2/2\) between frequencies B and W in absolute value. If \(v_1,\ldots,v_m\) are B-separated in an interval of length W, all with \(|G(v_j)|\ge\alpha\), then
\[
                              m\alpha^2\le2.                       \tag{5}
\]
Indeed rotate each column \((e(v_j y_i))_i\) by a unit complex scalar so that its correlation with f is real positive. In the inner product with denominator N, every column has squared norm at most one, and each off-diagonal correlation has absolute value at most \(\alpha^2/2\). By Cauchy–Schwarz with f, the sum of the columns has squared norm at least \(m^2\alpha^2\), and by expansion at most \(m+m^2\alpha^2/2\). This proves (5), also checked as `OddRotation.separated`.

In each interval of length W, cover the large set by radius B intervals about a maximal separated list. For any interval I of length at least \(S/2\), its relative Lebesgue measure therefore satisfies
\[
             \Pr_{v\in I}\{|G(v)|\ge S^{-c\Phi(d)}\}
                    \ll \frac{\alpha^{-5}}W
                    \le S^{-1+2d},                                \tag{6}
\]
decreasing c and taking S large. In particular arbitrarily high frequencies are allowed. Only the **differences** of two frequencies in one interval need to satisfy (4).

Set \(d_0=\epsilon/8\), doubling d until the first time \(d_m\ge1/4\), so \(d_m<1/2\). With \(r_0=r/2\) and C in (1) sufficiently large, we have
\[
         r_0 c\Phi(d)\ge 5d\qquad (d_0\le d\le1/2).
\]
Use (6) at \(d_0\) for the largest values. For \(j<m\) the values between the threshold at \(d_{j+1}\) and that at \(d_j\) contribute to the \(r_0\)-moment at most
\(O(S^{-1+2d_{j+1}-5d_j})\). The values below the final threshold cost at most \(S^{-5d_m}\). Hence
\[
                   \mathbb E_{v\in I}|G(v)|^{r_0}
                          \ll_\epsilon S^{-1+\epsilon/4}.          \tag{7}
\]
The number of scales is independent of S.

## 3. Returning to the actual integers

We can take all weights nonnegative. For even r, expanding the original integral and using orthogonality bounds it by the analogous integral with absolute weights. Group the states by the octave \([H,2H)\), \(H=2^h\), \(h\ge0\). Let
\[
 F_h(t)=\sum_{i:\ H\le x_i<2H}w_i e(t x_i),\qquad
 E_h^2=N\sum_{i:\ H\le x_i<2H}w_i^2.
\]
We show
\[
                  \|F_h\|_r^r\ll_\epsilon S^{-1+\epsilon/4} E_h^r. \tag{8}
\]

Omit any zero group. In the shortcut case assign each included date to the first odd date at or after it in the segment. Within one octave this is injective, as the dates assigned to one odd endpoint form a halving string. Each assigned date has the same mantissa as its endpoint. At most one date in this octave lacks such an endpoint, since the terminal even string is also a halving string. The single term contributes at most \(E_h/\sqrt N\) in norm, affordable by increasing C in (1) to satisfy \(N^{r/2}\ge S\). For an odd orbit just assign each date to itself.

After removing that possible term and dividing by \(E_h\), the remaining polynomial is \(G(Ht)\) with mask \(f_j=Nw_i/E_h\) on the assigned rows and zero elsewhere. If \(H\ge S/2\), (7) and \(|G|\le1\) prove (8). If \(H<S/2\), we are in the distinct case. The occupation bound for simple paths gives at most \(O(H^\rho)\) assigned rows from this octave. For shortcut observations this is the shortcut bound \(A(2H)\) proved in SIMPLE. Cauchy–Schwarz gives
\[
                       |G|\ll (H/S)^{\rho/2}.
\]
Enlarging \([0,H]\) to \([0,S]\) in (7) costs \(S/H\), absorbed by this bound on the remaining \(r-r_0\) powers, since \((r-r_0)\rho/2\ge1\) for large C. This proves (8).

## 4. Combining arbitrarily many octaves

Put \(F=\sum_h F_h\). We use
\[
                      \|F\|_r^2\ll_r \sum_h\|F_h\|_r^2.            \tag{9}
\]
Here an elementary counting proof avoids any cost for the number of octaves. In the expansion of \(\int |F|^r\), each surviving tuple gives an equality of two sums of \(r/2\) positive frequencies. Choose a largest frequency. At least one term on the other side is at least this largest one divided by \(r/2\). The two octaves h and k therefore differ by at most \(\lceil\log_2 r\rceil+1\). Sum over the two designated slots and over all such pairs of octaves. Allow the other slots to be unrestricted, which only increases the weighted count since the coefficients are nonnegative. For each pair the integral is bounded by
\[
                   \|F_h\|_r\|F_k\|_r\|F\|_r^{r-2}
\]
by Hölder. Summing and using \(2ab\le a^2+b^2\) gives (9). Applying (8) and summing \(E_h^2\) proves (2).

## Scope

This theorem bounds sums of independently sampled states on the given paths, as well as weighted additive energies. It allows the single-sample distribution to miss most low residues. It does not show that any prescribed sampled state subsequently descends. At \(\gamma=1\) the moment in (1) is logarithmic in \(1/\epsilon\). In particular the density exponent from (2) can be within \(\epsilon\) of one with a moment order chosen before taking the limit in S, without fixing an upper height or a common octave.
