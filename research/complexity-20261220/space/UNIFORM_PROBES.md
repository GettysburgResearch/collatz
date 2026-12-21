# Quantum bit probes on uniform inputs

**Proposed corollary, 20 December 2026.** This uses [the sparse dates and cyclic Fourier argument](../programs/CORRELATION.md) for the shortcut map $T(2a)=a$, $T(2a+1)=3a+2$. It complements the [linear worst-case lower bound](IP.md). It uses neither a switch compiler nor a Diophantine approximation theorem.

Let $X$ be uniform on the positive $N$-bit integers, and $F_N(X)=(-1)^{T^N(X)}$. Achieving success probability $1/2+\epsilon$ for **any fixed $\epsilon>0$** requires
$$
               \exp(\Omega(\sqrt{\log N}))
$$
input bit probes even for quantum algorithms. The cost can be measured in expectation over the uniform input and the algorithm's randomness or measurement outcomes. The result concerns access to individual bits. It gives no lower bound on arithmetic after reading them all.

## 1. Correlation with a bounded polynomial

Let $P$ be any real polynomial of degree $D$ on the free $N-1$ input bits, with $|P|\le1$ on their Boolean cube. Using the parameters
$$
  p=\lfloor N/2\rfloor,\quad j=N-p,\quad d=j+1,\quad
  H=\lfloor p^{1/4}\rfloor,\quad
  S=\lfloor2^{\sqrt{\log_2 H}/10}\rfloor ,
$$
we claim
$$
   |\mathbb E_X P(X)F_N(X)|
       \ll \sqrt{(D+1)\log^2(N+1)/S}.                              \tag{1}
$$
Take independent uniform $x\bmod 2^p$ and $z\bmod 2^d$. On the cyclic group of $z$, use $A_x$ of [CORRELATION §2](../programs/CORRELATION.md#2-small-fourier-mass-of-the-true-residual-on-sparse-frequencies). This function is $F_N(x+2^p z)$ on the true interval $2^{j-1}\le z<2^j$, and extends to all $z$ by the same iteration. Its normalized cyclic Fourier mass at frequencies with at most $S$ signed-digit transitions, averaged over $x$, is $O((1+\log p)/S)$ by that note's equation (3).

Define $B_x(z)$ to equal $P(x+2^p z)$ on this interval and zero elsewhere. For each fixed $x$, the mask tests the two highest bits of $z$ for 01. Hence $B_x$ has degree at most $D+2$ as a polynomial in the $d$ bits of $z$, and is everywhere bounded by one. In what follows write $B=B_x$.

Let $I_a=\mathbb E_z|B(z\mathbin{\mathrm{xor}}2^a)-B(z)|^2$. In the Walsh expansion on the bits, a flip multiplies a character containing bit $a$ by $-1$ and leaves the others fixed. Thus
$$
              \sum_{a<d} I_a\le4(D+2)\mathbb E_z|B(z)|^2
                            \le4(D+2).
$$

## 2. Carry chains for real outputs

To add $2^i$ modulo $2^d$, toggle bits from $i$ upward through the first zero, or through the highest bit on overflow. Put $b=\lceil3\log_2(d+1)\rceil$. The probability of more than $b$ toggles is at most $2^{-b}$. On this event the squared total difference is at most four. Otherwise Cauchy–Schwarz bounds it by $b$ times the sum of squared changes at the toggles. At a reached position $a$, the intermediate input equals the original with bits $i,\ldots,a-1$ complemented. This fixed transformation is a permutation on the **full** cube, so dropping the event indicator bounds the expected squared change contributed at $a$ by $I_a$. No conditional uniformity is required. Therefore
$$
 \begin{aligned}
 \sum_{i<d}\mathbb E_z|B(z+2^i)-B(z)|^2
 &\le4d\,2^{-b}+b\sum_{i<d}\sum_{i\le a<\min(d,i+b)} I_a\\
 &\le4d\,2^{-b}+4b^2(D+2).
 \end{aligned}
$$

By cyclic Parseval the weight of frequency $k$ in this sum is $2\sum_{i<d}(1-\cos(2\pi k2^i/2^d))$, at least twice the transition count $s(k)$ used in CORRELATION. Thus the mass of $B_x$ on $s(k)>S$ is $O((D+1)\log^2(N+1)/S)$ uniformly in $x$. Both $A_x$ and $B_x$ have squared norm at most one. Split Parseval at $S$ and apply Cauchy–Schwarz on each part, including the average over $x$. Since $\mathbb E_X P(X)F_N(X)=4\mathbb E_{x,z}A_x(z)B_x(z)$, this proves (1).

## 3. Expected queries

For a query cap $q$ the expected output sign of a classical decision tree has degree at most $q$ and that of a quantum bit-query algorithm has degree at most $2q$ by the [polynomial method](IP.md#5-polynomial-degree-and-arbitrary-probes). Both signs are bounded in expectation by one in magnitude on every input. Average success $1/2+\epsilon$ gives correlation $2\epsilon$. Hence $q+1\gg \epsilon^2 S/\log^2(N+1)$.

For a variable stopping time of mean $Q$, truncate at $\lceil 2Q/\epsilon\rceil$ probes and use an independent fair answer if the algorithm would exceed the cap. By Markov's inequality the lost success probability is at most $\epsilon/2$. A zero mean cannot yield the claimed fixed advantage for large $N$, by (1) at degree zero. Applying the capped result gives the stated conclusion.
