# The heights throughout a cheap ordinary shadow

**PROPOSED written theorem.** Use the map, the absolute simple-path correction \(K\), and the nonmeeting alignment of [the two-ended peak theorem](CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md). The conclusion applies to two finite positive paths whenever the native segment is simple and no aligned states agree. Put \(F=\max(1,Kx3^s/y)\), where \(x,y\) are the initial states and \(s\) is the edit cost.

Let a matched run of length \(L\) start at \((i,j)\). At offset \(t\le L\), let \(a(t)\) be the number of odd bits of its first \(t\) columns. There exists a positive **integer** \(d\), constant throughout this run, with
\[
 |x_{i+t}-y_{j+t}|=d2^{L-t}3^{a(t)},\qquad
 F y_{j+t}\ge d2^{L-t}3^{a(t)}.                                     \tag{1}
\]
The endpoint identity on the complete run shows that the initial difference is \(2^Ld\) with \(d\ge1\). Applying the affine identity on the first \(t\) bits gives the exact formula, and the aligned prefix cap gives the second inequality. At each site in the run this bounds the difference below by \(2^{a(L)}\), since \(a(L)\le a(t)+L-t\).

**Occupation bound.** For every real \(B\ge1\), if there are \(r\) nonempty blocks of consecutive edited columns, the number of comparison departures below or at \(B\) is at most
\[
 s+(r+1)\lfloor\log_2(BF)\rfloor.                                    \tag{2}
\]
At most \(s\) such departures belong to edited columns. A matched departure with height at most \(B\) has only \(L-t\le\lfloor\log_2(BF)\rfloor\) bits left in its matching run. There are at most that many possible departures in each of at most \(r+1\) runs, since the terminal run vertex is not a departure on the run. Formula (1) also imposes \(a(t)\le\log_3(BF)\) and \(a(L)\le\log_2(BF)\) on every run containing a low site.

Fix an escaping source \(x\). At any unbounded sequence of dates with \(s=D_x(N)\le A\ln N\), select an actual minimizing standard source \(y\). For each fixed \(0<\eta<1\), at least \((1-\eta)N\) of the comparison's **first-hit** departures exceed
\[
             \exp(c_{A,\eta} N/\ln N).
\]
Indeed \(\ln F=O_{A,x}(\ln N)\), \(r+1\le A\ln N+1\), and the first-hit and total clocks are both \(N+O_{A,x}(\ln N)\). Take \(c_{A,\eta}>0\) sufficiently small in (2). Thus a low edit cost requires the same returned integer to spend nearly all the native clock above a stretched-exponential threshold. This is a conditional description of the witness, without an assertion that such a date exists. For fixed \(x\) the quantified witnesses are physical convergent seeds, and they can vary with \(N\).

**What this says about the size of an excursion.** If \(V>B\ge y\) and this witness reaches \(V\), take its last site \(\le B\) before the high visit. The next site is at most \((3B+1)/2\), so the minimum \(u\) of this remaining subpath through the visit lies in \((B,(3B+1)/2]\). Starting from this actual convergent \(u\), the path reaches \(V\) before going below \(u\). For the cheap-date witnesses, the upper endpoint \(V\) can be chosen at least \(\exp(cN/\ln N)\), while \(y\ll_{A,x}N^{A\ln3}\). In particular every multiplicative scale \(B\) between the selected source and peak has an actual convergent seed in that short interval with a physical no-descent excursion reaching the same \(V\). The interval of available scales depends on the cheap date. This supplies individual seeds on those scales, with no claim about a positive fraction in an octave or overlaps between date-dependent intervals.

**Formal scope.** [MatchedRunInterior.lean](MatchedRunInterior.lean) derives the exact single-multiplier interior factorization from an inductive trace of matched ordinary difference magnitudes. Its dyadic divisibility, both endpoint powers, and the common multiplier were compiled locally with Lean 4.36.0 and Std. The proof of (2), the seed transfer, and the asymptotic corollaries are written mathematics. The actual finite congruence checks certify no all-time path.

The exact-integer and rational [finite replay](check_shadow_profiles.py) tests one minimum alignment for each supplied pair, including later comparison returns to 1 and input shifts producing long agreement. It encountered 12,621 nonmeeting pairs, 43,323 matched runs, 138,150 interior vertices, and 85,942 dyadic occupation thresholds. The longest matched run had 40 steps. For each pair it used the actual native correction in place of the absolute cap. An optimum against a supplied comparison word need not be an optimum against the entire tree. [Receipt](../../../reports/edit-cover-20261130/explorer_a/check-shadow-profiles.json)
