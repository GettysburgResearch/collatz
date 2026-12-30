# A power of the bit length in the number of ordinary powers

**Explore · PROPOSED · source-qualified.** Here is the strongest
concentration consequence of the interval approach in this pass.
We increase the number of powers in [Moving powers (M7)](MovingPowers.md)
from a very slow iterated logarithm to a positive power of the
bit length. We give up its comparison of the entire vector in
total variation. The new ingredients are [Five groups (G3)](FiveGroups.md)
and [the explicit mean value argument (V3)](Moments.md).
For the asymptotic assertions use the same Arcsine and density
inputs as in Moving powers. The exponent is chosen to leave
strict slack and the estimates are asymptotic.

## 1. Result

Let $n=\log_2 X$ for a large integer X, $D=\lfloor n^{.0003}\rfloor$.
Let $V$ be uniform integral in $[X,2X)$. For any predetermined
sets $I_X\subseteq\{1,\ldots,D\}$ with $|I_X|\to\infty$,
$$
   \boxed{\displaystyle
   \frac{\#\{a\in I_X: V^a\text{ never reaches }1\}}{|I_X|}
                    \ \longrightarrow\ 1-d_1
                          \quad\text{in probability.}}            \tag{L6}
$$
One may substitute failure to reach 1 by the finite date
$\lfloor 5 a\log_2(4 X)\rfloor$. Here $d_1>0$ is the ordinary
natural density of convergence and $d_1=1$ would imply the
conjecture by [Components](Components.md).

Consequently if a single start fails, almost all bases have
a **positive fraction of actual counterexamples**, even in
any moving windows of diverging length within this range of
exponents. Conversely, convergence for a proportion tending
to one in such a predetermined list on a nonvanishing
fraction of bases along **one** sequence of X would suffice
to prove Collatz. There is no assertion of simultaneous
concentration over outcome-dependent lists, nor an estimate
that would prove this last sufficient condition.

An equivalent formulation of the concentration for the
full list uses the individual length
$D(v)=\lfloor(\log_2 v)^{.0003}\rfloor$. For each fixed
$\eta>0$ the natural density of bases whose failure fraction
among the first $D(v)$ powers differs from $1-d_1$ by
more than $\eta$ is zero. Indeed the change of D in one
octave is at most one eventually, and dyadic exhaustion
suffices. The number of powers grows extremely slowly.

## 2. A finite comparison for any two exponents

Choose any one or two distinct $1\le a\le D$. Define
$$
   \epsilon=n^{-.0014},\qquad\kappa=n^{-.004},\qquad
   N_a=(4X)^a,\qquad t_a=\lfloor(1-\kappa/10)\log_2 N_a/\lambda\rfloor.
$$
Compare the ordinary starts $V^a$ with
$Y_a=\lfloor U^a(1+J_a)\rfloor$ as in Moving powers,
including its **common** uniform real U and independent
uniform jitters on $[0,X^{-\epsilon}]$.
Then the joint laws of all counts and states at the dates
$t_a$ and of their subsequent trajectories, including first
visits below $N_a^{\kappa/20}$, differ in sum norm by
$$
                            O(n^{-.0004}).                      \tag{L7}
$$

To prove this, first add independent discrete shifts to
$V^a$, as for W in Moving powers §3. Its coupling by binary
mergers costs
$$
        O(1/n+D(1+D\log n)/\sqrt n + D\sqrt{\epsilon})
                                      =O(n^{-.0004}),
$$
since we need at most **two** coordinates per comparison.
The proof there only needs $a v_2(V)=O(D\log n)$ after
discarding $v_2(V)>\log_2 n$. The three ranges in the
character comparison (M5) work with the new parameters.
Use (V3) and its continuous counterpart instead of (M3),
putting zero on every unused coefficient. The remaining
losses $D X^{-\epsilon/2}$, $X^{-1+3\epsilon/2}$ and
$D^2 2^D X^{\epsilon/4}(X^{-1+\epsilon}+X^{-\epsilon})$
are all $o(X^{-2 n^{-.0022}})$. Hence the difference
of character means is at most
$X^{-n^{-.0022}}=2^{-n^{.9978}}$, sufficient in (G3).
The sizes have $\log_2 N_a=a(n+2)\le n^{1.001}$ eventually,
and $C4^D\le\exp(n^{.001})$ bounds the reference
marginal densities as in Moving powers §4. Apply Five
groups and remove the shifts to get (L7).

## 3. Passing to labels

The log density and Fourier proof of (M6) uses
$\epsilon\to0$, $\epsilon n\to\infty$ and $m\ge n-1$,
so it is still uniform here. Consequently under the Y law
the means of the failure labels tend uniformly to $1-d_1$,
and the covariances at distinct coordinates tend uniformly
to zero by conditional independence given U. For the
deadline version, use the log density argument of
Moving powers §6 unchanged. By (L7) both conclusions
hold on the true powers also. Thus the variance of the
fraction in (L6) is at most $1/|I_X|+o(1)$ and its mean
has the claimed limit. This also works for any one fixed
component or first-visit indicator with the corresponding
ordinary mean. No rate to those means is implicit in (L7).
