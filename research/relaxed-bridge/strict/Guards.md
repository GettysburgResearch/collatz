# Separating the odd-start edits

**Explore · PROPOSED, finite computer-assisted proof.** This strengthens
the path conclusion in [Three](../grid/Three.md) by forbidding two
adjacent pairs of digits. The argument uses the same geometry. The
extra boundary conditions and the finite verification are separate
from the cap-three Lean development.

Write a slot as $B_k=U^kD$ in chronological order, with $U(s)=3s+1$
and $D(2s)=s$. Then
$$
             4B_k(s)+1=3^k(2s+1).
$$
Use only $k=0,1,2,3$ with $s\equiv k\pmod2$. The digits 0 and 1 are
ordinary. Each of digits 2 and 3 uses exactly one multiplication at
an even input, called an edit.

**Theorem.** From every positive $x$ there is a path to every
positive $y$ coprime to 3 using these slots, with neither **23** nor
**33** as a consecutive pair. In particular every edit beginning
a slot at an odd input, except possibly in the first slot, has an
ordinary slot immediately before it. An uninterrupted run of edited
slots is a string of 2s, optionally preceded by a single 3.
The pairs 22 and 32 are still permitted. The theorem makes no claim
of ordinary convergence.

## Induction with two boundary conditions

Read [Three](../grid/Three.md) for the basic two-coordinate induction.
Its parameters are
$$
 p=3^a,\quad q=2^{b+1},\quad C=qy-p(2x+1),\quad
 u=C/p,\quad v=C/q .
$$
For each retained state and actual data with $C>0$, prove the existence
of a path using exactly $a$ multiplications and $b$ divisions, subject
to two more bits. Set $l=1$ when the external preceding digit is
edited and $r=1$ when the external following digit is 3. A witness
must be legal **including both joins**. For the empty word the
external digits become adjacent, so it is allowed exactly when
$lr=0$.

* **Prefix** $k$ is allowed unless $l=1$ and $k=3$. The new bits are
  $([k\ge2],r)$.
* **Suffix** $k$ is allowed unless $r=1$ and $k\ge2$. The new bits are
  $(l,[k=3])$.

These are the only changes to the transitions. In particular the
prefix test can select different digits for the two lifts of the
binary input, while the suffix test requires a common digit working
for every ternary lift.

For $C\le288$, the base test recursively removes a first digit subject
to the same rule. When $a=0$, only zeros remain. Their offset is $-1$
and they separate the external digits unless $b=0$. This explains the
$q=2$ check in the generator. The independent replay removes a last
digit instead. If its value is $k$, the preceding offset equals
$$
       \frac{C-(3^k-1)2^{b-1}}{3^k}.
$$
Both tests include the empty-word convention. All other parts of
the small-offset exclusion, including integrality of intermediate
points, apply verbatim.

For $C>288$ the retained-state implication follows by induction on
$b$ as in Three. When removing the first or last digit, the rule
above ensures the induction hypothesis on its child supplies exactly
the joins required. The decrement is one division regardless of
whether the removed slot contains an edit.

## Joining the entrance

The entrance check uses $l=r=0$. To enlarge a given source, repeatedly
use **two** slots at a time, first an edited slot of the correct parity,
then the ordinary slot of the new value. The pair increases size by
at least a factor $9/4$. It ends in an ordinary digit, so enlargement
to $x\ge256y$ imposes no new left condition. The doubling procedure
for the target only appends zeros and imposes no right condition.
The density argument of Three now applies unchanged.

## Reproduction

From this directory run

    c++ -O3 -std=c++17 guarded.cpp -o /tmp/guarded
    (cd /tmp && ./guarded --export)
    python3 -B replay_guards.py /tmp/guards.bin

The C++ search stores the four boundary cases for every cell, with
one 64-bit mask for each target residue including unused zero rows.
A sweep with no change checks closure. The optional export occupies
279,936,000 bytes. The Python replay uses the rational geometry and
residue routines from [replay.py](../grid/replay.py). It separately
checks the base exclusions from the opposite end, both source lifts,
all required target lifts, and the entrance.

The uncompressed run gives 15,508 excluded base tuples (before
testing which residue pairs fit), 71 sweeps including the final
unchanged sweep, and **807,119,989** retained states.
