# Critical residues and arithmetic on an escaping trajectory

**Exploration. Both questions are OPEN.** Base [46fa0faa](https://github.com/GettysburgResearch/collatz/commit/46fa0faa7dc8d511c39927ab49903d7c375a6a92). No change to the accepted proof chain.

Use the shortcut $T(2m)=m,T(2m+1)=3m+2$. Let $Q_t$ count odd departures and $\nu=\log 2-(\log 3)/2$. For uniform integers $X\in[N,4N)$ put $n=\lfloor\log N/\nu\rfloor$.

1. Can one show $\liminf\Pr(T^nX\equiv8\pmod 9)\le 11/63$? [Nine](../further-20261216/sieve/NINE.md) gives a proposed equivalence with universal convergence using two specified inputs. The part above the stopping threshold already supplies this entire budget. A bound on the remaining part must control ordinary starts after the nominal width has collapsed.
2. If a positive orbit escapes, can one force a multiplicative relation among $C_i=2^{A_i}x_i-3^i x_0$ on its odd return map $2^{a_i}x_{i+1}=3x_i+1$, $A_i=\sum_{j<i}a_j$? [Path](../further-20261216/words/PATH.md) conditionally excludes nontrivial relations modulo any power supported on at most five sufficiently late dates for all but finitely many starts. [Scaling](../further-20261216/states/SCALING.md) gives a different conditional rank test for positive-density samples.

Restarting a putative escape avoids any finite set of exceptional launches. For each new launch the cutoff for late dates can change. A relation produced only for a different launch at every horizon need not contradict either estimate. Excluding escape alone would still leave cycles.
