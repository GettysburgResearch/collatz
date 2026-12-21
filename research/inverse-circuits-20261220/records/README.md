# A ballot sum for the missing density and a worst-case time theorem

**PROPOSED, SOURCE-QUALIFIED · 20 December 2026.** For the ordinary shortcut $T(2v)=v,T(2v+1)=3v+2$ we give written arguments and finite checks. The main outside input is [PR 248, Renewal §7, translated comparison (14)][renew] at head ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5. We also use its (2) for ordinary natural densities. These inputs and the new proofs need independent review. No result here establishes universal convergence or P-hardness of the ordinary problem.

## The shortest statement

Take all binary words of length $m^3$ whose excess of ones over zeros reaches $m^2$ for the first time on the final letter. For each word put
$$
       x=\left[-\sum_{j}2^{i_j}3^{-j}\right]_{2^{m^3}},
$$
where $i_j$ is the zero-based position of the j-th one, starting with $j=1$, and brackets mean least nonnegative residue. All the inverses are modular. If p is the density reaching 1, we obtain
$$
                 \lim_m\sum_w 1/x=(1-p)\log(4/3).
$$
There is no terminal condition. Every failure forces $p<1$. Splitting at $2^{m^3}/(m^3\,3^{(m^3+m^2)/2})$ separates the other-cycle density below from the escape density above, with the same factor. Each word below this threshold already witnesses a nontrivial cycle. At the other end of **the identical list**, the sum of $1/(2^{m^3}-x)$ tends to $\log(4/3)$ independently of the conjecture. Thus a method that only sees the magnitudes of the Fourier coefficients of the residue list cannot distinguish the two cases.

The [frequency calculation](BAND.md) localizes the signed difference to a single band with $\log_2 a=(\log_2 3)t/2+O(h)$. After its normalization, this band has a strictly positive limiting contribution even if Collatz fails.

The difference from [PR 248, Bridge][bridge] is the use of one first passage of the centered odd count to measure all failures, followed by a separation by ordinary size. A proof of decay of the positive reciprocal sum, even on one unbounded subsequence, is missing. The computations below give no numerical evidence for claiming that decay.

## Reading order

| Result | What to check |
|---|---|
| [Ballot](BALLOT.md), [Split](SPLIT.md), [Reflection](REFLECTION.md) | The displayed formula, its division between two kinds of failure and its sign-sensitive Fourier form. In Ballot (6) the date is different for each terminal level, and every integer level has the correct parity. |
| [Flux](FLUX.md) | The last strict score record assigns total weight $\log(2/\sqrt3)$ to countably many explicit integer states. This is the common foundation. The main review point is the uniform incoming error (7). |
| [Concentration](CONCENTRATION.md), [Octaves](OCTAVES.md) | A maximal Gaussian tail before the last record and a uniform local calculation on an ordinary input octave. The additive local estimate in Octaves §1 suffices for the main ballot formula. |
| [Deadlines](DEADLINES.md) | For every fixed $A>4.81884\ldots=1/(1-\log_2(3)/2)$, an exponentially small proportion of $[2^n,2^{n+1})$ missing $An$ steps is equivalent to an $O(\log x)$ bound for all positive x. A stretched exponential gives an exact power of the bit length. |
| [Tilt](TILT.md) | Relative estimates for prescribed grades as far out as $t/2\pm t^{1-\eta}$ for every fixed $0<\eta<1/2$. The proof restarts the signed error recursion at a short date and bounds its positive propagation by the unknown tilted row itself. |
| [Pressure](PRESSURE.md), [Tails](TAILS.md) | The log tail for every moderate deviation and a relative asymptotic on each power range for the last record time. The same relative asymptotics for actual first hits throughout the power ranges would be equivalent to worst-case time $O_\delta((1+\log x)^{1+\delta})$ for every $\delta>0$. |
| [First](FIRST.md) | The balanced first-hit congruence limit of PR 248 extends to rare grades on the early side. Late arrivals have a different one-sided estimate. |
| [Five](FIVE.md), [Window](WINDOW.md) | Using all words with three fifths ones gives a zero lower-limit criterion. A moving size window gives an exact limit without the ballot restriction. |

## Finite checks

From this folder, Python 3.10 or newer with assertions enabled, standard library only.

~~~sh
python -B check_flux.py
python -B check_octaves.py
python -B check_tilt.py
python -B check_five.py
python -B check_ballot.py --long
~~~

* Flux checks three scores, the exact last-block identity at 24 endpoints per score through time 20, and the terminal partition through 16,384. At score $11t-20Q_t$ the input 13,255 reaches 1 at time 174 and first gets a positive score at 282.
* Octaves checks 8,162 exact path weights, interval coverings, and record time plus terminal time through the octave starting at 65,536. Tilt compares finite signed measures and the cut expansion with exact fractions at three biases.
* Five compares every residue with direct parity enumeration up to $5m=20$, checks first arrival sums through time 12 and evaluates the size window for $N\le6$. Ballot compares both signs to direct trajectories at every compatible height through time 13. The trigonometric finite identity gets a floating point sanity check through time 7. The band kernel gets a separate numerical check at modulus 257. The longer runs use reversed positive suffixes for complete word enumeration. For each printed integer lower sum add the number of words for an upper bound, then divide by $2^{64}$.

| Length t | Height h | Ballot words | Sum from zero | Sum from the other end |
|---:|---:|---:|---:|---:|
| 10 | 2 | 42 | 0.09606887 | 0.46654863 |
| 20 | 4 | 25,194 | 0.22740491 | 0.45919524 |
| 25 | 5 | 653,752 | 0.26268413 | 0.48125993 |
| 27 | 9 | 1,562,275 | 0.23645359 | 0.57481509 |

Only the last row above is on the cubic schedule. These are small finite values from two distinct regimes. The full limit for the reflected end on the cubic schedule is about 0.287682. No analytic assertion in this directory has been formalized in Lean.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[bridge]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/BRIDGE.md
