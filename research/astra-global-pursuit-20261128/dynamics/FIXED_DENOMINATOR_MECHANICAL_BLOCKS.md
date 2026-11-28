# Both signs and all critical mechanical intercepts on a fixed denominator

Put \(\beta=\log_3 2,\ \gamma=1/\beta\). There are absolute \(c,C>0\) with the following property. If a signed rational \(p/D\), \(D\ge1\) odd, has \(N\) initial shortcut parities equal to a critical mechanical word of slope \(\beta\) with any intercept or either boundary convention, then either
\[
       N\le C(1+\log D)^{143/10},
       \qquad\text{or}\qquad |p|+DN\ge c2^{N/2}.                       \tag{1}
\]
Thus for each fixed \(D\) the minimum absolute legal numerator at depth \(N\) is \(\gg 2^{N/2}\) for all sufficiently large \(N\), uniformly in the intercept. The same conclusion holds uniformly for \(D\le\exp(c' N^{10/143})\) with a sufficiently small absolute \(c'>0\), at sufficiently large \(N\). The denominator can be unreduced.

The proof combines two existing inputs from [Weaver 84/v1, Sections 8–9](https://rstation.ai/problems/collatz/papers/84). That paper gives the positive integer lower at all intercepts, a polynomial bound for a restricted family of positive denominators, and a signed all-rational bound involving \((\log\max(|p|,D))^{143/10}\). We apply its exact balanced-cycle denominator **in the signed collision case of its all-rational argument**, so that the large-power cost depends only on \(D\).

For \(L=\lfloor(N-2)/2\rfloor\), a critical Sturmian factor has at most \(L+1\) distinct length-\(L\) subwords. Consequently there are two equal such factors starting at \(0\le i<j\le L+1\). The corresponding integer numerators \(a_i,a_j\), taken over the fixed \(D\), are congruent modulo \(2^L\) by the binary parity code for the signed \(3a+D\) map. A critical factor of length \(t\) has ones-count differing from \(t\beta\) by at most one. The homogeneous gain of each subword is therefore at most three. The affine expansion gives \(|a_t|\le3|p|+3Dt/2\).

If \(a_i\ne a_j\), their separation is at least \(2^L\), giving the second alternative of (1). Otherwise the rational orbit is periodic from \(i\), and the observed square of the returning word makes its primitive cycle word balanced. For clarity, \(j-i\le L+1\) and \(j+(j-i)\le 2L+2\le N\). Every length at most the primitive period can therefore be compared across all its cyclic phases within the observed square. Longer factors reduce to complete periods and such remainders. Write \(d\) for its primitive period and \(k\) for its ones-count.

For a nonconstant primitive balanced cycle the reduced denominator of a phase is \(|2^d-3^k|\), also for negative phases. Indeed Paper 84, Section 8 proves the gcd statement by rotations: a common divisor of the unnormalized numerator and \(2^d-3^k\) divides all rotated numerators, while two balanced rotations have difference \(2^b3^a\). The determinant is prime to six, and its sign does not affect this argument. The reduced denominator thus divides the carried \(D\); in particular
\[
                         0<|2^d-3^k|\le D.                            \tag{2}
\]
The constant words have \(d=1\) and can be included directly in what follows.

Use the explicit two-logarithm bound \(|\beta-k/d|\ge(1200d^{143/10})^{-1}\), imported as equation (42) of Paper 84 from Lagarias. If \(3^k\notin[2^{d-1},2^{d+1}]\), (2) gives \(2^{d-1}\le D\). In the complementary range the mean-value theorem gives \(D\ge c\,2^d\,d^{-133/10}\), by applying the log bound to \(|d\log2-k\log3|\). Both cases imply \(d\le C(1+\log D)\). Comparing the ones-count of the observed periodic suffix of length \(N-i\) with the critical Sturmian discrepancy gives \((N-i)|\beta-k/d|\le2\). Since \(i\le L\le N/2\), this is the first alternative of (1). The bounded initial \(N\) cases are absorbed into its constant.

## Ternary source and target

Let an ordinary signed rational \(v/D\) with \(\gcd(D,6)=1\) allow \(m\) outward inverse gaps with cumulative clocks \(S_i=\kappa+F_i\) for \(i\ge1\), where \(\kappa\ge0\) is fixed and \(F_i=\lfloor i\gamma+\rho\rfloor-\lfloor\rho\rfloor\) or the corresponding difference of ceilings. For all sufficiently large \(m\) with \(m>C(1+\log D)^{143/10}\),
\[
                         |v|\gg 2^{-\kappa}3^{m/2}.                   \tag{3}
\]
All the intervening inverse states after the first gap are odd numerators over \(D\). Read the last \(m-1\) outward gaps in the forward order. Their total \(N=F_m-F_1=\gamma m+O(1)\); their odd-position clock is still mechanical, since \(F_m-F_{m-j}\) is a difference of floors or ceilings of slope \(\gamma\) as a function of \(j\). The associated raw parity word has slope \(1/\gamma\), by counting odd positions in each unit raw interval. The first outward gap is omitted so that even terminal numerators are allowed. This decoding is also given in [Weaver 222, Section 1](https://rstation.ai/problems/collatz/papers/222).

At the last outward source \(x_m\), the usual affine relation \(v/D=A_m x_m+\sum_{i=1}^m A_i/3\) with \(A_i=3^i2^{-S_i}\asymp2^{-\kappa}\) gives \(|Dx_m|\ll 2^\kappa |v|+Dm\). Apply (1) to this genuine forward source. Enlarging \(C\) makes the first alternative impossible and \(Dm=o(3^{m/2})\) uniformly in the stated regime, which proves (3). Thus every one of the corresponding mechanical ternary addresses has exponential separation at every sufficiently deep integer cylinder on a fixed odd-denominator lattice. This estimate does not assert uniform rigidity of arbitrary positive escaping words.
