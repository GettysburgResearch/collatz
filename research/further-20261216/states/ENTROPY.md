# Almost all individual classes are distinct on a high segment

**PC10, PROPOSED, written theorem.** Use the simple positive odd path and total clock bound $\sum a_i\le CN$ of [PC1](INCIDENCES.md). Put $m=\min_{0\le i<N}x_i$ and suppose
$$
                       \log m\ge N^\alpha                         \tag{1}
$$
for some fixed $0<\alpha<1$. All logarithms are natural. Write
$h(u/v)=\log\max(u,v)$ for a positive rational in lowest terms.

**Small common divisors relative to the larger state.** There is $\eta=\eta(\alpha)>0$ such that after deleting $o_{C,\alpha}(N)$ dates, **every** remaining pair $i\ne j$ satisfies
$$
      h(x_j/x_i)=\log\frac{\max(x_i,x_j)}{\gcd(x_i,x_j)}
                                      \ge\eta\log m .              \tag{2}
$$
No upper height assumption is needed. This part uses a classical estimate on linear forms in logarithms, without abc.

**Individual power classes.** Assume also rational abc as in PC1 §1 and fix $B\ge1$. After another $o_{C,\alpha,B}(N)$ deletions, whenever $i\ne j$ remain and $x_i,x_j\le m^B$, simultaneously for all $k\ge2$,
$$
      \boxed{\quad \sum_{p:\,v_p(x_i)\not\equiv v_p(x_j)\bmod k}\log p
                  \ \ge\ \tfrac{\eta}{2}\log m .\quad}           \tag{3}
$$
In particular, if all states are at most $m^B$, there are $N-o(N)$ distinct square classes. Both the common subset and the separation are stronger than merely having $N^{1-o(1)}$ classes. A segment with a low state between two large observations need not satisfy (1).

## 1. Independent sums of sparse random vectors

For a finite-valued random variable use Shannon entropy $\mathcal H$ with natural logs. Fix an integer $r\ge2$ and $0<\epsilon<1$. There is a constant $\rho=\rho(r,\epsilon)>0$ with the following property. Let $V$ have a finite number of coordinates in abelian groups, and finite support as a random vector. Suppose each coordinate is nonzero with probability at most $\rho$. Then for independent copies $V_1,\ldots,V_r$,
$$
             \mathcal H(V_1+\cdots+V_r)
                         \ge(1-\epsilon)r\,\mathcal H(V).         \tag{4}
$$
No independence of the coordinates of $V$ is required.

First take independent scalar variables $Y_i$ in one group with probabilities $p_i=\Pr(Y_i\ne0)\le\tau<1$. They need not be identically distributed. On the event $E$ that at most one is nonzero, their sum determines the tuple except for which position is active, a cost of at most $\log r$ if any position is active. Set $q=\Pr(E)$. Writing $P(y)$ for the probability of a tuple $y$, we obtain
$$
 \begin{aligned}
 \mathcal H(\textstyle\sum_i Y_i)
 &\ge q\,\mathcal H(\textstyle\sum_iY_i\mid E)\\
 &\ge \sum_{y\in E} P(y)\log(1/P(y))+q\log q
                            -(\log r)\sum_i p_i\\
 &\ge (1-(r-1)\tau)\sum_i\mathcal H(Y_i)
                            -(1+\log r)\sum_i p_i .
 \end{aligned}
$$
The last step expands $\log(1/P(y))$ coordinate by coordinate. For each fixed $Y_i$ the probability of $E$ is at least $1-(r-1)\tau$ by independence. Also $q\log q\ge-(1-q)$. Since $\mathcal H(Y_i)\ge p_i\log(1/\tau)$, choose $\tau$ small enough that this lower bound is at least $(1-\epsilon/2)\sum_i\mathcal H(Y_i)$.

Order the vector coordinates arbitrarily. In the entropy chain rule for $V_1+\cdots+V_r$, further condition each new coordinate on all preceding coordinates of **each** copy. This can only decrease entropy. Given these histories the current coordinates are independent. Call a history bad if its conditional probability of a nonzero current coordinate exceeds $\tau$. The probability of a bad history for one copy is at most $\rho/\tau$.

If all histories are good, use the scalar bound. If exactly one is bad, the entropy of the sum is at least that of the coordinate with bad history, by conditioning on the other summands. Thus in either case we can credit a factor $1-\epsilon/2$ of the conditional entropy of each copy for which all **other** histories are good. If two or more histories are bad, credit nothing. Independence of histories across copies now gives a factor at least
$$
                (1-\epsilon/2)(1-\rho/\tau)^{r-1}
$$
times $r$ times the one-copy conditional entropy averaged over its own history. Choose $\rho$ sufficiently small and sum over the coordinates. This proves (4).

## 2. Application to disjoint pairs

Take a uniform random element $(i,j)$ of any set of at least $\delta N$ disjoint pairs of dates, with $i<j$, and write $R=x_j/x_i$. For independent copies $R_1,\ldots,R_r$ the consequence is
$$
          \mathcal H(\textstyle\prod R_t)
              \ge (1-\epsilon)r\,\mathcal H(R)
                      -O_{C,\delta,r,\epsilon}(1).              \tag{5}
$$

Indeed, for a prime $p$ and $s\ge1$, the number of dates at which $p^s\mid x_i$ is at most
$$
                        1+\frac{3CN\log2}{s\log p}.
$$
Between any two successive such dates the shared prime power divides a positive carry below $2^{3A}$ where $A$ is the intervening clock, as in [CODES §1](CODES.md). The successive clocks sum to at most $CN$. Consequently $\Pr(v_p(R)\ne0)\le\delta^{-1}(1/N+3C\log2/\log p)$, which meets the threshold in (4) for large $N$ outside finitely many small primes.

Each omitted prime costs bounded entropy, even with arbitrary launch height. For either endpoint of a pair, isolate its one possible exceptional date with $v_p(x)>3CN$. Whether that date occurs costs at most $\log2$ of entropy and its valuation there is fixed. For the remaining dates the bound just proved gives a tail $O_{C,\delta}(1/s)$ up to $3CN$. Thus the expectation of $\log(1+v_p(x))$ on nonexceptional outcomes is bounded, by summing over dyadic $s$. One can encode a nonnegative integer by the bit length of its successor in unary followed by its binary expansion, so this bounds the entropy as well. The difference of the two endpoint valuations has bounded entropy. Project the full valuation vector away from these finitely many coordinates, use (4), then restore them by the entropy chain rule. Positive rationals are determined by their valuation vectors. This proves (5).

## 3. Multiplicity of one ratio

We use the following specialization of [Matveev's logarithm bound](https://doi.org/10.1070/IM2000v064n06ABEH000314), also stated in [Ddamulira, Theorem 2](https://doi.org/10.1007/s40590-019-00263-1). For $z\in\mathbb Q_{>0}$ and integers $a,b$ bounded in absolute value by $O_C(N)$,
$$
      z\,2^a3^b\ne1
      \quad\Longrightarrow\quad
       |z\,2^a3^b-1|\ge
            \exp\{-O_C((1+h(z))\log(2N))\}.                     \tag{6}
$$
Take the positive rational bases $z,2,3$ over the degree-one field and exponents $1,a,b$, omitting trivial factors. The absolute real log of $z$ is at most its logarithmic height.

Write $A_i=\sum_{u<i}a_u$. For any pair $i<j$,
$$
      x_j/x_i=3^{j-i}2^{A_i-A_j}\exp(e_{ij}),\qquad
      0<e_{ij}=\sum_{i\le t<j}\log(1+1/(3x_t))\le N/(3m).        \tag{7}
$$
Equation (6) applied to (7) gives
$$
                         h(R)\gg_C \frac{\log m}{\log N}
$$
for every ratio $R=x_j/x_i$ once $N$ is large, by (1). Moreover two equal ratios must have exactly the same duration $j-i$ and clock difference $A_j-A_i$. Indeed subtracting their log equations yields a pure $2,3$ unit within $O(N/m)$ of one. By (6) with $z=1$ this unit is one, and unique factorization gives the claim.

Order the occurrences of one ratio by source date. Two successive occurrences $(i,j),(i',j')$ then have $i<i'$, $j<j'$, $i'-i=j'-j$, and the intervening clocks from $i$ to $i'$ and from $j$ to $j'$ agree. Denote this clock by $A$. Subtracting the two interval transport equations after scaling the first by $R$ gives
$$
                      R=P_{jj'}/P_{ii'}
$$
for the positive carries of [CODES §1](CODES.md). Both are below $2^{3A}$. Hence $A\gg_C\log m/\log N$. Charging these clocks along the ordered source dates proves that **every one ratio** occurs at most
$$
                    O_C(1+N\log N/\log m)
$$
times. Thus in the setting of (5), the entropy is at least the negative log of the largest atom, giving
$$
                 \mathcal H(R)\ge \alpha\log N-O_{C,\delta}(\log\log N).
                                                                    \tag{8}
$$

## 4. The contradiction for a dense matching of small ratios

Take $\epsilon=1/2$, then fix $r$ so that $r\alpha/2>2$, and put $\eta=1/(4r)$. Suppose at least $\delta N$ disjoint pairs violate (2). On these pairs consider products of $r$ ratios. By (7), any two products $U,V$ with the same sums of durations and of clock differences satisfy
$$
       |\log(U/V)|\le rN/(3m).
$$
Writing both as reduced fractions, their numerators and denominators are at most $m^{r\eta}$. If they differ, the two cross-products are distinct positive integers at most $m^{2r\eta}$, so the absolute log gap is at least $m^{-2r\eta}=m^{-1/2}$. This contradicts (1) for large $N$. Hence each product is determined by two integers in $[0,rN]$ and $[0,rCN]$. Its entropy is at most $2\log N+O_{C,r}(1)$.

Equations (5) and (8) contradict that upper bound. This works for every fixed $\delta>0$. A maximal disjoint family of violating pairs therefore has $o(N)$ members, and deleting both endpoints of each eliminates every violation of (2).

## 5. The upgrade for classes

By [PC1 §1](INCIDENCES.md), outside a further $o(N)$ dates all $x_i\le m^B$ satisfy $\log(x_i/\operatorname{rad}x_i)\le (\eta/8)\log m$. At each prime with exponents $a,b$ in a remaining pair, write $(a-1)_+=\max(a-1,0)$. For every $k\ge2$ one has
$$
 (a-b)_+\le {\bf1}_{a\not\equiv b\bmod k}+2(a-1)_+.
$$
For $a\ge2$ the second term suffices. Apply this also in reverse order, multiply by $\log p$ and sum. The larger of the two directional sums on the left is exactly the ratio height in (2). This proves (3).
