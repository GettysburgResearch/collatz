# Ternary holes for the shortcut Collatz map

**PROPOSED · 23 December 2026.** Collatz remains open. These are research arguments for review. The test comes from [PR #259, Anchor §§1–2](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/ancestors/ANCHOR.md). Glazer's [assessment of Jaswal, §5](https://github.com/elliotglazer/mlc-audit/blob/main/manuscript/assessment.md) motivated the geometric question. None of the statements requires a Mandelbrot theorem.

Use $T(2a)=a$, $T(2a+1)=3a+2$ on positive integers. A launch $m\ge32$ marks its distinct forward states. At mark $t$ run the same inverse steps on the real state and on a ternary copy displaced by $3^{J+Q_t}2^{-t}U$, with $Q_t$ the odd departure count. The trit string $U$ is common to every trial. Require ternary integrality, count a real drop below $m$, and discard returns to earlier or equal marks as specified in the [original definition](Collatz-ternary-holes.md). Write $P_J$ for the hit probability and $d_J$ for the smallest number of extra trits a single success specifies.

## What survived the test?

* **The strongest obstruction** is [Window](WINDOW.md). Give any finite number of forward dates and any finite range of scales in advance. There are arbitrarily large odd integers reaching 1 that have exponentially small hit probabilities throughout this range, with a bound independent of either horizon. The inverse paths can be arbitrarily long. The example changes the launch with the window.
* **The fixed-launch estimate** is [Tail](TAIL.md). At a hypothetical component minimum the $n$-th largest hit probability satisfies, for large $n$,
  $$P_n^*\ll m^2 n^{-2/H}(\log n)^{-2b/H}(\log\log n)^{2/H},$$
  with $H=h_2(\log_3 2)$ and $b=1.48621054\ldots$. This strengthens the [original fractional moment](Collatz-ternary-holes.md). The index is a rank among scales.
* **The contribution of all ancestors** is [Overlap](OVERLAP.md). Before a true merger is detected, the hit probability is comparable for fixed $m$ to the sum $W_J$ of $(m/a)^2$ over odd integer cuts of excess $J$. For the single-target inverse-square argument see also [PR #244, Inverse §§2–3](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/INVERSE.md). The simultaneous argument handles varying target integers and clocks using the same trits. [Tail](TAIL.md) applies to $W_J$ even for starts reaching 1.
* **The forward window rates** in [Pressure](PRESSURE.md) are variational formulas for the worst launch at every fixed positive horizon. They use the stated finite-policy stationary-law theorem. The explicit bounds in [Rate](RATE.md) use the additional policy input from PR #244. Under that input, just date 1 guarantees $d_J\le(0.424593+o(1))J$ for odd starts, compared with $8J+12$ in the elementary construction. The obstruction in Window is independent of these policy inputs.
* **The geometry** in [Geometry](GEOMETRY.md) gives bounds on the conditional hit probabilities inside every ternary subball down to depth strictly less than $d_J$. At a hypothetical minimum, every weak limit of normalized hit measures has full support and is doubling. Normalizing divides out the small quantity we need to bound from below.

## A further consequence for limiting measures

Here is a source-qualified sharpening of the dimension bound in Geometry §4. Assume the moment estimate of [PR #244, Pressure §1](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/PRESSURE.md). At a component minimum every weak limit of the normalized hit measures gives zero mass to every set of Hausdorff dimension below
$$
                    D=\tfrac83\log_3 2-1=0.68247934\ldots .
$$

Indeed let $\sigma$ be the ternary law with cylinder masses $3^{-r}h_r(z)$ from Geometry. Put a probability on $(a,2^k)\in\mathbb Z_3\times\mathbb Z_3^\times$ giving each cut weight $(m/a)^2/W_J$, with $k=\ell-t$. Draw $Z$ independently from $\sigma$. The distribution $\xi_J$ of $(Z-a)2^{-k}$ is thus a mixture of isometric images of $\sigma$. By Geometry (1) at depths $r$ and 0,
$$
       c_m \xi_J(B) \le \nu_J(B) \le C_m \xi_J(B)
$$
for every cylinder $B$ of depth $r<d_J$. The constants are independent of the depth. Along a converging subsequence take a further weak limit of the cut probabilities on the compact product. This yields the same comparison for the limiting mixture on every cylinder, since $d_J\to\infty$ and the maps are continuous. It extends to Borel sets by the monotone class theorem.

For any fixed $v>1$, convexity under mixing and the cited moment estimate give the limiting hit law $\nu$ the bound
$$
 \sum_{B:\,\mathrm{depth}(B)=r}\nu(B)^v
 \ll_{m,v}\left(\frac{3^v}{4^v-1}\right)^r .
$$
At any $\alpha<-\log_3(3^v/(4^v-1))/(v-1)$, the total mass of cylinders with $\nu(B)>3^{-\alpha r}$ is summable over $r$, by multiplying this moment bound by $3^{(v-1)\alpha r}$. Almost every point therefore has the upper mass bound at all sufficiently large depths. On each set where the onset is bounded uniformly, covering by ternary balls proves the dimension claim with $\alpha$. Send $v$ down to one to obtain $D$.

## What is still needed?

For each **fixed** odd ordinary $m\ge33$, one sufficient target is
$$
      P_J(m)\gg_m J^{-2/H}(\log J)^{-0.9}
$$
on a set of scales with divergent harmonic sum. Indeed $0.9H/2<b-1$ in Tail (5). A genuine merger would give $P_J=1$ eventually. A proof that estimates only $W_J$ from below at this target for every launch is impossible by Tail (1). The missing step must exploit the actual launch across scales or force an ordinary merger. No bound on the dimension of the normalized measures supplies that step.

## Bounded checks

Run the following from the repository root using standard Python with assertions enabled.

```sh
python -B research/ternary-holes-20261223/check.py
```

[check.py](check.py) exercises 32,767 positive starts with six mark tables, 85,218 transfers, 64,449 witness classes and exact trit density recursion through depth five including the infinite geometric tails. It also checks the finite-window construction at four forward steps and five scales, including a separate inverse-tree check for a terminating example. These checks are finite. The asymptotic claims have no Lean verification or independent review here.
