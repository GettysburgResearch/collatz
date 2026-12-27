# A stronger cycle rank bound by inverting one binomial

**Proposed written theorem.** Retain the notation of [CycleLayers](CycleLayers.md) and [CycleSpread](CycleSpread.md). Write $F=\sum_{d\mid g}\varphi(d) r_d$ for the sum of the nearly square Hankel ranks over all sheet characters, and $L=\max k_i-\min k_i$ for the logarithmic range of the powers of two. Assume
$$
         \|b\gamma\|_{\mathbb R/\mathbb Z}\ge c_0 b^{-\kappa},
             \qquad \gamma=\log_2 3,\qquad \kappa\ge1 .
$$

For each fixed $\epsilon>0$, primitive positive integer cycles with sufficiently large odd period $p=gq$ satisfy
$$
     \boxed{\quad \max(F^{\kappa+1},F L)>q^{1-\epsilon},
                \qquad F\ge q^{1/(\kappa+2)-\epsilon}.\quad}        \tag{1}
$$
With the additional [December 11 input](CycleLayers.md#1-statement), this gives $F\ge q^{1/3-\epsilon}$ without any spread restriction. A classical finite exponent already gives a positive power. The extra ingredient relative to CycleSpread is [Voutier, Corollary 2][voutier] on algebraic heights.

The method is to keep just **one** short binomial. If the index is too large, this binomial has to divide every compressed polynomial exactly. After that division all the sheet projections can be recombined. The inverse on the resulting rational table has a large denominator at the single largest entry of the original table. This contradicts the small denominator provided by the recurrence.

## 1. Low rank and small spread would force roots of unity

Suppose, towards a contradiction along a sequence with $p\to\infty$, that
$$
            F^{\kappa+1}\le q^{1-\epsilon},\qquad
            FL\le q^{1-\epsilon}.                               \tag{2}
$$
We may suppose $0<\epsilon<1$. We have $q\to\infty$, $\log p\ll\log q$ and $0<e-q\gamma\ll\log q$ by CycleLayers §6. Use the middle interval construction and determinant estimate of CycleSpread §2. Those require only $F=o(q)$ here. In particular with $D\le2F$ and $C$ the row shift there,
$$
       \sum_v\log M_v(C)\ll D(L+\log(2D))/q\ll q^{-\epsilon/2}.
$$
The left side is the logarithm of the Mahler measure of the primitive integer multiple of the characteristic polynomial. Indeed at each finite place the Gauss norm of the monic polynomial is the product of the factors $\max(1,|\lambda|_v)$ over its roots. The product over finite places gives the positive leading coefficient of the primitive multiple. All roots are nonzero. A noncyclotomic irreducible factor of degree $d\ge2$ contributes more than $2/(\log(3d))^3$ by Voutier, and a noncyclotomic linear factor contributes at least $\log 2$. Thus every root is a root of unity.

Use the minimal monic polynomial $P_\zeta$ of each extended sequence, of degree $n_\zeta$, taking $1$ for a zero extension. They are conjugate within each order and $\sum_\zeta n_\zeta=D$. Their coefficients belong to $\mathcal O=\mathbb Z[\zeta]$, the ring of integers of $\mathbb Q(\zeta)$, since all roots are algebraic integers. Set
$$
  V_\zeta(U)= U^{n_\zeta}P_\zeta(U^{-1}),\qquad
  E_\zeta(U)=U^q-2\zeta^{-w},\qquad
  Q_\zeta(U)= U^{2F} V_\zeta(U) B_\zeta(U)\bmod E_\zeta(U),
$$
with remainder of degree less than $q$. Then
$$
    \deg Q_\zeta<6F\quad\text{if nonzero},\qquad
    \log\max(1,\|\sigma Q_\zeta\|_1)\ll L+F+\log q               \tag{3}
$$
for every embedding $\sigma$. Indeed every coefficient of $V_\zeta B_\zeta$ at degrees $2F+n_\zeta$ through $q-1-2F$ vanishes by the middle recurrence. After the shift and reduction, all surviving terms have degrees below $4F+n_\zeta$. The coefficient norm uses $\|\sigma V_\zeta\|_1\le 2^{n_\zeta}$, $\|\sigma B_\zeta\|_1\le p2^L$ and a factor of at most two for wrapping.

## 2. One short approximation

Set $\tau=\epsilon/4$. By pigeonholing multiples of $e/q$ up to $\lfloor q^{1-\tau}/F\rfloor$ and reducing the fraction, choose coprime positive integers $a,b$ such that
$$
      b\le q^{1-\tau}/F,\qquad 0<|k|=|eb-qa|\ll F q^\tau .
$$
The difference is nonzero since $b<q$ and $\gcd(e,q)=1$, and $a\asymp b$. In fact
$$
                        b/(F+\log q)\to\infty .                  \tag{4}
$$
Otherwise, along a subsequence $b=O(F+\log q)$ and
$$
  c_0 q b^{-\kappa}\le q |b\gamma-a|
              \ll F q^\tau+b\log q .
$$
Multiplication by $b^\kappa$ contradicts (2).

Use the ring $\mathcal R$ of CycleLayers §2 and put
$$
 T=U^e Z^{-v},\qquad h=vb+wa,\qquad
 G_\zeta(U)=2^a U^{k_+}-3^b\zeta^h U^{k_-},
           \qquad k_\pm=\max(\pm k,0).
$$
In $\mathbb Q(\zeta)[U]/(E_\zeta)$ we have
$$
              G_\zeta=\zeta^h U^{k_-}(T^b-3^b),                 \tag{5}
$$
where $T$ is specialized at $Z=\zeta$. In this ring $U$ and $T^b-3^b$ are units. Indeed $T^p=2^A$ and $2^A>3^p$.

## 3. The entire binomial divides the compressed polynomial

We claim that
$$
                         G_\zeta\mid Q_\zeta
                          \qquad\text{in }\mathcal O[U].        \tag{6}
$$
This is automatic for zero $Q_\zeta$. Write $f=[\mathbb Q(\zeta):\mathbb Q]$ and $J=2^e-3^q\zeta$. The ring $\mathcal O/(J)$ has size $D_d$ for $d=\operatorname{ord}(\zeta)$, prime to six. It identifies with the restricted quotient in CycleLayers §2, since in both quotients $\zeta=2^e3^{-q}$, the constants surject, and the indices coincide. With $u=2^v3^w$ we have
$$
                    G_\zeta(u)=Q_\zeta(u)=0\pmod{J}.
$$
For $G_\zeta$ use (5), and for $Q_\zeta$ use the integral cycle hypothesis.

Every nonzero resultant of $Q_\zeta$ with $G_\zeta$, or either of the two factors specified below, satisfies
$$
 \frac1f\log|\operatorname{Norm}(\operatorname{Res})|
   \ll |k|(L+F+\log q)+Fb=o(q).                                \tag{7}
$$
This follows by Hadamard as in CycleLayers §4, using (2), (3) and the chosen bounds on $k,b$. The coefficient norms of the binomials under every embedding are at most $\exp(O(b))$. A nonzero resultant of two integral polynomials vanishing at a common point modulo an ideal is in that ideal. Its absolute norm must therefore be at least the index of that ideal. Since $\log D_d/f\ge q\log3-O(\log q)$ by CycleLayers (7), the resultant with $G_\zeta$ vanishes. This suffices if $G_\zeta$ is irreducible over the cyclotomic field.

### The possible split and why both factors are detected

Put $n=|k|$. Over the union $K$ of the cyclotomic fields the roots are roots of unity times the positive $n$-th root of $r=(3^b/2^a)^{\operatorname{sgn}(k)}$. The extension $K(r^{1/n})/K$ is Galois with group a subgroup of the $n$-th roots of unity, say of order $t$. Thus $t\mid n$ and $r^{t/n}\in K$. For any $m\ge1$, $r^{1/m}$ has degree $m$ over $\mathbb Q$. Indeed if the degree is $s$, taking norms in $X^m=r$ implies $m\mid as$ and $m\mid bs$, hence $m\mid s$. The real number $r^{t/n}$ has only real conjugates since it is cyclotomic. This forces $n/t\le2$.

Consequently if $G_\zeta$ is reducible over $\mathbb Q(\zeta)$, then $n$ is even and its two irreducible factors have degree $n/2$. Their roots constitute the two cosets under multiplication by the $(n/2)$-th roots of unity. In particular a square root of $3^b2^{-a}\zeta^h$ belongs to $\mathbb Q(\zeta)$, by the constant term of a monic factor or its inverse.

Now $eh-vk=a$ and $qh+wk=b$ give odd $h$, since $a,b$ are coprime. Put $\alpha=a\bmod2=e\bmod2$, $\nu=b\bmod2=q\bmod2$. There exists $\xi\in\mathcal O$ with $\xi^2=2^\alpha3^\nu\zeta$ by rescaling the preceding square root. Define
$$
 \begin{aligned}
 H_\pm&=2^{(a+\alpha)/2} U^{k_+/2}
    \ \pm\ 3^{(b-\nu)/2}\xi\zeta^{(h-1)/2} U^{k_-/2},\\
 W_\pm&=2^{(e+\alpha)/2}\ \pm\ 3^{(q-\nu)/2}\xi .
 \end{aligned}
$$
Thus $H_+H_-=2^\alpha G_\zeta$ and $W_+W_-=2^\alpha J$. Use the ideals $(W_\pm)$ with prime factors above two removed. Each then divides $(J)$ and has log index divided by $f$ at least
$$
              \tfrac q2\log 3-O(\log q) .
$$
Indeed every conjugate of $W_\pm$ has modulus at least $2^{\alpha/2}(2^{e/2}-3^{q/2})$ and the discarded norm is at most $2^{\alpha f}$.

Modulo each of these ideals, the corresponding $H_\pm(u)$ vanishes. To see this, the ratio of its unsigned second term to its first is the same as that for $W_\pm$, since
$$
      3^{(b-q)/2}\zeta^{(h-1)/2}2^{(e-a)/2} u^{-k/2}=1
                         \pmod{J}
$$
by $eh-vk=a$, $qh+wk=b$. All denominators are units there. The resultant bound (7) now forces **both** resultants with $H_\pm$ to vanish. This proves divisibility over the field in all cases.

Finally $G_\zeta$ has unit coefficient ideal because $2^a,3^b$ are coprime. Gauss's lemma at each prime ideal of $\mathcal O$ gives integrality of the quotient, proving (6).

## 4. Two incompatible denominator bounds

Put
$$
                R=(T^b-3^b)^{-1} B\in\mathbb Q\otimes\mathcal R .
$$
By (5) and (6), on every projection $U^{2F}V_\zeta R_\zeta$ has integral coefficients modulo $E_\zeta$, being represented by $\zeta^h U^{k_-}(Q_\zeta/G_\zeta)$. The inverse of $U^{2F}$ costs a denominator of at most two because $2F<q$. For $V_\zeta$, clear the determinant of its multiplication matrix. This determinant is the resultant with $E_\zeta$ up to sign. It is a nonzero algebraic integer all of whose conjugates have modulus at most $3^{n_\zeta}$. Indeed its leading coefficient in the product formula for the resultant comes from a root of unity up to sign, and at each root of $V_\zeta$ we have $|E_\zeta|\le3$ and $E_\zeta\ne0$.

Take the product of the absolute norms of these determinants, once per character **order**. Its logarithm is at most $D\log3$. It clears the determinants simultaneously. Inverse Fourier transformation then costs at most a factor $g$, since rational algebraic integers are integers. Thus there is a positive integer $M$ with
$$
               MR\in\mathcal R,\qquad M\le 2g\,3^{2F}.            \tag{8}
$$

On the other hand use the basis $X_i=Z^{vi+w\ell_i} U^{j_i}$ of $\mathcal R$, indexed in chronological order. Extend the dates periodically with $S_{i+p}=S_i+A$ and $\ell_{i+p}=\ell_i+A$. Then
$$
     T X_i=2^{\ell_i-\ell_{i-1}} X_{i-1},\qquad
     B=\sum_i 2^{K_i} X_i,\qquad K_i=k_i-k_*.
$$
Choose $i$ with $K_i=L$, and write $R_i$ for the coefficient of $X_i$. In the 2-adic expansion
$$
        R=-\sum_{j\ge0}3^{-b(j+1)}T^{bj}B
$$
the term with index $j$ contributes valuation
$$
           K_{i+bj}+\ell_{i+bj}-\ell_i
                =K_i+S_{i+bj}-S_i\ge L+bj.
$$
The term $j=0$ is unique at valuation $L$. Thus $v_2(R_i)=L$. At the real place use the opposite expansion
$$
        R=\sum_{j\ge1}3^{b(j-1)} T^{-bj}B .
$$
Both expansions converge by $T^p=2^A$. Since $\ell_{i-bj}-\ell_i\le1-bje/q$,
$$
   0<R_i\le \frac{2^{L+1}3^{-b}}{2^{b(e/q-\gamma)}-1}
           \ll 2^L3^{-b}q^\kappa .
$$
But $MR_i$ is a positive integer divisible by $2^L$. Hence $M\gg3^b q^{-\kappa}$, contradicting (4) and (8). This proves the first assertion of (1).

## 5. Removing the spread assumption

Suppose $F< q^{1/(\kappa+2)-\epsilon}$ along a sequence. The proof of [CycleSpread (3)](CycleSpread.md#4-a-descent-through-the-exponents) requires only $F^2=o(q)$ and $F^{\kappa+1}\log q=o(q)$, both valid here. It gives
$$
                        L\ll F^{\kappa+1}+F^2\log q .
$$
Thus $\max(F^{\kappa+1},FL)\ll F^{\kappa+2}\log q\le q^{1-\eta}$ for some fixed $\eta>0$, contradicting the first assertion. This proves the second assertion of (1).

The argument does not exclude high rank, prove convergence, or give an effective threshold here. [Exact checks](check_cycle_inverse.py) address finite identities including both signs of $k$ and the split case. They cannot verify the asymptotic claim.

## 6. What happens on rational cycles

One can reverse the argument to measure how far a low-rank rational word is from integrality. Let $q\to\infty$, $0< e-q\gamma=O(\log q)$ and $\log g=O(\log q)$. Primitivity is no longer needed. Assume either both bounds (2) or just $F\le q^{1/(\kappa+2)-\epsilon}$ for some fixed $\epsilon>0$. The latter implies (2), possibly for a smaller fixed positive exponent, by §5. In CycleSpread §§1–4 the only estimates needed there from integrality and primitivity are exactly the clock and size hypotheses just given. Then some layer order $d\mid g$ satisfies
$$
     \frac{\log c_d}{\varphi(d)}
            \ge \left(\tfrac12\log 3-o(1)\right)q ,             \tag{9}
$$
where $c_d=D_d/\gcd(D_d,N)$ divides the reduced denominator $c$ of the orbit. **For all $g$ this implies $\log c\ge (\log 3-o(1))q$** after checking the two rational characters.

Indeed §§1–2 and §4 use no integral orbit hypothesis beyond the specified size and clock bounds. Hence (6) must fail on some layer, since otherwise (8) would contradict (4). On that layer take $G_\zeta$ if irreducible and otherwise an irreducible $H_\pm$ failing to divide $Q_\zeta$. Its resultant with $Q_\zeta$ is nonzero and satisfies (7). Use the corresponding quotient in §3, by $(J)$ or by the odd part of $(W_\pm)$. In either case $c_d Q_\zeta(u)=0$ by the definition of the layer order. The resultant therefore evaluates to an element killed by $c_d$. Each quotient is cyclic as an additive group, being a quotient of $\mathbb Z/D_d$. A cyclic group of size $m$ has at most $c_d$ elements killed by $c_d$, forming the subgroup of multiples of $m/\gcd(m,c_d)$. Reducing further modulo this subgroup kills the resultant and retains index at least $m/c_d$. Comparing with (7) proves (9).

For $d\ge3$ we have $\varphi(d)\ge2$, proving the asserted full lower bound for $\log c$. For $d=1,2$, a split would give a rational $\xi$ with $\xi^2=\pm2^\alpha3^\nu$. At least one of $\alpha,\nu$ equals one by coprimality. Neither sign can give a rational square. Thus there is no split at either rational character, and the full index $D_d$ gives $\log c_d\ge (\log 3-o(1))q$. In particular this handles $g=1$, where $c=c_1$.

The [finite controls](check_cycle_inverse.py) use 1,320 words with 18,564 coefficient checks. They also test 809 split cases for each sign of $k$ and 144 examples of clearing determinants across all characters.

[voutier]: https://www.impan.pl/shop/publication/transaction/download/product/108973?download.pdf=#page=4
