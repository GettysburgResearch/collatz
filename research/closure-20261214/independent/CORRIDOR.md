# Sharp Hausdorff gauge at zero linear excess

**Proposed written theorem.** For the ordinary weighted shortcut at the unit radius, the compact sites which admit a peak have a sharp cube-root correction to their dimension. The upper bound needs only odd counts. The lower bound also has to pay for **all** incoming branches. We construct a binary law near the critical slope which can do that, even at equality in the gauge test.

Use the notation and operator $L_{t,d}$ of [BIASED](BIASED.md). Fix $t>1$ and $\kappa=\log_3 2\le d<1$. Write
$$
  \mathcal A=\{(x,z)\in\mathbb Z_2\times\mathbb Z_3:
     \text{some probability }\mu=L_{t,d}^*\mu
                      \text{ has an atom at }(x,z)\}.
$$
At $d=\kappa$ this is also the set of possible modular limits of individual high peaks in [FIBERS §4](FIBERS.md). Write $E$ for its projection to the binary coordinate. Put
$$
 \begin{gathered}
     s=H_2(d),\qquad v=d(1-d),\qquad D=\ln(d/(1-d)),\\
     K=3\pi^2 v/2,\qquad
     a=(2K/D)^{1/3},\qquad
     C=Da+K/a^2=\tfrac32(3\pi^2vD^2)^{1/3},\\
     g_c(2^{-n})=2^{-sn}\exp(c n^{1/3}).
 \end{gathered}
$$
Define the gauge at all sufficiently small radii by the same formula for real n. Use the standard metrics at two and three and their maximum on the product. Then
$$
 \boxed{\displaystyle
   \mathcal H^{g_c}(E)=\mathcal H^{r g_c(r)}(\mathcal A)
        =\begin{cases}
              0       & c<C,\\
              \infty  & c\ge C .
          \end{cases}}                                               \tag{1}
$$
The binary conclusion holds also on the slice at Haar-almost every fixed trit. At $d=\kappa$ the coefficient $C$ is $1.8843007\ldots$ with the natural exponential in the displayed gauge. The lower bound already holds after imposing $Q_n/n\to d$ on the binary tape, where $Q_n$ counts odd departures before date n. All arguments below are elementary given the constructions of BIASED and FIBERS.

## 1. Upper bound on a narrowing range of frequencies

A length-n shortcut tape is exactly a binary cell of diameter $2^{-n}$. Write $Y_n=Q_n-dn$. Every binary point of E with a nonrepeating orbit has $Y_n\to+\infty$ by the marginal inequality in BIASED §5. The eventually periodic exceptions are countable. Under the product Bernoulli law $\pi_d$ on tape cells, the mass at level n is
$$
                   \pi_d([W])=2^{-sn}\exp(DY_n).                   \tag{2}
$$

For a fixed $A>0$ and initial date $n_0$ we claim
$$
       \limsup_{n\to\infty} n^{-1/3}\ln
           \Pr_{\pi_d}\{0\le Y_i\le A i^{1/3},\ n_0\le i\le n\}
                         \le -K/A^2 .                            \tag{3}
$$
Here is a short proof. In a fixed interval $[0,B]$ use
$f(y)=\cos(\theta(y-B/2))$ with $\theta=\pi/((1+\epsilon)B)$ and $\epsilon>0$. For B large, f stays positive on $[-1,B+1]$ and has a positive lower bound depending only on $\epsilon$ there. A centered step $\xi$ of the Bernoulli walk has variance v and absolute value at most 1. Taylor expansion gives
$$
   \mathbb E[f(y+\xi)\mathbf1_{0\le y+\xi\le B}]
                \le f(y)\big(1-\tfrac12v\theta^2+O_\epsilon(B^{-3})\big)
                     \qquad(0\le y\le B).
$$
Iteration bounds the probability of staying inside by the corresponding power times $O_\epsilon(1)$, uniformly in the initial point. Apply this on blocks with endpoints $\lfloor(1+\epsilon)^j\rfloor$, splitting the final block at n, and using B equal to $A$ times the cube root of the block's right endpoint. The error costs $O_{A,\epsilon}(\log n)$ in the logarithm, ignoring a fixed initial segment. The sum over dates of the inverse squares of these block widths is at least
$(1+2\epsilon)^{-2/3} A^{-2}(3 n^{1/3}-O_\epsilon(1))$ after that initial segment. Let $\epsilon\downarrow0$ to obtain (3).

Classify paths with $Y_n\to\infty$ by $\limsup Y_n/n^{1/3}$. For a value in $(0,\infty)$ choose rational $0<b<A$ enclosing it so tightly that $Db+K/A^2>c$. This is possible for $c<C$ by minimizing $Du+K/u^2$ over $u>0$. Use (3) from a fixed sufficiently late $n_0$ and cover at the dates $Y_n\ge b n^{1/3}$, which occur infinitely often. By (2)–(3) the total $g_c$ cost at each date is at most
$$
                  \exp((c-Db-K/A^2+o(1))n^{1/3}).
$$
These costs are summable. For limsup zero take $b=0$ and A small. For infinite limsup drop the upper restriction and take b large. Countable unions prove the binary upper bound. Covering the trit factor at comparable scales gives the product upper bound.

## 2. A biased source with sublinear excess still pays for the branches

The following extension of BIASED is useful. Assume the conditional one-bit probability is at least a fixed $p_0>1/2$. For almost every tape satisfying
$$
                 Y_n\ge c_1 n^\beta\quad\text{eventually}
             \qquad(c_1>0,\quad 0<\beta<1)                         \tag{4}
$$
there is an atom as in (1) at Haar-almost every trit over that tape. It suffices that the bias condition hold from any deterministic date onward, since we can start the argument after that date and pull back as in FIBERS §1.

We give details using the notation of BIASED §§1–3. At date J take every inverse word of length $l$ and grade $q\le Q_J$ legal into the joint forward point. Write $b=Q_J-q$, $\tau_b$ for the first date with b ones, and $k=J-\tau_b-l$. The base weights at d and $\kappa$ are
$$
    c_d=3^{d(J-l)-b}=3^{-Y_{\tau_b}}3^{dk},\qquad
    c_\kappa=c_d^{\kappa/d}3^{-(1-\kappa/d)b}.
$$
Fix $0<\eta<\beta$ and put $W_b=\exp(b^\eta)$. At each J maximize $W_b c_d$. At every later position on the maximizing word and on the actual tape from $\tau_b$ to J, with i ones elapsed along that word or tape, the remaining $\kappa$-weight divided by the original maximizing $c_\kappa$ is at most
$$
          (W_b/W_{b+i})^{\kappa/d}3^{-(1-\kappa/d)i}.
$$
The sum of these bounds over $i\ge0$ is $O(b+1)$. Indeed for $i\ge b$ the difference $(b+i)^\eta-b^\eta$ is at least $(2^\eta-1)i^\eta$. By (4)–(5) of BIASED the corresponding two real offsets, divided as there, are $O(b+1)$. Thus whenever $k\ge0$ the maximizing vertex is a binary truncation of $T^{\tau_b}x$ by k places plus an integer $m=O(b+1)$.

If the maxima were unbounded, along a subsequence $k\to\infty$ with $k\ge c_2 b^\beta$ for some $c_2>0$ by (4). The two words witness an overtaking as in BIASED §1. But the bound $(2-2p_0)^k$ for each $(b,k,m)$ is summable even over these enlarged lists of m. This gives $\sup W_b c_d<\infty$ almost surely, using countably many rational bounds.

At a general vertex the same sum over i, using this uniform supremum for the later positions, bounds each real offset by
$$
                   O_x\big((b+1)(W_b c_d)^{-\kappa/d}\big).
$$
Thus the number of vertices for fixed $b,k$ in the increasing union over J is at most a constant times one plus this bound, by the integer spacing in BIASED §3. Summing the geometric progression in $c_d$ first gives, for every $w>1$,
$$
                      \sum_{\rm vertices}c_d^w
                           \ll_x \sum_b(b+1)W_b^{-w}<\infty,
$$
with constants allowed to depend on all fixed parameters. Now the unrestricted incoming Green moment at the deficit-zero endpoints finishes the construction exactly as in BIASED §4. We have used $d\ge\kappa$ for both the estimate along later positions and the incoming moment.

## 3. A source at the critical gauge

We construct a tape probability $\rho$ satisfying (4) almost surely and the conditional bias bound. Its restriction and normalization $\rho_*$ on a positive-probability set will satisfy
$$
                 \sup_{|W|=n}\rho_*([W])=o(g_C(2^{-n})).              \tag{5}
$$
The small extra width in the construction will give the little-oh even at equality. Let
$$
     L_n=n^{1/5},\qquad U_n=a n^{1/3}+n^{3/10},\qquad
     B_n=n^{1/10},\qquad H_n=U_n-L_n,\qquad \theta_n=\pi/H_n .
$$
On $[L_n+B_n,U_n-B_n]$ put $h_n(y)=\sin(\theta_n(y-L_n))$. Extend beyond both ends by the exponential tangent to its value and first derivative there. Thus at distance $u\ge0$ outside this interval the value is
$$
             \sin(\theta_n B_n)\exp(-\lambda_n u),
               \qquad\lambda_n=\theta_n\cot(\theta_n B_n)\asymp B_n^{-1}.
$$
Use sufficiently large n throughout. We have $0<h_n\le1$ and $\ln h_n$ is Lipschitz with constant $\lambda_n$. Set
$$
      Z_n(y)=(1-d)h_{n+1}(y-d)+d h_{n+1}(y+1-d).
$$
We claim the uniform lower estimate
$$
       \ln\frac{Z_n(y)}{h_n(y)}
           \ge -\frac{\pi^2v}{2H_n^2}
                     -O(n^{-2/3-1/10}).                           \tag{6}
$$

First, $h_n$ is continuously differentiable with piecewise second derivative $h_n''\ge-\theta_n^2 h_n$. Its values at distances up to one from y differ by factors $1+O(B_n^{-1})$. Integrating the second derivative bound on a step and taking the centered Bernoulli expectation gives a lower multiplier
$1-v\theta_n^2(1+O(B_n^{-1}))/2$ for the spatial averaging at fixed n.

For the time change interpolate n by a real parameter u. In the sine region the derivative of $\ln h_u(y)$ in u is bounded in absolute value by
$$
             O\big((|L'_u|+|H'_u|)/B_u\big)=O(u^{-2/3-1/10}).
$$
Indeed $\theta_u|\cot(\theta_u(y-L_u))|\le\lambda_u$ there and $0\le(y-L_u)/H_u\le1$. On either exponential extension the boundary value has logarithmic derivative $O(1/u)$. The derivative of the distance from y to the boundary has size $O(u^{-2/3})$, multiplied by $\lambda_u$. The remaining term $-\lambda'_u$ times that distance is nonnegative for large u. To see the sign, write $\lambda_u=B_u^{-1} F(\pi B_u/H_u)$ with $F(x)=x\cot x=1+O(x^2)$ and $F'(x)=O(x)$ near zero, and use $B'_u/B_u=1/(10u)$ and $H'_u/H_u=O(1/u)$. This gives the same lower derivative bound even arbitrarily far outside. Integration over one unit of time and the spatial estimate prove (6).

Run the Bernoulli-d law until a sufficiently large fixed date. Thereafter at position $Y_n=y$ give each next bit e probability
$$
             \pi_d(e)\,\frac{h_{n+1}(y+e-d)}{Z_n(y)} .
$$
These probabilities sum to one. Since $\lambda_n\to0$ the one-bit probability is uniformly bounded below by some $p_0>1/2$.

On a length-n cylinder the factors telescope, and (2),(6) yield
$$
 \ln\rho([W])\le -s n\ln2 +DY_n+\ln h_n(Y_n)
               +\frac{\pi^2v}2\sum_{i\le n}H_i^{-2}
               +O(n^{1/3-1/10}+1),                                \tag{7}
$$
where the sum starts at the fixed large date. The initial finite block costs a bounded constant. The sum has the expansion
$$
 \frac{\pi^2v}2\sum_{i\le n}H_i^{-2}
        =\frac{K}{a^2} n^{1/3}
          -\frac{D}{3(3/10)}n^{3/10}+o(n^{3/10}) .                \tag{8}
$$
Indeed the linear term in the width increment $i^{3/10}$ is
$-(\pi^2 v/a^3)\sum i^{3/10-1}$ and $\pi^2v/a^3=D/3$. The lower boundary and the squares of the relative increments have strictly smaller powers.

We use (7) on the almost sure range of the walk. Both boundaries move by $O(n^{-2/3})$ per step. For all sufficiently large n and $y\ge U_n+2$ both possible next points lie in the upper exponential piece. The one-bit probability is then $d e^{-\lambda_{n+1}}/(1-d+d e^{-\lambda_{n+1}})$, so the expected increment of $Y_n-U_n$ is at most $-c_3 n^{-1/10}$. Similarly the lower excess $L_n-Y_n$ has the same negative drift for $y\le L_n-2$. In each case the increments have absolute value at most two. Taking $r_n=c_4 n^{-1/10}$ with $c_4>0$ sufficiently small, Taylor expansion bounds the conditional exponential moment of $r_{n+1}$ times the increment by one. Since $r_{n+1}\le r_n$, for either excess $D_n'$ this gives
$$
       \mathbb E_\rho \exp(r_n D_n')=O(n).
$$
Indeed on $D_n'\ge2$ the conditional new exponential is at most the old one, and on the complement it is bounded by an absolute constant. Markov's inequality and summation now give
$$
             L_n-O(B_n\ln n)\le Y_n\le U_n+O(B_n\ln n)
                         \quad\text{eventually almost surely}.                \tag{9}
$$
This proves (4) and $Q_n/n\to d$. On this range, (7)–(8) and $h_n\le1$ give
$$
   \ln\rho([W])\le -sn\ln2+C n^{1/3}
                -\big(D/9+o(1)\big)n^{3/10}.
$$
The improvement comes from the factor $1/(3(3/10))>1$ in (8).

For clarity the **uniform** bound (5) is obtained after a final restriction. The displayed estimates so far give an almost sure bound, since the exponential extensions allow exceptional paths. Take a positive-probability set on which (9) holds with fixed constants from one fixed date onward, and restrict and normalize the measure there. Every positive-mass cell now has the bound with at most one fixed additional multiplier. We apply the biased-source argument of §2 **before** this restriction, so no bias property of the restricted probability is needed.

## 4. Lower bound and slices

The original law from §3 and Haar trits give full product probability to the explicitly summable components of §2. The same holds after the restriction just described. By Fubini the binary summability construction succeeds almost surely on almost every fixed trit slice. Any full-measure set for the restricted binary probability has infinite $g_C$-measure by (5), since the largest ratio of cell mass to the gauge tends to zero. In the product, a ball of radius $2^{-n}$ pays an additional factor at most $2^{-n}$ in Haar mass. These bounds extend to all small radii by comparability between neighboring binary scales. This proves (1).

**Scope.** The small-excess construction can produce many peaks whose tapes have the same limiting odd proportion $\log_3 2$ as a trajectory of subexponential escape. It supplies no positive ordinary atom. The discrepancy between a very large exceptional set in the binary metric and even one positive integer persists at this critical slope.
