# One more step for every launch below $2^{31}$

**Finite exact replay, 22 December 2026.** Both C++17 implementations
gave the same five counts at every horizon from 2 through 31, including
all positive launches below $2^{31}=2,147,483,648$. The
[Python replay](check_transfer.py) checks the table through 20.
These are finite counts for the shortcut map, with unbounded
smaller-launch clocks certified by orbit coverage. They illustrate
[Loss](LOSS.md) and do not establish the asymptotic estimates.

## A date where the two tests separate

Through 29 steps, 6,385,637 launches below $2^{29}$ stay strictly above
their start. All of them still pass at step 30. Of the 1,782,420
that are also least ancestors at step 29, exactly 116,603 lose that
property at the next step. They stay above their launch but a smaller
integer reaches their new endpoint.

![One-step losses split between a smaller arrival and falling to or below the launch](retention.svg)

Here are the later dates where no growth survivors are lost.
The last column divides the preceding column by $|A_n|$.

| $n$ | Growth survivors | Least ancestors | Lost at the next step | Share lost |
|---:|---:|---:|---:|---:|
| 13 | 367 | 115 | 10 | 8.70% |
| 16 | 2,114 | 646 | 42 | 6.50% |
| 18 | 7,495 | 2,222 | 173 | 7.79% |
| 21 | 46,611 | 13,632 | 1,004 | 7.37% |
| 24 | 286,581 | 83,305 | 5,613 | 6.74% |
| 27 | 1,762,293 | 512,023 | 35,181 | 6.87% |
| 29 | 6,385,637 | 1,782,420 | 116,603 | 6.54% |

The [full table](retention.csv) has columns for the horizon, strict
growth count, least-ancestor count, each count one step later **on
the same launch interval**, and the number of former least ancestors
who still grow but have acquired a smaller competitor. This last
column excludes those that drop or return to their own launch.

## Why the unbounded comparison is finite here

[retention.cpp](retention.cpp) processes all launches in increasing
order. Start with the forward-closed orbit of 1. Read the current
orbit until its first visit to the old union, then insert the new
part. The union remains forward closed, so date $k$ has no smaller
arrival exactly when $k$ is before that first visit. For the growth
test run until the first non-growth or the required horizon. The
computations use unsigned integers with a checked numerator and
stop with failure on an unresolved orbit.

[check_retention.cpp](check_retention.cpp) stores only possible
merger states, and starts only odd launches. An even start fails
immediately and goes directly to a smaller launch. At a larger
target state $y>x$ it adds no new reachability. A first encounter
of two paths at $y>x$ with distinct immediate predecessors requires
$y\equiv2\bmod3$, because otherwise the only predecessor is $2y$.
An encounter already at the odd launch $x$ is detected by date one,
since $T(x)\equiv2\bmod3$. This suffices for the joint test at all
positive dates.

More explicitly, at each odd launch the stored merger states above
it are exactly those visited by smaller launches. Scan until the
first strict drop or stored merger. At a drop the omitted orbit
continues from a smaller launch, and at a stored merger it already
belongs to the old union. Store every new merger state in this
prefix. This preserves the invariant by induction and covers every
first loss while growing. Earlier starts are smaller than the target
states being compared, so a zero-length competitor at one of these
states is impossible. The checker continues the growth test separately
after a meeting, including the extra step beyond the final horizon.

## Independent count by parity words

The Python checker also reproduces the entire growth column by a
small dynamic program. Start with the empty word and its odd count
zero. At each date append 0 and 1, grouping by the new count $q$,
and keep a child at depth $i$ exactly when $3^q>2^i$.
These positive words give distinct strict growth survivors by the
parity bijection. Agreement with the ordinary census shows that
there are no additional strict growth survivors in these specific
rows. No all-length equivalence is assumed. Whenever the smallest
retained count at $i$ already satisfies $3^q>2^{i+1}$ the checker
also requires one more step of growth for the entire row.

## Replay

Run from this directory. The default horizon is 20 for both programs.
The full runs require a 64-bit environment with substantial free memory.
Run them sequentially. At 31 the first dense array uses 8 GiB and the
second 4 GiB, each with additional storage for larger states.

~~~sh
c++ -O3 -std=c++17 -Wall -Wextra -pedantic retention.cpp -o /tmp/retention
c++ -O3 -std=c++17 -Wall -Wextra -pedantic check_retention.cpp -o /tmp/check-retention
/tmp/retention 31 > /tmp/retention-replay.csv
diff -u retention.csv /tmp/retention-replay.csv
/tmp/check-retention 31
python -B check_transfer.py
python -B plot_retention.py > /tmp/retention-replay.svg
diff -u retention.svg /tmp/retention-replay.svg
~~~

The SHA-256 digest of the LF-terminated CSV is
`abbbdac18fbd45e2c569257f67628fe773b6440fba9709d5569ce7dfad33ad10`.
Neither program assumes convergence beyond the launches it covers.
