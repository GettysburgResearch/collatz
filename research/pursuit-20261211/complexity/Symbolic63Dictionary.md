# A bounded dictionary with all source lengths charged

**PROPOSED.** [Symbolic63Cell.lean](Symbolic63Cell.lean) and
[Symbolic63Dictionary.lean](Symbolic63Dictionary.lean) check the finite
combinatorial part of the [parity complexity argument](README.md). They do
not assume that the word comes from Collatz. They establish no bound on the
complexity of a particular orbit on their own.

Use zero-based, half-open intervals. For a word of length $p=Km$, suppose

$$
 C\ge1,\qquad K=4096(C+1),\qquad
 m\ge3,\qquad 3m\le n\le 3m+2
$$

and there are at most $Cn$ distinct length-$n$ factors. A dictionary exists
with all the following properties.

* It lists at most $3K$ nonempty intervals of the given word.
* Their lengths sum to strictly less than $p/4$. Overlapping or repeated
  intervals are charged separately at full length.
* A list of at most $32K$ copies of **whole dictionary entries**, read in
  order, writes exactly the given word.

The bound on the sum of lengths also bounds the union. To group carries in
an expansion one can index them directly by dictionary entry. The number of
entries, the number of copies and the cost bound already hold before any
subdivision into disjoint intervals. An entry that occurs more than once
in the dictionary can use any one of its indices whenever it is copied.

## Proof

Set $d=\lfloor m/16\rfloor$. There are at most $Cn+2\le5Cm$ distinct
length-$3m$ factors since only the final two starts might have no extension
to length $n$. Give these factors labels in $[0,5Cm)$.

Set aside the first cell of length $m$ and the last two cells. For each
interior cell $[a+m,a+2m)$ look at the $d+1$ length-$3m$ windows starting
at $a+u$ for $0\le u\le d$. The argument allows every $a$ with
$a+4m\le p$.

Choose a largest collection of neighborhoods in which all the labels used
are distinct, both within each neighborhood and across neighborhoods. The
collection has at most $80C$ members because each uses $d+1>m/16$ labels.
For every chosen neighborhood starting at $b$, store its central interval

$$
                    [b+m+d,b+2m-d).
$$

This dictionary costs at most $80Cm$. It accounts for the long piece in
the second case below. Process each interior cell using at most two more
dictionary entries with combined length at most $2d$.

1. Two labels agree within the neighborhood at $a$. Let the starts be
   $a+u,a+v$ with $u<v\le d$. Their gap $r=v-u$ is a period of the entire
   cell, since both windows cover it. Let $s$ be the largest multiple of
   $r$ at most $d$. Then $m/32<s\le m/16$. Store a prefix of length $s$ and
   a prefix of length $m\bmod s$. Use $\lfloor m/s\rfloor$ copies of the
   longer prefix and the final remainder. This takes at most 32 copies.
2. All labels within the neighborhood at $a$ are distinct. By maximality
   some label at $a+u$ is already stored at $b+v$, with $0\le u,v\le d$.
   For $0\le i<m-2d$ the two windows agree at offset $m+d-v+i$. Thus the
   stored central interval at $b$ is an exact copy of the part of this cell
   starting at offset $d+u-v$ and ending at offset $m-d+u-v$. Store the
   two edges of this cell itself, of lengths $d+u-v$ and $d+v-u$. Use the
   left edge, the stored central interval and the right edge, in that order.

Use the first cell and the last two cells literally. Delete any empty pieces
in the dictionary and plan. The cost is bounded by

$$
               3m+80Cm+2d(K-3) \le 3m+80Cm+p/8 < p/4 .
$$

The count of entries is at most $2+80C+2(K-3)\le3K$ and that of copies
is at most $2+32(K-3)\le32K$.

## Lean interface and replay

The theorem `Symbolic63.Dictionary.dictionary_of_factors` uses the exact
count `complexity`, obtained by listing the factors and erasing duplicates.
`dictionary_of_codes` instead accepts any labeling with at most $5Cm$ names
whose equal labels certify equal length-$3m$ factors. Its alphabet does not
require decidable equality. The result in each case is a
`Symbolic63.Dictionary.Description`. Its `book` and `plan` are lists of
source intervals. The recursive predicate `Writes` checks the symbols and
the progress of the output cursor.

Use Lean 4.36.0 and its standard library from this directory.

```sh
out=$(mktemp -d)
lean -DwarningAsError=true -o "$out/Symbolic63Cell.olean" Symbolic63Cell.lean &&
LEAN_PATH="$out" lean -DwarningAsError=true Symbolic63Dictionary.lean
```

The printed axiom lists use subsets of `propext`, `Classical.choice` and
`Quot.sound`. The Diophantine estimates of the parity complexity argument
lie outside these two files.
