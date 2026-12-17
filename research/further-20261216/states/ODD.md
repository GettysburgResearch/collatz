# Excluding every prime at least five on a four-date curve

**Proposed written result.** Take the polynomial case of [AllFour](../words/ALLFOUR.md). With its notation, no prime \(p\ge5\) and nonzero coefficients \(B_i\in\mathbb F_p\) satisfy
\[
              \sum_{i=0}^3 B_i\operatorname{ord}_z M_i=0
                      \quad\text{for every geometric root }z. \tag{1}
\]
This excludes the individual curves in that range of primes, with no exception for small degrees or launches. It leaves the smaller primes and the higher-dimensional cases separate.

The clock and common value used below come from [Coefficients §2](../words/COEFFICIENTS.md) and [Curve4 §1](../words/CURVE4.md). Thus applying this to small prime support on offsets uses the inputs there. The polynomial obstruction itself uses only characteristic-zero arguments and a finite integer certificate.

## 1. Rows

Write \(M_i=1-f_i\), \(d_i=\deg f_i\), \(m_i=\operatorname{ord}_0 f_i\), \(e_i=d_i-m_i\), and \(d_{-1}=0\). Both lists of degrees and orders are positive and strictly increasing. At some real \(\tau\) all four \(f_i\) take the same value greater than one. For each geometric root of the union let \(a=(a_i)\) be the vector of its orders on the \(M_i\). All sums over a count one vector per root, retaining repetitions.

For \(i<j\), put \(g=d_j-d_i\) and
\(q=q_{ij}=\sum_a\min(a_i,a_j)\).
Here q is the full gcd degree. The following expressions are nonpositive, with a minimum meaning that at least one of its entries is nonpositive.
\[
\begin{array}{rl}
  F_i&=m_i-d_i,\\
  E_i&=5e_i-2(d_i-d_{i-1}),\\
  O_i&=200d_i-317m_i,\\
  D_{ij}&=200g-317(m_j-m_i),\\
  C_{ij}&=\min(317 e_j-117g,\ 200 e_j-117(g-m_i-q)),\\
  Q_{ij}&=q-d_j+m_i,\\
  P_{ijuv}&=\min_{h\in\{u d_i,v d_j\},\,l\in\{u m_i,v m_j\}}(q-h+l)
                 \qquad ((u,v)=(2,1),(3,1),(3,2)).
\end{array}                                                     \tag{2}
\]

Indeed \(E_i\le0\) is the width bound of [FiveCurves §1](../offsets/FIVECURVES.md), which only needs the clock. The rows O and D follow from \(\theta m_i\ge d_i\), \(\theta(m_j-m_i)\ge g\) and \(1\le\theta\le\gamma=\log_2 3<317/200\). For P count the zeros of \(f_i^u-f_j^v\). This polynomial is nonzero by evaluation at \(\tau\), has at least the stated minimum order at zero, and vanishes to order at least \(\min(a_i,a_j)\) at every common root. The same argument with \(u=v=1\) gives Q by comparing degrees. The latter difference also vanishes at \(\tau\), a point disjoint from the counted zeros. Its order there is at most \(d_j-m_i-q\). Hence [Curve4 (5)](../words/CURVE4.md) holds with this q, giving
\[
  (\gamma-1)g\ge\theta e_j+(\gamma-\theta)(m_i+q).
\]
Choose the weaker endpoint in \(\theta\) and increase \(\gamma\) to \(317/200\). This gives C.

For every vector \(v\in\{-1,0,1\}^4\) with first nonzero entry 1 at position j,
\[
              W_v=m_j-\sum_a{\bf1}_{v\cdot a\ne0}\le0.          \tag{3}
\]
The logarithmic derivative of \(\prod M_i^{v_i}\) has order exactly \(m_j-1\) at zero by strict increase of the orders. Its only poles are simple poles at the roots counted in (3) and it vanishes at infinity. Clearing denominators gives (3).

Normalize \(B_3=-1\). In the four cases with earlier coefficients all 1, or two 1s and one 2, let b be this integer lift of the coefficient list, ending in \(-1\). Then
\[
       H=\min_{s=\pm1}\left(5m_0-\sum_a (s\,b\cdot a)_+\right)\le0. \tag{4}
\]
In fact (1) makes \(\prod M_i^{b_i}\) a pth power of a rational function over \(\overline{\mathbb Q}\). Choose its pth root equal to one at zero. This root differs from one to order exactly \(m_0\), so either its numerator degree or its denominator degree is at least \(m_0\). Count their degrees by finite zeros and poles and use \(p\ge5\).

## 2. Splitting long vectors

For the first three coefficients use a string c of length three with characters 1, 2, or x for any other nonzero field element. Set \(K=4\) for the string 111 and \(K=3\) for all other strings. Write \(n=\sum_i a_i\). For \(n\le K\), retain only the following necessary conditions.

* At least two coordinates are positive, since \(K<p\).
* If \(n\le3\) and \(a_3=n-1\), the one earlier occurrence must have character \(n-1\).
* If every earlier occurrence has character 1 or 2, compute \(b\cdot a\) using these integers and \(b_3=-1\). This sum is 0 or 5. Indeed it is divisible by p and lies between \(-4\) and 6. The upper bound uses that \(K=4\) only for 111.

Split each vector of length \(>K\) arbitrarily into vectors of lengths \(K+1\) through \(2K+1\). This is possible by successively removing \(K+1\) occurrences while the length exceeds \(2K+1\). Allow **all** vectors of these lengths in the certificate. Such splitting preserves \(d=\sum_a a\) and can only decrease the q sums by superadditivity of the minimum. The sums subtracted in (3) and (4) can only increase by subadditivity. Thus all the required inequalities still hold with the same orders m.

## 3. Integer certificate

Take one nonnegative variable per allowed vector for its count after splitting, and four more nonnegative variables for the orders \(m_i\). Each entry of a row is now a linear form in these variables.

[odd_weights.json](odd_weights.json) gives a tree for each of the 27 strings. At a branch it specifies a row and gives one subtree per alternative in that row. At a leaf it gives positive integer weights on the selected alternatives and single-entry rows. The weighted sum is at least \(d_3\) coefficient by coefficient. This contradicts nonpositivity since \(d_3>0\).

[check_odd.py](check_odd.py) checks all 95 leaves with Python integers only. In the checker a column for a vector a is obtained by substituting \(d=a,m=0\), including the indicated single-vector contributions to each sum. A column for \(m_i\) has \(d=0\) and m the corresponding unit vector. The distinct alternatives must be checked before taking minima. The routine verify enforces this branch by branch. Run with Python 3 and assertions enabled.
