# All positive integers communicate through equal-count pairs

**Proposed theorem with finite certificates.** Take words w of
length n in the two affine maps $x\mapsto x/2$ and
$x\mapsto(3x+1)/2$. With the outer letter first write
$$
 C_n(w)=\sum_{i=0}^{n-1} w_i2^{n-1-i}3^{\sum_{j<i}w_j}.
$$
On the positive integers draw a directed edge $D\to E$ whenever,
for a pair w,v of the same length $1\le n\le22$ and with the
same number q of ones,
$$
                2^n E=3^q D+C_n(w)+C_n(v).                        \tag{1}
$$
Then **the directed graph is strongly connected**. Moreover one can
join D to E with total word length $O(1+\log D+\log E)$.

These are pairs of affine words acting on a sum. The edge does
not assert that either word is the parity word of D, or that
E is a member of its Collatz component. The application is
positive density at *every* positive integer on the diagonal
of a joint distribution. See [PHYSICAL_PAIR](PHYSICAL_PAIR.md).

## 1. Going to one

With $n=8,q=4$ the possible sums of the two numerators cover
every residue modulo 256 by [PairCover.lean](PairCover.lean).
Choose the residue $-81D$. For all words of weight q,
$$
           0\le C_n(w)/2^n\le (3/2)^q-1 ,
$$
by moving all ones to the outermost positions. Consequently
$$
           0<E\le (81/256)D+2((3/2)^4-1)<D
                                  \qquad(D\ge12).
$$
This is a fixed geometric decrease for large D. For each of
$2\le D\le11$ an edge to a smaller positive integer is given
by the list named fall in [PairedGraph.lean](PairedGraph.lean).
Thus every positive integer reaches 1.

## 2. Going from one

For each q from 1 through 14 take $n=\lfloor\log_2 3^q\rfloor$.
Test a target residue r modulo $3^q$ for the existence of words
of length n and weight q with
$$
               2^n r\equiv C_n(w)+C_n(v)\pmod{3^q}.                \tag{2}
$$
A successful test settles every integer in the class. At the
next depth only the three extensions of each unresolved class
need to be tested. Starting with the full class modulo one,
the counts still to test after successive depths are

| q | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Uncovered | 2 | 3 | 9 | 19 | 57 | 119 | 133 | 399 | 369 | 1107 | 605 | 3 | 9 | 0 |

The three surviving classes at depth 12 are represented by
102557, 253190 and 312239. This calculation is an exact covering,
not a sampling argument. In fact the certificate needs only
successful witnesses and the three-child splitting rule,
without proving that earlier searches found *all* solutions.

For any target $E>600$ take one successful pair. Since
$2((3/2)^{14}-1)<600$, the value
$$
               D=\frac{2^n E-C_n(w)-C_n(v)}{3^q}
$$
is a positive integer. It is at most $(2^n/3^q)E$, a factor
bounded strictly below one since there are only fourteen choices.
Every $3\le E\le600$ has a strictly smaller positive predecessor
from the list rise in PairedGraph.lean. For 2 use the edge
$1\to2$ with length 8 and four ones per word. Reading the
predecessors backwards proves the assertion and the logarithmic
length estimate.

## 3. Certificate and reproduction

[PairedGraph.lean](PairedGraph.lean) uses low-bit-first word
encoding and the same recursions for the number of ones and
the integer numerator as PairCover. A pair packed in w at
length n consists of the high and low n-bit words. At a leaf
of the ternary certificate the checker tests both weights,
the length inequality $2^n<3^q$, the real bound
$C+C'<600\cdot 2^n$ and the congruence (2). The three recursive
branches of a node at $(q,r)$ are exactly $(q+1,r+i3^q)$
for $i=0,1,2$. The theorem named ternary checks this tree
starting at $(0,0)$. In each small-case list the code also
packs q and n in the lowest four and next five bits. The theorem
named small checks both lengths of the lists and all the strict
descent and integrality tests, including the separate edge into 2.
The kernel handles the finite Boolean assertions. Passing from
their meaning to a directed path of logarithmic length is written.

Run from this directory

```sh
python3 -B check_paired_graph.py
lean -DwarningAsError=true PairedGraph.lean
```

The [generator and checker](check_paired_graph.py) uses integer
arithmetic. The optional `--generate-lean` flag regenerates the
marked constants in the Lean file, including 5,671 ternary leaves
and 598 small increasing targets. The Lean checker recomputes
the numerator and weights from the supplied words.
