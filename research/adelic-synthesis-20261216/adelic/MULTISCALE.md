# Simultaneous binary and ternary readings at growing orders

**Proposed elementary theorem.** This extends [Cuts](CUTS.md) from a single first-order reading to one square, nearly unitary matrix with $\exp(\Omega((\log X)^{4/3}))$ rows and columns. It uses actual logarithmic errors on one trajectory. It permits all cuts and unbounded halving counts. The construction is inspired by varying scales and reading several orders in the December 14 manuscript linked in [Windows](WINDOWS.md). The proof below is independent of that preprint. In particular these real Taylor orders are not the Witt jets of that manuscript.

Write $e(z)=\exp(2\pi\mathrm i z)$ and use natural logarithms. Take $X=x_0\to\infty$, $H=\log X$ and $x_i\ge X$ with
$$
 2^{a_i}x_{i+1}=3x_i+1,\qquad T_i=\sum_{h<i}a_h,\qquad
 \beta_i=\log(1+1/(3x_i)).
$$
Fix any $\epsilon>0$. Choose a sufficiently small constant $c>0$ depending only on $\epsilon$ and set
$$
  K=\lfloor cH^{1/3}\rfloor,\qquad n=\left\lfloor H/(4 K\log 3)\right\rfloor .
$$
Only dates $0,\ldots,n$ are used. For **every** cut $0\le j\le n$ there are explicit sets of positive or zero integer frequencies $t$ and integer vectors $v\in\mathbb Z^n$, both of size $D$, such that
$$
 \begin{gathered}
  \log D\gg_\epsilon H^{4/3},\qquad
  t\le\exp(O_\epsilon(H^{4/3})),\qquad \|v\|_\infty\le X^\epsilon,\\
  M[t,v]=D^{-1/2}e\left(t\sum_{i<n}v_i\beta_i\right)
  \quad\text{has all singular values in }[1-X^{-1/2},1+X^{-1/2}].
 \end{gathered}                                                     \tag{1}
$$
The statements hold for all sufficiently large X. A direct rank consequence is that squared error $\delta D$ in Frobenius norm, $0\le\delta<1$ fixed, still requires rank at least $(1-\delta-o(1))D$ over the complex numbers.

## 1. Integral finite differences

Put
$$
  R_i=2^{T_i}x_i/(3^i X)=\exp(\sum_{s<i}\beta_s)=1+r_i/X,
  \qquad r_i=\sum_{s<i}2^{T_s}/3^{s+1}.
$$
Thus $0\le r_i\le n$, $1\le R_i\le e^{n/(3X)}$, and $T_n<2n$ for large X. For every order $1\le k\le K$, use windows $i,\ldots,i+k$, $0\le i\le n-k$, subject to
$$
                T_{i+k}-T_i\le 16k .                             \tag{2}
$$
At most $T_n/16<n/8$ windows at each order fail (2), by summing their lengths in the binary clock. Retain those satisfying (2) and lying either to the left ($i+k\le j$) or the right ($i\ge j$). Fewer than $k$ windows straddle the cut. At least $n/2$ windows remain at each order for all large X.

For a retained window put $A_s=T_{i+s}-T_i$ and $u_s=3^i2^{-T_i}(r_{i+s}-r_i)$ for $0\le s\le k$. For $s<t$,
$$
     u_t-u_s=2^{A_s} C_{i+s,i+t}/3^t
$$
with $C$ as in (1) of [Windows](WINDOWS.md), coprime to six. Let $V_\ell$ be the ordinary positive Vandermonde product over the $u_s$ omitting index $\ell$. Use
$$
 B=3^{\sum_{t=2}^{k}(t-1)t}
      2^{-\sum_{s=0}^{k-2}(k-1-s)A_s},\qquad
 b_\ell=(-1)^{k+\ell} B V_\ell .
$$
All $b_\ell$ are integers. The denominator power of three of any $V_\ell$ is largest on deleting the first point. The numerator power of two is smallest on deleting the last. This follows by sorting the $k$ retained indices: each pair contributes its right index to the former and the clock of its left index to the latter. Also $|b_\ell|\le\exp(O(k^3))$ with an absolute constant, since (2) gives $|u_s|\le k 2^{16k}$.

The signed minors annihilate all polynomials of degree below $k$. On the $k$-th powers of the $r_{i+\ell}$ their value is
$$
 m_{ik}=\sum_\ell b_\ell r_{i+\ell}^{k}
      =(2^{T_i}/3^i)^k B \prod_{s<t}(u_t-u_s).
$$
Hence, for the cut-rescaled moment $w_{ik}=(3^j/2^{T_j})^k m_{ik}$, the exact formula is
$$
 w_{ik}=
  2^{\sum_{s=0}^{k-1}(T_{i+s}-T_j)}
  3^{-\sum_{t=1}^{k}(i+t-j)}
           \prod_{s<t}C_{i+s,i+t}.                              \tag{3}
$$
No other denominators occur.

The physical reading of this window is
$$
      g_{ik}=(-1)^{k+1}k\sum_{\ell=0}^k b_\ell\log R_{i+\ell}.
$$
It is an integral linear combination of the $\beta_s$, supported on $i\le s<i+k$ by the vanishing zeroth moment. Taylor expansion through degree $k$ gives
$$
     X^k g_{ik}=m_{ik}+O(E/X),\qquad |m_{ik}|\le E ,
     \qquad E=\exp(C(K^3+K\log(n+2))) .                           \tag{4}
$$
Here and below an absolute C can be increased. Indeed the remainder per term is at most $(n/X)^{k+1}/(k+1)$. The large values of the individual exponents outside this window do not enter the bound.

## 2. Exact square Fourier blocks even with missing windows

For this cut put $Q=2^{T_j}3^{n-j}$. The left entries of (3) have reduced denominator $2^{b}$ with $b=\sum_{s=0}^{k-1}(T_j-T_{i+s})$, the right entries $3^{b}$ with $b=\sum_{t=1}^{k}(i+t-j)$. They divide $Q^k$. Assign a digit $0\le d_{ik}<p^a$ to each entry, with
$$
 (p,a)=\begin{cases}(2,T_{i+k}-T_i)&\text{left},\\ (3,k)&\text{right} .\end{cases}
$$
Within either prime the integer intervals $(b-a,b]$ are disjoint in $[0,v_p(Q^k)]$: before deleting any windows the successive differences of b are exactly these widths, decreasing on the left and increasing on the right. In particular $b\ge a$. This also follows by telescoping the displayed sums for b.

Select frequencies $f_k\in[0,Q^k)$ by independently prescribing the following residues at each $p=2,3$:
$$
       f_k\equiv\sum_{\text{entries for }p} h_{ik}p^{b-a}
                 \pmod {p^{v_p(Q^k)}},\qquad 0\le h_{ik}<p^a .
$$
There are as many choices $D_k$ as digit vectors at this order, by disjointness and the Chinese remainder theorem. The square normalized matrix with phases
$$
                   e\left(f_k\sum_i d_{ik} w_{ik}\right)
$$
is unitary. For two different columns choose a prime at which they differ and the largest b with a digit difference at that prime. Average over the corresponding $h_{ik}$. Smaller differing denominators divide $p^{b-a}$, larger ones have equal digits and the other prime is unaffected. The remaining character modulo $p^a$ is nontrivial, giving zero. Thus we never need a completeness assumption on the retained windows.

## 3. Mixing orders without multiplying the error by the dimension

Let $D=\prod_{k=1}^K D_k$. Since each retained digit contributes at least $k\log 2$ to the log cardinality,
$$
              \log D\ge (n/2)\log(2)\,K(K+1)/2.
$$
Choose the integer frequency and real phase input
$$
       t=\sum_{k=1}^K f_k x_j^k,\qquad
       v\cdot\beta=\sum_{h=1}^K G_h,\quad
       G_h=\sum_i d_{ih}g_{ih}.
$$
There are $D$ row labels and $D$ column labels. The coefficients of $v$ are bounded by $E$ after increasing C, by (2), and
$$
           Q x_j=3^n X R_j,\qquad
           t\le K(3^n X e^{n/(3X)})^K .
$$

Construct a comparison matrix of the same normalization. Expand the phase as a double sum over $k,h$. Keep each term with $k>h$ unchanged, replace the terms with $k=h$ by $f_k\sum_i d_{ik}w_{ik}$, and drop terms with $k<h$. This comparison is unitary: for two columns take their **first** differing digit layer k. The lower layers agree, so the extra terms involving row variable $f_k$ cancel. Average over $f_k$ using §2. This works for arbitrary phases attached from earlier digit layers to later row layers.

The error in the phase is $\sum_k(f_k/Q^k) z_k(d)$, where
$$
 z_k(d)=Q^k\left(x_j^k\sum_{h\ge k}G_h-\sum_i d_{ik}w_{ik}\right).
$$
By (4), $x_j/X=3^j2^{-T_j}R_j$ and $R_j^k-1=O(kn/X)$, we have
$$
      \sum_k\sup_d |z_k(d)|\le E\,3^{nK}/X                         \tag{5}
$$
after another absolute enlargement of C. For clarity, replacing $g_{ik}$ by $m_{ik}/X^k$ costs $O(Q^k(x_j/X)^k E/X)$ per entry before digit weights. Replacing $R_j^k$ by 1 has the same bound with an extra factor $O(kn)$. Every higher $h>k$ contributes $O(Q^k(x_j/X)^k E/X^{h-k})$. In each case $Q^k(x_j/X)^k=3^{nk}R_j^k$, and all digit sizes, counts and polynomial factors fit in E.

Expand the exponential of the error in all K variables as a product of series. Each nonconstant monomial multiplies the unitary comparison on the left and right by diagonal matrices. As $0\le f_k/Q^k<1$, summing operator norm bounds gives at most
$$
          \exp\left(2\pi\sum_k\sup_d|z_k(d)|\right)-1.
$$
Take c sufficiently small for $E\le X^{\min(1/8,\epsilon)}$ at large X. Since $3^{nK}\le X^{1/4}$, this is below $X^{-1/2}$. This proves (1), and full rank proves that the indicated labels give distinct actual frequencies and coefficient vectors.

## 4. Where the bound spends height

The dimension in (1) is superpolynomial in X. The largest frequencies are also superpolynomial. In particular this does not give more independent observations than the frequency range permits. The construction uses a different high-order integer linear combination for each retained window. Replacing those linear combinations by independent orbit states or charging only the bit length of X to the observations has no justification here. A uniform bound on the rank with these costs included is still needed to turn this into a contradiction.

## Regression checks

Run `python -B check_windows.py` in this directory. The script checks the Smith formula of Windows against small brute-force minors, the filtered moments and mixed digit denominators through all cuts of sample tracks, and the finite character cancellation when the block dimension is small. A constructed 901-bit launch permits a rational Taylor bound on the total perturbation at seven orders, with no floating-point logarithms. The checks illustrate the formulas. The asymptotic estimates above are written arguments.
