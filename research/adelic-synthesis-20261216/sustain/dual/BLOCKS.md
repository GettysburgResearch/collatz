# How truncating the launch sum affects concentration

**EMPIRICAL.** We test a possible diagnostic for the scalar escape criterion in [Mass](MASS.md). In a truncation at $Y=2^k$ use every positive odd launch $y<Y$. In next-odd time put
$$
 w_q(y)=H_q(y)^{-2},\quad M_{q,Y}=\sum_{y<Y\ {\rm odd}}w_q(y),\quad
 C_{q,Y}=\max_{y<Y\ {\rm odd}}w_q(y)/M_{q,Y},\quad
 N_{q,Y}=M_{q,Y}^2/\sum_{y<Y\ {\rm odd}}w_q(y)^2 .
$$
Here $H_q(y)=2^{T_q}S^q y/3^q$ for total halving count $T_q$. The concentration statistics count launches, even those that later merge. They differ from the moment of endpoint masses in [Powers](POWERS.md). The final column below counts launches whose odd trajectory has not yet reached 1 at depth q.

A fixed escape forces a nonzero lower bound on the maximum share and a finite upper bound on effective count $N_{q,Y}$ once Y includes its launch, since $M_{q,Y}\le\pi^2/8$. Thus divergence of the effective count even on one sequence with q and Y tending to infinity would exclude escape. The reverse implication is not asserted. A small effective count in a finite sample can result from removing nearly all launches carrying appreciable mass at that depth.

## One depth under different cutoffs

At $q=275$ the largest share changes dramatically. With cutoff $2^{24}$ all sampled starts have reached the fixed point of the odd map. Raising the cutoff introduces many trajectories still in their preperiod.

| Cutoff | Truncated mass | Largest contributor | Share | Still outside 1 |
| ---: | ---: | ---: | ---: | ---: |
| $2^{24}$ | 3.48147681e-18 | 15733191 | 82.61% | 0 |
| $2^{31}$ | 1.19255389e-14 | 36791535 | 5.16% | 4,022 |
| $2^{33}$ | 1.33883457e-14 | 36791535 | 4.60% | 33,956 |
| $2^{35}$ | 1.40920939e-14 | 36791535 | 4.37% | 261,532 |
| $2^{37}$ | 1.44092602e-14 | 36791535 | 4.27% | 1,890,317 |

## Selected depths for $Y=2^{37}$

| q | Truncated mass | Largest contributor | Share | Effective count | Still outside 1 |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 100 | 1.4920294e-07 | 13255 | 3.18% | 268.688 | 20,915,181,165 |
| 150 | 6.56285935e-10 | 230631 | 2.49% | 418.377 | 2,342,413,935 |
| 200 | 1.06645164e-11 | 1723519 | 2.95% | 349.471 | 150,198,524 |
| 250 | 1.97944743e-13 | 8400511 | 6.22% | 88.7215 | 8,590,357 |
| 275 | 1.44092602e-14 | 36791535 | 4.27% | 216.361 | 1,890,317 |
| 300 | 2.89925884e-15 | 63728127 | 8.49% | 76.4756 | 419,261 |
| 325 | 1.08261415e-15 | 63728127 | 22.72% | 13.7603 | 95,529 |
| 350 | 7.68863923e-16 | 63728127 | 31.27% | 7.50624 | 25,474 |
| 375 | 6.95040166e-18 | 1412987847 | 5.15% | 121.903 | 6,079 |
| 400 | 7.88165783e-19 | 4578853915 | 5.91% | 65.4017 | 1,067 |
| 425 | 1.8309329e-19 | 4890328815 | 17.22% | 23.6909 | 264 |
| 450 | 2.9753417e-20 | 13371194527 | 18.75% | 15.3549 | 55 |
| 475 | 3.85389432e-25 | 31694683323 | 11.01% | 14.2262 | 0 |
| 500 | 2.18254382e-31 | 31694683323 | 11.01% | 14.2262 | 0 |

For example, the substantial concentration around $q=350$ is transient. Once an odd trajectory reaches 1, its subsequent weights decrease by the exact factor $9/16$ per step. Once every sampled trajectory has reached 1 the shares freeze, regardless of what happens above the cutoff.

## Truncation and arithmetic

The mathematical truncation bound, **separate from floating-point error**, is
$$
     0\le M_q(2)-M_{q,Y} \le \sum_{y\ge Y\ {\rm odd}} y^{-2}
                      \le \frac1{2Y}
$$
for even Y. The last inequality integrates the convex function $x^{-2}$ on the width-two intervals centered at the omitted odd integers. At large q this bound can exceed the entire reported mass. In particular the last rows cannot be used as estimates of the infinite sum to small relative error.

The program uses integer arithmetic for the ordinary trajectory, switches to checked 128-bit operations if needed, and accumulates the weights in double precision with the update $w\gets w(3x/(3x+1))^2$. It groups terminal contributions before applying the fixed-point factor. [check_blocks.py](check_blocks.py) checks completeness of the tabulation by shell and date, tests monotonicity and terminal behavior, and directly recomputes all trajectories and weights in the first seven shells with exact rational arithmetic before comparing to the floating-point results. The full large sum has no interval-arithmetic certificate. This is a test of concentration, with no claim of a new range record for ordinary Collatz verification.

[Source](mass_blocks.cpp) takes first and last shell indices, maximum odd depth and worker count. From this directory a small replay is

```sh
g++ -std=c++17 -O3 -fopenmp mass_blocks.cpp -o /tmp/mass_blocks
/tmp/mass_blocks 0 16 500 2 > /tmp/mass-small.csv
python3 -B check_blocks.py /tmp/mass-small.csv
```

For the displayed cutoff use shells 0 through 36 instead. Disjoint consecutive shell runs can be supplied as separate CSV files to the checker. Runtime increases with the number of launches.

For long runs the optional environment variable `MASS_PREFIX` names a scratch path prefix. Each shell and depth has its own checkpoint, replaced by a rename after each group of eight batches. Use a private directory and the same executable and architecture to resume a trusted run. Restarting with the same arguments and prefix regenerates completed rows and resumes an interrupted shell. Recreate the output CSV instead of appending to it.
