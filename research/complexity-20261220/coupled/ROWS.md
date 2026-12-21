# Long incoming paths on a specified binary row

**PROPOSED.** This is a uniform version of the incoming-tree estimate in [ANCESTORS](ANCESTORS.md). It also gives a sharp exponential count after prescribing an arbitrary positive fraction of the endpoint bits. The finite linear deadline uses the rational Subspace Theorem as in [DECODER §3](../time/DECODER.md). The short-path estimate, lower bound and the stated smaller range for unbounded incoming deadlines are elementary.

Use $T(2v)=v,\ T(2v+1)=3v+2,\ \gamma=\log_2 3,\ \alpha=1/\gamma,\ H=h_2(\alpha)=0.9499\ldots$ with entropy in bits. Let $0\le d\le(1-\xi)n$ for fixed $\xi>0$, $k=n-d$, and choose an arbitrary residue b modulo $2^d$.

## 1. A sharp count in the number of free digits

Fix $A\ge1$. Count distinct targets y in
$$
              2^n\le y<8\cdot2^n,\qquad y\equiv b\bmod 2^d
$$
that admit a smaller x in $[2^{n-1},8\cdot 2^n)$ and a date $k\le t\le An$ with
$$
          T^t x=y,\qquad T^j x\ge x\quad(0\le j\le t).          \tag{1}
$$
Then the count is
$$
                       \boxed{2^{Hk+o(n)}}.                       \tag{2}
$$
The exponent is uniform over the low words. The upper bound even counts triples $(x,t,y)$. The lower bound uses $t=k$, $x\in[2^n,2^{n+1})$ and strict growth at every positive comparison to x. The fixed union of octaves prevents a rounding obstruction in the lower bound.

**Upper bound.** At every initial date $j\le t$ the exact logarithmic identity and (1) imply
$$
  \gamma Q_j(x)\ge j-1,\qquad
          |\gamma Q_t(x)-t|\le5,\qquad
           0\le y-3^{Q_t(x)}2^{-t}x=O_A(n).                     \tag{3}
$$
Indeed the accumulated correction $\sum_{T^i x\ {\rm odd}}\log_2(1+1/(3T^i x))$ through t is $O_A(n2^{-n})$ since all states are at least x. For fixed $\eta>0$ put $m=k+\lceil\eta n\rceil$. For $k\le t\le m$ there are $O(2^{Ht})$ possible parity words by (3) and the binary entropy bound. Each together with the low d bits of y determines $x\bmod2^{t+d}$ by the odd slope, giving at most eight x values since $t+d\ge n$.

For $m<t\le An$ record t, $q=Q_t(x)$ and the first m parities only, so the number of records is at most $O_A(n^2 2^{Hm})$. We claim each record specifies at most one x for large n. Otherwise the difference of two starts is $2^m v$, with $0<|v|\le 8\cdot2^{n-m}$. Subtract the two formulas in (3) after clearing $2^t$, and divide by $2^m$. Since the terminal difference is a multiple of $2^d$ this gives an integer C with
$$
                2^{t+d-m}\mid 3^q v+C,\qquad
                          |C|\ll_A n2^{t-m}.                       \tag{4}
$$
Here $C\ne0$ by oddness and $t+d>n+3$ for large n in the present case. For the two coordinates $(U,V)=(3^q v,C)$ use coordinate forms at infinity and three and $(U+V,V)$ at two. The product of their absolute values is
$$
          \ll_A n2^{n-m+t-m-(t+d-m)}=n2^{k-m}.
$$
At height at most $2^{O_A(n)}$ this is an exponentially saving bound. The [rational Subspace Theorem][S], exactly as in DECODER §3, confines these pairs to finitely many rational lines. This is impossible since both coordinates are nonzero and $|U/V|\gg_A 2^m/n$ by (3). This proves uniqueness. Letting $\eta\downarrow0$ gives the upper bound. In particular when $m\ge n+3$ the claim already follows from the prefix alone. The proof supplies no effective uniform threshold in n.

**Lower bound.** Take every length-k word with $\lceil \alpha k\rceil$ ones whose every positive prefix has score $\gamma Q_j-j>0$. There are $2^{Hk-O(\log k)}$ or more. Among the cyclic rotations of every word of that weight, starting after a minimum partial sum gives one such rotation. Irrationality precludes zero scores. Divide the binomial count by at most k and use Stirling. Each word and the given terminal residue has exactly one launch x in $[2^n,2^{n+1})$, since $d+k=n$. These launches are distinct. The true trajectory stays strictly above x at each positive time through k since the affine intercept is nonnegative. Its endpoint is
$$
                 y=3^{\lceil\alpha k\rceil}2^{-k}x+O(n)
$$
by the same logarithmic bound as above. The multiplier lies strictly between 1 and 3. Thus y lies in the required range and each possible endpoint accounts for $O(n)$ launches at most. This proves (2).

## 2. A tail for the first smaller ancestor

Now sample y uniformly in the single octave $[2^n,2^{n+1})$ with the given low digits. Let $I_t$ denote existence of any smaller positive ancestor by t as in ANCESTORS, and $I_\infty=I$. For $1\le J\le k$ one has
$$
 \Pr(I_{\lfloor An\rfloor}(y)\ne I_J(y))
           \ll 2^{-(1-H)J}+2^{-(1-H)k+o(n)} .                   \tag{5}
$$
Indeed the last smaller state x on a witnessing path satisfies $y/2\le x<y$, with no later drop through the remaining time t. When $t\ge k$ use (2) and divide by $2^k$. At $J<t<k$ there are $O(2^{Ht})$ possible words. Each puts y in one residue class modulo $3^q\ge 2^{t-1}$ independently of the specified low binary word, allowing at most $1+2^k/3^q$ targets. Sum over t. This is a uniform bound, even for an adversarially chosen low word. In fact the right side bounds the probability of **any** path (1) with $J<t\le An$ and $2^{n-1}\le x<y$, whether or not a shorter one exists. The count above uses only this lower bound on x, the endpoint bound and absence of a drop from x. In particular the constant on the first term can be taken absolute for bounded A, independently of the row and its length.

For the shorter prescribed length $d\le (1-H-\xi)n$ we may replace $I_{\lfloor An\rfloor}$ in (5) by $I_\infty$ at cost of changing the second term to $2^{-\Omega_\xi(n)}$. This claim needs no Subspace Theorem. Use the short-word bound up to time k. For $k\le t\le n$ count full words by $O(2^{Ht})$ and use $O(1)$ possible x values for each since $t+d\ge n$. For $t>n$ use the last-entrance argument of ANCESTORS §2. The number of possible x is $O(2^{Hn})$ and each gives at most n endpoints unless $T^n y\ge y/2$. On this row even if the first d departures of y are all odd, its remaining $n-d$ departures through n are fair independent bits. The conditional mean count is at most $(n+d)/2$, below $\alpha n$ by a fixed linear margin in the indicated range. A binomial tail and the affine bound of ANCESTORS §2 control the exception. The cost after division by $2^k$ is exponentially small.

Thus either test in its indicated range has the same limiting mean and the same two-atom Walsh law (3) of ANCESTORS **on the k unfixed bits**, uniformly in the low word. For fixed J, substitute $y=y_0+2^d v$ with v running through $2^k$ consecutive integers starting at zero. The octave offset is included in $y_0$. Translation and multiplication by a unit on the ternary group preserve both the mean and the projection energy at denominator three. The product Walsh calculation for each frequency therefore applies without change. Equation (5) permits removal of J. This also gives (1) of ANCESTORS for any one of the free bits, including the arbitrary-row conditioning stated here.

The bound does not forbid a single long incoming path, and the argument for unrestricted incoming times loses the uniformity past the smaller prescribed-bit fraction. The upper estimate in (2) uses the linear bound on t in comparing the Subspace Theorem height to n.

[S]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
