# Moving a least-ancestor test past an arbitrary fixed lower word

**PROPOSED.** Use the ordinary positive shortcut $T(2a)=a,\ T(2a+1)=3a+2$. Put
$$
   p=\log_3 2,\qquad H=h_2(p)=0.9499555\ldots,\qquad \delta=1-H.
$$
Here $h_2$ is binary entropy in bits. Fix **all** the low $t$ bits, in any pattern $a$. Sample only the $n$ upper bits, with one additional leading one:
$$
                 x=2^t v+a,\qquad 2^n\le v<2^{n+1},\quad 0\le a<2^t .
$$
For $L\ge t+1$, possibly infinite, define
$$
          B_{t,L}(x)=\mathbf1\{\exists\,0<m<x,\ 0\le l\le L:
                                             T^l m=T^t x\}.
$$
This tests whether a smaller start can reach the **moving endpoint**. It includes descent below $x$ through time $t$, since we could follow the tail from that smaller state.

**Claim.** For each fixed $C\ge2$ the following regimes are allowed.

1. $0\le t\le n/20$, with **any** incoming deadline $L$, including infinity. This regime is elementary.
2. $0\le t<L\le Cn$, using only one extra input, the [p-adic Subspace Theorem][ST] in §4.

Uniformly over these choices and every $1\le J\le n/2$, truncating the incoming clock to $l<t+J$ gives a bit **depending only on $x\bmod 3^J$** for sufficiently large $n$. The probability of altering the answer is
$$
          O_C\big((1+t+J)2^{-\delta J}+2^{-c n}\big)             \tag{1}
$$
for an absolute $c>0$. If $L<t+J$ keep $L$. Thus for $t$ linear in $n$ one needs only logarithmically many trits for any fixed inverse-polynomial error. For an all-ones prefix the factor $1+t+J$ can be removed, and even the limiting trit function can be given independently of $t$ as $t\to\infty$, by [the signed formula](SIGNED.md).

The sampling is over all lifts of **one prescribed lower word**. No distributional theorem on the word itself, on the survivors in [PR 255][P], or on fresh digits of a transported point is assumed. In particular one can choose the word to make its first $t$ parities adversarial or nearly critical. No claim concerns infinitely many clocks for one prescribed positive integer.

## 1. Short comparisons

For each parity word $w$ of length $l$ and count $q_w$ write
$$
   F_w(z)=3^{q_w}2^{-l}(z+R_w),\quad
   R_w=D_w/3^{q_w}
       =\sum_{0\le i<l:\ w_i=1}2^i/3^{Q_{i+1}(w)}
$$
with $Q_i$ the count in the first $i$ letters. At fixed length the starting residues modulo $2^l$ are bijective with words. Changing the next unread bit toggles the parity since the numerator multiplier is odd. Consequently for an integer endpoint $y>0$ a word is possible if and only if $2^l y\equiv D_w\bmod3^{q_w}$. Indeed this supplies an integral start with the right binary residue. It is positive since nonpositive integers cannot reach positive endpoints (extend the same map to signed integers).

Call a word positive if every nonempty prefix has multiplier greater than one. The empty word qualifies. If the prescribed word from $x$ is not positive, its first negative prefix of length $i\le t$ has $R\le i$ by positivity of the preceding prefixes. The gap of its multiplier below one is at least $2^{-i}$, forcing strict descent since $x2^{-i}\ge2^n$. Thus both answers are identically one for large $n$. We now assume positivity and write $Y=T^t x=3^q v+c_a$, with $q$ and the integer $c_a$ fixed, and $R$ the prescribed offset, $R\le t$.

Given an arrival, cut the incoming path to start from its **last** state $m<x$ before $Y$. Then $(2x-1)/3\le m<x$ and all later states through arrival are at least $x$. This only decreases the incoming clock. For $l<t+J$ the incoming word must be positive, by the same first-negative-prefix argument using $m2^{-l}\ge 2^{n-J-1}$. Set $r=l-t$, $j=q_w-q$, and write
$$
                     m=2^r3^{-j}(x+R)-R_w .                      \tag{2}
$$
The offsets are bounded by $t+l$. If $2^r3^{-j}\ne1$ then its distance from one is at least $2^{-1-\max(t,l)}$. Indeed in the range $(1/2,2)$ its reduced fraction or its reciprocal has denominator a power of two at most $2^{|r|}$. Outside that range the claim is immediate. Thus $m<x$ for a legal positive word is equivalent to
$$
             2^r3^{-j}<1,\quad\text{or}\quad
             r=j=0\ \text{ and }\ R_w>R.                          \tag{3}
$$
The sign is uniform since $x2^{-\max(t,l)}\ge2^{n-J}$. With the last-state choice, $2^r3^{-j}\ge1/2$ for large $n$ by (2), so $j\le p(r+1)<J$ for $r<J$. Enumerate positive words with $l\le L$, $l<t+J$, $j\le J$ passing (3). Eligibility at $Y=3^qv+c_a$ uses only $v\bmod3^{\max(j,0)}$, equivalently the same precision of $x$ since $2^t$ is a unit. The last-state argument proves completeness. Conversely each eligible word in the list provides a positive smaller start. The list is finite, without an efficiency assertion.

## 2. A grid for clocks longer by at most n

For $l\le C'n$ with $C'$ fixed we still have $R_w\le l$ for the last-state path, without a separation estimate at those lengths. Indeed at any prefix $i$, $T^i m\ge m$ implies $2^i3^{-Q_i}\le1+R_i/m$. Thus $R_{i+1}-R_i\le(1+R_i/m)/3$ and induction suffices since $l<m$. Likewise the first $k\le l$ letters satisfy $3^{Q_k}\ge2^{k-1}$, so have only $O(2^{Hk})$ possibilities by the binomial bound. By (2) one has $3^j\asymp 2^r$ with absolute constants. This leaves $O(1)$ choices of $j$ per $r$.

Suppose $J\le r\le n$. Here $j\ge0$, since $2^r3^{-j}\le1+o(1)$ by (2). The first $r$ letters restrict $m\bmod2^r$ to $O(2^{Hr})$ residues. But (2) places it within $O(1+t+r)$ of
$$
                2^r(2^t v+a)/3^j \pmod {2^r}.
$$
As $v$ runs over a complete period this is an equally spaced grid of $3^j$ points, each bin of length one meeting $O(1)$ points. The sampled interval gives each residue probability at most $1/3^j+1/2^n\ll 2^{-r}$. Thus the cost is $O((1+t+r)2^{-\delta r})$ per $r$. Sum over the stated range. This argument uses the low-bit restriction of the competing start, not independence of a rare target and its history.

## 3. Unlimited incoming times in the first regime

Suppose $t\le n/20$ and the last-state arrival has $l>n+t$. Put $N=n+t$. The first $N$ parities allow only $O(2^{HN})$ choices of $m<2^{N+1}$ by §2. Also $T^n Y<x/2$ except on a set of exponentially small probability. In fact $Y=3^q v+c_a$ runs over a complete binary period modulo $2^n$. Except with exponentially small probability $Q_n(Y)\le0.55n$. We have
$$
 T^nY\le 3^{0.55n}2^{-n}Y+(3/2)^n,\qquad
 Y\le(3/2)^t(x+1),
$$
by summing the additive terms with the largest possible subsequent multipliers. These bounds give the assertion.

On the remaining inputs $m$ first drops below itself strictly after $l$ and by $l+n$. The date of this first drop is fixed by $m$. Each of the at most $n$ choices of $l$ determines $Y$, hence $v$. The total probability is $O(n2^{HN-n})$, exponentially small since $1.05H<1$. The rare short-clock estimate of §2 only required lengths through $N$ in this regime. This use of a last smaller state and a later drop follows [PR 248, Ancestors §2][I].

## 4. Every fixed linear incoming clock in the second regime

For $r>n$ with $l\le Cn$ the grid may be much finer than the available sample. Instead fix $r,j$ and a low $n$-bit residue of $m$. For any two choices of $v$ admitting this residue let $\Delta$ be the positive difference of the upper words. The corresponding difference of the competing starts is $2^n w$ for an integer $w$, using the same order. Thus (2) gives
$$
             A=2^{t+r-n}\Delta,\qquad B=3^j w,\qquad
             |A-B|\ll_C n3^j 2^{-n}.
$$
For every fixed $0<\epsilon<1$, the range
$$
                   n^2<\Delta<2^{(1-\epsilon)n}                   \tag{4}
$$
is impossible for all sufficiently large $n$. Indeed $|A-B|/A\ll_C n/(2^t\Delta)=o(1)$ and $A=B$ is impossible since then $3^j\mid\Delta$ yet $3^j\gg2^r$. Use the two forms $A,A-B$ at infinity and the coordinate forms at two and three. Their product is bounded by
$$
       |A||A-B|\,2^{-(t+r-n)}3^{-j}
                \ll_C n\Delta\,2^{-n}.
$$
The height is at most $2^{O_C(n)}$. Thus on any sequence violating (4), the [Subspace Theorem][ST] puts the vectors in finitely many rational lines. One may first divide out a common integer gcd, which cannot increase the displayed product of local norms. On a fixed line $B/A\to1$ forces equality, a contradiction.

Partition the upper octave into intervals of length $2^{(1-\epsilon)n}$. For this residue each interval admits at most $n^2+1$ lifts by (4). The $O(2^{Hn})$ possible residues from §2 and $O_C(n)$ pairs $r,j$ give probability $O_C(n^3 2^{-(\delta-\epsilon)n})$. Taking $\epsilon=\delta/2$ completes (1). The onset in this second regime is ineffective.

[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
[P]: https://github.com/GettysburgResearch/collatz/blob/a3037ee6e0c3def931750c3c48f15d6b049638d4/research/ancestor-jumps-20261222/README.md
[I]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/coupled/ANCESTORS.md
