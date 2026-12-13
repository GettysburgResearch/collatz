# Exact weak first moment of the trit Green series

**PROPOSED written theorem.** This is independent of the
Fourier estimates in [TILTED](TILTED.md). Only elementary
affine spacing, probability and the stated standard analysis
tools are needed for §§1–5. The extension in §6 uses
[PR 231, ERGODIC][E]. A positive trit potential gives another
ordinary escape test. For signed potentials the entire weak
tail constant is the distance to a space of differences.

## 1. The transfer and the assertions

Use Haar probability m on $\mathbb Z_3$ and
$$
 F_g x=(3x+1)2^{-g},\quad
 \pi_g=\theta(1-\theta)^{g-1},\quad
 b_g=3\pi_g,\quad
 L_g f(y)=b_g\mathbf1_{B_g}(y) f(F_g^{-1}y),
 \qquad L=\sum_{g\ge1} L_g ,
$$
where $0<\theta<1$ and $B_g=F_g\mathbb Z_3$. Thus L is a
positive contraction in $L^1$, preserving the integral. The
Haar adjoint is $P h(x)=\sum_g\pi_g h(F_g x)$. Let
$$
             d=\sum_g\pi_g\log b_g
                  =\log3-H(\theta)/\theta
$$
with H the binary entropy in nats. For $f\in L^1(m)$ write
$$
         R f=\sum_{j\ge0}L^j f,\qquad
         \delta(f)=\inf_{u\in L^1}\|f-u+Lu\|_1 .
$$

**Theorem.** Whenever $d>0$ the series converges absolutely
almost everywhere, with the weak type estimate
$$
        \boxed{\displaystyle
          \sup_{x>0}x\,m\{R|f|>x\}\ll_\theta \|f\|_1.}            \tag{1}
$$
For the rest assume
$\theta>\alpha_0=\log_3 2$, which implies $d>0$. If
$\log(3\theta)/\log(1-\theta)$ is irrational, then
$$
       \boxed{\displaystyle
        \lim_{x\to\infty} x\,m\{|R f|>x\}
                         =\frac{\delta(f)}{d}.}                 \tag{2}
$$
For real f the limits for $R f>x$ and $R f<-x$ separately
are $(\delta(f)\pm\int f\,dm)/(2d)$. If the ratio is rational,
the same limits hold after averaging over $\log x\in[0,T]$,
$T\to\infty$. For either ratio, vanishing of the full
absolute tail is equivalent to $\delta(f)=0$. Equivalently
it holds exactly when f annihilates every bounded
$P$-harmonic function under Haar pairing, by duality.
For nonnegative f always $\delta(f)=\int f\,dm$.

At $\theta=3/4$ the absolute tail formula is particularly
simple, with $b_g=9\cdot4^{-g}$,
$d=2(\log3-\tfrac43\log2)>0$, and irrational ratio
by unique factorization. In this case $R1$ at positive
odd integer addresses distinguishes escape. See §7.

## 2. Weak type by stopping the log walk

Start with nonnegative f and write $S_n=\sum_{0\le j<n} L^j f$.
For $H_n(t)=\int \min(S_n,e^t)\,dm$ one has
$$
         H_n(t)\le \|f\|_1+\mathbb E H_n(t-Z),
             \qquad \Pr(Z=\log b_g)=\pi_g .
$$
Indeed $S_n\le f+L S_n$ and the cap is subadditive.
Let $\tau$ be the first time the sum of iid Z's reaches
one. It has finite expectation by the positive drift and
exponential moments near zero. Iterate the inequality up
to $\tau$ truncated at a deterministic time. At fixed n
the functions are bounded by $n\|f\|_1$. Passing to the
limit gives
$$
    (1-e^{-1})e^t m\{S_n>e^t\}
            \le H_n(t)-H_n(t-1)\le \mathbb E\tau\,\|f\|_1 .
$$
Increase n. This proves (1) and the almost everywhere
assertion by using $|f|$ for complex f.

## 3. Locating the large values

Let $\mu$ be the trit law from independent outer-first
gaps with probabilities $\pi_g$. For a word w of j gaps
write $B_w$ for the image cylinder, $I_w$ for the inverse
map and $b_w$ for the product of the b's. Set
$$
        A_{t,j}=\sum_{|w|=j} b_w^t\mathbf1_{B_w}.
$$
Here $|w|$ counts gaps. In particular $A_{1,j}=L^j1$ is the
density of $\mu$ on j trits, with mean one. We need
$$
              \sup_j\int A_{t,j}^{1/t}\,dm<\infty                 \tag{3}
$$
for all t sufficiently close to one from below. This is
the small additional moment in the overlap estimate of
[PR 232, DYNAMICS_BOUNDARY §1][B]. Here is a short proof.

Read w chronologically for its real normalized intercept
$V_w=\sum_{i=1}^j 2^{T_{i-1}}3^{-i}$ with $T_i$ the
cumulative gap lengths from that end. Since
$\mathbb E\log(2^G/3)<0$, some $0<c<1$ has
$\mathbb E(2^G/3)^c<1$ for a $\pi$-gap G. Subadditivity
gives $\sup_j\mathbb E(1+V_w)^c<\infty$. Group w by
$2^l\le1+V_w<2^{l+1}$. At a fixed clock $T_j$ and
address y the legal $V_w$ are spaced by one or more,
since the integer preimages of an integer representative
are distinct by their prescribed parities. At fixed j
the weights $b_w^t$ run along a geometric progression
in $T_j$. On this group let the sum at y be A. Terms
below $A/(C2^l)$ contribute at most $A/2$ for C large
by spacing and the geometric sum. Thus
$$
       A^{1/t}\ll 2^{l(1/t-1)}
                 \sum_{w\ {\rm in\ group}} b_w\mathbf1_{B_w}.
$$
On integration the sum on the right becomes group
probability, at most $O(2^{-cl})$. Choose $1/t-1<c$
and sum the norms by Minkowski to prove (3).

### A local weak estimate

Fix $t'<t<1$ both in (3) and $t=(1-a)+at'$ with $0<a<1$.
For any union E of j-trit cylinders,
$$
 \begin{aligned}
 \limsup_{x\to\infty} x\,m(E\cap\{R|f|>x\})
      &\ll\|f\|_1\int_E A_{t,j}^{1/t}\,dm\\
      &\ll\|f\|_1 \mu(E)^{(1-a)/t}.                            \tag{4}
 \end{aligned}
$$
The constants are independent of j. Indeed the first j
terms are integrable, with vanishing weak tail. On each
j-trit cylinder the rest is a sum of copies of $R|f|$ at
the inverse words with coefficients $b_w$. Use (1) with
normalized Haar there. For $0<t<1$ the weak first moment
of a sum of nonnegative functions is bounded by a constant
times the $1/t$ power of the sum of their weak first moments
to power t. To see this, take t-th powers, use subadditivity
and the equivalent norm
$\sup_A m(A)^{t-1}\int_A |h|\,dm$ in weak $L^{1/t}$.
This proves the first bound. For the second use
$A_{t,j}\le A_{1,j}^{1-a} A_{t',j}^a$ and Hölder.

### Separation of branches

The measures $(F_g)_*\mu$ are mutually singular for different
g. Here is a direct entropy check. Given the sampled j trits,
the probabilities of the j-gap words on a cylinder are
$\lambda_w=b_w/A_{1,j}$ for its legal words. Their entropy
is bounded by $(1-t)^{-1}\log\sum \lambda_w^t$ by Jensen.
The expected sum of t-th powers is
$\int A_{t,j} A_{1,j}^{1-t}\,dm\ll1$ by (3) and Hölder.
Thus the conditional entropy of j gaps given j trits is
bounded uniformly. By the chain rule it equals
$$
          \sum_{i=1}^j H(G_1\mid Y\bmod3^i)
$$
for the outer-first code Y. Given a prefix the remaining
trits are permuted by an affine unit map from the fresh tail.
Hence the infinite address recovers the first gap almost
surely, by martingale convergence of conditional probabilities
and vanishing limiting entropy. This proves separation.

For $g\ne h$ and any $\varepsilon>0$ it follows that
$$
  x\,m\{L_g R|f|>\varepsilon x,\ L_h R|f|>\varepsilon x\}
                                 \longrightarrow0 .              \tag{5}
$$
Indeed (4) applies on the image cylinders after taking
inverse images. Separate the two image measures up to
arbitrarily small probability error by a union of finitely
many cylinders, then use (4) on the two error sets.
## 4. Cap loss in the renewal equation

Consider any nonnegative Y of weak first moment satisfying
$$
        Y\le R|f|,\qquad \psi=Y-LY\in L^1 .
$$
Use $H(t)=\int\min(Y,e^t)\,dm$. Then
$$
          H(t)-\mathbb E H(t-Z)\longrightarrow\int\psi\,dm
                                      \qquad(t\to\infty).        \tag{6}
$$
Replacing Y under the cap by $LY$ incurs the stated limit,
by domination by $|\psi|$. Writing $U_g=L_gY$, the remaining
error is the integral of the loss in adding capped functions.
For two nonnegative values $a,b$ this loss at cap x is
$$
  \min(a,x)+\min(b,x)-\min(a+b,x)
     \le \min(a,b,x)\mathbf1_{\max(a,b)>x/2} .
$$
Apply successively with $a=\sum_{h<g} U_h,\ b=U_g$.
By the weak sum inequality in §3 the weak first moment of a
is bounded uniformly, and that of b is $O(\pi_g)$. For
each fixed g integrate the bound in layers $s x$ for
$0<s<1$. The integrand is bounded by
$C_f\min(1,\pi_g/s)$, using the maximum test and $b>sx$
respectively. For each fixed s it tends to zero by (5)
and a finite union bound. Since
$\sum_g\pi_g(1+|\log\pi_g|)<\infty$, dominated convergence
justifies the whole sum. The branch caps integrate to
$\mathbb E H(t-Z)$ by the affine substitutions. This proves
(6).

The function H is Lipschitz with derivative
$e^t m\{Y>e^t\}$ almost everywhere by the weak bound.
For any $t_i\to\infty$ take a locally uniform subsequential
limit h of $H(t_i+\cdot)-H(t_i)$. The Lipschitz bound and
finite first moment of Z allow passage to
$$
                h(t)-\mathbb E h(t-Z)=\int\psi\,dm.
$$
For every shift b the difference $h(t+b)-h(t)$ is bounded,
continuous and satisfies the homogeneous equation. Iteration
gives period $-\log(1-\theta)$ by comparison of adjacent
probabilities of an n-fold geometric sum. Their differences
tend to zero in sum norm. For instance, reveal the counts
of gaps in $\{1,2\}$ and all other gaps, then use the
binomial first difference bound on the remaining twos.
The homogeneous equation gives the second period
$\log(3\theta)$.

For irrational ratio, every shift difference is constant,
so h is linear of slope $\int\psi/d$. This gives
$H(t+b)-H(t)\to b\int\psi/d$ for fixed b, and hence
$$
            \lim_{x\to\infty}x\,m\{Y>x\}=\int\psi\,dm/d           \tag{7}
$$
by upper and lower averages on small intervals in log x
and monotonicity of the original tail. In the rational
case let a be the greatest common real divisor of the two
periods. Every shift difference is a-periodic, so
$h(t+a)-h(t)$ is invariant under every shift and constant.
Since all Z are multiples of a, the inhomogeneous equation
gives this constant as $a\int\psi/d$. Thus
$H(t+a)-H(t)\to a\int\psi/d$, proving the log average
version of (7). If this mean is zero the tail itself
vanishes by monotonicity and the average on $[t-a,t]$.

## 5. Identifying the constant after cancellation

Take $F=R f$, possibly complex, and $Y=|F|$. The identity
$F=f+LF$ follows by absolute convergence. Put
$$
       \psi_n=|S_{n+1}|-L|S_n|,\qquad
                       S_n=\sum_{0\le j<n}L^j f .
$$
Then $\psi_n\le|f|$ and
$\psi_n\to\psi=Y-LY$ almost everywhere by domination in
the branches by $L R|f|$. The Cesàro averages of the
integrals telescope to $\|S_n\|_1/n$, which tends to
$\delta(f)$. Indeed $S_n/n$ differs from f by a difference
$u-Lu$, giving the lower bound. For the upper bound the
averages are contractive and annihilate each such difference
in the limit. Reverse Fatou applied to the Cesàro averages
therefore gives
$$
                  \delta(f)\le\int\psi\,dm\le\|f\|_1 .
$$
In particular $\psi\in L^1$, so (7) applies in its indicated
form.

For $u\in L^1$, (1) gives $L^n u\to0$ almost everywhere,
hence $R(f-u+Lu)=F-u$. Addition of an integrable function
leaves the large weak tail constant unchanged. This follows
by using thresholds $(1\pm\varepsilon)x$ for F and
$\varepsilon x$ for $|u|$ and then decreasing $\varepsilon$.
The same proof works for the log average. Applying the upper
bound to $f-u+Lu$ and taking the infimum now gives
$\int\psi=\delta(f)$. This proves (2). For real f apply
(7) also to $(|F|\pm F)/2$ to obtain the directional limits.

## 6. Log averages throughout the positive drift range

Here assume only $d>0$, allowing $\theta\le\alpha_0$.
Use additionally [PR 231, ERGODIC (1)][E]. For every
$f\in L^1$ we still have
$$
       \lim_{T\to\infty}\frac1T\int_0^T
                   e^t m\{|R f|>e^t\}\,dt=\frac{\delta(f)}d .    \tag{8}
$$
Thus vanishing of the full weak tail is equivalent to
$\delta(f)=0$ throughout this range. Indeed vanishing
implies zero average. Conversely, if $f=u-Lu$ with
$u\in L^1$ then $R f=u$ almost everywhere by (1).
Every f in the closure of these differences has vanishing
tail by (1) and approximation.

To prove (8), the left side before taking the limit differs
by $O(T^{-1})$ from $T^{-1}\int\min(|R f|,e^T)\,dm$.
By (1), replacing f by a bounded approximation in $L^1$
costs at most a constant times the norm error in the
upper limit. Thus suppose f bounded. Use $A_j=L^j1$.
At trits sampled from $\mu$, with underlying j-gap word w,
$$
             \frac{\log A_j}{j}\longrightarrow d
                                           \quad\text{in probability}.
$$
Indeed $A_j\ge b_w$ and the strong law applies to $\log b_w$.
The expectation of $\log(A_j/b_w)$ is the conditional
entropy of j gaps given the first j trits. This is $o(j)$ by
ERGODIC since $H(\theta)/\theta<\log3$.

For $0<\varepsilon<1/2$ take
$n_\pm=\lfloor (1\pm\varepsilon)T/d\rfloor$.
The upper part of the series satisfies
$$
    \sum_{j\ge n_+}\int\min(L^j |f|,e^T)\,dm=o(1).
$$
For each j use the bound
$\mathbb E_{\rm words}\min(\|f\|_\infty,e^T/b_w)$,
which decays exponentially in j by a Chernoff lower
deviation bound for $\log b_w$. Thus in the cap integral
$R f$ may be replaced by $S_{n_+}$, and then by $S_{n_-}$
at additional cost $O_f(\varepsilon T+1)$ by contraction.
Finally
$$
   \int (|S_{n_-}|-e^T)_+\,dm
       \le \sum_{j<n_-}
          \int (\|f\|_\infty A_j-e^T/n_-)_+\,dm =o(T).
$$
For nonzero f, each integral for large j is at most
$\|f\|_\infty$ times the $\mu$-probability that
$\log A_j>(1+\varepsilon/2)dj$, since the tested threshold
has log at least this large for large T. Use the preceding
convergence in probability and Cesàro averaging. Thus (8)
follows from $\|S_{n_-}\|_1/n_-\to\delta(f)$ and decreasing
$\varepsilon$. No pointwise-in-x tail equivalent is drawn
here for $\theta\le\alpha_0$.

All potential tests above are invariant under changing f on
a Haar-null set. The next section fixes the literal summands
on the positive integers.

## 7. An ordinary-integer trace

Return to $\theta=3/4$. For a positive odd integer x let
$$
    Sx=(3x+1)2^{-v_2(3x+1)},\qquad
    U_j(x)=\prod_{i<j}\frac{3S^ix}{3S^ix+1},\qquad
                  g(x)=\lim_j U_j(x)/x .
$$
These products have the same limit as the products over all
odd departures of the shortcut orbit. Thus $g(x)>0$ exactly
on unbounded orbits by [TRIT](../harmonic/TRIT.md) with
its stated inputs. For any bounded pointwise f and odd
positive y, take its trit values on the corresponding
positive addresses. We have
$$
      \frac{R f(y)}{y^2}
        =\sum_{\substack{x>0\ {\rm odd},\ j\ge0\\ S^j x=y}}
                    \frac{U_j(x)^2}{x^2}\, f(x).                 \tag{9}
$$
Indeed the inverse gaps at an odd positive terminal
are exactly its odd positive preimages with their actual
gaps. Their products of b are the **squared** real slopes,
$(y U_j(x)/x)^2$. The series converges absolutely. A
nonperiodic y receives at most one term per x. For periodic
y repeated terms decay by the square of a fixed cycle
product strictly below one.

A component C is a class of odd starts whose paths meet
at possibly different times. Choose an unbounded component
if one exists, with any anchor a. Then by dominated convergence
$$
        \lim_{j\to\infty}\frac{R f(S^j a)}{(S^j a)^2}
               =\sum_{x\in C}g(x)^2 f(x).                       \tag{10}
$$
In particular, omitting periodic outputs,
$$
 \boxed{\displaystyle
       \limsup_{\substack{y\to\infty,\ y\ {\rm odd}\\
                                 y\ {\rm nonperiodic}}}
         \frac{R1(y)}{y^2}
         =\sup_{C\ {\rm unbounded}}\sum_{x\in C}g(x)^2 .}        \tag{11}
$$
The empty supremum is zero. To see the upper bound, cut
the $x^{-2}$ sum at any fixed X. If no start through X
reaches y the tail alone suffices. Otherwise pass along
a subsequence to one fixed such start, whose path must
be unbounded for y to tend to infinity, and use (10).
The lower bound is immediate from (10), including the
empty case since there are arbitrarily large nonperiodic
odd multiples of three. For unbounded C the charge in
(10) defines a finite positive measure $\sigma_C$ with
$L^*\sigma_C=\sigma_C$, by changing variables over odd
preimages and using $g(x)=(3/2^{v_2(3x+1)})g(Sx)$.
It is singular to Haar. No argument excluding such
charges is given here.

[B]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_BOUNDARY.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md
