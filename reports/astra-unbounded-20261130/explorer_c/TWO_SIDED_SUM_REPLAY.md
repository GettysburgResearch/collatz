# Exact ordinary carry-sum steering replay

The [standalone C++ verifier](../../../research/astra-unbounded-20261130/explorer_c/check_two_sided_sum_steering.cpp) was compiled and run with GNU C++ in both configurations below. It uses unsigned 128-bit integers for the short consecutive-output masks and explicit exceptions for failed assertions. The optimized build and the undefined-behavior-sanitized build gave identical output. The verifier reconstructs all tables from the two block sizes.

```sh
g++ -std=c++17 -O3 -Wall -Wextra check_two_sided_sum_steering.cpp -o /tmp/collatz-sum-check
/tmp/collatz-sum-check
g++ -std=c++17 -O2 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=undefined check_two_sided_sum_steering.cpp -o /tmp/collatz-sum-check-ubsan
/tmp/collatz-sum-check-ubsan
```

```text
Complete pair-word cross-check matched at all grades through eight ticks.
High 22/14, all 4782969 reverse residues covered in [6q,16q), minimum 1.
All 4194304 starts at each of 94 interval sizes have an output run one longer.
Low 11/6, all 729 reverse residues covered in [0,24q).
```

The small comparison enumerates both full raw words directly. The larger finite assertions use exact bitset reachability and integer interval masks. No floating-point transform enters this verifier.
