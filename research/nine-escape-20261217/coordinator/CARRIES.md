# Opposite biased character estimates from the same integer recurrence

**P8, PROPOSED written theorem.** We use the interval form of the quantitative Subspace Theorem [Evertse–Ferretti, Corollary 1.3][ef], as in [Interruptions](../bridge/INTERRUPTIONS.md). At the usual fair trit law the elementary argument of [Towers](../nine/TOWERS.md) already gives all polynomial savings. Compare the stronger rates for that law in [paper 283][ww]. Here the bias can range up to the critical density on one side and down to that density on the other, with a fixed positive margin. The proof also applies to inhomogeneous bits and to weights depending on **every** pair total.

Use $e(t)=\exp(2\pi i t)$, $\rho=\log_3 2$. For bits $b_0,\ldots,b_{m-1}$ put
$$
 Q_j=\sum_{i<j}b_i,\quad
 D=\sum_{i<m} b_i 2^i3^{Q_m-Q_{i+1}},\quad
 X=-3^{-Q_m}D\pmod{2^m}.
$$
Thus X is the starting residue with the given shortcut parities. Consider two characters, with integer h,
$$
       F_3=e(hD/3^{Q_m})\quad(3\nmid h),
        \qquad F_2=e(hX/2^m)\quad(h\text{ odd}).
$$
The first uses ordinary real division and the second uses the binary modular inverse in X.

Let the bits be independent with parameters $p_i\in[\eta,1-\eta]$ for fixed $\eta>0$. For $F_3$ pair successive bits starting at the left end. For $F_2$ start pairing at the right end. A single unpaired bit is allowed, and that bit may be fixed in advance. Let W be any complex function of the pair totals and the unpaired bit with $|W|\le1$. Then for $m\ge 3$ and fixed $\delta>0$ the following bounds hold with a positive $c=c(\eta,\delta)$.

* If the mean of the $p_i$ on every prefix of length at least $\sqrt m$ is at most $\rho-\delta$, then $|\mathbb E W F_3|\ll_{\eta,\delta}m^{-c\log\log m}$.
* If the mean on every suffix of length at least $\sqrt m$ is at least $\rho+\delta$, then $|\mathbb E W F_2|\ll_{\eta,\delta}m^{-c\log\log m}$.

The logarithms in the rate are natural. If a bit is fixed use its actual value in the mean. A further version conditions on the exact total, described in §4. These estimates do not apply at rate $\rho$ itself.

## 1. A deterministic estimate for signed carries

Take $(P,R)=(2,3)$ or $(3,2)$. Suppose through date M we have positive integer $B_j$, integers $A_j\ge0$ with $A_0=0$, and integers $d_j$ such that
$$
 \begin{gathered}
 0\le A_{j+1}-A_j\le2,\quad 0\le B_{j+1}-B_j\le2,\quad B_0\le2,\\
 R\nmid d_j,\quad |d_j|\le R^{B_j},\qquad
 d_{j+1}=P^{A_{j+1}-A_j}d_j+c_j R^{B_j},\qquad |c_j|\le 10 .
 \end{gathered}
$$
On a window $[r,t)$ assume that, for fixed $\alpha>0$,
$$
       (A_t-A_r)\log_2 P-B_t\log_2 R\ge\alpha t .                \tag{1}
$$
Across **all** lists and windows obeying these tests with at most k nonzero $c_j$ on the window, the values of $\lfloor\log_2 t\rfloor$ occupy $\exp(O_\alpha(k+1))$ bins. Require $t\ge1$ and integer carries.

Indeed iterate to get a list of terms with sum $d_t$.
$$
   V_*=P^{A_t-A_r}d_r,\qquad
   V_j=P^{A_t-A_{j+1}} R^{B_j} c_j\quad(r\le j<t,\ c_j\ne0).
$$
The initial term has its own index, distinct from all carry terms even for $r=0$. Remove nonempty zero subsums until none remain. The initial term survives since it is a unit modulo R, while all other terms are divisible by R. Their sum remains $d_t\ne0$. For the resulting dimension $l\le k+1$, use coordinate forms at P and R and at infinity replace the initial coordinate by the sum. The product of the absolute values of these $3l$ forms before dividing by the gcd is at most
$$
   |d_t|\frac{|d_r|}{|V_*|}\prod_{j\ \mathrm{retained}}|c_j|
                       \le 2^{-\alpha t}10^k.                   \tag{2}
$$
In the product here j runs only over retained carries. This uses coordinate cancellation of all powers of P and R, with the replacement factor $|d_t/V_*|$. Dividing every coordinate by the common gcd g divides the product by $(g|g|_P|g|_R)^l\ge1$.

We include the size count to make explicit the uniformity needed when k increases. We can take $0<\alpha\le1$ by decreasing it. Set aside $t<C_\alpha(k+1)$ with a sufficiently large constant so (2) is at most $2^{-\alpha t/2}$. In dimension one a primitive vector gives product one, impossible. For $l\ge2$ the height H of the primitive vector satisfies
$$
                        2^{\alpha t/2}\le H\le 2^{12t}.
$$
Indeed the product for coordinate forms alone is at least one, and the ratio of the nonzero sum to the first coordinate in absolute value is at least $1/H$. The upper bound follows directly from the displayed terms for sufficiently large t.

For each place v take the negative logs to base H of each absolute form value divided by the local supremum norm of the vector. The resulting numbers sum to at least $l+\alpha/24$ and lie in $[0,1]$. At infinity the sum form has magnitude at most H since $|d_t|<|V_*|$ by (1), and the ratio is unchanged by reduction.

At each place the total variation in the entries for the carry coordinates, in increasing date order, is $O_\alpha(1)$ by the two monotone exponent lists and the bound $\sum\log_2|c_j|\le k\log_2 10$. This is unchanged by a common scaling before normalization. Round each entry down to a multiple of $1/J$ for $J=\lceil 200l/\alpha\rceil$. The rounded total exceeds $l+\alpha/50$. The two first entries at each place have $O(J^2)$ choices together, and the remaining successive differences multiplied by J have sum of absolute values $O_\alpha(l)$. Counting signs and weak compositions gives $\exp(O_\alpha(l))$ arrays. Scale each array down to total $l+\alpha/50$ and use its negatives as the local exponents.

The cited corollary now applies over $\mathbb Q$ with parameter $\alpha/50$. In its notation (1.6) the forms are coordinates or their sum, independent at each place. Its exceptional subspace requires a nonempty vanishing subsum by (1.7) and the paragraph following the corollary. The removal step excluded this. For each array the remaining heights are below $l^{50l/\alpha}$ or in $\exp(O_\alpha(l))$ intervals $[H_i,H_i^{O_\alpha(l\log(6l))})$. By the height bounds each interval covers $O_\alpha(1+\log l)$ dyadic bins of t. Summing over dimensions gives the claimed bin bound.

In particular take a fixed integer $K\ge2$ and disjoint windows $[K^j,K^{j+1})$ between $M^{2/3}$ and M. If (1) holds on all these windows, then
$$
                \#\{j<M:c_j\ne0\}\gg_{K,\alpha}\log M\log\log M. \tag{3}
$$
There are $\gg_K\log M$ distinct bins, and with $k=\lfloor c_0\log\log M\rfloor$ for a sufficiently small fixed $c_0>0$ only $O_{\alpha}(\sqrt{\log M})$ of them can have at most k carries.

## 2. Phase digits with opposite directions

Write $N=\lfloor m/2\rfloor$ and for a pair beginning at i put $g_i=b_i+b_{i+1}$. At these dates use the centered phases in $[-1/2,1/2)$
$$
 \phi_i=\begin{cases}
         h2^i/3^{Q_i+1}\pmod1 & (F_3),\\
         (h3^{-Q_i-1}\bmod 2^{m-i})/2^{m-i}\pmod1 &(F_2).
        \end{cases}
$$
The sign is irrelevant to absolute values. In each case the two orientations of a mixed pair give character arguments differing by $\phi_i$ up to sign. The phase at i is known given the previous pair totals in **increasing** date order and any left unpaired bit.

For $F_3$ take $i=2j$, $P=2,R=3$, $A_j=2j$ and $B_j=Q_{2j}+1$. Put $d_j=3^{B_j}\phi_i$. This is an integer prime to three, and
$$
                    d_{j+1}=4d_j+c_j3^{B_j}
$$
by reduction modulo $3^{B_j}$. Here $c_j=3^{g_i}\phi_{i+2}-4\phi_i$ is integral and $|c_j|\le 6$.

For $F_2$ list the same type of phases in the **opposite** direction, with $i=m-2-2j$, $P=3,R=2$, $A_j=Q_{m-2}-Q_i$ and $B_j=2j+2$. Put $d_j=2^{B_j}\phi_i$. This is an odd integer. Now
$$
                     d_{j+1}=3^{g_{i-2}}d_j+c_j2^{B_j}
$$
by reduction modulo $2^{B_j}$. Here $c_j=4\phi_{i-2}-3^{g_{i-2}}\phi_i$ is again integral and $|c_j|\le6$.

In both cases take $M=N-1$, so all phases used are at full pairs. A nonzero carry requires at least one of its two adjacent phases of magnitude at least $1/16$. Hence (3) implies at least $c_1\log m\log\log m$ marked pair dates, calling such a phase marked.

For the first law, with probability $1-O_\delta(\exp(-c_2\sqrt m))$ all prefixes of length at least $\sqrt m$ have one density at most $\rho-\delta/2$ by Hoeffding and a union bound. For $t=Kr$ in (3), the left side of (1) is at least
$$
               2(t-r)-(2t(\rho-\delta/2)+1)\log_2 3 .
$$
For the second law, with the same probability all such suffixes have density at least $\rho+\delta/2$. Thus $A_t\ge(2t+2)(\rho+\delta/2)-2$, $A_r\le2r$, and the same left side is at least
$$
     ((2t+2)(\rho+\delta/2)-2-2r)\log_2 3-(2t+2).
$$
In either case choose K sufficiently large depending only on $\delta$, then $\alpha>0$ sufficiently small, so that (1) holds throughout the specified geometric windows for large m. These deductions are pathwise. In particular they hold at once for all permitted h on the same count event.

## 3. The product estimate

Condition on the pair totals and any unpaired bit. Given these data, orientations of distinct mixed pairs are independent. Each orientation probability is bounded away from zero in terms of $\eta$, since each individual bit in a pair has parameter in $[\eta,1-\eta]$. Thus a mixed marked pair contributes to the absolute conditional expectation a factor at most some $a=a(\eta)<1$, by the formula $|1-u+u e(\phi)|^2=1-4u(1-u)\sin^2(\pi\phi)$.

Reveal pair totals from left to right for **both** laws. At each step the mark is already known, and the conditional probability of a mixed pair is at least $2\eta^2$. If L marks occur and Z of these are mixed, then
$$
         \mathbb E\big[a^Z(1-2\eta^2(1-a))^{-L}\big]\le1
$$
by successive conditional expectation. Use the lower bound for L from §2 and add the probability of the discarded count event. This proves both character estimates. We did not condition on a future count event in estimating the probability of a mixed pair.

## 4. Exact counts and the two sides of the critical slope

For a uniformly chosen word with q ones where $q/m$ is in a compact subinterval of $(0,\rho)$, the estimate for $F_3$ still holds. Use independent bits with parameter $q/m$ and include the indicator of the count in W before dividing by its probability $\gg m^{-1/2}$. This polynomial factor only changes the constant c in the rate. Similarly the estimate for $F_2$ holds for a compact subinterval of $(\rho,1)$. One can prescribe an endpoint bit as well. If it is inside a pair, omit that pair from the product estimate and reveal it first. Losing one possible mark and fixing one bit have no effect on the argument.

For instance, for **any** fixed geometric gap parameter $p\in(0,\rho)$ with $\Pr(G=k)=p(1-p)^{k-1}$, the primitive trit character in [Towers (1)](../nine/TOWERS.md) satisfies the stated $n^{-c\log\log n}$ bound on every compact range of $n/s$ inside $(0,\rho)$. Indeed at total s its reversed word is uniform with n ones and first bit one. Apply $F_3$ with $h$ replaced by an integer representing $h2^{-s}\bmod 3^n$. Exponential tails give the same estimate with an arbitrary bounded weight of the total and no conditioning. On the other side of $\rho$ the $F_2$ theorem concerns primitive characters of the initial binary residue.

The deterministic part also gives a necessary property of a **single** positive escape with positive upper exponential growth rate. Such an orbit has $\limsup Q_m/m>\rho$, by the exact log formula and the summable correction from [Power](POWER.md) (or [Packing](PACKING.md)). Choose any $\rho+\delta$ strictly between the two rates. There are infinitely many strict record dates of $Q_m-(\rho+\delta)m$. All suffixes to such a date have density at least $\rho+\delta$. Consequently the second carry list at **each** such large record has $\gg_\delta\log m\log\log m$ nonzero entries for every odd h. The Fourier conclusion applies to random words, not to a fixed orbit. This obstruction neither rules out the required carries nor forces a multiplicative offset relation.

[Finite checks](check_carries.py) test the two phase recurrences, pair swaps, the product bound and the direction of the record test. They do not certify the interval theorem or the asymptotic estimates.

[ef]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
[ww]: https://rstation.ai/problems/collatz/papers/283
