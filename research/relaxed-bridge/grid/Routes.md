# Constructing and checking actual words

**Explore · PROPOSED.** The two distance arguments give a deterministic
algorithm. Given positive $x$ and $y$ with $3\nmid y$, it writes an
actual path of $O(n^2)$ operations in polynomial time, where
$n=1+\lfloor\log_2\max(x,y)\rfloor$. The available choices are $T$
and $9T+2$. There is no bound here on the length of the ordinary
trajectory of a general start. The code does not minimize edits or
path length.

Use [the balanced option](Low.md) for a simultaneous near-linear peak bound.
The examples below use the direct decoder.

## Reproduce

From this directory, generate and validate the binary table from
[Three](Three.md). All executables and the table below live in a
temporary directory. Use Python 3.10+ and a C++17 compiler.

~~~sh
work=$(mktemp -d)
c++ -O3 -std=c++17 slots.cpp -o "$work/slots"
(cd "$work" && ./slots --export)
python3 -B replay.py "$work/slots.bin"
c++ -O3 -std=c++17 End.cpp -o "$work/end"
"$work/end"
python3 -B route.py "$work/slots.bin" 27 67 > "$work/word"
python3 -B check_route.py 27 67 < "$work/word"
python3 -B check_many.py "$work/slots.bin"
~~~

[route.py](route.py) prints only the digits to standard output. Each
digit $k$ means $k$ raw multiplications $z\mapsto3z+1$ followed by
one halving. Digits run from 0 to 3 and are chronological.
The empty word is legal for identical endpoints.
[check_route.py](check_route.py) replays those raw operations
independently of the grid, rejecting illegal divisions and wrong
endpoints. It counts multiplications on even values explicitly.
For example, the path produced from 27 to 67 has 100 slots, 163 raw
operations and six edits. When only a particular word is at issue,
the standalone checker suffices without any table or theorem.

## Why a word can be extracted

The algorithm repeatedly contracts the start forward and the target
backward to 1. It concatenates the forward words, then the backward
pieces in reverse order. Each backward piece is itself stored in
forward order. This is a search implementation of the proofs in
[Turns](Turns.md) and [Reverse](Reverse.md). It need not locate or
approximate any of the markers in those proofs.

For an accepted grid instance, search both ends for any legal
child with the prescribed clocks and a retained entry. Closure
guarantees one at every nonbase step. At the base, recover the
remaining digits from the integer offset by reversing the identity
$C=2C'+3^{a-k}$. The lower bound $C'\ge-1$ and the base
$p,q$ bounds of Three make this a constant-size calculation.
Use this same decoder at signed endpoints for the particular
negative loops. The prefix of a negative loop acts on the positive
start by congruence through the prescribed number of divisions.

### Forward

Use the reference count $a_b$ of Turns. At each date retain
multiplication counts at most $a_b+5$ and also allow counts through
13 on the first thirteen dates. Directly enumerate the initial
small tree as needed. If $m=v_2(x+1)\ge14$, jump to date $m$ with
the signed return from [Clocks](../strict/Clocks.md). The search
for this loop first removes ordinary padding, then tries the
finite family from that proof, up to 32 greedy digits and six free
ones followed by a grid path and at most 255 final divisions.
For the later count $a_b+e$, $0\le e\le5$, every grid injection
in Turns has endpoint
$$
 \left\lfloor 3^{a_b+e}(2x+1)/2^{b+1}\right\rfloor + j,
 \qquad 1\le j\le32 .
$$
Test these at each date from six on, and propagate existing paths
by both legal digits. Never propagate more than 64 steps past an
injection. The initial small tree can be used through date 77.
These lifetimes suffice because every successful turn starts its
own search and lasts at most 64 steps. Among paths with the same
grade and endpoint a fresher path can replace an older one.

Read the selected word until the actual state is at most
$199999x/200000$. For $x\ge2^{26}$ this happens on or before the
first slope crossing in the word. Indeed $b\le 3\lceil\log_2(x+2)\rceil
+333$ and $100000b\le x$, so the $b/2$ additive bound from Turns
suffices. The inequality follows at $2^{26}$ and on each successive
dyadic octave by using the upper clock bound for the entire octave.

For $1\le x<2^{26}$, [End.cpp](End.cpp) verifies by increasing
induction that the ordinary shortcut takes at most 592 steps to
reach 1. It checks for overflow before multiplying. The run on all
67,108,863 inputs first attains the maximum length at 63,728,127.
Its largest raw value is 474,637,698,510,092. This gives a finite
endgame independent of the irrational-rotation entrance in Three.

### Backward

At date $a$ let $b$ range up to $b_a+6$ as in Reverse. From a unit
predecessor, try $k$ more doublings then an inverse multiplication,
preserving the unit status and the allowance for consecutive inverse
multiplications. Store the latest path at each exact triple of
doubling count, predecessor and remaining allowance. As in Reverse
only 40 further inverse multiplications are needed after a grid
injection. A multiplicative clock candidate is only accepted when
it gives a positive unit.

For a fresh grid word write $Q=2^b/3^a$. The source is among
the sixteen integers at or immediately below
$\lfloor QY-1/2\rfloor$, since $U/2\in[1/64,16)$. Before date
five we may use a short lift $Y$ of $y$ congruent to $y$ modulo
243 and divisible by 64. It has the required source residues
because the difference from the representative of Reverse is
divisible by $64\cdot243$. Subtract $Q(Y-y)$ to recover the actual
predecessor. The same digits work, since changing that source by
a multiple of $2^b$ preserves the word. From date five onwards the
unlifted target suffices since $b_a\ge7$ and one may compare with
a representative agreeing with $y$ through the whole horizon.
Every intermediate inverse state of a successful path on the
actual target is positive and a unit. A nonunit could only be
doubled forever.

The extra prefix tests in Reverse produce predecessors $X=Q(y-r)$
divisible by 64 with $Q\le32$ and $r\le1.74$. Hence there is
only one possible such source, the largest multiple of 64 below
or equal to $Qy$. At these dates $b\ge6$, so passing from the lift
to $y$ preserves the multiple of 64. The stronger divisibility
for $r>1.5$ is also preserved since $b\ge9$. The prefix test
covers every permitted lift and the grid target group is unchanged.
Thus it suffices to try every prefix in the finite list on this
actual source, without reconstructing a marker. Extra opportunities
outside the proof are safe because the code always decodes and
checks a real path.

### Cost and scope

There are $O(n)$ contractions per side and $O(n)$ clock dates
per contraction. For the backward loop the code uses binary length
as a conservative upper bound on $\lceil\log_3 y\rceil$.
Per date there are constantly many new grid or loop candidates.
The number of stored continuations is bounded independently of
$n$ by the fixed lifetimes and bounded branching after each
injection. For example every backward extension has $k\le7$
when extending a nonsuccessful item of positive level. A short
initial direct search allows one extra doubling. These constant
bounds are deliberately loose.

Only the chosen seeds are decoded. Their work is linear in their
clock lengths in arithmetic operations. The big integers in any
single stage have $O(n)$ bits since its clocks are $O(n)$.
Schoolbook arithmetic suffices for a polynomial bit bound.
The approximately 70 MB table and its one-time generation and
verification are independent of input length. The implementation
uses Python's decimal argument parser, so the environment's
decimal conversion limit applies to command-line inputs. Its
integer API has no such decimal conversion requirement.

### Additional checks

[check_many.py](check_many.py) tests the small ordinary endgame
and unit predecessors through 4096, all signed loops used for
initial run lengths 14 through 256, and complete routes including
random and deliberately resistant starts. Its last pair combines
the signed lower-bound patterns of [Signed](../strict/Signed.md)
and [Inverse](../strict/Inverse.md) at depth 1024. The 1,021-bit
source and 1,625-bit target are joined in 16,130 slots, 26,687
raw operations, with 2,420 edits. The peak has 1,914 bits.
These are individual witnesses only. The general guarantee uses
the finite proofs above.
