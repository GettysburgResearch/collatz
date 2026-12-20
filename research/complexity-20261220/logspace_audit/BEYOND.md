# Growth after the binary horizon by a biased initial segment

**PROPOSED.** The [entropy upper-bound method](../growth/XOR.md) also gives a lower bound on the count of starts surviving past their own binary length. The key is to leave **two long, nearly critical blocks at the end** of the input parities and place extra odd steps earlier. This guarantees enough height to pay for a suffix of nearly fair parities. That suffix is constrained by arithmetic, so a lower bound on its odd count needs proof.

Write $T(x)=(3^e x+e)/2$, $e=x\bmod 2$, $\lambda=\log_2 3$, $p=1/\lambda$, and let $h$ denote binary entropy in bits. For fixed $0<\varepsilon<1/2$, let $G_\varepsilon(n)$ count integers $2^{n-1}\le x<2^n$ satisfying
$$
           T^i(x)>x\qquad (1\le i\le n+\lfloor\varepsilon n\rfloor).
$$
This note does not impose any merger test.

## 1. Bound

Choose slopes $1/2\le q\le p<r<1$. Define
$$
 c(q)=\tfrac12-(\ln 2)(1-h(q)),\qquad
 s_*=(1-2\varepsilon)r+2\varepsilon q .
$$
If
$$
                   s_*>p+\varepsilon(p-c(q)),                       \tag{1}
$$
then
$$
 \liminf_{n\to\infty}\frac1n\log_2 G_\varepsilon(n)
       \ \ge\ (1-2\varepsilon)h(r)+2\varepsilon h(q).                \tag{2}
$$
The asymptotic threshold is ineffective because of the $p$-adic Subspace Theorem.

Here are illustrative lower bounds rounded down. The last column is the simpler sufficient count exponent $h(p(1+\varepsilon))$ rounded to four decimal places, obtained by budgeting for all extra steps to be even.

| $\varepsilon$ | $q$ | $r$ | Bound from (2) | All-even budget |
|---|---|---|---|---|
| $1/20$ | $.611$ | $.642$ | $.9433$ | $.9224$ |
| $1/10$ | $.618$ | $.6541$ | $.9361$ | $.8885$ |
| $1/5$ | $p$ | $.687$ | $.9179$ | $.7998$ |
| $1/4$ | $p$ | $.714$ | $.9067$ | $.7440$ |
| $1/3$ | $p$ | $.797$ | $.8759$ | $.6313$ |
| $2/5$ | $p$ | $.963$ | $.8056$ | $.5198$ |

For context [PR 246, FOURTH (1)](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/bridge/FOURTH.md) gives the proposed upper exponent $.9408$ at $\varepsilon=1/3$. Indeed take $L=\lceil n/3\rceil$ in its two-grade bound. The two required odd counts through $L$ and $4L$ hold for large $n$ by growth through $n+\lfloor n/3\rfloor$, since $4L$ exceeds this deadline by at most three. The total multiplicative correction before the deadline has log bounded by $O(n2^{-n})$ since all states exceed or equal the launch.

## 2. A family of well-distributed parity words

Put $L=\lfloor\varepsilon n\rfloor$ and $N=n-1-2L$. For the first $n-1$ departures choose consecutive words of lengths $N,L,L$ and respective counts $\lceil rN\rceil,\lceil qL\rceil,\lceil qL\rceil$. Require every prefix within each word to have count within $O(n^{2/3})$ of its length times its designated slope. In the first word require also that each nonempty prefix of length $j$ have count $>pj$.

The resulting family has size
$$
             2^{Nh(r)+2Lh(q)-o(n)}.                                \tag{3}
$$
Indeed independently sampling with the designated slopes, the exact counts cost at most polynomial factors by Stirling and the deviation failures have exponentially small probability in $n^{1/3}$ by Hoeffding. Rotate each first word to start after a minimum of its partial sums centered at $p$. This makes every nonempty prefix strictly positive relative to $p$ since the total centered sum is positive and the partial sums are distinct. The rotation changes the allowed deviation by at most a constant factor and identifies at most $N$ words. All words of the specified counts have the same sampling weight.

Each such string determines the low $n-1$ input digits bijectively. Set the top digit to one and let the final parity be whatever results. Distinct words still give distinct launches. Every prefix through time $n$ has positive score $S_i=\lambda Q_i-i$, where $Q_i$ counts odd departures. Indeed the first block has this property by construction. The deterministic score profile decreases weakly over the last two blocks and finishes at $\lambda(s_*-p)n>0$, up to $O(n^{2/3})$ errors. Thus all launches in (3) grow strictly through $n$ and
$$
           Q_n=s_* n+O(1).
$$

If a launch fails growth by $n+L$, at some $1\le j\le L$ the next $j$ bits after time $n$ have odd count $W_j$ satisfying
$$
           W_j\le pj-(s_*-p)n+O(1).
$$
Indeed a multiplier greater than one would already force strict growth. By (1) such a $j$ must be $\gg n$, and for some fixed $\eta>0$ we have $W_j\le (c(q)-\eta)j$.

## 3. Fix the surroundings of two shorter blocks

Suppose the failures have the full rate in (3) along a subsequence. Retain a common $j$ as above at cost a factor at most $n$. Fix a sufficiently small constant $\delta>0$, and let $D=\lfloor(1-\delta)j\rfloor$. Take the last $D$ parities in each length-$L$ block as the free words $w,v$. Freeze all other bits, including the last parity at time $n-1$, and both free counts. This can be done so that at least
$$
                         2^{2Dh(q)-o(n)}                            \tag{4}
$$
pairs remain. In fact the other bits have at most $2^{Nh(r)+2(L-D)h(q)+o(n)}$ possibilities, since the block-prefix counts differ from slope times length by $O(n^{2/3})$. Each free count is $qD+o(n)$ and each free word alone has at most $2^{Dh(q)+o(n)}$ possibilities.

Write $s=Q_n$ and $y=T^n(x)$. For a word $u$ of length $a$ with $b$ ones in positions $i_1<\cdots<i_b$ indexed from zero write
$$
     C(u)=\sum_{\nu=1}^b 2^{i_\nu}3^{b-\nu}.
$$
Then $2^n y=3^s x+C(\text{whole word})$. In particular $0\le y<2\cdot 3^s$ for large $n$, since the additive correction is at most $(3/2)^n$ and $\lambda s>n$. For the block $w$ let $t$ be the number of parities following it and $b$ the fixed number of ones in that tail. Define
$$
       A(w)=2^{-D-t}3^b C(w)\bmod 3^s
$$
using the least nonnegative representative. Define $B(v)$ in the same way with its own tail. By the sum formula, $y\bmod 3^s$ equals $A(w)+B(v)$ plus a fixed residue. Freeze the wrap by another bounded factor to obtain the ordinary integer equality
$$
                         y=A(w)+B(v)+K                              \tag{5}
$$
with a common integer $K$. The count in (4) still holds.

## 4. Why each block remains visible modulo $2^j$

We adapt [Cut §1](../space/CUT.md) using its [stated Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2). For either free word the slope bound $q\le p$ implies
$$
                        0\le C(w)\le 2^{D+o(n)}.
$$
Indeed each suffix of length $a$ contains at most $qa+O(n^{2/3})$ ones. This bounds the log of each summand by $D+O(n^{2/3})$. Distinct words of the fixed count have distinct $C$, by the exact binary valuation at their first differing position.

A collision of $A(w)\bmod 2^j$ would give
$$
      2^{D+t+j} z=3^b\Delta C+3^s V,\qquad |V|\le 2^{D+t+1},
$$
where $z=(A(w)-A(w'))/2^j$ and $\Delta C=C(w)-C(w')\ne0$. The displayed bound on $V$ follows from the range of $A$ and $3^b|\Delta C|<3^s$ for large $n$. In detail
$$
 \lambda(s-b)-D\ \ge\ \lambda r N-(1-\lambda q)D-o(n)\gg n,
$$
since $s-b$ includes all the first block and at least the free word, and (1) gives $(1-2\varepsilon)(r-p)>2\varepsilon(p-q)$. Divide the equation by $3^b$, which divides $z$. We cannot have $V=0$ since $|\Delta C|<2^{D+t+j}$.

For $(U,W)=(3^{s-b}V,\Delta C)$ use forms $U,W$ at infinity and at three, and $U+W,W$ at two. The product of their normalized absolute values is at most
$$
             |V\Delta C|2^{-D-t-j}
                   \le 2^{D-j+o(n)}=2^{-\Omega(n)}.
$$
The norm of the integer pair is $2^{O(n)}$. Thus only finitely many fixed rational lines can contain these pairs. Both coordinates are nonzero and $|U/W|\to\infty$, which rules them out. Consequently $A(w)$ and $B(v)$ are each injective on their respective words modulo $2^j$ for large $n$.

## 5. The next parities cannot be too sparse

Sample a retained pair uniformly. Let $A_i,B_i$ denote the binary digits of the two summands of (5), from low to high, for $0\le i<j$. Write $A,B$ for the two digit vectors. By (4), the marginal count bounds and §4,
$$
 H(A),H(B)=Dh(q)+o(n),\qquad I(A;B)=o(n)
$$
in bits. With $F_i=(A_{<i},B_{<i})$, the chain rule gives
$$
 \sum_{i<j} I(A_i;B_i\mid F_i)\le I(A;B),\qquad
 \sum_{i<j} H(A_i\mid F_i)\ge H(A)-I(A;B)
$$
and the same bound for $B$. Indeed expanding $H(A)+H(B)-H(A,B)$ in digit order gives the sum of the same-date mutual informations and the nonnegative costs of conditioning each next digit on the other past.

The parity at date $i$ of $y$ in (5) equals $A_i\oplus B_i$ plus a known bit given $F_i$, modulo two. This follows from addition with carries and the odd slope of $T^i$ as a function of the unread digits. Let $a_i,b_i$ be the respective conditional means of $(-1)^{A_i},(-1)^{B_i}$ given $F_i$. Pinsker's inequality gives $\mathbb E a_i^2\le2\ln2\,(1-H(A_i\mid F_i))$, and likewise for $b_i$. The error in using $a_i b_i$ for the conditional mean of the product of signs has expected absolute value at most $\sqrt{2\ln2\,I(A_i;B_i\mid F_i)}$, by Pinsker relative to the product of conditional marginals and Jensen. Cauchy–Schwarz and the entropy bounds therefore give
$$
 \left|1-\frac2j\mathbb E W_j\right|
      \le 2\ln 2\,(1-(1-\delta)h(q))+o(1).
$$
Choosing $\delta$ small enough contradicts $W_j\le(c(q)-\eta)j$ on every retained pair. Hence failures have strictly smaller exponential rate than (3), proving (2). The construction requires no independence of an ordinary launch from its own future parity bits.
