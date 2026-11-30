# Finite positive cover certificates for all native dates

The explicit capped-basin prefix solver was compiled with C++17 and checked against fresh direct enumeration of the entire capped inverse language through the depth allowed by the empty-word upper bound. The small-word checker independently evaluates Levenshtein distances by ordinary two-string dynamic programming. Its two-state cross-check also evaluates the closed equal-bit-pair formula.

```
1530 independent capped word distances and 10758 prefix entries passed
255 exact standard-cycle run-pair formula values passed
```

For each ordinary positive seed `x≤X` we generated the whole native trajectory to its first hit. At every earlier date we computed the capped-tree upper bound and minimized it with appending the actual remaining native path. All later dates cost at most one. These are upper certificates for the unrestricted all-date maximum `F(x)`. A maximum of the upper bound need not equal the maximum of the true distances. The normalized column is the maximum across the entire displayed seed range, and its maximizing seed can differ from the one in the absolute column. It uses `log₂(x+1)`.

| cap | retained physical heights | seed limit | maximal certified upper | source, first date | maximal normalized upper | source |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 65,536 | 57 | 60,975 at 154 | 3.7442628 | 27 |
| 128 | 83 | 65,536 | 56 | 60,975 at 154 | 3.7442628 | 27 |
| 1,024 | 440 | 65,536 | 56 | 60,975 at 154 | 3.5229091 | 60,975 |
| 8,192 | 5,090 | 65,536 | 48 | 52,527 at 165 | 3.0611329 | 26,623 |
| 2 | 2 | 1,048,576 | 83 | 626,331 at 236 | 4.3236166 | 511,935 |

The million-seed row uses only physical comparisons confined to the standard cycle or the supplied seed’s own terminating path. It yields no estimate for unexamined seeds. Heights were checked for overflow before every native odd step; the explicit step-limit guard never fired. With a working directory of `research/edit-cover-20261130/explorer_c/`, reproduce the checker and examples by

```sh
python check_capped_prefix_covers.py
c++ -std=c++17 -Wall -Wextra -pedantic -O3 capped_prefix_covers.cpp -o /tmp/capped-prefix-covers
/tmp/capped-prefix-covers 8192 65536
/tmp/capped-prefix-covers 2 1048576
```
