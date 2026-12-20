# Computation inside the shortcut map

**Source-qualified import, 20 December 2026.** The sources below have different evidence levels. We give interfaces, independently checkable arithmetic and direct links. No upstream software is required by the three-generator test.

## What is predicted

Use $T(2a)=a$ and $T(2a+1)=3a+2$, with bit length $\ell(x)$ for positive $x$. Both of Tristan Stérin's posts study the one-bit function

$$F(x)=T^{\ell(x)}(x)\bmod 2.$$

This is in P by ordinary simulation. Its value survives appending any number of zero bits to $x$, because $T(2x)=x$. In particular, restricting to starts with immediate descent preserves the entire prediction problem. The [first-descent reduction](../descent/Collatz_first_descent.md) changes the observable to avoid this issue.

## The five-label construction

[Stérin, 7 December](https://tristan.st/blog/computing_with_collatz) gives the permutation reduction. His [Rocq package](https://github.com/tcosmo/computing_with_collatz/tree/b224f76c1746dd23dfc081a1c21a4e3a6c291e90/NC1) includes [the exact specification](https://github.com/tcosmo/computing_with_collatz/blob/b224f76c1746dd23dfc081a1c21a4e3a6c291e90/NC1/Statement.v). The source reports a closed proof of the seed simulation for an arbitrary list of even permutations of five labels. This scope excludes the complexity theory around the simulation. We did not rerun Rocq.

For the optional full-table replay, download only the [pinned CSV](https://raw.githubusercontent.com/tcosmo/computing_with_collatz/b224f76c1746dd23dfc081a1c21a4e3a6c291e90/NC1/a5-constants.csv). Run `python3 -B descent/replay_table.py /path/to/a5-constants.csv` from the packet root. SHA-256 of the stripped UTF-8 table with LF line endings is `1796ae43f06f5bfe2f214c4fdb9d20d7ad8cc6dbe54c328975765a08e3dda023`. The replay checks all 300 transitions and all words of lengths one and two. The two designated outputs occur 732 times each. Longer examples use the three-generator test.

## The moving labels

[Stérin, 19 December](https://tristan.st/blog/computing_with_collatz_2) attributes the proposed L-hardness result to GPT-6.3-Astra and explicitly marks it pending verification. Read the [13-page draft](https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf), [TeX](https://tristan.st/computing_with_collatz_2/collatz_logspace.tex) and [ladder script](https://tristan.st/computing_with_collatz_2/collatz_ladder.py) as separate artifacts. The following reconstruction uses the draft. We have not certified its proof or run its script. The GitHub [L directory at the inspected commit](https://github.com/tcosmo/computing_with_collatz/tree/b224f76c1746dd23dfc081a1c21a4e3a6c291e90/L) contains Leen's source and a README.

* A record $b_i+3^{a_i}H$ parametrizes a possible state. The unread continuation $H$ is shared. For a block of $k$ bits set $H=r+2^k3^{-s}H'$ with $s=\lfloor k/2\rfloor$. If $u_i$ odd departures occur, the new exponent is $a_i+u_i-s$. This is bookkeeping in the 2-adics, with a final finite ordinary representative required.
* The draft's Lemma 1 uses Fourier concentration from [Leen's pair estimate](https://doi.org/10.5281/zenodo.23268751) and separation of dilations to obtain a ball in the convex hull of centered odd counts for separated exponents. This allows a choice improving a linear functional. It does not prescribe an arbitrary vector exactly.
* Proposition 1 attempts an adjacent conditional exchange. The small arithmetic identity is $T^7(74,75,76)=(17,16,17)$ coordinatewise, with three odd departures in each coordinate. Two versions of each unaffected label are then coalesced using a common choice of future bits. The list of labels at the end of the operation is to be independent of the switch setting. That independence matters when encoding the entire program with nonuniform threshold circuits.
* The source problem is order along a directed line. The walk is undone except for its answer flag. This leaves just two possible output labels. The draft uses a short parity readout, then a six-step prefix to match the seed length. The reduction uses advice depending on the problem and the length, without an efficient uniform procedure for finding that advice.

### Two independent scope checks

1. On page 10 the six possible low residues of the seed modulo 64 are $4,8,24,34,49,48$. Five are even. The sixth gives $T^2(x)=(3x+1)/4<x$. Every seed in this last encoding descends in at most two steps. This does not settle its total stopping time.
2. Suppose $m>1$ is a least nonconvergent seed. Necessarily $m\ge7$ by inspection and $T^i(m)\ge m$ for all $i$. If $u$ of the first $k$ departures are odd, then
$$
1\le \frac{T^k(m)}m\le 2^{-k}(3+1/m)^u.
$$
Since $(22/7)^3<32$, every such prefix has $u>3k/5$. Lemma 1 of the draft chooses blocks with $u\le 3k/5$ on each controlled label. It cannot directly supply the initial prefix of this particular seed. A later block may spend height previously accumulated.

See [the earlier mergers](mergers.md) for the difference between choosing new bits and choosing a competitor. A stronger classification of finite prediction by itself forces neither a cycle nor an escape.

## Arithmetic inputs elsewhere in the project

The [MIT checks](https://math.mit.edu/~drew/alpoge-anon-claude/) and [further statements](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html) have a dedicated [Collatz comparison in PR 245](https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/GUIDE.md). To reuse a result, pin the exact arithmetic statement and supply the passage to orbit data. For instance, a drop conditional on a square offset still needs occurrence of the square. No unlocated assertion about absolute shtukas or inference from a project title is an input here.
