# A finite no-descent record inside the basin of one

[The exact checker](../../../research/astra-unbounded-20261130/explorer_a/check_critical_cover.py) was run with standard Python assertions enabled. The ordinary source is

\[
 356384462244515537459985777050470471.
\]

Its first 120 physical shortcuts contain 78 odd departures. All intermediate heights are above the start, and the largest is the final one, \(4403288588302139692167273748046042168\). Its actual first hit of 1 occurs at raw clock 727.

At edit allowance 12, the exact source cap \(3^{12}2^{120}/3^{78}\) restricts the comparison arm to starting integers at most 43,012. The comparison depth must be between 108 and 132 inclusive. The checker examined all 512,962 words in this box that actually end at 1, including repeated visits on the terminal cycle. The smallest distance in the box was 28. The conclusion for the full, unrestricted tree is **distance greater than 12**. A word outside the box could achieve a value between 13 and 27. The bit-parallel Levenshtein implementation was cross-checked with the defining dynamic program on the first 30 sources when their words hit 1 within the box.

This finite positive witness uses no outside routing and has no bearing on the existence of escape. The simultaneous large-family construction in [CONVERGENT_RECORDS_FAR_FROM_THE_TREE.md](../../../research/astra-unbounded-20261130/explorer_a/CONVERGENT_RECORDS_FAR_FROM_THE_TREE.md) invokes the written routing theorem separately.
