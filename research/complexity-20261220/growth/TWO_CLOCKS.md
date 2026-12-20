# All smaller partners and independent arrival times

**Proposed written theorem.** An ordinary integer can survive the entire two-clock merger test out to almost its binary length with the same exponential abundance as for growth alone. The clocks are shortcut-map clocks, and the growth comparison is with the **original** start.

## 1. Result

Let $\lambda=\log_2 3$, $\alpha=1/\lambda$ and $h=h_2(\alpha)<1$. For integers $1\le t\le n$ let $N(n,t)$ count $2^{n-1}\le x<2^n$ satisfying both

$$
 \begin{array}{ll}
 T^i(x)>x & (1\le i\le t),\\
 T^i(x)\ne T^j(m) & (0<m<x,\quad 0\le i,j\le t).
 \end{array}
$$

For every fixed $0<\theta<1$, with $t=\lfloor\theta n\rfloor$,

$$
                      \log_2 N(n,t)= n-(1-h)t+o(n).                \tag{1}
$$

The upper bound only needs $T^t(x)>x$. The lower bound can impose $3^{Q_i(x)}>2^i$ for all $1\le i\le t$. In particular, by taking $\theta\uparrow1$ along a sufficiently slow diagonal, **some** sequence $t_n=n-o(n)$ satisfies $\log_2 N(n,t_n)=hn+o(n)$. A diagonal alone gives no specified rate of approach to one.

The argument uses the finite word definitions in [Synchronous](SYNCHRONOUS.md) and the positive terminal-record probability in [Records](RECORDS.md). It needs no assumption about eventual convergence or integer distribution beyond complete binary classes.

## 2. Transfer a terminal record to ordinary integers

Set $r=n-t$. Fix $p>\alpha$ sufficiently close to $\alpha$ that

$$
 \Gamma=2p^\alpha(1-p)^{1-\alpha}>1,\qquad
                    (1-h_2(p))\theta<1-h.                         \tag{2}
$$

Sample $x$ in $[0,2^n)$ giving each integer mass
$$
      W_t(x)=2^{t-n}p^{Q_t(x)}(1-p)^{t-Q_t(x)}.
$$
The first t parities are Bernoulli-$p$, and the r remaining upper binary digits are independent uniform digits. This uses the parity bijection. For any $0\le l\le n$ the masses $W_l$ defined by replacing t with l likewise sum to one on this interval.

Fix a positive constant $\eta<1/\lambda$ and put $K=\lfloor\eta r\rfloor$. For the target word w of length t, let $q=Q_t(x)$ and $y=T^t(x)$. Initially insist that w beats every word v of length at most n eligible at y with $q(v)\le q+K$, using the largest-score then largest-intercept preference of Records. Call this the restricted comparison.

Conditionally on w the restricted comparison depends only on $x\bmod 3^K$. Indeed $2^t y=3^q x+D(w)$ and $2$ is invertible modulo powers of three. Under the independent ternary model of Records the success probability, averaged over w, is at least a fixed $c_p>0$. In the ordinary model, conditioned on w and the top bit one, $x$ runs through $2^{r-1}$ consecutive members of a progression of stride $2^t$. The distribution modulo $3^K$ differs in total variation from uniform by at most $3^K/2^{r-1}=o(1)$. Thus top-bit-one inputs succeeding at the restricted comparison have $W_t$-mass at least $c_p/2-o(1)$.

Now remove a start if there is a strictly better **actual** history at y from some $0\le m<2^n$ in $0\le l\le n$ steps, with count $s>q+K$. For each removed start choose one such history, put $d=l-t$, $b=s-q$. We have $b>\alpha d$ and
$$
 \frac{W_l(m)}{W_t(x)}
   = [2(1-p)]^d\bigg(\frac p{1-p}\bigg)^b
   = \Gamma^d\bigg(\frac p{1-p}\bigg)^{b-\alpha d}.               \tag{3}
$$
This ratio is at least $\exp(c K)$ for a fixed $c>0$. For $d<0$ use the first expression. For $d\ge0$ either $d\ge K/(2\alpha)$ or $b-\alpha d>K/2$.

For fixed $(m,l)$, y is determined and there are at most $t+1$ preimages x of this charge. Indeed at each fixed q at most one length-t word at y passes the intercept tie rule, and the endpoint and word fix the launch. The total mass removed is at most $(n+1)(t+1)\exp(-cK)=o(1)$. Hence a positive $W_t$-mass of n-bit starts have the winning history at y among **all actual histories from $[0,2^n)$ up to time n**.

By appending the common remaining path, the same preference holds at $T^i(x)$ against actual competitors of length $j$ whenever
$$
                   0\le i\le t,\qquad j+(t-i)\le n.              \tag{4}
$$
This includes every $j\le i$. The restricted comparison also rules out a nonpositive score on any nonempty prefix. Indeed deleting such a prefix would give an eligible suffix at y with strictly greater score and at most q ones, using irrationality of $\lambda$. Thus the desired strict growth follows.

## 3. From scores to actual smaller starts

For a meeting at $0\le i,j\le t$ in (4), write $a=Q_i(x)$, $b=Q_j(m)$ and $A=3^a/2^i$, $A'=3^b/2^j$. A smaller $0<m<x$ with $A'=A$ would give a larger intercept and lose x the tie, so would contradict (4). The case $A'>A$ is excluded by the same preference.

If $A'<A$ and $b=0$, the smaller launch cannot meet. Otherwise $R(v)\le2^{j-b}$ for the word v from m. When $j\le i$, we have $A/A'-1\ge2^{-(i-j)}$ by integrality of $3^{a-b}$, and $R(v)\le x2^{-(i-j)}$. When $j>i$, put $d=j-i$. We have $1-A'/A\ge2^{-d}$ by integrality of $3^{b-a}$ if $b\ge a$, and directly if $b<a$. Also $d\le n-t$, so $j+d\le n$ and $R(v)\le x2^{-d}$. In both cases
$$
                         T^j(m)=A'(m+R(v))<Ax.
$$
This leaves only the long delays $d=j-i>n-t$.

## 4. Long delays have fewer possible partners

For such a delay extend both histories by exactly $n-j$ steps. The endpoint is now
$$
                       T^{n-d}(x)=T^n(m).
$$
The date $n-d=i+(n-j)$ is **at least i** and strictly below t. This is the reason to extend the competing arm to n instead of extending the target arm to t. The common endpoint exceeds x by the growth property. With $s=Q_n(m)$ we obtain
$$
  2^{n-1}<T^n(m)=\frac{3^s}{2^n}(m+R(v))<2\cdot3^s,
  \qquad s>\alpha(n-2).
$$
There are at most $2^{hn+O(\log n)}$ such m by the parity bijection and a binomial bound. For fixed m and d there is at most one retained x. Two distinct x reaching that endpoint at $n-d$ would both have to be the unique preferred history at that length by (4). Thus long delays exclude at most $2^{hn+O(\log n)}$ starts in total.

The positive mass from §2 yields at least $2^{n-(1-h_2(p))t-o(n)}$ starts by restricting to $|Q_t-pt|\le t^{2/3}$. By (2) this exceeds the long-delay bound exponentially. Letting $p\downarrow\alpha$ proves the lower rate. The upper bound follows from $Q_t>\alpha t-1$ as in Synchronous and the $2^{n-t}$ lifts per word. This proves (1).

## 5. Scope

A proof by smaller partners would have to reach beyond these clocks on these inputs or use other information. This is an abundance statement about changing starting values, with exponentially small proportion in the full population. It is consistent with all starts eventually reaching one. The simultaneous requirement on $(i,j)$ is stronger than the equal-time test, and independent of restrictions on the distance between the two starts.
