# Extra parity bits with a variable delay

**PROPOSED.** This is a conditional counting estimate for ordinary starts on **the same interval**. It uses [Collision §§1–3](COLLISION.md), including the effective input of [Bugeaud, Theorem 3](https://doi.org/10.1023/A:1015825809661), and the elementary ballot bound in [Critical §1](CRITICAL.md). It allows a delay much shorter than the word and retains the sharp critical polynomial factor. It does not exclude a single exceptional launch.

## 1. A conditional list estimate

Use shortcut time, $L=\log_2 3$, $\alpha=1/L$, $\theta=h_2(\alpha)$, $\lambda=L^{-1}\log_2(\alpha/(1-\alpha))$, and $D_j=Lq_j-j$, where $q_j$ counts odd departures. Write $F(k)=2^{\theta k}/(1+k)^{3/2}$.

Take $1\le p\le k/3$ and set
$$
 t=\lceil\log_2(k/p)\rceil,\quad
 e=16+2\lceil\log_2(t+1)\rceil,\quad Q=2^e,\quad
 \ell=\lfloor p/Q\rfloor,\quad f=\frac1{8Q(e+5)},\quad
 u=f/128,\quad R=u^2p .
$$
Fix $B\ge0$, $H=B+R/512$. Consider any interval of $2^k$ consecutive nonnegative integers. Split each $k$-bit word into prefix, middle and suffix, of lengths $p,n=k-p-\ell,\ell$ and weights $a,d,c$ respectively. For each middle word $w$ and pair of weights $a,c$ choose **any** list of residues modulo $2^p$ of size at most
$$
                 2^{\theta p+up+\lambda(H+D_k)}.                \tag{1}
$$
The data specifying the list determine $D_k$. Count starts with $D_j\ge-H$ for $j\le k$ and $T^k(x)\bmod 2^p$ on their list. Uniformly over the interval and the lists, their number is
$$
              \boxed{\quad \ll_B F(k)\,2^{-R/256}.\quad}         \tag{2}
$$

Two choices clarify the estimate.

* Each residue specifies the next $p$ parity decisions. Taking those with final drift at least $-H-D_k$ satisfies (1) by the Bernoulli bound. Thus (2) applies to $D_j\ge-H$ through time $k+p$, even if the last $p$ decisions are tested **only at their endpoint**.
* Draw a start uniformly among those with $D_j\ge0$ through $k$. There are $\asymp F(k)$ of them by [Critical §§1,4](CRITICAL.md). Given the entire middle word and the two exterior weights, the probability that the observed next parity word has conditional mass greater than $2^{-\theta p-up}$ is $O(2^{-R/256})$. Indeed the set of all such words at each conditioning value has size at most $2^{\theta p+up}$. This is an average exception over the original starts, with no bound asserted at every conditioning value.

Up to absolute constant factors,
$$
 R\asymp\frac{p}{(1+\log(k/p))^4(1+\log(1+\log(k/p)))^2}.
$$
Thus any fixed positive delay fraction up to $1/3$ gives an effective power gain. Even $p=\lceil(\log k)^5\rceil$ gives a factor tending to zero relative to the sharp $F(k)$ term. The constants here sacrifice numerical strength for simple uniformity. The [larger numerical gain in Weaver, paper 93, §8](https://rstation.ai/problems/collatz/papers/93) uses a fixed delay fraction and an ineffective threshold. [Weaver, paper 176 v1, §5.5](https://rstation.ai/problems/collatz/papers/176) handles shorter delays up to a constant times $(\log k)^2/\log\log k$ with sharper dependence on the delay and a related fixed-ratio power estimate. The conditional lists and intermediate scale are the focus here. We do not claim priority for these questions.

## 2. Ballot estimates with a tail

Give the bits independent Bernoulli-$\alpha$ law. A specified word of length $s$ and weight $b$ has reciprocal probability $U(s,b)=2^{\theta s-\lambda(Lb-s)}$. For the centered walk $D$ one has
$$
 \Pr(\min_{i\le s}D_i\ge-A,\ D_s=h)
      \ll\frac{(1+A)(1+A+h)}{(1+s)^{3/2}}                  \tag{3}
$$
for $A\ge0,h\ge-A$. Split into three pieces as in [Critical §1](CRITICAL.md). Forward survival on the first third costs $O((1+A)/\sqrt{1+s})$, reversed negated survival on the last costs $O((1+A+h)/\sqrt{1+s})$, and a specified middle sum costs $O(1/\sqrt{1+s})$.

For $y\ge1$, $p\ge1$ one further has
$$
 \Pr(\min_{i\le p}D_i\ge-A,\ D_p\ge y\sqrt p)
       \ll (1+A)p^{-1/2} 2^{-y^2/128}.                     \tag{4}
$$
Put $i_j=\lfloor p2^{-j}\rfloor$. For some $j\ge0$ with $i_j>0$ we need
$$
 D_{i_j}-D_{i_{j+1}}\ge y\sqrt p\,2^{-j/4}/8,
$$
since $\sum_{j\ge0}2^{-j/4}<8$. Survival through $i_{j+1}$ is independent of this increment, and costs $O((1+A)2^{(j+1)/2}/\sqrt p)$. The increment costs at most $2^{-y^2 2^{j/2}/64}$ by Hoeffding, using $2/(L^2\ln 2)>1$ and $i_j-i_{j+1}\le p2^{-j}$. Summing proves (4).

If $R<1$, (3) summed over $h\ge-H$ with the reciprocal weight proves (2). Assume $R\ge1$, so $p\ge u^{-2}>2Q$. Starts with $D_k>4R$ contribute $\ll_B(1+R)^2 2^{-R}F(k)$ by (3) and $\lambda>1/4$. For the starts with $D_p>up$, condition on the first $p$ bits and use (3) on the remaining $k-p$ with starting allowance $H+D_p$. Sum over $h=D_k\ge-H$, with the geometric weights $2^{-\lambda h}$. The count is at most a constant times
$$
 F(k)2^{\lambda H}\,
 \mathbb E\left[(1+H+D_p)
     {\bf1}_{\{\min_{i\le p}D_i\ge-H,\ D_p>up\}}\right].
$$
Integrating (4) from $y=u\sqrt p=\sqrt R$ bounds the expectation by
$O((1+H)(1+H/\sqrt p+\sqrt R)2^{-R/128})$. Since $\lambda<1/2$ both contributions are $O_B(F(k)2^{-R/256})$. We may therefore assume
$$
         -H\le D_p\le up,\qquad -H\le D_k\le4R .           \tag{5}
$$

## 3. Reading a short suffix through an arbitrary middle

Fix $w,a,c$ as above with $q=a+d+c>\ell$. For each fixed prefix, different suffixes give different endpoints modulo $2^p$. In fact two starts with identical first $k-\ell$ bits differ by $2^{k-\ell}v$ with $0<|v|<2^\ell$. A collision implies
$$
             2^{p+\ell}\mid 3^q v+D,\qquad |D|<3^\ell
$$
by subtraction, where $D$ is the suffix intercept difference. This is [Collision (1)](COLLISION.md) with a changed range of $q$.

For clarity, keep the same $m=8,\mu=6$ substitution and put $b'=(q/\ell+1)/\ln9$. We have $b'\le 2^{t+e+1}$ as $\ell\ge p/(2Q)$. Using $e\le16+2t$,
$$
 \max\{(\ln b'+\ln\ln8+0.64)/\ln8,6\}\le4(t+1).
$$
Thus the bound on $v_2(3^q v+D)$ for the multiplicatively independent case in Collision §2 becomes
$$
 \ell+3+3\cdot46.3\cdot(17/16)^2\cdot16(t+1)^2\ell
       <4096(t+1)^2\ell<p+\ell .
$$
The dependent case gives at most $\ell+3+\log_2(k+\ell)<p+\ell$ by $p>2Q$, $k\le 2^t p$. This proves injectivity. In our application $q>\ell$ follows from $Lq\ge k-H$ for $p$ sufficiently large in terms of $B$. Since $R\le p$, bounded $p$ in terms of $B$ is covered directly by (3).

## 4. Two exterior blocks and the fixed middle

Write $U=U(p,a)$, $W=U(n,d)$, $V=U(\ell,c)$, $D_w=Ld-n$, $D_v=Lc-\ell$ and $\rho=2\sqrt{\alpha(1-\alpha)}$. Fix the middle word $w$ and the two exterior weights. Count collisions of endpoints modulo $2^p$ for words satisfying the first $p$ drift restrictions. The following bound is uniform in $w$.
$$
             UV\,2^{ph_2(f)}
       + 10p\,2^{H+(D_p)_+}\,UV^2\rho^{fp}.              \tag{6}
$$
Indeed the first term of [Collision (4)](COLLISION.md) uses suffix injectivity, just proved. In its second term, fix the two suffixes. If $b=(T^k(x')-T^k(x))/2^p$ and $\Delta B_u,\Delta B_v$ are the prefix and suffix intercept differences, then
$$
 2^{k+p}b=3^q(x'-x)+3^{d+c}\Delta B_u+2^{k-\ell}\Delta B_v .
$$
The middle intercept cancels. Now $b$ is fixed modulo $3^{d+c}$ and $|b|<2\cdot3^q/2^p$, leaving at most $1+4\cdot2^{D_p}$ choices. Each fixes $\Delta B_u$ modulo $3^a$, leaving at most $1+2p2^H/3$ integer choices by the drift restrictions. For each the predictable-flip estimate [Collision (3)](COLLISION.md) gives at most $U\rho^{fp}$ pairs differing in more than $fp$ prefix bits. This proves (6).

The number of admissible middle words of weight $d$ is bounded by
$$
           C_B (1+p)^2 (1+k)^{-3/2} W.                  \tag{7}
$$
Indeed $n\ge k/2$, the initial allowance for the middle is $H+D_p$, and the final allowance is $H+D_k-D_v$. Both are nonnegative for a feasible word and $O_B(1+p)$ by (5), so use (3).

Apply Cauchy–Schwarz with (1) and (6) for each such middle word, then sum using (7). For fixed $a,c,d$, the count divided by $F(k)$ is at most $C_B(1+p)^2$ times the square root of
$$
  2^{up+\lambda H-\lambda D_w+ph_2(f)-\theta\ell}
 +10p\,2^{up+(1+\lambda)H+(D_p)_++\lambda(D_p-D_k)}
                          \rho^{fp}.                      \tag{8}
$$
Here $UVW=2^{\theta k-\lambda D_k}$. In the first exponent use $-D_w\le H+up+0.6\ell$ and $h_2(f)\le f\log_2(\mathrm e/f)\le1/(4Q)$. With $\ell\ge p/Q-1$ and $\theta>0.9$, this is at most $O_B(1)-fp/40$. In the second term use $\rho<2^{-1/20}$, $(D_p)_+\le up$, $D_p-D_k\le up+H$. Including the power of $\rho$, the exponent is at most
$$
          (5/2)up+2H-fp/20\le O_B(1)-fp/40 .
$$
There are $O_B((1+p)^3)$ triples by (5), since $a,c$ each have at most $1+p$ choices and then the range of $D_k$ bounds $d$. Thus the total divided by $F(k)$ is $O_B((1+p)^6 2^{-fp/80})$. As $fp=128\sqrt{Rp}\ge128\sqrt p$ and $R\le fp$, this is $O_B(2^{-R/256})$. Together with the two tails this proves (2).

## Limitation

Even when $R$ grows, the surviving count allowed by (2) is exponential in $k$. The list can depend on the middle word and exterior weights. It cannot be made separately for each exterior word, and an infinite orbit could occupy successive exceptional cells. No independence of overlapping tests is available from this argument.
