# Simultaneous precision bounds for clock recurrences

**PROPOSED written theorem.** Use (1) of [Clocks](CLOCKS.md), including the endpoint height h, the slope \(\beta\), the length \(L=2\lfloor h/\lambda\rfloor-1\), the width \(J=\lfloor(1/\lambda-\epsilon)h\rfloor\) and the integer E of its §3. All logarithms are binary. Write \(F=E+\log(2+h)=o(h)\) and take \(m=L-J+1\) rows. Compare the real matrix A and the integer matrix M with entries
\[
  A_{ij}=2^{v_{N-1-i-j}-v_N+\beta(i+j+1)},\qquad
  M_{ij}=2^{v_{N-1-i-j}-v_N+\lfloor\beta(i+1)\rfloor+
                                              \lfloor\beta j\rfloor+E}
           \quad(0\le i<m,\ 0\le j<J).
\]
Thus \(1\le M_{ij}\le2^{2E}\). Let d be the largest Smith invariant factor of M, and let \(\sigma_{\min}(A)\) be the smallest singular value of A. For all sufficiently large h,
\[
             \boxed{\quad
             \log d\ll_\epsilon F,\qquad
             -\log \sigma_{\min}(A)\ll_\epsilon h^{2/3}F^{1/3}.
                         \quad}                                   \tag{1}
\]

For example, an odd modulus supporting a column dependence with coefficients primitive modulo that modulus must divide d. This holds also for the original clock and for the offsets with the extra row in Clocks if c is coprime to the modulus. Indeed powers of two are units there and the row differences recover the clock up to a factor c. A dependence is primitive when its coefficients and the modulus have common gcd one. The assertion follows from the Smith form prime by prime. In particular the lcm of all such odd moduli is \(2^{o(h)}\).

On the real side, any fit to A of rank less than J has maximum entry error at least \(\sigma_{\min}(A)/\sqrt{mJ}=2^{-o(h)}\) as a lower bound. This follows by testing the fit on a unit vector in its kernel. The entries of A themselves are between \(2^{-E}\) and \(2^E\). Thus even exponentially accurate relative errors \(2^{-\eta h}\) with any fixed \(\eta>0\) cannot give a rank loss. No implication of a rank loss from escape is asserted.

## 1. A wider matrix and simultaneous divisibility

For any \(1\le K\le\epsilon h/3\), replace the dimensions by \(m-K,J+K\), obtaining \(A',M'\) by the same formulas. These matrices have full column rank by Clocks, uniformly over those K. It suffices there to take the wider test with \(\epsilon/2\) and use a submatrix or pad a shorter dependence with zeros. Every maximal minor of \(M'\) has absolute value at most \(2^{O(h F)}\) by Hadamard's inequality.

By the Smith form there exists a primitive integer vector q of length J with \(Mq\equiv0\bmod d\). For example take the last column of the unimodular input transformation. Write
\[
 f(j)=\lfloor\beta j\rfloor,\quad r(j)=\beta j-f(j),\quad
                      \Delta_j(k)=f(j+k)-f(j).
\]
For \(k=0,\ldots,K\) define a shifted vector by
\[
                q^{(k)}_{j+k}=2^{\lceil\beta k\rceil-\Delta_j(k)}q_j
                     \quad(0\le j<J)
\]
with zeros elsewhere. The factors are either one or two. The output on row i is \(2^{\lceil\beta k\rceil-\Delta_{i+1}(k)}(Mq)_{i+k}\). Thus \(M'q^{(k)}\equiv0\bmod d\) for all k. Call the matrix of shifted vectors Z.

For each odd prime p take the earliest index l with \(q_l\) a unit at p. The minor of Z in rows \(l,\ldots,l+K\) is triangular modulo p with nonzero diagonal. For two we will find a minor of two-order at most \(K+1\). In that case take l the **earliest minimizer** of
\[
                         v_2(q_j)-r(j)
\]
on the nonzero entries. Then \(q_l\) is odd since some entry is odd and the fractional parts lie in \([0,1)\). In rows \(l,\ldots,l+K\) the diagonal term of the determinant has two-order at most \(K+1\). It is the unique term of least two-order. Indeed the order of a nonzero entry at row \(j+k\), column k is
\[
            v_2(q_j)-r(j)+r(j+k)+\lceil\beta k\rceil-\beta k .
\]
The row and column terms have fixed total in every permutation. A nondiagonal permutation has to use some \(j<l\), which gives a strictly larger weight.

Take any nonzero maximal minor of \(M'\), writing \(D_*\) for its determinant. At each prime complete Z to a square matrix by adding the unit coordinate columns outside the chosen rows of Z. The determinant of the resulting matrix equals the chosen Z minor up to sign. Multiplying the square submatrix of \(M'\) by this completion gives \(K+1\) columns divisible by d. The valuation bounds imply
\[
                         d^{K+1}\le 2^{K+1}|D_*| .
\]
Taking \(K=\lfloor\epsilon h/3\rfloor\) proves the first bound.

## 2. How independent are shifts of one short real vector?

Let q now be any complex unit vector of length J and \(p(z)=\sum_{j<J}q_j z^j\). Use normalized angular measure on the circle, so \(\|p\|_2=1\). For \(0<\eta\le1\), the set
\[
                  S=\{|p|\ge 2^{-\eta h/8}\|p\|_\infty\}
\]
has measure \(\mu\gg\eta\). To see this take \(\rho=2^{-\eta/16}\). At some point a of radius \(\rho\) we have
\[
                |p(a)|\ge \rho^{J-1}\|p\|_\infty
                            \ge 2^{-\eta h/16}\|p\|_\infty .
\]
Apply the maximum principle to \(z^{J-1}p(1/z)\) on the disk of radius \(1/\rho\). The Poisson upper bound for the subharmonic function \(\log(|p|/\|p\|_\infty)\) at a now gives Poisson mass at least \(1/2\) to S. One may first truncate the logarithm below and then take a limit. Since the kernel is bounded by \((1+\rho)/(1-\rho)\), the measure claim follows.

For any polynomial V of degree at most K with coefficient vector of Euclidean norm one, we have
\[
              \|V\|_\infty\le\sqrt{K+1},\qquad
                         \int\log |V|\ge-K .
\]
Indeed the exponential of the log integral in base two is the absolute leading coefficient times the product of \(\max(1,|\zeta|)\) over the roots, by Jensen's formula. Thus \(\|V\|_\infty\) lies between one and \(2^K\) times this exponential. Restrict the log integral to S using the upper bound on \(|V|\) on its complement, and apply the inequality between geometric and quadratic means. This gives
\[
       \|p V\|_2
        \ge 2^{-\eta h/8}\sqrt{\mu}\,
                        2^{-(K+\tfrac12\log(K+1))/\mu}.            \tag{2}
\]
In particular take \(K=\lfloor c_\epsilon\eta^2 h\rfloor\) for sufficiently small \(c_\epsilon>0\) so \(K\le\epsilon h/3\). When \(\eta^3 h\ge C_\epsilon F\) with \(C_\epsilon\) sufficiently large, (2) is at least \(2^{-\eta h/2}\). In detail \(\mu\ge c_0\eta\) for an absolute \(c_0>0\), so the cost \(K/\mu\) is at most \((c_\epsilon/c_0)\eta h\). The remaining logarithmic costs are \(O(\log(2+h)/\eta)\), absorbed by increasing \(C_\epsilon\).

Equivalently the matrix of the \(K+1\) ordinary right shifts, with zero padding to length \(J+K\), of any unit q has least singular value at least \(2^{-\eta h/2}\). Indeed multiplying that matrix by the coefficient vector of V is polynomial multiplication by p.

## 3. A small singular value would make a nonzero integer minor small

Suppose \(\|Aq\|_2\le2^{-\eta h}\) for a unit q and the preceding \(\eta,K\). For each k through K the corresponding shift has output under \(A'\) equal to the rows of \(Aq\) starting at k, truncated to \(m-K\) entries. Hence on the span of the shifted vectors, of dimension \(K+1\), the operator norm of \(A'\) is at most
\[
                          \sqrt{K+1}\,2^{-\eta h/2}
\]
by §2. After the diagonal scalings to \(M'\) there is still a subspace of the same dimension with operator norm at most \(2^E\) times this bound. In fact use the inverse column scaling on the subspace, and both diagonal matrices apart from \(2^E\) have norm at most one.

Choose the rows of a nonzero maximal minor of \(M'\). Restricting the rows can only decrease the output norms. Use an orthonormal input basis starting with a basis of this subspace. Hadamard's inequality bounds the absolute determinant by
\[
                  2^{O(hF)-(K+1)\eta h/2}.
\]
Since \(K+1>c_\epsilon\eta^2 h\), this is less than one for \(C_\epsilon\) sufficiently large. The minor is a nonzero integer, a contradiction. Taking \(\eta=(C_\epsilon F/h)^{1/3}\), which tends to zero, proves the second bound of (1).

[check_clocks.py](check_clocks.py) checks the shifts and the local pivot arguments in §1 on finite examples, including the positive c=5 cycle.
