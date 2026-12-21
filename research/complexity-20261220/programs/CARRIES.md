# Carry energy, low-degree correlation and random erasures

**PROPOSED.** A dimension-free comparison of cyclic additions with single-bit changes removes the logarithmic losses in the passage from binary transition counts to Walsh degree. Combined with [POWER](../feedback/POWER.md) and the sharpening in [INTERVALS](../feedback/INTERVALS.md), this gives polynomial bounds on average sensitivity, low-degree prediction and noise stability of bit-length Collatz parity. The proof allows arbitrary preprocessing of the low bits.

## 1. Two paths for a carry

For a complex function $f$ on the $d$-bit cube, use its ordinary binary indexing modulo $2^d$. For uniform $z$ define
$$
 \begin{split}
 T_i &=\mathbb E |f(z+2^i)-f(z)|^2 ,\\
 I_i &=\mathbb E |f(z\mathbin{\mathrm{xor}}2^i)-f(z)|^2 ,
             \qquad 0\le i<d .
 \end{split}
$$
Put $T_d=0$. We claim
$$
                  \tfrac12\sum_i I_i\le\sum_i T_i\le8\sum_i I_i .     \tag{1}
$$

On bit $i$ equal to zero, adding $2^i$ is a toggle, with conditional squared difference of mean $I_i$ because each undirected toggle edge has one endpoint in each half. This gives the first inequality.

Conditional on bit $i$ equal to one, put $a=2^i$. Use either of two paths with equal probability,
$$
     z\longrightarrow z-a\longrightarrow z+a,\qquad
     z\longrightarrow z+2a\longrightarrow z+a .
$$
Each path consists of a toggle leg and an addition of $2a$, in one order or the other. The toggle leg has mean squared difference $I_i$ in either path, since $z$ and $z+2a$ are each uniform on bit $i$ equal to one. The long leg starts at $z-a$ or $z$ with equal probability, uniform on the whole group. Its mean squared difference is $T_{i+1}$. By $|u+v|^2\le3|u|^2+\tfrac32|v|^2$ for the toggle and long increments, respectively,
$$
  T_i\le\tfrac12 I_i+\tfrac12(3I_i+\tfrac32 T_{i+1})
                        =2I_i+\tfrac34 T_{i+1}.
$$
Summing gives (1), with no truncation of a carry chain.

For normalized cyclic Fourier coefficients $\widehat f(k)$ and the binary transition count $s_d(k)$ including the change against bit $-1$ equal to zero, [CORRELATION §3](CORRELATION.md) gives
$$
  2\sum_k s_d(k)|\widehat f(k)|^2\le\sum_i T_i .
$$
Indeed two differing leading fractional bits of $k2^i/2^d$ give weight at least two to the cyclic squared difference, and the lowest bit is tested by $i=d-1$. For normalized Walsh coefficients $\widetilde f(S)$ on bit subsets $S$, toggling gives $\sum_i I_i=4\sum_S |S|\,|\widetilde f(S)|^2$. Thus
$$
          \sum_k s_d(k)|\widehat f(k)|^2
                    \le16\sum_S |S|\,|\widetilde f(S)|^2 .           \tag{2}
$$

## 2. A comparison for arbitrary predictors

Let $F(X)=(-1)^{T^N(X)}$ on a uniform positive $N$-bit start with leading bit one. Take $p$ low bits $x$, the remaining $j=N-p$ bits $z$ including the leading one, and $d=j+1$. For definiteness take $j=\lceil\sqrt N\rceil$ or $j=N-\lfloor N/2\rfloor$. Let $Y$ be the $j-1$ free high bits. In particular $p\asymp N$ and $d\ge\lfloor\sqrt p\rfloor$.

Use any exponent $\gamma$ in the mean reciprocal transition theorem [POWER (1)](../feedback/POWER.md), for example $1/100$ there or $3/10$ using [INTERVALS](../feedback/INTERVALS.md). Write $\delta=\gamma/2$. On the full $d$-bit cyclic group extend the residual sign as in [CORRELATION §2](CORRELATION.md),
$$
      A_x(z)=(-1)^{T^j(T^p(x)+3^{Q_p(x)} z)} .
$$
The frequency permutation by $3^{Q_p(x)}$, the binomial distribution of $Q_p(x)$ and the binomial interval argument of POWER §5 with $H=\lfloor\sqrt p\rfloor$ give
$$
   \mathbb E_x\sum_{k\ {\rm odd}}
            \frac{|\widehat A_x(k)|^2}{s_d(k)}\ll N^{-\delta}.
                                                                    \tag{3}
$$
Only odd frequencies have mass.

Take **any** real function $P$ of the $N-1$ free input bits, with Walsh coefficients $\widetilde P(S)$. Extend its restriction at $x$ to $B_x(z)$ equal to $P$ on the interval $2^{j-1}\le z<2^j$ and zero outside. This multiplies the original high-bit function by the indicator that the two extra top bits of the $d$-bit word are 01. That indicator has four Walsh coefficients of squared magnitude $1/16$, with total squared mass $1/4$ and first degree moment $1/4$. Therefore
$$
  \mathbb E_x\sum_R |R|\,|\widetilde B_x(R)|^2
       =\tfrac14\sum_S(1+|S\cap Y|)\,|\widetilde P(S)|^2 .             \tag{4}
$$
Indeed restriction to $x$ combines terms with the same high-bit subset. Their squared coefficients add upon averaging over $x$ by orthogonality of the low-bit Walsh characters.

Apply (2) to $B_x$, then weighted Cauchy–Schwarz with (3) and (4) in the identity $\mathbb E FP=4\mathbb E_{x,z}A_x(z)B_x(z)$. We get
$$
      |\mathbb E FP|^2
         \ll N^{-\delta}\sum_S(1+|S\cap Y|)\,|\widetilde P(S)|^2 .    \tag{5}
$$
There is no boundedness, computability or low-degree hypothesis on $P$. In particular take Walsh coefficients $\widetilde P(S)=\widetilde F(S)/(1+|S\cap Y|)$. The same sum then occurs once on the right and squared on the left, proving
$$
        \boxed{\displaystyle
            \sum_S\frac{|\widetilde F(S)|^2}{1+|S\cap Y|}
                          \ll N^{-\delta}.}                         \tag{6}
$$

## 3. Consequences on uniform ordinary inputs

* **Average sensitivity.** The influence of $F$ from $Y$ alone is $\sum_S |S\cap Y|\,|\widetilde F(S)|^2=\Omega(N^\delta)$ by (6) and Cauchy–Schwarz. Thus even the highest $\lceil\sqrt N\rceil-1$ free bits have polynomial total influence. By [Boppana (1997)](https://www.sciencedirect.com/science/article/pii/S0020019097001312), exact depth-$b$ AND/OR circuits with negations, for fixed $b\ge2$, need size at least $\exp(\Omega_b(N^{\delta/(b-1)}))$. Equation (5) also gives this size lower bound at any fixed positive correlation, with the implicit constant depending on the correlation.
* **Low-degree approximation.** The squared mass on $|S\cap Y|\le D$ is $O((D+1)N^{-\delta})$. Equation (5) bounds the correlation of any predictor with squared norm at most one and degree at most $D$ in $Y$ by $O(\sqrt{D+1}\,N^{-\delta/2})$. Its dependence on all other bits is unrestricted. The query argument of [UNIFORM_PROBES](../space/UNIFORM_PROBES.md) therefore gives $\Omega_\epsilon(N^\delta)$ expected bit probes at any fixed advantage $\epsilon>0$, even for quantum algorithms. This many probes to $Y$ are needed even if the remaining bits are given freely, by fixing those bits before applying the polynomial method and averaging as in (4).
* **Random erasures.** Reveal all bits outside $Y$, and independently erase each bit of $Y$ with probability $\eta\in(0,1]$. Reveal which bits were erased. Even an unrestricted predictor of $F$ from this information has advantage at most
$$
                        O\big((\eta N^\delta)^{-1/2}\big).
$$
Indeed, conditional on a fixed revealed set, the optimal real conditional mean of $F$ is its Walsh projection onto subsets of the revealed bits. Its squared norm averaged over erasures is $\sum_S(1-\eta)^{|S\cap Y|}|\widetilde F(S)|^2$. Use $(1-\eta)^k\le1/(\eta(k+1))$ by summing the first $k+1$ terms of the geometric series, then (6). Expected absolute conditional mean is bounded by the square root, and optimal binary advantage is half of it. The same squared-norm sum equals the sign correlation of the start with a second start obtained by resampling each bit of $Y$ independently with probability $\eta$. This is a noise-stability bound on the actual positive input distribution.

For $\gamma=3/10$ the exponents are $\delta=3/20$ in the influence and probe bounds and $\delta/2=3/40$ in the fixed-rate erasure bound. These are consequences for a finite parity prediction, leaving the ultimate fate of a given orbit open.

## Finite checks

[check_carries.py](check_carries.py) verifies the one-step carry inequalities and Walsh energy identity for every function with values in $\{-1,0,1\}$ on cubes of one to three bits. It also checks (4) and the conditional-mean identity for erasures at rate $1/2$ directly on ordinary Collatz starts of three to nine bits, for all splits with nonempty low and free high parts. These checks use exact rational arithmetic. They do not test the asymptotic exponent.
