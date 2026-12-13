# Exact paired clocks through 117 odd departures

**PROPOSED with a finite exact Python check.** Use the all-ones case
of [SHADOW](SHADOW.md). Starting at x, let the first i departures
all be odd. The second path starts from a positive z below x and
enters \(T^i x\) from an **even** predecessor. The table gives the
least possible numbers of odd departures and shortcut steps on the
second path, minimizing over all such x and z. The two minima in
each row are attained simultaneously. No restriction on the length
of either a competing search or an earlier common suffix is used to
compute the signed constant below.

| Native date i | Minimum signed doublings \(E_i\) | Signed magnitude d | Extra odd \(r_i\) | Visitor odd | Visitor total |
|---:|---:|---:|---:|---:|---:|
| 1 | 2 | 3 | 4 | 5 | 7 |
| 12 | 13 | 65 | 23 | 35 | 48 |
| 41 | 36 | 4241 | 62 | 103 | 139 |
| 52 | 43 | 6289 | 74 | 126 | 169 |
| 53 | 43 | 4193 | 74 | 127 | 170 |
| 65 | 51 | 8257 | 88 | 153 | 204 |
| 82 | 63 | 34135 | 108 | 190 | 253 |
| 94 | 72 | 135733 | 124 | 218 | 290 |
| 106 | 80 | 265503 | 137 | 243 | 323 |
| 117 | 86 | 206169 | 148 | 265 | 351 |

In the vocabulary of the
[41/53 returns](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/README.md),
these are clock costs while the path is still climbing by consecutive
odd moves. A return with intervening even moves is a different case.
A visitor who already joined earlier can follow a common suffix and
will have an odd final departure. The table does not bound such visits.

## Why a finite enumeration suffices

For an odd \(d>1\) whose negative trajectory first reaches \(-1\)
after i odd and E even departures, we certify
\[
                      d < 6\cdot 2^{E+i}3^{-i}.                  \tag{1}
\]
The signed magnitude map sends u to \(u/2\) at even u and
\((3u-1)/2\) at odd u. If we collect the odd magnitudes along the
simple path before arrival, then
\[
               d\,3^i 2^{-E-i} = \prod_u (1-1/(3u))^{-1}.
\]
For all odd starts below \(2^{20}\) the direct calculation verifies
that each reaches either 1 or one of two cycles avoiding 1, and
that in the first case there are at most 160 odd departures and
the product is at most \(9/8\). The finite calculation descends in
the start index, computing each initial part until it reaches a
smaller index or a verified alternative cycle. The guard on that
part is an assertion. No undecided trajectory is treated as a failure.

For an arbitrary path to 1 the product over odd u below \(2^{20}\)
is therefore at most \(9/8\). Start at its first such site, if any,
and bound by the product over the entire suffix. We prove an upper
bound for the other factors as follows.

Let \(N_l\) be a uniform upper bound on the number of odd magnitudes
before arrival that are smaller than \(2^l\). Through level 20 take
the minimum of \(2^{l-1}\) and 160, by the same first-visit argument.
For later levels always allow the trivial bound \(2^{l-1}\).
For \(j\ge1\), \(b=\lceil j\gamma\rceil<l\), another upper bound
is
\[
                 j + \sum_{k=j}^{l-1}\binom{l-1}{k} +N_b.        \tag{2}
\]
Indeed at most \(j-1\) sites have fewer than j odd departures left.
For a given site with j remaining, follow j complete odd-to-odd
steps and write L for their shortcut cost. If \(L<l\), at least
j of the next \(l-1\) parities **after** the initial odd bit are
odd, counting the new odd endpoint. One can extend the sequence by
the fixed point 1 for this test. Parity injectivity modulo \(2^l\)
gives the binomial term. If \(L\ge l\), the odd endpoint is below
\(3^j\), since the initial magnitude was below \(2^l\) and every
affine correction decreases the real magnitude. These endpoints are
distinct on the simple path, including at most one final 1. This
accounts for the j in (2), namely the \(j-1\) late sites and the
possible final 1 omitted from \(N_b\). The use of a fixed *odd*
count permits different raw clocks.

Take the smallest available bound at every level. Integer arithmetic
in the script verifies
\[
               \sum_{l=21}^{750}2^{-l}N_l<9/2 .
\]
For larger l, the simple parity count of SHADOW on the full interval
below \(2^l\), using l raw steps, gives
\(N_l\le l+2\cdot2^{49l/50}\). Indeed
\(H_2(3/5)<49/50\) and \(3\gamma/5<49/50\). The remaining
weighted sum is less than \(1/100\), grouping the geometric term
into blocks of 50. Each \(u\ge2^{20}\) contributes at least
\(1/u\) to the sum of weighted cumulative bounds by summing from
the first l with \(u<2^l\). The log of its part of the product,
summed over these u, is therefore at most
\[
        \frac{4.51}{3-2^{-20}} < 31/20 < \ln 5.
\]
The last strict inequality follows by retaining three positive terms
of the series for \(2\operatorname{arctanh}(2/3)\). Multiplication
by \(9/8\) proves (1).

For each \(1\le i\le117\), let E be the least even cost found in
the enumeration up to \(2^{20}\). The check verifies
\(6\cdot2^{E-1+i}<2^{20}3^i\). By (1) every improvement would
already be in that enumeration. This proves the exact minimum.
The script also verifies the visitor construction in SHADOW by
directly replaying one pair at every date. For every \(i\ge118\)
the enumeration and (1) give \(E_i-\kappa i>16\). For every
\(i\ge150\) no enumerated start remains, giving
\(E_i-\kappa i>20-\log_2 6\).

## Replay

Run the following in this directory with Python 3.8 or newer.

```sh
python3 -B check_gates.py
```

[Script](check_gates.py). The assertions and the displayed rows were
run in this checkout. No large positive convergence bound is used.
