# A factor-three odd strip is impossible up to a 65,536-bit minimum

**PROPOSED finite-range theorem.** Let s be the least odd state and M the greatest odd state of a positive integer cycle of the odd Collatz map U(x)=(3x+1)/2^v₂(3x+1). If 2^71≤s≤2^65536, then M>3s. This covers every positive cycle in the stated height range, irrespective of its word, its period, its number of runs, or any least-disagreement condition.

## Possible clocks and words

Assume M≤3s. Write p for the number of distinct odd states on one least period and h for the sum of the p valuations. Since 2^e=(3x+1)/U(x)≤9+1/s, every valuation e belongs to {1,2,3}. Multiplying the p exact steps and taking logarithms gives

    1/(7s) < h/p − log₂ 3 < 1/(2s).

Indeed the mean of log₂(1+1/(3x)) lies between the indicated bounds by t/(1+t)≤ln(1+t)≤t and 2/3<ln 2<7/10.

Read a length-j odd past backwards from a terminal y. If A is its cumulative valuation, the ancestor is y 2^A/(3^j Q_j), with Q_j the product of the j forward factors 1+1/(3x). For j≤256,

    1 ≤ Q_j ≤ 1/(1−256/(3s)),       3Q_j ≤ 3000001/1000000.

The geometric majorant follows by expanding the product. The bound holds at 2^71 and improves as s grows. In a bin lo/scale ≤ y/s ≤ hi/scale, a possible grade A must obey

    hi·2^A ≥ scale·3^j,
    1000000·lo·2^A ≤ 3000001·scale·3^j.

The actual y/s is between 1 and 3; the same holds for the ancestor divided by s. Thus 1/3≤2^A/3^j≤3.000001. The replay only needs the five grades within two of floor(log₂(3^j)), intersected with [j,3j]. Starting at grade zero, it adds the counts at A−1, A−2 and A−3. This independently enumerates an overcount for the unrestricted strip. It imposes no extra condition on where a valuation-two or valuation-three step lands.

Use scale 64 and bins [i/64,(i+1)/64], 64≤i<192, together with the endpoint {3}. Summing over the bins yields a full 256-step count <2^159. The intermediate overcounts, capped by the trivial 3^j, are at most 2^(8+159j/256) for every 1≤j<256. Split an arbitrarily long past into 256-step blocks and one residual, obtaining at most 2^(8+159k/256) length-k words. Cyclically extended pasts exist even if k>p. A word fixes y modulo 3^k by the inverse affine numerator congruence, and oddness gives the remaining modulus 2. For k=ceil(log₃(2s)), each word permits at most one odd value in [s,3s]. The integer inequality 2^(159·5)<3^(256·2) thus gives

    p ≤ 2^10 s^(2/5).

The overcount uses finite native word restrictions on every actual cycle and does not count ordinary starts in unrelated components.

## The finite lower octaves

For 2^m=L≤s≤U=2L fix k within three to five below ceil(log₃ U) and put w=2·3^k. Use half-open terminal bins [1+iw/U,1+(i+1)w/U) intersected with the closed strip [1,3], including its possible final singleton. Every bin has physical width at most w and contains at most one odd endpoint of a given word: distinct such integers differ by at least w, and the original bin is half-open. For the grade test one can safely include both bin endpoints. Summing over bins bounds p. This uses exact physical locations, including the parity improvement in the final modulus.

A necessary bracket for the rational h/p is [γ_lo+1/(7U), γ_hi+1/(2L)], where γ_lo≤log₂ 3≤γ_hi are rational. The smallest denominator of a reduced fraction in this bracket is a lower bound for p even if gcd(h,p)>1. The arithmetic helpers are the series bracket and interval continued-fraction algorithm documented in the [independent numerical certificate](../coordinator/BOUNDED_MINIMUM_INTERVAL.md). The strip recurrences and all constants specific to this theorem are separate.

Every octave 71≤m≤191 gives a strict contradiction. The smallest ratio of the required denominator to the best of the three word counts occurs at m=75 and is exactly 137528045312/6266290176, exceeding 21.

## The upper octaves

For s≥2^192 the period bound gives p²<s. Thus the reduced fraction h/p is a continued-fraction convergent to log₂ 3 by Legendre's criterion. Write q for its reduced denominator. On the specified full range q≤p≤2^10 s^(2/5)<2^32768. All next partial quotients up to this denominator cutoff are less than 32768 by the shared rigorous rational-bracket computation. Hence the approximation error exceeds 1/((32768+2)q²). On the other hand

    (32768+2)p² ≤ (32768+2)2^20 s^(4/5) < 2s

throughout the upper range. This contradicts the upper clock error 1/(2s).

[Exact replay](check_narrow_finite.py) returned full block bit length 159, the stated minimum ratio over 121 octaves, and 19,238 continued-fraction quotients with maximum 24,477. It retains the actual valuation-three paths. The theorem alone gives no exclusion beyond its upper endpoint; any combination with an independent all-height tail estimate must respect that estimate's width and height hypotheses.
