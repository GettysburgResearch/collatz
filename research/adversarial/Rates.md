# Exactly which real multipliers retain correlations?

**Explore · PROPOSED, source-qualified.** A consequence of
[Resonance (2)](Resonance.md), with its stated inputs.
We obtain the full interval of subsequential correlations
for every fixed positive real multiplier. In particular
the exceptional set in [Exceptional §2][exc] has an exact
arithmetic criterion, and **every intermediate size of the
limsup occurs**.

Use the ordinary shortcut and a bounded real outcome f as
in Resonance, with limiting variance $V=p_{f^2}-p_f^2>0$.
The visit-to-5 indicator works without assuming a
counterexample. The indicator of reaching one works only
if a counterexample exists, under the same mean and positive
basin hypotheses. Define
$$
      C_N(\lambda)=\mathbb E_{N\le x<2N}
                   f(x) f(\lfloor\lambda x\rfloor)-p_f^2 ,
       \qquad \lambda>0,
$$
using integers N through **all** sufficiently large values.
Use $\gamma,\nu,\rho$ of Resonance and natural logs.
For $\lambda\notin G=2^{\mathbb Z}3^{\mathbb Z}$ put
$$
 D(\lambda)=\limsup_{|q|\to\infty}\,
      \max_{p\in\mathbb Z}\frac{-\log|\lambda-2^p3^q|}{q^2}.
$$
This is also the limsup of
$-\log\|q\gamma-\log_2\lambda\|_{\mathbb R/\mathbb Z}/q^2$,
by comparison of distances on a fixed compact interval.
For $0<D<\infty$ set
$$
   M(D)=\sup_{t\ge0}\mathbb E\operatorname{erfc}\!
         \left(\left|\rho\sqrt{\nu/D}+\sqrt{t/2}\,Z\right|\right),
          \qquad Z\sim{\cal N}(0,1).
$$
Set $M(0)=0$, $M(\infty)=1$.

**Theorem.** The cluster set of $C_N(\lambda)/V$ is
$$
         \begin{cases}
          \{1\}, &\lambda\in G,\\
          [0,M(D(\lambda))], &\lambda\notin G.
         \end{cases}                                             \tag{1}
$$
The function M is continuous and strictly increasing on
the extended half-line. In each open interval of positive
multipliers and for every $D\in(0,\infty]$ there are
uncountably many choices outside G giving this D.

## 1. Optimization in sample size

For a fixed exact resonance, (1) is immediate from Resonance.
Otherwise any nonzero limit of the weight requires, on a
subsequence, $A=-\log|\lambda-2^p3^q|\to\infty$ with
$|q|\to\infty$ and $q^2=O(A)$. Put $L=\log N$. When $L\le A$
the largest possible weight for this approximant is obtained
at $L=A$ allowing a continuous parameter. When $L\ge A$
substitute $t=L/A-1$ in Resonance (1). The weight is then
exactly the expression in the supremum defining $M(A/q^2)$.
Conversely, for approximants with $A/q^2\to D(\lambda)>0$
and any fixed t, choose N nearest $\exp((1+t)A)$. This gives
that expression in the limit, including at $D=\infty$.
Thus the limsup assertion follows from continuity and
monotonicity of M.

For these properties, the expectation is continuous in t
and the center, and $O(t^{-1/2})$ uniformly in the center
at large t by the normal density. At fixed t it decreases
strictly in the nonnegative center by integration on
symmetric intervals, or directly at $t=0$. It tends to
zero as the center grows, uniformly over bounded t.
This proves continuity including the two endpoints.
The supremum for each finite center is attained at a
finite t, giving strictness by testing the same t at a
smaller center.


There is always a subsequence of independence outside G
by [Slopes §6](../exclude-escape/Slopes.md) and the stated
rational case there. Alternatively, if the weight stayed
bounded below for every sufficiently large N, the constants
in Resonance (3) could be chosen uniformly. The approximants
for N and $N+1$ would coincide eventually by rational
separation, forcing $\lambda\in G$. Since successive values
of $C_N(\lambda)$ differ by $O(1/N)$ by boundedness, this
proves the whole interval (1).

## 2. Prescribing the maximum

We only use a finite irrationality exponent for $\gamma$,
so [Baker–Wüstholz, Theorem 10][bw] suffices. For fixed
constants $c_0>0,\ K\ge1$ we have
$$
                   \|m\gamma\|\ge c_0 |m|^{-K}
                                \qquad(0\ne m\in\mathbb Z).
$$
Every interval on the circle of length $\eta$ contains a
positive multiple $m\gamma\bmod1$ with $m\ll\eta^{-K-1}$.
Indeed choose $1\le h\le 4/\eta+1$ with $\|h\gamma\|<\eta/2$
by pigeonholing, and use at most $1+1/\|h\gamma\|$ multiples
of h.

Work in a chosen open interval of log coordinates of length
less than one. Start with arbitrarily large positive $q_1$
and $p_1\in\mathbb Z$ putting $z_1=p_1+\gamma q_1$ well
inside this interval by irrational rotation. For finite
prescribed $D>0$ put $a_j=\exp(-D q_j^2)$.
Choose the increment $q_{j+1}-q_j>0$ and $p_{j+1}$ so the
increase of $z_j$ lies in either $[a_j,2a_j]$ or $[4a_j,5a_j]$
at will. We may and do take
$$
             \log q_{j+1}\le C D q_j^2
$$
for an absolute C by the interval estimate for sufficiently
large $q_1$.

Also $q_{j+1}-q_j\gg a_j^{-1/K}$ by the
lower bound. The series of increases converges, with
$z=\lim z_j$ and $a_j\le z-z_j\le6a_j$. Choosing $q_1$
sufficiently large keeps z in the prescribed interval,
and two different binary choices give different limits
if the first admissible increment is fixed for each choice.

For $q_j\le |q|<q_{j+1}$ and $q\ne q_j$, first consider
$|q|\le C' q_j$ for a fixed large constant $C'$.
Compare to $q_j$ by the lower bound to see that
$\|q\gamma-z\|\gg_{C'} q_j^{-K}$.
For $|q|>C'q_j$ compare instead with $q_{j+1}$.
The distance is $\gg q_{j+1}^{-K}$, so its negative log
divided by $q^2$ is at most $KCD/(C')^2+o(1)$.
Choose $C'$ so this is strictly below D. This handles
both signs of q. The selected $q_j$ attain D in the
limit. For $D=\infty$ use $a_j=\exp(-j q_j^2)$, requiring
only the lower conclusion on the limsup. None of the
constructed limits can lie in $\mathbb Z+\gamma\mathbb Z$
by the irrationality estimate. Take $\lambda=2^z$.

The resulting classification is compatible with either
answer to Collatz. A full affirmative proof via covariance
would require ruling out positive variance specifically for
the hit-one mark. The same correlation formula also holds
for nonconstant marks with a finite exceptional set of edges.

[exc]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/EXCEPTIONAL.md
[bw]: https://me.aau.at/~cheuberg/publications/pdf/nt98.pdf
