# An unconditional bound for a block of actual Collatz parity bits

**PROPOSED. Finite, elementary proof.** This result uses no asymptotic Collatz conjecture or unreviewed analytic theorem. It concerns the actual shortcut process on ordinary positive integers. It gives a communication and analytic-rank result without the hitting-time hypotheses elsewhere in this folder. The character calculation is related in method to [PR 239, Curvature §1][C], which works with trit units and rational starts. Here the cut is in the binary input and the retained data are future parity bits.

## 1. Statement

Write $T(2z)=z,\ T(2z+1)=3z+2$ and $b_j(x)=T^j x\bmod2$. For any integers $N>t\ge2$ take the odd residues $G=(\mathbb Z/2^N\mathbb Z)^\times$ represented by their least positive representatives. Define
$$
             Y(x)=(b_t(x),b_{t+1}(x),\ldots,b_{N-1}(x)).
$$
For independent uniform $U,V$ on $G$, put $Y=Y(UV)$ using the ordinary integer product. It is exactly uniform on $\{0,1\}^{N-t}$. Set
$$
      m_0=\lfloor(t+1)/2\rfloor,\qquad
      \rho_t=\sqrt{2(t+1)}\,2^{-m_0/2}.
$$
For all complex functions $g,h$ on $G$ and $|F|\le1$ on the $N-t$ retained bits,
$$
  \left|\mathbb E\,g(U)h(V)\big(F(Y)-\mathbb EF(Y)\big)\right|
       \le \rho_t\,\|g\|_2\|h\|_2 .                               \tag{1}
$$
Norms use uniform probability. The right side is exponentially small in $t$ for bounded $g,h$, uniformly in $N$. Thus one can retain **every parity from index $t$ through $N-1$**, however long the remaining block. In particular an approximation to even one of these parity bits with fixed positive advantage needs binary matrix rank at least $t/4-O(\log t)$. The full block stays close to uniform even conditional on the transcript of a two-player protocol revealing $o(t)$ bits of external information in the sense made precise in §4.

## 2. Proof by a binary cut

The first $j$ shortcut parities are a bijective encoding of the input modulo $2^j$. Indeed for $x=b+2^k z$,
$$
       T^k x=T^k b+3^{Q_k(b)}z, \qquad
                 Q_k(b)=\sum_{i<k} b_i(b).
$$
This follows by induction, since the first $k$ bits agree. Changing the next binary input bit therefore toggles the next parity. The initial parity is fixed to one on $G$, and all $N-1$ subsequent parities through index $N-1$ are independent fair bits. This proves uniformity and also shows that the true product and its reduced representative have identical tested blocks.

For every nontrivial multiplicative character $\chi$ on $G$ we show
$$
              |\mathbb E_{x\in G}\chi(x)F(Y(x))|\le\rho_t.           \tag{2}
$$
Let $2^n$ be the conductor of $\chi$, the smallest power of two through which it factors. For $n\le t$, $F(Y)$ is independent of $x\bmod2^n$ by the parity bijection, giving zero. For $t<n\le N$, average over the parity bits at indices $n,\ldots,N-1$. This replaces $F$ by a function $F_n$ of bits $t,\ldots,n-1$ alone with $|F_n|\le1$. Now $x$ is uniform odd modulo $2^n$.

Put $k=\lceil n/2\rceil$, $m=n-k$, so $m_0\le m\le k$. Write $x=b+2^k z$ where $b$ is uniform odd below $2^k$ and $z$ is independently uniform modulo $2^m$. Since $2k\ge n$, the map $z\mapsto1+2^k z$ is a group isomorphism from the additive residues modulo $2^m$ onto that subgroup of units modulo $2^n$. Thus for some **odd** $a$,
$$
        \chi(b+2^k z)=\chi(b)e(a b^{-1}z/2^m),
        \qquad e(s)=\exp(2\pi i s).
$$
Indeed an even $a$ would kill $1+2^{n-1}$ and reduce the conductor.

If $k>t$, retain the pattern $P(b)=(b_t(b),\ldots,b_{k-1}(b))$ already seen by the cut. If $k\le t$, let it be the empty word. In either case
$$
       F_n=D_{P(b)}(3^{Q_k(b)}z+T^k b)
$$
for functions $D_P$ of modulus at most one on the additive residues modulo $2^m$. Once $P$ is fixed the remaining parity test uses only indices $\max(0,t-k),\ldots,m-1$ at the new state, so $D_P$ does not otherwise depend on $b$. Use the additive Fourier transform $\widehat D(j)=2^{-m}\sum_y D(y)e(-jy/2^m)$. After the invertible change of variable in $z$, the magnitude of the conditional character average is exactly
$$
        |\widehat D_{P(b)}(-a b^{-1}3^{-Q_k(b)})|.
$$

For each **fixed pair** of pattern $P$ and odd frequency, $Q_k(b)$ has at most $t+1$ possible values. This is immediate if $k\le t$. Otherwise $Q_k(b)=Q_t(b)+|P|_1$, where $|P|_1$ counts ones. For each possible count, the displayed frequency determines $b$ modulo $2^m$. Thus the pair occurs for at most $(t+1)2^{k-m}$ of the $2^{k-1}$ possible $b$'s. Cauchy–Schwarz and additive Parseval now give
$$
 \begin{aligned}
   |\mathbb E_x\chi(x)F(Y(x))|^2
         &\le 2(t+1)2^{-m}\sum_{P,j}|\widehat D_P(j)|^2\\
         &\le 2(t+1)2^{-m+\max(k-t,0)}
          \le\rho_t^2.
 \end{aligned}
$$
For the last inequality, $m\ge m_0$ if $k\le t$, while $m-k+t\ge t-1\ge m_0$ if $k>t$. Counting $Q_k$ **after** fixing the retained pattern keeps this bound independent of $N$.

This proves (2). Finally expand the centered function $F(Y(x))-\mathbb E F(Y)$ in multiplicative characters. Its constant coefficient is zero. At $x=UV$ every other term separates into $\chi(U)\chi(V)$. Bound the coefficient by (2), sum by Cauchy–Schwarz and use multiplicative Parseval for $g,h$. This proves (1).

## 3. Rank and nonuniform factors

Let $B(U,V)$ be any binary approximation to one chosen bit of $Y$ with success probability $1/2+\eta$, $\eta>0$. In [BIAS (1)](BIAS.md) take the two basis-vector inputs and let $r$ be the analytic rank. For a matrix over $\mathbb F_2$ this is its ordinary binary rank, because the probability that a uniform input lies in its kernel is $2^{-r}$. Apply (1) above to each product of signs in that identity with $F$ the sign of the chosen parity bit. This has zero mean and yields
$$
        2\eta\le 2^r\rho_t,\qquad
        r\ge m_0/2-\tfrac12\log_2(2(t+1))+\log_2(2\eta).             \tag{3}
$$
The same calculation works for any balanced Boolean function of the block.

For independent nonuniform factors with respective largest atom at most $2^{d_1}/|G|$ and $2^{d_2}/|G|$, take $g,h$ to be their densities relative to uniform in (1). Then the total variation distance of the output block to uniform is at most $\rho_t 2^{(d_1+d_2)/2}$, by testing indicators. In particular one can lose a combined $(1/2-\epsilon)t$ bits of min-entropy for fixed $\epsilon>0$ and still get exponentially small error in $t$. For example $t=\lceil 16\log_2 N\rceil$ gives an output of $N-O(\log N)$ parity bits and error $O(N^{-2}\sqrt{\log N})$ when $d_1+d_2\le t/4$.

## 4. The whole block conditional on a transcript

Use two players, one seeing each factor, with the public blackboard, public coins $R$ and independent private coins of [INFORMATION §1](INFORMATION.md). Let $\Pi$ be the public transcript and $I=I((U,V);\Pi\mid R)$ in natural units. For every $K>0$,
$$
 d_{\rm TV}\big(\mathcal L(Y,R,\Pi),
           \mathrm{Unif}(\{0,1\}^{N-t})\otimes\mathcal L(R,\Pi)\big)
               \le e^K\rho_t+(I+1/e)/K .                          \tag{4}
$$
Use only the elementary likelihood cap in [INFORMATION §2](INFORMATION.md). For an arbitrary event in the joint space, its section at fixed coins and transcript is a test $F$ of the output block with $0\le F\le1$. Subtract its uniform mean. Under the reference law, the transcript is independent of the inputs, and the actual law has density $\ell$ as there. Replacing $\ell$ by $h_K(\ln\ell)$ costs at most the second term of (4), since each centered test is bounded by one. At fixed coins and transcript the capped likelihood is $e^K$ times an average of products of two functions of modulus at most one, one on each factor. Apply (1) to this particular centered test and integrate, obtaining the first term. Taking the supremum over events proves (4).

Choosing $K=(\ln 2)t/8$ gives vanishing distance when $I=o(t)$. In particular any fixed advantage in predicting any one bit requires $\Omega(t)$ expected communication. This is about a product presented as **two factors**. The observation model in which a single machine receives the ordinary binary expansion of that product is different. Neither the statement nor the proof supplies P-completeness or a claim about eventual convergence.

[C]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/CURVATURE.md
