# Two forward edits suffice for an ordinary meeting below the start

**Explore · PROPOSED, finite computer-assisted proof.** No unproved
density or relaxed reachability input is used. The original conjecture
is open. [Sharpness](Sharpness.md) proves that reducing two to one in
this uniform certificate fails even if the terminal clock is unbounded.

Let $U(x)=3x+1$, $D(2x)=x$. The ordinary shortcut $T$ uses $D$ at
even numbers and $UD$ at odd numbers, in chronological order. At an
odd number we may instead use

$$
   UUUD : x\longmapsto (27x+13)/2.
$$

This **edit** uses the extra multiplication once, immediately after
an ordinary multiplication. It consumes one halving. The middle
multiplication acts on an even number, the surrounding two on odd
numbers.

## Statement

For every positive $n>1$ there is a path $P$ from $n$ with at most
55 halvings and at most two edits, and a positive integer
$m\le49n/50$, such that

$$
                P(n)=T^L(m),\qquad L\le30.
$$

The right path uses at most ten odd inputs. Before the meeting the
left path is entirely forward, with no inverse steps or jumps to an
ordinary ancestor. For example, on $n=1024k+1023$ one can edit the
first two shortcuts and take eight ordinary shortcuts. The endpoint
is $T^2(972k+971)$.

Two consequences are useful.

1. If $n$ is the least ordinary counterexample, a **forward path from
   $n$ itself** reaches 1 with either one or two edits. Follow $P$ to
   the meeting. The smaller $m$ reaches 1 ordinarily, so the same
   holds at every point of its orbit. This is unconditional as an
   implication, including the long odd runs left out by the original
   source assertion of [Forward](Forward.md).
2. Ordinary convergence is equivalent to the single implication

   $$
        G(9x+4)\implies G(x)\qquad (x\text{ positive odd}),
   $$

   where $G$ means the ordinary orbit reaches 1. For the nontrivial
   direction use a least counterexample and the preceding consequence.
   Its last edit starts at an odd $x$. After $UU$ the value is $9x+4$,
   and the rest is ordinary. The implication removes that edit.
   Repetition removes all edits. If the implication fails somewhere,
   the conjecture fails immediately.

Thus every failure would also force the existence of a bad odd start
repaired at its **first** raw even site. It is the state at the last
edit of a minimum-edit repair of the least counterexample and need
not equal the least counterexample.

The meeting is essential here. A smaller $m$ that can be repaired with
one or two edits may require them **before** date $L$. The statement
does not bound the cost of repairing every start, and induction using
the displayed meetings alone yields paths to 1 only if backward
ordinary edges are also allowed.

## Finite proof

Run

```sh
python -B check_two.py
```

from this directory. The [checker](check_two.py) constructs the proof
terms in memory. Add `--emit` to list each binary depth, residue,
one-based edit locations and inverse gaps. No input files or external
packages are needed.

Write $n=2^b k+r$ with $0<r<2^b$ odd. Begin with the odd class
modulo 2. Whenever a class remains open, replace it by its two children.
For a candidate leaf, apply $b$ shortcuts, permitting edits only on
odd inputs. Parity is uniform on the class at each step since the
coefficient of $k$ still contains a factor of two. At the end the
affine slope is $3^a$, where $a$ counts all multiplications, including
the extras.

From the endpoint $z$ apply up to ten inverse blocks

$$
           I_h(z)=(2^h z-1)/3,\qquad h\in\{1,2,3\}.
$$

The checker tests exact division and odd output on the entire
progression. The ordinary trajectory from $I_h(z)$ reaches $z$ in $h$
shortcuts with one odd input. The resulting $m$ is affine in $k$.
Checking $0<50m\le49n$ at the slope and first permitted input proves
it for the whole class. If $r=1$ the first permitted $k$ is 1. Even
starts just halve.

The result is 4,313 leaves, with 901 using no edit, 1,513 using one,
and 1,899 using two. No classes remain at depth 55. These are counts
for this choice of certificates. There is no claim that each leaf
requires the indicated number of edits.

The search prunes candidates by slope. For soundness it is enough
that every returned row passes the separate affine replay and the
binary partition closes. In particular an unnecessarily restrictive
search would leave an unresolved cylinder and fail the check.
