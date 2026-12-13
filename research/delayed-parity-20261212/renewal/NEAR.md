# Sharp strong threshold and endpoint tails above two near the fair bias

**PROPOSED written theorem.** We use [BARRIER](BARRIER.md)
and [trits/ENDPOINT](../trits/ENDPOINT.md), including their
inputs. The new side of the result is **below** $1/2$ in
bias and **above** two in critical moment. We also prove
a source-class bound in these higher moments via a record
cut using whole blocks. No statement here bounds the
exceptional individual outputs in the Collatz problem.

## 1. Results

Use the notation of [TILTED](../trits/TILTED.md) for
the Bernoulli-p affine series on the ternary integers.
Its Haar density is $D_p$, its k-trit density $W_{p,k}$,
with Haar probability m. Write
$$
 \alpha_g=3p(1-p)^{g-1},\quad
 B_s=\frac{3^{s-1}p^s}{1-(1-p)^s},\quad
 C_s=(1-p)^s+3^{s-1}p^s,\quad
 \theta_s=3^{s-1}p^s/C_s .
$$
For **some $\epsilon>0$** and $|p-1/2|<\epsilon$, the
equation $C_v=1$ has a unique solution $v=v(p)>1$
and
$$
 \boxed{\displaystyle
    \sup_k\|W_{p,k}\|_s<\infty
                  \quad\Longleftrightarrow\quad
       D_p\in L^s(m)\quad\Longleftrightarrow\quad
       C_s<1\quad\Longleftrightarrow\quad 1<s<v}                  \tag{1}
$$
for every real $s>1$. Here $v(1/2)=2$ and $v(p)>2$
for $p<1/2$. The neighborhood is not effective.

All conclusions of [ENDPOINT §§1,5](../trits/ENDPOINT.md)
hold there, including
$$
   m\{D_p>x\}\asymp_p x^{-v}\quad(x\ge1),\qquad
   \int W_{p,k}^v\,dm\sim K_p k,\qquad
   1\le B_s^{-k}\int W_{p,k}^s\,dm\uparrow L_s<\infty             \tag{2}
$$
for s slightly above v in the last assertion. In the notation
$C_g f(y)=\alpha_g\mathbf1_{2^g y\equiv1\bmod3}f((2^g y-1)/3)$
for the individual gap branches, the constant is
$$
            K_p=\int\left[D_p^v-\sum_g(C_g D_p)^v\right]dm
                        \in(0,\infty).
$$
Here $C_g$ applied to a function denotes a branch, distinct
from the scalar $C_s$ at moment s. If $\log(3p)/\log(1-p)$
is irrational, $x^v m\{D_p>x\}\to K_p/(v B'_v)$, with
derivative in the moment variable. The same constant
holds in logarithmic average without the irrationality
condition. The upper tail bound for $D_p$ normalized
by its mean on any trit cylinder of positive mean holds
also under normalized Haar on that cylinder.

For fixed **$s>2$** the following estimates hold uniformly
on compact bias intervals in the stated neighborhood
with $s<v(p)$. In particular these intervals lie below
$1/2$. The simple cases for $s\le2$ in the strict range
are already covered by [TILTED](../trits/TILTED.md),
[LINEAR](../trits/LINEAR.md) and [SOURCES](../trits/SOURCES.md).
With $p=k/n$ and notation of [FRACTIONAL §1](FRACTIONAL.md),
we have for some $c,\kappa,\delta>0$, $b=\lfloor\kappa\log n\rfloor$,
$$
 \boxed{\begin{aligned}
    \|\partial_p^i(D_p-W_{p,j})\|_s
        &\ll_i e^{-c\log^2(2+j)} &&(i\text{ fixed}),\\
    \left\|R_{n,k}
          -\sum_{i=0}^{2b}\frac{\delta_{n,k,i}}{i!}
                                  \partial_p^iD_p\right\|_s
        &\ll e^{-c\log^2 n},\\
    \|F^R_{n,k,a}-R_{n,k}\|_s
        &\ll\exp(-c(\log n)\log(n/J_0))
                                      &&(J_0=1+\log R\le\delta n).
 \end{aligned}}                                                   \tag{3}
$$
The derivatives are strong in $L^s(m)$. With fixed b the
middle bound is $O_b(n^{-b-1})$. As in SOURCES, R is odd,
the last norm uses uniform probability modulo $3^k R$ and
the bound is uniform in a. The entire-row estimate of
SOURCES (3) follows by Jensen and the odd-source variants
by applying the first step as in SOURCES §1.

## 2. Endpoint estimates

At $p=1/2$, $C_2=1$ and $C'_2>0$, while $C'_1<0$.
Thus near $1/2$ the asserted root v exists by continuity
and is unique by strict convexity. Also
$C_2=1+2p(2p-1)$, giving the asserted side of two.
The tilted bias $\theta_v$ tends to $3/4$, strictly above
$\alpha_0=\log_3 2$.

First choose $\beta<\alpha_0$ sufficiently close to
$\alpha_0$, with $\beta>1/2$, uniformly as follows. For
all tilted biases $\theta\ge0.7$ the estimate
(7) of ENDPOINT on gap roots holds at $\theta=\theta_v$
in our neighborhood, with its uniform second moment
bound on roots also at every larger bias. Indeed use
a fixed $\gamma\in(\alpha_0,0.7)$ in that proof. The
exponential tail for total gap length above $i/\gamma$
is uniform, while the possible loss
$(2^{1/\beta}/3)^{2i}$ under the root condition has
arbitrarily small exponential rate. The occupation
estimate at $\theta_v$ uses positive drift $B'_v$
by $B_1=B_v=1$ and strict convexity of $B_s$.
We also choose $\beta$ to satisfy the analogous bit
estimate in §4 below, which allows all sufficiently
close choices. After fixing $\beta$ take L, u and
the bias interval of [BARRIER](BARRIER.md). Shrink
the neighborhood so $p<\beta$ and
$$
                  1<v<\min(u,3),\qquad \theta_v>0.7 .
$$
All choices can be made on a closed interval about $1/2$
with strict margins.

We can now apply the **proof** of ENDPOINT §§2–5.
For clarity the following are the checks where the
ranges of v and u matter.

* The root splitting, conditional first moment and the
  conditional stronger moment (5)–(6) there hold with
  the present u by [BARRIER (3)](BARRIER.md). For a
  nonnegative convex combination of the pulled-back
  $G_{k-j}$, conditional Jensen costs exactly the same
  bound on every j-trit cylinder.
* In §3 there, (7) holds by the choice of $\beta$.
  Its group summation for the tail of single grades
  uses only $v-1<2$. The strong group estimate for
  exponents above v uses $s-1<2$, so restrict it to
  $v<s<\min(u,3)$. The normalized weights
  $\alpha_g^s/(3 B_s)$ give geometric gaps with bias
  $1-(1-p)^s\ge\theta_v$. Thus the second moment on
  roots applies there as well.
* The sum over grades in ENDPOINT §4 uses $u>v>1$
  and the stopping tail bound from §3. The resulting
  weak upper bounds are uniform on the chosen interval.
  Indeed the chronological root probability has a
  uniform exponential bound by $p<\beta$, and the
  occupation estimate in (7) has uniform constants.
  For the latter, the increments $\log\alpha_g$ under
  bias $\theta_v$ have uniformly positive mean and
  a uniform exponential moment of small order on both
  sides. A fixed run of gaps one has uniformly positive
  probability and reaches a level above the unit interval
  with probability of ever descending back at most $1/2$,
  by the exponential supermartingale. This suffices
  for the geometric restart bound there.
* The lower bound and constants of §5 there require
  only $v>1$, almost everywhere martingale convergence,
  and the upper moment estimates just obtained. In
  particular for nonnegative branches $A_g$ with
  largest M, the inequality
  $(\sum A_g)^v-\sum A_g^v
       \ge(v-1)\sum_{A_g\ {\rm other}} A_g^v$
  follows by the tangent at M and $M^{v-1}\ge A_g^{v-1}$,
  also at $v>2$. Positivity of the overlap uses the
  same two-branch argument of TILTED §3. Existence of
  the density and convergence in some exponent above
  one hold throughout by TILTED.

These checks prove (2) and the stated tail conclusions.
Integrating the tail, using $W_{p,k}$ as conditional
expectations and Fatou, proves (1). In particular for any
fixed $s<v(p)$ throughout a compact interval, the strong
norms are bounded uniformly.

## 3. Derivatives and the exact-grade expansion

Fix $2<s<s'<s''<\inf v(p)$ on the compact interval.
We record the bounds
$$
 \frac{\|\partial_p^i(W_{p,j+1}-W_{p,j})\|_{s'}}{i!}
                         \ll e^{C i^2-c\log^2(2+j)}
                                 \qquad(i,j\ge0).                \tag{4}
$$
First the same estimate holds in $L^2$. Indeed use
the construction of TILTED §2 at exponent two with
LINEAR (1), since p is uniformly below $1/2$. For
each l-block increment, differentiating the iid
probabilities costs at most $(C(1+l))^i$ after dividing
by $i!$, while the expected 2-norm is
$O(e^{-c_0\log^2(2+l)})$. Only increments of depth
at least $j+1$ survive projection to the difference
of the two trit levels. Sum over $l\gg j+1$, with
the fixed block length in this construction, to get
the bound after absorbing the derivative cost into
$e^{C i^2+(c_0/2)\log^2(2+l)}$.

For $L^{s''}$ use positivity on gap words of j gaps
of total length at most $C_0 j$. Their derivatives
divided by $i!$ cost at most $(C(1+j))^i$ pointwise
times $W_{p,j}$, hence in norm by (1). For lengths
$t>C_0 j$ take a fixed small complex radius about p.
The absolute value of each word probability there
is at most $e^{c_1t}$ times its probability at p with
$c_1$ arbitrarily small. The total length has a uniform
exponential moment bounded by $A^j$ at some fixed
$\lambda>2c_1$. Thus after the density factor $3^j$
the tail is uniformly $O(e^{-j})$ even in supremum
norm, by taking $C_0$ large. Cauchy's estimate gives
the same bound times $C^i$ for derivatives divided by
$i!$. Apply these bounds to both j and $j+1$,
interpolate with the 2-norm and absorb the remaining
$(C(1+j))^i$ as before. This proves (4), and summing
establishes smoothness and the first part of (3).

For the middle bound of (3), [FRACTIONAL §4](FRACTIONAL.md)
at $q=2$ already gives the stated error in $L^2$
for all sufficiently small $\kappa$. The density row
$R_{n,k}$ is bounded pointwise by $C\sqrt n\, W_{p,k}$.
Indeed the latter law mixes over the grade of the
first n bits, and conditional on grade k the k-trit
distribution is exactly that of this row. The event
has probability $\gg n^{-1/2}$. On the other hand the
derivative approximation in (3) is bounded in
$L^{s'}$ for small enough $\kappa$. By summing (4)
its i-th term costs at most
$$
            C e^{C i^2}(8(1+i)/n)^{\lceil i/2\rceil}
$$
by the centered product recursion in BRIDGE §2.
The sum is bounded through $2\kappa\log n$ after
decreasing $\kappa$. Its tail beyond any fixed $2b_0$
is $O_{b_0}(n^{-b_0-1})$: for $i\ge4b_0+8$ use the
bound $O(n^{-i/4})$ and keep the intervening finitely
many terms at their displayed orders. Interpolate
the $L^2$ error with the polynomial $L^{s'}$ bound
to obtain (3) in $L^s$, and truncate for the fixed
order assertion.
## 4. An outer root operator

To prove the last bound of (3) it is insufficient to
lose a power of R when interpolating from $L^2$.
Instead we use the source-class part of BARRIER
after a cut observable in the block clocks.

A chronological bit word w of length $t=Ll$ and
grade h is an **outer root** if at each block boundary
$i=0,L,\ldots,t$ its prefix grade satisfies
$q_i(w)\ge\beta i$. For the empty word take h and t
zero. Let
$$
  A_w=3^h p^h(1-p)^{t-h},\qquad
  H_{l,h}(y)=\sum_{w\ {\rm outer\ root,\ grade}\ h}
                                      A_w\mathbf1_{B_w}(y),
$$
where $B_w$ is its legal trit ball of depth h. We claim
$$
                        \sum_h\|H_{l,h}\|_s\ll e^{-c l}.          \tag{5}
$$

We can estimate the left side using a slightly higher
moment $\sigma$ depending on p, with
$s<\sigma<v(p)$, $\sigma<3$ and $\theta_\sigma>0.7$.
Choose $\sigma=v(p)-d$ for sufficiently small fixed
$d>0$ so these inequalities are uniform and
$\sup_p C_\sigma<1$. The normalized intercept is
$$
      V_w=\sum_{i=0}^{t-1} b_{i+1}2^i3^{-q_{i+1}(w)},
$$
for chronological bits $b_i$. At fixed t,h, words
legal at y have distinct inverse integers
$2^t3^{-h}y-V_w$ on choosing a positive representative.
In particular the $V_w$ are separated by at least one.
For words with $2^m\le1+V_w<2^{m+1}$ there are
$O(2^m)$ choices at an address. Write $H_{l,h,m}$
for this part of the sum. Hölder and integration give
$$
 \begin{aligned}
   \|H_{l,h,m}\|_\sigma^\sigma
      &\ll 2^{m(\sigma-1)}
       \sum_{\rm group}3^{-h} A_w^\sigma\\
      &\le C_\sigma^t O(2^{m(\sigma-1)})
         \Pr_{\theta_\sigma}\{w\ {\rm outer\ root},\
                                                1+V_w\ge2^m\}.
 \end{aligned}                                                    \tag{6}
$$
Indeed $3^{-h} A_w^\sigma$ is precisely $C_\sigma^t$
times the probability at bias $\theta_\sigma$.

The last probability is $O_L(2^{-2m})$. Here is the
bit version of the second moment estimate promised
in §2. On any root, $q_i\ge\beta i-L$ even inside
blocks. Fix $\alpha_0<\gamma<0.7$. The probability
that $q_i<\gamma i$ under bias at least $0.7$
is $O(e^{-c_0 i})$. Thus
$$
 \mathbb E_{\theta_\sigma}
       [\mathbf1_{\rm root}(2^i3^{-q_i})^2]
   \ll (2/3^\gamma)^{2i}+3^{2L}e^{-c_0 i}(2/3^\beta)^{2i}.
$$
Choose $\beta$ close enough to $\alpha_0$ to make
both exponential rates negative, independently of L.
Summing the square roots proves the assertion by
Minkowski and Markov. Since $\sigma-1<2$ with a
uniform margin, sum (6) after taking $\sigma$-th
roots, then sum over the $O(1+t)$ grades. The
exponential decay of $C_\sigma^t$ absorbs this
factor, proving (5).

For any odd period P let the operator on a density f
modulo P be
$$
      \mathcal H_{l,h} f(y)=
          \sum_{w\ {\rm outer\ root,\ grade}\ h}
                   A_w\mathbf1_{B_w}(y) f(I_w y\bmod P)
$$
on output modulus $3^h P$. The inverse $I_w$ is given
by the integer formula above on legal residues, and
on each fixed class modulo $3^h$ it sends normalized
counting measure over the lifts to uniform measure
modulo P, since $2^t$ is invertible modulo P. Conditional
on that class the coefficients are fixed. Thus
$$
       \|\mathcal H_{l,h} f\|_s
                 \le \|H_{l,h}\|_s\,\|f\|_s                      \tag{7}
$$
by the triangle inequality on the lifts and then
integration. In particular (7) is uniform in P.

## 5. Exact grade and extra source modulus

First use a length of N full blocks with no remaining
bits. In iid words of this length, retain just those
of grade k **without renormalizing**. Let $U_{N,k}^R$
be their output density on $3^k R$ for fixed source a,
and $V_{N,k}$ the lift of the output density ignoring
the source class. In other words this pair is the
one in (3) multiplied by the binomial probability
of k at the current length. Write $S_{j,h}^R$
for the analogous **difference** of these two rows
with j full blocks of grade h, restricted to
$$
      q_i<\beta i\quad\text{for every nonempty
           outer-first prefix of whole blocks.}                 \tag{8}
$$
For the empty word the condition is vacuous. Impossible
grades yield zero.

The restrictions and the grade are measurable in the
clocks. Thus for $J_0\le\delta j$, [BARRIER (2)](BARRIER.md)
and Hausdorff–Young give
$$
       \|S_{j,h}^R\|_s\ll\exp(-c(\log j)\log(j/J_0))             \tag{9}
$$
uniformly in h, since $s<u$. The expected norm there
can only decrease when the clock event is made smaller.
For arbitrary j use $\|S_{j,h}^R\|_s\ll R$. Indeed
pointwise a single source row is at most R times the
row ignoring the source class. The latter with grade
h and (8) has bounded norm by [BARRIER (1)](BARRIER.md):
on its event the norm of $g_j$ is at most one plus
the sum of all earlier difference norms through j
with their $E_i$ indicators. Taking expectations and
using the triangle inequality suffices. These observations
also cover $j=0$, and $R=1$ needs no comparison.

At the first maximum of $\beta i-q_i$ on **chronological**
block boundaries split the word into an initial segment
satisfying (8) and a terminal outer root. Conversely
every such concatenation has its first maximum there,
by strictness in (8). This gives the exact identity
$$
         U_{N,k}^R-V_{N,k}=
            \sum_{l=0}^N\sum_h
                   \mathcal H_{l,h}\,S_{N-l,k-h}^R .             \tag{10}
$$
Indeed the period for each operator input is
$3^{k-h}R$ when the grade is feasible. Lifting the
coarser law before applying the root map gives the
same lift as after applying it, by the permutation
on each legal class in (7). The factor $3^h$ in
$A_w$ accounts for the change of period.

For $l\le N/2$ use (9), shrinking the constant allowed
in $J_0\le\delta' N$, and sum using (5),(7). The loss
for the other terms is $O(R e^{-cN/2})$, exponentially
small after decreasing $\delta'$. For a general n
take $N=\lfloor n/L\rfloor$ and expose the extra
outer bits individually. Each fixed choice requires
one corresponding grade on the full blocks, and its
affine push costs at most $3^L$ in norm. Averaging
preserves the estimate. Finally take $p=k/n$ and
divide by the binomial grade probability $\gg1/\sqrt n$.
Decreasing $\delta'$ absorbs this polynomial factor
and the fixed change of scale from N to n. This
proves the last bound of (3).
