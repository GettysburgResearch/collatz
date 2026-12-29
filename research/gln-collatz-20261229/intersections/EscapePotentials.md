# Two global attempts beyond the occupancy exponent

**Exploratory.** Both routes concern escape and arbitrary heights. The obstruction in §1 is elementary. Section 2 is conditional on the named Collatz research inputs and the continuation it asks for is open.

## 1. Real and ternary distance to a transported negative point

Write $Sy=(3y+1)/2^g$ for the next odd state. A positive function $V$ tending to zero at infinity with $V(Sy)\ge V(y)$ would exclude escape immediately. Even a factor $1-O(1/y)$ in the inequality at sufficiently large states is acceptable on an escape for which the reciprocal sum is finite. Indeed the product of the factors on a tail is then bounded below. This is a pointwise need, weaker than a summed comparison over a whole inverse tree.

A natural attempt was to transport a pole $r$ by precisely the same branch as the state, using real and 3-adic norms with opposite scaling. Put
$$
   K(y,r)=2^{-\tau j}|y-r|_3^{-\sigma}|y-r|_\infty^{-\alpha},
   \qquad r=-a/2^j<0,\quad j\ge0
$$
in lowest terms and take nonnegative exponents. One hopes to use a sum or supremum of these kernels. For $j>0$ the transported center $r'=(3r+1)/2^g$ has exact dyadic denominator $2^{j+g}$ and
$$
                 K(Sy,r')/K(y,r)
                    =2^{(\alpha-\tau)g}3^{\sigma-\alpha}.       \tag{1}
$$
The two places really are in competition, but there is a sharp obstruction.

* Finiteness of the supremum over negative dyadics at even one fixed $y$ forces $\tau\ge\sigma$. Choose $1\le a\le2^j$ odd with $2^j y+a$ divisible by $3^{\lfloor\log_3 2^{j-1}\rfloor}$. Such a representative exists by the Chinese remainder theorem since twice that modulus is at most $2^j$. This keeps $r$ in $[-1,0)$ and contributes at least $c_\sigma (y+1)^{-\alpha}2^{j(\sigma-\tau)}$.
* Uniform decay over odd $y$ forces $\alpha>\sigma$, by taking $r=-1$ and $y=2\cdot3^k-1$. Conversely under both conditions the supremum is at most $y^{\sigma-\alpha}$, since $|y-r|_3^{-1}\le 2^j(y-r)$.
* Under these necessary conditions the right side of (1) at $g=1$ is at most $(2/3)^{\alpha-\sigma}<1$. Even when $r'$ remains negative this defeats termwise transport with asymptotically unit gain. Also a center in $(-1/3,0)$ leaves the negative half-line in one step. Dropping the denominator penalty and the sign restriction admits arbitrarily close centers and destroys the uniform decay estimate.

There is a stronger objection for this *full supremum* (beyond the termwise obstruction). Write $V(y)=\sup_{r<0} K(y,r)$. Taking integer $r=y-3^k$ with the first $3^k>y$ gives $V(y)\ge(3y)^{\sigma-\alpha}$. Hence $V(y)\asymp y^{\sigma-\alpha}$. Starts $y=2^m-1$ go through $m-1$ consecutive $g=1$ steps with $S^{m-1}y=2\cdot3^{m-1}-1$. The ratio of end and start potentials tends to zero, whereas the product of $1-O(1/y_i)$ along this growing run tends to one. A successful potential must penalize height differently according to more than this supremum.

A remaining possibility is a **sparse** family of centers adapted to both $v_2(y+1)$ and $v_3(y+1)$. The center $-1$ itself persists on $g=1$, capturing exactly the displayed long run. After $g\ge2$ it moves to $-2^{1-g}$, then can leave the negative range. A reset rule must pay both the possible loss of 3-adic closeness and the growth of the dyadic denominator. The no-go above says why a simple uniform sum of translated copies with these three exponents has no termwise proof.

## 2. A continuation target via ordinary interval discrepancies

Here use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$. Let $f$ be a Boolean mark of natural mean $p$ invariant above a fixed threshold. Use [PR 252, Spectrum (1)](https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SPECTRUM.md), including all its dependencies. This is a **source-qualified premise**. It gives an arcsine law for the log frequency of the centered mark in an octave, with mass $p(1-p)$. One consequence useful for a putative analytic route is
$$
              \sum_{n\le X}(f(n)-p)\ne O(X^{1-c})
            \qquad(c>0)\quad\text{if }0<p<1.                    \tag{2}
$$
Indeed a power saving would imply by summation by parts that every circular Fourier coefficient at frequency $k$ of
$f(\lfloor2^{l+t}\rfloor)-p$, $0\le t<1$, is $O((1+|k|)2^{-cl})$. To see this, change variables $x=2^{l+t}$ and sum the integral weights of $x^{-1-2\pi i k/\ln2}$ over the unit intervals. The endpoint term and total variation are $O((1+|k|)2^{-l})$ before multiplying by the partial sum bound. For any $0<d<\min(1,2c/3)$, summing squared bounds up to $2^{dl}$ tends to zero. This contradicts the positive limiting mass strictly inside $(0,d)$.

Consequently if the centered Dirichlet series
$$
                         D_f(s)=\sum_{n\ge1}(f(n)-p)n^{-s}
$$
were holomorphic in a fixed strip extending to the left of one, with a uniform polynomial vertical bound on a closed substrip crossing one, the mark would be trivial in density. Here is a direct justification. Take $0<\eta<1$ small enough to shift from $\Re s=1+\eta$ to $1-\eta$ within the polynomial bound, of degree say $A$. Choose an integer $r>A+2$. Mellin inversion of $(X-n)_+^r/r!$ and the shift give
$$
             \sum_{n<X}(f(n)-p)(X-n)^r/r!
                         =O(X^{r+1-\eta}).
$$
The kernel is $X^{s+r}/(s(s+1)\cdots(s+r))$, so the horizontal integrals tend to zero and the final integral converges absolutely. The normalized forward $r$th finite difference at step $h=X^{1-\eta/(r+1)}$ of this sum equals $\sum_{n\le X}(f(n)-p)+O_r(h+1)$ by exact polynomial differencing outside the last $rh$ integers. The bound on the sum after differencing gives the same $O_r(h)$, contradicting (2).

For $f=\mathbf1_{\{x\to1\}}$ and the natural density and positivity inputs in Spectrum, the proposed continuation would imply Collatz, since any missed positive state has its own positive-density set of visitors. Conversely if all positive integers reach 1 the centered series vanishes. The target is thus a reformulation and does not by itself improve a density theorem.

### Where exact invariance enters

For a **globally** invariant mark $a(n)=f(n)-p$ one has for $\Re s>1$
$$
 \left(1-2^{-s}-\tfrac13(3/2)^s\right)D_f(s)=
 (3/2)^s\left(
 \sum_n(\mathbf1_{n\equiv2\bmod3}-\tfrac13)a(n)n^{-s}
 +\sum_{n\equiv2\bmod3}a(n)((n-1/2)^{-s}-n^{-s})
 \right).
$$
This is the split into even and odd inputs. The second series continues absolutely to $\Re s>0$ and has polynomial growth on closed bounded-width substrips there by the integral of the derivative of $t^{-s}$. The first series is a twisted discrepancy and has not been controlled there. Even a bound on it would leave the small denominator on the left and the issue of removable singularities. Replacing the residue condition by its mean is exactly the unsupported step. For a mark invariant only above a threshold, a finite Dirichlet polynomial of defects must also be added. In particular a route insensitive to all such defects cannot imply the desired power estimate. The visit-to-five mark in [PR 266, Resonance §6](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/adversarial/Resonance.md) is a positive-variance control.
