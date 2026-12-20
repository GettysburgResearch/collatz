# Which primes pay for the separation of two synchronized launches?

**PROPOSED.** We use an intersection at each finite place and an ordinary height at the real place. The first application uses only the computer-assisted [block count](PACKING.md). The second, stronger distribution law uses the uniform central estimate of [PR #246, D15 (8)][shell] as a hypothesis. No arithmetic geometry comparison is invoked.

Use the odd clock $S,A_d$ of [Packing](PACKING.md). Suppose $x,x'$ run over a family $\mathcal X$ of distinct launches with common date $d$, clock $t$ and endpoint $y$. Put $C(x)=2^t y-3^d x$, the reduced affine offset for that word. Then for $x\ne x'$,
$$
 \log|C(x)-C(x')|-d\log3
   =\log |x-x'|=\sum_p v_p(x-x')\log p .                         \tag{1}
$$
Use natural logs. In particular local intersection of the offsets modulo any $p^a$ for $p>3$ is measured by the right side. Summing over unordered pairs is the valuation bill for the Vandermonde in the offsets after removing the common power of three. Compare [PR #244, Windows (1)–(4)][win], which instead uses dates on one track. We use the **diameter bound** $Y$ for the launches, even when the interval is translated very far from the origin.

## 1. A prime window with no mixing hypothesis

For **every** positive odd $X$ and every sufficiently large $m$, the family realizing [Packing (1)](PACKING.md) can be chosen with a width bound $Y\to\infty$ so that, for a uniform ordered pair of distinct members,
$$
\begin{aligned}
 \Pr\{\exists p\mid x-x':Y^{1/2}<p\le Y^{.78}\}&\longrightarrow \log(1.56),\\
 \frac1{\log Y}\mathbb E\!\sum_{Y^{.22}<p\le Y^{.78}}v_p(x-x')\log p
                    &\longrightarrow .56.                        \tag{2}
\end{aligned}
$$
Thus about $44.47\%$ of pairs have an intersection in the first window, and the second window accounts for over half the available log width on average. This is a density result for pairs. It is not an assertion about prime factors of every start.

**Choice of block.** In [Packing §1](PACKING.md), $K=12$, assign probability $c_e r^e/P(r)$ to e. The integer checks at the end of [capacity.py](capacity.py) show that its mean is at most 523 and its second moment about 530 is less than 1300. For $J=512$ independent draws, the probability that the sum exceeds $526J$ is at most $1300/(9J)<1/2$. Since $1.027^J>2(620J+1)$, the same pigeonhole proof gives $E\le526J$ and $M>2^{.575E}$. In the notation there $B=240J$, $w=E-B\log_2(3/2)$, so
$$
              \kappa=\log_2(M)/w
               > .575\cdot526/(526-240\cdot.584)>.78.
$$
The crude numerical input is $3^{250}>2^{396}$. Choose the finite family of $j$ such blocks and the two-gap correction as there. Then $|\mathcal X|=M^j$ and $Y=\lceil C_0\,2^{jw}\rceil$ bounds the diameter by the real intercept estimate there, with fixed $C_0$ covering all padding. Hence $|\mathcal X|\ge Y^{.78+\epsilon}$ for some fixed $\epsilon>0$ eventually. Moreover $\log|x-x'|/\log Y\to1$ in probability by the prefix bound of Packing (4), taking $\lfloor\delta j\rfloor$ blocks for each fixed $\delta>0$. This last fact ensures that the denominator in (2) also describes typical actual log separation.

**An elementary frequency bound.** For any $N$ distinct integers in an interval of length Y, translate the interval to start at zero and write $f(t)=\sum_x e^{2\pi i x t}$. On a set of circle points spaced by $\Delta$,
$$
               \sum_{\theta}|f(\theta)|^2
                   \le(\Delta^{-1}+4\pi Y)N.                    \tag{3}
$$
Average over disjoint intervals of length $\Delta$ centered at the points and bound the discrepancy by the integral of $|(|f|^2)'|$. Cauchy–Schwarz and orthogonality give the displayed derivative cost. For independently drawn members, allowing equality temporarily,
$$
   \Pr(q\mid x-x')=\frac1q+E_q,\qquad
   E_q=\frac1{qN^2}\sum_{a=1}^{q-1}|f(a/q)|^2.                    \tag{4}
$$
For primes $D<p\le 2D$ the fractions here are distinct and spaced at least $1/(4D^2)$, so
$$
                   \sum_{D<p\le 2D} E_p
                   \ll (Y/D+D)/N .                              \tag{5}
$$
Summing dyadically over $[Y^{.22},Y^{.78}]$ gives $o(1)$ with the above density. Removing the diagonal costs $O(Y^{.78}/N)=o(1)$. Repeated valuations in the window cost $o(1)$ after normalization. For fixed x at most $2Y/p^a$ *other* integers in the interval can be congruent modulo $p^a$. Sum over $a\ge2$ and $p>Y^{.22}$ to get $O(Y^{.78}/N)$. Thus only the terms $1/p$ contribute to (2). There can be at most one prime greater than $\sqrt Y$ in a nonzero difference, so the first expectation is also a probability.

For completeness the elementary prime sums used here are
$$
 \sum_{p\le z}\frac{\log p}p=\log z+O(1),\qquad
 \sum_{Y^u<p\le Y^v}\frac1p\to\log(v/u)\quad(0<u<v\le1).
$$
The bound $\sum_{p\le z}\log p=O(z)$ follows by dyadic summation from $\prod_{n<p\le2n}p\mid\binom{2n}n$. Expand $\log(\lfloor z\rfloor!)$ by prime powers. Higher powers contribute $O(z)$ by summability of $\log p/(p(p-1))$ and floor errors at first powers cost $O(z)$ as well. Integral comparison for the factorial and partial summation prove the formulas. This completes (2).

## 2. A full largest-prime law at the central clock

**SOURCE-QUALIFIED.** Take a fixed positive odd escape $X$. For every large $m$ use a date $d$ with $2d-A_d(X)=m$. Such a date exists because this quantity increases by at most one per step and tends to infinity, by $A_d(X)\le d\log_2 3+O_X(1+\log d)$ from multiplying the recurrences and distinctness. In particular $d\to\infty$. Use the inverse words counted by [D15 (8)][shell] at $y=S^d X$, total clock $2d$. Their intercepts $\sum_i 3^{i-1}2^{-\sum_{h\le i}g_h}$ are bounded by a constant since all prefix clocks are at least $7i/4$. From $x=2^{2d}3^{-d}(y-Z)$ and that hypothesis we have
$$
          Y=\lceil C(4/3)^d\rceil,\qquad
          N=|\mathcal X|\gg Y/\sqrt{\log Y}.
$$
All members belong to the same prescribed shell. Write $P^+(a)$ for the largest prime dividing $|a|$, setting $P^+(\pm1)=1$. For every fixed $0<t<1$ we obtain
$$
 \boxed{\displaystyle
 \Pr\{P^+(x-x')\le Y^t\}\longrightarrow
  \sum_{j=0}^{\lfloor1/t\rfloor}\frac{(-1)^j}{j!}
     \int_{\substack{u_i>t\\\sum u_i\le1}}
                              \prod_{i=1}^j\frac{du_i}{u_i}.}    \tag{6}
$$
The empty integral is one. In particular for $1/2\le t<1$ the complementary probability tends to $\log(1/t)$. The same largest-prime law holds for the differences of the offsets since they have only the extra factor $3^d$.

**Proof for any set of the indicated density.** Expand by inclusion-exclusion over distinct primes exceeding $Y^t$. At most $\lfloor1/t\rfloor$ occur. Put $Q=Y/(\log Y)^4$. For squarefree products $q\le Q$ of such primes, the sum of $E_q$ is $o(1)$. In (4) reduce fractions first. A reduced denominator $b>1$ is at least $Y^t$ and has total weight at most $(1+\log Y)/b$ from its multiples. Apply (3) to all distinct reduced fractions in each dyadic range $D<b\le2D$. This gives altogether
$$
           O\left(\frac{\log Y}{N}(Y^{1-t}+Q)\right)=o(1).
$$
Removing equality of the two draws costs $O(Q/N)=o(1)$.

The larger products require a different argument. Any nonzero difference divisible by such a $q>Q$ has absolute value $a p_1\cdots p_j\le Y$ with $1\le a<(\log Y)^4$, all $p_i>Y^t$. For each a and first $j-1$ primes, the number of possible last primes is $O_t(Y/(a p_1\cdots p_{j-1}\log Y))$ by the elementary prime bound above whenever there is a candidate. The prime reciprocal sum over this range is bounded in terms of t. Hence there are only $O_t(Y\log\log Y/\log Y)=o(N)$ such absolute differences. Each can occur for at most $2N$ ordered pairs, and each pair has bounded inclusion-exclusion multiplicity. This proves the claimed negligible contribution.

We are left with reciprocal products $1/q$ through Q. The measures giving mass $1/p$ to $\log p/\log Y$ on $[t,1]$ converge weakly to $du/u$ by the prime sums. Repeated-prime diagonals have vanishing mass. The boundary $\sum u_i=1$ has zero product measure, so the moving cutoff $\log Q/\log Y\to1$ gives (6) after division by $j!$ for unordered products.

**Boundary.** These local costs have an explicit global source in (1). The large common term $d\log3$ was removed once. The remaining bill is paid by the width of the branch family. A contradiction would require a new restriction on the allowed independent prime intersections or on their realization on one launch. Simply adding more collision measurements cannot supply that restriction.

[win]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/adelic/WINDOWS.md
[shell]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/dependence/SHELLS.md#L108-L132
