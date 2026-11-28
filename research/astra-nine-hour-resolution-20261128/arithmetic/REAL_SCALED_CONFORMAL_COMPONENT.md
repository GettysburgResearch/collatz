# A finite conformal component with the real correction retained

**PROPOSED written theorem, unconditional.** For every \(1<\kappa<2\) there are finite positive measures on the joint space of a binary odd source, a ternary source and a positive real height \(R\). They satisfy the exact branch equalities expected of a high-\(p\) limit at \(n/p=R\), including the positive real toll. The construction permits every exponential tilt parameter \(\tau\ge0\) on the same countable component. Every finite set of its marked vertices has simultaneous positive integer realizations which actually reach one and recover its rescaled weights using the product stopped at one. This last statement is a finite-coordinate approximation. The infinite escaping product from the [high-moment note](HIGH_CORRECTED_HEIGHT_MOMENTS.md) vanishes on all of these integers by its support convention.

This extends the previous completed-space countermodels by treating the open interval of exponents, a finite positive real height, the exact exponential toll, and simultaneous ordinary first-hit realizations. The predecessor averaging mechanism below has its precedent at the endpoint exponent two. [Pinned PR215, squared-weight adelic construction](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase9/ATOMIC_ADELIC_CONFORMAL_LAWS.md).

## Vertices and weights

The joint odd map applies \(U(z)=(3z+1)/2^e\) to both finite-place coordinates, with \(e\ge1\) chosen as the exact binary valuation of \(3z_2+1\). It sends \(R\) to \(a_eR\), where \(a_e=3/2^e\). Its inverse branches are \(I_e(z)=(2^ez-1)/3\). At an odd binary target the binary inverse has the required exact valuation. Legality requires only that the ternary inverse be integral.

Choose a nonzero ternary parameter \(\lambda\) as in the next section. Begin at
\[
 z_2=-1,\qquad z_3=-1+\lambda,\qquad R=1.
\]
The forward odd orbit has only gap one and vertices \((-1,-1+(3/2)^i\lambda,(3/2)^i)\), \(i\ge0\). Take its full predecessor component, including every legal finite inverse word. This graph is countable, and has no cycle since every vertex eventually reaches a forward ray with distinct states. It consists of the predecessor tree of the initial ray vertex and, at each subsequent ray vertex, that single vertex together with all trees entering from a parent other than the previous ray vertex.

Each vertex has the form
\[
                 (-q,\,-q+\lambda R,\,R)
\]
for \(q\in\mathbb Q_{\ge1}\) of odd denominator and positive rational \(R\) with prime factors only two and three in its numerator and denominator. In fact the denominator of \(q\) is a power of three. On the ray \(q=1\). Inverting a gap \(e\) replaces \(q\) by \((2^e q+1)/3\ge1\), and \(R\) by \(R/a_e\).

Assign the mass
\[
            m_{\tau,c}(q,R)=R^{-\kappa}\exp[-\tau(q-c)/R],
       \qquad \tau\ge0,\quad 0\le c\le1 .                              \tag{1}
\]
It is bounded by \(m_{0,0}=R^{-\kappa}\). For a forward edge from \(x\) to \(y\), substitution gives
\[
 m_{\tau,c}(x)=a_e^\kappa
   \exp\!\left[-\frac{\tau[1+c(2^e-3)]}{3R_x}\right]m_{\tau,c}(y).
                                                                         \tag{2}
\]
At \(c=0\) this is exactly the finite real correction \(\exp[-\tau/(3R_x)]\) at every odd source, independently of its gap. At \(c=1\) it equals one on all rise edges, as in the centered observable \((n+1)/H(n)\) on odd inputs. The centered identity on rises is also the plateau identity in the Mahler reduction. [Paper 168, Lemma 3, by u/tame_orbits](https://rstation.ai/problems/collatz/papers/168/v1).

## Finiteness for almost every choice of parameter

For a ternary target \(z\), write \(G_r(z)\) for the sum of \(a_w^\kappa\) over integral inverse words of \(r\) letters, including a possible nonunit leaf, and put \(W(z)=\sum_{r\ge0}G_r(z)\). A word is legal on one ternary class modulo \(3^r\), whose inverse image fills the ternary integers. Thus for uniform ternary Haar measure \(h\),
\[
 \int G_r\,dh=b^r,\qquad b=\frac{3^{\kappa-1}}{2^\kappa-1}<1 .
\]
If \(Z\) is Haar on a class \(z+3^j\mathbb Z_3\), then \(G_r(Z)=G_r(z)\) for \(r\le j\), and \(\mathbb E G_{j+h'}(Z)=G_j(z)b^{h'}\). The latter follows branch by branch because the legal inverse at depth \(j\) takes the supplied uniform class onto Haar. In particular
\[
                \mathbb E W(Z)\le\frac{W(z)}{1-b}.                    \tag{3}
\]

Sample \(\lambda\) from Haar. The expected total mass \(R^{-\kappa}\) of the tree at the initial vertex is \(1/(1-b)\). At ray index \(i\ge1\) the legal parent gaps are all odd; one is the previous ray vertex. For each odd \(e\ge3\), the other parent has ternary coordinate uniformly distributed on
\[
     -q_e+3^{i-1}\mathbb Z_3,\qquad q_e=(2^e+1)/3.
\]
Its full tree has expected mass at most \((3/2)^{-\kappa i}a_e^\kappa W(-q_e)/(1-b)\).

The bound needed over these infinitely many siblings is
\[
                        \sum_{e\ge3,\ e\ {\rm odd}}a_e^\kappa W(-q_e)<\infty .
                                                                         \tag{4}
\]
Under sign reflection, the integral inverse trees at \(-q_e\) are the actual positive predecessor trees at \(q_e\) for the odd \(3x-1\) map. Each \(q_e>1\) goes straight to the odd fixed point one and is nonperiodic. The trees for different \(e\) are disjoint, and no source has two depths in one tree. For a reflected path from \(v\) to \(q_e\), multiplication of its edge equations gives
\[
            a_w=\frac{q_e}{v}
                 \prod_{u\ {\rm odd\ sources\ on\ path}}\frac{3u}{3u-1}
              \le C\,q_e/v
\]
with an absolute \(C\) uniform on these simple paths. For completeness, on a simple shortcut segment of the minus map, let \(N(Y)\) count entries at most \(Y\). Put \(k=\lfloor\log_2Y\rfloor\). Ignore the last \(k\) entries. Those with more than \(3k/5\) odd departures in the next \(k\) steps number \(O(Y^{H_2(3/5)})\) by the parity-residue bijection and the binomial upper bound. Each remaining entry has a distinct image \(k\) steps later of size at most \(2Y^{(3/5)\log_2 3}\), since the affine intercept has negative sign. Since both exponents are less than one, induction gives \(N(Y)\ll Y^{H_2(3/5)}\) uniformly. Dyadic summation bounds the sum of the reciprocals. This is the reflected packing argument of Paper 200. Multiplying by \(a_e\) incurs \(a_e q_e=1+2^{-e}\le2\), and the disjoint source trees now prove (4) by the ordinary \(\kappa\)-series. [Paper 200, Lemma 4.2 and Proposition 4.3](https://rstation.ai/problems/collatz/papers/200/v1).

The expected mass of the complete graph is bounded by a constant times \(1+\sum_{i\ge1}(3/2)^{-\kappa i}\). Thus \(R^{-\kappa}\) is summable for Haar-almost every \(\lambda\), and all measures (1) exist for any such nonzero parameter. For the uncentered observable \(c=0\), including all even lifts with \(R\) and \(q\) multiplied by \(2^j\) gives an additional geometric factor \(1/(1-2^{-\kappa})\). The full shortcut measure then has the correct exact even relation as well.

## Simultaneous terminating positive realizations

Fix a good \(\lambda\). For each integer \(k\ge1\) choose an even \(E_k\) so large that \(P_k\to\infty\), where
\[
 t_k=(2^{E_k}-1)/3,\qquad
 P_k=(2/3)^k(t_k+1)
     =2^{k+1}(2^{E_k-1}+1)/3^{k+1},\qquad
 P_k\equiv \lambda\pmod{3^k}.
\]
To see existence, prescribe
\[
 2^{E_k-1}\equiv -1+3^{k+1}2^{-(k+1)}\lambda\pmod{3^{2k+1}} .
\]
Two generates the units modulo every power of three (equivalently use \(v_3(4^{3^j}-1)=j+1\)); the desired class is \(-1\bmod3\), so its exponent is odd. One may increase that exponent by any multiple of its order. The formula gives an integer \(P_k\) with \(v_2(P_k)=k+1\). The positive odd start \(P_k-1\) has exactly \(k\) initial rise steps, arrives at \(t_k\), and its next odd step lands at one.

For a fixed graph vertex put \(n_k=R P_k-q\). This is a positive odd integer for all sufficiently large \(k\). Its only potential denominator primes are two and three; the increasing binary divisibility of \(P_k\) and ternary convergence to \(\lambda\) give the two integrality conditions. Its binary residue tends to \(-q\) and its ternary residue to \(-q+\lambda R\). The identity \(n_k(y)=(3n_k(x)+1)/2^e\) is exact on each fixed edge. Any fixed finite collection of vertices and the paths taking them to the ray therefore realizes all its marked trajectories on the same \(P_k\). From its ray entry each such integer follows the remaining rises to \(t_k\) and then reaches one. All earlier states are larger than one when \(k\) is sufficiently large.

For a terminating positive odd \(n\), let \(H_{\rm hit}(n)\) be the product-corrected height stopped just before the first visit to one, with terminal height \(H_{\rm hit}(1)=1\). It transforms homogeneously along the first-hit path. At \(P_k-1\) its value is \(2^{k+E_k}/3^{k+1}=P_k-(2/3)^{k+1}\). Thus at every fixed graph vertex
\[
 H_{\rm hit}(n_k)=R\big(P_k-(2/3)^{k+1}\big),\qquad
 P_k^\kappa n_k^{-\kappa}
   \left(\frac{n_k+c}{H_{\rm hit}(n_k)}\right)^{\tau P_k}
       \longrightarrow m_{\tau,c}(q,R).                              \tag{5}
\]
The weight \(n_k^{-\kappa}\) in (5) may equally be replaced by \((n_k+c)^{-\kappa}\). Formula (5) verifies the marks on every fixed finite set. It makes no claim that normalizing all ordinary starts at \(P_k\) gives the whole model measure. The eventual fate of every constructed integer is known.

The corrected real scaling and a nonzero finite probability can consequently coexist, even with simultaneous ordinary finite-path tests and a certified return to one. A global exclusion needs a constraint specific to the infinite escaping product or to a moving ordinary horizon beyond the connections above.

The [exact finite replay](check_real_scaled_component.py) uses twelve fixed parameter and horizon pairs. It verifies 480 positive vertex copies, 468 odd edges and every stopped corrected-height identity. Its largest tested integer has 230,128 bits. The Haar-almost-everywhere finiteness assertion follows from the summation proof.
