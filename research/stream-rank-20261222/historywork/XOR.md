# An exchange controlled by a clean bit, with two small finite checks

**PROPOSED, computer-assisted.** We specialize the displacement and append construction in [PR 254, FOLD][F] and the compression idea in [PR 254, JOIN][J]. Here only configurations consisting of two short pairs are compressed. This gives an alternative finite verification of the local switch for a branching program. It does not use the general four-point table.

Use ordinary $T(x)=(3^e x+e)/2$, $e=x\bmod2$, with $Q_k$ counting the odd departures in $k$ steps. For construction we work in $\mathbb Z[1/3]$ and take positive representatives as in [COMPILER §§1,6](COMPILER.md).

## Switch specification

Given a clean program for $b(z)$ of clock $k$ and count $q$, and a fixed orientation bit $\epsilon$, one can construct a fixed clock $l=O(k+1)$, fixed count $p$, fixed reference $B_1$, and an affine launch $C(z)$ such that for **both** $i=0,1$
$$
 T^l(C(z)-i)=B_1-(i\mathbin{\mathrm{xor}} b(z)\mathbin{\mathrm{xor}}\epsilon),
 \qquad Q_l(C(z)-i)=p.
$$
Both endpoints acquire the same $3^p V$ if $2^l V$ is added to both starts. In particular the setting $b(z)$ is computed inside the trajectory and the input offsets are exactly $0,-1$. All constants have polynomial bit length when the child's do.

By [COMPILER §3](COMPILER.md) change the input displacement $-1$ to $4\cdot 2^k$. Run the child with this hidden offset to obtain four offsets
$$
       (0,-1,D,D-1),\qquad D=4\cdot 3^q,
$$
in order $00,01,10,11$ for $(i,b(z))$. Our task is to send $00,11$ to one state and $01,10$ to a neighboring state. The two classes will be called colors. A row chooses a common anchor and a finite number of steps with common odd count. At each row we can translate every offset by the same amount by adjusting the preceding launch anchor. The backward sum of COMPILER §1 therefore realizes a path of such rows with no knowledge of $i$ or $b(z)$. The shift $-i$ is applied only at the first row and remains exactly the stated shift after translating its reference. The sole dependence of that reference on $z$ comes from the child's affine launch.

## 1. Compression with local widths at most three

Maintain distinct offsets in two groups of two, with each group's diameter in $\{1,2,3\}$. Track the original labels through all changes of order. Sort each group internally and subtract the smaller member of the first group to write the offsets
$$
 (0,u),\quad (d,d+v),\qquad 1\le u,v\le3.
$$
The total diameter is $S=\max(u,d+v)-\min(0,d)$. For $S>H=12$ the following finite test supplies a contracting row.

For a length $r\in[1,15]$, $A=2^r$, and a fixed class $d\bmod A$, choose $0\le x<A$ and let $y=(x+d)\bmod A$. On the two pairs of integers
$$ (x,x+u),\qquad (y,y+v) $$
test the following conditions.

1. The four counts in $r$ steps are equal, say $s$, and $M=3^s<A$. Within each pair the two outputs have distance in $\{1,2,3\}$.
2. Write $C_t=A T^r(t)-M t$ at each of the four inputs. The span of the four constants is at most $H(A-M)$.
3. For every left output $a$ and right output $b$ with $M\mid(a-b)$ require
$$ \max(u,d_*+v)-\min(0,d_*)\le H,\qquad d_*=y-x+A(a-b)/M. $$

Indeed the actual right pair differs from its tested positions by $A j$ with $d=y-x+A j$. Its two outputs increase by $M j$. A collision between groups could only occur at the corresponding $d_*$, excluded whenever $S>H$. This test allows a collision at a lift already small enough to skip the contracting row. The constants $C_t$ are unchanged on lifts. Hence the new diameter is at most
$$ H+(M/A)(S-H). $$
All rows belong to a finite alphabet with $M/A<1$. Thus after $O(1+\log(1+S))$ rows the integer diameter is at most $H$.

To check coverage, start with all nine width pairs and one residue modulo one. At each successive length lift every unresolved residue by both choices of its new high bit, and remove each class passing the test for some $x$. The numbers remaining after lengths one through fifteen are
$$
 17,30,58,110,198,388,650,1078,1556,1820,1624,822,294,30,0 .
$$
A resolved residue works for every further lift with $S>H$, by the explicit collision test. The computation is in `contraction_table` of [xor_rows.py](xor_rows.py).

## 2. Small colorings

Subtract the overall minimum. Each color is a set of one or two distinct offsets in $[0,12]$, with disjoint colors and overall minimum zero. Order the two sets lexicographically and record their logical meaning separately. This gives 870 states, allowing a color's two labels to have already merged. The target is the two singletons at zero and one.

Start with the target solved. At round $j=5,\ldots,13$, add any state for which some $1\le r\le j$ and $0\le x<2^r$ give a common-count row on all the indicated offsets translated by $x$, ending at a state solved **before** this round. Canonicalize the result by the same subtraction and ordering. A collision of distinct colors cannot produce any solved state. The successive numbers solved including the initial state are
$$ 1,33,159,256,446,571,718,848,869,870 . $$
See `small_table` in the script. If the output order needs reversal, use $74,75\mapsto17,16$ in seven steps with count three, as in [PR 248, PHYSICAL §4][P]. Translate the final reference to obtain the prescribed orientation. All these choices depend only on the labeled offsets, never on the active label.

The resulting clock is $O(k+1)$ since $\log D=O(q+1)$ and $q\le k$. The launch size bound follows by the same substitution as COMPILER §1. For row generation with logspace bit access, the difference of any labeled pair after contraction length $l'$ and count $p'$ differs from its original difference times $3^{p'}/2^{l'}$ by at most $H$. This follows by inducting on the span bound in test 2. One may therefore store bounded corrections to the floors of these products and use counters for $l',p'$. This is local to the switch and makes no assertion about generating outer steering words.

## Replay

Run `python3 -B xor_rows.py` beside [replay.py](replay.py). The two coverage calculations are exhaustive. The script also checks particular large signed separations and compiles both orientations for a three-bit example. It evaluates all 32 combinations of data, input offset and orientation by exact rational iteration, with the common terminal anchor prescribed as zero. This is a test of the local switch only.

[F]: https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md
[J]: https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/JOIN.md
[P]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/PHYSICAL.md
