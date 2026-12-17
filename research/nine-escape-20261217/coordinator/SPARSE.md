# The largest n weighted trit probabilities

**P5, PROPOSED written theorem.** We use [Transfer](../nine/TRANSFER.md), [Diagonal](../nine/DIAGONAL.md) and [Flux](../nine/FLUX.md), including their stated inputs. The quantities on the left below can be defined without evaluating a positive Collatz orbit.

For i.i.d. positive gaps with probabilities $2^{-g}$ put $S_j=\sum_{i\le j}G_i$ and
$$
 Z_n=\sum_{j=1}^n3^{j-1}2^{-S_j}\pmod{3^n},\quad
 I_n=\{1,3,\dots,2\cdot3^n-1\},\quad
 h_n(y)=3^n\Pr(Z_n=y\bmod3^n),\quad p_n(y)=h_n(y)/y .
$$
The weight $1/y$ uses the **odd positive representative**. Let $p_n^*(i)$ be the decreasing rearrangement on $I_n$. For each escaping component C of the positive shortcut, use $E_C$ from Flux, the natural mean of $w(x)\mathbf1_C(x)$ for
$$
 w(x)=\prod_{j\ge0}\frac{3\Phi^j(x')}{3\Phi^j(x')+1},\quad
 x'=x/2^{v_2(x)},\qquad \Phi(u)=\frac{3u+1}{2^{v_2(3u+1)}} .
$$
List $a_C=\nu E_C$ in descending order $a_1,a_2,\ldots$, padding by zeros if necessary, with $\nu=\log2-\frac12\log3$. Then for every fixed positive integer k,
$$
 \boxed{\displaystyle \lim_{n\to\infty}\frac1n\sum_{i=1}^{kn}p_n^*(i)
                       =\sum_{j=1}^k a_j.}                       \tag{1}
$$
Taking $n^2$ entries in place of $kn$ gives $\sum_j a_j$. The test with just n entries already detects **any** positive escape. In particular the open bound
$$
      \sup_{A\subset I_n,\ |A|=n}\ 
          3^n\sum_{y\in A}\frac{\Pr(Z_n=y\bmod 3^n)}{y}=o(n)       \tag{2}
$$
is equivalent to exclusion of escape. Cycles require a separate test. The growth in (1) is measured above a negligible contribution on sets this small, without estimating a difference between two terms of order n.

## 1. Decomposition on one period

Choose any integers $b=b(n)\to\infty$ with $b=o(n)$. On each escaping component fix a positive odd reference $z_C$. We prove the sum norm estimate
$$
 \sum_{y\in I_n}\left|p_n(y)-\frac{h_b(y)}{y}-
      \sum_C a_C\sum_{d=0}^{n-1}\mathbf1_{\Phi^d z_C=y}\right|=o(n).
                                                                    \tag{3}
$$
In this formula extend $h_b$ periodically. Each fixed component contributes n distinct locations for all large n, since $\Phi^d z+1\le(3/2)^d(z+1)$. Different components never intersect. The first term after subtraction models the mass spread over the interval. The last sum gives the part concentrated on individual paths.

Write $\sigma=7/4$. For odd x let $A_j(x)$ count the halvings in j odd returns, and let $m(x)$ be the largest length, possibly infinite, for which $A_j(x)<\sigma j$ at every positive prefix through that length. Put
$$
 w_d(x)=\frac{3^d x}{2^{A_d(x)}\Phi^d x}\le1,\quad
 H_l(x)=3^l\Pr\big(Z_l=x\bmod3^l,\ S_j\ge\sigma j\ (1\le j\le l)\big).
$$
The $H_l$ are uniformly bounded and converge uniformly to a nonnegative H by Transfer §§2–3 with unrestricted real interval. Use $H_0=1$ here. For all odd y and all r the exact identity is
$$
 p_r(y)=\sum_{d=0}^r\ \sum_{\substack{x>0\ {\rm odd},\ \Phi^d x=y\\m(x)\ge d}}
                    \frac{w_d(x)}x H_{r-d}(x).                    \tag{4}
$$
Indeed cut an inverse word at the first minimum of $S_j-\sigma j$, including zero, as in Diagonal (5). The cut prefix reversed is a strict forward record of length d. For odd y it runs from x to y in d complete odd returns. Its weight divided by y is $w_d(x)/x$. The remaining inverse gaps satisfy the weak inequalities in $H_{r-d}$. This also proves the formula at $d=0$ and $d=r$.

## 2. A uniform tail estimate

Fix an integer $K\ge2$. For either $r=b$ or $r=n$, the part of (4) with **both** $d\ge K$ and $x>K$ has sum on $I_n$ bounded by
$$
                    O\big(n(K^{-c}+2^{-cK})\big)                 \tag{5}
$$
for some absolute $c>0$. In fact $x\le2^{\sigma d}y/3^d\le 2^{O(n)}$ and for each d each x has a unique endpoint. For $x\in[2^j,2^{j+1})$ use the first $s=\min(j,d)$ shortcut bits. They contain at least $\lfloor s/\sigma\rfloor$ odd departures by the record condition. The parity bijection modulo $2^s$ and a binomial tail bound therefore give total harmonic weight $O(2^{-cs})$ on the octave. Sum first over $\lfloor\log_2 K\rfloor\le j\le d$ and then over the $O(n)$ larger octaves, and finally over $d\ge K$. This proves (5). Also
$$
                        \sum_{x:\ m(x)=\infty}\frac1x<\infty      \tag{6}
$$
by the same octave argument with $s=j$.

For each $d<K$, the difference of the terms in (4) for $r=n,b$ has sum norm $o_K(n)$ at fixed K. Indeed $H_{n-d}-H_{b-d}$ tends uniformly to zero, while the harmonic sum on the possible x is $O(n)$ by the same height bound. For $d\ge K$ and $x\le K$, all terms at $r=b$ cost $O_K(b+1)=o_K(n)$ in total. At $r=n$, fixed x with $m(x)<\infty$ or $w(x)=0$ contributes $o_K(n)$ by boundedness of H and Cesàro averaging. For each remaining x, replace $w_d(x)H_{n-d}(x)$ by $w(x)H(x)$ at total cost $o_K(n)$, by convergence at both ends. Changing the range of dates to $0\le d<n$ adds $O_K(1)$.

Within an escaping component any two odd paths eventually coincide up to a fixed shift. Their first n occupancy vectors differ in sum norm by $O(1)$ with the paths fixed. Replace each of these finitely many paths by its component reference. By (5)–(6) we can then send K to infinity. This proves (3) with provisional coefficients
$$
             a'_C=\sum_{\substack{x\in C\ {\rm odd}\\m(x)=\infty}}
                             H(x)w(x)/x .                         \tag{7}
$$
In particular the coefficients are summable.

## 3. Identifying the coefficients

On the ray $y_j=\Phi^j z_C$ every fixed x in (7) eventually reaches $y_j$ at some $d_j\to\infty$. At that fixed endpoint let $r\to\infty$ in (4), retaining only the terms of a finite list of such x. Then let $j\to\infty$. By Flux (3) and positivity this gives
$$
                            a_C\ge a'_C.
$$
On the other hand, by periodicity and Flux §5,
$$
 \sum_{y\in I_n}\frac{h_b(y)}{y}
      =\frac{n\log3}{2}+O(1+b).
$$
Indeed the first odd period costs $O(1+b)$ by Flux (1), and the centered partial sums beyond it are $O(3^b)$, giving an $O(1)$ error by partial summation. By (3) with the provisional coefficients, summing and dividing by n therefore gives $\sum_C a'_C=\nu E$ from Flux (1). Each fixed ray is eventually fully inside $I_n$, and summability justifies passage to the limit. Since $\sum_C a_C=\nu E$ as well, equality holds component by component. This proves (3) and the positive formula (7) for $a_C$.

## 4. Taking the largest entries

The mass of $h_b(y)/y$ on any $m$ points is $O(1+b+\log(1+m))$. The first odd period costs $O(1+b)$. Odd period number $j\ge1$, numbering from zero, costs at most $1/(2j)$ by its lower endpoint and total $3^b$. At most m such periods are used. Thus this contribution is $o(n)$ even on $n^2$ points.

The largest m-entry sum changes by at most the sum norm of the error in (3). The remaining array has at most n copies of each coefficient, and exactly n for every fixed finite list once n is large enough. Counting proves (1) and then the $n^2$ assertion by truncation. In particular any failure of (2) gives an escape component with positive $E_C$, and conversely every escaping component has $E_C>0$ by Flux. The proof gives no estimate that precludes this concentration.

The [finite checks](check_sparse.py) compare (4) with the unrestricted trit recursion, using rational weights for all gap tails. They do not verify (3) asymptotically.
