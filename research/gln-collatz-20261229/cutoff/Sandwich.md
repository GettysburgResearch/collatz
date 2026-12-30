# Two pointwise polynomials for any later event

**Explore · PROPOSED · source-qualified.** The inputs are
[Ordinary](Ordinary.md) and [Separation §1](Separation.md).
No continuity or density of the event is required.

Use the interval $x=A+v$, $0\le v<N$, with d, $\kappa$
and $t_*$ as in (S3) and (O2). Let f be any $[0,1]$-valued
function of the final state and grade at $t_*$, or any of
the extended tests covered by Ordinary. Write $m_f$ for
the uniform mean on this interval. With
$\epsilon=C\exp(-c d^{1/25})$ there exist real polynomials
$L,U$ on $v\bmod N$ such that
$$
 \begin{gathered}
             L(v)\le f(A+v)\le U(v)\quad\text{at every v},\\
      m_f-\epsilon\le\widehat L(0)
             \le\widehat U(0)\le m_f+\epsilon,\\
       \|\widehat L\|_1+\|\widehat U\|_1\le 4+2N^\kappa.          \tag{S5}
 \end{gathered}
$$
The polynomials can each use at most $N^{o(1)}$ terms
with a constant factor adjustment in $\epsilon$.
The pointwise inequalities include the exceptional inputs
of every block approximation used in the proof of (O2).

## 1. Minimax

Write $\eta=N^{-\kappa}$. Let $\mathcal P$ be the compact
convex hull of $\cos(2\pi kv/N+\theta)$ with $0<k<N$
and arbitrary phase. Every P in it has zero mean and
Fourier absolute sum at most one. For every probability
$\omega$ on the interval we have
$$
     \min_{P\in\mathcal P}
        \mathbb E_\omega\big(f(A+v)-\eta^{-1}P(v)\big)
               \le m_f+\epsilon .
$$
Indeed when every nonconstant character has expectation
of modulus at most $\eta$, take $P=0$ and use (O2).
Otherwise one cosine already subtracts more than one.
By minimax a single P works for all point masses.
This gives $U=m_f+\epsilon+\eta^{-1}P$.
Apply the same argument to $1-f$ for L. To keep just
$O(\eta^{-2}\epsilon^{-2}\log N)$ terms take empirical
mixtures approximating P uniformly to $\eta\epsilon$
as in Separation §3, increasing the outer tolerances by
$\epsilon$. The norm bounds follow for large N.

## 2. A separation with a constant margin

Take $A=1$ and the **finite** event $E_N$ of Separation.
Failure of ordinary Collatz is equivalent to the following
statement. There exist $\delta>0$ and arbitrarily large N
with a real trigonometric polynomial P on $v\bmod N$
satisfying
$$
   \widehat P(0)=0,\qquad
   P(v)\ge-1\ \text{everywhere},\qquad
   P(v)\ge\delta\ \text{if }1+v\in E_N,\qquad
   \|\widehat P\|_1\le N^\kappa,                                 \tag{S6}
$$
and at most $N^{o(1)}$ frequencies along the sequence.
In the failure direction this holds for all sufficiently
large N, even with $E_N$ replaced by all successful starts.

Indeed use the upper polynomial for convergence in (S5),
subtracting its constant term. The nonconstant part has
Fourier cost at most $N^\kappa$ by construction. Under
failure its constant term before subtraction is bounded
away from one by [Components](Components.md), so (S6)
follows. Conversely (S6) implies $|E_N|/N\le1/(1+\delta)$
by averaging. But by [Samples §3](Samples.md) the ratio
tends to $d_1$. The lower bound everywhere is essential
in this reverse argument.

This reduces the problem to ruling out a one-sided
inequality on explicitly finite successful sets. It is
not enough to show that each individual harmonic is
small on average over those sets. The number and absolute
sum of the coefficients in (S6) are allowed to grow.
There is no construction or exclusion of (S6) here.
