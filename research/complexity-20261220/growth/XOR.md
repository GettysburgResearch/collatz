# Carry information beyond the binary horizon

**Proposed written theorem, 20 December 2026.** Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$. Put $\lambda=\log_2 3$, $\rho=1/\lambda$, $\beta=\rho-10^{-7}$ and $\zeta=0.93647$. Let $Q_j$ count odd departures in $j$ steps. For each positive integer $L$ and interval $J$ of at most $2^{2L}$ consecutive positive integers,
$$
  \#\{x\in J:Q_L(x)\ge\beta L,\quad Q_{3L}(x)\ge3\beta L\}
                                      \ll 2^{2\zeta L}.          \tag{1}
$$
The threshold in this result is ineffective.

Consequences include the following.

* On any segment of **distinct** positive shortcut states, the number of visits at or below $Y$ is $O(Y^\zeta)$. Excursions above $Y$ can have arbitrary length. This applies to any escape and to one primitive period of a cycle.
* There are $O(2^{\zeta n})$ positive $n$-bit starts staying at or above their launch through $3\lceil n/2\rceil$ steps. The binary-horizon count in [Full clocks](FULL_CLOCKS.md) and [Injection](../logspace_audit/INJECTION.md) illustrates the change in scale. Even complete small-partner tests at that earlier horizon can leave the exponent $h_2(\rho)=0.9499555\ldots$ cumulatively.
* With the additional fixed-cone estimate used in [PR 246, Horizon][horizon], the fraction of starts through $X$ staying at or above $M$ to the deadline specified there is $O(M^{-0.06353})$.

[PR 246, Four parity blocks][fourth] obtains $0.9408$ for visits, using a different grade test at lengths $L$ and $4L$ on intervals of size $2^{3L}$. We use its idea of splitting a block at the minimum of its score and the same arithmetic separation principle. Here the information calculation conditions on the two low digit histories that produce a future parity by XOR. It controls possible **dependence** between those histories under the uniform law on the selected survivors. The argument arose from the [digit-cut problem](../space/CUT.md). It imposes no conjectural distribution on post-horizon parities.

## 1. Separate two contributions to the state at time $2L$

For a binary word $w=(w_0,\dots,w_{L-1})$ put $q_j=\sum_{i<j}w_i$, $q=q_L$ and
$$
 C(w)=\sum_{i<L}2^i w_i3^{q-q_{i+1}},\qquad
                 2^LT^L(x)=3^q x+C(w)
$$
on its parity class. Distinct words at fixed count have distinct $C$, since $-3^{-q}C\bmod2^L$ determines the word. The parity bijection follows by lifting one bit at a time. With $V_j=\lambda q_j-j$ choose the first minimum $b$ on $[0,L]$ and group by $(q,b,q_b)$. Define $h=V_L-V_b\ge0$. Then
$$
             0\le C(w)\le L2^{L+h}.
$$
This follows term by term from $i+\lambda(q-q_{i+1})=L+V_L-V_i-\lambda$ when $w_i=1$. The group has cardinality at most $2^{S}$, where $S=\sum \ell h_2(p)$ over the two parts cut at $b$, $\ell$ their lengths and $p$ their respective proportions of ones. Omit empty parts. This is the binomial entropy bound, with $h_2$ the binary entropy in bits. Also $h$ is the sum of $\ell(\lambda p-1)$ on the final part only.

Fix one group each for the first and second blocks $w_1,w_2$ of length $L$. Denote their parameters by subscripts, put $q=q_1+q_2$ using the two **block totals**, and keep only $q_1\ge\beta L$. The state $y=T^{2L}(x)$ satisfies
$$
 y\equiv A_1(w_1)+A_2(w_2)\pmod{3^q},\qquad
 A_i(w_i)=\left[2^{-(L+f_i)}3^{a_i} C(w_i)\right]_{3^q},
$$
where $(f_1,a_1)=(L,q_2)$, $(f_2,a_2)=(0,0)$, and brackets mean least nonnegative residue. For $x\in J$ there are only a bounded number of possible integers $z$ in
$$
                     y=A_1+A_2+3^q z .                            \tag{2}
$$
Indeed the range of $3^q x/2^{2L}$ has length at most $3^q$, the total correction lies in $[0,(3/2)^q]$ by summing backward over odd steps, and $0\le A_i<3^q$. The size of the left endpoint of $J$ is irrelevant. Fix $z$ as well.

### A bound on multiplicities

For $\eta=10^{-5}$ and either block,
$$
 \max_r\#\{w_i:A_i(w_i)\equiv r\bmod 2^L\}
                      \le 1+L2^{h_i+\eta L}                      \tag{3}
$$
for all sufficiently large $L$. Suppress the subscript, writing $a,f$ for the count and length of the following tail. Suppose two contributions agree modulo $2^L$. They are both multiples of $3^a$. Hence their difference is $3^a 2^L d$ for some integer $d$ with $|2^L d|<3^{q-a}$. Write $C$ for the difference of their numerators. The congruence gives
$$
                    2^{2L+f}d=3^{q-a}v+C .
$$
Suppose $0<|C|\le2^{(1-\eta)L}$. Then $v\ne0$, $|v|\le2^{L+f}+1$ and $\lambda(q-a)\ge\lambda\beta L$. Thus $|3^{q-a}v/C|\to\infty$. Apply the [$p$-adic Subspace Theorem, Theorem 11.1.2][ST] to $(U,V)=(3^{q-a}v,C)$ with forms $U,V$ at infinity and 3 and $U+V,V$ at 2. Their product of normalized absolute values is at most
$$
             |v C|\,2^{-(2L+f)}\le 2^{1-\eta L}.
$$
The height is at most $2^{7L}$, so all such points for large $L$ lie on finitely many rational lines. The divergent ratio with $V\ne0$ rules this out. Thus the distinct numerators in one fiber have spacing greater than $2^{(1-\eta)L}$. Their range proves (3). This is the same cancellation at 3 as in [CUT §1](../space/CUT.md#1-the-diophantine-observation).

## 2. A conditional XOR estimate

Take the uniform law on the $2^M$ starts satisfying both tests in (1) within the fixed groups and fixed $z$, ignoring empty cells. $M$ denotes the logarithm of the count and need not be integral. Each pair of words determines its launch in $J$ since $|J|\le2^{2L}$. Write
$$
   A=A_1\bmod2^L,\quad B=A_2\bmod2^L,\quad
   S=S_1+S_2,\quad P=h_1+h_2+2\eta L+O(\log L).
$$
Use Shannon entropy in bits. By (3), the pair $(A,B)$ has entropy at least $M-P$. Data processing gives
$$
                 I(A;B)\le I(w_1;w_2)\le S-M.                    \tag{4}
$$

At bit $j$, starting at zero, let $\mathcal F_j$ contain the earlier, less significant bits of **both** $A$ and $B$. Write $I_j=I(A_j;B_j\mid\mathcal F_j)$ and $G_j=H(A_j\mid\mathcal F_j)+H(B_j\mid\mathcal F_j)$. The chain rule and conditioning give
$$
    \sum_j(G_j-I_j)=H(A,B)\ge M-P,\qquad \sum_j I_j\le I(A;B).     \tag{5}
$$
Indeed $\sum G_j\le H(A)+H(B)$. This retains the full joint past and does not posit independent words.

Let $Z_j=2(T^j(y)\bmod2)-1$. Given $\mathcal F_j$, this sign is a known sign times $(-1)^{A_j+B_j}$. The addition carry and the constant in (2) are known at the relevant places. The $j$th parity is the $j$th bit of $y$ up to complementation by a function of lower bits, again by the odd lifting coefficient.

Fix a particular joint past. Let the two marginal bit signs have means $a,b$. Under the product of the two conditional marginals the expectation of $\exp(t Z_j)$ is at most $\cosh t+|ab|\sinh t$ for $t>0$. Relative entropy against this product, or Jensen applied to the likelihood ratio, therefore gives, after averaging over the past,
$$
 t\,\mathbb E Z_j\le (\ln2)I_j+\ln\cosh t
                             +u\,\mathbb E |ab|,\qquad u=\tanh t.
$$
Here $\ln(1+r)\le r$ was used. Since $|ab|\le(a^2+b^2)/2$ and $v^2\le 2\ln2\,(1-h_2((1+v)/2))$ (differentiate twice), the last expectation is at most $(\ln2)(2-G_j)$.

The second grade gives $\sum_j Z_j\ge(6\beta-1)L-2q$ for every start. Summing and applying (4)–(5) yields the crucial inequality
$$
 \begin{split}
 t((6\beta-1)L-2q)
 &\le L\ln\cosh t+(\ln2)\bigg[\sum I_j+u(2L-\sum G_j)\bigg]\\
 &\le L\ln\cosh t+(\ln2)\big[(1-u)S-M+u(2L+P)\big].              \tag{6}
 \end{split}
$$
In particular the uncertainty $P$ from arithmetic separation is multiplied by $u$. Charging it in full would lose this estimate.

### A sharper conditional comparison by binary hypercontractivity

In fact (6) still holds for the smaller coefficient
$$
                 u=\frac{\tanh t}{1+\tanh t}.                         \tag{7}
$$
We give the two-bit argument explicitly. Fix a joint past and write the two bit signs as $a,b\in\{-1,1\}$ with law $P_*$. Then $Z=\pm ab$ with a fixed choice of sign. Define a reference law
$$
    \pi(a,b)=\frac{\exp(t Z)}{4\cosh t},\qquad r=\tanh t,\qquad p=1+r.
$$
Its marginals are the fair law $\nu$ and the absolute correlation is $r$. For nonnegative functions $f,g$ on one sign each,
$$
             \mathbb E_\pi f(a)g(b)
                 \le \|f\|_{L^p(\nu)}\|g\|_{L^p(\nu)}.              \tag{8}
$$
Indeed write $f(a)=f_0+f_1a$ and similarly for $g$. By Cauchy–Schwarz the left side is at most
$(f_0^2+r f_1^2)^{1/2}(g_0^2+r g_1^2)^{1/2}$.
The needed scalar bound follows for $|x|\le1$ from
$$
  \frac{(1+x)^p+(1-x)^p}{2}\ \ge\ (1+(p-1)x^2)^{p/2}.
$$
For $|x|<1$ the second derivative on the left is at least $p(p-1)$ by convexity of $s^{p-2}$ on $s>0$. On the right it is at most $p(p-1)$ by differentiating and using $p\le2$. Values and first derivatives agree at zero. Use $x=f_1/f_0$ and $x=g_1/g_0$, with zero functions immediate.

Let $P_a,P_b$ denote the marginals of $P_*$ and write relative entropy $D$ in nats. Insert $f=(dP_a/d\nu)^{1/p}$ and $g=(dP_b/d\nu)^{1/p}$ in (8). Both norms are one. Jensen applied to the likelihood ratio gives
$$
 D(P_*\|\pi)\ \ge\ \mathbb E_{P_*}\ln(fg)-\ln\mathbb E_\pi(fg)
        \ \ge\ \frac{D(P_a\|\nu)+D(P_b\|\nu)}{1+r}.
$$
Any zeros of $fg$ have zero $P_*$ probability. Expand the left side as
$$
 D(P_*\|\nu\otimes\nu)-t\,\mathbb E_{P_*} Z+\ln\cosh t .
$$
Since the first term is the sum of the two marginal divergences and the mutual information in nats, averaging over pasts gives
$$
        t\,\mathbb E Z_j\le\ln\cosh t+(\ln2)\big[I_j+u(2-G_j)\big]
$$
with (7). This is precisely the input to (6).

## 3. A scalar maximization

For either choice of $u$, each of the two parts in each block contributes to $(1-u)S+u(h_1+h_2)+2tq/\ln2$ at most its length times
$$
   F_j=(1-u)\log_2\left(1+2^{(2t/\ln2+j\lambda u)/(1-u)}\right)-ju,
           \qquad j=0,1
$$
for the initial and final part respectively. This is $\max_{0\le p\le1}[(1-u)h_2(p)+(2t/\ln2+j\lambda u)p-ju]$ by elementary differentiation. Since the total length is $2L$, (6) gives
$$
   \frac M{2L}\le
    \max(F_0,F_1)+u(1+\eta)
          +\frac{\ln\cosh t-(6\beta-1)t}{2\ln2}
          +O((\log L)/L).
$$
For $t=7/40$ and the basic coefficient $u=\tanh t$, the constant part is less than $0.93846$. For $t=36907/200000$ and the sharper (7), it is less than $0.936463$. Both comparisons are checked by rational intervals in [check_xor.py](check_xor.py). Polynomially many choices of groups and boundedly many values of $z$ are absorbed by the gap to $0.93647$. This proves (1).

## 4. Applications

For $n$-bit starts with no drop through $3L$, $L=\lceil n/2\rceil$, multiplying out the additional odd factors $1+1/(3T^i x)$ gives $Q_j(x)\ge\rho j-O(j2^{-n})$ at $j=L,3L$. This proves the stated count.

For visits we recall the argument in [Four parity blocks §5][fourth] to specify the uniformity. In any finite segment of distinct states let $M(Y)$ count visits up to $Y$ and take $L=\lceil(\log_2 Y)/2\rceil$, $m=3L$. Discard the final $m$ dates. A visit whose next $m$ steps all stay above $Y/m^4$ has
$$
                 Y/m^4\le T^j(x)\le Y\,3^{Q_j-\rho j}
                                   \exp(m^5/(3Y))
$$
for $j=L,m$, by the same correction estimate. Thus both tests hold for large $Y$. Every other retained visit has a date within $m$ steps at or below $Y/m^4$. Consequently
$$
           M(Y)\le m+O(Y^\zeta)+(m+1)M(Y/m^4).
$$
The factor $(m+1)m^{-4\zeta}$ tends to zero. Induction over dyadic scales from the trivial bound $M(Y)\le Y$ proves the visit estimate uniformly in the segment. Pass to increasing finite segments for an infinite one.

For the conditional deadline application replace the exceptional-state test in [Horizon][horizon] by (1) at $L=\lceil(k+1)/2\rceil$ in the octave $[2^k,2^{k+1})$. Its record input (3) holds for the present $\beta$ as in Four parity blocks. The last maximizing date there would require all prefixes through $3L$ to have odd density at least $\beta$, so (1) applies. The allowed additional time is still $O(1+\log z)$ at height $z$. The exceptional mass is $O(X\sum_{2^k\gg M}2^{k(\zeta-1)})=O(X M^{\zeta-1})$. This consequence uses the cited transfer and its external cone input. The visit and two-grade counts do not.

The bound still grows as a power of the height. It neither excludes a sparse unbounded orbit nor forces an individual cycle to have too many visits.

[ST]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
[fourth]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/bridge/FOURTH.md
[horizon]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/bridge/HORIZON.md
