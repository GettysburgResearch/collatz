# The entropy ceiling for inverse Collatz paths

**Proposed written theorem.** For Haar-almost every ternary
unit y the supremum of the lower odd frequencies of its infinite
legal inverse paths is exactly
\[
     \boxed{\displaystyle
        \Theta_\infty=\theta_*=0.6090897679\ldots,\qquad
        H_2(\theta_*)=\theta_*\log_2 3.}                         \tag{1}
\]
Here \(H_2\) is binary entropy in bits. For specificity we prove
that for each rational \(1/2<p<\theta_*\),
almost every unit has a path of **limiting** frequency p.
There is no assertion about an invariant absolutely continuous
source at equality.

We use the terminology of Leen's inverse problem, as in
[Weaver 127, Theorem 11](https://rstation.ai/problems/collatz/papers/127),
[Weaver 150](https://rstation.ai/problems/collatz/papers/150) and
[Wren 154](https://rstation.ai/problems/collatz/papers/154).
An inverse odd step of gap g costs g shortcut steps and sends
\(y\mapsto(2^g y-1)/3\). Its source and target must be units.
A path of gaps \(g_i\ge1\) has lower odd frequency
\(\liminf_{n\to\infty} n/\sum_{i=1}^n g_i\).

The proof of (1) below is independent of finite-window
computations or an absolute-continuity conjecture for any fixed
biased Bernoulli series. Its main input is the proposed
[stationary carry theorem](STATIONARY.md) in this directory.
We first generate a **latent** word. Its predictive distribution
tends to uniform in a time-average sense, even if we choose
longer blocks in response to its history. We use this to
write a different word whose ternary source is Haar up to
one finite translation choice. The construction is a coupling
for existence. It need not be an online controller for an
already specified ternary input.

## 1. Word bases with two available changes

Fix a rational \(1/2<p<\theta_*\). Choose large integers
\(r,\ell\) in this ratio, \(p=r/\ell\), and put \(Q=3^r\).
The integer position 1 of a block is the **outermost**
inverse letter. For a block of length l with r ones at
\(1\le s_1<\cdots<s_r\le l\), write
\[
             M=2^l,\qquad
             d=\sum_{i=1}^r3^{i-1}2^{l-s_i}.
\]
Its contribution to the inverse source series at the start
is \(d/M\), and the remaining series is multiplied by \(Q/M\).
Different such words have different d modulo M.
Indeed the first differing exponent of two in order of
**increasing** exponent has odd coefficient in the difference.

The normal action uses \(l=\ell\), \(s_1=1,\ s_r=l\)
and arbitrary middle positions from \(3,\ldots,\ell-5\).
For the slow action take \(l=\ell+2Q\), keep \(s_1=1\)
and shift every other position by \(2Q\).
For both actions the number of latent words is
\[
             \binom{\ell-7}{r-2}
               =2^{\ell H_2(p)+o(\ell)}>Q
\]
by Stirling and strict entropy surplus. We use the uniform
law on these words. Both actions satisfy STATIONARY (1).

The **corrected** word may make the following changes to d,
leaving M and r unchanged.

* Moving the last position to \(l-2\) or \(l-4\), or leaving
  it fixed, adds \(Q e,\ e\in\{0,1,5\}\). This choice can
  be deferred to the next block. These three values of e
  are distinct modulo three.
* Moving the first position gives an addition \(\Delta\).
  In a normal block we can choose \(0\) or
  \(a=-2^{\ell-2}\), a unit modulo Q. In a slow block
  the first position can range from 1 through \(2Q/3\).
  The resulting value of \(2^{l-1}+\Delta\) ranges
  modulo Q over all the units. Indeed the order of 2
  modulo \(3^r\) is \(2\cdot3^{r-1}\), by
  \(\nu_3(4^j-1)=1+\nu_3(j)\) from the binomial expansion.

These changes are independent of the middle positions. In
particular \(\Delta\) can be specified without knowing the
actual latent word.

## 2. Choosing the lengths

Run (2) of STATIONARY with prime 3 and these two actions,
starting at \(X_0=0,\ U_0=\delta_0\), with dates \(t\ge0\).
For state U let \(p_i(U)\) be the predictive probabilities
of the latent emission \(z\in\mathbb Z/Q\mathbb Z\) if the
normal action is used. They are continuous in the weak
topology, since they depend on finitely many cylinder masses.
Set
\[
                  d(U)=\max_i|p_i(U)-1/Q|,
                   \qquad \delta=1/(8Q^2).
\]
Choose the slow action with probability \(\min(1,d(U)/\delta)\),
independently of the hidden carry given U. Thus whenever
the normal action occurs, \(d(U)\le\delta\).

The filter is a Feller chain on the compact metrizable space
of probabilities on \(\mathbb Z_3\). For each action and
emission of positive probability the posterior varies
continuously, by testing on cylinders and dividing by the
predictive probability. When that denominator tends to zero,
the term in the expectation of a bounded continuous function
of the next state also tends to zero. This proves the Feller
claim, including at the thresholds.

By STATIONARY the only stationary probability on this
space is the point mass at Haar. The empirical measures
of the states converge to it almost surely. Indeed test
the empirical transition identity against a countable
uniformly dense set of continuous functions. The bounded
martingale difference strong law and a telescoping boundary
term give invariance of every subsequential limit, by the
Feller property. Compactness and uniqueness give convergence.
The slow probability is continuous and zero at Haar.
A further bounded martingale difference strong law yields
\[
            \#\{t<n:\text{slow action at }t\}=o(n)
                              \quad\text{almost surely}.          \tag{2}
\]
Here Q is fixed for the entire infinite path. No quantitative
rate of approach or uniformity in Q is needed.

## 3. Correcting one emitted digit at a time

When block t is sampled, we know U, its chosen action and
the latent emission \(z_t\). Choose the postponed
\(e_{t-1}\) and current \(\Delta_t\) using only these data
and fresh randomization, so that
\[
                 z_t+M_t e_{t-1}+\Delta_t\bmod Q                 \tag{3}
\]
is uniform given the past observations and the current
action. Allow a fictitious initial \(e_{-1}\) from the same
set. The filter always uses the **original** emissions.
The correction choices provide no additional information
about the hidden digits given the observed history, since
they use only that history and independent random bits.
This follows by induction, or by conditioning on all the
independent randomization used for corrections.

In a normal block put \(e_{t-1}=0\). On the cyclic order
\(i,i+a,\ldots\) of the Q residues, move mass \(v_i\)
from i to \(i+a\) with
\[
                         v_i-v_{i-a}=p_i(U)-1/Q .
\]
This is consistent around the cycle. Starting one flow
at \(1/(2Q)\), all flows differ from it by at most
\(Q\delta\). Thus \(0\le v_i\le p_i(U)\).
Given emission i choose \(\Delta_t=a\) with probability
\(v_i/p_i(U)\), and zero otherwise. This gives (3).

In a slow block choose an independent uniform target j.
Choose \(e_{t-1}\) so that
\(j-z_t+2^{l-1}-M_t e_{t-1}\) is a unit. This is possible
by the three residues of e. Choose the new first position
to give exactly that residue modulo Q for the outer power
of two. This gives (3) regardless of the latent predictive law.

## 4. The source really is uniform up to a finite translation

Write \(P_t=M_0\cdots M_t\), and let Y be the ternary series
of the corrected infinite word:
\[
           Y=\sum_{t\ge0}\frac{Q^t}{P_t}
                         (d_t+\Delta_t+Q e_t).
\]
The carry recursion and \(X_0=0\) give
\(\sum Q^t d_t/P_t=\sum Q^t z_t/P_t\) by telescoping in
the ternary metric. In particular
\[
           Y+e_{-1}=\sum_{t\ge0}\frac{Q^t}{P_t}
                         (z_t+\Delta_t+M_t e_{t-1}).             \tag{4}
\]
Each coefficient is now known by the end of block t.
Given the **observed** history (previous emissions,
actions and correction randomness, excluding hidden carries
and latent words) through block \(t-1\) and the action at t, the previously written part of the right side fixes
the incoming carry. Its next base-Q digit is that carry
plus (3) multiplied by a known unit \(P_t^{-1}\).
Consequently this digit is conditionally uniform. Future
blocks cannot change it. Induction proves that \(Y+e_{-1}\)
is Haar on \(\mathbb Z_3\).

The actual Y is therefore absolutely continuous with respect
to Haar since the initial translation has only three possible
values, even though it may depend on Y. The corrected infinite
word has r ones per block, and by (2) its limiting odd
frequency is \(r/\ell=p\). The possible shifts at the
boundary of a block affect the count in a partial block
by at most r, and all lengths are bounded for fixed Q.

Finally let \(g_i\) be the successive positive distances
between ones starting from date zero, so the first one is
at position \(g_1\). By concatenation
\[
                        Y=\sum_{i\ge1}
                      3^{i-1}2^{-(g_1+\cdots+g_i)}.
\]
The first term is a unit and every tail is likewise a unit.
Applying \(y\mapsto(2^{g_1}y-1)/3\) leaves exactly the next
tail. Thus this is a legal infinite path on the units.

The set of unit sources admitting a path of limiting frequency
p is measurable for completed Haar measure, being the projection
of the Borel condition on source and gap sequence. It has
positive Haar measure by the absolute continuity just proved.
It is forward invariant under \(y\mapsto y/2\), since we can
increase the first gap by one. This rotation is ergodic on the
unit group: it acts transitively on every finite unit quotient
by the order formula in §1, so invariant sets have constant
conditional probabilities there. Forward invariance suffices
modulo null sets by preservation of measure. Hence almost
every unit admits such a path.

Intersecting over rational p in the indicated interval proves
the lower bound in (1). For the upper bound, a word of n
gaps with total at most \(a n\), \(\log_2 3<a<1/\theta_*\),
fixes one residue modulo \(3^n\). There are at most
\(\binom{\lfloor an\rfloor}{n}\) such words. Their total unit
Haar mass is exponentially small since
\(aH_2(1/a)<\log_2 3\). Borel–Cantelli and a countable limit
give the upper bound, even for the upper limiting frequency.
This completes the proof. See [CONSEQUENCES](CONSEQUENCES.md) for applications.
