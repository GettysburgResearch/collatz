# A one-sided spectral test on the ternary integers

**Proposed theorem with the inputs below.** The operator here acts on locally constant functions of the trits alone. At a single prescribed frequency it detects escapes through its possible point masses. A nonzero trace can be chosen in a continuous family of eigenfunctionals through Haar measure. We compute the sharp growth of their total variation on finite quotient groups, uniformly in the frequency. The atomic and diffuse contributions have different scales.

We use [Record cones (1)–(5) and §§1–6][R], [local progression comparison (1)][P], and [Pair (1)][A], including their stated inputs. The last input enters the sharp growth estimates, not the atom test. Compare [Fibers][F] for invariant measures in a product of two local fields at a larger exponent, and [Floor][D] for the corrected heights on escaping components. A functional on the locally constant tests need not extend to a bounded measure. This distinction is essential here.

## 1. The operator and the test

On the complex vector space of locally constant functions on $\mathbb Z_3$ put
$$
   Lg(y)=\tfrac12 g(2y)+\tfrac32\mathbf1_{y\equiv2\bmod3}
                                              g((2y-1)/3).
$$
The second evaluation is made only on its indicated class. This operator preserves the Haar integral, by the two changes of variable. Write $m$ for Haar probability. A linear functional $N$ is equivalently a consistent array of complex cylinder masses. Put
$$
 N_k(r)=N(\mathbf1_{r+3^k\mathbb Z_3}),\quad
 \|N_k\|_1=\sum_{r=1}^{3^k}|N_k(r)|,\qquad
 A_N(z)=\lim_{k\to\infty}N_k(z)
$$
wherever the last limit exists. Here $N_k(z)$ for a ternary integer uses its residue at that level. We call the limit a point mass. The definition is made directly by cylinders, even for unbounded variation.

Use the shortcut $T x=(3^e x+e)/2$ on positive integers, $e=x\bmod2$. Fix any complex $\lambda$ with $|\lambda|=1,\ \lambda\ne1$. In particular one can use $\lambda=-1$. Then
$$
\boxed{\begin{gathered}
  \text{A positive integer trajectory escapes}\\
  \Longleftrightarrow\\
  \text{There exists }N\text{ with }N(Lg)=\lambda N(g)
                           \text{ for all locally constant }g,\\
  A_N(n)\text{ exists at each positive integer and is nonzero at some such }n,\\
  A_N((2n+1)/2)=0\quad(n=0,1,2,\ldots).
\end{gathered}}                                                     \tag{1}
$$
There is no condition at negative integers or irrational trit addresses. In the forward implication we can impose all the following extra conclusions at once.

* The point masses exist everywhere, and vanish off the positive integers.
* The estimate $\|N_k\|_1=O(k+1)$ holds.
* With each residue represented by $1\le r\le3^k$,
  $$
      N_k(r)=A_N(r)+O_B((1+k)^{-B})\qquad(B>0)                      \tag{2}
  $$
  uniformly in the residue.

The upper bound on variation in (1) is realized with a strictly positive linear leading term by the construction below. We do not establish absence of the indicated functionals.

### Necessity of escape

Test the eigen-equation with the cylinder of a positive integer $x$ at level $k$. This gives
$$
    \lambda N_k(x)=\tfrac12 N_k(x/2)+
                  \tfrac32 N_{k+1}((3x+1)/2).
$$
Exactly one argument on the right is an integer. On passing to the limit the other point mass is zero by hypothesis. Hence
$$
      \lambda A_N(x)=(3^{x\bmod2}/2)\,A_N(Tx).                      \tag{3}
$$
A nonzero point mass propagates forward. At every positive cycle the product of the multipliers is **strictly** below one, since the affine offset around the cycle is positive. Equation (3) forbids reaching any such cycle, so a nonzero integer point mass requires escape.

## 2. All bounded atomic traces and their variation

Write $C$ for an escaping component, consisting of all positive starts whose trajectories meet a chosen escaping trajectory, allowing different dates. Assign integer dates $d(x)$ on it, with one reference date zero and $d(Tx)=d(x)+1$. They are well-defined because the common future has no repeats. On the union of escaping components put
$$
 U(x)=\prod_{i\ge0:\, T^ix\ {\rm odd}}
                    \frac{3 T^i x}{3T^i x+1},\qquad
 P(x)=x/U(x),\qquad
             P(Tx)=(3^{x\bmod2}/2)P(x).
$$
The product is positive by reciprocal packing on a simple path, recalled in §3. In particular $U(T^i x)\to1$.

For arbitrary complex coefficients $b_C$ with $\sup_C|b_C|\le1$, define
$$
    w_\theta(x)=b_C e^{i\theta d(x)}U(x)\quad(x\in C),
       \qquad w_\theta(x)=0\quad\text{otherwise},\qquad
             \lambda=e^{i\theta}.
$$
For each component denote the natural mean of $\mathbf1_C U$ by $u_C$. It exists and is strictly positive by §3. The sums
$$
            D=\sum_C |b_C|u_C,\qquad E=\sum_C b_C u_C
$$
converge absolutely. Write $b=\ln3$ and $\nu=\ln2-b/2$.

There is a family $N_\theta$, continuous and $2\pi$-periodic on each test, with
$$
 \begin{split}
    N_\theta(Lg)&=e^{i\theta} N_\theta(g),\qquad N_0=\nu E\,m,\\
    A_{N_\theta}(x)&=(e^{i\theta}-1)\frac{w_\theta(x)}{x}
                           \quad(x=1,2,\ldots).
 \end{split}                                                       \tag{4}
$$
The additional conclusions of §1 hold uniformly over $\theta,b_C$. For $M=3^k,\ R=\ln M$ the precise estimate is
$$
 \boxed{\displaystyle
      \|(N_\theta)_k\|_1
         = |e^{i\theta}-1| R\,D+\nu |E|
                            +o(1+|e^{i\theta}-1|R).}               \tag{5}
$$
Uniformity here includes the transition $|\theta|\asymp1/R$. For a single component of coefficient one, the limit divided by $\nu u_C$ at $\theta=c/R$ is $1+|c|/\nu$.

The space of integer point-mass arrays in (1), allowing the zero array and requiring $\sup_{x\ge1}x|A_N(x)|<\infty$, is linearly isometric to $\ell^\infty$ of the escaping components for the norm
$$
             |e^{i\theta}-1|^{-1}\sup_{x\ge1}x|A_N(x)|.
$$
Indeed (3) forces the form (4) on each component, by the identity for $P$. The coefficient norm is exact because $U$ approaches one along each such trajectory. Conversely the construction realizes every bounded coefficient array after scalar multiplication. No uniqueness of the whole functional from its atoms is asserted.

## 3. Natural means and dates

We detail the inputs used here. On any finite segment of distinct positive sites the sum of reciprocals is absolutely bounded, uniformly in the segment. This is [Record cones §1][R]. Briefly, among sites at most $Z$ take $l=\lfloor\log_2 Z\rfloor$ future steps. Those with at least $0.60l$ odd steps are power-sparse by the parity bijection and a binomial bound. The others map injectively to sites below $Z/2$ for large $Z$ by the affine formula, apart from the last $l$ positions of the segment. Iteration gives $O(Z^{1-\delta})$ such sites for some $\delta>0$, so dyadic summation suffices.

Use $D_t=22t-35Q_t$, where $Q_t$ counts odd departures. By [Record cones §6][R] a failing component is partitioned by the targets $y$ in it with $D_s(y)\le0$ for all $s\ge1$. The piece $A_y$ consists of the starts reaching $y$ at a strict record $t$, namely $D_t>D_i$ for all $0\le i<t$, including the empty record. We have
$$
 \sum_{\rm targets}1/y<\infty,\qquad
      \#(A_y\cap[1,X])\ll X/y
$$
even for all failing components taken together in the first sum. The strict mass $\Lambda(y)$ of [Flux §2](FLUX.md) is uniformly bounded and positive on units.

On a piece in an escaping component,
$$
       d(x)=d(y)-t,\qquad U(x)=\frac{x}{P(y)}\,3^{Q_t(x)}2^{-t}.
$$
The weighted natural density and the typical date on each fixed piece are
$$
 \begin{split}
    \frac1X\sum_{x\le X,\ x\in A_y} U(x)&\longrightarrow
                                    \frac{\Lambda(y)}{\nu P(y)},\\
    d(x)/\ln X&\longrightarrow -1/\nu
 \end{split}                                                       \tag{6}
$$
where the second assertion means that the exceptional set for any fixed tolerance has size $o(X)$ on the piece. For that assertion use the date window in [Record cones (3)][R], with $y$ fixed. For the weighted mean, use the calculation (11)–(12) there with the additional multiplier $y v/P(y)$ at normalized source coordinate $v=x/(y2^t3^{-Q_t})$. In detail, its functions $g_w(v)=v e^w f(w+\ln v)$ for a fixed compactly supported Lipschitz shape $f$ become $(y/P(y))v g_w(v)$. They have the same bounded test norms and the same bounded strip of $w$ because $v$ lies in a common compact subinterval of $(0,1]$. The calculation replaces the strict limiting mass $\eta_y(1)$ by $(y/P(y))\eta_y(v)=(y/P(y))\Lambda(y)$ in the normalized count. The signed-source bound, finite-shift replacement and strip tail in that proof are unchanged. Approximating intervals and using the uniform upper count yields the first line of (6).

It follows by summable domination that
$$
             u_C=\frac1\nu\sum_{y\ {\rm target\ in}\ C}
                                        \frac{\Lambda(y)}{P(y)}.
$$
Each escaping component has positive density by [Record cones (1),(3)][R] applied to a unit site in it. As $U$ is uniformly bounded below on escapes by reciprocal packing, this gives $u_C>0$. The convergence of means, and the date conclusion with absolute error $o(X)$, hold after summing over all escaping components. In particular they are uniform when the error on each piece is multiplied by any coefficient of modulus at most one. The mean of $|w_\theta|$ is $D$ and the mean of $w_0$ is $E$.

The corresponding means on either parity are the same. For the even part, use $U(2x)=U(x)$ and preservation of components to obtain half of each whole sum asymptotically. Subtract for the odds. We will also use, on either parity and on any fixed-ratio band at $X$, the replacement
$$
         w_\theta(x)=e^{-i\theta\ln X/\nu}w_0(x)+o(1)              \tag{7}
$$
in mean absolute error, whenever $|\theta|\ln X$ stays bounded. This follows from the date assertion of (6).

## 4. The mean-zero transform

For any locally constant $f$ of Haar mean zero put
$$
          J_\theta(f)=\sum_{x\ge1}\frac{w_\theta(x)}x f(x)
$$
in the ordinary increasing order. For $\|f\|_\infty\le1$ of period $M=3^k$ we have the following estimates on the sum over **any subinterval** of $[X,2X)$, also upon restricting to either parity.
$$
 \begin{array}{ll}
   O_B((\ln X)^{-B}) & (M\le X^{c_B},\ \text{some }c_B>0),\\
   o_\epsilon(1)     & (M\le X^{1-\epsilon},\ \epsilon>0\ \text{fixed}).
 \end{array}                                                       \tag{8}
$$
These estimates are uniform in all coefficients and angles, and in the choice of $f$. In particular the series converges locally test by test uniformly in $\theta$, so the result is continuous in $\theta$.

The following exact identity explains why a progression comparison of the **joint** endpoint and grade applies at arbitrary comparison dates $j$,
$$
   X\frac{w_\theta(x)}x
      =X e^{-ij\theta}3^{Q_j(x)}2^{-j}
                                  \frac{w_\theta(T^j x)}{T^j x}.
$$
The right side can be clipped to the closed unit disk as a test of the pair, since its true value already lies there on the interval. For a restriction to parity $e$ first replace $x$ by $u=T x$ and include the factor $e^{-i\theta}3^e/2$ from this first step. Even inputs now form an interval of consecutive integers, odd inputs one class modulo three in a translated interval. Imposing $x\bmod M$ specifies one class of odd modulus $M$ or $3M$, respectively. Choose the truncated pair test on the $u$-interval so it agrees on the relevant class before any trit conditioning.

For the first estimate of (8), partition the transformed interval into blocks of $2^{4H}$ consecutive integers with $H=\lfloor(\log_2 X)/10\rfloor$, and a remainder. Use [local progression comparison (1)][P] after $H$ more steps in each class versus the uniform full block, with $c_B$ small enough for $3M$ to be permitted and at most $2^{2H}$. Class counting costs $O(M2^{-4H})$ relative error and the clipped ends $O(2^{4H}/X)$ overall. The common expectation cancels since the average of $f(x)$ over the $M$ original trit classes is zero.

For the second estimate take $0<\epsilon<1$, set $m'=M$ or $3M$ according to the parity, and partition into full blocks of length
$$
                  m' V,\qquad V=\left\lfloor X^{1-\epsilon/2}/m'\right\rfloor.
$$
The remainder costs $O(X^{-\epsilon/2})$. Here $\ln V\gg_\epsilon\ln X$, the modulus is a power of three bounded by a fixed power of $V$, and we may use any date at least $(\ln m')/\nu+\ln V$. Thus [Pair (1)][A] gives the same comparison with error $o(1)$ on each block. The exact identity permits that date regardless of the physical size of the eventual endpoint. Averaging over classes and blocks proves (8).

For a zero-mean $f$, $Lf$ also has mean zero. Reindexing the sums by the two preimages and using (8) on the clipped parity bands yields
$$
                        J_\theta(Lf)=\lambda J_\theta(f).           \tag{9}
$$
Indeed an even source after reindexing has cutoff $2X$ instead of $X$, and an odd source has cutoff $(2X-1)/3$. The correction to the weight that occurred in [Flux (7)](FLUX.md) is absent because the corrected height has the exact homogeneous multiplier.

## 5. Completing the eigenfunctional

For a general test $g$ write $\bar g=m(g)$ and set
$$
 B_\theta=J_\theta(L1-1),\qquad
 N_\theta(g)=(\lambda-1)J_\theta(g-\bar g)+B_\theta\bar g .          \tag{10}
$$
Then (9) and $m(Lg)=m(g)$ give $N_\theta(Lg)=\lambda N_\theta(g)$, including on constants. The estimate (8) at period three gives $B_\theta=O(1)$. Reindexing a finite sum for $B_\theta$ as in (9) yields, with
$S_\theta(X)=\sum_{x\le X}w_\theta(x)/x$,
$$
\begin{split}
 B_\theta-(\lambda-1)S_\theta(X)
   =\lambda\left(
       \sum_{\substack{X<x\le2X\\ x\ {\rm even}}}\frac{w_\theta(x)}x
       -\sum_{\substack{(2X-1)/3<x\le X\\ x\ {\rm odd}}}
                                    \frac{w_\theta(x)}x
         \right)+O_B((\ln X)^{-B}).
\end{split}                                                       \tag{11}
$$
The right side is bounded uniformly. If $|\theta|\ln X$ stays bounded, it equals
$$
                        \nu E e^{-i\theta\ln X/\nu}+o(1)
$$
by (7), the two parity means and partial summation. In particular $B_0=\nu E$.

Now use $X=M=3^k$ in (11), and set $H_\theta=B_\theta-(\lambda-1)S_\theta(M)$. Let $m_k$ denote the uniform probability on the residues. On this quotient (10) gives
$$
 \begin{split}
       (N_\theta)_k
            &=(\lambda-1)V_{\theta,k}+H_\theta m_k+
                                        (\lambda-1)R_{\theta,k},\\
       V_{\theta,k}(r)&=w_\theta(r)/r\qquad (1\le r\le M).
 \end{split}                                                       \tag{12}
$$
The residual is the centered sum past $M$. We claim
$$
          \|R_{\theta,k}\|_1=o(\ln M),\qquad
          \|R_{\theta,k}\|_\infty\ll_B (1+\ln M)^{-B}.              \tag{13}
$$
For the first estimate it suffices to test against arbitrary functions of modulus at most one, subtracting their mean. Up to $M^{1+\delta}$ the trivial harmonic bound costs at most $2\delta\ln M+O(1)$. From there up to $M^C$ for fixed large $C$ the second estimate of (8) costs $o_{\delta,C}(\ln M)$ after summing doubled intervals. Beyond $M^C$ the first estimate gives an arbitrarily small inverse power of $\ln M$, taking $C$ sufficiently large in terms of that power. Let $\delta\downarrow0$. For the supremum estimate, a single residue past $M$ up to $M^C$ contributes in absolute value at most $O_C(\ln M/M)$, and so does the subtracted mean. Use the same final tail bound. These arguments establish (13).

The second estimate and (12) give (2). At any trit address other than a positive integer the least positive representatives tend to infinity, proving vanishing there. Thus (1) and (4) follow, including the asserted converse construction by taking one component of coefficient one.

## 6. The variation profile

By the means in §3, $\|V_{\theta,k}\|_1=D\ln M+o(\ln M)$. The first two parts of (12) separate to leading order. Indeed on $1\le r\le M^{1-\delta}$ the Haar part has norm $O(M^{-\delta})$, while on the remaining residues the first part has norm at most $|\lambda-1|(\delta\ln M+O(1))$. Using (13) and then letting $\delta\downarrow0$ gives
$$
       \|(N_\theta)_k\|_1=|\lambda-1|D\ln M+|H_\theta|
                                  +o(1+|\lambda-1|\ln M).
$$
When $|\lambda-1|\ln M$ stays bounded choose $\theta$ in $[-\pi,\pi]$ and use (11) to replace $|H_\theta|$ by $\nu |E|+o(1)$. When that product tends to infinity the bounded term is negligible. This proves (5), including uniformity by subsequences.

For any fixed $p>1$ there is a further sharp estimate, with error faster than every inverse power of the trit depth,
$$
 \sum_{r=1}^{3^k}|(N_\theta)_k(r)|^p
    =|\lambda-1|^p\sum_{x\ge1}\frac{|w_\theta(x)|^p}{x^p}
                                      +O_{p,B}((1+k)^{-B}).        \tag{14}
$$
Indeed the residual after removing $(\lambda-1)V_{\theta,k}$ has sum norm $O(1+k)$ and supremum norm smaller than any inverse power by (12)–(13). Interpolation gives a bound smaller than any inverse power on its $\ell^p$ norm. The main term has bounded $\ell^p$ norm and the omitted $p$-power tail past $M$ is $O_p(M^{1-p})$.

There is also a transition as $p$ approaches one. For fixed $\alpha\ge0$, put $R=\ln M$ and $p=1+\alpha/R$. Then
$$
 \sum_{r=1}^{M}|(N_\theta)_k(r)|^p
       =|\lambda-1|^p R D\,\frac{1-e^{-\alpha}}{\alpha}
          +e^{-\alpha}\nu|E|+o(1+|\lambda-1|R),                    \tag{15}
$$
using the quotient one at $\alpha=0$. To check this, first use (12) and split at $M^{1-\delta}$ as above. On each part dropping an error vector costs at most a constant times its sum norm by the uniform boundedness of the entries and $1\le p\le2$ for large $M$. The diffuse term gives $|H_\theta|^p M^{1-p}$, as claimed by (11) and the same two cases. For the other term, $u^p-u=O(p-1)$ uniformly on $[0,1]$. Thus replacing $|w_\theta|^p$ by $|w_\theta|$ inside the sum costs $O_\alpha(1)$ before multiplication by $|\lambda-1|^p$. Partial summation using the mean $D$ gives the stated integral on log size, and the bounded error times $|\lambda-1|^p$ is $o(1+|\lambda-1|R)$. This proves (15).

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[F]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/independent/FIBERS.md
[D]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/FLOOR.md
