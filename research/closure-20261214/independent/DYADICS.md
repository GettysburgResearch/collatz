# Completing the formal spine as an atomic trit measure

**PROPOSED written results.** Use the operator of [global/ATOMS](../global/ATOMS.md) on the three-adic integers
$$
 K_{a,b}g(y)=a g(2y)+b\mathbf1_{y\equiv2\ (3)}g((2y-1)/3),
                          \qquad a,b>0 .
$$
Here $g$ is continuous, the dual acts on finite measures, and the two inverse branches shown are the only allowed inputs. A measure supported on countably many dyadic rationals is fixed in the dual precisely when its summable masses satisfy
$$
       h(x)=a h(x/2)+b h((3x+1)/2)\qquad (x\in\mathbb Z_3).         \tag{1}
$$
The rational numbers below are embedded in $\mathbb Z_3$, so positivity of the sites refers to their real values. Equation (1) is automatic off the dyadic rationals if the measure is supported there. In contrast to an ordinary shortcut orbit, both forward options in (1) can contribute.

We give an exact **positive** completion criterion for the expanding formal spine of [WEYL](WEYL.md). We then construct an infinite-dimensional space of finite **signed** solutions supported entirely off the integers, unconditionally for $b>a+1$. This includes $a=1/4,b=9/4$, the squared weights in [START §3](../START.md). A signed construction cannot substitute for positive masses.

## 1. All noninteger levels of a positive solution

Take $b>1$ and $0<a/b<1/2$. Fix a positive odd integer $c$. In the negative shortcut tree let $P_k$ consist of $m\ge1$ for which the orbit of $-m$ under the ordinary signed shortcut first reaches $-1$ after exactly $k$ even departures. This allows any number of odd departures and includes time zero. Thus $P_0=\{1\}$ and $P_k\subset[1,2^k]$, since backwards every even predecessor at most doubles magnitude and odd predecessors never increase magnitude. The even members of $P_{k+1}$ are exactly $2P_k$. The odd members of $P_k$ are exactly $(2m+1)/3$ for $m\in P_k$ with $m\equiv1\bmod3$, including the convention for $P_0$.

For each exact denominator $2^\ell$ with $\ell\ge1$, assign masses
$$
            h\!\left(c\,3^k(3/2)^\ell-m\right)
                          =b^{-\ell}(a/b)^k
                         \qquad (k\ge0,\ m\in P_k).                \tag{2}
$$
Set all other noninteger masses to zero. All the displayed sites are positive and distinct. At fixed $\ell$ the intervals for consecutive $k$ are disjoint by $m\le2^k$, and the oddness of $c$ gives the exact denominator. The total mass so far is finite by the assumptions and $|P_k|\le2^k$.

Applying $K_{a,b}^*$ to just these levels reproduces the entire noninteger part and adds the following source on the nonnegative integers.
$$
         d_c=\sum_{k\ge0}\sum_{m\in P_k}
                                 (a/b)^k\,\delta_{c3^k-m}.          \tag{3}
$$
Indeed the even inverse of a site in (2) has level $\ell-1$, grade $k+1$ and shift $2m$. The odd inverse exists exactly for $m\equiv1\bmod3$ and gives level $\ell-1$, grade $k$ and shift $(2m+1)/3$. Their masses have precisely the coefficients in (2) or (3). The two bijections in the negative tree prove that these account for each site exactly once. For $c=1$ the $k=0$ sites of (2) are the formal spine $(3/2)^\ell-1$.

## 2. The remaining positive completion is an ordinary hitting problem

On $n\ge0$ let $T(0)=0$, $T(n)=(3^e n+e)/2$ with $e=n\bmod2$. Let $w(n)=a$ for even $n$ and $w(n)=b$ for odd $n$. Equation (1) on integer sites for the desired positive completion is
$$
                           h(n)=d_c(n)+w(n) h(Tn).                 \tag{4}
$$
Negative sites can have zero mass since the two inverse branches from nonnegative integer sites stay there. A finite positive completion exists **if and only if**
$$
           \sum_{n\ge0}\sum_{j\ge0}
                   d_c(T^j n)\prod_{i<j}w(T^i n)<\infty .         \tag{5}
$$
Positivity forces the inner series as a lower bound, and its sum gives the minimal solution by (4). This condition includes any repeats of an ordinary target.

For $a=2^{-t}$ and $b=(3/2)^t$, $t>1$, the term at $n=0$ is finite. Write $D_c$ for the positive sites in (3), and
$$
            U_j(n)=\prod_{\substack{i<j\\T^i n\ {\rm odd}}}
                                \frac{3T^i n}{3T^i n+1}.
$$
Then (5) is equivalent to
$$
           \sum_{n\ge1} n^{-t}
                     \sum_{\{j:\ T^j n\in D_c\}}U_j(n)^t<\infty.    \tag{6}
$$
Indeed $d_c(z)\asymp_{c,t}z^{-t}$ on $D_c$ since $z=c3^k-m$ with $m\le2^k$, and the product in (5) equals $(U_j(n)T^j n/n)^t$. On any simple trajectory the factors $U_j(n)$ are bounded below absolutely by reciprocal packing. Thus a **single** escaping orbit visiting $D_c$ infinitely often would obstruct this completion. Conversely finiteness requires summation over all origins and control of any cyclic visits as well.

Each single integer source in (3) costs only finite mass in (5) for these weights, by [WEYL §2](WEYL.md). The open issue is summing those costs over all grades. In particular the finite-branch truncation proof in WEYL does not provide (6).

## 3. Cancellation gives exact signed solutions with no ordinary mass

Now suppose just $b>a+1$. Set all integer masses and all masses of denominator two to zero. For $\ell\ge1$ write $h_\ell(k)=h(k/2^\ell)$ for **all odd integers** $k$. The remaining equations are
$$
              h_\ell(k)=a h_{\ell+1}(k)
                         +b h_{\ell+1}(3k+2^\ell).                 \tag{7}
$$
Write $\sigma_\ell$ for the forward shift of masses on odd indices induced by the injection $k\mapsto3k+2^\ell$. Explicitly $\sigma_\ell\delta_k=\delta_{3k+2^\ell}$. It preserves the sum norm and carries positive indices to positive indices.

For any positive odd $j$ outside the image of the full injection $k\mapsto3k+2$ put
$$
                   h_2=\sum_{r\ge0}(-a/b)^r\sigma_1^r\delta_j.
$$
This solves (7) at $\ell=1$ by cancellation. At each subsequent step take
$$
          h_{\ell+1}=\frac1b
                 \sum_{r\ge0}(-a/b)^r\sigma_\ell^{r+1}h_\ell.
$$
Substituting $3k+2^\ell$ in a shifted mass removes one shift, verifying (7) on all odd indices, including negative indices. Geometric summation gives
$$
                    \|h_{\ell+1}\|_1\le \|h_\ell\|_1/(b-a).
$$
Thus the total variation across all levels is finite and the support is entirely on positive noninteger dyadics.

The resulting signed measures are independent for different allowed starts, by inspecting denominator four. In contrast any nonnegative solution of (1) with zero integer masses vanishes on every dyadic rational. Starting at an integer with mass zero, both forward images must have zero mass, and repeated applications of $x\mapsto x/2$ reach all dyadics. This is the precise obstruction to using the cancellations above for (5).
