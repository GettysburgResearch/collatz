# A real frequency test at maximal increments

**Proposed theorem with analytic inputs.** The packet estimate
here uses [Weighted (1)](WEIGHTED.md) with its stated inputs,
without Weighted (8) or a polynomial growth assumption. The
maximal-increment application uses the clock pressure inputs
of [Thermal](THERMAL.md). The conclusion identifies a necessary
entropy obstruction under failure of boundedness. We do not
exclude the obstruction. Logs are base two.

## 1. Arbitrary real frequencies

Use the critical weights and records of Thermal §1,
\(a=2/3,\ \gamma=\log 3,\ \lambda=-\log a\), and
\[
                 U_N=\sup_{0\le j\le N,\ y} F_j(y) .
\]
For a family of m-step records to an integer y, \(m\le N\),
with scales \(D_m=m-\gamma q_m\ge g\), take the measure
\[
              \nu=\sum_X a^{m-q_m(X)}\delta_X
\]
on the allowed integer starts. Use an integer \(g\ge1\).
For any \(2^{-g}\)-separated set E in the real circle
\(\mathbb R/\mathbb Z\), we have
\[
       \boxed{\displaystyle
       \sum_{\theta\in E}|\widehat\nu(\theta)|^6
                       \le U_N^6(N+2)^C 2^{o(g)}.}                \tag{1}
\]
The exponent error depends on g alone. No restriction on y,
on the cardinality of E or on its arithmetic structure is
needed, other than the spacing.

For a proof cut each record at
\(t=\min\{i:D_i\ge g\}\). Both the prefix and the suffix
are records. For given t, prefix grade k and suffix word,
the prefix ends at a known integer z, with
\(g\le t-\gamma k<g+1\). The possible origins lie in
an interval of length \(O((t+1)2^g)\), by the intercept
bound in Ladders §1. Let P be the Fourier polynomial
of these origins with their prefix weights. Its sixth
integral is at most \(2^{-g+o(g)}\) by Weighted (2),
since every term in the equal-sum interpretation is
nonnegative. Translate the support to an interval starting
at zero. This preserves magnitudes.

If a trigonometric polynomial R has frequencies in
\([0,A]\) and \(\delta\) is the spacing of a circle set E,
then
\[
               \sum_{E}|R|^2\le
                  (\delta^{-1}+4\pi A)\int |R|^2 .
\]
Indeed average on the disjoint arcs of length \(\delta\)
centered at the sample points and add the integrals of
\(2|R||R'|\) there. Use Cauchy–Schwarz and Parseval
on the derivative. Apply this to the translated polynomial
cubed. The sixth norm on E is at most
\((N+2)^C 2^{o(g)}\). Restore the suffix weights by
the triangle inequality in the sixth norm, using
\(F_{m-t}(y)\le U_N\) and at most \((N+1)^2\) choices
of t and k. This proves (1).

Write \([\theta]_g=\lfloor 2^g\{\theta\}\rfloor\)
for the real bin, with braces denoting fractional part.
For any random frequency \(\Theta\), a useful entropy form
is
\[
   H([\Theta]_g)+6\mathbb E\log(|\widehat\nu(\Theta)|/U_N)
                                      \le o(g)+C\log(N+2).      \tag{2}
\]
Take a maximizer of the modulus on each closed bin. The
even-numbered bins give a separated set and so do the
odd-numbered bins. Sum (1) over both sets and use the
entropy variational inequality. In particular (2) works
conditionally on any extra data specifying the family of
records, as long as the other displayed conditions hold.

## 2. A sequence of large increments

Suppose \(U_N\) is unbounded. There are arbitrarily large
N with
\[
              U_{N+1}-U_N\ge (N+2)^{-2}U_{N+1}.
\]
Otherwise the convergent product of the reciprocals of
\(1-(N+2)^{-2}\) would bound \(U_N\). At each such N
choose an integer y attaining \(F_{N+1}(y)=U_{N+1}\),
possible by the finite trit dependence. Use exactly the
split \(N=m+bn\), family \(\nu\) and two conditional
experiments of Thermal §§1–4. Denote the ordinary clock
list by C, the labels including the one extra initial
label by A, and the actual inverse word with branch by W.
Write \(D_n\) for the divergence of C from \(\pi^n\),
\(\mathcal H=H(A\mid C)\), B for the expected number of
jumps and
\[
                  V=-\mathbb E\sum_{i<n}
                       \log |\Phi_{t_i}(x_{i+1})| .
\]
Recall the trit phases starting at \(x_0=\pm1/3\), with
\(Q_{t_i}x_{i+1}=M x_i+a_i\), \(M=2^b\), and write
\(\Theta=M x_n\bmod1\).

Here the lower bound for the expectation of the minimum
in Thermal (5) is \(U_{N+1}/(2(N+2)^2)\). This uses only
the elementary reduction Thermal (3) and the choice of
N. Consequently the analogues of Thermal (7),(9) are
\[
 \begin{split}
 \mathcal H-D_n-V+
   \mathbb E\log(|\widehat\nu(\Theta)|/U_{N+1})
                           &\ge-O(\log(N+2)),\\
 H(W)-\lambda\mathbb E\#\{\text{even departures of W}\}
                        &\ge\log U_{N+1}-O(\log(N+2)).           \tag{3}
 \end{split}
\]
The sampled words are records. The normalized Fourier
modulus in the first line is at most one. Thus Thermal
(8),(8a) still follow, including
\[
                       B\gg\log^2(N+2),\qquad K=O(B).
                                                                    \tag{4}
\]
In particular the initial bound on B needs no growth
estimate on \(U_N\).

By (2), if \(1\le g\le\gamma(bn+1)\) and \(g=O(B)\),
then
\[
              \mathcal H-D_n-V-
                    \tfrac16 H([\Theta]_g\mid C)\ge-o(B).
                                                                    \tag{5}
\]
This uses (4) and the lower bound on \(D_m\) of the
retained records. In particular the entropy tested in
(5) measures **real precision** of the final phase.

In fact
\[
                                B=o(n).                           \tag{6}
\]
Otherwise take a subsequence with \(B\gg n\). The
frequency \(\Theta\) is on a trit grid of order at most
\(3^{bn+1}\) and determines A given C. The full label
entropy is recovered in (5) to within one bit by taking
\(g=\lfloor\gamma(bn+1)\rfloor\). Also the clock
frequencies on every macroscopic stretch of the clock list
have their iid law in the following stronger sense. For
each fixed cylinder, its empirical average in C converges
in probability to the iid reference value. Indeed any
fixed positive violation of the empirical Bernoulli-\(1/3\)
pattern tests on the whole W has exponentially small
total weight by the **first assertion** in Thermal §3,
applied with a clock alphabet resolving the desired finite
patterns, or directly by the overlapping-pattern proof
there. That assertion uses no polynomial bound. If the
test fails with probability q, split the variational
bound for W over that event and its complement. The
complement has weight at most \(2 U_{N+1}\), and the
binary event choice costs at most one bit. Thus (3)
forces \(q=o(1)\). Since the early clocks occupy a
positive fraction of W, their aligned cylinder limits
are iid as well, by ergodicity under the block shift,
as in Thermal §3.

For detail on the last implication to (6), use the
stationary item limit in Thermal §§6–7. In this
subsequence the date tower is finite since
\(n/B=O(1)\), by truncation of the item length. Its
clock marginal is a finite invariant measure dominated
by a constant times the iid reference law. This follows
by keeping bounded item lengths, passing to local clock
tests at each age, using the preceding empirical convergence
over all n dates, then removing the truncation. Thus its
normalized law is the iid reference, and so is the clock
projection on almost every component by ergodicity.
Rearrange (5) as Thermal (12) and use Thermal §7.
The resulting contradiction proves (6).

## 3. An implication at a subquadratic logarithmic growth rate

Suppose along the same sequence
\[
                           \log U_{N+1}=o(B).                     \tag{7}
\]
A sufficient condition is \(\log U_N=o(\log^2(N+2))\).
For a fixed positive integer R write
\[
         s_R=\max(0,n-\lfloor R B\rfloor),\qquad
      E_R=H(A_{<s_R}\mid C_{<s_R}),
\]
always including the initial label at date \(-1\)
on the left of the cut. Then
\[
              \boxed{\displaystyle
                  \inf_{R\ge1}\liminf_N E_R/B>0 .}               \tag{8}
\]
Here we mean a common lower bound for every fixed R,
along any fixed large-increment sequence satisfying (7).
Thus even keeping a terminal interval many times longer
than the expected jump count cannot leave a prefix whose
labels have negligible entropy given its own clocks.

### Local pressure on a terminal interval

First fix R. Any positive fixed deviation of the empirical
frequencies of a fixed clock cylinder from its iid value
on the suffix of clocks \([s_R,n)\) has probability
tending to zero. To see this, use (3) as for (6). The
weight of W with this violation is at most
\[
                   2^{-c_R B+O(\log(N+2))}
                                  (1+U_{N+1})^3
\]
for some positive constant \(c_R\). This is the proof
of Thermal (6) on at most three physical intervals,
one selected. The polynomial bound on each unselected
string of consecutive record pieces there is replaced
by \(U_{N+1}\). The removed pieces still have the uniform
exponential bound. The test can be for an overlapping
clock cylinder of any fixed length by the same
aligned-ergodicity argument. Use (7) to conclude.

### The clock and label inequality at the cut

Put \(D_R^-=D(\mathcal L(C_{<s_R})\Vert\pi^{s_R})\).
Taking
\(g=\lceil\gamma b R B\rceil+1\) in (5) gives
\[
  H([\Theta]_g\mid C)\ge\mathcal H-E_R .
\]
In fact given the prefix labels and all clocks the possible
terminal phases form a subset of a shifted grid of order
\(Q_{[s_R,n)}\le 3^{b R B}\), even after multiplication
by M, with one continuation per point by coprimality.
Use the chain rule and drop the suffix clocks when bounding
the entropy of the prefix labels. This choice of g is
allowed by (6) for each fixed R.

Multiply the resulting (5) by \(6/5\). In terms of
causal label entropies \(H_i\) and clock divergences
\(k_i\) as in Thermal §4, the chain rule gives
\[
 0\le (6/5)E_R-D_R^--D_n/5
       +\sum_{s_R\le i<n}\mathbb E(H_i-k_i)-(6/5)V+o(B).
                                                                    \tag{9}
\]
Indeed
\(\mathcal H-D_n=E_R-D_R^-+
\sum_{s_R\le i<n}\mathbb E(H_i-k_i)\) by the chronological chain rule.

### Using the divergence on the entire list

For each fixed R one has
\[
  \limsup_N\ B^{-1}\sum_{s_R\le i<n}
          \mathbb E\big(H_i-k_i+(6/5)\log|\Phi_{t_i}(x_{i+1})|\big)
                                                               \le0 . \tag{10}
\]
Here one can sample **ordinary dates** uniformly from
this interval. Since its length divided by B tends
to R, it suffices to prove a nonpositive bound after
division by the length. In the two-sided stationary
date limit the clock process is iid by the local
test just proved. All ergodic components therefore
have this same one-letter law. The phase equations
hold, allowing both half endpoints in the compact
limit. Either endpoint is null by recurrence since
the next phase would be trit rational, preventing
another such occurrence.

The upper limit of the causal entropy minus divergence
per date is bounded by that in the stationary limit.
Indeed condition instead on fixed finite past windows
of the clocks, labels and finite partitions of phases,
including the current phase. These data are available
in the finite chain because the initial label is given.
Use null-boundary partitions for the limiting phase
laws, concavity of conditional entropy, and then
refinement by martingale convergence. The omitted dates
near the endpoints have vanishing fraction. The log
mask term passes to an upper bound by truncation from
below. In the stationary limit use the finite component
inequality in Thermal §7 at power \(3/5\). The past
determines the ergodic component by time averages,
and all components have the reference clock law.
The result is nonpositive by Thermal (4). This proves
(10) without an assumption on the density of jumps
inside this interval.

If (8) failed, take fixed positive integers \(R_j\) and
then choose an increasing subsequence of N with
\(E_{R_j}/B\to0\). At each j take N sufficiently large
that the upper error in (10) and the normalized errors in
(5),(9) for this particular R are at most \(1/j\).
The order of selection is allowed by the liminf in (8).
Drop the nonpositive log masks outside the terminal
interval in (9). By (10) this gives \(D_n=o(B)\).
Since (5) on these same choices also recovers the full
label entropy to within \(o(B)\), we have
\[
             \mathcal H-D_n-(6/5)V\ge-o(B).
\]
Now apply [PR 237, Clocks §§2–4][clocks] on the
**entire** list, using the powered masks as in
Thermal (12)–(13). The bounds (4) still hold. The one-letter
law of almost every finite retained component is \(\pi\)
by Clocks (5), since \(D_n/B\to0\). This is the only
role for which Thermal §6 would otherwise be needed.
Thermal §7 gives a strict contradiction. This proves (8).

In particular (8) also holds when \(U_N\) has at most
polynomial growth and is unbounded. It only forces
the stated entropy in the prefix. No lower bound on
the number of jumps per unit physical time follows
when \(B=o(n)\).

[clocks]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
