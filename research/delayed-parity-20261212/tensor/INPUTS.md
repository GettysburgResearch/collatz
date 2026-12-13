# Which interval estimates require uniform inverse supply?

**PROPOSED dependency reductions.** The main worst-translation
rates of [PHASE](PHASE.md), [SEGMENTS](SEGMENTS.md) and
[TUBES](TUBES.md) can be obtained without an estimate
supplying inverse trajectories at **every** unit terminal.
Their upper bounds can use a second route to the entropy
input. This note separates these choices of hypotheses.

## 1. A stationary input from the ergodic version

Treat [PR 231, trit/ERGODIC (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md)
as a written input. It treats stationary **ergodic**
gap laws. We can deduce the entropy identity in
[PR 230, surplus/ERGODIC (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/surplus/ERGODIC.md)
directly for **any** stationary gap law of finite mean.
This route avoids invoking the fixed-block dimension
assumption of the latter note. We need only the
entropy limit here.

Use bits, $\gamma=\log_2 3$. Write $W_m=(g_1,\ldots,g_m)$
for consecutive positive-integer gaps and
$$
       Y_m=\sum_{i=1}^m 3^{i-1}2^{-(g_1+\cdots+g_i)}
                                     \pmod{3^m}.
$$
Decompose the process into ergodic components $\xi$
of entropy rate $h_\xi$, with mixing measure $\Pi$.
Use the two-sided stationary extension if needed.
The one-letter entropy is finite by comparison with
a geometric law. Thus
$$
        H(W_m)/m\to\int h_\xi\,d\Pi(\xi).
$$
Indeed the invariant component is measurable in
the infinite past by backward cylinder frequencies.
Conditioning on that past gives the entropy rate
both globally and after disintegrating.

In almost every component the mean is finite and
$H_\xi(Y_m)/m\to\min(h_\xi,\gamma)$ by PR 231.
By concavity and the fact that $Y_m$ is a function
of $W_m$,
$$
 \int H_\xi(W_m\mid Y_m)\,d\Pi
     \le H(W_m\mid Y_m)
     \le H(W_m)-\int H_\xi(Y_m)\,d\Pi .
$$
After division by m the outer expressions have
the same limit, by bounded convergence on the output
and dominated convergence on the gaps, using the
integrable majorant $H_\xi(g_1)$. Hence
$$
      \lim_m H(W_m\mid Y_m)/m
                         =\int(h_\xi-\gamma)_+\,d\Pi .            \tag{1}
$$

In [PRESSURE](../renewal/PRESSURE.md) and
[TWO_ENTROPIES](../renewal/TWO_ENTROPIES.md) this
is the stationary trit input to the upper estimates.
The entropy proof of the equality rule in PRESSURE §4
also gives an **absolute** upper bound with a fixed
exponential deficit for paths violating a fixed local
pattern tolerance at the prescribed slope, irrespective
of any matching lower count. This is the form needed
in [SHAPES](SHAPES.md) and TUBES. The relative statement
that such paths have exponentially small probability
in the full strict cell at **every** unit uses the
matching lower bound as well.

## 2. A suitable translation by averaging trit outputs

In the early-contraction lower bounds of the three
interval notes we need an initial word of length t
and grade j, with
$$
                     t-\gamma j=L+o(n).
$$
Write P for the prescribed slope profile on this
prefix, in rescaled time. Its length is $s=\lim t/n$.
Its slopes are bounded above by $.506$, strictly
less than $1/\gamma$. We want
$$
            2^{n\int_0^s (H_2(P)-\gamma P)+o(n)}
$$
starts, and we can require one fixed remaining
parity word common to all of them.

First take a list of
$2^{n\int_0^s H_2(P)+o(n)}$ different initial parity
words with the required grades. In TUBES use the
short blocks of §6 with their prescribed grade
increments, allowing every word of each block at
that grade. The product of binomial coefficients
gives the stated size since each block of length b
loses $O(\log(b+1))$ bits and the minimum length tends
to infinity. For PHASE or SEGMENTS use the finitely
many constant-bias pieces of the construction,
including the partial final piece. On each positive
limiting length keep words with all cumulative
grades within $o(n)$ of linear interpolation.
This costs $o(n)$ bits by binomial concentration
and conditioning on the exact grade. In detail
use independent bits at the actual grade fraction,
so the grade has probability at least $1/(n+1)$,
and a tolerance $n^{2/3}$ suffices. In SHAPES
one can simultaneously keep the required local
pattern frequencies, by splitting starting dates
of each pattern into progressions modulo its length
and using concentration on disjoint windows.
One can increase the pattern list and decrease
the tolerated errors sufficiently slowly.

For each such initial word the output of its
binary residue class of starts lies in one class
modulo $3^j$. Indeed increasing the start by $2^t$
increases this output by exactly $3^j$. Choose a
most frequent output class. Take a sufficiently large
positive terminal y in it, requiring also the binary
residue that produces the desired remaining parities.
This is possible by coprimality. All words in the
chosen class have distinct positive preimages at
this y. This gives the desired count after a factor
at most $3^j$.

Each initial word has
$$
                     y=2^{\gamma j-t}x+e,\qquad
                           0\le e\le 2^{o(n)}
$$
since every suffix of length r has at most
$.506r+o(n)$ ones and the affine contributions
are half the respective suffix multipliers. Thus
all the starts fit in $2^{o(n)}$ intervals of
width $2^L$ as required. Where an ordinary total
cost is attained without early contraction, averaging
the number of words over translated input periods
already supplies the lower bound.

The method in §2 selects a favorable output class.
For lower counts at a **fixed** terminal, including
the first-hit result of TUBES, or on **every**
translation as in PHASE §1, we retain the uniform
supply input used in those notes.
