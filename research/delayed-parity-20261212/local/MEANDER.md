# A Brownian meander under volume sampling

**PROPOSED written theorem.** Take the nested cell
densities $Z_j$ of [PROCESS §1](PROCESS.md), with
$a_j=\min(m_j/\nu,2k_j)\sim\beta j$ and $\beta>0$.
Let H be Haar probability on $\mathcal S$. For each n
sample a point Y with law
$$
         H(\cdot\mid E_{\lfloor a_n\rfloor})
$$
on the decreasing sets from [CORE](CORE.md). Then
$$
 \boxed{\displaystyle
    \left(\frac{Z_{\lfloor ns\rfloor}(Y)}{2\sqrt n}\right)_{s\ge0}
                     \ \Longrightarrow\ (V_s)_{s\ge0} .}         \tag{1}
$$
The convention is linear interpolation on compact
times. Through time one, V has the law of a Brownian
meander of variance rate $\beta/2$. After one, continue
as independent Brownian increments of the same variance
rate from $V_1$, stopping and remaining at zero at
the first visit to zero. In particular
$$
        \Pr(V_s>0)=1/\sqrt s\quad(s\ge1),\qquad
        V_1/\sqrt\beta\ \text{has density }2x e^{-x^2}
                                              \quad(x>0).
$$
This describes the local density of the original
stationary measure under a change of sampling law.
We use [BESSEL](BESSEL.md), PROCESS and CORE with their
stated inputs.

## 1. Up to the conditioning time

Write $Y_j=Z_j/(2\sqrt n)$ for the observations
on the probability space, with n understood. These
are a martingale under H. Set $C=C_{a_n}$ in the
**cell** version of CORE §2. By CORE (7), conditioning
H on C instead changes the law by $o(1)$ in total
variation, also for observations after date n.
Work with this conditioning first.

On the observation field $\mathcal F_n$ we have
$$
    \frac{dH(\cdot\mid C)}{d\mu}
                   =\frac{1_C}{H(C)Z_n}.
$$
Here $\mu$ is the stationary law. Under $\mu$ the
density on the right is uniformly integrable by
CORE (6), and $1_C\to1$ in probability. Thus
PROCESS (2) and CORE (7) give convergence through
time one to the law of $\mathcal R_{\beta s}$ biased by
$$
                       \frac{\sqrt{\pi\beta}}{2\mathcal R_\beta}.
                                                                  \tag{2}
$$
This probability has continuous paths. To see its
meander description directly, recall BESSEL (6)
$$
       p_t(x,y)=\frac1{\sqrt{\pi t}}
                 \left(e^{-(x-y)^2/t}-e^{-(x+y)^2/t}\right)
                           \qquad(x,y>0),
$$
the Brownian transition kernel of variance rate
$1/2$ killed at zero, by reflection. The radial
kernel from x is $(y/x)p_t(x,y)$. For $x>0$ the
killed law started at x and conditioned on survival
through time $\beta$ is the radial law started there
biased by
$$
                 \frac{x}{\operatorname{erf}(x/\sqrt\beta)}
                        \frac1{\mathcal R_\beta}.
$$
Indeed the change factors telescope and the integral
of $p_\beta(x,\cdot)$ is $\operatorname{erf}(x/\sqrt\beta)$.
Couple the radial laws by a common three-dimensional
Brownian motion whose initial point tends to zero.
Their reciprocal terminal radii are uniformly
integrable because the three-dimensional Gaussian
density is bounded. Thus sending $x\downarrow0$
gives exactly (2). This is the claimed meander,
after setting radial time to $\beta s$.

## 2. Additional observations

Consider a mixed monomial in the $Y_{\lfloor ns_i\rfloor}$
at increasing positive times, with positive integer
powers $p_i$. If the last time $s_r\ge1$, the monomial
is measurable at $j=\lfloor ns_r\rfloor\ge n$ and
has at least one factor $Z_j$. Its expectation under
$H(\cdot\mid C)$ is
$$
  \frac1{2\sqrt n\,H(C)}
      \mathbb E_\mu\!\left[
           1_C\,Y_j^{p_r-1}\prod_{i<r}
                              Y_{\lfloor ns_i\rfloor}^{p_i}
                         \right].
$$
By the positive moment convergence in PROCESS its
limit is
$$
       \frac{\sqrt{\pi\beta}}{2}
           \mathbb E\!\left[\mathcal R_{\beta s_r}^{p_r-1}
                            \prod_{i<r}\mathcal R_{\beta s_i}^{p_i}
                     \right].                                   \tag{3}
$$
This is precisely the moment for the meander continued
by stopped Brownian motion. The monomial vanishes
if the continuation has been killed by $s_r$, and
on the remaining paths the killed kernels after
time one supply a factor $\mathcal R_{\beta}/
\mathcal R_{\beta s_r}$ relative to the radial law.
Multiplying by (2) gives (3).

For clarity, monomials supported only before one
also converge in expectation in §1's argument.
At any fixed $s>0$ and $p>1$, changing to the
unconditioned volume gives
$$
  \mathbb E_{H(\cdot\mid C)}Y_{\lfloor ns\rfloor}^p
      \le\frac{1}{2\sqrt n H(C)}\,
                 \mathbb E_\mu Y_{\lfloor ns\rfloor}^{p-1}=O_{p,s}(1).
$$
Hölder now covers all needed uniform integrability.
The limiting law at finitely many times has finite
exponential moments, by (2) with a small extra
power of the reciprocal and Gaussian bounds.
Thus the mixed moments determine all its laws.
Also for $s\ge1$, by the same telescoping as in
(3), survival probability is
$(\sqrt{\pi\beta}/2)\mathbb E[1/\mathcal R_{\beta s}]
=1/\sqrt s$. The stated Rayleigh density at one
follows directly from (2).

## 3. Tightness after time one

Take $1\le s<t$, $u=\lfloor ns\rfloor$,
$v=\lfloor nt\rfloor$, and an even integer $p\ge4$.
For any $\eta>0$, by Doob's inequality under H,
$$
 \Pr_{H(\cdot\mid C)}\{\max_{u\le j\le v}|Y_j-Y_u|>\eta\}
       \ll_p \eta^{-p} H(C)^{-1}\mathbb E_H (Y_v-Y_u)^p .         \tag{4}
$$
The moment multiplied by $2\sqrt n$ is exactly
$$
   \mathbb E_\mu\left[
         \frac{(Y_v-Y_u)^p-Y_u^p}{Y_v}+Y_u^{p-1}\right] .         \tag{5}
$$
Interpret the quotient as a polynomial after cancellation.
This identity just changes the measure on each of the
two observation fields. The limit of (5) is the same
expression for $x=\mathcal R_{\beta s}, y=\mathcal R_{\beta t}$
by PROCESS. Given x, use the radial transition to see that
the conditional mean is
$$
       \frac1x\,\mathbb E_x |W_{h\wedge\tau}-x|^p,
               \qquad h=\beta(t-s),
$$
where W is Brownian motion of variance rate $1/2$
from x and $\tau$ is its first zero. Indeed the
missing mass of $p_h(x,\cdot)$ contributes exactly
the stopped value at zero. The conditional mean
is $O_p(h^{p/2}/x)$ by the Brownian maximal bound.
Since $\mathbb E[1/\mathcal R_{\beta s}]\ll 1/\sqrt{\beta s}$,
the upper limit of (4) is $O_{p,\eta,\beta}((t-s)^{p/2})$.

Sum this estimate on a finite mesh and refine after
$n\to\infty$ as in PROCESS §2. This gives tightness
with continuous limits on compact time intervals
starting at one. Together with the first interval
it proves (1) under $H(\cdot\mid C)$ and hence under
the original conditioning by total variation.
The moment calculations here only require convergence
in distribution under the latter conditioning.
