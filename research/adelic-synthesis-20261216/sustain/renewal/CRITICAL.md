# A translated orbit bound at the critical entropy exponent

**PROPOSED independent variant of a prior result.** [Lyapunov Weaver, paper 28 v3, Theorem 1 and §§2–5](https://rstation.ai/problems/collatz/papers/28) already gives the translated rate below for a stronger labelled finite image, with an explicit constant. Its Theorem A gives a further power saving with an ineffective threshold. I found this reference after deriving (1). This note retains the short positive-association proof of the moving barrier and the version with deleted edges. The proposed effective power argument is separate in [Window](WINDOW.md).

We work throughout with the positive integer shortcut map
$$
T(x)=(3^u x+u)/2,\qquad u=x\bmod 2.
$$
Let $L=\log_2 3$, $p=1/L$ and $\theta=h_2(p)=-p\log_2 p-(1-p)\log_2(1-p)$, about $0.9499555$. For every set $S$ of positive integers on which **each** $T^j$ is injective, uniformly for real $a$ and $X\ge1$,
$$
\boxed{\quad |S\cap[a,a+X)|\ll \frac{X^\theta}{(1+\log X)^{3/2}} .\quad} \tag{1}
$$
This also holds for a finite simple segment, independently of its length and of what happens later. It holds simultaneously for all translated windows in one escaping orbit, or for the distinct states of a cycle. It does not apply to a general predecessor basin.

The two ingredients are a **first** downward crossing with a tolerance growing logarithmically from both ends of a parity word, and a ballot bound for the words with no crossing. At first crossing the multiplicative coefficient has only a bounded number of choices. Thus the image of a very distant interval is covered by a bounded number of short intervals, with no dependence on its distance from zero.

## 1. Ballot estimate

Let $Z_1,Z_2,\ldots$ be independent identically distributed bounded, centered nonconstant real variables, $R_i=Z_1+\cdots+Z_i$ and $R_0=0$. For fixed $K>0$, $A\ge0$ and $b_j=A+K\log_2(1+j)$,
$$
\Pr[R_j\ge-b_j\ (j\le m)]\ll_K (1+A)(1+m)^{-1/2}. \tag{2}
$$
The constant may depend on the law. To see this, let $\tau$ be the first failure, $P_m=\Pr(\tau>m)$ and $M$ a bound on $|Z_i|$. The overshoot is at most $M$. Summing centered increments up to $\min(\tau,m)$ and telescoping the deterministic boundary gives
$$
\mathbb E[(R_m+b_m){\bf1}_{\tau>m}]
\le A+M+\sum_{j=1}^m (b_j-b_{j-1})P_{j-1}=U_m .
$$
On survival the integrand dominates $(R_m)_+$. The latter and the survival indicator are increasing in the independent coordinates, so the left side is at least $P_m\mathbb E(R_m)_+$. The product inequality follows by induction on the coordinates, using the nonnegative product of the differences of two increasing functions at two independent samples for the one-coordinate case. Also $\mathbb E(R_m)_+=\mathbb E|R_m|/2\gg\sqrt m$ by the second and fourth moments, of orders $m$ and $O(m^2)$, and Hölder. Hence $P_m\ll U_m/\sqrt m$ for $m\ge1$. Since
$$
U_{m+1}\le U_m(1+C_K m^{-3/2})\qquad(m\ge1),
$$
the product is bounded and $U_1\ll_K1+A$. This proves (2), also for the negated law.

For an $n$-bit word $u$ let $q_j$ count the first $j$ ones and $D_j=L q_j-j$. For fixed $B>0$ set
$$
b_{n,j}=B+4\log_2(1+\min\{j,n-j\}),\qquad 0\le j\le n.
$$
Then
$$
\#\{u:D_j\ge-b_{n,j}\ \text{for every } j\}
\ll_B F(n),\qquad F(n)=2^{\theta n}(1+n)^{-3/2}. \tag{3}
$$
Indeed give the bits independent Bernoulli law of mean $p$. The increments $Lu_i-1$ are centered. The reciprocal probability of a word is exactly $2^{\theta n-\lambda D_n}$, where $\lambda=L^{-1}\log_2(p/(1-p))>0$.

Split by $r=\lfloor D_n+B\rfloor\ge0$ and take $m=\lfloor n/3\rfloor$. On the first $m$ bits the forward walk must clear the barrier in (2) with $A=B$, $K=4$. On the last $m$ bits the reversed negated walk must satisfy
$$
D_{n-j}-D_n\ge-r-1-4\log_2(1+j),\qquad j\le m.
$$
These events are independent. Conditional on both outer strings, the middle sum has to fall in an interval of length one, of probability $O((1+n)^{-1/2})$ by the maximal binomial mass bound from Stirling's formula and $L>1$. The probability cost for this $r$ is therefore $O_B((r+2)(1+n)^{-3/2})$. Multiplying by the largest reciprocal word probability and summing $(r+2)2^{-\lambda r}$ proves (3).

## 2. First crossing and transfer

A slightly more general setup handles finite paths. Suppose $S_t\subset\mathbb Z_{>0}$ for $t\ge0$. For each $t$ delete at most $d$ elements of $S_t$ so that $T$ takes the remainder injectively into $S_{t+1}$. For now take $d\le1$. In the hypothesis of (1) take $S_t=T^t S$, $d=0$. These restrictions of $T$ are injective because the original powers are. For a finite simple segment take the same set at every $t$ and delete the last state each time.

Write $N(n)$ for the supremum, over times and placements, of the count in a half-open interval of length $2^n$. Among the starts in such a window, at most $nd$ fail to follow the retained maps through step $n$, since every partial composition is injective. Among the other starts, words without a crossing cost $O_B(F(n))$ by (3). Indeed two starts with the same word differ by a multiple of $2^n$, by subtracting their affine equations and using $\gcd(2,3)=1$.

Now consider the first $j$ with $D_j<-b_{n,j}$. Put $C_i=2^{D_i}$. Since the last step loses at most one bit and $|b_{n,j}-b_{n,j-1}|\le4$,
$$
-b_{n,j}-5\le D_j<-b_{n,j}.
$$
For fixed $j$ this gives at most five possible $q_j$ and hence at most five possible $C_j$. The affine correction is controlled on **all** earlier prefixes. More explicitly
$$
T^j(x)=C_j(x+R),\qquad R=\sum_{i=0}^{j-1}\frac{u_i}{3 C_i},
\qquad 0\le R\le n\,2^B(1+n)^4/3.
$$
For $n$ sufficiently large depending on $B$, this upper bound is below $2^n$. For each of the possible coefficients the images of $[a,a+2^n)$ are contained in the single interval
$$
[C_j a,\ C_j a+2^{n+1-\lfloor b_{n,j}\rfloor}).
$$
This works because the left endpoint uses the **exact** coefficient. The retained composition is injective, so
$$
N(n)\le nd+C_B F(n)+5\sum_{j=1}^n N(n+1-\lfloor b_{n,j}\rfloor). \tag{4}
$$

Take $B=24$. Eventually the smaller indices in (4) are between $n/2$ and $n-1$. Using $\theta>1/2$, we get
$$
\frac{5}{F(n)}\sum_{j=1}^n F(n+1-\lfloor b_{n,j}\rfloor)
\le 10\cdot 2^{3/2}\cdot 2^{-22\theta}
\sum_{h=0}^\infty(1+h)^{-4\theta}<1/2 .
$$
Since $n=O(F(n))$, induction proves $N(n)\ll F(n)$ uniformly. The finitely many small scales use $N(n)\le 2^n$. Rounding $X$ up to a dyadic length proves (1).

More generally, for any fixed $\varepsilon>0$ the same argument gives
$$
|S_t\cap[a,a+X)|\ll_\varepsilon
\frac{X^\theta}{(1+\log X)^{3/2}}+d X^\varepsilon . \tag{5}
$$
For this version replace $4$ in the logarithmic boundary by any fixed $K$ with $K\min(\theta,\varepsilon)>1$. At a first crossing there are at most $\lceil K+1\rceil$ possible coefficients. Choose $B$ large so the recurrence sums contract both $F(n)$ and $2^{\varepsilon n}$. The additive loss $nd$ is absorbed in $O_\varepsilon(d 2^{\varepsilon n})$. No bound on deletions for a predecessor basin is presumed.

## 3. Critical exponent and the ordinary orbit

For $S$ as in (1), dyadic summation gives, uniformly in $a$ and $Y\ge2$,
$$
\sum_{\substack{x\in S\\ |x-a|\ge Y}}
|x-a|^{-\theta}\ll(\log Y)^{-1/2},
\qquad
\sum_{\substack{x\in S\\ |x-a|\ge Y}}\frac1{|x-a|}
\ll \frac{Y^{\theta-1}}{(\log Y)^{3/2}}.
$$
The first estimate also implies convergence with an extra factor $(\log |x-a|)^\delta$ for every $\delta<1/2$. For an escaping trajectory write $m=\min_t x_t$. At any time $k$ the exact identity
$$
x_k=x_0 2^{D_k}\prod_{\substack{i<k\\u_i=1}}(1+1/(3x_i))
$$
now has total log correction $O(m^{\theta-1}(1+\log m)^{-3/2})$. For a cycle the same bound holds over one lap. The constant is uniform. In particular at a future minimum $m$ the coefficient minimum on that tail is attained and is an all-time supercritical restart of the same orbit. Its ordinary value lies in
$$
[m,\ m+O(m^\theta(1+\log m)^{-3/2})].
$$
This follows because $x_k\to\infty$ forces $2^{D_k}\to\infty$, and the minimum coefficient is at most one. There is no elapsed-time bound here.

If $N$ distinct orbit states fit in a real interval, its diameter is $\gg N^{1/\theta}(\log N)^{3/(2\theta)}$ for $N\ge2$, by inversion of (1). These necessary growth conditions allow very sparse escapes.

## 4. Which part of the proof can be sharp?

The exponent and logarithmic factor in (3) cannot be improved just by tightening the boundary to $D_j\ge0$. At weight $q=\lceil pn\rceil$, every length-$n$ circular word has a cut with every partial sum positive, by cutting at the smallest partial sum of the centered increments. Therefore at least $\binom nq/n\gg F(n)$ words qualify. All are realized at depth $n$ by ordinary starts in any full integer interval of length $2^n$ in the positive range, because the map from starts to words is injective there and the cardinalities agree.

This is a lower bound for finite words. The ordinary realizers at different depths can change and they need not be collision-free even at a single depth. Establishing a gain from this extra information is a separate question.

## Provenance and scope

The comparison baseline is [ORBIT_MELLIN §§1–4](https://github.com/GettysburgResearch/collatz/blob/ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a/research/astra-three-routes/pass2/ORBIT_MELLIN.md) and [SC_TAIL_AND_ECHO §§1–2](https://github.com/GettysburgResearch/collatz/blob/ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a/research/astra-three-routes/pass2/SC_TAIL_AND_ECHO.md). The former obtains $O_\beta(X^\beta)$ for $\beta>\theta$ for a forward-invariant injective odd set. The applications also relate to [PR 244, Floor §1](https://github.com/GettysburgResearch/collatz/blob/9f51154366aa4470b9317cca6fe4459f12c99cb0/research/adelic-synthesis-20261216/FLOOR.md). For related translated estimates see [Curry](https://doi.org/10.5281/zenodo.22087163) and [Esm](https://doi.org/10.5281/zenodo.23307433). The latter's [entropy crossing](https://github.com/Esythium/collatz-endpoint-lean/blob/062f233c45ebde62b1f0e8a881d8ea440bf5c4ad/CollatzEndpoint/Entropy.lean) uses $h_2(r)=rL$, a different exponent. No external proof or formal build is being certified or used here. No priority claim is made. The proof above does not exclude divergence, positive cycles or all-time survivors of a fixed floor.
