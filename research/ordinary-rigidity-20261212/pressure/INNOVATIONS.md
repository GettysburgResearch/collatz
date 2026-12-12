# Averaging the environment from the start

Here we give the estimates for a power of the geometric-law
partition sum. In contrast with the conditional argument of
[GEOMETRIC](../noether/GEOMETRIC.md), **the upper counts D
are random at the stage of the entropy bound**. The relevant
prior on \((D_i,r_i)\) is the iid pair law of that note.
Use natural logarithms for information unless marked in bits,
\(P=2^t,\ \gamma=\log_2 3\). The traversal order is forward,
\[
  3^{r_i}x_{i+1}=P x_i+e_i,\quad |x_i|\le1/2,\quad e_i\in\mathbb Z.
\]
Set \(a_i=t-\gamma r_i\) and \(A_{i:j}=\sum_{i\le l<j} a_l\).
Only the positivity of the prior mean \(\bar a\) and boundedness
of the counts are needed in this note. A pulse is a nonzero carry.
All our applications use centered half-open representatives.

## 1. An estimate uniform over joint laws

Take any joint law on n steps, indexed \(0\le i<n\), with initial
state zero. Require count pairs in the support of the prior.
At each date reveal the pair and then the carry. The history through
the input state is denoted by \(\mathcal F_i\). It includes all past
pairs and carries but no future counts. Write \(K_i\) for the
divergence of the pair at that history from the fixed prior,
\(K=\sum_i\mathbb E K_i\), and \(b=\sum_i\Pr(e_i\ne0)\).
Write \(H_i\) for the conditional entropy of the carry at the
history including the just revealed pair. Put
\[
       l_i=\max\big(1,\min(n-i,\lfloor\log_P(1/(4|x_i|))\rfloor)\big)
\]
with \(l_i=n-i\) at zero. Then
\[
             \sum_i\mathbb E[{\bf1}_{l_i\ge X} H_i]
                  \le o_{X\to\infty}(1)(1+b+K).                  \tag{1}
\]
There are no environment-dependent cutoffs.

For a large depth \(l_i\), call the input regular when every
subinterval J of the next \(l_i\) dates starting at i with
\(|J|\ge l_i^{1/3}\) satisfies \(\sum_J a_j\ge\bar a |J|/2\).
The pathwise estimate [VARIABLE §2](../noether/VARIABLE.md)
uses only these inequalities inside the tested interval and
the size bound \(|x_i|P^{l_i}\le1/4\). It gives
\[
      \sum_{i:e_i\ne0,\ l_i\ge X,\ {\rm regular}}\log l_i
           \ll \#\{i:e_i\ne0\}/\log\log X .                       \tag{2}
\]
Use the **realized** increments in that proof. The uniformity
and overlap count in [CARRIES](../iris/CARRIES.md) are important.
In particular, pulse sites of depths in \([h,2h)\) have spacing
at least \(c h\), whether regular or not. Indeed at such a pulse
the carry has absolute value strictly below \(3^{r_i}\). Iterating
from it to another such input b steps later gives an integer
\(3^q x_{i+b}-P^b x_i\) nonzero modulo \(3^{r_i}\), where q is
the total count. For \(b<c h\) both terms would have magnitude
at most \(1/3\).

Unlike an event of regularity, the depth and the pulse are known
immediately after that carry. Conditional on this history the
probability of irregularity under the original **future** prior
is at most \(C e^{-c h^{1/3}}\) when \(h\le l_i<2h\). The one
fixed increment changes a sum by a bounded amount. This bound
follows from the bounded iid large-deviation inequality and
a union over at most \(4h^2\) intervals. Under the actual law
the conditional probability is therefore at most
\[
      C h^{-1/3}\left(1+
           \mathbb E\Big[\sum_{i<j<i+l_i} K_j
                                       \ \Big|\ \mathcal F_{i+1}\Big]\right).
\]
Use binary relative entropy, followed by the chain rule and
convexity for the marginal future pairs after forgetting intervening
states. Summing at the pulses of this depth range, the future sums
have bounded overlap by the spacing just proved. Thus
\[
  \mathbb E\sum_{i:e_i\ne0,\ l_i\ge X,\ {\rm irregular}}\log l_i
       \ll (b+K)\sum_{\substack{h\ {\rm dyadic}\\h\ge X/2}}
                         h^{-1/3}\log(2h).                        \tag{3}
\]
This proof does not condition the entropy of a single carry on
whether the future will be regular.

To convert to entropy use the following rank code, as in
[POWER §3](../noether/POWER.md). At \(2\le l_i<n-i\) let
\(h_i=t(l_i+1)+2\), and \(p_i\ge1\) be the rank counting inputs
of magnitude at least \(2^{-h_i}\) from immediately after the last
pulse, or from the beginning, through i. At truncated depths
\(l_i=n-i\) put \(p_i=1\). Set \(z_i=\log^+(p_i/h_i^6)\),
zero at truncated depths, and \(u_i=(1+l_i)^{-2}p_i^{-2}\).
Within each run the nontruncated ranks at a given depth increase,
and each truncated depth occurs at most once. Hence
\[
            \sum_{i:l_i\ge X}u_i\ll(1+\#\{\text{pulses}\})/X .
\]
For every fixed integer m,
\[
        \sum_i\mathbb E[{\bf1}_{e_i\ne0,\ l_i\ge X}z_i]
                       \le K/m+o_X(1)(1+b).                      \tag{4}
\]
Indeed under the iid prior a zero run from any fixed nonzero input
follows a random walk in \(\log_2|x|\) until crossing zero. The
number \(M(h)\) of visits to \([-h,0)\) before crossing has mth
norm \(O_m(h^4)\) by [OCCUPATION](../noether/OCCUPATION.md)
(condition on D under the prior) and restarting after a visit
to count ordered tuples. Alternatively the prior here is iid
with strict positive drift. Restart at the first visit to the
interval. At any delay \(j\ge 2h/\bar a+1\) from that visit
the probability of still being below zero before the crossing
is \(O(e^{-c j})\) by the bounded-increment deviation inequality.
Thus the norm is even \(O_m(1+h)\). At zero use zero visits. Thus
\(F=1+\sum_{h\ge X} h^{-6}M(h)\) has
\(\log\mathbb E_{\rm prior}F^m=o_X(1)\), also with any truncation.
After each run, including its final pulse, extend the pairs by
fresh prior draws. Given the starting history the extended pair
divergence is at most the conditional mean of the K costs on the
run. At an actual counted pulse \(z_i\le\log F\). Apply the
entropy inequality to \(m\log F\) and sum over run starts. This
proves (4).

At the history of the carry, coding a nonzero symbol with total
probability \(u_i\) divided uniformly among the bounded alphabet
costs \(O(1+\log l_i+z_i)\) when it occurs, and \(O(u_i)\) for
a zero. All coding probabilities are predictable. Equations
(2)–(4), taking m large before X, give (1).

## 2. Consequences on the infinite tower

Consider now a shift-invariant measure with nonzero phases,
recurrent pulses of mass one and zero frequency as in
[ASSEMBLY](../noether/ASSEMBLY.md). Assume \(\int K_0<\infty\),
where the pair law is conditional on the **past** pairs and phases
through the current input. Such histories give ordinary conditional
probabilities by restriction to finite-measure past events exhausting
the space. The following statements use no other environmental
regularity:
\[
 \begin{split}
  A_{0:n}/n&\longrightarrow\bar a\quad\text{almost everywhere},   \tag{5}\\
  \int_{e_0\ne0}\left(\log(2+\ell_0)+Z_0\right)\,d\nu&<\infty,
                 \qquad \ell_i=-\log_2 |x_i| .                   \tag{6}
 \end{split}
\]
Here \(Z_i\) is the cost of the complete run through i in
[OCCUPATION §2](../noether/OCCUPATION.md).

For (5), the time average of \(K_i\) is zero almost everywhere:
the sum per return is integrable under the probability on pulses
by the tower formula. Apply Birkhoff there and use the vanishing
pulse frequency, bounding incomplete runs by full runs. By
Pinsker and Cauchy–Schwarz the mean bias of the increments tends
to zero. Their bounded martingale differences have averages tending
to zero. For the latter step one can normalize on each of a
countable exhaustion of finite past events, since future
conditional probabilities do not change. In particular, at any
fixed \(0<d<\bar a\),
\[
            W_i=\sup_{j\ge i}\{d(j-i)-A_{i:j}\}
                    \quad\text{is finite},\qquad
              \max_{0\le i\le n}W_i=o(n).                        \tag{7}
\]
For \(j\le2n\) use the uniform \(o(n)\) error of the partial sums.
For \(j>2n\) the strict drift gap rules out a positive contribution
for large n.

For (6) use \(l_i=\max(1,\lfloor(\ell_i-2)/t\rfloor)\) with no
terminal truncation. Integrate (2) on intervals of length \(2n\)
using regular pulses in the first n dates with \(X\le l_i\le n\),
divide by n and use monotone convergence. The estimate (3) holds
per site with \(b=1,\ K=\int K_0\): translate each of the future
costs back to the origin and use the same deterministic bounded
overlap at fixed h. This proves the log input estimate. The rank
integral follows by the extension proof of OCCUPATION §2 with
**pairs** drawn under the prior, as for (4). All the corresponding
bounds for the prior are uniform conditional on D. This proves (6).

