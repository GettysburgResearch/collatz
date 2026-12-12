# A local limit law with every minimum kept separate

**PROPOSED.** Use the section, sparse set V and actual first-visit
labels $(y,d)$ of [FLOW](FLOW.md). The only external analytic input
to the first three sections is Tao's white-point estimate via
[MARKED](MARKED.md). We include the renewal argument to specify
the strength of the limit, in particular the lack of conditioning
on an endpoint with tiny probability.

Use natural logarithms and set
$$
 u=\log(4/3),\quad v=\log(2/3),\quad w=\log4,\quad
 b=w+u+2v=3u,\qquad s^2=u^2+2v^2+(u+2v)^2 .
$$
For $t>0$ define the Gaussian weights on integers
$$
 G_t(k)=\frac{\exp(-(k-t/b)^2/(2t s^2/b^3))}
                        {\sqrt{2\pi t s^2/b^3}} .
$$
For integer $X\to\infty$, put $t=\log(3X)$ and use
$$
 P_X(y,d)=X^{-1}\#\{0\le x<X:L(x)=(y,d)\}.
$$
Let $A_{yd}$ and r be as in FLOW. Then
$$
 p_y=\frac1u\lim_{d\to\infty}A_{yd}=\frac4u\sum_{i\ge0} r_{yi}
$$
exists, and
$$
 \begin{split}
 \sum_{y,d}|P_X(y,d)-p_y G_t(d)|&\longrightarrow0,\\
 \sqrt t\ \sup_{d\ge0}\sum_y|P_X(y,d)-p_y G_t(d)|&\longrightarrow0.    \tag{1}
 \end{split}
$$
These are first-visit probabilities with any missed mass omitted.
In particular $p_y$ is the natural density of starts whose
first hit of V is y. For $V_*$ of FLOW, **every** starting
point is accounted for, $\sum p_y=1$, and (1) gives a joint
local limit law for the global minimum and the erasure count
before its first occurrence. No decision about the subsequent
fate of any minimum is used.

The clock is different from the number of odd departures or the
number of shortcut steps. Its center per input bit is
$\log 2/b=1/(3(2-\log_2 3))$, the threshold in [CLOCK](CLOCK.md).
For related results on ordinary minimum laws compare
[Weaver, paper 175](https://rstation.ai/problems/collatz/papers/175).
We give the argument in these coordinates independently.

## 1. The renewal kernel at a fixed erasure level

Write $K_0=(\delta_u+2\delta_v)/4$ and define
$$
       L_0=\sum_{j\ge0} K_0^{*j},\qquad P=\tfrac14\delta_w*L_0 .
$$
The scalar measure $L_0$ has mass four. P is the probability
distribution of the log increment up to and including one erasure
in the independent inverse-branch experiment of FLOW. It has
exponential moments in a neighborhood of zero. Its moment
generating function is
$$
            \frac{e^{zw}}{4-e^{zu}-2e^{zv}},
$$
so the mean and variance are b and $s^2$. The support contains
$w,w+u,w+v$, and $u/v$ is irrational by unique factorization
of powers of two and three. Thus P is nonlattice.

The full renewal sum $U=\sum_{n\ge0}K^{*n}$, with K from FLOW,
has coefficient of $J^k$ exactly
$$
                    U_k=L_0*P^{*k}\qquad(k\ge0).                    \tag{2}
$$
Split the word at successive erasures to see this, including the
final run with none. We give the estimates on $U_k$ used below.

For positive constants c and C,
$$
 U_k([z,z+1])\le \frac C{\sqrt{k+1}}
   \exp\!\left[-c\min\left(\frac{(z-kb)^2}{k+1},|z-kb|\right)\right].
                                                                         \tag{3}
$$
First tilt P by $e^{\lambda x}$, normalizing to mass one for
$|\lambda|\le\lambda_0$ small. Uniformly in these tilts the
convolution of k copies has concentration on any unit interval
$O((1+k)^{-1/2})$. Indeed majorize the translated interval by
a translated constant multiple of $(\sin(\epsilon x)/(\epsilon x))^2$
for small fixed $\epsilon$. Its Fourier transform has compact
support near zero. The tilted characteristic function on this
support is bounded in modulus by $e^{-c'\xi^2}$, uniformly by
the variance lower bound and the third moment upper bound.
Fourier inversion gives the estimate. Untilting on $[z,z+1]$
costs at most a constant times
$\exp(-\lambda(z-kb)+C' k\lambda^2)$. The extra $L_0$ in (2)
has uniformly bounded tilted mass. Choose $\lambda$ with the
sign of $z-kb$ and modulus a small constant times
$\min(1,|z-kb|/(k+1))$. This proves (3), including $k=0$.

Summing (3) over k gives a uniform bound on all unit intervals.
For $z\to+\infty$, terms with $|k-z/b|>M\sqrt z$ have total
upper limit tending to zero as $M\to\infty$. Their maximum
multiplied by $\sqrt z$ has the same property. Indeed the terms
with $k$ between $z/(2b)$ and $2z/b$ are bounded by Gaussian
tails after rescaling. The rest are exponentially small in $z+k$.
For negative z the whole sum is exponentially small as
$z\to-\infty$.

For continuous compactly supported scalar h,
$$
 \sup_z \left|
   (U_k*h)(z)-\frac{4\int h}{\sqrt{2\pi k s^2}}
                    e^{-(z-kb)^2/(2ks^2)}\right|=o(k^{-1/2}).       \tag{4}
$$
For a Schwartz function with compact Fourier support use Fourier
inversion. Outside any neighborhood of zero on that support
the characteristic function has modulus bounded strictly below one
by nonlattice support. Near zero center it, dilate frequency by
$1/\sqrt k$ and use the variance expansion and Gaussian domination
as above. The Fourier transform of $L_0$ tends to four at zero.
The error is an $L^1$ Fourier error, uniform in z. To extend to h
approximate by convolving h with a Schwartz approximate identity
of compact Fourier support and integral one. The error tends to
zero in $\sum_{j\in\mathbb Z}\sup_{[j,j+1]}|\cdot|$ by uniform
continuity on bounded sets and the Schwartz tail off a fixed
neighborhood of the support. This norm controls the scaled error
by (3) and also controls the integral.

## 2. Returning to vector-valued sources

Let f be smooth and compactly supported. Write $g=f*R$ as in
FLOW. Iteration of the exact defect identity gives
$$
                 f*\mu=U*g=\sum_{k\ge0} J^k(U_k*g).                 \tag{5}
$$
Indeed $f*\mu$ is uniformly bounded and vanishes sufficiently
far to the left. The remainder $K^{*n}*(f*\mu)$ tends to zero at
each t by the positive drift $b/4$ and the law of large numbers.
The series is absolutely convergent in the vector norm by (3)
and FLOW (4).

For an array h on labels let
$$
       \|h\|_{(t)}=\sum_{y,d}|h_{yd}|
                   +\sqrt t\ \sup_d\sum_y |h_{yd}|.
$$
For $t\to+\infty$ we claim
$$
 \left\|(f*\mu)(t)-
          \left(\frac4b G_t(d)\sum_i\int_{\mathbb R}g_{yi}\right)_{yd}
        \right\|_{(t)}\longrightarrow0 .                           \tag{6}
$$
For g with a single coordinate $(y,i)$ and continuous compact
support, use (4) at $k=d-i$ in the central region
$|k-t/b|\le M\sqrt t$. There $k=t/b+O_M(\sqrt t)$, giving
the displayed normal approximation with the factor $4/b$.
The fixed shift i of the Gaussian costs $o(1)$ in this norm.
Use (3) on the complement and then let M tend to infinity.

For general g the norm of the convolution operator on the right
of (5), evaluated at $t\ge1$, is controlled by a constant times
$$
       \sum_{j\in\mathbb Z}(1+|j|)\sup_{[j,j+1]}
                    \big(\|g\|_1+\|g'\|_1\big).                    \tag{7}
$$
Here is the detail for the maximum over d. Put
$a_{ji}=\sum_y\sup_{[j,j+1]}|g_{yi}|$. By the fundamental
theorem of calculus, $\sum_i a_{ji}$ is bounded by the unweighted
supremum in (7). In a given output coordinate d the shift from i
must have $k=d-i$. For $|j|\le t/2$ use (3) to bound each unit
interval mass by $O(t^{-1/2})$, uniformly in k. Otherwise use
the uniform mass bound and pay $\sqrt t\ll1+|j|$. For the sum
over d use the summed unit-interval bound. The Gaussian expression
in (6) obeys the same estimate. By FLOW (4) applied also to $f'$,
(7) is finite. Truncate to bounded real support with smooth
cutoffs and finitely many coordinates in this norm. The needed
uniform convergence on compacts follows from continuity of g
and its derivative in $\ell^1$. This proves (6).

## 3. Sharp cutoffs and normalization

In (6) we have $\int g=r\int f$ by FLOW. The desired test is
$f_0(a)=e^{-a}1_{a\ge0}$. On each fixed compact portion $[0,M]$
sandwich it, with zero extension, by nonnegative smooth compact
functions with arbitrarily small difference of integrals. Use
positivity of $\mu$, (6) for the difference and the bound on the
Gaussian in the displayed norm. For the remaining tail use
a nonnegative smooth compact majorant of $1_{[0,1]}$ translated
by each integer $j\ge M$ with coefficient $e^{-j}$, taking M
integral. For $j\le t/2$ the norms at $t-j$ control those at t
up to a fixed factor, and are bounded by (6). For $j>t/2$ the
unscaled vector norms are bounded by the unit-interval bound
on $\mu$ itself, so the tail costs $O(\sqrt t\,e^{-t/2})$.
This proves (6) for $f_0$.

At $t=\log(3X)$ the left-hand vector before subtraction is
exactly $P_X/3$ because $H(x)=3x+2$. Multiply by three and use
$b=3u$ to obtain (1). Its first line gives the density statement
by summing over d. The Gaussian sum tends to one. This also
proves that $p_y\ge0$ and gives the claimed total mass for $V_*$.

## 4. The individual criterion

For $V=\{0\}$, write $A_d=A_{0d}$. Then
$$
 \boxed{\quad
 \text{all positive starts reach 1}\quad\Longleftrightarrow\quad
                \lim_d A_d=\log(4/3).
       \quad}                                                       \tag{8}
$$
The reverse implication here additionally uses the
[ProofAtlas fixed-target positive lower density theorem](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html),
reported there as Lean checked. Its Lean build has not been
replayed in this packet. Indeed a failure yields a fixed odd
positive target not divisible by three on the same failed orbit,
by passing through an odd departure and stripping powers of two.
Every ordinary predecessor of that target fails as well. If the
fraction of failed odd starts tends to zero, the fraction of
failed positive starts tends to zero by splitting into any fixed
number of initial valuations and then bounding the remaining
geometric tail. This contradicts the external theorem. Here
ordinary iteration, shortcut iteration and passage to odd
representatives preserve the decision of reaching 1, by the
elementary removal of even steps and [Section.lean](Section.lean).
The forward implication requires no positivity input.

By (5) of FLOW the relevant series at zero is
$$
   4\sum_{z:\,\exists n,\ F^nz=0}
         \left(\frac{a(z)}{H(z)-1/2}-\frac{3/4}{H(z)}\right).
$$
The same series without restriction has value $\log(4/3)$.
The tail estimate controls truncation of an indicator **if known**.
It supplies no decision procedure for an unknown indicator in a
finite prefix. The equality in (8) is **open**. In particular
convergence in the local limit law does not imply that its mass
at the minimum zero is one.
