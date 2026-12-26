# Two ordinary starts suffice for a P-complete inverse bit

**Explore · PROPOSED.** Use $T(2x)=x$, $T(2x+1)=3x+2$ on positive
integers, with $E(v)$ the starting residue for the departure word $v$
as in [Adjacent](Adjacent.md). Positions begin at zero. We reduce the
three launch terms there to **one sum of two**. The position
permutation is less local. No iteration rule changes and no extra
output tag is used. The result concerns a coupled inverse problem.
The direct ordinary prediction question remains **OPEN**.

## Problem and claim

For each $n$ choose a fixed word $u$ and a fixed permutation $S$ of
$n$ positions, both specified below using only $n$. Put
$$
             P_n(v)=E(v)+E(uSv)\pmod {2^n}.
$$
A positive lift of each term follows the indicated word under the
ordinary shortcut. Given $n$ bits of the sum, low first, ask for
position $n-1$ of $v$. These maps are permutations, their forward
values are computable in deterministic logspace, and the inverse
decision is P-complete under deterministic logspace many-one
reductions.

The only change of variable between the two starts is a rearrangement
of **the same bits**, after a fixed initial segment of the second
trajectory. Equivalently, remove $E(u)$ by a known translation and
use $E(v)+2^{|u|}3^{-\#1(u)}E(Sv)$ with both words of length $n$.
With a single start the inverse decision is ordinary prediction as
explained in [Adjacent](Adjacent.md).

## Ordinary certificate

Let $R(a,b,c)$ be bit $4a+2b+c$ of 110. For preceding bits $a,b$ and
current bit $c$ put $s=b(1+a)$ and $s'=c(1+b)$. Use
$$
 p=(0,-31,-34),\quad A=(10364,9878),\quad B=2^{15},
 \qquad M=3^7,\quad \rho=B/M.
$$
These are complete ordinary departure words from $A_c+p_s$.

| $c$ | $s$ | Start | Word | End | $R$ |
|---|---|---|---|---|---|
| 0 | 0 | 10364 | 001111101010000 | 692 | 0 |
| 0 | 1 | 10333 | 100110000101011 | 692 | 1 |
| 0 | 2 | 10330 | 010010100101011 | 692 | 1 |
| 1 | 0 | 9878 | 011010000101110 | 661 | 1 |
| 1 | 1 | 9847 | 111001000011010 | 658 | 1 |
| 1 | 2 | 9844 | 001001101111000 | 658 | 0 |

In **every** row, positions 13 and 8 in that order are $(R,1-R)$.
All have seven odd departures, hence
$$
   T^{15}(A_c+p_s+Bz)=692+p_{s'}+Mz.
$$
Also, fourteen steps from $137+486(1-c)+p_s$ give parity $c$
for all six cases. All statements are checked by direct iteration.
Write $z_0$ for the first departure word in the table.

## Permuting positions

Use lengths
$$
 W=2t+1,\qquad K=(t+1)(W+1)+1,\qquad n=15(t+1)K,
 \qquad t\ge1.
$$
At other lengths use the identity for $S$ and $u=0^n$. At the
displayed lengths take $u=1^{7K-6}0^{8K+6}$.
Regard $v$ as $t+1$ rows of $K$ blocks of 15 positions.
In each row reserve the first block as a guard, the last $W$ as
data, and the others as blanks. All positions are permuted even on
strings without any structure.

Only the first $t$ rows of $Sv$ affect the sum. Define them as follows.

* In each data block put source positions 13 and 8 from the **same
  block** of $v$ into positions 1 and 2, respectively.
* Use the fixed template 010111111000000 in every block, apart from
  those just assigned positions. Supply these fixed-template positions
  by a permutation. Namely, for each bit value separately list all
  its occurrences in the template still to be assigned and match
  them in order with the same bit in the list of copies of $z_0$
  located at **all blank blocks of the source**. This is a rule
  for indexing, independent of the actual bits of $v$.
* Send the remaining source positions in order to the last row.

There are $(t+1)(K-W-1)=tK+1$ blank blocks. Each copy of $z_0$ and
each full template contains seven ones and eight zeros, so both
lists suffice. In target block $l<tK$ the rule needs at most the
first $l+1$ blank blocks, since at most $7(l+1)$ ones and $8(l+1)$
zeros have been requested. There are only $K-1$ nonblank blocks in
the entire source. Thus even the last possible source position is
below $15(l+K)$, the start of this target block in $uSv$.

Consequently every position of $uSv$ through $n-1$ is fixed or
copied from a strictly earlier position of $v$. The formula
$E(v)=-\sum_h 2^{i_h}3^{-h}$ for one positions $i_h$ with ranks
starting at one implies that if two inputs first differ at $i$,
the first start changes by $2^i$ modulo $2^{i+1}$ and the second
start stays fixed to this precision. This proves bijectivity and
polynomial time inversion by successive bits. The position lists
are indexable by logarithmic counters. The forward computations use
[uniform arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9)
as in [Adjacent](Adjacent.md).

## Reduction

Take a [Rule 110 cone](https://mural.maynoothuniversity.ie/id/eprint/15737/)
of width $W$ at time $t$. Fill the data cells of the first row with
the input. All other cells outside the data columns always carry
zero. The next data row is computed by applying $R$ at each position
to the last two bits and the current bit in the preceding row, with
zero left boundary. The last data bit in row $t$ is the prediction
at the center of the original cone, by the same induction as in
[Adjacent](Adjacent.md). Let $w$ be this bit stream including all
guards and blanks, and $f$ its default version with all data cells
after the first row set to one.

Put $J=(t+1)K-1$ and set
$$
 D(b)=\sum_{i<J}\rho^i(A_{b_i}-692\rho)
         +\rho^J(137+486(1-b_J)) \pmod {2^n}.
$$
Let $L$ be $tK$ copies of the full template in the permutation rule.
The reduction supplies
$$
                       D(f)+E(uL)\pmod {2^n}.
$$
It is computable in deterministic logspace without any later rows.

For the proof let $v$ be the $n$ actual departures from a positive
lift of $D(w)$. At block $i<J$ the entrance is the unused part of
the sum with powers shifted down by $i$, plus $p_s$, to precision
$n-15i$. Indeed the 15-step identity cancels $-692\rho$, replaces
$p_s$ with $p_{s'}$ and divides the tail by $\rho$. The guard resets
$s$ to zero since its data value is zero, so all blank blocks are
$z_0$. The terminal entrance is $137+486(1-w_J)+p_s$ modulo $B$,
hence $v_{n-1}=w_J$.

In each data block $l<tK$ the permuted pair now equals
$(w_{l+K},1-w_{l+K})$. Changing the template pair 10 to 01 moves
the first one from position 1 to 2, decreasing the local inverse
sum by $2/3$ while preserving every later rank. The prefix contributes
the multiplier $2^{15K}3^{6-7K}$, so the decrease at this block is
$$
       (2/3)2^{15K}3^{6-7K}\rho^l=486\rho^{K+l}.
$$
All other positions match the template. Since $A_0-A_1=486$, this
gives $E(uSv)-E(uL)=D(f)-D(w)$ modulo $2^n$, including the terminal
block. Therefore $P_n(v)$ is exactly the supplied sum and the last
inverse bit is the target.

Run [check_two_starts.py](check_two_starts.py) for direct trajectory,
permutation and finite reduction checks. This proof uses the delayed
effect of the second launch on the sum. It does not provide a
single-launch ordinary realization of that effect.
