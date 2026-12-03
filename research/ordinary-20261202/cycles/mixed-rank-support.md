# A lower bound on the support of mixed rank differences in ordinary cycles

Let a primitive positive ordinary cycle have odd period \(p\), total valuation \(A\), smallest odd state \(m\), and largest odd state \(X\). Write \(A/p=a/q\) in lowest terms. For fixed \(d\ge1\), take any \(d\) lags \(k_1,\ldots,k_d\) with \(q\nmid k_j\). Lags may repeat, grow with the period, and act on different sheets of a noncoprime clock.

At any chronological cut put \(E_i=\sum_{t<i}e_t\), \(u_i=E_i-\lfloor ia/q\rfloor\) and \(B_i=2^{u_i-\min u}\). These positive integer marks measure the cumulative displacement from the uniform division clock. Set \(\rho_i=(ia\bmod q)/q\). For a lag \(k\) with \(h=ka\bmod q\), define
\[
  (D_k V)_i=2^{\lfloor\rho_i+h/q\rfloor}V_{i+k}-V_i
\]
on \(p\)-periodic arrays, and let \(M\) count the nonzero entries of \(D_{k_1}\cdots D_{k_d} B\).

If \(X/m=p^{o(1)}\), for every such choice of lags,
\[
 M \gg_d \frac{\min\{q,(m/p)^{1/d}\}}{\log p},
 \qquad
 M\ge p^{(1/H-1)/d-o(1)},                                      \tag{1}
\]
where \(H\) is binary entropy at \(\log_3 2\), and \(1/H-1>0.0526\). The first estimate has an eventual constant depending only on \(d\) along each such sequence. The onset can depend on the sequence. This includes every fixed physical width and permits arbitrary native valuations and any number of clock sheets.

For the bounded alternative of PR205, \(q=p\) by the existing width-nine clock theorem, and \(p\le2^{13}m^{479/1000}\) by the strip count. In that case (1) gives
\[
 M\gg_d p^{\min\{1,521/(479d)\}}/\log p.
\]
In particular every third mixed difference needs at least a constant times \(p^{521/1437}/\log p\) defects, including differences with coefficients divisible by three. These are necessary conditions. An unrestricted profile can have a positive density of defects. [Width-nine theorem](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/FULL_CIRCUIT_INVERSIONS.md) · [Explicit strip count](../coordinator/BOUNDED_MINIMUM_INTERVAL.md)

## From a short forcing list to a rank interval on every sheet

More generally take a positive rational cycle with common reduced denominator \(c\) prime to six. Let \(x_i\) be its physical odd states, \(F_i=B_i x_i\), \(b_i=\lfloor(i+1)a/q\rfloor-\lfloor ia/q\rfloor\), and \(H_k=I+D_k\). The exact native equation gives
\[
 2^{b_i}F_{i+1}=3F_i+B_i.
\]
Each \(H_k\) is a constant normalization of the \(k\)-th iterate of \(V_i\mapsto2^{b_i}V_{i+1}\), by \(2^{-\lfloor ka/q\rfloor}\). All the operators commute. Write \(U=\prod_jD_{k_j}\), \(P=UB\) and \(K=cUF\). All coefficients of \(K\) are integers and \(2^{b_i}K_{i+1}=3K_i+cP_i\). Also \(H_k^p=2^{ph/q}I\). For \(h>0\), \(H_k-I\) is invertible over the rationals. Thus \(K\ne0\) and \(P\ne0\).

Choose \(L\) to be the least nonnegative integer with \(3^L>3^d c\max_i F_i\). Each \(H_k\) has row norm at most two, so \(|K_i|<3^L\). On \(L\) zero forcings immediately before date \(i\), the homogeneous identity gives \(3^L\mid K_i\), since the other factor is a power of two. Therefore
\[
              \#\{i:K_i\ne0\}\le LM.                             \tag{2}
\]
This permits arbitrary signs, zero entries, and ternary cancellations.

Project all these occupied dates onto the \(q\) reduced ranks \(\rho_iq\). If \(q\ge16dLM\), at least \(G\ge q/(LM)-1\) consecutive circular ranks have \(K=0\) on **every** sheet. Put \(S=\lfloor(G-1)/d\rfloor\), so \(S\ge q/(2dLM)\). Start on the first rank in this interval. For each \(h_j=k_ja\bmod q\), choose \(t_j=\max(1,\lfloor S/h_j\rfloor)\). Then
\[
 (t_j-1)h_j\le S,\qquad S/2\le t_jh_j\le q .
\]
Multiplying \(UF\) by \(\prod_j(I+H_{k_j}+\cdots+H_{k_j}^{t_j-1})\) samples only ranks in the interval, since all sampled displacement sums lie between zero and \(dS\le G-1\). Thus at this one start
\[
                  \prod_j(H_{k_j}^{t_j}-I)F=0.                  \tag{3}
\]
Large strides cost no space in this step because their \(t_j=1\). The sheet on which each sampled coefficient lands can be arbitrary.

## Real size of the amplified difference

Set \(G_i^*=F_0 2^{\rho_i}\). This positive profile is an exact common eigenvector with \(H_kG^*=2^{h/q}G^*\). By multiplying the native steps through date \(i\),
\[
 \log(F_i/G_i^*)=
 \sum_{t<i}\log(1+1/(3x_t))
 -\frac{i}{p}\sum_{t<p}\log(1+1/(3x_t)).
\]
Here and below an unmarked logarithm is natural. The absolute value is at most \(\lambda=\log(2^A/3^p)\le p/(3m)\). Consequently \(|F_i-G_i^*|\le (e^\lambda-1)G_i^*\) uniformly. Apply the positive operators in the expansion of (3) to this pointwise error bound, and divide by the common \(G_i^*\) at the start. This gives
\[
 e^\lambda-1\ge
 \prod_{j=1}^d \frac{2^{t_jh_j/q}-1}{2^{t_jh_j/q}+1}
 \ge (18dLM)^{-d},
\]
using \(2^v-1\ge v\log 2\), \(2^v+1\le3\) for \(0\le v\le1\), and \(\log 2>2/3\). Thus the following finite integer alternative holds even for rational cycles:
\[
 q<16dLM
 \quad\text{or}\quad
 (18dLM)^d(2^A-3^p)\ge3^p.                                      \tag{4}
\]

## Size and entropy in the ordinary case

Suppose \(p\to\infty\) and \(R=X/m=p^{o(1)}\). The odd states are distinct, so \(X\ge2p-1\) and \(\log R=o(\log X)\). Take \(n=\lceil\log_2(2X+2)\rceil\). The first \(n\) shortcut parity bits determine the starting class modulo \(2^n\), by the usual triangular bijection. All \(p\) starting states therefore give different words. Every raw state lies between \(m\) and \(2X\). If a word has \(w\) odd bits, its terminal/start ratio is \(3^w2^{-n}\) times a product between one and \(\exp(n/(3m))\). The ratio is at least \(1/R\). Thus \(w\ge n\log_3 2-o(n)\), since \(m\to\infty\). The entropy estimate for the upper binomial tail yields \(p\le X^{H+o(1)}=m^{H+o(1)}\). In particular \(\lambda=o(1)\) and \(e^\lambda-1\ll p/m\).

The finite irrationality measure for \(\log_2 3\) and the clock product give \(m\ll q^{5.117}\). Use \(0<a/q-\log_2 3\le1/(3m\log 2)\) and the published two-logarithm bound on the **reduced** pair \(a,q\). Hence \(\log X=O(\log p)\) and \(q\ge p^{1/(5.117H)-o(1)}\). Some mark \(B_i\) equals one, so \(\min F_i\le X\). The real profile estimate gives \(\max F_i\le2e^{2\lambda}X\), and now \(L=O_d(\log p)\) since \(c=1\). The two branches of (4) give the first bound in (1). The exponent \(1/(5.117H)>0.205\) exceeds \(1/H-1\), proving its second bound. [Bondareva, Luchin and Salikhov, Theorem 1](https://doi.org/10.22405/2226-8383-2018-19-1-15-25)

The prior sparse-rank recurrence argument treats a fixed macroscopic interval of a polynomial-height array with bounded-term recurrences. The clock-defect and sparse-polynomial estimates give exponential denominator bounds under their own sparse-support or noncancellation hypotheses. The argument above instead uses the integer forced recurrence to locate a shrinking common interval on every sheet. It counts growing lists of mixed-difference defects for arbitrary lags with nonzero reduced displacement. Pure sheet lags have eigenvalue one and are outside this claim. [Prior sparse-rank recurrence](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/SPARSE_RANK_RECURRENCES.md) · [Sparse polynomial denominator bound](rank-boxes.md) · [Exact controls](check_mixed_rank_support.py)

The replay checks 22,975 filters of orders one through three on primitive positive rational cycles. Of these, 1,224 use noncoprime clocks and 17,409 have a nonzero forcing coefficient divisible by three. None of these small native examples has a zero physical difference. Three separate exact rational array controls prescribe sparse differences on two, three and five sheets. They verify the shrinking-interval amplification in a regime the native sample misses. The latter controls are algebraic arrays with unrestricted forcing and supply no cycle evidence.
