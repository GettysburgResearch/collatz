# Character sums on the surviving binary pairs

**PROPOSED, conditional on the affine pair bound [Two groups (2)](../dual/TWOGROUP.md) and, for the Fourier application, the joint trit input of [Exact packets](EXACTPACKETS.md).** We sharpen [Transfer](../dual/TRANSFER.md) by using the structure of the set on which a terminal difference is supported. The proof uses the pointwise majorants from [Exact §2](../dual/EXACT.md). It does not need the two-pair estimate or the second moment of [Multiplicity](MULTIPLICITY.md).

## 1. Statement

Keep the notation of [Dissociated](../dual/DISSOCIATED.md) and Transfer. Let $X=B2^R$ with $B\ge1$, let $|f|\le1$ satisfy $f(Tn)=f(n)$ above B, and put $g(x)=f(\lfloor x\rfloor)$ and $e(t)=\exp(2\pi i t)$. For $0<a<b<c<1$ fixed, $2^{-bR}\le|\xi|\le2^{-aR}$, and a weight $|v|\le1$ with Lipschitz constant at most $2^{-cR}$ on $[X,2X]$, we obtain
$$
        \boxed{\qquad
          \left|\frac1X\int_X^{2X}v(x)g(x)e(\xi x)\,dx\right|
                        \ll_{a,b,c} R^{-3/4}.\qquad}                         \tag{1}
$$
One may use a Hilbert-valued f in the unit ball by duality. The same bound holds in Dissociated (6) for the discrete weighted difference of means. Thus under the additional hypotheses of [Entropy](../dual/ENTROPY.md) the real or complex slice cost at sufficiently small fixed squared error is $\gg_f R^{3/2}$.

## 2. A single binary mask

Fix $\eta>0$. Set $N=\lfloor\eta R/100\rfloor$ and let $1\le w\le N^{1/20}$ be an integer. For real z start two arms at
$$
                 \lfloor z\rfloor+b_i(z),\qquad i=1,2,
$$
where $b_i$ are integer valued, measurable and periodic of period $3\cdot2^w$ with absolute value at most $2^w$. Write $P_u(z)$ for the indicator of failure to merge **in value and cumulative odd count at the same date** through u shortcuts. Use the signed extension of the parity rule if necessary. The mask $P_N$ has period $P=3\cdot2^N$.

Let $1\le m\le 2\sqrt R$, and suppose
$$
         \beta_j=\beta_0 r_j,\qquad r_j=2^{a_j}3^{-j},
         \quad 0\le j<m,\qquad
         a_0=0,\quad a_{j+1}-a_j\in\{1,2\},
         \qquad 2^{-R^{1/20}}\le|\beta_0|,\quad |\beta_j|\le1 .
$$
The exponents $a_j$ are integers. For any interval U of length at least $2^{\eta R}/2$ and complex coefficients $|c_j|\le C_0$ we claim
$$
      \boxed{\qquad
       \frac1{|U|}\int_U P_N(z)
                     \left|\sum_j c_j e(\beta_j z)\right|\,dz
             \ll_\eta (1+w)^2 C_0\sqrt{m/R}.\qquad}                          \tag{2}
$$
A near resonance between two frequencies on the period P creates an arithmetic case. In that case all the frequencies can be placed on one rational grid. Its binary denominator exponents are ordered, which lets us use different conditioning dates for different groups of terms.

For later use, on a complete period P the fractional part, initial trit of $\lfloor z\rfloor$ and N low binary digits are independent. Expose the fractional part and trit, then the binary digits, writing $\mathcal F_u$ for this information through u low digits. At date w the shifts and both parity prefixes are known. At every subsequent date the two next parities are predictable permutations of one fresh binary digit. The absolute difference $g_u$ of the two odd counts is at most w at date w. At $u\ge w$ the log-intercept in the affine pair bound is $O(1+w+u)$ deterministically. Indeed write $\lfloor z\rfloor=z_0+2^u V$ with $0\le z_0<2^u$. The two endpoints have slopes powers of three in V and constant terms $T^u(z_0+b_i)$ of absolute value at most $\exp(O(1+w+u))$. Their absolute intercept divided by three to the power of the grade gap is bounded by the sum of these absolute constant terms. The unused quotient is uniform through the remaining needed bits.

The pair bound at w and the signed count-difference martingale after w imply
$$
 \begin{aligned}
       \mathbb E P_u&\ll (1+w)/\sqrt{1+u-w},\\
       \mathbb E g_u^2&\le w^2+\sum_{j=w}^{u-1}\mathbb E P_j
                                    \ll w^2+(1+w)\sqrt u ,
                        \qquad w\le u\le N .                                  \tag{3}
 \end{aligned}
$$
In particular for $u\ge2w$, Cauchy–Schwarz gives
$$
              \mathbb E[P_u(g_u+\sqrt u)]\ll(1+w)^2 .                          \tag{4}
$$
The same assertions hold on any period that is an integer multiple of P, with any additional **odd** residue revealed at the outset, provided that odd modulus divides the enlarged period. Indeed this does not affect the uniform binary digits conditional on the odd residues and fractional part. If the odd modulus contains three, the initial trit is already fixed.

## 3. Reduction to one rational scale

Suppose first that for every two different indices,
$$
            \|P(\beta_i-\beta_j)\|_{\mathbb R/\mathbb Z}>2^{-\eta R/2}.
$$
Use complete consecutive periods P inside U, discarding end lengths of at most $2P$ at negligible cost. At each fixed position within the period, the mean square of the character sum over these periodic translates is at most $O(m C_0^2)$. Indeed the diagonal contributes at most $m C_0^2$ and each off-diagonal term costs at most $O(C_0^2 P 2^{\eta R/2}/|U|)$ by the geometric sum. Use Cauchy–Schwarz on the translates and (3) for the mean of $P_N$ to get (2).

Otherwise fix $i\ne j$ and an integer k with
$$
          |P\beta_0(r_i-r_j)-k|\le2^{-\eta R/2}.
$$
The $r_j$ are distinct by unique factorization and have a common denominator $3^{m-1}$ with numerators at most $2^{O(m)}$. Thus $|r_i-r_j|\ge2^{-O(m)}$ and $k\ne0$ for large R. Set
$$
               \beta'_l=\frac{k r_l}{P(r_i-r_j)} .
$$
These distinct rational frequencies have absolute value at most two, satisfy $|\beta'_l-\beta_l|\le2^{-\eta R/2+O(m)}$ and have a common period Q divisible by P with
$$
                    Q\le P\,2^{O(m)} .
$$
Indeed write $r_l=n_l/3^{m-1}$ and use $Q=P|n_i-n_j|$. Divide U into intervals of length $2^{\eta R/3}$, with an end piece of negligible relative length. On each full interval freeze $e((\beta_l-\beta'_l)z)$ at the left endpoint. This changes the character sum by $O(m C_0 2^{-\eta R/6+O(m)})$. Use complete periods Q there, again with exponentially small relative end cost. It now suffices to prove (2) on one complete period Q at the frequencies $\beta'_l$, for arbitrary coefficients of the same size bound.

## 4. Conditioning by denominator

Write $d_j$ for the exponent of two in the reduced denominator of $\beta'_j$. Thus $d_j=\max(0,d_0-a_j)$. All positive $d_j$ are distinct, and successive positive values decrease by one or two. We use normalized measure on the complete period Q. Let $Q_o$ be its odd part, a multiple of three.

The following two orthogonality statements are useful.

* Among indices with $d_j=0$, condition on the fractional part, the trit and all N low binary digits. The conditional cross term of two frequencies vanishes unless their difference times P is integral, by averaging over lifts of the period P. Since both denominators are odd, this requires their difference times three to be integral. The frequencies are distinct and in $[-2,2]$, so each frequency has boundedly many such partners.
* For positive $d_j>u$ condition instead on the fractional part, the residue modulo $Q_o$ and u low binary digits, where $u\le N$. The conditional cross term for two different such indices vanishes, because the binary denominator of their difference has exponent $\max(d_i,d_j)>u$. This follows by taking the two fractions to a common denominator and testing oddness of the numerator. The average over lifts in steps $Q_o2^u$ is therefore zero. Each individual character with $d_j\le u$ is determined by this conditioning.

The first statement bounds the part with $d_j=0$ in (2) by $O(C_0\sqrt m\,\mathbb E P_N)$, by conditional Cauchy–Schwarz. For $d_j>N/8$ replace $P_N$ by the larger $P_{\lfloor N/8\rfloor}$ and use the second statement at $u=\lfloor N/8\rfloor$. These contributions fit (2) by (3). For $0<d_j<8w$ use (3) and the trivial sum over at most $8w$ terms, which also fits (2).

Group the remaining indices into intervals $L\le d_j<2L$ with $L=8w\cdot 2^b$, $b=0,1,\ldots$, retaining only $d_j\le N/8$. For a nonempty group let its sum be $S_L$, with $n_L$ terms. Let $\mathcal G_u$ denote the filtration with the full odd residue as in the second statement. Then $S_L$ is known at $2L\le N/4$, while at $L-1$ the conditional second moment of $S_L$ is at most $C_0^2 n_L$. At date $2L$ the pair bound gives
$$
       \mathbb E(P_N\mid\mathcal G_{2L})
              \ll N^{-1/2}P_{2L}(g_{2L}+\sqrt L).
$$
The signed count difference has conditional second moment at $2L$ at most $g_{L-1}^2+L+1$ given $\mathcal G_{L-1}$. Also $P_{2L}\le P_{L-1}$. Conditional Cauchy–Schwarz at $L-1$ followed by (4) now gives
$$
 \begin{aligned}
         \mathbb E[P_N|S_L|]
          &\ll N^{-1/2}\mathbb E[P_{2L}(g_{2L}+\sqrt L)|S_L|]\\
          &\ll N^{-1/2} C_0\sqrt{n_L}\,
                            \mathbb E[P_{L-1}(g_{L-1}+\sqrt L)]\\
          &\ll N^{-1/2} C_0\sqrt{n_L}(1+w)^2 .
 \end{aligned}
$$
Finally $\sum_L\sqrt{n_L}\ll\sqrt m$. For $L\le m$ use $n_L\le L$ and the geometric sum. For $L>m$ the positive exponents lie in an interval of length at most $2m$, meeting at most a bounded number of those bands. This proves (2), including the resonant case.

## 5. Application to a single physical character

Use [Transfer §§1–2](../dual/TRANSFER.md) with source weight v and $J=1/(4|\xi|)$. Its exact expansion, grouping by the visited log widths l, and its discarded terms are unchanged. We may take the low layers to be $0\le l\le R^{1/40}$, since Transfer (6) removes larger l with arbitrary power savings. Retain counts q within $\sqrt R\log^2 R$ of $(\log_2 J-l)/d$, $d=2-\log_2 3$. Write
$$
    G_{lq}=3^q2^{-\lceil\log_2 J-l+q\log_2 3\rceil},\quad
    \theta_{lq}=\xi/G_{lq},\quad Y_l=2^l X/J.
$$
In each layer the common multiplier is
$H_l=A_{2^l}(g-g(\cdot/2)/2-g(3\cdot/2)/2)$ for $l\ge1$ and
$H_0=(A_1-A_2)g$. Choose $0<\eta<\min(c-b,1-b)$ fixed and small. As in Transfer §3, freeze the source weights on each full interval U of length $2^{\eta R}$ in $[Y_l/2,2Y_l]$, split also at the endpoints for the individual counts. The errors and discarded pieces are exponentially small. It remains to bound the normalized sum of the integrals
$$
     \frac1{Y_l}\sum_U\int_U
         |H_l(y)|\left|\sum_q b_{Uq}e(\theta_{lq}y)\right|\,dy ,
            \qquad |b_{Uq}|\ll p_{lq},                                         \tag{5}
$$
with the visit probabilities of Transfer (5).

By [Exact (4)](../dual/EXACT.md) the absolute multiplier is bounded by a sum of nonnegative multiples of $P_N(Ay)$ with $A\in\{1/2,1,3/2\}$, $w=l+C_1$ for a fixed sufficiently large integer $C_1$, and total coefficient $O_D((1+l)^{-D})$ for any fixed D. We can use the shorter deadline $N=\lfloor\eta R/100\rfloor$ in §2 by nonnegativity, taking the available-height parameter in Exact to be $(1-b)/2$. For $l=0$ the bound follows by the direct comparison of the two bounded widths with $g(y)$. The required $w\le N^{1/20}$ holds for large R.

Split the retained counts into consecutive blocks of length $\lfloor\sqrt R\rfloor$ or shorter, starting at their center and proceeding outwards in both directions. On a block with first count $q_0$, make the substitution $z=Ay$ for one mask. Its interval has length at least $2^{\eta R}/2$, and the frequencies
$$
             \beta_j=\theta_{l,q_0+j}/A
$$
have exactly the form in §2. The exponent $a_j$ is the difference of the two rounded dates. Successive increments are one or two, and $2^{-l}/4\le|\theta_{lq}|<2^{-l}/2$ gives both frequency size conditions. Use (2) with $C_0$ a constant times the maximal $p_{lq}$ in that block. By the Gaussian bound in Transfer (5), the sum of these maxima over all blocks is $O(R^{-1/2})$. Since $\sqrt{m/R}\ll R^{-1/4}$, summing the block estimates and restoring the mask weights bounds (5) by
$$
                              O_D((1+l)^{2-D}R^{-3/4}).
$$
Sum over l with $D=4$. This proves (1). Transfer of discrete averages as in Dissociated §3 and the real projection argument of Entropy §1 give the stated consequences.
