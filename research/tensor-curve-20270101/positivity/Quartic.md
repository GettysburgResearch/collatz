# Reading the first failure from one quartic graph

**Explore · PROPOSED, source-qualified.** We apply the OpenAI [single-fold theorem][fold] and the [integral quartic graph theorem of Paper XX][count] with its signed sum calculus. We take these preprints as inputs. The graph is tailored to the orbit tests below. Its smoothness and isomorphism to affine space alone give no continuation estimate.

## 1. A natural boundary strictly inside the right half-plane

Take $T(2u)=u$, $T(2u+1)=3u+2$ on positive integers. Use the two tests “reaches 1” and “repeats a state”. The second includes every start passing the first.

There exists a fixed smooth quartic hypersurface $S$ over $\mathbb Z$, isomorphic to affine space over $\mathbb Z$ with Zariski dense positive integral points, and fixed integers $D,b$, $b\ge2$, with the following properties. Write $N_m$ for the number of its positive integral points with largest coordinate $m$, counting each once. Put
$$
   a_m=m^{-D}N_m-m^b,\qquad
   Z(s)=\sum_{m\ge1} a_m m^{-s}.
$$
Equivalently $Z$ is the ordinary height zeta function evaluated at $D+s$, less $\zeta(s-b)$, initially far to the right.

* If all starts reach 1 then $a_m=O_\epsilon(m^{-1+\epsilon})$ for every $\epsilon>0$ and $Z$ is holomorphic on $\Re s>0$.
* If $M$ is the least positive failure then $Z$ is holomorphic on $\Re s>1/(4M)$ and has a **natural boundary at $\Re s=1/(4M)$**, even for meromorphic continuation. With the bounded explicit $K_m\ge1$ below we have the pointwise limit
$$
        \lim_{m\to\infty}\frac{m^{1-1/(4M)}a_m}{K_m}
              =\begin{cases}
                 1 &\text{if the orbit of }M\text{ repeats},\\
                 2 &\text{if it escapes}.
               \end{cases}
$$

Thus under the stated inputs either the small shell discrepancy for all $\epsilon>0$ or meromorphic continuation throughout the open right half-plane is equivalent to Collatz. We cannot establish either upper bound independently. In particular this application does not transfer a Riemann hypothesis for a different zeta function to this height zeta function.

## 2. Construction and shell counts

Both orbit tests are recursively enumerable by iteration. Use the single-fold theorem for each. For $x\ge1$, write $B_m(x),C_m(x)$ for the two counts of complete witnesses in $[0,m]^d$ using the respective fixed dimensions. They are bits and stabilize at the true answers for each fixed $x$, without any assumption on the stabilization date. Put
$$
       r_m(x)=2-B_m(x)-C_m(x),\qquad n=\lceil\log_2 m\rceil .
$$
Eventually $r_m(x)$ is zero on a success, one on a failure with repetition and two on an escape. Define
$$
 \begin{aligned}
   K_m&=1+\sum_{j=1}^n j^{-8}
        \sum_{|k|\le j^2}(j^2+1-|k|)\,m^{ik/j},\\
   c_m&=\frac{K_m}{m}\sum_{x=1}^n r_m(x)m^{1/(4x)} .
 \end{aligned}
$$
The inner sum is $|\sum_{k=0}^{j^2}m^{ik/j}|^2$. Hence $1\le K_m\le1+\sum_{j\ge1}j^{-8}(j^2+1)^2<\infty$.

These real coefficients belong to $\Lambda$ in Paper XX. Indeed the witness bits are bounded sums of polynomial tests. The [binary digits proposition][digits] supplies $n$. The exponents $1/(4x)$ and $ik/j$ are inputs of size $O(1+n)$ and the resulting powers are power bounded. Thus the [powers theorem][powers] and [sum rules][rules], including extension by zero, apply at scale $m$. A finite exceptional height is harmless.

Use [the integral quartic graph theorem][count] with accuracy $A=3$. Its proof gives
$$
                          a_m=c_m+E_m,\qquad
                  \sum_{m\ge1}m\,|E_m|<\infty .
$$
Indeed the height error and reserve are $O(m^{-3})$ on multiplying by $m^{-D}$, and the other part of the graph contributes an absolutely convergent series throughout $\Re s>1-A$, in particular at $s=-1$. Thus $E_m=o(m^{-1})$.

When every start succeeds, discard any fixed finite initial list of $x$ once its terms vanish. The rest give $O(n m^{-1+1/(4x_0)})$ with $x_0$ the first remaining index. Taking $x_0$ sufficiently large proves the asserted bound. Otherwise all $x<M$ contribute only at finitely many heights, and $x>M$ cost $O(nm^{-1+1/(4(M+1))})$. The term at $M$ proves the pointwise limit and absolute convergence on the stated half-plane.

## 3. Dense nonzero radial limits

Suppose $M$ exists, put $\sigma=1/(4M)$ and let $r\in\{1,2\}$ be the limiting value at $M$. For every rational $t$,
$$
 \lim_{\delta\downarrow0}\delta Z(\sigma+\delta+it)=
 r\left(1_{\{t=0\}}+\sum_{j\ge1}j^{-8}
       \sum_{\substack{|k|\le j^2\\ k/j=t}}(j^2+1-|k|)\right)>0 .
$$
The remaining terms after removing $r K_m m^{\sigma-1}$ are holomorphic near the line by §2. For each $j,k$ in $K_m$ the cutoff $j\le n$ omits just finitely many heights, so the radial limit follows from the simple pole at one of the Riemann zeta function. The absolute bound $\delta\zeta(1+\delta)=O(1)$ and the summable coefficients justify passing through both sums. Every rational $t$ has an allowed representation by multiplying numerator and denominator together by a large enough integer. Any meromorphic continuation through one point would therefore have a dense set of poles on a segment inside its domain. This proves the natural boundary.

[fold]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Single-fold-Diophantine-representations-September-24-2026/build/main.tex#L57
[count]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex#L551
[rules]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex#L1199
[digits]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex#L1980
[powers]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex#L2248
