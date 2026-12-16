# Lifting a modular recurrence from a single arrival

**PROPOSED theorem.** A local low rank at one large prime divisor of one state would give a forbidden reference description of the entire floor segment. This gives a lower bound for that prime individually. The one external input is the classical fixed-dimensional p-adic Subspace Theorem in [Compression](COMPRESSION.md). The local lifting argument is elementary.

## 1. Statement

Fix $c>1$ and $\eta>0$. Use the shortcut notation of [Compression](COMPRESSION.md), assume $X\to\infty$, $N=\lceil c\log_2 X\rceil$, and $x_t\ge X$ for $0\le t\le N$. Let $p$ be any prime with $\log p\ge\eta N$. Suppose some date $0\le j\le N$ has $p\mid x_j$ or $p\mid 2x_j+1$.

Then for some $\kappa=\kappa(\eta,c)>0$, eventually for every $1\le r\le \kappa\sqrt N$ the Hankel matrix
$$
               (x_{i+s})_{0\le i\le N-r,\ 0\le s\le r}
                                                                    \tag{1}
$$
has column rank $r+1$ modulo $p$. In particular the exact slice rank of the shortcut cube $x_{i+j+k}$ of side $N+1$ in characteristic $p$ is $\gg_{\eta,c}\sqrt N$. The statement does not assume any bound on the orbit beyond this floor or any future behavior. It applies at every sufficiently large future minimum of an escape.

For the slice assertion restrict the two lag legs to $0,\ldots,r$ and the third leg to $0,\ldots,N-r$. For a sum of $r_1+r_2+r_3\le r$ slices, annihilate the first and second singled-out spaces. The products of the corresponding two polynomial spaces span dimension at least $2r+1-r_1-r_2$ by taking successive leading degrees. Their image under the sum-row matrix on the third leg lies in a space of dimension at most $r_3$. Thus even the full $2r+1$ sum rows have rank at most $r$ as in [Rigidity §2](../../RIGIDITY.md). This contradicts (1).

## 2. Extracting a two-sided recurrence in the residue field

Suppose (1) has a kernel. Trim the zero coefficients at both ends of a kernel vector. The remaining relation, of width $d_0+1$ and starting offset $h$, has both ends nonzero and holds at starts $h,\ldots,h+N-r$. It extends the segment on $[h,h+N-r+d_0]$ to a two-sided linear recurrence over $\mathbb F_p$. The zero-order case means this segment is identically zero and we extend by zero. In particular there is a two-sided sequence $y$ agreeing with the actual residues on
$$
                            I=[r,N-r].
$$
Let $d\le d_0\le r$ be its minimal recurrence order. Its minimal monic polynomial has nonzero constant coefficient when $d>0$, since the shift is invertible on its span. For $d>0$ every consecutive $d$-square Hankel matrix in either time direction is invertible. Otherwise a nonzero combination of $d$ successive shifts vanishes at $d$ consecutive dates, hence everywhere by the recurrence in both directions, contradicting minimality.

If $d=0$, all departures with both dates in $I$ are even since they send $0$ to $0$ modulo $p$. This gives the constant zero reference there. Outside $I$ there are two pieces of length $r$, and [Compression §2](COMPRESSION.md) gives a contradiction. Assume $d>0$ below.

## 3. One anchored lift with a single late row

Use a synthetic value $Y_j=0$ if $p\mid x_j$, or $Y_j=-1/2$ if $p\mid2x_j+1$. Extend it in both directions through the actual affine branches of this finite segment over the rationals. Then $Y_t\equiv x_t\pmod p$ and the denominators involve only two and three. Choose $a\in I$ nearest to $j$, so $|a-j|\le r$. Pick a sign $\sigma\in\{1,-1\}$ such that
$$
       a+\sigma t\in I \quad (0\le t\le M),\qquad
                         M=4(r+1)^2.
$$
This is possible for small $\kappa$ and large $N$. Write $z_t=Y_{a+\sigma t}$ for this finite window. Both numerator and denominator of each $z_t$ are bounded by $\exp(O(r+t+1))$. More explicitly each step in either direction uses $(3^u z+u)/2$ or $(2z-u)/3^u$, so each step multiplies a bound on numerator and denominator by at most four.

For each $d\le b\le M-d$ consider the $(d+1)$-square with columns $s=0,\ldots,d$, rows $i=0,\ldots,d-1,b$, and entries $z_{i+s}$. Its determinant vanishes modulo $p$. Clear the denominators **row by row**. All denominators in row $i$ divide $2^{r+i+d+1}3^{r+i+d+1}$. The resulting integer determinant has log absolute value, if nonzero, at most
$$
      O\left( (d+1)\log(d+1)+\sum_{i=0}^{d-1}(r+i+d+1)
                       +r+b+d+1\right)=O(r^2+M).
$$
The implied constant is absolute. Only one row can be late. Take $\kappa$ small enough that this bound is strictly below $\log p$. Every such determinant is zero over $\mathbb Q$.

The first $d$ rows on the first $d$ columns and on the last $d$ columns are invertible modulo $p$ by §2. Thus the rational monic dependence given by the first $d$ rows has nonzero constant coefficient, reduces to the minimal recurrence of $y$ in this direction, and holds on every subsequent available row by the vanishing determinants. It extends $z$ to a two-sided rational sequence. In chronological time call the extension $Z_t$. Both end coefficients of its recurrence are units at $p$ after monic normalization, so the extension is integral at $p$ in both directions and agrees with $y_t$ modulo $p$ **everywhere**.

## 4. Uniformly small periodic references, independently of the period

The sequence
$$
          (2Z_{t+1}-Z_t)(2Z_{t+1}-3Z_t-1)
$$
has shift span of dimension at most $(d+1)(d+2)/2$, by taking the symmetric square with the constant adjoined. It vanishes on all $M$ chronological departures of the lifted window, hence everywhere. By [Continuation §1](../../powers/CONTINUATION.md) there is a periodic choice of branch bits for $Z$ in both directions. For clarity, write $Z$ as an exponential polynomial over $\mathbb C$ and choose $P$ killing the torsion in the group of its bases. Along each progression modulo $P$ the factors lie in a Laurent polynomial ring over the time-polynomial ring. Distinct exponential polynomials with distinct bases are independent, so this is a domain as a ring of sequences. One factor vanishes identically on each progression.

Let $q$ be the number of ones per period and $A=3^q/2^P\ne1$. The full-period affine maps have their unique rational fixed points $b_t$ at each phase. These form a periodic reference following the selected branches. With $S$ the chronological forward shift,
$$
                     b=\frac{S^P-A}{1-A}\, Z .
$$
Its shift span has dimension at most $d$. Its minimal monic polynomial $Q(T)=\sum_{i=0}^e c_iT^i$ divides $T^P-1$ over the rationals, has degree $e\le d$, and has integer coefficients with $\sum|c_i|\le2^e$ by Gauss's lemma and its roots of modulus one.

At any date $t$, write $2^i b_{t+i}=3^{q_i}b_t+C_i$ for the locally selected branches, with $0\le C_i\le3^i-2^i$. The recurrence gives
$$
        b_t\sum_{i=0}^e c_i2^{e-i}3^{q_i}
            =-\sum_{i=0}^e c_i2^{e-i}C_i .
$$
The multiplier of $b_t$ is odd from its last summand. Both integer sums have magnitude at most $6^e$. This includes the zero reference with $Q=1$. In particular
$$
            h(b_t)\le d\log6,\qquad b_t\in\mathbb Z_{(2)}
                                   \quad\text{at every date}.       \tag{2}
$$
This is crucial even if the period is much larger than $N$.

## 5. The actual branch word

On $I$ the reduction of $Z_t$ is $x_t\bmod p$. The selected branches agree with all actual departures between consecutive dates of $I$ except possibly where $2x_t+1\equiv0\pmod p$, since the two affine outputs differ by $(2x_t+1)/2$. Such dates have spacing $\gg\log p$ as in [Branch §1](../../rank/BRANCH.md). In fact if two occur at distance $h\ge1$, then $p$ divides the odd nonzero integer $-3^a+2C+2^h$ obtained from $2^h x_{t+h}=3^a x_t+C$. Its magnitude is at most $3^{h+1}$. Consequently only $O_\eta(1)$ dates are lost.

Split the departure interval at these exceptional dates, treating each as a singleton. On the regular pieces take (2) as the two endpoints. On the discarded ends of length $r$ and on the singletons take the reference $0\mapsto C/2^L$ for the corresponding length $L$. There are boundedly many pieces with total endpoint height $O_\eta(r+1)=o(N)$. This contradicts [Compression (5)](COMPRESSION.md) and proves the theorem.

## Scope

The rank lower bound is individual at exponential-size primes, including every such prime divisor of any state in (1). It leaves smaller primes, errors and arbitrary prime powers unresolved here. No estimate on the supply of exponential-size prime divisors follows. In particular this does not construct the upper rank bound needed to exclude an escape.
