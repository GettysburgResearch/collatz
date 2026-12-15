# The full approximate point spectrum of the shortcut weights

**PROPOSED written theorem.** For the positive ordinary shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$, let
$$
 V_s f(x)=(3^e/2)^s f(Tx)
             \quad\text{on }\ell^p,\qquad 1\le p<\infty,\quad ps>1.
$$
Use the full positive integers and counting measure. The approximate point spectrum consists of the $\lambda$ for which unit vectors can have $\|V_s f-\lambda f\|_p$ arbitrarily small. This concerns **right** vectors.

Put $a=2^{-s}$, $b=(3/2)^s$ and $U=\mathbb Z_3^\times$. On continuous functions of this compact unit space form the finite-branch operator
$$
        L g(y)=a^p g(2y)
          + b^p\mathbf1_{\{y\equiv2\bmod3,\ (2y-1)/3\in U\}}
                                                    g((2y-1)/3).
$$
Only allowed terms are evaluated. Define
$$
          m_n=\min_{y\in U}L^n\mathbf1(y),\qquad
          \beta=\sup_{n\ge1}m_n^{1/(pn)}.
$$
Each minimum is a finite calculation on residues modulo $3^{n+1}$. Then
$$
 \boxed{\displaystyle
       \sigma_{\mathrm{ap}}(V_s)=
       \{|\lambda|=a\}\ \cup\
       \{\beta\le|\lambda|\le b\},\qquad
                  a\,3^{s/4}\le\beta\le1 .}                         \tag{1}
$$

Every permitted parameter has finitely supported witnesses arbitrarily far out, also after any fixed finite killing. They can be nonnegative at every positive parameter. In particular a **whole interval** inside the spectral disk has no right approximate eigenvectors while the outer annulus has them. This is stronger than the disk computation or a dual approximate vector. With the additional prescribed-composition input, [INNER](../coordinator/INNER.md) evaluates $\beta$ in closed form.

## 1. The two integer sets and the missing radii

Split the integer sites into $U_0=\{x\ge1:3\nmid x\}$ and $M=\{3,6,9,\ldots\}$. Since $T$ maps $U_0$ into itself, the block operator in that order is
$$
                      V_s=\begin{pmatrix}W&0\\ D&S\end{pmatrix}.
$$
Here $W$ is the weighted shortcut on $U_0$, $D$ is bounded, and $S$ on $M$ is a direct sum of forward unilateral shifts of weight $a$. Indeed on $M$ the even rows read the halved index, whereas the odd rows of $V_s$ read a unit, giving zero in $S$. Thus $S-\lambda I$ is boundedly invertible for $|\lambda|>a$. In that region $V_s-\lambda I$ is bounded below exactly when $W-\lambda I$ is. To see sufficiency, first control the unit component by its residual and then use the inverse on $M$. For necessity extend each test vector $f$ on $U_0$ by $-(S-\lambda I)^{-1}Df$ to cancel the other rows.

For $|\lambda|<a$ the even rows already imply $\|(V_s-\lambda I)f\|_p\ge(a-|\lambda|)\|f\|_p$. At $|\lambda|=a$ use a long finite string of successive doublings of a large odd multiple of three with values in ratio $a/\lambda$. Only its two boundary rows contribute error.

The disjoint columns of $W^n$ give
$$
                    \|W^n f\|_p^p
                      =\sum_{y\in U_0}|f(y)|^p L^n\mathbf1(y).
$$
All inverse choices from an ordinary positive target that satisfy the trit tests are actual positive predecessors. Each relevant residue class also has positive integer representatives. Thus $m_n^{1/p}$ is exactly the minimum output norm on unit vectors. For $r=|\lambda|<\beta$ there is some $n$ with $m_n^{1/p}>r^n$. A sequence of right approximate eigenvectors at $\lambda$ would also work for $W^n$ at $\lambda^n$, impossible by the norm bound. Finally $r>b$ is in the resolvent by [WEYL §5](WEYL.md).

The sequence $m_n$ is supermultiplicative by positivity, so $m_n^{1/(pn)}\to\beta$. For a unit $y$ one can take an odd inverse after $d-1$ even inverses while preserving a unit, with $d\le4$. Indeed among $1,\ldots,4$ there are two choices of $d$ with $2^d y\equiv1\bmod3$. They differ by two and cannot both give one modulo nine. Repeat, filling a final incomplete block by evens. At least $\lfloor n/4\rfloor$ odd inversions can be obtained at every $n$, proving the lower bound on $\beta$. For the upper bound take the ordinary target one. The scaled multiplier of each incoming path at length $n$ starting at $x$ is at most $1/x$ before taking its $s$-th power, by nonnegativity of the affine intercept. Therefore $m_n\le L^n\mathbf1(1)\le\sum_{x\ge1}x^{-ps}$ uniformly.

## 2. A compactness threshold for one incoming tree

For any $r>\beta$ there is a trit unit $z$ with
$$
                   G_r(z)=\sum_{n\ge0} r^{-pn} L^n\mathbf1(z)<\infty. \tag{2}
$$
In fact, put $Q=L/r^p$ and $h_N=\sum_{j=0}^{N-1}Q^j\mathbf1$. If some $h_N$ had minimum greater than $C>1/(1-(\beta/r)^p)$, then
$$
                Q h_N\ge h_N-\mathbf1\ge(1-1/C)h_N .
$$
Iterating and comparing $h_N$ with constants would give $\beta\ge r(1-1/C)^{1/p}>\beta$. Thus the nested compact sets $\{h_N\le C\}$ have nonempty intersection, proving (2). Conversely for $r<\beta$ the series diverges at every unit by the minimum rate. We do not need to decide (2) at equality.

Finiteness propagates to every allowed predecessor of a site by the positive series. In particular $G_r(2^j z)<\infty$ for every $j\ge0$. These points are dense in $U$. Indeed $2$ generates the units modulo $3^\ell$, since its order modulo three is two and $\nu_3(4^{3^k}-1)=k+1$ by cubing and induction. Thus for any $J$ we can choose a unit with finite series that is $-1\bmod3^J$.

## 3. A large test vector with just one terminal defect

Fix $\beta<r=|\lambda|\le b$. Choose $z$ from §2 congruent to $-1\bmod3^{J+1}$. Consider the incoming tree of all legal unit inverse words from $z$, counting words separately. Give the terminal root value one and propagate to each preimage by
$$
        f(\mathrm{child})=\frac{(3^e/2)^s}{\lambda}\,
                                      f(\mathrm{parent}),
$$
with $e$ the inverse branch bit. The sum of the $p$-th powers of absolute values is (2). The first $J$ all-odd inversions are allowed since each such step preserves congruence to $-1$ at one fewer trit, leaving a unit at the final site. These $J+1$ vertices alone give mass at least
$$
                               \sum_{j=0}^J(b/r)^{pj}.
$$

Truncate at depth $N\ge J$ so the next layer has mass below one. Realize all the trit choices through depth $N+1$ from a positive integer in the class of $z$ modulo $3^{N+2}$. Take this integer sufficiently large in its class so all these sites exceed any prescribed floor and are distinct. Indeed different inverse depths give affine formulas with slopes of different binary valuations, so a collision rules out at most one representative. At equal depth determinism precludes different words giving the same integer. One can also ensure the next ordinary image of the root is outside the tree since either forward slope has binary valuation $-1$.

Copy the retained values onto the ordinary sites and put zero elsewhere on $U_0$. For $W-\lambda I$ only the terminal row and first omitted layer contribute. The $p$-th power of the residual is at most $2r^p$, while the mass tends to infinity with $J$. Thus $W$ has right approximate vectors there. Extend to $M$ as in §1. The extension
$$
               \lambda^{-1}\sum_{k\ge0}(S/\lambda)^k D f
$$
can be truncated at finite depth with arbitrarily small norm error, and preserves nonnegativity for positive $\lambda$. It also stays far out. An added odd multiple of three reading a unit $y$ is $(2y-1)/3$, and all further sites are successive doubles. Thus first taking the unit support sufficiently high suffices. Normalize the extended finite vector and let $J$ grow. Finally take parameters decreasing radially to $\beta$ to include that circle by the triangle inequality. This proves (1), with all its asserted support and sign properties.

**Scope.** The minimum in (1) is on the entire compact space. A good trit point at one parameter provides arbitrary **finite** ordinary neighborhoods. It need not have a coherent positive integer realization. At unit modulus a genuine right eigenvector is equivalent to escape by [WEYL §1](WEYL.md). The annulus of approximate vectors exists independently of that open issue.
