# Square predecessors with a prescribed growing binary prefix of the root

**Source-qualified written theorem, proposed for independent review.** Use the shortcut map \(T\), and write \(Q_j\) for its odd-departure count. Fix \(C>0\), \(0<\epsilon<1\) and a finite set \(S\) of primes containing 2 and 3. Sample all integers, or all primes, \(v\in[V,2V)\). Uniformly for
\[
  1\le H\le C\log V,\qquad r\text{ odd},\quad |r|<2^H,\quad
  |r|_{S'}\le V^{1-\epsilon},\qquad n=2^H v+r,                         \tag{1}
\]
every fixed mark \(f\) with positive ordinary lower octave density \(d_-(f)\), invariant under edges above a fixed barrier, satisfies
\[
                  \liminf_{V\to\infty}\inf_{H,r}\Pr(f(n^2)=1)
                          \ge c_{C,\epsilon,S}d_-(f)>0.                 \tag{2}
\]
Here \(|r|_{S'}\) is the product of the prime-power factors of \(|r|\) outside \(S\). There are also fixed \(c,\xi,K>0\) such that every positive \(y\le V^\xi\) prime to three is the exact first entrance into \([1,y]\) on at least a \(c/y\) fraction of either population, for all sufficiently large \(V\). Denote the date of this entrance by \(J\), set \(g=Q_{H+1}(r^2)\), and put \(G(v)=T^{H+1}(n^2)\). Those paths satisfy
\[
  |J-H-1-\nu^{-1}\log(G(v)/y)|
  +|Q_J(n^2)-g-(J-H-1)/2|\le K\sqrt{\log V},
  \quad \nu=\log 2-\tfrac12\log3.                                     \tag{3}
\]
The constants and common onset in the first-entrance assertion depend only on the fixed parameters. The onset is ineffective. In particular (2) applies to every fixed positive or negative odd residue as the length of its prescribed prefix grows proportionally to the logarithm of the unread cofactor.

## The physical polynomial left by the prescribed square bits

All \(n^2\) in (1) have the same first \(H+1\) parities as \(r^2\), since \((2^Hv+r)^2\equiv r^2\pmod {2^{H+1}}\). The exact common-word formula gives
\[
 G(v)=A_2v^2+B_1 v+D,\qquad
 A_2=2^{H-1}3^g,\quad B_1=3^g r,\quad D=T^{H+1}(r^2).                 \tag{4}
\]
The first \(H+1\) physical states are all \(\gg V^2\) by repeated \(T(w)\ge w/2\). The ratios \(|B_1|/A_2\le2\) and \(D/A_2=O(1)\) are uniform. For the latter, the nonnegative affine carry of any prefix with \(g\) odd steps is at most \(3^g\), by expanding its successive contributions backwards. Also
\[
             |B_1|\ge 2^{(H+1)/2}.                                    \tag{5}
\]
Indeed \(1\le D\le 4^g r^2/2^{H+1}\) since the odd branch multiplies positive inputs by at most \(4/2\), and \(9^g\ge4^g\). This lower bound makes the linear term usable precisely where the quadratic term can disappear from a short dyadic residue test.

Set \(L=\log V\), \(\beta=\epsilon/20\), \(X=A_2V^2\), and use the fixed terminal clock and fibre of the [ordinary prime-square argument, §§1–4](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md):
\[
 t=\lfloor(\log X-\beta L)/\nu\rfloor,\quad k_*=\lfloor t/2-R\sqrt L\rfloor,
 \quad \alpha_*=3^{k_*}/2^t,\quad Y=\alpha_*X=V^{\beta+o(1)}.
\]
Here \(R\) will be a sufficiently large fixed constant. For all integer bases \(b\) in \([Y,2Y)\) except \(O(1)\) endpoint values the full fibre
\(I_b=\{v\in[V,2V): b\le\alpha_*G(v)<b+1\}\) exists. Its length is \(M\asymp V/Y=V^{1-\beta+o(1)}\) uniformly. Indeed \(G(V)=X(1+O(1/V))\), \(G(2V)=4X(1+O(1/V))\) and \(G'(v)=A_2(2v+O(1))\). We can also form these full cells across the remaining parameter octave for upper/typical statements. The [short-interval prime number theorem of Guth and Maynard, Corollary 1.3 and §13.2](https://doi.org/10.4007/annals.2026.203.2.6) gives \((1+o(1))M/L\) primes per full cell, uniformly. Subdivide cells longer than \(V^{0.9}\) into comparable pieces of length between \(V^{0.8}\) and \(2V^{0.8}\) if needed.

## The binary grid on every full terminal fibre

Consider any prospective date \(L/5\le s\le t\), grade \(|k-s/2|\le3R\sqrt L/4\), \(\alpha=3^k/2^s\), and block modulus \(P=2^h\) with \(h\le c_0\min(L,t-s)\). Put \(\delta=\epsilon/1000\), \(\zeta=\epsilon/100000\), and choose \(c_0\log2<\min(\zeta,\nu/2)\). For every residue set \(F\bmod P\) of uniform mass \(w\) and every positive integer \(q\le V^\zeta\) we prove
\[
 \#\{v\in I_b\cap q\mathbb Z:\lfloor\alpha G(v)\rfloor\bmod P\in F\}
       =(M/q)(w+O(e^{-\gamma_R\sqrt L}))+O(1),                        \tag{6}
\]
uniformly for a positive constant \(\gamma_R\). We use \(e(u)=\exp(2\pi i u)\). In the oscillatory cases Erdős–Turán is used at frequencies \(1\le j\le V^{3\zeta}\). The test is a union of at most \(P\le V^\zeta\) disjoint intervals for the fractional part of \(\alpha G(v)/P\).

The small-divisor step used twice below is the two-coordinate argument from [large smooth progressions, (5)–(6)](LARGE_SMOOTH_PROGRESSION_RESTARTS.md). Explicitly, write a positive frequency as \(m u3^a/2^d\), with \(u\) odd and all input heights bounded by fixed powers of \(V\). If the nearest integer \(b'\) is nonzero, take \((X',Z')=(m u3^a,b'2^d)\), the forms \(X'-Z',Z'\) at infinity and the coordinate forms at primes in \(S\). Their product is
\[
                \le 2m u_{S'}\,\|m u3^a/2^d\|.
\]
This bound uses \(b'2^d\le2m u3^a\). A bound by a negative fixed power of \(V\) puts all exceptions on finitely many rational lines by the rational \(S\)-adic Subspace Theorem. Dividing by the common gcd only lowers the product and the height, with bounded primitive heights already lying on finitely many lines. If \(d-v_2(m)\to\infty\), the quotient of the two coordinates has 2-valuation tending to minus infinity, excluding every such line. The zero nearest integer is handled by real magnitude separately. [Evertse, qualitative equation (2.2), printed p. 5](https://pub.math.leidenuniv.nl/~evertsejh/08-subspace.pdf)

**1. Near and before the dyadic cancellation.** Suppose \(s-H\le\delta L\). On \(v=qz\), partition \(z\) modulo \(2^l\) where \(l=\max(0,s+h-H+1)\). On each residue the quadratic term \(\alpha A_2q^2 z^2/P\) is constant modulo one. There are at most \(2V^{\delta\log2+\zeta}\) classes. The remaining step of the linear phase at frequency \(j\) has absolute magnitude
\[
               j q |r| 3^{k+g}/2^{s+h-l}.
\]
By (5) its logarithm is at least \((H+1)\log2/2-\nu s-h\log2-O_R(\sqrt L)\), which is \(\gg L\) since \(s\ge L/5\), \(H\ge s-\delta L\) and \(\frac12\log2>\nu\). Apply the small-divisor argument with \(m=jq\le V^{4\zeta}\), \(u=|r|\), \(a=k+g\), \(d=s+h-l=\min(s+h,H-1)\), \(\eta=1-\epsilon/2\). If the distance is below \(V^{-\eta}\), the local product is at most \(2V^{4\zeta+1-\epsilon-\eta}\), a negative power. Here \(d-v_2(m)\gg L\). Every restricted geometric sum is therefore \(O(V^\eta)\). After summing the residue classes, normalizing by \(M/q\) and paying all \(P\) test intervals the discrepancy is a negative power of \(V\): the largest exponent before normalization is at most \(\eta+\delta\log2+3\zeta<1-\beta\), apart from a logarithm. The finite initial case \(H=1\) falls in later regimes whenever \(V\) is sufficiently large.

**2. A substantial quadratic phase after cancellation.** Suppose \(s-H>\delta L\), and write \(A=\alpha A_2=3^{g+k}/2^{s-H+1}\). For \(A\ge V^{-1/100}\) put \(\theta=jq^2 A/P\). For every \(1\le d'\le V^{16\zeta}\),
\[
                            \|d'\theta\|\ge V^{-0.08}. 
\]
If the nearest integer is zero use \(A/P\ge V^{-0.01-\zeta}\). Otherwise the small-divisor argument takes \(m=d'jq^2\le V^{21\zeta}\), \(u=1\), denominator exponent \(s-H+1+h\ge\delta L\); subtracting \(v_2(m)\le21\zeta L/\log2\) leaves a positive multiple of \(L\). Its proposed violating product \(2V^{21\zeta-0.08}\) is a negative power. Dirichlet approximation out to \(\lfloor V^{0.1}\rfloor\) now gives a reduced fraction \(a'/d'\) with \(V^{16\zeta}<d'\le V^{0.1}\) and \(|\theta-a'/d'|\le1/(d')^2\). Coprime reduction only improves the bound on \(\|d'\theta\|\) in ruling out smaller denominators. The quadratic Weyl bound on \(N'\asymp M/q\) consecutive parameters is
\[
 O_{\zeta}\!\left((N')^{\zeta}
     (1/d'+1/N'+d'/(N')^2)^{1/2}\right)=O_\zeta(V^{-6\zeta})
\]
after normalization. The linear term and starting point are unrestricted. Erdős–Turán and the \(P\) cells again cost only a smaller negative power. [Davenport, *Analytic Methods for Diophantine Equations and Diophantine Inequalities*, Lemma 3.1, p. 7](https://assets.cambridge.org/97805216/05830/excerpt/9780521605830_excerpt.pdf)

**3. Small quadratic coefficient.** For \(V^{-5/4}\le A<V^{-1/100}\), the real second-derivative estimate on multiples of \(q\), divided by \(M/q\), is \(O(q\sqrt{jA/P}+1/(M\sqrt{jA/P})+q/M)\). Both derivative terms have a power margin after the \(P\) cells: at the upper end the first exponent is at most \(-1/200+(7/2)\zeta\) including this cost; at the lower end the second is at most \(-1+\beta+5/8+(3/2)\zeta+o(1)\). [Physical quadratic grid estimate, §2](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md)

If \(A<V^{-5/4}\), the physical image \(\alpha G(I_b)\) is a full real interval of length \(W=\alpha/\alpha_*\), where
\[
                 \log W\ge\nu(t-s)+(R\log3/4)\sqrt L-O(1).
\]
Its relative end-period error is \(O(P/W)\). The inverse Jacobian has relative oscillation \(O(M/V)=O(1/Y)\). Counting the multiples of \(q\) in the \(O(W+1)\) preimage intervals adds relative error \(O(q(W+1)/M)=O(qAV+q/M)\), since \(|(\alpha G)'|\asymp AV\). These estimates prove (6). No equidistribution of the unknown previously selected grade has been used.

## Applying the grid estimate to an actual square

For integer parameters use (6) at \(q=1\). For prime parameters apply the [positive Selberg majorant and quadratic-form evaluation, §2](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) at \(D_0=\lfloor V^{\zeta/3}\rfloor\). It gives per full fibre the upper rate \(O(w)+O_{B,R}(L^{-B})\) for every fixed \(B\), as in [the linear restart argument, (7)](LARGE_SMOOTH_PROGRESSION_RESTARTS.md). Its errors before dividing by the fibre prime count are \(O(ML^5e^{-\gamma_R\sqrt L}+D_0^2L^2)\). The constant on \(w\) is independent of \(R\).

Initially, modulo \(2^{s_0}\), \(s_0=\lfloor L/4\rfloor\), (4) has at most two preimages per residue. On each fixed parity class of \(v\) its divided difference is \(B_1+A_2(v+v')\), an odd integer. Each class is therefore injective on residues. Integers on the interval, or Brun–Titchmarsh on prime cofactors, consequently have bounded likelihood against the Haar initial parity word, also when \(H=1\).

The [per-fibre grade/reset induction, §§3–4](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) uses only this initial likelihood, the bound for every prospective binary test from (6), \(t=O_C(L)\), and the terminal positive main term. Its variables here are the actual postprefix starting integer \(G(v)\) and its raw grade. In particular every full fibre contains at least half of either population with \(\max_{j\le t}|Q_j(G(v))-j/2|\le R\sqrt L/2\) and final positive affine carry \(\le\exp(K_1\sqrt L)\), for fixed \(R,K_1\). All intermediate states exceed \(\exp(\beta L-O_R(\sqrt L))\). At the fixed date the state is precisely \(3^e b+d\), \(0\le e\le2R\sqrt L+2\), \(0\le d\le3^e+\exp(K_1\sqrt L)\). Thus the [all-arm component supply](LOCAL_TERNARY_PROGRESSION_LAWS.md) gives at least \((c_Ad_-(f)-o(1))Y\) bases on which every arm is marked, for a fixed \(A\). The sizes of their fibres are comparable; deleting the \(O(1)\) end cells is harmless. This proves (2). For exact first entry use [the target-uniform all-arm floor](../explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) at \(3\nmid y\le Y^\lambda\), then take \(\xi<\beta\lambda/2\). The fixed prefix and postprefix segment before the fused tail stay above \(y\); the cited central clock and grade give (3) since \(\log G(v)=\log X+O(1)\). This proves the first-entrance assertion.

The prescribed prefix selects a fixed low binary residue of the root and hence the matching native prefix of its square. It can be the residue of any designated fixed positive integer. The cofactor still ranges over a growing interval, and the argument does not specify the eventual component of the root at the same sampled point. The new phase comparisons are the linear recovery in case 1 and the rational minor-arc exclusion in case 2. The unconditional square transfer, remaining grid regimes and physical-fibre machinery come from the linked work. No formal verification of the asymptotic theorem is asserted.
