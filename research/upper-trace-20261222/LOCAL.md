# What one open frequency interval can see

**PROPOSED.** We push [Window](WINDOW.md) toward a signed upper bound. The result is a gap independent of the size or density of the first possible counterexample. It applies on **any** open interval of frequencies inside $(0,1)$. The filter depends on the interval and can have large norm. Proving the upper bound in (3) below on even one such interval remains **OPEN**.

## 1. One filter, a fixed gap, no accuracy rate

Write $e(u)=\exp(2\pi i u)$. Use the coefficients $A_{n,m}$ from Window (2) at $m=k^2$, $n=k^2+k^3$ and $M=2^m$. Choose a smooth, possibly complex function $\chi$ supported in the given interval $I$, with Fourier coefficients $c_l=\int_0^1\chi(t)e(-lt)\,dt$, such that
$$
             |c_0-1|+\sum_{l<0}|c_l|\le1/8.                        \tag{1}
$$
Section 2 constructs this filter without using any Collatz input. Define for integers $j$
$$
          U_j=\lim_{k\to\infty}
              \sum_{h=0}^{M-1}\chi(h/M)e(-jh/M) A_{n,m}(h).
                                                                    \tag{2}
$$
Every limit exists. Take the limits in this order. Write $\operatorname{osc}_\infty a_j=\limsup_{j\to+\infty}a_j-\liminf_{j\to+\infty}a_j$ on bounded real sequences. Then
$$
 \boxed{\quad
 \begin{array}{ll}
 \text{all starts hit 1} &\Longrightarrow U_j\to0 \quad(j\to+\infty),\\
 \text{any positive miss} &\Longrightarrow
                  \operatorname{osc}_\infty\Re U_j\ \ge 7/16 .
 \end{array}\quad}                                                  \tag{3}
$$
In particular any upper bound **strictly below** $7/16$ for this oscillation suffices. This contrasts with the possible exponentially small excess in Window (4). The sum of the squared magnitudes of the coefficients used in (2) tends to zero unconditionally by Window §4, also after multiplication by the fixed filter. This square estimate does not prove (3)'s desired upper bound.

### Derivation

By absolute summability of the $c_l$, Fourier inversion at finite $k$ and the pointwise limit in Window (12),
$$
     U_j=\sum_{l\in\mathbb Z} c_l p(j-l),\qquad
     p(x)=\begin{cases}
             1&x<0,\\
             0&x=0,\\
             (1+\mathbf1_E(x))/2&x>0.
           \end{cases}                                             \tag{4}
$$
The finite conditional proportions are in $[0,1]$, so the exchange of limit and series is dominated. If $E$ is empty, dominated convergence as $j\to+\infty$ gives $\chi(0)/2=0$.

Suppose instead that $b_x=\mathbf1_E(x)$ is nonzero. It cannot be eventually periodic. Indeed if $d$ is its least eventual period, the relation $b_{2x}=b_x$ excludes even $d$ (compare $x$ and $x+d/2$). For odd $d$ the eventual residue table $b$ satisfies $b(2u)=b(u)$ and $b(3u+1)=b(u)$ on every class, using large odd representatives for the latter and removing the factor two. If $3\mid d$, the latter identity makes $d/3$ a period. Otherwise $b(6u+1)=b(u)=b(6u+2)$ makes the table constant. Doubling repeatedly propagates the constant to every positive integer, incompatible with $b_1=0$ and a miss.

For each $d\ge1$, arbitrarily far out there must be two indices $a,b$ with the preceding $d$ bits equal in order, but $b_a=1$ and $b_b=0$. Otherwise the next bit would be determined on the tail by the last $d$ bits, forcing eventual periodicity on a finite state space. Subtract (4) at these indices. The terms $1\le l\le d$ cancel, the $l=0$ term gives $c_0/2$, and the future costs at most $\sum_{l<0}|c_l|/2$. The remaining past costs at most $\sum_{l>d}|c_l|$ even across the boundary at zero. Hence
$$
          \Re(U_a-U_b)\ge 7/16-\sum_{l>d}|c_l|.
$$
Let $d\to\infty$. Neither an external natural-boundary theorem nor a positive-density result is required.

## 2. An explicit construction on arbitrarily short intervals

Choose $t_0$ in the interval and a smooth cutoff $\phi$ supported in $I$ and equal to one in a neighborhood of $t_0$. For $0<r<1$ use
$$
    G(z)=\frac{1+r z}{1-r z}-1,\qquad
    H_K(t)=\exp(K G(e(t-t_0))),\qquad \chi(t)=\phi(t)H_K(t).
$$
The real part of the first fraction on the unit circle is
$(1-r^2)/|1-rz|^2$. Fix $r$ close enough to one that $\Re G\le-1/2$ on the support of $1-\phi$ after rotation. The analytic function defining $H_K$ has constant term 1 and only nonnegative frequencies. The error $(1-\phi)H_K$ and its first two derivatives are uniformly $O_{\phi,r}((1+K)^2 e^{-K/2})$. Two integrations by parts give a bound of the same order on the **sum** of the absolute Fourier coefficients of the error. Sufficiently large fixed $K$ therefore gives (1). The argument permits large positive-index coefficients and makes no uniform bound as $I$ shrinks.

## 3. Recovery and a failed interchange

The entire failure indicator can be read recursively. At any $j\ge1$ subtract from $U_j$ all $l>0$ terms in (4) using already recovered values, and subtract $(1/2)\sum_{l\le0}c_l$. The real part left is at most $1/16$ if $b_j=0$ and at least $7/16$ if $b_j=1$. Thus $1/4$ separates the alternatives given these limiting data. This is not an effective stopping rule for calculating those data.

In fact the following attempt to prove the missing bound gives zero in the wrong order. For the finite sum $U_{k,j}$ inside (2), Parseval gives
$$
       M^{-1}\sum_{j=0}^{M-1}|U_{k,j}|^2
        \le \|\chi\|_\infty^2\sum_{h\ne0}|A_{n,m}(h)|^2
        \ll_\chi 1/k .
$$
Here $h$ ranges over the nonzero residues. The estimate applies to a uniformly chosen modulation over the whole period. It does not give any upper bound tending to zero for the fixed modulation in (2). For example one can construct a filter as in (1) on $I$ and take $j=0$. The past contribution is $\sum_{l>0}c_l=-\sum_{l\le0}c_l$ and the future costs at most $\sum_{l<0}|c_l|$. In fact
$$
               U_0=-c_0+\sum_{l<0} c_l(p(-l)-1),\qquad
               |U_0|\ge 7/8.
$$
This is unconditional even if every positive start hits 1. The zero and negative sites are part of the physical limit, and this particular large value is not a signal of a counterexample.
