# A delayed register forces a large joint correction

**PROPOSED, 20 December 2026.** A constraint on computing a layer of independent Boolean gates in one positive Collatz orbit. It allows arbitrary mixing, including reading all raw inputs at every step, varying odd counts, and a nonlinear encoding of the output. The conclusion concerns *most inputs* to any such encoding, even after subtracting arbitrary separate functions of the two input parties. No simulation of circuit value or convergence claim follows.

The observation in [Records §1](../space/RECORDS.md) is that small upward excursions allow logarithmic-space recomputation from an input and two small counters. We ask which excursions a compiler really has to use. The [isolated-interval lower bound in PR 249](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/DELAY.md) concerns a different hypothesis on when each input can affect a trajectory. No restriction of that kind is used here.

## 1. Interface

Use $T(2a)=a$, $T(2a+1)=3a+2$. A register of $w$ outputs takes independent $w$-bit words $x,y$ and returns the vector of coordinatewise ANDs, written $x\wedge y$. The input is one positive ordinary integer $X=X(x,y)$, with

$$
 X\equiv U(x)+V(y)\pmod{2^{B+R}}.
$$

The two integer functions may be arbitrary. Let $B\ge1$ be the cut date and $R\ge w$. Require an injective map $F:\{0,1\}^w\to\mathbb Z/2^R$ such that

$$
 T^B(X)\equiv F(x\wedge y)\pmod{2^R}. \tag{1}
$$

Equivalently the next $R$ departures encode the output injectively and depend only on that output. Indeed a change by $2^j$ times an odd number leaves the first $j$ branches unchanged and flips the next parity. The map $F$ need not be easy to invert. A result for signed coordinate sums below makes a stronger assumption on $F$ itself, in the **integer residue** representation.

Write $p_i=T^i(X)\bmod 2$, $Q_j=\sum_{i<j}p_i$, and define

$$
 E=T^B(X)-3^{Q_B}2^{-B}X
   =\frac12\sum_{i<B}p_i\frac{3^{Q_B-Q_{i+1}}}{2^{B-i-1}}.
$$

This is the actual nonnegative additive correction as a real number. Let $\|v\|_R$ be distance to the nearest multiple of $2^R$. Choose any list of $L$ pairs of arbitrary real functions $a_j(x),b_j(y)$, fixed before the input. Selection from the list may use the full assignment. Set

$$
 D(x,y)=\min_{j\le L}\|E-a_j(x)-b_j(y)\|_R .
$$

**Theorem.** Suppose $\log_2((B+1)L)=o(w)$. For every fixed $0<\epsilon<1/2$, when the $2w$ bits are independent with fixed probability $p\in(0,1)$ of one,

$$
 \Pr\{D\le 2^{(c-\epsilon)w}\}\le2^{-\Omega_{p,\epsilon}(w)}. \tag{2}
$$

Take $c=h(p^2)$ with $h$ the binary entropy function. This gives $c=0.811278\ldots$ for fair inputs and **$c=1$ for any injective code** when $p=1/\sqrt 2$, which makes the outputs uniform. The proof in §2 uses only elementary conditional expectations and finite Fourier sums.

For fair inputs one can also take **$c=1$** if $F(z)=d_0+\sum_i d_i z_i\pmod{2^R}$ is injective. There is no upper bound on $R$. In particular with only the zero predictor, except on an exponentially small fraction,

$$
 \max_{0\le s\le B}\frac{3^{Q_B-Q_s}}{2^{B-s}}
     >\frac2B 2^{(c-\epsilon)w}.                              \tag{3}
$$

This is an ascent **ending at the cut**, since $E$ is a sum of at most $B$ half-multipliers. The actual height ratio $T^B(X)/T^s(X)$ dominates each corresponding multiplier. Bound (2) further prevents an explanation of the large correction solely by one-party arithmetic or a short list of sums of separate terms. It also covers a deterministic two-party exchange of $o(w)$ bits followed by a sum of local answers, by including one predictor per transcript.

## 2. Arbitrary collective encoding at the entropy rate

Write $q=p^2$, $z=x\wedge y$ and $M=2^R$. We prove that for arbitrary real $a,b$ and $0<\epsilon<h(q)$,

$$
 \Pr\{\|F(z)-a(x)-b(y)\|_R\le H\}\le 2^{-\Omega_{p,\epsilon}(w)},
 \qquad H=2^{(h(q)-\epsilon)w}.                             \tag{4}
$$

Here $h(t)=-t\log_2 t-(1-t)\log_2(1-t)$. Smaller radii follow immediately. For each possible value $Q$ of $Q_B$, absorb $3^Q2^{-B}U(x)$ and $3^Q2^{-B}V(y)$ into the two predictors. By the seed congruence and (1), a union bound over $(B+1)L$ choices proves (2). This works without conditioning the input distribution on the count. It also bounds the intersection of prediction success with correctness of (1) for an encoder allowed to fail.

### 2.1. Conditional products have accurate low-degree approximations

For complex functions $u(x),v(y)$ bounded in modulus by one, put $g(z)=\mathbb E[u(x)v(y)\mid z]$. Under the product law of $z$, for **every fixed** $0<\alpha<1/2$ there is a polynomial $P(z)$ of degree at most $\alpha w$ satisfying

$$
             \|g-P\|_1\le 2^{-\Omega_{p,\alpha}(w)}.           \tag{5}
$$

To prove it, condition on $z$. The coordinates remain independent as pairs. Where $z_i=1$ both bits are fixed. Where $z_i=0$ both marginals have probability $a_0=p/(1+p)$ of one. They have correlation $-p$, since the joint probability of two ones vanishes. Use the normalized centered single-bit function $\phi(t)=(t-a_0)/\sqrt{a_0(1-a_0)}$ on these free coordinates.

For $S$ a subset of the coordinates, write $u_S(z_{\bar S})$ for the conditional expectation of $u(x)\prod_{i\in S}\phi(x_i)$ with all $z_i=0$ on $S$ and the other $z_i$ specified. Define $v_S$ likewise. In the orthonormal product bases of the two conditional marginals, unequal subsets have zero cross expectation and equal subsets contribute $(-p)^{|S|}$. Hence

$$
 g(z)=\sum_{S}(-p)^{|S|}\mathbf 1_{z_S=0}
                          u_S(z_{\bar S})v_S(z_{\bar S}).
$$

At fixed $z$, omitting $|S|>r$ costs at most $p^{r+1}$ pointwise by Cauchy–Schwarz and Parseval on the free coordinates.

Each $u_S$ is obtained by first averaging over $x_S$ against the product of the $\phi$'s, giving a function of $x_{\bar S}$ bounded by one by Cauchy–Schwarz, and then conditioning it on $z_{\bar S}$. This latter operation damps the orthonormal degree-$j$ coefficients by $\lambda^j$ where $\lambda=\sqrt{p/(1+p)}<1$. Indeed

$$
 \mathbb E\left[\frac{x_i-p}{\sqrt{p(1-p)}}\mid z_i\right]
       =\lambda\frac{z_i-q}{\sqrt{q(1-q)}}.
$$

Consequently the degree-$d$ truncation of $u_S$ has $L^2$ norm at most one and $L^2$ error at most $\lambda^{d+1}$. The same holds for $v_S$. Replacing the two factors in a term by their truncations costs at most $2\lambda^{d+1}$ in $L^1$ by Cauchy–Schwarz. The indicator is a polynomial of degree $|S|$. The result has degree at most $r+2d$ and error at most

$$
                 p^{r+1}+2\lambda^{d+1}\sum_{j\le r}\binom wj.
$$

Take $d=\lfloor\alpha w/3\rfloor$, $r=\lfloor\gamma w\rfloor$ with $0<\gamma<\alpha/3$ small enough that $h(\gamma)<(\alpha/3)\log_2(1/\lambda)$. The binomial bound in §3 proves (5).

### 2.2. A short frequency test

Take the typical set $A$ where the probability mass $\pi(z)$ of $z$ is at most $2^{-(h(q)-\epsilon/2)w}$. Its complement has probability exponentially small. Indeed $-\log_2\pi(z)$ is a sum of independent bounded variables with mean $h(q)w$, and the lower tail follows by the exponential Markov bound. Explicitly the log moment of each centered negative summand is $O_q(t^2)$ at $t=0$, so sufficiently small fixed positive $t$ gives exponential decay.

Let $N=\lfloor M/(4H)\rfloor$, which grows exponentially. Set

$$
 K(s)=\left|N^{-1}\sum_{a=0}^{N-1}\exp(2\pi i a s/M)\right|^2
     =\sum_{|k|<N}\mu(k)\exp(2\pi i k s/M),\qquad
 \mu(k)=\frac{N-|k|}{N^2}.
$$

For $\|s\|_R\le H$ all phases lie in an arc of length at most $\pi/2$, so $K(s)\ge1/2$. It suffices to bound $\mathbb E[\mathbf1_A(z)K(F(z)-a(x)-b(y))]$. At frequency $k$ the two predictor phases are bounded functions $u_k(x),v_k(y)$ as in (5). The remaining test is

$$
                   f_k(z)=\mathbf1_A(z)e^{2\pi i k F(z)/M}.
$$

Let $\psi_S$ be a product of the normalized centered $z_i$ bits on $S$. By orthogonality over all $M$ frequencies and **injectivity** of $F$,

$$
 \mathbb E_{k\sim\mu}|\mathbb E_z f_k(z)\psi_S(z)|^2
 \le \frac MN \sum_{z\in A}\pi(z)^2 |\psi_S(z)|^2
 \le 8H\,2^{-(h(q)-\epsilon/2)w}.
$$

Indeed the sampled frequencies are distinct modulo $M$ and each weight is at most $1/N$. For each $k$, replace $g_k$ by the polynomial $P_k$ of (5). The cost in the expectation against $f_k$ is exponentially small. Since $\|P_k\|_1\le2$, its coefficient at $S$ is bounded by $2C^{|S|}$ with $C=\max(\sqrt{q/(1-q)},\sqrt{(1-q)/q})$. Summing the preceding second-moment bound after taking square roots gives

$$
 \mathbb E_{k\sim\mu}|\mathbb E_z f_k P_k|
   \le 2\sqrt8\cdot2^{(h(\alpha)+\alpha\log_2 C-\epsilon/4)w}.
$$

Choose $\alpha$ sufficiently small. This proves (4) and the general form of (2).

### 2.3. Meaning of the exponent

The entropy exponent in (4) is sharp for the class of **all** injective maps. For any fixed positive slack, the words $z$ with mass at least $2^{-(h(q)+\epsilon)w}$ have total probability approaching one by the same concentration estimate. Place these words consecutively from residue zero in the code, then assign distinct remaining residues arbitrarily. The zero predictor already reaches this radius on those words. This is sharpness for the matrix approximation problem. It does not realize the code by Collatz.


## 3. Dense sets contain two nearly complementary row masks

Let $S$ have density $\delta>0$ in the $2^w$ by $2^w$ input matrix. For $0<\eta<1/2$ put $h(\eta)=-\eta\log_2\eta-(1-\eta)\log_2(1-\eta)$. If

$$
 2\exp(-\eta^2 w/2)\le\delta/2,                               \tag{6}
$$

there exist rows $x,x'$ at Hamming distance at least $(1-\eta)w$ having at least

$$
                   (\delta/4)2^{w-h(\eta)w}                   \tag{7}
$$

common columns in $S$.

To see this, in a column of row density $\rho\ge\delta/2$, take the set $A$ of its good rows. For uniform $z$ let $f(z)$ be Hamming distance to the bitwise complements of rows in $A$. Deviations from the mean by at least $t>0$ in either specified direction cost at most $\exp(-2t^2/w)$. Indeed on revealing a bit, the two possible conditional means differ by at most one by the Lipschitz property. The centered increment has exponential moment at most $\cosh(u/2)\le e^{u^2/8}$. Multiply these conditional bounds and optimize the exponential Markov bound at $u=4t/w$ with the appropriate sign. As $\Pr(f=0)=\rho$, (6) implies $\mathbb Ef\le\eta w/2$, hence $\Pr(f>\eta w)\le\rho/2$.

Thus at least half the rows in $A$ have a partner in $A$ within $\eta w$ of their complement. Columns of density below $\delta/2$ contain at most half of all entries of $S$. Counting ordered partner pairs with their columns gives at least $\delta 2^{2w}/4$ triples. The number of possible ordered pairs is at most $2^w2^{h(\eta)w}$ by the binomial bound. For the latter, weight each subset of size $r\le\eta w$ by $\eta^r(1-\eta)^{w-r}\ge2^{-h(\eta)w}$ and sum. This proves (7).

## 4. Recovering bits from two rows for fair inputs

Color entries of the event $D\le H$ by their count $Q_B$ and one successful predictor index. Take any one color of density $\delta$, and suppose (6) holds. In this alternative argument use $c=1$ for injective subset sums or $c=1/2$ for arbitrary encodings. Throughout this color, (1) implies

$$
        \|F(x\wedge y)-a(x)-b(y)\|_R\le H,
$$

where the functions have absorbed $3^{Q_B}2^{-B}U(x)$ and $3^{Q_B}2^{-B}V(y)$. The congruence on the seed suffices since every omitted term after scaling is a multiple of $2^R$.

For rows from §3, on their common columns all values of

$$
               F(x\wedge y)-F(x'\wedge y)                       \tag{8}
$$

belong to a fixed circular interval of length $4H$. It contains at most $4H+1$ integer residue classes. Orient the rows so that at least half the differing coordinates have $x_i=1,x'_i=0$. Fix $y$ off these coordinates. The second term in (8) is fixed, and the first term is injective in the remaining bits. For the signed coordinate sum version, fix $y$ only off the entire differing set. Flipping $y_i$ when the coefficient is negative in the formal difference (that is, when $x_i-x'_i=-1$) turns (8) into a translate of an injective subset sum. Thus the number of common columns is at most

$$
              (4H+1)2^{w-c(1-\eta)w}.
$$

Combining this with (6)–(7) gives the explicit finite bound

$$
 \Pr(D\le H)\le 4(B+1)L
 \max\left\{e^{-\eta^2w/2},
       (4H+1)2^{(h(\eta)-c(1-\eta))w}\right\}.                \tag{9}
$$

Choose $\eta$ with $h(\eta)+c\eta<\epsilon/2$ and substitute $H=2^{(c-\epsilon)w}$. This proves (2). The same proof bounds the probability of the *intersection* of successful prediction with correctness of (1) if some inputs are allowed to fail.


## 5. Decoding with unrestricted side information in the residue

The general rate in §2 still applies when the residue at the cut can depend on **all the raw bits** and is only decodable on average, provided the representation is close to the number of bits needed. Keep the separate seed shares, let $p=1/\sqrt2$ and $Z=x\wedge y$ so $Z$ is uniform. Define $Y=T^B(X)\bmod 2^R$, dropping (1) altogether. In this section $H(\cdot\mid\cdot)$ denotes conditional Shannon entropy in bits.

For every fixed $\epsilon>0$ there is $a>0$ such that, under the subexponential budget of §1,

$$
 \Pr\{D\le2^{(1-\epsilon)w}\}
 \le \frac{H(Y\mid Z)+H(Z\mid Y)}{aw}+2^{-\Omega_\epsilon(w)}. \tag{10}
$$

To see this, discard the joint outcomes $(y_0,z_0)$ where either conditional probability of one given the other is below $2^{-aw}$. The probability discarded is at most the entropy term by Markov applied to the two nonnegative conditional surprisals. In the retained set, each label occurs with at most $2^{aw}$ partners. Order the partners arbitrarily for each label and record the two ranks. For fixed ranks the relation is a partial matching, hence a partially defined injective code $F(z_0)=y_0$. Apply §2 to each matching, extending to a full injection when $R\ge w$. If $R<w$ use only its domain, inserting the domain indicator into $f_k$ in §2.2. The square sum can only decrease and $N$ still grows exponentially when $R\ge (1-\epsilon/2)w$. For smaller $R$ the right side of (10) already exceeds one for sufficiently small $a$ since $H(Z\mid Y)\ge w-R$. Take $2a$ smaller than the fixed positive rate in (4), using a smaller $\epsilon$ if needed. The union bound over all ranks, counts and predictors gives (10).

In particular suppose $R\le w+o(w)$ and a decoder of the next $R$ parities gets all but $o(w)$ output bits right in expectation. These parities are equivalent to $Y$. The error vector relative to the decoder has entropy at most $w h(o(1))=o(w)$ by subadditivity and concavity, so $H(Z\mid Y)=o(w)$. Also $H(Y\mid Z)\le R-w+H(Z\mid Y)=o(w)$. Thus (3) with $c=1$ holds with probability tending to one, despite arbitrary leakage, errors and nonlinear decoding. If decoding is exact and $R\le w+o(w)$, the exceptional probability is exponentially small. Indeed at most $2^{R-aw}$ decoded labels can have more than $2^{aw}$ possible residues each, and the labels are uniform. Discard those labels and use the same rank argument.

The length restriction matters here. A sufficiently redundant residue could simply reveal the two raw inputs to a decoder.

**First missing step.** Large upward gains are possible on ordinary launches. We have no construction that combines this much joint information with the exact output-only interface (1) in polynomial time. A one-bit answer, a highly redundant suffix leaking raw bits, or a seed with general joint preprocessing may avoid this interface entirely.
