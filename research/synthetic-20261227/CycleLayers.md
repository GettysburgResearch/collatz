# Integer cycle denominators on all rotation layers

**Proposed written results.** A cycle with polynomial ratio of largest to smallest odd state would have to carry a sequence of almost linear Hankel rank on **every nonzero Fourier component of the visits to each rotation phase**. In particular this holds for the sum over visits. The rank here concerns a rearrangement of the halving counts. It is not the rank of the chronological height sequence.

The construction uses the projection idea in [Synthetic arithmetic cohomology I, §1.1][sac] and the common evaluation space in the [December 19 rank paper, §1.3][rank]. We build one integral map, compute the index of its image, and retain the loss from separating the characters. We then bound an image index in two ways using two independent polynomials. This is an elementary analogue. No BSD or synthetic Riemann–Roch theorem is an input.

The starting point is [PR 223, Rotation field denominators][rotation]. Its polynomial accounts for the sum over visits, and its short-binomial bound controls the combination of degree and coefficient height on one scale. Here the full denominator survives, the two costs can be varied separately, and the rank assertion imposes **no prior bound on the coefficients of a recurrence**.

## 1. Statement

Take a cyclic list of $p$ positive valuations $a_i$ with
$$
  S_i=\sum_{0\le j<i}a_j,\qquad A=S_p,\qquad
  2^A>3^p,\qquad g=\gcd(A,p),\qquad (A,p)=g(e,q).
$$
Its positive rational odd orbit satisfies $2^{a_i}x_{i+1}=3x_i+1$. Ordinary cycles have integer states. Define
$$
  \ell_i=\lfloor ie/q\rfloor,\quad
  j_i=q-1-(ie\bmod q),\quad k_i=S_i-\ell_i,\quad
  k_*=\min_{0\le i<p} k_i .
$$
Choose integers $v,w$ with $vq+we=1$. For each $d\mid g$ and any primitive $d$-th root $\zeta$, use the $q$ coefficients of
$$
 B_\zeta(U)=\sum_{i=0}^{p-1}
   2^{k_i-k_*}\zeta^{vi+w\ell_i} U^{j_i}
    =\sum_{j=0}^{q-1} b_j U^j.
$$
At a fixed phase $j_i$ the visits occur $q$ dates apart. The exponent of $\zeta$ rises by one per visit. Thus the coefficient is the Fourier sum over those visits, up to a root of unity. Call $d$ active if $B_\zeta\ne0$. This is independent of the primitive root by conjugacy. The layer $d=1$ is always active.

Write $\gamma=\log_2 3$. Use any fixed exponent $\kappa\ge1$ such that
$$
      |b\gamma-a|\ge c_0 b^{-\kappa}\qquad
           (b\in\mathbb Z_{>0},\ a\in\mathbb Z) .                 \tag{1}
$$
Some finite $\kappa$ exists by the classical lower bound for linear forms in logarithms, as in [PR 230, Cascade §1][baker]. With the December 11 [curve-period exponent][curve] as an additional input one may take **every** $\kappa>1$. This uses $\log 2,\log 3$ as integrals of $dt/t$ on the multiplicative group, closure of the field under division, and irrationality by unique factorization. See [PR 242, Clock][clock] for the specialization. The external Lean development was not rebuilt here.

**Rank theorem.** Fix $C>0$. On any sequence of primitive positive integer cycles with $p\to\infty$ and $\max x_i/\min x_i\le p^C$, we have $q\to\infty$. For each active $d\mid g$, put $h=\lfloor q/2\rfloor$, $s=q-h$. Then
$$
 \boxed{\quad
  \operatorname{rank}_{\mathbb Q(\zeta)}
       (b_{i+j})_{0\le i<h,\ 0\le j\le s}
           \gg_{C,\kappa,c_0} \frac{q}{(\log q)^\kappa}.
 \quad}                                                        \tag{2}
$$
This is $q^{1-o(1)}$ with the classical input alone. It is at least a constant times $q/(\log q)^{1+\epsilon}$ for every fixed $\epsilon>0$ using the additional input. The bounds are uniform over layer orders, choices of $v,w$ and starting dates. All unmarked logarithms are natural.

There is a second assertion for **exact recurrences even if only a single linear dependence is present**. For every fixed $\epsilon>0$ and all sufficiently large such cycles, for
$$
 1\le m\le q^{1/(\kappa+1)-\epsilon}
$$
the matrix $(b_{i+j})_{0\le i<q-m,\ 0\le j\le m}$ has full column rank on every active layer. In particular with the extra input every fixed exponent below $1/2$ is allowed.

Neither assertion rules out arbitrary high-rank lists. The rank in (2) is almost linear in the **reduced** odd clock $q$, which may be smaller than $p$.

## 2. One integral map and its restrictions

Set
$$
 D=2^A-3^p,\qquad N=\sum_{i<p}2^{S_i}3^{p-1-i}.
$$
Iteration gives $x_0=N/D$. Every rotated numerator is odd and prime to three, and $D$ is prime to six. The recurrence preserves the reduced denominator $c=D/\gcd(D,N)$ at every step. Let
$$
 \mathcal R=\mathbb Z[Z,U]/(Z^g-1,\ U^q-2Z^{-w}),\qquad
 \Xi=U^e-3 Z^v .
$$
Negative powers of $Z$ are interpreted using its order. Use $B$ for the formula defining $B_\zeta$ with $Z$ in place of $\zeta$.

**Exact index.** The cokernel of multiplication by $\Xi$ on $\mathcal R$ is cyclic of order $D$, and the class of $B$ has order $c$. With $Z^g-1$ replaced by the cyclotomic polynomial $\Phi_d(Z)$, the corresponding orders are
$$
 D_d=\prod_{\operatorname{ord}(\zeta)=d}(2^e-3^q\zeta)
       =3^{q\varphi(d)}\Phi_d(2^e/3^q),\qquad
 c_d=D_d/\gcd(D_d,N).                                          \tag{3}
$$

Indeed $\mathcal R$ is free of rank $gq$. Over the complex numbers enumerate the pairs $Z=\zeta$, $U^q=2\zeta^{-w}$. As $(q,e)=1$, for each $\zeta$ the product of $|\Xi|$ over those $q$ choices equals
$$
 |(2\zeta^{-w})^e-(3\zeta^v)^q|=|2^e-3^q\zeta|.
$$
Thus the absolute determinants are $D$ and $D_d$. In $\mathbb Z/D$ take
$$
 z=2^e3^{-q},\qquad u=2^v3^w.
$$
Then $z^g=1$, $u^q=2z^{-w}$ and $u^e=3z^v$. Evaluation onto $\mathbb Z/D$ is surjective by the constants and annihilates $\Xi$, proving the first isomorphism by the index. Likewise $\Phi_d(z)=0\bmod D_d$, giving the restricted isomorphism. Finally
$$
     B(u,z)=2^{-k_*}u^{q-1}3^{1-p}N\bmod D ,
$$
and the multiplier is a unit. The zero ring when $D=1$ has the same asserted orders.

The active orders have least common multiple $g$ for a primitive cycle. Otherwise their least common multiple $g'<g$ would give period $g'$ for every list of $g$ powers of two at a fixed phase, by Fourier inversion. Hence $k_{i+qg'}=k_i$ with the periodic extension of $k$. This forces $S_{i+qg'}-S_i=eg'$ and period $qg'$ for the valuation word. A positive cyclic word has a unique rational orbit by the affine equation, contradicting primitivity.

## 3. Precisely what is lost on separating the layers

Let $L=\operatorname{lcm}_{d\mid g} D_d$. Restriction on cokernels is ordinary reduction
$$
               \mathbb Z/D\longrightarrow\bigoplus_{d\mid g}\mathbb Z/D_d .
$$
Both its kernel and cokernel have order
$$
             \rho=D/L=\prod_{\substack{\ell\ \mathrm{prime}\\
                              \ell\mid D}}\ell^{v_\ell(g)}
                  \ \mid\ g .                                   \tag{4}
$$
In particular $\operatorname{lcm}_d c_d$ divides $c$ and the ratio divides $\rho$.

To prove the formula, fix a prime $\ell\mid D$, necessarily $\ell>3$. Put $b=2^e$, $a=3^q$ and let $t$ be the order of $b/a$ modulo $\ell$. Then $t\mid g$ and $\ell\nmid t$. The product of $D_d$ for $d\mid t$ is $b^t-a^t$, with its entire $\ell$-part in $D_t$ by minimality of $t$. Successive products for divisors of $t\ell^j$ gain exactly one valuation per step by lifting the exponent, and the new valuation can only occur in $D_{t\ell^j}$ since $\ell\mid D_d$ implies $t\mid d$. At $j=v_\ell(g)$ these exhaust the valuation of $D$, again by lifting the exponent. Hence the largest single valuation is the one in $D_t$ and (4) follows.

The primitive word $(1,1,1,2,1,4)$ already shows what averaging can miss. Here $(q,e,g)=(3,5,2)$, $N=745$ and $D=5\cdot59$. The averaged layer has zero class, while the order-two layer detects the full denominator $59$.

For comparison the repeated rational valuation word $(3,3,3,3,3)$ has $q=1$, $e=3$, $g=5$, $D_1=5$, $D_5=6505$ and $N=6505$. Both restricted classes vanish. The global orbit is the constant $1/5$. This is deliberately a nonprimitive control for the integral map.

## 4. Bounding a restriction by two auxiliary evaluations

Let $P\in\mathbb Z[\zeta][U]$ be a **nonzero** polynomial of degree $n$ whose class modulo $U^q-2\zeta^{-w}$ is a multiple of $B_\zeta$. Put
$$
 H(P)=\max_{\sigma:\mathbb Q(\zeta)\hookrightarrow\mathbb C}
                       \log\|\sigma P\|_1
$$
using the sum of absolute coefficients. For any independent integer pairs $(a_i,b_i')$, $i=1,2$, put
$$
  T=\max_i (|a_i|+|b_i'|),\qquad
  K=\max_i |a_i q+b_i'e|.
$$
Then
$$
 \boxed{\quad
 \frac1{\varphi(d)}\log(D_d/c_d)
 \ \le\ K H(P)+n\big(T\log3+\log(2n+6)\big).
 \quad}                                                         \tag{5}
$$

For each pair $(a,b)$ set $k=aq+be$. The binomial
$$
 Q_{a,b}=2^{a_-}3^{b_-}U^{k_+}
           -2^{a_+}3^{b_+}\zeta^{-wa+vb}U^{k_-},
 \qquad r_\pm=\max(\pm r,0)
$$
vanishes in the restricted quotient by $\Xi$. This follows from the two power relations on $u$, a unit there. The two binomials have no common complex root. A constant one is nonzero by independence of 2 and 3. Otherwise a common root would have modulus $r>0$ satisfying $r^{aq+be}=2^a3^b$ for both pairs. Independence of the two rows gives $r^q=2$ and $r^e=3$, impossible.

Take $Q=Q_1+\lambda Q_2$ for some integer $0\le\lambda\le n+1$. At most $n$ choices have a common root with $P$, and at most one loses the maximum degree $K\ge1$. Choose a remaining value. The resultant $R=\operatorname{Res}_U(P,Q)$ is a nonzero element of $\mathbb Z[\zeta]$ in the ideal generated by $P,Q$. Its image in $\mathbb Z/D_d$ is killed by $c_d$, since $P$ is a multiple of $B_\zeta$ there. The constants already surject onto $\mathbb Z/D_d$, so
$$
             D_d/c_d\ \mid\ |\operatorname{Norm}(R)|.
$$
Indeed reducing further modulo $D_d/c_d$ kills $R$, and multiplication by $R$ on $\mathbb Z[\zeta]$ has that absolute norm as index. For every embedding, Hadamard's inequality on the Sylvester matrix gives
$$
 |\sigma R|\le\|\sigma P\|_1^K\|\sigma Q\|_1^n,\qquad
 \|\sigma Q\|_1\le(2n+6)3^T .
$$
Taking the product proves (5). In particular there is no extra factor of $\varphi(d)$ on its right side.

## 5. Small rank produces a short polynomial

Fix an active layer and $1\le m<q/2$. Write $f=\varphi(d)$ and
$$
  M_m=(b_{i+j})_{0\le i<q-m,\;0\le j\le m},\qquad
  r=\operatorname{rank} M_m,\qquad
  W=g\,2^{\max k_i-k_*},\qquad B_0=\log(2qgW).
$$
Every conjugate of every coefficient has modulus at most $W$. If $r<m+1$, a polynomial as in (5) exists with
$$
                n<m,\qquad H(P)\ll
                    \frac{m+1}{m+1-r} B_0 .                       \tag{6}
$$

Here is a uniform small-kernel argument. Choose $r$ independent rows. For each of $m+1$ input coordinates use coefficients from $0$ to $J-1$ in the integral power basis $1,\zeta,\ldots,\zeta^{f-1}$. Each output in a chosen row has every conjugate of modulus at most $(m+1) f J W$. Two different algebraic integers differ by at least one in some embedding, by the norm. Partition the real embedding coordinates and real and imaginary parts from one embedding per complex pair into intervals of length $1/4$. Thus one row has at most $(C_1 (m+1) f J W)^f$ possible outputs with an absolute $C_1$. There are $J^{f(m+1)}$ possible input vectors. Choose an integer $J\ge2$ just large enough that
$$
                J^{m+1-r}>(C_1(m+1)f W)^r .
$$
Subtract two different inputs that agree on those rows. The resulting nonzero vector $(v_j')$ annihilates every row and has all conjugates bounded by $fJ$.

Set $V=\sum_{j=0}^m v_j' U^{m-j}$ and reduce $V B_\zeta$ modulo $U^q-2\zeta^{-w}$ to degree less than $q$. The unreduced coefficients at degrees $m$ through $q-1$ vanish by the row equations. Terms of degree at least $q$ wrap to degrees below $m$. The resulting polynomial $P$ has $\|\sigma P\|_1\le 3q(m+1) f J W$, proving the height estimate.

We still need $P\ne0$. **Irreducibility over the cyclotomic field is not automatic**. For example $2i=(1+i)^2$. Every root of $U^q-2\zeta^{-w}$ does however have degree at least $q/2$ over $\mathbb Q(\zeta)$. To see this, enlarge the base to the union $F$ of the cyclotomic fields. A root is $2^{1/q}$ times a root of unity. The extension $F(2^{1/q})/F$ is Galois with automorphisms acting by a subgroup of the $q$-th roots of unity. If its degree is $t$, then $t\mid q$ and $2^{t/q}$ belongs to $F$. A real element of a cyclotomic field has all conjugates real, by commutation with complex conjugation. But $U^{q/t}-2$ is Eisenstein and has a nonreal root if $q/t>2$. Hence $t\ge q/2$. Since $\deg V<q/2$, $V$ is a unit in the polynomial quotient over $\mathbb Q(\zeta)$. The active polynomial cannot map to zero.

## 6. Separating the coefficient and degree costs

For primitive integer cycles $\delta=A-p\gamma$ satisfies
$$
 0<\delta=\sum_{i<p}\log_2(1+1/(3x_i))\ll\log(2p).
$$
The odd states are distinct positive integers. Thus $e/q\to\gamma$, $q\to\infty$, and (1) gives $g\ll q^\kappa\log(2p)$. In particular $\log p=O(\log q)$ and $|e-q\gamma|\ll\log q$. Also
$$
 S_i-ie/q=\log_2(x_0/x_i)
          +\sum_{j<i}\log_2(1+1/(3x_j))-i\delta/p.
$$
The spread assumption yields $B_0=O(\log q)$.

For each $d\mid g$ the left side of (5) on these cycles has the uniform lower bound
$$
        \frac{\log D_d}{\varphi(d)}
           \ge\log(2^e-3^q)\ge q\log 3-O(\log q).                \tag{7}
$$
Indeed $c_d=1$, and $2^e-3^q=3^q(2^{e-q\gamma}-1)\gg3^q q^{-\kappa}$ by (1).

For any $Y\ge2$, take consecutive continued fraction convergents to $\gamma$, stopping at the first denominator exceeding $Y$. For both use the pair consisting of the negative numerator and the denominator. These pairs are independent. Both errors $|a+b\gamma|$ are below $1/Y$, by the convergent estimate with the next denominator. The larger denominator is $O(Y^\kappa)$ by (1) applied to the preceding convergent. Hence in (5) one can take
$$
                  T\ll Y^\kappa,\qquad
                  K\le q/Y+O(Y^\kappa\log q).                  \tag{8}
$$
The distinct costs in (5) matter. We spend a large degree $K$ only on the logarithmic height of $P$.

First take $m=\lfloor c_1 q/(\log q)^\kappa\rfloor$ with a sufficiently small fixed $c_1>0$. If $r\le(m+1)/2$, (6) gives $H(P)\ll\log q$. Choose $Y=C_2\log q$. Equations (5), (6) and (8) bound the left side of (7) by
$$
 O(q/C_2)+O_{C_2}((\log q)^{\kappa+2})+O_{C_2}(c_1q).
$$
Choose $C_2$ large and then $c_1$ small. This contradicts (7) for all sufficiently large $q$. The first and last $m+1$ columns of the matrix in (2) supply all rows of $M_m$ when restricted to these two column ranges. Indeed the starting row offsets of those two pieces of $M_m$ are $0$ and $s-m$, with $s-m\le h$. Thus $r$ is at most twice the rank in (2), proving that assertion.

If $r<m+1$ with no fractional deficit assumed, use $H(P)\ll (m+1)\log q$ and $Y=C_2(m+1)\log q$. The bound becomes
$$
 O(q/C_2)+O_{C_2}((m+1)^{\kappa+1}(\log q)^{\kappa+2}).
$$
For $m\le q^{1/(\kappa+1)-\epsilon}$ the second term is $o(q)$. Again (7) is impossible. This proves the full-column assertion.

## 7. Quantitative denominator version

The same proof has content for rational cycles before imposing integrality. Assume $q\to\infty$, $|e-q\gamma|=O(\log q)$ and $B_0=O(\log q)$ with the notation above. Suppose that on a set $\mathcal J$ of active orders the ranks in (2) are uniformly $o(q/(\log q)^\kappa)$. Then
$$
   \log c\ \ge\
       (\log 3-o(1)) q\sum_{d\in\mathcal J}\varphi(d)-\log g .
$$
Indeed in the first argument of §6 we can take $C_2$ arbitrarily large and then $c_1$ arbitrarily small, obtaining $\log(D_d/c_d)=o(q)\varphi(d)$ uniformly on $\mathcal J$. The lower bound on $D_d$ still holds by (1). Finally $\prod_{d\in\mathcal J} c_d\le \rho\, c$ because $c_d\mid D_d$, $\operatorname{lcm} c_d\mid c$ and the excess of the product over the least common multiple divides $\rho$ prime by prime. Use (4).

[Exact checks](check_cycle_layers.py) exercise the finite maps, determinants, contact multiplicities, active orders and the low-degree nonvanishing issue. Run the checker with Python 3.10 or later. On 5,936 positive words it checked 10,756 layers and 28,485 filters. On 3,185 of these words the averaged order alone missed part of the denominator. On 111 the least common multiple of the separate orders did so. This is a deterministic collection of controls, with repetitions allowed. The checks do not prove the asymptotic estimates. The remaining problems include excluding profiles of large rank and handling unrestricted spread. No assertion about divergent trajectories follows.

[sac]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf
[rank]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf
[rotation]: https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-resolution-20261129/arithmetic/ROTATION_FIELD_DENOMINATORS.md
[baker]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/CASCADE.md
[curve]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L64
[clock]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/cycle/CLOCK.md
