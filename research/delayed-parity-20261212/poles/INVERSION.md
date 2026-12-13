# Recovering ordinary basin densities from the nonzero poles

**PROPOSED written results.** Use the maps $T(2u)=u$,
$T(2u+1)=3u+2$ and $S$ advancing between positive odd states,
as in [TRACE](TRACE.md). Assume the inputs of
[LATTICES §§1–3](LATTICES.md). We need no information about
$F$ at zero. Even **only** the residues at the nonzero
multiples of $2\pi i/\log(4/3)$ determine the full density of
starts reaching one. Thus they detect a single escape as well
as a new cycle.

## 1. The inversion

For a slope $R=P/Q$ in lowest terms with $P,Q>0$ and
$\delta_R=P\log 2-Q\log 3>0$, put
$$
 d_R=\sum_{C:\, n_C/p_C=R}d_C,\quad \nu=\tfrac12\log(4/3),
 \quad \omega=2\pi/\delta_R,\quad
 c_j=\operatorname{Res}_{z=ij\omega}F(z)\quad(j\ne0),
 \qquad c_0=0 .
$$
Use zero for regular points. Then
$$
 \boxed{\displaystyle
  -\lambda_{\min}\big[(c_{s-t})_{0\le s,t<N}\big]
                   \ \nearrow\ \nu d_R .}                         \tag{1}
$$
This works without knowing the multipliers $m_C$ within a slope.
In particular take $R=2$, when $d_R$ is precisely the density
reaching one. All positive starts converge if and only if that
limit equals $\nu$. This last implication uses positive density
of every nonempty component. No independent proof of the lower
bound $\nu$ is known here.

Indeed, write $B_N$ for the displayed Hermitian matrix and
$f_N(\theta)=(1,e^{-i\theta},\ldots,e^{-i(N-1)\theta})^t$.
On a period D for the slope from LATTICES §3, project
$D^{-1}\Lambda_R|_{[0,D)}$ under $t\mapsto\omega t\bmod 2\pi$
to a measure $\mu$ on the angle circle. In the absence of that
slope use the zero measure. Since $D/\delta_R$ is an integer,
(5) there yields
$$
           B_N+\nu d_R I=\int f_N f_N^*\,d\mu .
$$
Here $\mu$ has mass $\nu d_R$ and is singular with respect to
arc length, including after this finite projection. The least
eigenvalue of the right side decreases with N by the variational
principle and is nonnegative. Its Rayleigh quotient at
$f_N(\phi)/\sqrt N$ is the Fejér mean of $\mu$ at $\phi$,
tending to zero at a.e. angle. For instance at any point
with $\mu([\phi-h,\phi+h])=o(h)$ apply the bound
$O(\min(N,1/(Nh^2)))$ on dyadic shells. This proves (1).

With the closed support input [CONTENT (1)][C], the error
in (1) is $O_R(e^{-c_R N})$ for some $c_R>0$. Choose an
angle $\phi$ in an open gap. Use the degree $N-1$ polynomial
$((1+e^{i(\theta-\phi)})/2)^{N-1}$ in the Rayleigh quotient.
Its modulus is exponentially small on the support, and the
squared norm of its coefficient vector is at least $1/N$ by
evaluating at $\phi$. This estimate is for exact residues.
It supplies no rate for computing them by a finite k cutoff.

## 2. Most eigenvalues give the same answer

Still using [CONTENT (1)][C], for every fixed $A>0$ all but
$$
                    O_{R,A}(N\log\log N/\sqrt{\log N})
$$
eigenvalues of $B_N$ lie in
$[-\nu d_R,-\nu d_R+(\log N)^{-A}]$. When the slope occurs,
the largest eigenvalue is $\gg_R\sqrt{\log N}$.

In fact, the support of $\mu$ is covered by
$O_R(N/\sqrt{\log N})$ arcs of radius $1/N$, by the
neighborhood length bound in CONTENT applied to the finitely
many scaled and translated sets. At each center keep the
first q Taylor vectors of $f_N$. The span of all these vectors
has rank at most $O_R(qN/\sqrt{\log N})$. For P the orthogonal
projection on this span, Taylor's integral remainder gives
$\|(I-P)f_N(\theta)\|^2\le N/(q!)^2$ on every such arc. Thus
$$
     \operatorname{tr}((I-P)(B_N+\nu d_R I))
                      \le N\nu d_R/(q!)^2 .
$$
Take $q=\lceil\log\log N\rceil$ for the concentration claim.
By the variational principle the sum of the eigenvalues of
the shifted matrix outside its largest $\operatorname{rank}P$
is at most this trace. For the largest eigenvalue take $q=2$,
since then at least three quarters of the full trace
$N\nu d_R$ is carried by the largest $O_R(N/\sqrt{\log N})$
eigenvalues.

## 3. Reading the inputs from finite sums

Use $g(t)=e^{-t^2/2}/\sqrt{2\pi}$ and the numbers
$$
       A_k=\sum_{\substack{1\le x\le2^{20k}\\ x\text{ odd}}}
           \frac{a_{S^k x}}x g(\sqrt k-t_k(x)) ,
       \qquad a_y=\log(1+1/(3y)),\quad
       t_k(x)=\sum_{l=0}^{k-1}a_{S^l x}.
$$
For each fixed $j\ne0$,
$$
       c_j=e^{(j\omega)^2/2}
          \lim_{K\to\infty}\frac1K\sum_{k=1}^K
                     A_k e^{-ij\omega\sqrt k}.                     \tag{2}
$$
The normalization is unfavorable for computation at large
frequencies. One can also replace g by $e^{-|t|}/2$ and
the prefactor by $1+(j\omega)^2$. In either case the finite
inputs can alternatively be obtained to exponentially small
absolute error in k from the joint real and ternary expression
of TRACE (2), truncating both gaps and source as in its §2.

Indeed $A_k=(g*\Lambda)(\sqrt k)+o(1)$ by TRACE §§4–5.
The convolution is a uniform sum of continuous periodic
functions over slopes. Its mean coefficient at $j\omega$
is $\widehat g(j\omega)c_j$ by LATTICES (5). On sampling
at $\sqrt k$ this mean is unchanged. For any fixed real
$v\ne0$, $\sum_{k\le K}e^{iv\sqrt k}=O_v(\sqrt K)$ by comparing
to the integral and integrating by parts. Apply this to
trigonometric polynomial approximations of the finite partial
sums, then pass to the uniform limit. In (1)–(2) the limit in
K precedes the one in N.

## 4. Independence across slopes

For the sharp window $W_k$ of LATTICES, put
$w_R(t)=\Lambda_R((t,t+a])/a$, $a=\log(4/3)$. Its empirical
law converges to the law of
$$
                           \sum_R w_R(U_R),
$$
where the $U_R$ are **independent**, uniform on the respective
periods $D_R$ of the slopes that occur. In particular
$$
    \liminf W_k=\sum_R \min w_R,\qquad
    \limsup W_k=\sum_R \max w_R .
$$
To check the independence, $\alpha=\log 2/\log 3$ is irrational,
hence transcendental by the Gelfond–Schneider theorem applied
to $3^\alpha=2$. A rational relation among finitely many
$1/D_R$ would give a rational function vanishing at $\alpha$
of the form $\sum_R r_R/(P\alpha-Q)$ with rational coefficients.
The poles are distinct, so all coefficients must vanish.
The exponential sum estimate from §3 proves uniform joint
distribution on every finite product of the circles. Use uniform
convergence of the continuous sums, as in LATTICES §5, to pass
to the full law. Every choice of phases on finitely many of
the circles is approximated arbitrarily late, which gives the
two extrema formulas. This is independence of time averages
over k, with no probabilistic assumption on ordinary orbits.

[C]: https://github.com/GettysburgResearch/collatz/blob/5d9522ba4b2f602a228cb3560ee9b20d4cf57dff/research/integer-fibres-20261212/spectrum/CONTENT.md
