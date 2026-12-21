# An unconditional AC⁰ obstruction for bit-length parity

**PROPOSED.** This argument is independent of the switch compiler, any hardness assumption, and the pair estimates. Let $T(2x)=x,\ T(2x+1)=3x+2$. For ordinary $N$-bit positive integers (the leading bit is fixed), consider
$$
                   F_N(X)=(-1)^{T^N(X)} .
$$
On the uniform $N-1$ free bits its total influence satisfies, for all sufficiently large $N$,
$$
                    \operatorname{Inf}(F_N)
                         \ge \exp(\Omega(\sqrt{\log N})).             \tag{1}
$$
Consequently this function is **outside nonuniform AC⁰**. This is a lower bound against polynomial-size, constant-depth circuits of unbounded fan-in AND and OR gates with negations. It does not exclude threshold gates, logarithmic depth, or fast arithmetic algorithms. No claim of priority or formal verification is intended.

The main elementary observation concerns successive multiples of an odd number by three modulo a long power of two. If their binary expansions had few transitions at many prescribed dates, a sparse group of signed digits would repeatedly split into two separated groups. The number of groups would exceed the sparsity bound. The argument requires no lower bound for the number of nonzero digits of any one power of three.

## 1. A sparse digit lemma

For $z\bmod 2^d$ write $b_i$ for bit $i$, starting at zero, and $b_{-1}=0$. Let
$$
  s(z)=\#\{0\le i<d:b_{i-1}\ne b_i\},\qquad
  z\equiv\sum_{i=0}^{d-1}(b_{i-1}-b_i)2^i\pmod{2^d}.
$$
The identity follows by telescoping. All nonzero digits in this signed representation are $+1$ or $-1$.

Let $H$ tend to infinity, $d\ge H$, and $v$ be any odd residue modulo $2^d$. Then
$$
  \frac1H\sum_{q=0}^{H-1}s(3^q v)
                       \ge \exp(\Omega(\sqrt{\log H})).              \tag{2}
$$
The estimate is uniform in the starting residue.

### Prescribed dates

Use base-two logarithms in this proof. Put
$$
 S=\lfloor 2^{\sqrt{\log_2 H}/10}\rfloor,\qquad
 r=\lceil\log_2(S+1)\rceil,\qquad
 t_1=\lfloor H/(10000S)\rfloor,\qquad
 t_{j+1}=\lfloor t_j/(1000S)\rfloor\quad(1\le j\le r).
$$
For all sufficiently large $H$, $t_{r+1}\ge1$ and even $t_{r+1}\ge H^{1/2}$. Indeed the loss in logarithmic size is at most $(r+1)(\log_2 S+15)=\tfrac1{100}\log_2 H+O(\sqrt{\log H})$, allowing a factor two for floors at every stage. Also $\sum_{j=1}^r t_j<H/2$.

We show that the $r+1$ residues at dates
$$
       a,\ a+t_1,\ a+t_1+t_2,\ \ldots,\ a+\sum_{j=1}^r t_j
$$
cannot all have $s\le S$, for any $a$. Suppose otherwise. We track groups of signed digits at these dates. A group consists of consecutive members of the ordered nonzero support. Before the $j$th multiplication by $3^{t_j}$ let $t=t_j$. Each tracked group's lowest and highest indices $A,B$ satisfy

* every support point outside the group is at distance greater than $100t$ from the interval $[A,B]$,
* $B<d-100t$.

To initialize, start with bit zero, present by oddness, and include successive support points while their gaps are at most $100t_1$. With at most $S$ points the upper index is at most $100S t_1\le H/100$. This gives one such group.

### A single split

Write $t'=t_{j+1}$ and $V$ for the integer sum of the signed digits of the group with their powers of two. We will isolate a group of digits of the **new** residue whose exact integer sum is $3^t V$.

Choose an upper cut $m_+\in[B+5t,B+6t]$ at distance greater than $100t'$ from every new support point. Such a cut exists because there are at most $S$ points and $S(200t'+1)<t$. If $A\ge 6t$, choose a lower cut $m_-\in[A-6t,A-5t]$ in the same way. Otherwise put $m_-=0$. For either positive cut $m$, let $V_{<m}$ and $V'_{<m}$ be the integer sums of old and new digits strictly below the cut. We have
$$
            V'_{<m}\equiv3^t V_{<m}\pmod{2^m}.
$$
Both sides as integers have magnitude strictly below $2^{m-1}$. For the new digits this follows from the empty neighborhood of the cut. For the old digits at the upper cut the highest position below it is $B\le m-5t$ and $3^t<2^{2t}$. At the lower cut any old digits below it have index less than $A-100t\le m-94t$. Thus these congruences are equalities. At a zero lower cut both lower sums vanish. Subtracting gives the asserted integer identity on $[m_-,m_+)$.

The least new index in this interval is exactly $A$, by the valuation of $3^tV$. Its highest index is at least $A+t$ since $|3^t V|\ge3^t2^A>2^{A+t}$ and a signed sum with highest index less than $A+t$ has smaller magnitude. Among at most $S$ indices spanning at least $t$ there must be a consecutive gap greater than $100t'$, since $100St'\le t/10$. Split at such a gap. Each of the two resulting groups satisfies the required isolation at scale $t'$ by the empty neighborhoods of the cuts and the split gap. Both are below $d-100t'$ by the previous upper margin. The construction on different groups uses disjoint cut intervals because their old separation exceeded $100t$.

Consequently each multiplication doubles the number of tracked groups. At the last date there are at least $2^r>S$ nonzero digits, a contradiction.

At least one date in each displayed sequence therefore has $s>S$. Sum over $0\le a<\lfloor H/2\rfloor$. Each date in $[0,H)$ is counted at most $r+1$ times. This proves a mean of at least $S\lfloor H/2\rfloor/(H(r+1))$, giving (2).

## 2. Translation differences in a full residue system

Write $f_n(y)=(-1)^{T^n(y)}$ on residues modulo $2^{n+1}$. This is well-defined by the odd multiplier after clearing powers of two. Also $f_n(y+2^n)=-f_n(y)$. In particular the indicator of disagreement with any fixed translate is periodic modulo $2^n$.

Put $p=\lfloor n/2\rfloor$, $j=n-p$, $d=j+1$. For uniform $y$ modulo $2^{n+1}$ decompose $y=x+2^p z$. The lower $p$ bits $x$ produce an odd count $Q$ with the binomial $(p,1/2)$ law. Indeed each new input bit flips the next departure parity without affecting earlier ones. For fixed $x$,
$$
            T^p(y)=T^p(x)+3^Q z
$$
is uniform modulo $2^d$. Translating $y$ by $9\cdot 2^{p+l}$ translates this latter input by $9\cdot 3^Q2^l$.

Use normalized discrete Fourier coefficients $\widehat f_j(k)$ on $\mathbb Z/2^d$. Parseval gives total squared mass one, and the sign reversal at $2^{d-1}$ puts all mass on odd frequencies. Hence
$$
\begin{split}
 \Pr\{f_n(y+9\cdot2^{p+l})\ne f_n(y)\}
    =\frac12\sum_{k\ {\rm odd}}|\widehat f_j(k)|^2
       \mathbb E_Q\left[1-\cos\left(\frac{2\pi\,9k3^Q2^l}{2^d}\right)\right].
\end{split}                                                         \tag{3}
$$
For $0\le l\le j-5$, the bracket is at least one whenever bits $j-l$ and $j-l-1$ of $9k3^Q$ differ. Indeed the two leading fractional bits are then 01 or 10. Summing in $l$ therefore counts at least $s(9k3^Q)-5$.

The binomial law assigns mass at least $c/\sqrt p$ to every integer in an interval of $H=\lfloor\sqrt p/4\rfloor$ consecutive integers near $p/2$, with some absolute $c>0$. This follows from the central binomial estimate and the ratios of consecutive coefficients. For every odd $k$, absorb the interval's starting power of three into the initial odd residue and apply (2). Since $d\ge H$, it follows that
$$
   \sum_{i=p}^{n-5}\Pr\{f_n(y+9\cdot2^i)\ne f_n(y)\}
             \ge \exp(\Omega(\sqrt{\log n})).                       \tag{4}
$$

## 3. Fixed leading bit via six restrictions

Take $N=n+6$. The six rows of [Stérin's padding](../sources/computation.md) obey
$$
   T^6(64z+r_c)=9z+c,\qquad
   (r_c,c)\in\{(4,1),(8,2),(24,4),(34,5),(49,7),(48,8)\}.
$$
These identities follow by direct substitution. Thus for $2^{n-1}\le z<2^n$, the restrictions
$$
                  G_c(z)=F_N(64z+r_c)=f_n(9z+c)
$$
are Boolean functions on $n-1$ free bits.

For every $y$ modulo $2^n$ at least one
$$
            z_c=9^{-1}(y-c)\pmod{2^n}
$$
lies in $[2^{n-1},2^n-2^{n-5})$, for large $n$. In fact the six points $9^{-1}c\bmod 2^n$ divided by $2^n$ are within $2^{-n}$ of a permutation of the six unit ninths $1/9,2/9,4/9,5/9,7/9,8/9$. To see this, write the representative as $(c+a_c2^n)/9$ with $a_c\equiv-c\,2^{-n}\pmod9$ chosen in $[0,9)$. The $a_c$ run through the units. Reflection and a common rotation preserve the largest circular gap, at most $2/9+2^{1-n}$, smaller than the interval length after scaling.

For $i\le n-5$ the selected $z_c$ and $z_c+2^i$ are thus both $n$-bit integers. Disagreement indicators are periodic modulo $2^n$, so any disagreement in (4) forces a disagreement between $G_c(z_c)$ and $G_c(z_c+2^i)$. For each fixed $c$ the correspondence from $y$ to $z_c$ is bijective modulo $2^n$. Summing over possible $c$, the left side of (4) is at most
$$
 \frac12\sum_c\sum_{i=0}^{n-2}
       \Pr_z\{G_c(z)\ne G_c(z\boxplus2^i)\},                       \tag{5}
$$
where $z$ is uniform on the upper half and $\boxplus$ adds cyclically on its free $n-1$ bits, keeping the leading bit fixed. Enlarging to all such additions is only an upper bound. The factor nine in (3) makes the transfer use powers of two exactly.

## 4. From translations to bit flips

For a Boolean function $G$ on $m$ free bits, let $I_j$ be the probability of a change on toggling bit $j$ from a uniform input, and $\operatorname{Inf}(G)=\sum_j I_j$. Adding $2^i$ cyclically toggles bit $i$ and continues up the carry chain. The probability that bit $j\ge i$ is reached is $2^{-(j-i)}$. On that event the intermediate input before toggling $j$ is the initial input with bits $i,\ldots,j-1$ toggled, a fixed bijection of the whole cube. Thus the unconditional probability of a change at that stage is at most $\min(I_j,2^{-(j-i)})$. A union bound gives, for $b=\lceil 3\log_2(m+1)\rceil$,
$$
 \sum_{i=0}^{m-1}\Pr(G(z)\ne G(z\boxplus2^i))
       \le \sum_j\sum_{i\le j}\min(I_j,2^{-(j-i)})
       \le b\operatorname{Inf}(G)+2m\,2^{-b}.
$$
By (4)–(5) at least one $G_c$ has influence $\exp(\Omega(\sqrt{\log n}))$. The influence of $F_N$ is at least $1/64$ times that of this restriction, by conditioning the six low bits. This proves (1).

Finally [Boppana, *The average sensitivity of bounded-depth circuits* (1997)](https://www.sciencedirect.com/science/article/pii/S0020019097001312) bounds average sensitivity at fixed depth $d\ge2$ and size $s$ by $O_d((1+\log s)^{d-1})$. Since (1) dominates every fixed polylogarithm, polynomial-size circuits at any fixed depth are excluded. More explicitly $s\ge\exp(\exp(\Omega_d(\sqrt{\log N})))$ for any fixed depth $d\ge2$. See [CORRELATION](CORRELATION.md) for a stronger average-case bound.
