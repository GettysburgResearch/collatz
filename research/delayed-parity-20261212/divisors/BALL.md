# A descent test for products of ratios and power classes on a graph ball

**PROPOSED written theorems.** Use natural logs here, and the
shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on positive integers.
For a positive rational z let
$$
     P(z)=\{p>3\text{ prime}:v_p(z)\ne0\},\qquad
     R(z)=\prod_{p\in P(z)}p.
$$
Thus we reduce before counting and ignore two and three. The
core of an integer is the result of dividing out all powers
of two and three.

## 1. No descent forces a large radical even after cancellations

Let $x_{i+1}=T(x_i)$ on $0\le i<n$. Assume the states
$x_0,\ldots,x_n$ are all at least s and put $H=\log s$.
Fix $0<\alpha<1$ and assume $n\le\exp(H^\alpha)$. Define
$$
          F(H)=\frac{\log H\log\log H}{\log\log\log H}.
$$
For **every** collection of nonnegative integer weights with
$\sum_{i<n} w_i\le\exp(H^\alpha)$, at least one positive at an
odd departure, put
$$
                      z=\prod_{i<n}(x_{i+1}/x_i)^{w_i}.
$$
Then as s tends to infinity,
$$
   \boxed{\displaystyle
        \prod_{p\in P(z)}(C\log p)\gg_\alpha H^{1-\alpha},
        \qquad
        R(z)\ge\exp((1-\alpha-o(1))F(H)).}                        \tag{1}
$$
Here C is an absolute constant and the $o(1)$ is uniform at
fixed $\alpha$. There is **no upper bound** on the states.
If n and the sum of weights are bounded by $H^K$ for fixed K,
one can use $H/\log H$ in the first estimate, with a constant
depending on K, and $1-o(1)$ in place of $1-\alpha-o(1)$ in
the second.

In particular taking $s=x_0$ gives a test for strict descent
within n steps. A single product violating the necessary
bound suffices. For a single interval containing an odd
departure this applies to the ratio of its endpoints. One
can combine several intervals, with multiplicities, provided
the sum of their lengths with multiplicities is admissible.

For any fixed $\epsilon>0$ and **any** positive rational D,
at most one odd date in this segment can satisfy
$$
           R(x_i/D)\le
             \exp\left(\left(\frac{1-\alpha}2-\epsilon\right)F(H)\right).
                                                                    \tag{2}
$$
Indeed two such dates give an interval with
$R(x_j/x_i)\le R(x_i/D)R(x_j/D)$. For D equal to one, this
excludes radicals as small as any fixed power of H at all
other odd dates. Specializing the argument to each segment
gives the following.

* On a cycle of minimum s the qualifying odd dates in (2)
  are spaced by more than $\exp(H^\alpha)$ **shortcut**
  steps, including across a wrap. No condition on the
  maximum state is needed.
* In N distinct positive shortcut states use $s=\sqrt N$
  and $H=\tfrac12\log N$, regardless of the initial height.
  For any D there are $O_\alpha(N\exp(-H^\alpha))$ qualifying
  odd dates. In fact at most $\sqrt N$ dates are below s.
  Cut the remaining runs into pieces of at most
  $\lfloor\exp(H^\alpha)\rfloor$ steps. These number
  $O(\sqrt N+N\exp(-H^\alpha))$. This bound applies in
  particular to every fixed escaping trajectory.

## 2. Proof and normalization of the logarithm estimate

We use the real case of
[Bugeaud, Mignotte and Siksek, Theorem 9.4](https://arxiv.org/pdf/math/0403046v1),
their consequence of Matveev's theorem. For positive integers
$b_j\ge2$ and integer coefficients $u_j$, $1\le j\le r$,
if $V=\prod_j b_j^{u_j}\ne1$ and $B\ge\max(1,\max_j|u_j|)$
then
$$
 \log|V-1|>
 -1.4\cdot30^{r+3}r^{4.5}(1+\log B)\prod_j\log b_j.             \tag{3}
$$
The field is $\mathbb Q$ and $\log b_j\ge0.16$, so the stated
logarithms suffice for all the modified heights. We may
replace the numerical coefficient including the r factors
by $C^r$ for a sufficiently large absolute C.

Write $M=\min_{i\le n}x_i$, $J=\log M$,
$A=\sum w_i$, $Q=\sum w_i(x_i\bmod2)>0$. Then
$$
      0<\log V
       =\log (2^A3^{-Q}z)
       =\sum_{x_i\ \rm odd,\ i<n}w_i\log(1+1/(3x_i))
       \le A/(3M).
$$
Hence $|V-1|\le A/M$ for large s. Each step changes the
state by a factor between $1/2$ and 2, so every state has
log at most $J+n\log2$. Use in (3) the prime bases two,
three and $P(z)$ with the actual valuations of V, allowing
zero coefficients. These coefficients have absolute values
at most
$$
                   B=A(1+2J/\log2+2n).
$$
In particular $\log(eB)\ll_\alpha J^\alpha$ under our
hypotheses, since $J\ge H$, and $\log(eB)\ll_K\log J$
under the polynomial bounds. This use of the **actual**
minimum is what removes a ceiling on the states. Now
$-\log|V-1|\ge J-\log A\ge J/2$. Combining with (3)
proves the first claim in (1), in both versions.

Let $Y=\log R(z)$ and $m=|P(z)|$. Then $Y\to\infty$ by
that claim. The factorial bound $m!\le\exp Y$ gives
$m\le(1+o(1))Y/\log Y$. By the arithmetic-geometric
mean inequality,
$$
       \sum_{p\in P(z)}\log(C\log p)
          \le m\log(CY/m)
          \le (1+o(1))Y\log\log Y/\log Y .
$$
Indeed the middle expression increases with m in this
range for large Y. The right side without the $o(1)$ is
eventually increasing with Y, and at $Y=cF(H)$ is
$(c+o(1))\log H$ for every fixed $c>0$. This proves the
second claim in (1).

## 3. Two arms of a meeting

Suppose $T^h x=T^k y$, with all intervening states at
least s, including the endpoints and meeting point.
Write q and r for the respective numbers of odd departures.
Assume $h+k\le\exp(H^\alpha)$ and
$$
                         U=2^k3^q x\ne W=2^h3^r y .
$$
Then (1) holds for $z=x/y$, including the variant for
$h+k\le H^K$. Distinct cores suffice for the inequality.
Indeed the two multiplicative corrections to the leading
terms give
$$
           0<|\log(U/W)|\le(h+k)/(3M)
$$
with M the minimum over both arms. Each log height is at
most $\log M+(h+k)\log2$. Thus (3) applies exactly as
before to $V=U/W$ with coefficients of size
$O(1+\log M+h+k)$. The inequality on leading terms
cannot just be dropped, even for distinct odd endpoints.
The starts $23,69$ meet after five steps each, with
three and two odd departures respectively, and have equal
leading terms. The same holds for $23+32t,69+96t$ at all
integers $t\ge0$ by preservation of the parities.

Compare [PR 235, BALL §2](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/BALL.md).
The proposed bounds here use no abc hypothesis. They allow
much longer segments but give much smaller radical bounds
when that conditional result applies.

## 4. Many power tests on an entire undirected ball

Join x to $T(x)$ by an undirected edge. Write $X$ for the
center, $J=\log X$, and L for an integer radius. Count
the distinct cores represented in that ball. The following
claims hold for some sufficiently small absolute $c>0$
and large J.

* Choose m vertices of pairwise distinct cores. If
  $L\ge1$, $mL\le cJ$ and $\log k\le cJ/m$ for integer $k\ge2$,
  the matrix of their valuations at primes greater than
  three has kernel of size at most $k^3$ modulo k. This
  part is elementary.
* In the entire ball of radius $\lfloor cJ\rfloor$, for
  **any** k at most three distinct cores are kth powers,
  and at most four belong to a single prescribed rational
  kth power class. Uniformly in the integer $D\ge1$, only
  $O(\sqrt{J/\log J})$ distinct cores have the form
  $D u^k$ with $u\ge1$ integral and k varying over all
  integers at least two.

To prove the first claim, a walk of length at most L gives
an affine formula
$$
                      d y=a X+b
$$
with $a,d$ positive and supported on two and three,
$a,d,|b|\le4^L$ and $a\mid6^L$. Indeed each successive
edge applies $y/2,(3y+1)/2,2y$ or $(2y-1)/3$. Update the
numerator and denominator without cancelling. Put
$$
              W=6^L X,\qquad z_y=6^L b/a,\qquad
              W+z_y=(6^L/a)d y .
$$
The signed integers $z_y$ have magnitude at most $24^L$,
and equal shifts would give equal cores. By [CLASSES §1](CLASSES.md)
the Runge bound there holds with signed shifts as well.
Indeed all the coefficient and tail estimates use absolute
values, the root multiplicities are unchanged and $W+z_y$
is positive. At most $1+3+\dots+3^L$ vertices occur since
each vertex has at most three neighbors. Thus the log of
the threshold in CLASSES (2) with $h=m,Z=24^L$ is
$O(m(L+\log k))$. This is below J for c sufficiently small.
Use the three measurements of total exponent, total two-order
and total three-order of the factors $W+z_y$ as in CLASSES §2.
A kernel element on which all three vanish gives a kth power
of degree divisible by k, impossible unless the element is
zero. This proves the kernel bound.

Shrink c by a factor of five for the second claim. For a
prime exponent $p\le 4J$ four distinct power cores would
give a zero matrix on four columns, and five distinct cores
in one class would give rank at most one on five columns.
Each contradicts the kernel bound. For $p>4J$ all positive
valuations are below p since $y\le 2^L X$, so two cores
in one class would coincide. Use any prime divisor of k
to get the conclusions at composite k.

Finally for the varying exponents, count $u=1$ at most
once and reduce every other representation to a prime
exponent. Two distinct such cores $D u^p,D v^q$ yield a
ratio
$$
               V=\frac{W+z_y}{W+z_{y'}}
                    =2^\lambda3^\mu u^p v^{-q}\ne1
$$
with $|\lambda|,|\mu|,p,q\ll J$. The offsets above give
$|V-1|\le\exp(-J/2)$ for c small. Use (3) with the four
bases $2,3,u,v$, and $\log u\ll J/p,\ \log v\ll J/q$,
to obtain $pq\ll J\log J$. Thus all but at most one
chosen exponent are $O(\sqrt{J\log J})$. Chebyshev's
upper bound and the fixed-class result complete the proof.

The graph ball may contain many vertices with the same
core. All the power counts in this section are on distinct
cores. No result here requires the exceptional prime
pattern or product of ratios to exist on a path which
never descends.

## Checks

Run `python3 -B check_ball.py` here. This tests the leading
term example, the signed affine representation and prime
support on small graph balls, and the weighted ratio identity
on finite trajectories. The Matveev bound and the uniform
estimates are written arguments.
