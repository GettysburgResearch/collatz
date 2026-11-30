# Every inherited ordinary boundary has one of two arithmetic witnesses

**Priority.** The density-one discrepancy for dyadic and denominator-three corners, including the same translated-block error, was already proved at commit 79051a1a. PR182 treats the terminal germs explicitly and identifies the nonpersistent tripled intervals. PR222 already extracts a tripling witness at controlled depth from each specified unequal pair. The first alternative below records the simultaneous oriented comparisons and the locations \(m/2^j\to x\) at infinitely many levels of the same noncorner cut. In two terminal phases an elementary identity strengthens density one to eventual certainty. [Earlier complete corner estimate](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md) · [PR182, tripled births and terminal formulas](https://github.com/GettysburgResearch/collatz/blob/a30402b7849c437edf245974d9f436d1f105e08e/research/high-variance-closure-20261124/BOUNDARY_RAYS.md) · [PR222, local tripling witnesses](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/LOCAL_TRIPLING_WITNESS.md).

Let \(f\) be a binary invariant mark of the positive shortcut map. Fix **one** actual adjacent interval with distinct left and right marks \(L,R\), and use its exact hereditary cut \(x\) and digit address. The following alternatives apply to its own address.

1. If neither \(x\) nor \(3x\) is dyadic, there are infinitely many distinct odd right endpoints \(m=\lceil2^j x\rceil\), all \(7\bmod 8\), with the oriented marks
   \[
            f(m-1)=f(3m-1)=f(3m)=L,\qquad f(m)=f(3m+1)=R.
   \]
2. If \(x\) or \(3x\) is dyadic, there is a **fixed positive odd** integer \(a\) such that \(f(3^e a)\ne f(a)\) for relative density one of all exponents \(e\). More precisely, after a fixed lower cutoff, in every translated integer interval of length \(K\ge 2\), the number of exponents giving equality is \(O(K/\sqrt{\log(2+K)})\). In two of the corner phases the inequality holds at every sufficiently late exponent.

The first alternative identifies a single ordinary real cut supporting simultaneous discrepancies at arbitrary heights. The second identifies a single ordinary multiplier base, allowing the exponent to vary. The distinction matters because the counterexample from signed native tests does not rule out recurrence of an individual **positive** multiplier base by a separate argument.

## The noncorner address

By [the exact tripling calculation](ONE_SIDED_TRIPLING_OF_HEREDITARY_CUTS.md), the input has no consecutive zeroes after its first one, and its tripled digits are one exactly at adjacent input ones. Under the noncorner hypotheses the inputs contain infinitely many zeroes and infinitely many ones, and the ones cannot eventually all be isolated: eventual alternation would give a dyadic triple. There are infinitely many runs of at least two ones immediately followed by a zero. At each of these terminating zeroes, \(n_j=\lfloor2^j x\rfloor\) ends in 110. The odd right endpoint \(m=n_j+1\) is therefore \(7\bmod8\). It has mark \(R\) and \(m-1\) has mark \(L\) by the definition of the hereditary interval.

For any \(m=8h+7\), the three raw steps from \(m-1\) are
\[
       8h+6\ \longmapsto\ 4h+3\ \longmapsto\ 6h+5\ \longmapsto\ 9h+8,
\]
and the three from \(3m\) are
\[
       24h+21\ \longmapsto\ 36h+32\ \longmapsto\ 18h+16\ \longmapsto\ 9h+8 .
\]
Also \(3m-1=24h+20\) goes through \(6h+5\) in two halvings, and the odd branch from \(m\) equates the marks of \(m\) and \(3m+1\). This proves the full assertion. The arguments \(m/2^j\) approach \(x\) from above. The computation concerns full ordinary trajectories with explicit early mergers. Equivalently the input substring 1101 gives an output substring 100, so its tripled neighboring interval must be flat at the same cutoff.

## The corners

For any fixed odd positive \(a\), any fixed \(d\in\{-1,2\}\), and every translated block of \(K\) nonnegative exponents, all but \(O(K/\sqrt{\log(2+K)})\) of the pairs \(3^e a,3^e a+d\) counted-merge, restricting to positive starts. This is the standard powers-of-three residue scan against the cited scalar synchronization estimate, not a new synchronization theorem. For \(t\ge3\) the powers of three have exact period \(2^{t-2}\) modulo \(2^t\); multiplication by odd \(a\) preserves their distinctness in a period. A translated exponent block of length \(K\ge 2^t\) gives each visited residue multiplicity at most \(1+K/2^{t-2}\). The proportion of all bad residues at the raw horizon \(t\) is \(O(t^{-1/2})\) by scalar synchronization for the fixed offsets. Taking \(t=\lfloor\log_2 K\rfloor\) proves the assertion after enlarging the constant for small \(K\). [Leen, quantitative synchronization](https://doi.org/10.5281/zenodo.23268755) · [Earlier project statement and scope of the signed-offset estimate](../../astra-unbounded-20261130/explorer_a/SHARP_SIMULTANEOUS_COUNTED_FUSION.md).

If the address is eventually all ones, the constant right dyadic endpoint becomes \(2^\ell a\) in the integer grid, with \(a\) its positive odd part and \(\ell\) increasing by one at each depth. One has \(f(a)=R\) and \(f(2^\ell a-1)=L\) at every sufficiently large \(\ell\). The elementary odd step \(2v-1\mapsto3v-1\) permits one to exchange one factor of two for one factor of three in the argument of \(v\mapsto f(v-1)\). Consequently \(f(3^\ell a-1)=L\) for every large \(\ell\). The scan with \(d=-1\) finishes this case.

If the address is eventually all zeroes, the fixed left endpoint gives \(f(a)=L\) and \(f(2^\ell a+1)=R\) for every large \(\ell\). For \(\ell=2s\) we have
\[
        f(2^{2s}a+1)=f(3^s a+1)=f(3^{s-1}a),\qquad s\ge1.
\]
The first equality iterates the two-step identity \(4u+1\mapsto 6u+2\mapsto3u+1\); the second uses that \(3^{s-1}a\) is odd, so the mark of its unhalved odd output agrees with its own. Here all sufficiently large exponents have mark \(R\).

Finally suppose \(x\) is nondyadic and \(3x\) is dyadic. After a fixed depth its input digits are strictly alternating, because its tripled digits are eventually all zeroes. Write \(\lfloor 2^j3x\rfloor=2^\ell a\) for the resulting fixed positive odd \(a\). The [one-sided tripling theorem](ONE_SIDED_TRIPLING_OF_HEREDITARY_CUTS.md) gives \(f(a)=L\) always and \(f(2^\ell a+1)=R\) on one whole late parity progression. If \(\ell\) is even on that progression, the preceding two-step calculation again gives \(R\) at every large exponent. If \(\ell=2s+1\), the two-step identity followed by one odd step gives \(f(2^{2s+1}a+1)=f(3^{s+1}a+2)\). The scan with \(d=2\) then gives the claimed exceptional count.

## Priority and remaining task

[Earlier exact global tripling criterion, commit 561d48a4](https://github.com/GettysburgResearch/collatz/blob/561d48a4d3a793a59b1cdf0406062ae1a6d47515/research/upper-bit-mergers/THREE_RAY.md) already proves that universal tripling compatibility suffices for Collatz. The [earlier finite variation comparisons](https://github.com/GettysburgResearch/collatz/blob/7d04c4dd756cfe495eb3eee78eba35a99085cd2a/research/upper-bit-mergers/TRIPLING_VARIATION.md) already use residue scans of nearby powers of three and a finite chain to bound adjacent changes by tripling defects. The present alternatives localize a witness from the descendants of **each specified boundary**, without assuming global tripling compatibility. Excluding a persistent noncorner pattern on a positive cut or proving positive upper-density return to the initial color on every individual power sequence remains open. Neither the residue scan nor the local mergers prove either global exclusion.
