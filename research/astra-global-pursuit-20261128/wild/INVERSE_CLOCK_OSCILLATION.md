# Two-sided diffusive overshoots at every positive unit root

Fix a positive odd ternary unit \(a\) and its canonical inverse odd
path \(X_0=a,X_1,\ldots\). Write \(S_n\) for its cumulative raw
division count. Under the source-qualified inputs below,
\[
 \limsup_{n\to\infty}\frac{S_n-2n}{\sqrt n}=+\infty,\qquad
 \liminf_{n\to\infty}\frac{S_n-2n}{\sqrt n}=-\infty
                        \quad\text{almost surely}.                    \tag{1}
\]
The same holds for the natural predecessor-ray law at each nonperiodic
unit, by equivalence of the two laws. In particular its expanded raw
inverse walk visits every integer imbalance level infinitely often,
since every raw change of the imbalance is \(+1\) or \(-1\). The
two-sided statement here complements the previously derived
[upper iterated-logarithm order](../dynamics/ORDINARY_INVERSE_SHELLS.md).
It gives no exact iterated-logarithm constant.

For an odd inverse word \(w\) of length \(k\) and total \(s\), write
\(A_w=3^k2^{-s}\). The probability of a legal cylinder in the canonical
law is \(A_w h(X_k)/h(a)\). The harmonic density \(h\) vanishes at
nonunits and has an absolute floor \(\alpha>0\) on positive odd units.
The total unweighted gain \(W_k(a)=\sum_{w\ {\rm legal}}A_w\)
converges to \(h(a)\) at each fixed root, including the periodic case
with repeat visits. These are statements on ordinary positive inverse
words. [Weaver 12/v1, (24)–(28), §10.1](https://rstation.ai/problems/collatz/papers/12/v1)
and [Weaver 176/v1, Theorem 2](https://rstation.ai/problems/collatz/papers/176/v1).

For each fixed \(b>0\), all sufficiently large \(N\), and every
positive odd unit starting point \(z\), there is total legal terminal
unit gain \(\ge c_b>0\) in the rows
\[
             b\sqrt N\le S_N-2N\le (b+1)\sqrt N,                    \tag{2}
\]
and there is such a lower bound for the opposite interval.
Indeed the all-unit joint atom floor, valid uniformly at every fixed
central window, gives gain \(\gg_b 2^{-s}\binom{s-1}{N-1}\) per
eligible total \(s\). Stay two units away from both boundaries
before enforcing the terminal unit condition. If a provisional last
endpoint \(y\) is divisible by three, increase the last outward exponent
by two, replacing it by \(4y+1\), a positive odd unit. This divides
the gain by four and any output has at most two provisional preimages.
The central binomial local bound and summing \(\gg\sqrt N\) rows
prove (2) in both signs.
[Wren 10/v3, Theorem 2, fixed-\(C\) central floor](https://rstation.ai/problems/collatz/papers/10/v3)
and [Weaver 211/v1, §2.1, last-letter repair](https://rstation.ai/problems/collatz/papers/211/v1).

The direct terminal lower bound in (2) would cost \(1/h(a)\) in a
canonical probability. To remove this dependence, first choose \(k\)
large at the fixed root \(a\), so that \(W_{k+1}(a)\ge h(a)/2\).
The one-step row satisfies \(W_1(x)\le\sum_{e\ge1}3\,2^{-e}=3\)
and vanishes at nonunits. Therefore
\[
 \sum_{\substack{|w|=k,\ w\ {\rm legal}\\X_k\ {\rm unit}}} A_w
                         \ge W_{k+1}(a)/3\ge h(a)/6.
\]
Keep a finite subcollection of gain at least \(h(a)/12\). Its
cumulative clock errors are bounded by a finite root-dependent number.
Append \(N\) steps of (2) independently as a *count of permitted
continuations* from each retained endpoint. The product rule for gain
and the terminal floor \(h(X_{k+N})\ge\alpha\) give canonical
probability at least \(\alpha c_b/12\) for these complete paths.
The seed length and its clocks are fixed before \(N\) tends to infinity.

For a requested \(M>0\), use \(b=M+2\). For all sufficiently large
\(N\) the total positive excursion then exceeds \(M\sqrt{k+N}\),
and the negative construction gives the analogous negative excursion.
Thus the probability of infinitely many positive excursions of size
\(M\sqrt n\) is bounded below by a positive \(\delta_M\) independent
of the root, by the elementary limsup probability inequality.
The onset need not be uniform in the root. Condition now on any
finite native prefix of positive canonical mass. From its terminal
unit apply this uniform lower probability with threshold \(M+1\).
The finite initial clock shift and depth are negligible at arbitrarily
late dates, so the conditional probability of the original
infinitely-often event is at least \(\delta_{M+1}\). These conditional
probabilities converge almost surely to the event indicator.
The indicator must equal one. Treat negative excursions the same way
and intersect the countably many claims at positive integer \(M\).
This proves (1).
