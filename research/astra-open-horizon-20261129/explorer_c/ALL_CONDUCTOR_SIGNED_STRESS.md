# Signed cyclic stress through terminating positive integers at every conductor

**Source-qualified written theorem.** Every finite configuration in a fixed discrete scale orbit of a negative integer cycle from the signed stress construction can be realized simultaneously by terminating positive integers converging to the signed sites in the **full profinite completion**. The same sources have the real relative masses in equation (8) of the original packet. At a depth of \(k\) signed laps one may impose any prime-to-six modulus up to \(\exp(\delta k)\), with \(\delta>0\) depending on the cycle. In particular a single configuration can agree simultaneously at every integer modulus up to \(c k\). The construction uses the positive ordinary bounded-clock routing theorem at pinned PR215. [Two-place realization and stress models, §4](GIBBS_REAL_STRESS_AND_SIGN.md) · [PR215 routing, pin 4f33ecc2de6f0ccf605a68c28da5abea0348e47b](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)

## A fixed routing word followed by a variable last gap

Let \(a\) be any fixed signed odd integer, and \(M\ge1\) prime to six. For arbitrarily large positive odd terminating \(t\), simultaneously
\[
 t\equiv a\pmod{M3^K},\qquad H_{\rm hit}(t)-t=E_M,\qquad
                   0<E_M\le C(2M)^C,                                   \tag{1}
\]
at **any** specified ternary precision \(K\ge1\). Here \(H_{\rm hit}\) stops its product at the first visit to one. One can use a single value \(E_M\) independent of \(K\). The absolute polynomial bound uses the logarithmic raw-clock assertion of PR215.

Fix \(y_0=5=(2^4-1)/3\), a positive odd ternary unit. Put \(d=\operatorname{ord}_M 2\), using \(d=1\) if \(M=1\), and \(c=1+v_3(d)\). Then \(3^c\le3M\). Route one positive odd \(x_0\equiv a\bmod M3^c\) to \(y_0\) by an actual odd-map word \(V\) having \(h\) odd departures and total valuation \(s=O(\log(2M))\). Its formal endpoint on any input is
\[
                   F_V(x)=A x+\beta,\qquad A=3^h/2^s .
\]
The intercept is dyadic and \(0\le\beta\le(3/2)^h-1\), by bounding every step's slope by \(3/2\) and its intercept by \(1/2\). Thus \(y_0=F_V(x_0)\equiv F_V(a)\bmod3^{h+c}\) in the ternary integers.

Choose large \(e\) satisfying
\[
                 e\equiv4\pmod d,\qquad
             2^e\equiv 3F_V(a)+1\pmod{3^{h+K+1}}.                       \tag{2}
\]
The second right side is a ternary unit congruent to one modulo three. Since two generates the units at every ternary precision, it prescribes one even exponent class modulo \(2\cdot3^{h+K}\). The class agrees with four modulo \(2\cdot3^{h+\min(c,K)}\), as \(3y_0+1=16\). This suffices for compatibility with the first exponent condition because \(v_3(d)<c\). CRT gives an infinite progression of choices. There is no need for \(3a+1\) to be a unit modulo \(M\).

Set \(y_e=(2^e-1)/3\) and
\[
                  t=x_0+A^{-1}(y_e-y_0)=A^{-1}(y_e-\beta).
\]
The ternary congruences make the first difference integral, even after division by \(3^h\). It is divisible by \(2^{s+1}\) since the two endpoints are odd. Hence \(t\) has the original exact valuation word and ends at \(y_e\). Equation (2) gives \(t\equiv a\bmod3^K\). It also gives \(y_e\equiv y_0\bmod M\), which implies \(t\equiv x_0\equiv a\bmod M\). By choosing \(e\) large, every state on the lifted proper prefix exceeds one; the finitely many states are translates by positive multiples of \(y_e-y_0\). The final odd step from \(y_e\) and subsequent halvings reach one with corrected height \(H_{\rm hit}(y_e)=2^e/3=y_e+1/3\). Homogeneity proves the exact constant
\[
             E_M=A^{-1}(\beta+1/3)\le 2^s\ll (2M)^C.                    \tag{3}
\]
The reference route may itself pass through one. The lifted route is the one on which the first-hit calculation is made.

## Full profinite and archimedean synchronization

For a negative cycle at \(a\), use lap length \(s_0\), odd count \(j\), multiplier \(D=3^j/2^{s_0}>1\), and set \(K=(j+1)k\) in (1). Choose \(M=M_k\) coprime to six with \(\log(2M_k)\le\delta k+O(1)\), where the absolute exponent in (3) satisfies \(C\delta<(\log D)/2\). Take \(t=t_k\) from (1) large enough and put \(P_k=D^{-k}(t_k-a)\). This positive integer is divisible by \(M_k 3^k 2^{s_0 k+1}\), and can grow without bound as quickly as required. At each fixed \(k\) the word, route and connecting finite configuration are chosen before enlarging \(e\).

The source \(a+P_k\) follows \(k\) signed laps to \(t_k\), with no visit to one before that endpoint once \(P_k\) is large. Its first-hit height is
\[
            H_{\rm hit}(a+P_k)=P_k+D^{-k}(a+E_{M_k})=P_k+o(1).          \tag{4}
\]
For any signed ancestor \(x\to a\) of multiplier \(\lambda_x\) and an integer \(u\), put \(R=D^u/\lambda_x\). Exactly as in the original two-place proof, the ordinary \(n_k=x+RP_k\) satisfies
\[
 H_{\rm hit}(n_k)=R\,[P_k+D^{-k}(a+E_{M_k})],\qquad
 P_k^p n_k^{-p}\left({n_k\over H_{\rm hit}(n_k)}\right)^{c_0P_k}
          \ \longrightarrow\ R^{-p}\exp(c_0x/R)                        \tag{5}
\]
for fixed \(p,c_0>0\). A fixed finite list of sites and edges works simultaneously. The denominator of each \(R\) is supported on two and three. Therefore \(n_k\equiv x\bmod M_k\), while its binary and ternary precision tends at least linearly to infinity in \(k\). The real estimate requires the vanishing additive error in (4), and (3) supplies it even for the growing coprime conductor.

For simultaneous agreement at **all** moduli up to \(c_1 k\), choose \(M_k\) as the prime-to-six part of \(\operatorname{lcm}(1,\dots,\lfloor c_1k\rfloor)\). The elementary exponential bound for this lcm follows by noting that its increase from \(n\) to \(2n\) divides \(\binom{2n}{n}\) and iterating on powers of two. Hence a sufficiently small \(c_1>0\) fits the preceding budget. The two remaining prime-power portions of each such modulus are absorbed by the growing binary and ternary precisions, including after multiplication by a fixed \(R\). This gives convergence in \(\widehat{\mathbb Z}\). A finite list can be exhausted diagonally if only convergence at each individual listed site and edge is wanted.

The result realizes finite relative first-hit masses on one discrete scale orbit. Normalizing over all ordinary positive starts is a separate operation. It does not establish a limiting Gibbs law for an escaping component or a realization of a continuous gamma mixture at one prescribed global temperature. The absolute routing bound and its dependency on predecessor mixing are external written mathematics. No external formal compilation is asserted for this bridge.
