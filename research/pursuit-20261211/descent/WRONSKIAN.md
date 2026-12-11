# Bounded disagreements cannot persist on primitive cycles

**PROPOSED written theorem.** Use the ordinary odd map
\(2^{a_i}x_{i+1}=3x_i+1\), where \(x_i,x_{i+1}\) are positive odd integers.
For a primitive cycle with p odd departures per period let
\[
 d(p,x)=\min_{0<k<p}\#\{i\pmod p:a_i\ne a_{i+k}\}.
\]
Along any sequence of such cycles with \(p\to\infty\),
\[
                         d(p,x)\longrightarrow\infty.               \tag{1}
\]
In particular, for any fixed bound on disagreements there can be only
finitely many primitive cycles admitting a proper rotation within that
bound. The order of the rotation is unrestricted. No bound on the
peak or on the sizes of the unequal valuations is assumed.

The arithmetic input is the
[simultaneous polynomial representation](POLYNOMIAL.md), using
[the quotient inequality](../arithmetic/QUOTIENT.md),
[the primitive support theorem](PLUCKER.md), and the classical qualitative
p-adic Subspace Theorem. There is no effective period threshold here.
This proof is separate from the kernel-checked dyadic section. It
does not exclude cycles with growing disagreement count.

## An open interval inequality

We first work with two actual positive odd trajectories on a sequence
of finite intervals, with all state bit lengths and total binary clocks
\(O(p)\) for an unbounded scale p. Fix a positive integer s. Split the
interval into s consecutive nonempty blocks. In each block the two
sequences of valuations agree except for the last departure, where they
differ. Write \(X_i,Y_i\) for the actual post-states of block i, and
\(X_0,Y_0\) for the initial states. Use \(L_i\) for the number of odd
departures, \(A_i,B_i\) for the two sums of valuations and \(R_i\) for
the sum of \(a-1\) over the internal departures of block i, excluding its
last departure. Put
\[
                  D_i=X_{i-1}-Y_{i-1},\qquad
                  D_{s+1}=X_s-Y_s.
\]
Every \(D_i\) with \(i\le s\) is nonzero because of the disagreement
ahead. Zero in the last difference is allowed.

After passing to a subsequence take normalized limits
\[
 h(Z)=\lim p^{-1}\log_2|Z|,\qquad
 \ell_i=\lim L_i/p,\qquad e_i=\lim R_i/p,
 \qquad \gamma=\log_2 3 .
\]
Use \(h\) only on nonzero integers. We claim
\[
       \boxed{\quad\gamma\sum_{i=1}^s\ell_i
             \le h(X_s)+h(Y_s)+\sum_{i=2}^s e_i .\quad}             \tag{2}
\]
This adds **all** lengths, even with arbitrary dependencies among the
cuts. The case of vanishing normalized lengths at any subset of the
cuts is included.

Both trajectories have the same affine carry in each block. With
\(E_j\) the binary clock up to departure j inside that block, indexed
from zero, the exact equations are
\[
 \begin{split}
    2^{A_i}X_i&=3^{L_i}X_{i-1}+C_i,\\
    2^{B_i}Y_i&=3^{L_i}Y_{i-1}+C_i,\\
    C_i&=\sum_{j=0}^{L_i-1}3^{L_i-1-j}2^{E_j}.
 \end{split}                                                       \tag{3}
\]
In particular \(E_j\le j+R_i\), so
\(C_i\le2^{R_i}(3^{L_i}-2^{L_i})\) and
\(h(C_i)\le\gamma\ell_i+e_i\).

## A derivation fixing the binary factors

Use the stabilized unit field of
[Translated equations](../arithmetic/TRANSLATES.md#specifying-the-field)
for the individual powers of two and three in (3), taking further
subsequences as needed. A multiplicative basis modulo constants can be
chosen separately for the powers of two and the powers of three.
Indeed a product of the two kinds is constant only when both prime
exponents are constant. This gives two disjoint lists B and T of
independent parameters.

Use the polynomial representation for all nonzero integer entries in
(3) and the differences. Keep the same letters for the resulting
polynomials in t with coefficients in \(F=\mathbb Q(a_j:j\in B\cup T)\),
where the a's are independent indeterminates. A zero difference is
represented by zero. For unbounded auxiliary N each nonzero entry Z
remains nonzero and has
\[
                         \deg Z\le N h(Z)+o(N).
\]
All the displayed linear equations continue to hold after substitution.
A binary parameter becomes \(a_j t^{n_j}\) and a ternary parameter
becomes \(a_j(t-1)^{m_j}\), by (1) of the polynomial representation.
All mixed exponents vanish for sufficiently large N, since an integer
tending to zero is eventually zero. In particular \(3^{L_i}\) becomes
\(b_i(t-1)^{g_i}\) with \(b_i\) a nonzero constant times a Laurent
monomial in the ternary a's and
\[
                       g_i=N\gamma\ell_i+o(1)\ge0
\]
for sufficiently large N. This includes \(\ell_i=0\), when \(g_i=0\)
eventually. A binary factor, including one of normalized weight zero,
is embedded injectively. In particular \(2^{A_i}-2^{B_i}\ne0\).

On \(F(t)\) use the derivation
\[
            \partial=\frac{\partial}{\partial t}
                       -\sum_{j\in B}\frac{n_j}{t}a_j
                                      \frac{\partial}{\partial a_j}.
\]
Its field of constants is
\[
           E=\mathbb Q(a_j t^{n_j}:j\in B,\ a_k:k\in T),
\]
where the notation means all the indicated generators together.
Indeed \(F(t)=E(t)\), and the derivation there is ordinary differentiation
over E in characteristic zero. **Every nonzero element of E has order
zero at \(t=1\)** since specializing the displayed generators there gives
independent indeterminates. In the following, orders and degrees are
always in the original variable t with the a's fixed, even though
the derivation moves some a's. All binary factors in (3) are in E.

## Two bases of one space

Set \(T_i=\prod_{k=i}^s b_k(t-1)^{g_k}\),
\(\lambda_i=\sum_{k=i}^s g_k\), with \(T_{s+1}=1,\lambda_{s+1}=0\).
Write
\[
  \widehat D_i=T_i D_i,\quad
  \widehat X_i=T_{i+1}X_i,\quad
  \widehat Y_i=T_{i+1}Y_i,\quad
  \widehat C_i=T_{i+1}C_i.
\]
Multiplication of (3) by \(T_{i+1}\) and subtraction give
\[
 \begin{split}
  2^{A_i}\widehat X_i&=\widehat X_{i-1}+\widehat C_i,\qquad
  2^{B_i}\widehat Y_i=\widehat Y_{i-1}+\widehat C_i,\\
  \widehat D_i&=2^{A_i}\widehat X_i-2^{B_i}\widehat Y_i,\qquad
  \widehat D_{i+1}=\widehat X_i-\widehat Y_i .
 \end{split}                                                       \tag{4}
\]
The last pair is invertible over E by the disagreement in block i.
In particular, for \(1\le i\le s\) the following E-spaces are equal.
\[
 \begin{split}
 U_i
    &=\langle\widehat D_i,\ldots,\widehat D_{s+1}\rangle_E\\
    &=\langle\widehat X_k,\widehat Y_k:i\le k\le s\rangle_E\\
    &=\langle\widehat C_{i+1},\ldots,\widehat C_s,X_s,Y_s\rangle_E .
 \end{split}                                                       \tag{5}
\]
The third line follows by working backwards in the first equations.

Let \(J\subseteq\{1,\ldots,s-1\}\) consist of the j for which
\(U_j\ne U_{j+1}\). At each such step either \(\widehat D_j\) or
\(\widehat C_{j+1}\) extends a basis of \(U_{j+1}\) to one of \(U_j\).
Hence \(U_1\) has a polynomial basis over E consisting of
\(\widehat C_{j+1}\) for \(j\in J\) together with a basis of \(U_s\)
selected from \(X_s,Y_s\). Its sum of degrees is at most
\[
       \sum_{j\in J}\lambda_{j+1}+
       N\left(h(X_s)+h(Y_s)+\sum_{j\in J}e_{j+1}\right)+o(N).        \tag{6}
\]
Here the normalized height bound for the carries was used. The set J
can vary with N, since only a fixed finite list of bounds is needed.

For a positive integer k, the elements of \(U_1\) of order at least k
at one, including zero, form an E-subspace \(F_k\). If
\(\lambda_{i+1}<k\le\lambda_i\), it contains the following independent
list over E.
\[
       \{\widehat D_j:j\in J,\ j<i\}\ \cup\ \{\widehat D_i\}.
\]
Indeed the earlier listed vectors are independent modulo \(U_i\) by
the successive basis extensions. The last vector belongs to \(U_i\)
and is nonzero, whether or not it contributes a new basis direction
there. All the asserted orders follow from the factors \(T_j\) and
polynomiality. This counts one high-order direction for each level k,
even if the same direction serves at many consecutive cuts. Thus
\[
         \sum_{k=1}^{\lambda_1}\dim_E F_k
                 \ge \lambda_1 + \sum_{j\in J}\lambda_{j+1}.         \tag{7}
\]
In this sum each earlier pivot j contributes at the levels from one
through \(\lambda_{j+1}\). An E-basis adapted to the nested subspaces
\(F_k\) has sum of orders at least the right side of (7). All elements
of \(U_1\) have order at least zero at one.

## One Wronskian, two estimates

For an E-basis \(f_1,\ldots,f_r\) of \(U_1\) consider
\[
               W=\det(\partial^{i-1} f_j)_{1\le i,j\le r}.
\]
This is nonzero. Indeed over \(E(t)\) independent rational functions
over a field of characteristic zero have nonzero Wronskian. One proof
divides each function by the first, changing the determinant by a
nonzero factor by the Leibniz rule. Expand along the resulting column
of one. The derivatives of the remaining ratios are independent since
the constants are exactly E, and induction applies.

An E-basis change multiplies W by a nonzero element of E, preserving its
order at one. The derivation can decrease order there by at most one,
because its coefficients have no pole there, with the order computed
in \(F(t)\). The basis from (7) gives
\[
     \operatorname{ord}_{1}W\ge
       \lambda_1+\sum_{j\in J}\lambda_{j+1}-r(r-1)/2 .
\]
Compute W instead in the polynomial basis of (6). The derivation maps
a polynomial in t over F to a Laurent polynomial with at worst a simple
pole at zero, decreasing degree by at least one unless the derivative
vanishes. In fact on \(a t^m\) with \(a\in F\) it gives
\((ma-\sum_{j\in B} n_j a_j\partial_{a_j}a)t^{m-1}\).
Consequently \(t^{r(r-1)/2}W\) is a nonzero polynomial of degree at most
the right side of (6). Its order at one is unchanged. Comparing the two
estimates and using \(r\le s+1\) proves (2) as N tends to infinity.

## Applying the inequality to a rotation

Suppose to the contrary that p tends to infinity through primitive
cycles with proper rotations having bounded disagreement count. The
odd states on a primitive cycle are distinct. A repeated valuation
word under a proper rotation is impossible, since its lap affine
equation has a unique solution. Work on subsequences so that the count
and all the finitely many normalized data below stabilize or converge.

Start the X track at its minimum m and the Y track at the chosen
rotation. The minimum tends to infinity, as a bounded minimum gives
only finitely many deterministic cycles. Its normalized height tends
to zero. For example this follows from the
[cycle clock bound](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/ELEMENTARY_CYCLE_CLOCK.md).
Alternatively, the lap clock A satisfies
\[
                 0<\log_2(2^A/3^p)\le p\log_2(1+1/(3m)).
\]
The [unit valuation estimate](../arithmetic/LOWER_RANK.md#two-facts-about-a-fixed-field-of-units)
gives \(\log_2|2^A-3^p|=\gamma p+o(p)\) since \(A/p\to\gamma\).
An exponentially large m along a subsequence would contradict these
two facts. All state bit lengths are \(O(p)\) by forward growth, and
\(A<2p\) for the cycles considered.

Compare for **two** laps. Stop at the first disagreement of the
second lap, including its departure. Thus the total length t satisfies
\(p<t\le 2p\), and the number of cuts is bounded independently of p.
The assumptions of (2) hold. Put \(R=\sum_i R_i\), and let K be the
positive integer
\[
             K=\left\lceil\frac{3^t}{2^R X_s Y_s}\right\rceil .
\]
Equation (2) gives \(\log_2 K=o(p)\). The first trajectory has a
binary clock at least \(t+R\). All its odd states are at least three.
For one such step, \(3\cdot 2^a x'=9x+3\le10x\). Therefore
\[
               3^t 2^{t+R}X_s\le10^t m .
\]
The second trajectory visits m during the first lap. From that visit
there are at most t steps to the endpoint. The elementary bound
\(2(x'+1)\le3(x+1)\) gives
\(2^tY_s\le3^t(m+1)\). Multiplying and using the definition of K yields
\[
             2^{\lfloor t/4\rfloor}\le (12/10)^t\le m(m+1)K.
\]
Here \(12^4\ge2\cdot10^4\). This is impossible since \(t>p\) and
\(\log_2(m(m+1)K)=o(p)\). This proves (1).

[Aligned.crossing](../arithmetic/Crossing.lean) checks the finite
argument for **any** first row beginning at x and ending at an odd
\(X\ge3\), and a second path visiting y within the given length of the
endpoint Y. Its input is \(3^t\le2^R X Y K\) and it concludes
\(2^{\lfloor t/4\rfloor}\le x(y+1)K\). Only the smallness of K and
the asymptotic application are external to that finite comparison.

For a fixed p there are only finitely many possible valuation words
since the lap clock is bounded by \(2p\). Each valid word determines
the initial state by the lap equation. Thus (1) gives the claimed
finiteness for any fixed bound on disagreements.

**Open.** The width s of the polynomial model and its original
arithmetic input are fixed before the limiting argument. This does
not give an exclusion when s grows with p, even very slowly.
