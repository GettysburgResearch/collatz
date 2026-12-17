# A linear test in the ramified 2-adic ring

**Proposed written theorem.** In the four-date curve case of [Band](BAND.md), every possible terminal degree satisfies
\[
                            \boxed{d_3\ge101.}                    \tag{1}
\]
The new obstruction is the binary linear system (4) below, defined at arbitrary degree and arbitrary denominator of the slope. The bound (1) uses it in a finite check, after [Gauss](GAUSS.md) excludes odd denominators and Band restricts the shape. There is no contradiction yet for the larger degrees.

## 1. All coefficients below valuation one

Keep the notation of Band §§1–3. Put
\[
        D=\tfrac12\sum_i d_i,\qquad \lambda=a/b,\quad (a,b)=1,\quad b>0,
        \qquad C=2^\lambda,\qquad F_i=f_i(CT).
\]
The matching makes D integral. The square root S has degree D. At exponent n all coefficients under consideration are rational multiples of \(C^n\). Set
\[
            \rho(n)= an \bmod b\in\{0,\ldots,b-1\},
            \qquad w_n=2^{\rho(n)/b}T^n .
\]
For each such polynomial of nonnegative Gauss valuation, reduction modulo valuation at least one retains at each degree either zero or \(w_n\). Indeed the allowed valuations at degree n differ from \(\rho(n)/b\) by integers, and a rational 2-adic unit reduces to one. In this quotient, addition is over \(\mathbb F_2\), and
\[
      w_m w_n=\begin{cases}
       w_{m+n} & \rho(m)+\rho(n)<b,\\
       0 & \rho(m)+\rho(n)\ge b.
      \end{cases}                                               \tag{2}
\]
Only a modulo b is needed. Two rational multiples of \(C^n\) whose difference has valuation at least one have the same image in this quotient.

By Band §2, choose
\[
   G_i=\sum_{n\in I_i} w_n,\qquad
    I_i\subset [m_i/2,d_i/2],\qquad
      2\rho(n)<b\quad(n\in I_i),\qquad
         H_i=(F_i+G_i^2)/2
\]
with all \(H_i\) integral for the Gauss valuation. Here \(w_n\) in \(G_i\) denotes the displayed monomial itself before reduction. The choice only uses the square root modulo valuation at least \(1/2\), which suffices because squaring kills the difference modulo valuation at least one. In particular \(G_0=0\). Indeed on the zeroth block \(S\) agrees with \(1-F_0/2\) since \(d_0<\min(2m_0,m_1)\), so \(F_0\) has valuation at least one. Reduction modulo positive valuation gives \(g_i\) from Band, the part of \(G_i\) with \(b\mid n\).

Set \(B=\prod_i(1+G_i)\) and \(\Delta=S-B\). Since \(S^2\equiv B^2\) modulo valuation at least one, \(\Delta\) has valuation at least \(1/2\). There is also a support restriction for every \(t\in I_i\) with \(t<m_1\). It must satisfy
\[
    t=2^k n,\qquad m_0\le n\le d_0,\qquad
                   \lfloor at/b\rfloor\equiv -1\bmod 2^k       \tag{3}
\]
for some \(k\ge0\). This extends Band (8) to coefficients of positive valuation below \(1/2\).

Indeed the single-digit terms of Band (9) have nonnegative valuation below \(m_1\). If a single-digit term of degree below \(m_1/2\) had valuation \(v<1/2\), doubling its degree by using the next binary digit would give valuation \(2v-1<0\) below \(m_1\). Thus a term with more than one digit below \(m_1\) cannot have valuation below \(1/2\). In these degrees \(B-1\) has just the disjoint contributions of the \(G_i\). Since \(\Delta\) has valuation at least \(1/2\), a coefficient in \(I_i\) in this range must be supplied by the unique single-digit term there. Its valuation is both \(\rho(t)/b\) and \(1+2^k(v_n-2)\) with \(v_n-an/b\in\mathbb Z\), proving (3).

## 2. The linear system

Fix the \(G_i\) and put \(U_i=\prod_{j\ne i}(1+G_j)^2\). Expanding \(S^2\) both as \((B+\Delta)^2\) and as \(\prod_i((1+G_i)^2-2(G_i+H_i))\), subtract \(B^2\) and divide by two. In the quotient (2) this yields
\[
 \boxed{\displaystyle
        \sum_i U_i H_i+B\Delta+\Delta^2/2
                                      =\sum_i U_i G_i.}           \tag{4}
\]
This is an \(\mathbb F_2\)-linear system in the following variables.

* A bit at each \(w_t\) in \(H_i\) for \(m_i\le t\le d_i\).
* A bit at each \(w_t\) in \(\Delta\) for \(1\le t\le D,\ 2\rho(t)\ge b\).

The map denoted by \(\Delta^2/2\) in (4) sends each allowed \(w_t\) to \(w_{2t}\). Cross terms after division have valuation at least one. Changes of the representative of \(\Delta\) by valuation at least one have no effect. All other multiplications use (2). Allowing every listed bit independently is a relaxation of the necessary equation.

For even b the number of available \(\Delta\) bits is at most \(D/2+b/4\). Each full block of b indices gives \(b/2\) bits and a remaining block of length l contributes at most \(\min(l,b/2)\). The rank of the left side as a map into the \(2D\) positive degrees is at most
\(4+\sum_i e_i+D/2+b/4\).
In particular Band implies its image has codimension greater than
\[
                    \frac{157}{320}\,d_3-4.
\]
In fact \(\sum_i e_i\le2d_3/5\), and \(b\le d_2/2\) because at least one of labels 1 and 2 is active. Use \(d_1>d_3/12\), \(d_2>d_3/8\) in \(3\sum_i d_i/4-\sum_i e_i-b/4-4\). A large codimension alone does not preclude the particular right side of (4).

For a faster preliminary test project (4) to exponents divisible by \(2b\). Use \(Z=T^b\), write \(P_i=1+g_i\) in Z, and let \(g_i^{\mathrm{ev}}\) consist of the even exponents in Z. The right side after projection and taking square roots is
\[
                  \sum_i \sqrt{g_i^{\mathrm{ev}}}
                                    \prod_{j\ne i} P_j.          \tag{5}
\]
On the left \(B\Delta\) has positive valuation and the unit terms in \(\Delta^2/2\) have exponents congruent to b modulo \(2b\). Indeed they require \(\rho(t)=b/2\) for their input. Thus (5) must belong to the span of \(Z^k\prod_{j\ne i} P_j\) for \(m_i\le 2bk\le d_i\).



## 3. Search ranges and the matching on the first circle

[check_binary.cpp](check_binary.cpp) uses only integer arithmetic. In this section N in the code is \(d_3\). The bounds on the degrees, orders and edge counts in Band (3) are imposed, including \(q_{33}>N/8\). The tuple d is strictly increasing and has even sum. For the orders use \(317m_i\ge200d_i\), the corresponding increment bounds, and the adjacent width and endpoint bounds of Band §1. The terminal order satisfies \(m_3\le D\) since \(2m_3-d_3\le\sum_{i<3}d_i\) by counting possible nonloop partners. At most one polynomial is a monomial by [Curve4 §3](../words/CURVE4.md).

The routine clock uses \(z=200\theta\) in \([200,317]\), with the relaxation of Band. For \(i<j\) the multiplicity at the common real parameter of \(f_j-f_i\) is at most
\[
             k=\min\!\left(d_j-m_i,\,
                       \min_{i\le u<v\le j}(e_u+e_v+1)\right).
\]
In fact on the chosen real samples the difference on each subinterval is positive and at most that on \([i,j]\), so its multiplicity is at least that of \(f_j-f_i\). At any nonzero point the multiplicity for the subinterval is at most \(e_u+e_v+1\), using the Vandermonde determinant for the distinct exponents in the two blocks as in [Moments §3](../offsets/MOMENTS.md). Thus the clock obeys
\[
        117d_i+200d_j-317k\le z(m_j-k)
\]
in addition to the individual and increment bounds. These rational intervals are intersected by cross multiplication.

The routine edge_bounds uses Curve4 (4) for \(1\le v\le u\le12\), \(q_{ij}\le d_j-m_i-1\), the monomial tests of Curve4 §3, and Band (5) for \(1\le k\le12\). For fixed loop count \(t=q_{33}\), all pairs among the earlier labels number \(p=D-N+t\). Given their three loop counts \(x,y,z\) put
\[
    c_i=d_i-2q_{ii},\qquad l=p-x-y-z .
\]
The three earlier edges \(u=q_{01},v=q_{02},w=q_{12}\) sum to l. In particular
\[
    q_{03}=c_0-l+w,\qquad q_{13}=c_1-l+v,\qquad q_{23}=c_2-l+u .
\]
The bounds on the six edges therefore give three intervals. The two nested loops in enumerate_pairs intersect them with the sum condition.

Two simple real tests are used. Rescale to put the common real parameter at 1. Each label has an odd number of roots of odd multiplicity in \((0,1)\), by sign change. For label 3 put \(g=e_3-q_{33}\). The number of distinct positive roots is at most \(g+1\), and likewise for negative roots. Indeed remove from the derivative the \(m_3-1\) zeros at zero and the loops at all roots. This leaves g zeros, including one strictly between any two successive distinct roots on either ray by Rolle's theorem.

* If \(g<2\), there is just one positive root of odd multiplicity in \((0,1)\) for label 3. Thus at least one earlier edge must be used. Otherwise the three earlier crossings would each require a distinct partner at label 3.
* If \(g=0\) and N is odd, this crossing is the only real root of odd multiplicity for label 3. There is at most one negative real root, and degree parity precludes a second real root of odd multiplicity. A label connected only to 3 by its nonloop edges must therefore have odd edge count to 3, since the crossing is necessary and nonreal roots come in conjugate pairs.

Here we take the same matching on all conjugates of a root, possible since the order vectors agree. This makes the factors \(L_i,D_{ij}\) in Band rational after normalization at zero. Consequently every first-circle count \(y_{ij}\) is a multiple of b, as the corresponding reduced polynomial has unit leading coefficient after scaling. Only its exponents divisible by b can have unit coefficient.

By Gauss only even b need be considered. By Band, label 3 is active together with 1 or 2 or both. We enumerate even \(2\le b\le \min_{i\ \mathrm{active}} d_i/2\), and all residues a coprime to b. The preliminary test fits uses the necessary capacity at each active i,
\[
      2\left\lceil\frac{m_i}{2b}\right\rceil
        \le 2\left\lfloor\frac{q_{ii}}b\right\rfloor+
             \sum_{j\ne i,\ j\ \mathrm{active}}
                       \left\lfloor\frac{q_{ij}}b\right\rfloor .
\]
The left side times b must also be at most \(d_i\). The first call uses upper bounds on the q's, the second their particular values.

For an active i, face enumerates all nonzero \(g_i\) in Z with allowed exponents from (3), \(m_i\le2\operatorname{ord}_T g_i\), and
\(2\deg_T g_i\le 2q_{ii}+\sum_{j\ne i,\ j\ \mathrm{active}}q_{ij}\).
The routine circle_counts enforces (6) of Band with \(0\le y_{ij}\le q_{ij}\) and the additional edge bounds
\[
                  y_{ij}\le 2b\,\deg_Z\gcd(P_i,P_j).
\]
Indeed the reduced edge divides both \(P_i^2\) and \(P_j^2\). Once this is done the linear obstruction depends only on d, m, a, b and the \(P_i\), so the list of rejected choices can be reused with other pairings at the same d and m.



## 4. Replay

Compile the single source file with a C++20 compiler. For example,

    g++ -std=c++20 -Wall -Wextra -O3 check_binary.cpp -o check_binary
    ./check_binary

The routine projected checks (5) by binary elimination. The routine lift then fills the remaining allowed terms of the \(G_i\) in every possible way. For each choice, linear_system forms the columns in (4) by (2) and checks whether the right side is in their span, also by binary elimination. The program exits with a failure at any surviving choice. No positive result of a numerical solver or probabilistic primality test is needed.

In the check through 100, \(\sum d_i<242\) by Band, so 256 bits suffice for the full system. The projected degree in Z is at most \(\sum d_i/(2b)<61\), so the compressed polynomial operations fit in 64 bits. The edge bounds are cached for \(1\le d_i\le100\) and \(0\le e_i\le40\), with the bound on \(e_i\) from the width inequality.

The final counts are 117,743,797 order lists, 741,414,452 pairings, 309,786 choices reaching the projected test, and 7,982,417 full linear systems. None survives, proving (1).
