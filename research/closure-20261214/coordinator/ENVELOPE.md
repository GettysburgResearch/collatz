# An affine envelope detecting both kinds of Collatz exception

**Proposed written theorem.** A single zero-flux test on positive trits detects both unbounded orbits and all extra cycles. In particular its cycle term does not require a spread or near-resonance assumption. No convergence theorem about distribution of preimages is used. The test has an open direction, an inequality between two finite positive series. All logarithms here are natural.

This is inspired by the nonlinear [flux identities of PR 231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/FLUX.md) and the simple-path estimates of [PR 240](https://github.com/GettysburgResearch/collatz/blob/9bceead4b1ef147b1fcccdf761a2df8bf38d20fe/research/lichtman-sieve/SHORT_WORDS.md). The first uses a sum over inverse branches with a multiplicative discount that erases cycles. Here a **maximum** of real intercepts on the trit grid, followed by a specific logarithmic singularity at the integer diagonal, retains the cycle defect.

A related integer-code separation result appears in [Joint Collatz affine law, §9](https://rstation.ai/r/collatz/posts/33) for accelerated gap codes. The argument here rederives the separation we need, and uses its summable tails to take first differences on the integer diagonal.

## Construction

Use the shortcut map $T$. For a bit $e$ write $F_e(x)=(3^e x+e)/2$. For a word $w$ of $n$ steps in chronological order let $F_w$ be its composition, $\beta_w=F_w(0)$ and $A_w=3^{\#1(w)}2^{-n}$. Call $w$ legal at $z\in\mathbf Z_3$ if
$$
                    z\equiv\beta_w\pmod {3^{\#1(w)}}.
$$
This is exactly the condition that all successive inversions land in $\mathbf Z_3$. With $B_0=0$ define
$$
 \begin{split}
 B_n(z)&=\max_{|w|=n,\ w\ {\rm legal\ at}\ z}\beta_w,\\
 B_{n+1}(z)&=\max\left\{\frac{B_n(2z)}2,
            \frac{3B_n((2z-1)/3)+1}2\right\}.                      \tag{1}
 \end{split}
$$
Omit the second entry unless $z\equiv2\bmod3$. Each $B_n$ is periodic modulo $3^n$ and $B_n$ increases weakly with $n$ by prepending a zero. At a positive integer $y$, the inversions $y\mapsto2y$ and $y\mapsto(2y-1)/3$ when legal are exactly the positive predecessors, and $B_n(y)< y$. Indeed $y=A_w x+\beta_w$ with $x\ge1$.

Write
$$
  r_n(y)=B_n(y)/y,\quad L_n(y)=-\log(1-r_n(y)),\quad
  \phi(x)=\begin{cases}\log(1+1/(3x))&x\text{ odd},\\0&x\text{ even}.\end{cases}
$$
Then $L_n(y)$ is the maximum of the sum of $\phi$ over the **departures** of any path of length $n$ ending at $y$, since $A_w x/y$ is the product of the factors $\exp(-\phi)$. All paths ending at $y\ge3$ stay above 2. Let
$$
       f(t)=t-1+e^{-t},\qquad E_n=\sum_{y\ge3} f(L_n(y)).
$$
Here $0\le f'\le\min(1,t)$ on $t\ge0$, so $f(t)\le\min(t,t^2/2)$.

## Result

Let $\mathcal P$ denote the set of cycles other than $\{1,2\}$. Let $\mathcal I$ be the components of escaping orbits, with two orbits in the same component exactly when they meet, possibly at different times. For these two classes respectively put
$$
 \Delta_C=\sum_{x\in C}\phi(x)=|C|\log 2-\#\{x\in C:x\text{ odd}\}\log3,\qquad
 W_C=\sup_{x\in C}\sum_{i\ge0}\phi(T^i x).
$$
The first sum uses exactly the periodic points of the cycle. Every $\Delta_C$ and $W_C$ is finite and strictly positive. Put $r=\lim r_n$ and $L=\lim L_n$ pointwise, allowing $+\infty$ for $L$. Then
$$
\begin{aligned}
 \lim_{n\to\infty}(E_{n+1}-E_n)
 &=\lim_{n\to\infty} E_n/n
 =\sum_{C\in\mathcal P}\Delta_C +\sum_{C\in\mathcal I} f(W_C)\\
 &=\sum_{\substack{x\ge3\\x\ {\rm odd}}}
       \left(\phi(x)-\frac{1-r(x)}{3x+1}\right) - f(L(4))\\
 &\quad -\sum_{\substack{x\ge3\\x\ {\rm odd}}}
         f\left(\min\{L(3x+1),L(x)+\phi(x)\}\right).              \tag{2}
\end{aligned}
$$
The three expressions on the final two lines are separately finite and nonnegative before subtraction. In particular $L(4)$ is finite. A minimum at a pair of merging branches uses at most one infinite entry. The ordinary conjecture holds exactly when the sum of the two subtracted quantities is at least the first series.

### The trit law and the positive diagonal

With Haar probability on $\mathbf Z_3$,
$$
 \int |B_{n+1}-B_n|^p\le2^{-p}
       \left(\frac{1+3^{p-1}}{2^p}\right)^n \quad(p\ge1).          \tag{3}
$$
Indeed deleting the first step of a winning word leaves a legal suffix $w$ and decreases the intercept by at most $A_w/2$. Sum the $p$-th powers over suffixes, each legal on a set of measure $3^{-\#1(w)}$. Strict convexity of $\log(1+3^{p-1})-p\log2$, which vanishes at 1 and 2, gives geometric convergence in $L^p$ for $1<p<2$. At 2, $\|B_n\|_2\le n/2$. Thus for $n\ge1$,
$$
             \sum_{y>3^n} f(L_n(y))\ll n^2 3^{-n}.                \tag{4}
$$
In fact $B_n\le(3/2)^n-1$, hence $r_n\le2^{-n}$ in this tail. Bound $f(L_n)\le 2r_n^2$ and use periodicity on each block of length $3^n$. This proves that $E_n$ is finite and can be replaced by a single trit period with exponentially small error. The factor $1/y$ and the selection of representatives are important, as Haar convergence alone gives no estimate at the diagonal.

## Elementary packing

Some absolute $\delta>0$ has the following property. A simple finite path contains $O(Y^{1-\delta})$ points in any octave $[Y,2Y)$ for $Y\ge2$. The same holds for the entire set of periodic points, with an absolute constant. It suffices to take $Y=2^k$. Discard the last $k$ sites of the path so that $T^k$ on the remainder is injective. On the periodic points it is already injective. The $k$-step parity words on the octave run through all bit strings exactly once. Indeed the two lifts differing by $2^j$ of a given $j$-step class have images after $j$ steps differing by a power of three, which is odd, hence opposite next bits. Among the words with more than $3k/5$ odd bits there are at most $3^k2^{-3k/5}$, by summing $2^{\#1}$. All other images are at most $2\cdot3^{3k/5}+(3/2)^k$. Each exponential base is strictly below 2. This proves the claim, including the discarded sites.

In particular $\sum x^{-\alpha}\ll_\alpha1$ on any such set for fixed $1-\delta<\alpha<1$. On sites above $M$, $\sum \phi(x)\ll M^{-\delta}$. Therefore $W_C$ is uniformly bounded, $\sum_{C\in\mathcal P}\Delta_C<\infty$, and $L(y)$ is finite precisely at nonperiodic $y$ on $y\ge3$. A periodic endpoint admits arbitrarily many laps. All other inverse paths are simple. Positivity follows because an all-even infinite forward path from a positive integer is impossible.
## Proof of the energy limit

For each endpoint $y\ge3$ take the largest contribution $H_{n,M}(y)$ of the **nonperiodic** departures $x>M$ in any path of length $n$ to $y$. These departures are distinct and form a subset of the initial simple segment. By Cauchy–Schwarz and packing, on each such path
$$
 \left(\sum_{\substack{x>M\\\text{nonperiodic}}}\phi(x)\right)^2
 \ \ll \left(\sum x^{-\alpha}\right)
    \left(\sum_{\substack{x>M\\\text{nonperiodic}}} x^{-2+\alpha}\right)
 \ \ll_\alpha \sum_{\substack{x>M\\\text{nonperiodic}}} x^{-2+\alpha},
$$
where the first sum in the product also ranges only over the indicated nonperiodic sites. Sum over maximizing paths. A departure $x$ can contribute to at most $n$ distinct endpoints, since they are among its next $n$ images. Hence
$$
                 \sum_{y\ge3}H_{n,M}(y)^2\ll n M^{\alpha-1}
                    \qquad(M\ge1).                              \tag{5}
$$

**Periodic endpoints.** Let $P_n(y)$ be the cost of the pure periodic path of length $n$ to such a $y$. Its cost dominates the periodic part of any competitor. Thus
$$
 f(P_n(y))\le f(L_n(y))\le P_n(y)+ f(H_{n,1}(y)).
$$
The sum of $P_n(y)$ over these endpoints is $n\sum_{C\in\mathcal P}\Delta_C$, by permutation. The lower bound after division by $n$ recovers this coefficient on every finite collection of cycles by $0\le t-f(t)\le1$. For the upper bound, the orbits of nonperiodic $x\le M$ meet only finitely many periodic points. Their contribution to $\sum f(H_{n,1})$ on those endpoints is $O_M(1)$ by packing. Elsewhere use (5) to obtain $O(n M^{\alpha-1})$. First let $n$ and then $M$ go to infinity.

**Nonperiodic endpoints.** Restrict the toll to departures $x\le M$, calling the resulting maximum $L_n^{(M)}$. On the present endpoints $L_n=H_{n,1}$ and $0\le L_n-L_n^{(M)}\le H_{n,M}$. Therefore the aggregate error on replacing $f(L_n)$ by $f(L_n^{(M)})$, divided by $n$, is $O(M^{(\alpha-1)/2})$ by $f'(t)\le t$, (5) and Cauchy–Schwarz.

For fixed $M$ only the forward images of the finitely many charged sites can contribute. Eventually periodic orbits give just finitely many nonperiodic endpoints. In each remaining component let $W_C^{(M)}$ be the supremum defining $W_C$ with this restricted toll. A positive supremum is realized by starting at one of its finitely many charged sites, by dropping the prefix up to the first charge. The rays of all charged sites in that component coalesce and their tails have no more charges. The union of their first $n$ images has $n+O_M(1)$ vertices. Except for $O_M(1)$ of these, the maximizing start reaches the vertex within $n$ steps and has spent the whole restricted toll. Prepend enough even steps to obtain length exactly $n$. Thus the limit per unit time is $\sum_{C\in\mathcal I} f(W_C^{(M)})$. Monotone convergence as $M\to\infty$ and the aggregate error prove the first-order formula for $E_n$. Its coefficient is finite by (5) and the periodic bound.

## Proof of the one-step identity

First,
$$
                       \sum_{y\ge3} r(y)/y<\infty.               \tag{6}
$$
The periodic endpoints satisfy this by packing. For nonperiodic $y\in[Y,2Y)$ the total cost along any incoming path from departures $x>Y$ is $O(Y^{-\delta})$. Bound the rest by the sum of $\phi(x)$ over all $3\le x\le Y$ that reach $y$ at some positive time. For fixed $x$, the distinct nonperiodic endpoints of its orbit in this octave number $O(Y^{1-\delta})$ by packing its simple part. Sum over $y$ using $r(y)\le L(y)$ to obtain $O(Y^{-\delta}\log(2Y))$ for the octave in (6).

Every state above 2 goes to an endpoint above 2 except $4\to2$. The only double arrivals pair an odd $x\ge3$ with $3x+1$. By the maximum recursion, when replacing the sum over all departures by the sum over arrivals, one discards $f(L_n(4))$ and the smaller of each pair's two updated contributions. The total increase before these discards is
$$
 \sum_{x\ge3,\ x\ {\rm odd}} [f(L_n(x)+\phi(x))-f(L_n(x))]
  =\sum_{x\ge3,\ x\ {\rm odd}} \left(\phi(x)-\frac{1-r_n(x)}{3x+1}\right).
$$
The right side increases to a finite value by (6) and $\phi(x)-1/(3x+1)=O(x^{-2})$. The aggregated discards also increase, bounded by this value because $E_{n+1}\ge E_n$. This proves the limit of the first differences and the final two lines of (2). Cesàro averaging identifies it with the energy limit. No indefinite difference of infinite series is used.
