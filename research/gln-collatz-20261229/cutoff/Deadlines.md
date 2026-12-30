# The central deadline on ordinary powers

**Explore · PROPOSED · source-qualified.** A fixed central
date gives a finite test with both answers of positive
limiting probability even under ordinary convergence.
We need the answer to stay random on a **shrinking**
relative interval, on average in its center. The inputs
are [Moving powers §5](MovingPowers.md), using its
Arcsine and density inputs, [PR 237, Tao (1)][tao] and
[Target (4)][hit]. The latter two use Tao's extra trit
estimate and stopped comparison in the forms specified there.

## 1. The shrinking-interval assertion

Write $\gamma=\log_2 3$, $\lambda=1-\gamma/2$,
$\sigma=\gamma/(2\lambda^{3/2})$ and $\Phi$ for the
standard Gaussian distribution function. Let
$U$ be uniform real on $[X,2X)$, $n=\log_2 X$,
$1\le a\le n^{.0003}$ integral,
$n^{-.0014}\le\epsilon=o(1)$. Form
$$
 Y=\lfloor U^a(1+J)\rfloor,\qquad
 J\ \text{independently uniform on }[0,X^{-\epsilon}].
$$
Use the shortcut and write $\tau$ for its first visit
time to 1 including zero, infinite on misses. Let
$d_1$ be the ordinary density of such visits. For any
fixed real z we have, uniformly in a,
$$
 \boxed{\quad
 \mathbb E_U\left|
   \Pr\{\tau(Y)\le an/\lambda+z\sigma\sqrt{an}\mid U\}
                       -d_1\Phi(z)\right|\to0.\quad}              \tag{D12}
$$
The same holds for any fixed unit target with its own
ordinary density. The case $z=+\infty$ interpreted as
eventual arrival follows already from (M6).
For (D12) one may replace $an$ by $a\log_2 U$ or
$a\log_2\lfloor U\rfloor$ at both occurrences by
squeezing with nearby z, since $a=o(\sqrt{an})$.

## 2. A first passage independent of the center

Let $K=\sqrt\epsilon\, n$ and take fair independent bits
$E_i$, independent of U. Put
$$
 W_j=an-j+\gamma\sum_{i=1}^j E_i,\qquad
 S=\min\{j: W_j\le K\}.
$$
Then $K-1<W_S\le K$. In calculating the conditional
probability in (D12) one may use instead $\tau=S+\tau(Y')$
with
$$
             Y'=\left\lfloor
                  2^{W_S-an}U^a(1+J')\right\rfloor
$$
where $J'$ is a fresh jitter with the same law as J.
The error is $o(1)$ uniformly in U.

Indeed, at any specified date and synthetic grade before
the stop let the real left endpoint be
$B=2^{W_j-an}U^a$ with width $H=B X^{-\epsilon}$.
We have $\log_2 H\ge W_j-\epsilon n\ge W_j/2$ eventually.
Replacing the continuous uniform floor by discrete uniform
on this interval costs $O(1/H)$ with arbitrary rounding
of the ends. One genuine step uses a fair parity up to
$O(1/H)$, and the upper branch gives the class 2 modulo 3
in the fresh interval at left endpoint $3B/2$, again up
to $O(1/H)$. The lower branch is unrestricted at $B/2$.
In the new interval of width $H'$ the first visit
event with any remaining deadline is determined by the
state after $\lfloor(\log_2 H')/4\rfloor$ steps. Indeed
all these steps remain far above the fixed target since
a positive input loses at most half per step. A deadline
shorter than this gives the empty event. Hence the class
can be erased at cost $O_A(W_j^{-A})$ by Tao (1).
This argument compares stopping after j synthetic steps
and then running genuinely, with taking one further
synthetic step when still active.

Now $\mathbb E S\le(an-K+1)/\lambda$ by taking
expectations at $S\wedge m$ and letting m grow. Thus
$O_A(an K^{-A})$ suffices for the total error. The same
proof works for the eventual event.

## 3. Finishing the comparison

Fix the synthetic history. Then
$W_S+a\log_2(U/X)$ has density $O(1/a)$ on an interval
of length a with all octave indices $m\ge K-2$. The
logarithmic width parameter has
$\epsilon n/(K-2)=o(1)$. The proof of (M6) hence gives
$$
       \mathbb E_U
        |\Pr(\tau(Y')<\infty\mid U,\text{history})-d_1|=o(1)
$$
uniformly over histories. Each individual integer in
octave m has probability $O(1/(a2^m))$ after averaging
over U. By Target (4), on hits and allowing unconditional
exceptional mass tending to zero,
$$
                     \tau(Y')=K/\lambda+o_P(\sqrt{an}) .
$$
Indeed in each of the $O(a)$ octaves the error from
$m/\lambda$ on hits is tight in units of $\sqrt m$
for uniform starts by the cited initial-interval result
(enlarge to twice the octave start). Sum with the above
density bound. Here $m=K+O(a+1)$, $K=o(an)$ and
$a=o(\sqrt{an})$.

Finally $(S-(an-K)/\lambda)/(\sigma\sqrt{an})$
converges to a standard Gaussian. For example, the
strong law gives $S\sim(an-K)/\lambda$, and the
centered sum at S differs from the centered sum at
the nearest deterministic time by $o_P(\sqrt{an})$ by
the maximal inequality on a window of relative width
tending to zero. Apply the ordinary central limit theorem
and the bounded overshoot. In the conditional probability
of §2 we may therefore replace the deadline test by the
test on $S+K/\lambda$ together with eventual arrival
of $Y'$, at $o(1)$ cost in mean over U.

The last mean-absolute estimate for eventual arrival and
independence of S from U prove (D12).

## 4. Prediction of an actual finite event

Consequently [Reading](Reading.md) holds also for these
central deadlines on the vector of powers with exponent
at least two. In the reference experiment the jitters
are independent conditional on U, so (D12) gives the
same coupling with Bernoulli variables of parameter
$d_1\Phi(z)$, independent of the transcript, with
uniformly vanishing per-coordinate errors. For example
the event that the **ordinary square** first reaches
one by $\lfloor 2n/\lambda\rfloor$ has limiting probability
$d_1/2$, strictly positive and at most one half. An observer
as in Reading can do no better than always answering
“late or never” up to a vanishing advantage. No assumption
of a counterexample is needed. [Probes](Probes.md)
gives the stronger single-coordinate consequence.

[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[hit]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TARGET.md
