# A simultaneous block forced by failure

**Theorem.** Collatz fails if and only if there are an odd $y>2$,
$b\in\{2,3,4\}$ and an odd $z>y$ with $3z+1=2^b y$ such that **all**
of

$$
 y,\ 2y,\ \ldots,\ 2^{b-1}y,\ z
$$

are [permanent](CLOCK.md). Here each launch competes against every
unit reaching the same endpoint at the same time, whatever the odd
count. The first unit odd predecessor is forced, so $b=2$ for
$y\bmod9=1,4$, $b=3$ for residue 5 and $b=4$ for residue 7.

**Proof.** By [class existence and the reduction](EXISTENCE.md),
take the least permanent $y>2$ under failure. A permanent even start
has permanent half, by doubling any cheaper rival. Also 4 loses to 1
in one step. Thus $y$ is odd.

For each permanent $u>2$, apply existence in the class of $2u$ to get
a permanent $v$. It must be greater than 2, or else $u$ would
converge and be trivial, so $v\ge y$. At a sufficiently late common
endpoint, $v$ and $u$ are consecutive optimizers of [CLOCK](CLOCK.md).
Thus $v$ is $2u$, the direct odd predecessor, or a skip.

* For $2u\le9y$ every skip is too small. At $u=y$ a direct odd
  predecessor would also be too small. Thus $2y$ wins and $y\bmod9$
  cannot be 2 or 8.
* Follow the doublings until a direct predecessor is available.
  At $u=2y,4y$ the same skip exclusion holds. If the first direct
  predecessor occurs at $u=8y$, a skip of size one is impossible
  in the presence of a direct predecessor. Larger skips would give
  $v<16y/27$, again impossible.
* A direct odd predecessor always beats $2u$ when available.
  The residues above exhaust the units, proving the claim. The
  converse follows from permanence of $y>2$.

[Neighbors.lean](Neighbors.lean) proves *failureIffRun*. It includes
the required skip inequalities directly, with no dependence on the
Python optimizer or on an unverified research claim. The theorem
strengthens the necessary pair from the fixed odd-depth comparison
in [#251](https://github.com/GettysburgResearch/collatz/tree/738ed839c92ed142c20a1fc18f43d1f605326298).
The extra requirements are simultaneous minima at the intermediate
even launches and the removal of the odd-count cap. No separation in
the truth values of the two infinite existence criteria is intended.
Both would be equivalent to failure.
