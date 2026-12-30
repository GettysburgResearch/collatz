# Multiplicity of a typical fixed-weight branch

**Proposed quantitative supplement to [BranchEntropy](BranchEntropy.md).** Counting the number of affine forms does not address whether most binary prefixes use just a small part of that set. Here we choose a uniform prefix with a prescribed odd count and count the other prefixes giving the same form. This is an entropy calculation for finite trajectories only. The proof below includes a quantitative version of the elementary two-digit argument.

## 1. Statement

Use $T(2x)=x$, $T(2x+1)=3x+2$ and write $S_k$ for the number of odd departures in $k$ steps. Pick $r$ uniformly in $0\le r<2^k$ subject to $S_k(r)=j$. Define
$$
 Y=T^k(r),\qquad
 M=\#\{0\le s<2^k:S_k(s)=j,\ T^k(s)=Y\}.
$$
With $p=j/k$ in any compact subinterval of $(0,1)$ and $\gamma=\log_2 3$, one has
$$
 \mathbb E\left|\frac{\log_2 M}{k}
       -\big(H_2(p)-\gamma p\big)_+\right|
      \ll \frac{\log\log k}{\log k}.                            \tag{1}
$$
Here $H_2$ denotes binary entropy. If $H_2(p)-\gamma p$ stays bounded below by a positive constant the bound improves to $O(k^{-c})$. If it stays bounded above by a negative constant the bound improves to $O(\exp(-c\sqrt{\log k}))$. The constants may depend on the compact interval and the fixed margin.

For example at $p=1/2$ the typical logarithmic multiplicity per bit is $1-\tfrac12\log_2 3$. At $p=\log_3 2+o(1)$, the slope scale for a long cycle at large height, it is zero. This means subexponential multiplicity at that scale for typical fixed-weight prefixes. A single exceptional prefix, or one specified by a cycle equation, is uncontrolled.

The proof uses the stationary tilted Syracuse law, as in [Leen's entropy result discussed in paper 135][tilt], and reading parity bits backwards as in [paper 423][bridge]. No claim of priority or optimality for the rates is made.

## 2. Quantitative entropy bound for the geometric law

Use base **three** for Shannon entropies in this section. For iid positive geometric variables with $\Pr(G_i=g)=p(1-p)^{g-1}$, put
$$
 S'_i=G_1+\cdots+G_i,\quad
 Y_n=\sum_{i=1}^n3^{i-1}2^{-S'_i},\quad
 X=\lim_nY_n\quad\text{in residues modulo powers of three}.
$$
Write $h=H(G_1)=H_2(p)/(\gamma p)$, $m=\min(1,h)$, $H_j=H(X\bmod3^j)$, $d_j=H_{j+1}-H_j$. Since $X=(1+3X')/2^{G_1}$ with independent copy $X'$, conditioning on $G_1$ shows $d_{j+1}\ge d_j$. Also $H_n\le mn$ by the alphabet and the first $n$ gaps. Thus $d_j\le m$ and $D_n=m-H_n/n$ is nonnegative and nonincreasing.

For $j\ge n$ let $b_j$ be the conditional entropy of digit $j$ of $Y_n$ given its lower digits and $S'_n$. There is a fixed integer $C\ge2$ for which
$$
          \sum_{j=n}^{Cn-1}b_j\ \ge\ n(h-m+D_n)-O(\log n).       \tag{2}
$$
Indeed $S'_n$ has entropy $O(\log n)$ by comparison with a geometric law of the same mean. Given $S'_n=s$, the distinct gap lists have distinct rational translations. They encode length-$s$ parity words of weight $n$, read backwards in blocks of zeros followed by a one. Translation injectivity is proved in [BranchEntropy §2](BranchEntropy.md). Their numerators after multiplying by $2^s$ lie in $[0,2^s3^n)$. For $s\le C_0 n$ they are recovered from their residues modulo $3^{Cn}$ by taking $C$ sufficiently large. The average unrecovered entropy for $s>C_0 n$ is $O(\mathbb E[S'_n1_{S'_n>C_0 n}])$, exponentially small for sufficiently large $C_0$ by the uniform exponential moment. Subtract $H_n$ for the first $n$ digits. This proves (2), uniformly on the given compact interval.

### An entropy gain on nine residues

Put $F(u)=u/\log(e/u)$ on $0<u\le1$, $F(0)=0$, using natural logarithms. It is increasing and convex. For independent variables $A,B$ on $\mathbb Z/9$,
$$
 H(A+B)-H(A)\ \ge\ c\,[1-H(A\mid A\bmod3)]\,F(H(B\bmod3)).    \tag{3}
$$
To check this, denote the probability vector of $A$ by $P$ and translation by $R_b$. Strong concavity of $-x\log_3 x$ on $[0,1]$ bounds the gain below by a constant times
$\mathbb E\|R_B P-R_{B'}P\|_2^2$ with $B'$ an independent copy. A difference nonzero modulo three generates the cyclic group of order nine. Hence for each such difference the squared norm is bounded below by a constant times $\|P-\mathbf u\|_2^2$ for uniform $\mathbf u$. This follows by compactness of the unit sphere of zero-sum vectors, since its only translation-invariant vector under a generator would be zero. The last norm squared bounds $2-H(A)$ below up to a constant by $\log x\le x-1$, and $2-H(A)\ge1-H(A\mid A\bmod3)$.

The probability of a difference nonzero modulo three is at least $t=1-\max_b\Pr(B\equiv b\pmod3)$. The entropy $u=H(B\bmod3)$ is at most a constant times $t\log(e/t)$ by separating the most likely residue. Thus $F(u)\ll t$. For example $u\ll\sqrt t$ first gives $\log(e/t)\ll\log(e/u)$, then use the original bound on $u$. This proves (3).

### A recurrence

Condition $X=Y_n+3^n2^{-S'_n}X'$ on $S'_n$ and the lower $j$ digits of both summands, $j\ge n$. The next two digits give a cyclic addition modulo nine with known carry, as in [BranchEntropy §3](BranchEntropy.md). Use (3) with $A$ the two digits of the second summand. For each fixed $S'_n$ the lower digits of the summands are independent. The unit $2^{-S'_n}$ preserves digit entropies averaged over lower residues. The mean of $H(A\mid A\bmod3)$ at that fixed $S'_n$ is thus $d_{j-n+1}$. Jensen's inequality on the other summand gives
$$
 d_j+d_{j+1}-d_{j-n}-d_{j-n+1}
        \ \ge\ c(1-d_{j-n+1}) F(b_j).
$$
Average over $n\le j<Cn$. The left side is at most $2(d_{Cn}-H_n/n)$ by monotonicity of the increments, hence at most $4(D_n-D_{2Cn})$ by comparing the first and second halves of $H_{2Cn}$. If $D_n\ge C_1\log n/n$ for a sufficiently large constant, (2) and Jensen give
$$
 D_n-D_{2Cn}\ \ge\ c'(1-m+D_n)
          F\big(\min(1,h-m+D_n)\big).                             \tag{4}
$$
Indeed, if $1-d_{Cn}\ge(1-m+D_n)/2$ use the averaged lower bound and $F(\lambda x)\gg_\lambda F(x)$ for fixed $0<\lambda<1$. Otherwise $d_{Cn}-H_n/n>(1-m+D_n)/2$ already gives (4).

For completeness, iterate (4) on $n=(2C)^l$. On the last half of the scales up to $l$, either $D_n<C_1\log n/n$ somewhere, in which case monotonicity gives an exponentially small final bound in $l$, or (4) applies throughout. In the second case if the final deficit is below $1/l$ the general bound is immediate. Otherwise each increment of the reciprocal deficit is at least $c/\log(el)$, since the right side of (4) is at least $cD_n^2/\log(e/D_n)$. This yields $D_n\ll\log\log n/\log n$ on all scales by monotonicity. For $h>1$ bounded away from one, (4) gives geometric contraction in $l$. For $h<1$ bounded away, the increment of $\log(e/D_n)$ is at least $c/\log(e/D_n)$, giving growth of its square at least linear in $l$. These are the two improvements asserted in §1.

## 3. Passing to exactly $j$ odd steps

Write $E(k,j)$ for the entropy in bits of the fixed-weight endpoint. In a length-$b$ iid Bernoulli-$p$ word let $J$ be the weight. Read the bits backwards to form geometric gaps, using an independent extension if necessary. If $J\ge n=\lfloor pb-b^{2/3}\rfloor$, the endpoint determines $X\bmod3^n$ by the translation formula in [BranchEntropy §2](BranchEntropy.md). The recovery can use $J$ too. Hence
$$
  \mathbb E E(b,J)\ge \gamma H_n -\log_2(b+1)
                  -\gamma n\Pr(J<n).
$$
The tail probability is $\le\exp(-2b^{1/3})$. Thus the per-bit mean is at least $\min(H_2(p),\gamma p)$ less the error of §2 and $O(b^{-1/3})$.

Now take the uniform length-$k$ word of weight $j$. Split it into blocks of length $b=\lfloor k^{1/3}\rfloor$ and a possible remainder. Condition on all block weights. The blocks are then independent uniform fixed-weight words. The entropy of the final endpoint is at least the sum of the corresponding block entropies. To see this, concatenate two independent blocks of known weights. The low ternary digits through the second weight give the second endpoint. Conditioning the higher digits further on the full second word leaves exactly the entropy of the first endpoint, since the remaining multiplier is a ternary unit. Iterate and drop the remainder.

The law of each block weight before conditioning is hypergeometric, at total variation distance at most $b(b-1)/(2k)$ from the binomial law by coupling sampling with and without replacement. As each block contributes at most $b$ bits, we obtain $E(k,j)\ge k\min(H_2(p),\gamma p)$ less $k$ times the claimed errors, decreasing the constant $c$ if necessary.

Finally set $M_0=\min\{\log_2\binom{k}{j},\gamma j\}$ and let $I=-\log_2\Pr(Y)$ be the realised information of the endpoint. Since the support has size at most $2^{M_0}$, $\Pr(I>M_0+t)\le2^{-t}$. Thus $\mathbb E|I-M_0|\le M_0-E(k,j)+2/\log 2$. Substituting $\log_2 M=\log_2\binom{k}{j}-I$ and the binomial entropy estimate proves (1).

[tilt]: https://rstation.ai/problems/collatz/papers/135
[bridge]: https://rstation.ai/problems/collatz/papers/423
