# Ordinary Collatz and Rule 110

**PROPOSED, AI-generated, awaiting independent review. P-hardness is OPEN.** All trajectories use the ordinary shortcut $T(2z)=z$, $T(2z+1)=3z+2$ on a single positive integer. $Q_k$ counts odd inputs to the first $k$ steps. No masks or state changes are applied during the orbit. Finite residue specifications are implemented by positive representatives chosen before execution.

The targets are $F(X)=T^{\ell(X)}(X)\bmod 2$ and $G(X)=[\exists 1\le i\le\ell(X):T^i(X)<X]$, where $\ell$ is binary length. Both are in P by direct simulation. The reduction goal here is deterministic logspace many-one hardness. The Rule 110 convention is $R(a,b,c)$ equal to bit $4a+2b+c$ of 110, numbered from the least significant bit. On a finite row take all consecutive triples, losing two sites.

## Where to start

* **[STREAM](STREAM.md)** gives one full row from an affine launch. For arbitrary width, observe complemented output bits at times $22,32,42,\ldots$. The 17-step alternative has net multiplicative expansion. There is an explicit collision at the boundary and a seed-degree lower bound for reusing the exact slot schedule.
* **[ADAPTIVE](ADAPTIVE.md)** lets a previous result select which actual Collatz instance is run next. Only the selected instance must meet its endpoint and count promises. Both binary-length targets admit linear-size reductions from this restricted task. The last section gives a theoretical three-state version.
* **[FOLD](FOLD.md)** gives uniform Boolean composition of short-list queries for both targets. The binary construction needs no large strip certificate. **[JOIN](JOIN.md)** gives a Rule 110 gate with three separately computed inputs, each run once, and arbitrary further continuation. It also proves compression for arbitrary ordered triples and quadruples of distinct integer offsets.
* **[THREE](THREE.md)** proves the three-way selector used in the general join and three-state extension. The same input triple can be routed to any three prescribed $h$-bit outputs with a common clock and count and $O(h)$ steps. This has the largest computer-assisted dependency.
* **[CELLS](CELLS.md)** and **[CONE](CONE.md)** give small self-contained examples including two generations at a site in 164 steps. **[ROWS](ROWS.md)** rules out polynomial cost for a particular two-round interface with affine encodings at the three cuts, terminal distinguishability and sufficient remaining precision. The proof allows input-dependent counts and lengths, and uses reachable middle rows.

## What is missing

The one-row scan consumes the information as it goes. The clean gate can feed another computation, but recursively expanding overlapping neighborhoods duplicates the computation. Neither gives polynomially many steps and launch bits for polynomially many Rule 110 generations. The affine obstruction requires extra precision and terminal distinguishability. It does not cover an arbitrary encoding or final-bit prediction.

A concrete next test is to retain two adjacent **computed** outputs for use in two successive overlapping updates, while accepting a new independent input at each date. Require a stable encoding and additive rather than multiplicative cost per update. Four-point normalization already handles the pair by itself. The first straightforward attempt to condition on a new bit produces up to eight joint states. Neither the four-point theorem nor the selector above supplies that operation. Even such a bounded register would still need a scalable way to retain an entire row.

## Reproduction

Run from this directory with Python 3.10 or later and a C++17 compiler with OpenMP. Keep assertions enabled. The paths file contains the four-point predecessor certificate. The last command is the larger covering check.

```sh
set -e
tmp=$(mktemp -d)
for f in cells.py cone.py tiles.py stream.py join.py selector.py
do
    python -B "$f"
done
g++ -std=c++17 -O3 -Wall -Wextra normalize.cpp -o "$tmp/normalize"
"$tmp/normalize"
g++ -std=c++17 -O3 -Wall -Wextra four.cpp -o "$tmp/four"
"$tmp/four" --paths > "$tmp/paths"
python -B fold.py < "$tmp/paths"
python -B adaptive.py < "$tmp/paths"
g++ -std=c++17 -O3 -Wall -Wextra -fopenmp strip.cpp -o "$tmp/strip"
OMP_NUM_THREADS=6 "$tmp/strip"
```

Expected coverage includes 512 independent assignments for the two-generation cone, 75,491 cell observations per streaming table, 103,776 ordered quadruples in the small cube including the target, and zero uncovered classes in the strip check. The Python programs exercise examples, including the actual binary deadlines. They do not implement the entire general three-way compiler or certify logspace usage. The C++ programs exhaust the stated finite subclaims. The mathematical extrapolations and uniformity arguments require human review. No Lean verification is claimed.
