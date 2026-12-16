# A nearly unitary matrix at every cut of one odd orbit

**Proposed elementary theorem.** This uses the real logarithmic correction itself. Its first variation is simultaneously a complete binary code looking left and a complete ternary code looking right. No regularity of the word, independent sampling, Collatz density input or preprint assumption is needed. Logarithms are natural unless a base is displayed.

## 1. The matrices

Let $2^{a_i}x_{i+1}=3x_i+1$ on $n\ge 1$ consecutive departures from positive odd states and put $T_i=\sum_{k<i}a_k$. Assume
$$
  x_i\ge X=x_0\quad(0\le i\le n),\qquad L=\sum_{i<n}\beta_i,\qquad
  \beta_i=\log(1+1/(3x_i)).
$$
In particular $L\le n/(3X)$. Up to choice of logarithm base, $\beta_i$ is exactly the error in the rotation of $\{\log_2 x_i\}$ by $\log_2 3$. Every least positive failure would meet this floor condition at all lengths. Escaping orbits have arbitrarily large starts with this condition by taking successive minima of infinite tails.

Choose **any** cut $0\le j\le n$. Put
$$
 m_{ij}=\begin{cases} 2^{a_i} & i<j,\\3&i\ge j,\end{cases}
 \quad Q_j=\prod_i m_{ij}=2^{T_j}3^{n-j}.
$$
For $k=0,\ldots,Q_j-1$ and digit vectors $0\le d_i<m_{ij}$ define
$$
 M_j[k,d]=Q_j^{-1/2}\exp\left(2\pi\mathrm i k x_j\sum_{i<n}d_i\beta_i\right).
$$
The matrix has $n$ digit indices and one frequency index. For each frequency its entries factor over the digits.

**Claim.** Every singular value of every $M_j$ differs from one by at most
$$
         \eta=\exp\left(2\pi n3^n e^L(e^L-1)\right)-1.            \tag{1}
$$
In particular if $n^2 3^n=o(X)$ all matrices have condition number $1+o(1)$ uniformly. At any cut with $\eta<1$, a matrix of rank $r$ has squared Frobenius approximation error at least $(Q_j-r)(1-\eta)^2$. This follows by testing on an orthonormal basis of its kernel.

## 2. Local computation

Set
$$
 w_{ij}=\frac{2^{T_i-T_j}}{3^{i+1-j}},\qquad
 Q_j w_{ij}=2^{T_i}3^{n-1-i}.
$$
Modulo $2^{T_j}$ the columns with $i\ge j$ disappear. In a nonzero digit difference choose the first differing position before the cut. Its coefficient difference is nonzero of absolute value below $2^{a_i}$, so that term has 2-adic valuation less than $T_{i+1}$ and all later ones are divisible by $2^{T_{i+1}}$. Modulo $3^{n-j}$ the columns with $i<j$ disappear. At the last differing position after or at the cut the digit difference is a 3-adic unit, so the same argument in reverse applies. Consequently
$$
       d\longmapsto Q_j\sum_i d_iw_{ij}\pmod {Q_j}
$$
is a bijection. Replacing $x_j\beta_i$ by $w_{ij}$ therefore gives a column permutation $U_j$ of the normalized discrete Fourier matrix. This includes both end cuts.

## 3. The real comparison

Let $L_i=\sum_{k<i}\beta_k$. The orbit identities imply
$$
 x_i=X3^i2^{-T_i}e^{L_i},\qquad
 \frac{x_j\beta_i}{w_{ij}}
    =e^{L_j-L_i}\,3x_i\beta_i\in [e^{-L},e^L].
$$
The inclusion uses $e^{-\beta_i}\le3x_i\beta_i\le1$ and $L_i+\beta_i\le L$. Moreover $2^{T_i}\le 3^i e^L$ at **every** index by the floor. For $i<j$,
$$
    Q_j d_iw_{ij} <2^{T_{i+1}}3^{n-1-i}\le 3^n e^L .
$$
For $i\ge j$ use $d_i\le2$ and $2^{T_i}\le 3^ie^L$ to get the same bound. This is where large individual divisions are absorbed. Thus
$$
  |b_d|=\left|Q_j\sum_i d_i(x_j\beta_i-w_{ij})\right|
      \le n3^n e^L(e^L-1).
$$
Entrywise closeness alone would lose a factor $\sqrt{Q_j}$ in operator norm. Instead expand the perturbation in a series of diagonal multipliers:
$$
 M_j-U_j=\sum_{s\ge1}\frac{(2\pi\mathrm i)^s}{s!}
     \operatorname{diag}((k/Q_j)^s) U_j\operatorname{diag}(b_d^s).
$$
The operator norm is bounded by (1) by summing the norm series. This proves the claim.

## 4. Auxiliary primes carry almost the full label entropy

Write $r$ for the rank over $\mathbb Q$ of the matrix $(v_p(x_i))_{p>3,0\le i\le n}$. This is the multiplicative rank of the states modulo powers of two and three. For $n\to\infty$, $n^2 3^n=o(X)$,
$$
         r\ \ge\ \frac{n\log 3-O(\log n)}{\log(1+O(n\log X))}.
                                                                    \tag{2}
$$
Indeed at $j=0$ all $3^n$ rational numbers
$$
                   R_d=\prod_{i<n}(2^{a_i}x_{i+1}/(3x_i))^{d_i},
                   \qquad d_i\in\{0,1,2\},
$$
are distinct by nonsingularity of $M_0$. Only polynomially many pairs $(v_2(R_d),v_3(R_d))$ occur, since $T_n=O(n)$, $x_i$ for $i>0$ is prime to three, and $v_3(x_0)$ has coefficient $-d_0$ with only three choices. Remaining valuation vectors lie in a space of rank at most $r$, hence projection onto some $r$ coordinates is injective there. Each such coordinate is an integer of absolute value $O(n\log X)$ by $x_i\le X3^i e^L$. Unique factorization gives (2).

For $n=\lfloor\log_3 X-3\log_3\log X\rfloor$ this already gives $(1/2-o(1))\log X/\log\log X$. In particular a putative second cycle of minimum $X$ or the forward trajectory of a least failure must supply this many independent auxiliary prime directions **within its first $n$ odd steps**. No date deletion is used.

The calculation does not bound this rank from above. In particular a single large integer can lead to many multiplicatively independent iterates despite its short description. A contradiction requires an independent arithmetic upper bound or a way to preserve the near-isometry far past the present scale.
