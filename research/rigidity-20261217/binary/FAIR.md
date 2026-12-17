# Half-height independence forces a fair parity component

This is a proposed, ineffective obstruction for actual positive orbits. It uses the classical rational Subspace Theorem at the places $2,3,\infty$. In particular it does not rely on a conjectural estimate for how a progression intersects a parity set.

Fix a nonzero odd integer $c$. The shortcut sends $x$ to $(3^e x+ce)/2$, $e=x\bmod 2$. All trajectories considered below have positive integer heights. Put $H=\log_2 s$, $m=\lfloor H/2\rfloor$, $P=2^m$. Consider paths of $p$ distinct states, or primitive cycles of shortcut period $p$, with
$$
             s\le x_i\le s^{1+o(1)},\qquad
             \log_2 p/H\to d>0,\qquad s\to\infty .
$$
Take a uniform date $I$ and write
$$
 B=e_{I-m:I},\qquad A=e_{I:I+m},\qquad C=e_{I+m:I+2m}.
$$
Intervals are half open. For paths sample only dates with all indicated observations available, discarding at most $3m+1$ endpoints. The finite windows of parities viewed from the uniform date have subsequential shift-invariant limiting laws $\mu$ on the binary shift. Denote the fair product measure on that shift by $\nu$. Information and entropy are in bits.

**Theorem.** If $I(A;B)=o(H)$, then every such limit satisfies
$$
                             \mu\ge d\nu.                          \tag{1}
$$
Thus one of the following has to occur along any sequence with a limiting law $\mu$.

* The mutual information of consecutive half-height words is $\gg H$.
* The stationary law has a fair Bernoulli component of mass at least $d$. In particular $d\le 2-2/\log_2 3=0.73814\ldots$.

In a fixed spread $x_i\in[s,Ds]$ only the first alternative is possible. The same holds if a fixed binary word occurs at frequency tending to zero, or if the limiting parity law is ergodic. For example, the word of $L$ consecutive zeros is forbidden in fixed spread once $2^L>D$. Neither alternative has been excluded in the general moderate-spread case.

## 1. What the half-height words determine

Put $X=x_I$ and $\gamma=\log_2 3$. A shortcut block $w=(e_t)_{0\le t<k}$ of grade $q=\sum e_t$ gives
$$
 2^k x_{i+k}=3^q x_i+cD_w,\qquad
 D_w=\sum_{0\le t<k} e_t2^t3^{\sum_{t<j<k}e_j}.
$$
The product of the height ratios shows $\gamma q=k+o(H)$ uniformly on all blocks of length $k\le 3H$, since $\log_2(1+c/(3x_i))=O_c(1/s)$ for each odd departure. In particular $0\le D_w\le 2^{k+o(H)}$, by the same estimate on each suffix. A word of length $k$ and the input modulo $2^k$ determine each other. Indeed the congruence for $x_i$ is unique given the word, and the forward rule gives the reverse determination with one bit less precision at each step.

The length-$2m$ word $BA$ determines the starting height modulo $P^2$. Each class contains at most $2^{o(H)}$ available heights, all distinct. Thus $H(BA)=dH+o(H)$. The entropy of an $m$-block is independent of its position up to $o(H)$ since moving the sampling interval by $O(m)$ affects a proportion $O(m/p)$ of dates. Hence under the independence hypothesis
$$
                 H(A)=H(B)+o(H)=H(C)+o(H)=dm+o(H).                \tag{2}
$$

In fact, along any converging subsequence the normalized window entropy $h(u)=\lim H(e_{I:I+\lfloor uH\rfloor})/H$ is concave on $0\le u\le 1$ by stationarity and submodularity. One may use the cyclically wrapped list of parities even for paths, as its endpoint cost is $o(H)$. Thus half-height independence is equivalent to $h(u)=du$ on that whole segment.

## 2. Addition of two nearly independent integers

Reveal the grades of the two input words $B,A$ as side information $J$ of entropy $O(\log H)$. Put $Q=3^{\sum B}$, $R=3^{\sum A}$, so $Q,R=P^{1+o(1)}$. Write, uniquely,
$$
                   X=Qa+Pb,\qquad 0\le a<P .
$$
Here $|b|\le P^{1+o(1)}$. Given the grades, $a$ and $A$ determine each other. Also $Pb\equiv X\pmod Q$ and $PX\equiv cD_B\pmod Q$. Therefore $B$ determines $b$ up to $2^{o(H)}$ possibilities. These estimates give
$$
 I(a;b\mid J)=o(H),\qquad H(a\mid J)=dm+o(H),\qquad H(b\mid J)=dm+o(H).
$$
For the last equality one can use that $(a,b,J)$ determines the distinct height, and $H(b\mid J)\le H(B)+o(H)$.

At the next block boundary the input to $C$ is
$$
                   x_{I+m}=F(a)+Rb,\qquad F(a)=\frac{RQa+cD_A}{P}.  \tag{3}
$$
The integer $F(a)$ is known given $(a,J)$. Reduction of $Rb$ modulo $P$ loses only $o(H)$ bits, since $R$ is odd. We show that reduction of $F(a)$ modulo $P$ also loses only $o(H)$ bits.

For any fixed $\epsilon>0$, two different values of $a$ with the same output residue cannot have nonzero difference $z$ of size at most $P^{1-\epsilon}$ for arbitrarily large $s$. Otherwise some integer $k$ satisfies
$$
                |RQz-P^2 k|\le P^{1+o(1)} .
$$
Use the rational Subspace Theorem on the nonzero integer pairs $(x,y)=(RQz,P^2k)$, with forms $x,x-y$ at infinity and $x,y$ at each of $2,3$. Both coordinates are nonzero for large $s$, with maximum $\le P^{3-\epsilon+o(1)}$ and $|x|\ge P^{2-o(1)}$. The product is at most
$$
     \frac{P^{3-\epsilon+o(1)}P^{1+o(1)}}{RQP^2}
                    \le P^{-\epsilon+o(1)} .
$$
The resulting finitely many rational lines must reduce to $x=y$ since $y/x\to 1$. On that line $P^2\mid z$, impossible. Partitioning $[0,P)$ into intervals of length $P^{1-\epsilon}$ proves the claimed $2^{o(H)}$ multiplicity.

Let $U=F(a)\bmod P$, $V=Rb\bmod P$, $W=(U+V)\bmod P$. Equation (3), (2), and the preceding estimates give
$$
 \begin{split}
 I(U;V\mid J)&=o(H),\\
 H(U\mid J),\ H(V\mid J),\ H(W\mid J)&=dm+o(H)                 \tag{4}
 \end{split}
$$
where the second line applies separately to all three variables. This argument uses the sizes of real intercepts and avoids any assumption of random behavior for the modular multipliers.

## 3. Equality on short blocks of low bits

Fix $L$ and split the binary digits of $U,V,W$ from least significant to most significant into consecutive whole $L$-blocks. Drop the final incomplete block, costing at most $O(L)$ bits in (4). At block $j$ write $U_j,V_j,W_j$ for its digits as residues modulo $2^L$. Set $P_j=(J,U_{<j},V_{<j})$. Conditional on $P_j$, $W_j$ is the modular sum with a fixed carry. The chain rule implies
$$
     \sum_j I(U_j;V_j\mid P_j)\le I(U;V\mid J)=o(m).
$$
It also shows that replacing $H(U_j\mid J,U_{<j})$ by $H(U_j\mid P_j)$ costs $o(m)$ in total, and likewise for $V_j$. For example the first cost is bounded by $I(U;V\mid J)$ on including all of $V$ in the conditioning. Hence the nonnegative quantities
$$
 H(W_j\mid P_j)-H(U_j\mid V_j,P_j),\qquad
 H(W_j\mid P_j)-H(V_j\mid U_j,P_j)
$$
each sum to $o(m)$ by (4), since the sum of the first terms is at most $H(W\mid J)$.

Consequently for a uniform whole block and its realized $P_j$, the conditional law of $W_j$ approaches in mean total variation the set of uniform coset laws of subgroups of $\mathbb Z/2^L$. Indeed all three nonnegative entropy gaps vanish in mean. For their common zero set the two summands are independent, and the sum has the entropy of each. Equality under averaging translated laws makes the first summand invariant by every difference in the support of the second, and conversely. They are uniform on cosets of the same subgroup. Compactness of the finite probability simplex and continuity of entropy give the stated approximation. The mean entropy of the approximating uniform laws is $dL+o(1)$ as $s\to\infty$ with $L$ fixed.

A coset fixes some initial number of low bits and leaves its remaining $k$ high bits fair and independent. The shortcut coding of $C$ is a bijection on every prefix of the binary input $W$, with each shorter prefix using only the corresponding low bits. Conditional on $P_j$ the preceding input bits are fixed. Hence the approximating law on the $L$ parity bits also has a fixed prefix and a fair suffix of length $k$, where $\mathbb E k=dL+o(1)$.

Fix a binary word of length $r$. Its expected number of occurrences wholly in such a suffix is $2^{-r}(k-r+1)_+$ for that law. Summing over whole blocks, averaging in the original sample, and using stationarity up to boundary costs gives limiting frequency at least $2^{-r}(d-(r-1)/L)$. Taking $L\to\infty$ proves (1) on all cylinders, hence as measures. In particular the mean of the parity under $\mu$ is $1/\gamma$ by the grade estimate, and is at most $d/2+1-d$. This proves the numerical restriction. Shift invariance and extremality give the ergodic assertion since $1/\gamma\ne1/2$.

## 4. Limits of the argument

The conclusion is a necessary alternative. A nonvanishing information rate between neighboring long blocks remains possible. Also, if $1\ll D=s^{o(1)}$, a finite-window limit could mix long contracting stretches with long expanding stretches. There is no step here identifying that limit with a single ergodic component.

The use of moderate spread is explicit. A block of length comparable to $H$ must have near-critical odd frequency, and on such blocks the additive numerator must have size at most $2^{k+o(H)}$. No bound on the size of an individual halving count independent of $H$ is needed.
