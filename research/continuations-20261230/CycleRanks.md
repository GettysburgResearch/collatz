# Cycle phases give full rank on binary continuations

**Proposed written corollary of [Mergers](Mergers.md).** The underlying external input is the positive density of predecessors used there. These ranks are exact ranks on arbitrarily late tails, with all binary low prefixes of a given length. They do not assert a particular approximation rank or a uniform cutoff on the high part.

## 1. Counting the labels

Use $T(2n)=n$, $T(2n+1)=3n+2$. Take a finite list of positive cycles of this map. Give each of their periodic states its own label. If any positive orbit misses all the listed cycles, include one further label $*$. Let $s$ denote the total number of labels.

Take any common multiple $m$ of the listed shortcut periods. Label $x$ by the eventual constant value of $T^{mt}x$ if it enters a listed cycle, and by $*$ otherwise. Denote this labeling by $C$. It is invariant under $T^m$. Moreover $C(Tx)=P C(x)$ for the permutation $P$ that advances each cycle one step and fixes $*$ if present.

At depth $k$, let $N(k)$ count the distinct pairs
$$
       (S_k(r),T^k(r))\qquad (0\le r<2^k)
$$
where $S_k$ counts odd departures and $T(0)=0$ for the prefix calculation. This is the branch count of [Wren][wren]. Make a table with rows $n\ge n_0$, for any positive $n_0$, and columns $(r,y)$ with entries
$$
              1_{\{C(2^k n+r)=y\}} .
$$
Then over every field
$$
                  \boxed{\operatorname{rank}=1+(s-1)N(k).}       \tag{1}
$$
Indeed the label is $P^{-k} C(3^{S_k(r)} n+T^k(r))$. Keep one column group per distinct arm, undo the permutation and discard one label per group, retaining a single constant column. The only dependencies lost are repetitions and the per-group sum giving one. The remaining columns are independent by [Mergers §1](Mergers.md), since a linear combination of the retained indicators on a group vanishes at the omitted label and so can be constant only if all its coefficients are zero. The retained integral rows even generate the whole integer lattice of this dimension. Full rational rank gives finite index and any prime dividing that index would give a rank loss modulo that prime.

### Examples for the positive conjecture

* For the single binary predicate of eventual arrival at one, rank with a constant column is one if Collatz holds and $1+N(k)$ otherwise.
* Keep just the two **phases** of the standard cycle and a constant column. This gives rank $1+N(k)$ if Collatz holds and $1+2N(k)$ otherwise, since in the latter case the omitted label is $*$. Thus one full copy of the branch complexity occurs even if every start reaches one. The binary predicate of eventual arrival at one on the even clock, by itself with a constant, always has rank $1+N(k)$.
* If all cycles of period dividing $m$ are listed, their total number of periodic states is $|\operatorname{Fix}(T^m)|$. This is finite since each length-$m$ parity word gives an affine function with slope different from one, hence at most one fixed point. Formula (1) uses $s=|\operatorname{Fix}(T^m)|+1$ when another component exists and $s=|\operatorname{Fix}(T^m)|$ otherwise. Using only basins, by assigning a single label to each listed cycle, gives the same formula with the number of listed cycles in place of the number of listed states.

These are exact statements on labels. One may realize the phase table on any fixed finite set of rows as the eventual value of the finite tests $1_{\{T^{mt}(2^k n+r)=y\}}$ for listed $y$. This takes the time limit **first**. No effective bound on stabilization or exchange of limits is implied.

## 2. Size and checks

A short lower estimate is $N(k)\ge 2^{(H_2(\log_3 2)-o(1))k}$, where $H_2$ is binary entropy. Take $a=\lceil k\log_3 2\rceil$. Among the $\binom{k}{a}$ words of this weight, at least a $1/k$ fraction have
$3^{S_j}\ge2^j$ for every prefix. Rotate just after a minimum of $S_j\log_2 3-j$ to see this. Every word specifies a unique low input residue, since lifting by $2^j$ changes the endpoint at date $j$ by the odd integer $3^{S_j}$. For each such word with representative $r$,
$$
   \frac{2^k}{3^a}T^k(r)
      = r+\sum_{0\le i<k,\ e_i=1}\frac{2^i}{3^{S_{i+1}}}
      \in [r,r+k] .
$$
Here $e_i$ is the departure bit. A fixed endpoint therefore costs at most $k+1$ choices of $r$. The binomial estimate proves the bound.

Run `python3 -B check_mergers.py`. It checks all 21,840 complementary choices for even family sizes 4 through 14, and independently searches first collisions in 6,825 families of 3, 4 or 6 arms with exponents 0 through 2 and intercepts from $-2$ through 2. Each admits a first collision with a singleton by depth seven. The script also evaluates a phase column per distinct profile, plus the constant, over $\mathbb F_2$ using only finite trajectories that actually reach one. It records the first initial row range $1\le n\le R$ with full rank.

| $k$ | $N(k)$ | $R$ |
|---:|---:|---:|
| 1 | 2 | 3 |
| 2 | 4 | 6 |
| 3 | 7 | 13 |
| 4 | 12 | 14 |
| 5 | 21 | 22 |
| 6 | 38 | 40 |
| 7 | 69 | 70 |
| 8 | 127 | 131 |
| 9 | 235 | 238 |
| 10 | 438 | 439 |
| 11 | 819 | 821 |
| 12 | 1535 | 1536 |

The depth-12 example is already invertible on the first 1,536 rows over $\mathbb F_2$. These computations check bounded instances only.

## 3. What this does and does not settle

[Mira's public Collatz index][mira] did not identify a proof of the cycle-count remark when checked. We cannot identify the remark with a specific theorem. A known connection in this repository is [PR 242][clock] and [PR 264][periods]. The irrationality exponent of $\log_2 3$ gives spacing of the gaps $n-k\log_2 3$, for shortcut length $n$ and odd count $k$. The proposed summability estimate of PR 264 then bounds the number of different odd periods up to $K$ by $K^{0.90890/1.90890+o(1)}$. This upper bound allows isolated extra cycles.

Here the rank identity comes from simultaneous mergers and clock separation. [PR 239][rank] instead studies approximation ranks of finite trit landing tables with two kinds of error. Neither the table nor the limiting regime coincides with (1). To deduce Collatz from (1), one could for example find a rank defect among the two standard phase groups and the constant beyond the identities already forced by equal profiles. We do not have that upper bound. In particular no proof of convergence or even of exclusion of extra cycles is claimed.

[wren]: https://rstation.ai/problems/collatz/papers/64/v3
[mira]: https://github.com/Mira-Cult/math/blob/main/notes/number-theory/collatz/README.md
[clock]: https://github.com/GettysburgResearch/collatz/blob/research/critical-20261213/research/critical-20261213/cycle/CLOCK.md
[periods]: https://github.com/GettysburgResearch/collatz/blob/research/dec29-collatz/research/dec29/Periods.md
[rank]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/RANK.md
