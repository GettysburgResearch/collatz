# A sharp linear threshold for forgetting prescribed input trits

**Proposed proof.** Use the shortcut $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$, and let $Q_n$ count odd departures through the first $n$ steps. Put
$$
 \gamma=\log_2 3,\qquad \theta=1/\gamma-1/2=0.13092975\ldots.
$$

**Theorem.** Fix $0<\epsilon<\theta$. For $X$ uniform in any interval of $H$ consecutive positive integers and any single represented class $b\bmod 3^a$, $0\le a\le(\theta-\epsilon)n$,
$$
 d_{\rm TV}\big(\mathcal L(Q_n(X),T^n X\mid X\equiv b\bmod3^a),
                 \mathcal L(Q_n(X),T^n X)\big)
 \le o_\epsilon(1)+O(3^a2^n/H).                                      \tag{1}
$$
The little-oh is uniform as $n\to\infty$. This gives the same bound for any nonempty mixture of those conditional laws. On a single full block $H=3^a2^n$ the error is just $o_\epsilon(1)$. On the full block starting at one, above $(\theta+\epsilon)n$ the distance tends to one and at $a=\lfloor\theta n\rfloor$ the lower limit is at least $1/2$, by [the support count](../strike/ERASE.md#3-a-limitation-from-counting). We make no claim about the critical window from below.

The argument uses the written [pair bound (P)](../logspace_audit/PAIR.md) and the [p-adic Subspace Theorem][st]. Damping follows the operator perspective of [Paths](../prediction/PATHS.md). The comparison of nearby counts is related to [Horizon §2](../prediction/HORIZON.md). The proof gives no effective error rate. [Erase](../strike/ERASE.md) still gives a stronger error in its smaller range.

The issue is a **sum** of Fourier energies. A small bound for each coefficient, even an arbitrary power saving in $n$, does not suffice. We first exclude a whole union of frequencies for a bounded count test. We use an extra short interval of steps to recover the exact joint output after using only finitely many such tests.

## 1. A Fourier projection for the count

Use normalized Fourier coefficients with kernel $e(-kx/2^s)$, where $e(u)=\exp(2\pi i u)$, and centered representatives $-2^{s-1}<k\le2^{s-1}$. For $0<\delta<1$ set
$$
 \mathcal E_t=\{k\bmod 2^t:\ 3^j k\equiv r\bmod 2^t,\quad
   1\le j\le t,\quad |r|\le 2^{(1-\delta)t},\quad 3\nmid r\}.
$$
We claim that for any interval $I$ of integers, with $f(x)=\mathbf1_{\{Q_t(x)\in I\}}$,
$$
                    \sum_{k\in\mathcal E_t}|\widehat f(k)|^2=o_\delta(1)
                                                                      \tag{2}
$$
uniformly in $I$. Endpoints of $I$ may vary with $t$. This lemma concerns the actual integer $k$ only through its residue class.

First use $f_s(x)=z^{Q_s(x)}$ for any $|z|=1$, with $F_s=\widehat f_s$. We prove the bound uniformly in $z$ at $s=t$. Prepending a step gives the isometry $F_s=U_s F_{s-1}$, induced in physical coordinates by $h(x)\mapsto z^{x\bmod 2}h(Tx)$. Indeed $Tx$ is uniform modulo $2^{s-1}$ on either parity. A nonzero entry between $k_{s-1}$ and $k_s$ requires
$$
                   k_s\equiv 3^b k_{s-1}\pmod{2^{s-1}},
                         \qquad b=0\text{ or }1 .                 \tag{3}
$$
This follows by taking a single previous character on each parity. Call the step exact for that choice of $b$ if the integer equality holds with centered representatives.

We need two estimates on the undisturbed $F_s$. For integers $l\ge1$,
$$
 \sum_{|k|/2^s>2^{-10l}} |F_s(k)|^2\ll \sqrt{l/s}.                 \tag{4}
$$
In fact for every $1\le d\le 2^{10l+2}$, [Pair (P)](../logspace_audit/PAIR.md) at initial gap zero gives probability $O(\sqrt{l/s})$ that $Q_s(x+d)\ne Q_s(x)$ on a uniform period. Average the Parseval identity for $f_s(x+d)-f_s(x)$ over these displacements. The multiplier is bounded below by an absolute positive constant on the indicated frequencies by the geometric sum bound.

The second estimate, for $s\ge 8l$, is
$$
 \sum_{\substack{|k|/2^s\le 2^{-10l}\\v_3(k)<l}}|F_s(k)|^2
                              \ll \sqrt{l/s}                       \tag{5}
$$
with $v_3(0)=\infty$. Write $x=2^{2l}y+b$, $0\le b<2^{2l}$, $q=Q_{2l}(b)$. At that time compare
$$
              (q,3^q y+T^{2l}b)\quad\text{and}\quad(l,3^l y).
$$
Conditional on $b$ use Pair (P) on the unread $y$, taking the lower grade first. The displacement is $T^{2l}b$ or $-3^{l-q}T^{2l}b$ according to orientation, with logarithmic cost $O(l)$ before taking its square root. Since $\mathbb E|q-l|\le\sqrt l$, we have squared $L^2$ error $O(\sqrt{l/s})$ on replacing $f_s(x)$ by $z^l f_{s-2l}(3^l y)$. The latter transform at $k$ has modulus at most $|F_{s-2l}(r)|$, $r=3^{-l} k\bmod 2^{s-2l}$, by averaging over $b$. The map to $r$ is injective on the small interval in (5). In this set $3^l r-k$ is a nonzero multiple of $2^{s-2l}$, so $|r|/2^{s-2l}\ge 1/(2\cdot3^l)$. Apply (4) at $s-2l$ and Parseval for the replacement error. This proves (5).

The portion of $\mathcal E_t$ with $j\le\sqrt t$ has negligible norm by (4) with $l=\lceil\sqrt t\rceil$. Otherwise a small $k$ would have $3^j k=r$ as integers, impossible since $3\nmid r$. Write $\mathcal E'_t$ for the union using $j>\sqrt t$.

## 2. A constraint on every path into the union

Fix a large integer $K$ independently of $t$, split the $t$ steps into $K$ consecutive blocks of lengths $\lfloor t/K\rfloor$ or $l=\lceil t/K\rceil$, and write $s_i$ for their ends. A block is bad if at its end $s=s_i$
$$
                 |k_s|/2^s>2^{-10l}\quad\text{or}\quad v_3(k_s)<l .
$$
Every step in a good block is exact. Go backwards using (3). Dividing the current representative by $3^b$ is integral and gives the unique centered predecessor, since the size bound leaves more than $l$ bits of room and at most $l$ factors of three are spent.

**Claim.** For all sufficiently large $t$ depending on $K,\delta$, every path from $k_0=0$ to $\mathcal E'_t$ has at least $\delta K/4$ bad blocks.

Indeed for a block $(u,v]$ put $d=\sum_{h=u+1}^v b_h$. We have
$$
                  k_v=3^d k_u+2^u V,\qquad
            V\in\mathbb Z,\quad |V|\le 3^l .
$$
The bound follows from $|k_v|\le2^{v-1}$ and $|k_u|\le 2^{u-1}$. A good block has $V=0$. Unrolling, a terminal witness gives
$$
     r-\sum_i Z_i\in2^t\mathbb Z,\qquad
     Z_i=2^{u_i}3^{j+d'_i}V_i,                                    \tag{6}
$$
where the sum uses only nonzero jumps and $d'_i$ counts the chosen ones after that block. In particular $3^j$ divides every $Z_i$.

Suppose there are exceptions for unbounded $t$. Pass to a sequence with the number $h<\delta K/4$ of nonzero terms fixed. The case $h=0$ is impossible since $0<|r|<2^t$. In the vector $(r,Z_1,\ldots,Z_h)$ take coordinate forms at infinity and three. At two replace the first coordinate by the left side of (6). The product over the three places and all forms is at most
$$
              |r|2^{-t}\prod_i |V_i|
                 \le 2^{-\delta t+\gamma l h}\le 2^{-\delta t/2}       \tag{7}
$$
for large $t$. The powers of two and three in each $Z_i$ cancel in this bound. All coordinates are at most $2^{O(t)}$ in magnitude, so [the p-adic Subspace Theorem, Theorem 9.2][st] yields a fixed nonzero rational linear relation on an infinite subsequence.

Here one need not assume separation of the real sizes of the jumps. Clear the denominators of that relation. Its coefficient on $r$ must vanish because $3\nmid r$ and $j\to\infty$. Eliminate one $Z_i$ using the relation, retaining the remaining coordinates unchanged. At two the replacement form now has fixed rational coefficients with coefficient one on $r$ and the **same value** as in (6). Thus (7) still holds, using just the remaining factors $|V_i|$. The forms are independent at each place. Repeat until only $r$ remains, when $2^t\mid r$ is impossible. This proves the claim.

## 3. Passing from possible paths to the true Fourier norm

The path entries can interfere. We cannot treat them as probabilities. At the end of block $i$ let $B_i$ be the orthogonal projection on its bad frequencies. Insert $I-B_i+w B_i$ at each such end, with the **same** complex parameter $w$ at all ends. Start at $F_0=1$ and project the resulting vector at time $t$ onto $\mathcal E'_t$. Call the vector polynomial $P(w)$.

For $|w|\le1$, $\|P(w)\|_2\le1$ by contraction. By the claim each term in its path expansion is divisible by $w^{\lceil\delta K/4\rceil}$. The maximum principle after division, tested against any unit vector, gives
$$
                  \|P(w)\|_2\le |w|^{\lceil\delta K/4\rceil}.
$$
On the other hand, telescoping with the **true** vector before each insertion and contractions afterwards gives, for $K>M>0$,
$$
 \|P(1)-P(1-M/K)\|_2
         \le (M/K)\sum_{i=1}^K\|B_i F_{s_i}\|_2 .
$$
By (4)–(5) the sum is $O(K^{3/4})+o_K(1)$ as $t\to\infty$. Use the bound one for the first bounded number of blocks and $O(i^{-1/4})$ thereafter. Thus the limiting upper norm is at most $e^{-M\delta/4}+O(MK^{-1/4})$. First take $K\to\infty$, then $M\to\infty$. This proves the projection estimate for $z^{Q_t}$ uniformly on the unit circle.

To obtain (2), along any sequence take a subsequence on which the endpoints of $I$ in the variable $(Q_t-t/2)/\sqrt t$ converge in the extended real line. The limiting centered normal of variance $1/4$ has no atoms. Therefore one can approximate the bin indicator to arbitrarily small limiting $L^2$ error by a fixed trigonometric polynomial in this variable. For example truncate to a large compact interval, smooth the limiting indicator near the endpoints, extend continuously and periodically with absolute value at most one, and approximate uniformly on that period. The central limit theorem controls the error, including the moving endpoints and the tails. Apply the uniform result for each of the finitely many exponential terms, then Parseval to the error. This proves (2) by subsequences.

## 4. A smoothed comparison before the last steps

Take one block $[V,V+3^a2^n)$, $V$ a positive integer. Under a prescribed class the input is
$$
            v=b+3^a z,\quad V\le b<V+3^a,\quad
                  z\text{ uniform on }0,\ldots,2^n-1 .
$$
Take $L=\lfloor c n\rfloor$ for sufficiently small fixed $c=c(\epsilon)>0$ and $t=n-L$. Fix $R>1$ and $0<\xi<1$. Partition the integers in $[t/2-R\sqrt t,t/2+R\sqrt t]$ into $O(1+R/\xi)$ consecutive bins of width at most $\xi\sqrt t+1$. For one such bin $I$ let $q$ be its **lowest** count. Write
$$
                    N=3^{q+a},\qquad W=2^L N .
$$
For some fixed $\delta>0$ depending only on $\epsilon$ we have $N\le 2^{(1-2\delta)t}$ for large $n$. Indeed $\gamma(t/2+a)\le t-\gamma(\epsilon n-\theta L)$.

For an independent real variable $U$ with smooth density supported in $(0,1)$, compare across all $b$ the sublaws
$$
           Q_t(v)\in I,\qquad S=3^q v/2^t+U .                     \tag{8}
$$
Their total masses agree by the complete low period. First work modulo $W$ with normalized Haar measure. Write $\psi(u)=\mathbb E e(-uU)$ and $f=\mathbf1_{\{Q_t\in I\}}$ on $\mathbb Z/2^t$. Averaging the high bits of $z$ leaves only characters of index $2^L m$. Their coefficients are
$$
    \psi(m/N)\,
    \mathbb E_{z\bmod2^t} f(b+3^a z)\,
                  e\left(-\frac{m(b+3^a z)}{3^a2^t}\right).       \tag{9}
$$
When $3^a\mid m$ this is independent of $b$ by change of variables. Otherwise its magnitude is $|\psi(m/N)|\,|\widehat f(k)|$ with $3^a k\equiv m\bmod 2^t$. For $|m|\le 2^{(1-\delta)t}$ these $k$ are distinct for large $t$ and belong to $\mathcal E_t$ by dividing out $3^{v_3(m)}$. Here $a\le t$. Their summed squared moduli are $o(1)$ by (2). For the tail use $|\psi(u)|\ll_B (1+|u|)^{-B}$ with fixed $B$ sufficiently large compared to $1/\delta$, giving a summed square $o(1)$ even using $|\widehat f(k)|\le1$.

Parseval and Cauchy–Schwarz with normalized Haar measure give $o(1)$ TV between the sublaws for any two $b$ on the circle. Cut it at $3^q V/2^t$. The unsmoothed points are all in the corresponding real interval of length $W$, with spacing $N/2^t$. The probability of crossing the upper endpoint is at most $2^{-n}+1/W$. Thus the **real** sublaws (8) have pairwise distance $o(1)$, as do their integer floors. The estimate is uniform in block translation.

## 5. Recovering the exact state and count

In the bin put $g=Q_t(v)-q$, $Y=T^t v$, and $X'=\lfloor S\rfloor$. We will output
$$
                    (q+Q_L(X'),T^L X').                           \tag{10}
$$
Condition on $z\bmod 2^t$ and on $U$. The unrevealed $L$ bits are uniform, and $X'$ is an affine function of them with odd slope $N$. Furthermore
$$
       Y=3^g X'+d,\qquad
          |d|\le 3^g+D_t/2^t,\qquad
       D_t=2^t T^t v-3^{Q_t(v)}v .
$$
The integer $d$ is already fixed under this conditioning because the slopes on the two sides agree. So is $D_t$. The offset $D_t/2^t$ exceeds $n^4$ with probability $O(n^{-2})$ uniformly in $b$. On fair departure bits its recursion is $B\mapsto(3^e B+e)/2$ starting at zero, with square-root contraction factor $(1+\sqrt3)/(2\sqrt2)<1$ and bounded additive term.

For every retained low word the [pair estimate (P)](../logspace_audit/PAIR.md) applies to $X',Y$ with initial counts $0,g$. Equality of the counts and states at time $L$ is determined by the first $L$ bits of $X'$ because the common high variable cancels when counts agree. Thus (10) agrees with $(Q_n(v),T^n v)$ except with conditional probability
$$
       O\left(\frac{1+g+\sqrt{\log(1+|d|)}}{\sqrt L}\right)
                          \le O_c(\xi)+o_c(1).
$$
This is a pointwise coupling bound on the retained low words. It costs no factor for the number of bins. We use $T(0)=0$ if an auxiliary floor vanishes.

Compare (10) for two input classes using §4 on the finitely many bins. Taking $n\to\infty$ at fixed $R,\xi$, the limiting upper TV for the exact pairs is $O_c(\xi)+O(R^{-2})$ by the binomial tail bound. Let $\xi\downarrow0$ and $R\to\infty$. Mixing over the second class gives (1) on one block. For general $H$ concatenate full blocks, whose weights relative to each other are unchanged by conditioning, and discard the remaining partial block at cost $O(3^a2^n/H)$, using the trivial bound if there is no full block.

The reserve of $L$ steps is essential to this proof. Directly summing (2) over all exact counts would require a rate the Subspace Theorem argument does not provide.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf

## 6. Extension to a fixed finite set of odd primes

Let $\mathcal P$ be a fixed finite set of odd primes and $\mu=1-\gamma/2$. Replace $3^a$ everywhere in (1) by any integer $M$ supported on $\mathcal P$ with $\log_2 M\le(\mu-\epsilon)n$. The same conclusion holds, with the little-oh also depending on $\mathcal P$.

In §1 use the union $Jk\equiv r\bmod 2^t$, $1<J\le 2^t$ supported on $\mathcal P$, $\gcd(J,r)=1$, $|r|\le 2^{(1-\delta)t}$. For $J\le2^{\sqrt t}$ use (4) as before. Otherwise use $J$ instead of $3^j$ in (6), and include coordinate forms at all additional primes of $\mathcal P$ outside $\{3\}$. This leaves (7) unchanged as an upper bound. The first coefficient of any fixed integral relation is divisible by $J$, so vanishes. In §4 put $N=3^q M$ and take $c$ small depending on the new margin. In (9) replace $3^a$ by $M$. For $M\nmid m$ use $J=M/\gcd(m,M)$, $r=m/\gcd(m,M)$. The slope $N$ in §5 remains odd.

The opposite bound also extends. On $1\le X\le M2^n$ a single class has at most $2^n$ output atoms. In the unconditioned law discard $D_n>2^n n^4$. At any fixed atom $(q,y)$ the remaining distinct $D_n$ lie in one class modulo $3^q$ and each fixes $X$. Thus the remaining mass at this atom is at most $(1+2^n n^4/3^q)/(M2^n)$. For $\log_2 M+\gamma q\ge n+n^{1/4}$ the whole class support in these counts has unconditional probability $o(1)$ if $M$ is exponentially large. Binomial concentration gives distance tending to one for $\log_2 M\ge(\mu+\epsilon)n$, and lower limit at least $1/2$ if $\log_2 M=\mu n+o(\sqrt n)$.

The fixed set of primes matters to the proof. Nothing here gives a uniform assertion for a new large prime at each $n$.

