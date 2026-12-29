# A cap of three consecutive multiplications suffices

**Explore · PROPOSED, computer-assisted.** The mathematical argument needs
only the elementary density of irrational rotations and the finite check
in [slots.cpp](slots.cpp). No density estimate on Collatz orbits is
assumed. This is a restriction of the relaxed rule, not ordinary Collatz.

## Theorem

From every positive integer one can reach every positive integer prime
to three by a sequence of blocks
$$
 U^k D,\qquad k\in\{0,1,2,3\},\qquad
 U(x)=3x+1,\quad D(x)=x/2\quad(x\text{ even}).
$$
Read operations from left to right. Equivalently, one need never use
more than **one violation per division**, where a violation is a
multiplication at an even argument. All intermediate states are
positive integers.

Thus on the ordinary shortcut map $T$, it suffices to have just the
two choices
$$
                  x\mapsto T(x),\qquad x\mapsto 9T(x)+2.
$$
For fixed $x$ and target $y$ there are paths of this kind with
arbitrarily many multiplications. No uniform bound on the **total**
number of violations is obtained.

The starting ideas are the affine normalization and two-ended
induction in [Price's repository][price] and the invariant grid in
[Crnjak's proof][crnjak]. This proof derives a different table, with a
complete division as the unit of induction. The distinction matters
because a cover by arbitrary words need not control the runs across
the joins of two words. See also [the sparse-control obstruction](../strict/Pressure.md).

## Coordinates

Prescribe $a$ multiplications and $b$ divisions between $x$ and $y$.
Write
$$
 p=3^a,\quad q=2^{b+1},\quad C=qy-p(2x+1),\quad
 u=C/p,\quad v=C/q.
$$
In the induction retain only $C>0$ and $3\nmid y$. A block has map
$$
                  B_k(x)=\frac{3^k(2x+1)-1}{4}.
$$
It takes integers to integers exactly when $k\equiv x\pmod2$.
Write $r=3^k$. Removing a first block replaces $x$ by $B_k(x)$,
and removing a last block replaces $y$ by $(4y+1-r)/(2r)$. Both
replace $(p,q)$ by $(p/r,q/2)$. The residual coordinates are

| End removed | $C'$ | $u'$ | $v'$ |
| --- | --- | --- | --- |
| First | $(C-p/r)/2$ | $(ru-1)/2$ | $v(1-1/(ru))$ |
| Last | $(C-(r-1)q/4)/r$ | $u(1-(r-1)/(4v))$ | $(4v-r+1)/(2r)$ |

These are identities by substitution. Require integrality of the new
endpoint and that the new target be prime to three. The new target is
positive since $C'>0$ and the new source is positive. Each accepted
move lowers $b$ by one, including $k=0$.

## The finite statement

A state consists of one box and $(x\bmod64,y\bmod243)$ with $3\nmid y$.
The axes are $[1/32,32)$ for $u$ and $[1/16,32)$ for $v$. Each
interval $[2^e,2^{e+1})$ is divided into 20 equal left-closed,
right-open cells. Use every product of cells. The following three
properties suffice.

1. **Base.** Every actual instance in a retained state with
   $0<C\le288$ has a representation by the permitted blocks.
2. **Closure.** For each retained state, either some last block
   works for every lift of the target, or for *each* of the two
   lifts of the source modulo 128 there is a first block that works.
   Working means arithmetically admissible with all possible child
   states retained. At $C>288$ both exponents suffice, since
   $p>C/32>9$ and $q>C/32>9$.
3. **Entrance.** For each source residue some $u$ cell works
   simultaneously for all unit target residues and every
   $v\in[1/16,1/8)$.

Properties 1 and 2 prove reachability in every retained state by
induction on $b$. In particular one does not need to extract an
ordinary path from an infinite sequence of compatible residues.

For property 3 to finish the proof, first increase the given source to
$x\ge256y$ by $B_2$ at even arguments and $B_3$ at odd arguments.
Both increase positive inputs at least fourfold and end in a division.
Choose a nonempty open interval strictly inside the indicated $u$ cell.
There exist arbitrarily large $a,b$ with
$$
            u=2^{b+1}y/3^a-(2x+1)
$$
in this interval. Indeed $\log_2 3$ is irrational, so fractional parts
of $-a\log_2 3$ are dense even after removing any finite initial
segment. Apply this to the logarithm of the interval translated by
$2x+1$ and divided by $y$. Initially
$v=uy/(2x+1+u)<1/16$. Double $y$ and halve $q$ until
$1/16\le v<1/8$, preserving $C,u$. The required number of doublings
is bounded independently of the chosen large exponents, since the
interval stays away from zero. We may therefore take $b$ large
enough. The new target is still a unit. Use the induction, then append
the removed halvings. This proves the theorem given the finite check.

## Checking the three properties

Run from this directory with a C++17 compiler.

```sh
c++ -std=c++17 -O3 -Wall -Wextra -pedantic slots.cpp -o /tmp/collatz-slots
/tmp/collatz-slots
```

The program generates the retained set from scratch. It uses integer
comparisons throughout, with no input files or precomputed masks.

* **Base exclusions.** In the bounded range $C$ is odd,
  $p\le32C$ and $q\le16C$. When $p>1$ the unit target forces
  $3\nmid C$. For each triple try all first blocks recursively on
  $p/r,q/2,(C-p/r)/2$. With $p=1$ the remaining divisions work
  exactly for $C=-1$. With $q=2$ and $p>1$ there is no block.
  The lower cutoff $C\ge-1$ follows from the recurrence starting
  at $-1$ and rebuilding by $C=2C'+p/r$. Each successful list
  gives the endpoint equation identically. If a division were
  inexact, the resulting nonintegral dyadic could never again be
  integral, so a list for integral endpoints is legal at every step.
  For every failed triple remove all states in its box satisfying
  $p(2x+1)+C\equiv0\pmod{\min(128,q)}$ and
  $qy-C\equiv0\pmod{\min(243,p)}$. These are necessary conditions
  on the low residues. Removing superfluous states is harmless.
* **Geometry.** On the region mapping to positive coordinates the
  two coordinate functions in each row are nondecreasing in each
  argument, strictly increasing in their own argument. Thus the
  lower-left and upper-right corners bound the entire image with
  the upper edges excluded. The checker requires every box in this
  enclosing rectangle. In scaled units $d=640u,f=320v$ the first
  corner map is $((rd-640)/2,f(rd-640)/(rd))$, the last is
  $(d(4f-320(r-1))/(4f),(4f-320(r-1))/(2r))$. Comparison products
  use signed 64-bit arithmetic. The scaled coordinates never exceed
  20,480 and 10,240, respectively.
* **Arithmetic.** Each box stores one 64-bit source mask for each
  target residue. Intersect masks over the enclosing rectangle.
  A first block reads one extra bit, hence the two lifts of $x$.
  The byte lookup only implements inverse images of these masks.
  A last block with multiplier $r$ needs $r$ lifts of $y$ modulo
  $243r$, giving child residues spaced by $2\cdot243/r$.
  Integrality and the unit condition are already determined modulo
  243 because $3r\mid243$. Check every lift.
* **Termination.** Delete unsupported bits until a complete sweep
  changes nothing. This is a finite decreasing iteration. The last
  sweep verifies closure of the resulting table independently of
  the sweep order. Finally intersect over the bottom octave of $v$
  and all unit targets, then union over $u$ cells. The result must
  contain all 64 source bits.

The run produced 3,539 excluded triples, 59 sweeps including the
unchanged sweep, and 255,339,717 retained states. The final entrance
check passed. This is a computer-assisted argument with a supplied
checker. The Lean development below supplies a third replay.

[price]: https://github.com/Leeham06972452/relaxed-collatz-conjecture/tree/a6790f95a53b4ff213d022bc57b35788e68a719a
[crnjak]: https://github.com/lefttosolve2/open-math-agents/pull/368327

## Independent finite replay

To check the generated table as an untrusted witness, run the following
with the executable from above and Python 3.10 or later. Run in a scratch
directory to keep the exported table outside the checkout.

```sh
checker="$PWD/replay.py"
scratch=$(mktemp -d)
(cd "$scratch" && /tmp/collatz-slots --export && python3 -B "$checker" slots.bin)
```

The file contains a little-endian 64-bit mask per target residue,
ordered by increasing $u$ cell, $v$ cell, then target residue.
[replay.py](replay.py) checks the base by **last** blocks via
$C'=(C-(3^k-1)2^{b-1})/3^k$. It uses rational corners, enumerates
inverse residues directly, and checks both source lifts individually
when no final block suffices. It also checks entrance. This replay
passed on all 255,339,717 retained states. The table need not be stored
or credited as a separate assumption.

## Lean 4.29.0 replay

The following commands run in this directory with Lean 4.29.0 on PATH.
We tested Linux with Lean's bundled C compiler, a C++17 compiler and
Python 3. All build products and the generated data stay in a temporary
directory. No external Lean packages are needed.

```sh
python3 -B verify.py --logic-only
python3 -B verify.py
```

The full command includes all steps in the first one. The development
runs of the full command took about five to seven minutes. The proof has two
separate trust levels.

* [Induction.lean](Induction.lean) proves `CapThree.sound` for every
  byte array that passes [Table.lean](Table.lean). Its axiom report
  lists only `propext`, `Classical.choice` and `Quot.sound`. It uses
  [Slots](Slots.lean) for the path relation and base word test,
  [Geometry](Geometry.lean) for the half-open boxes, [Base](Base.lean)
  for the necessary congruences and entrance test, [Lift](Lift.lean)
  for lifting every legal residue choice to the actual integers,
  and [Entrance](Entrance.lean) with [Dense](../strict/Dense.lean)
  for selecting and entering the grid. [Words](Words.lean) proves
  the conversions to actual shortcut choices and raw operations.
* The stronger `CapThree.solveCells` in Induction keeps the two clock
  indices in the relation `Timed x y a b`. [SignedGrid](SignedGrid.lean)
  proves `CapThree.solveSigned` on **integer** endpoints for any
  accepted table. A simultaneous shift by $2^b d$ and $3^a d$ puts
  the endpoints in the positive range while preserving the offset
  and, for suitable $d$, both residue indices. The translation
  theorem lifts the timed path back to the original integers.
  Both axiom reports contain just the three standard axioms.
* [Finish.lean](Finish.lean) proves `CapThree.cap_three` and
  `CapThree.two_choices`, with no hypotheses on any table. It also
  proves `CapThree.signed_prescribed`, the exact-clock statement for
  any signed instance meeting the arithmetic, cell and membership
  conditions with this specific table (`acceptedHit`). The extra
  axiom in each audit is `accepted._native.native_decide.ax_1_1` from
  **one native decision**, the evaluation of `checked witness.toUTF8`.
  This trusts Lean's native compilation and execution for the finite
  check. It is not a kernel reduction of 255 million states.

For that decision [verify.py](verify.py) compiles just the executable
specification and its imports as a shared library, using Lean's own
C output. Separately, `slots.cpp --packed` generates a string of
64,152,000 ASCII bytes. For each unit column in the same order as
the binary export, eleven characters encode six low bits each, least
significant first. Lean embeds the string as data and tests the table
from scratch. No property of the C++ program or equality to any other
table is needed in the proof.

The Lean statements concern reachability, legality and prescribed
counts within the grid. Quantitative
distance estimates, later word restrictions, and the analytic results
in other sections of this packet have separate proofs.
