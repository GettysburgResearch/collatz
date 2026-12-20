# Writing a computed bit into an arbitrary later Collatz program

**PROPOSED, with exhaustive finite inputs.** Use $T(2x)=x$ and $T(2x+1)=3x+2$ on positive integers. A wire below means a computation on a single seed. Once the seed is supplied, no more digits are chosen. The construction of the seed works backwards, using an arbitrary suffix specified before iteration. It does not require the value of the bit to be written.

## 1. A two-point interpolation theorem

For any $h\ge0$ there are **common** $K=18(h+3)$ and $S=12(h+3)$ with the following property. For every signed integer $|d|\le 2^h$ there are $0\le r<2^K$ and an integer $w$ such that simultaneously for $b=0,1$
$$
 T^K(r+b+2^K H)=w+bd+3^S H,\qquad Q_K=S .                    \tag{1}
$$
Here $Q$ counts odd departures. This holds for every integer lift $H$ (choose $H>0$ for ordinary positive starts). Thus two *adjacent* inputs can be taken to any exact signed displacement, with the count and clock fixed independently of the displacement. The lift can place the first endpoint at any prescribed binary residue, because the coefficient of $H$ is odd. Sections 2–3 give an elementary linear-stage algorithm. Section 4 gives a variant with a **nonuniform constant-depth threshold encoder even when $d$ is input data**. Table sizes are absolute constants, possibly large.

### Application to fan-out

Suppose an earlier program leaves state $A+b$ and the downstream program wants input
$$
 F(x)+bd\bmod 2^h
$$
with $x$ denoting the externally supplied bits. It suffices to require
$$
 A\equiv r+2^K\big((F(x)-w)3^{-S}\bmod2^h\big)\pmod {2^{K+h}}.
$$
The simultaneous lift takes care of **both** possibilities. The upstream program need only solve the displayed condition on its common anchor. It never has to predict $b$.

In particular take any suffix from the equal-count instruction system in [CRITICAL](CRITICAL.md), or just Stérin's three rows. The backward encoding with each choice a literal and with a fixed terminal target is affine in the literal values modulo the required precision. Choose an arbitrary set of occurrences of $b$ or its negation among the controls. Their **combined coefficient** is one fixed $d$ in the above formula. All remaining terms give $F(x)$. This lets a computed answer control arbitrarily many later instructions, interleaved with instructions depending on fresh literals. It can change the subsequent program itself, rather than merely its final readout. The entire initial residue stays affine in the external bits when $d$ is fixed. If the suffix is an arbitrary binary pair of continuations, take their difference for $d$ and the first for $F$, using §4 when needed.

As one example, the output of the five-state AND program of [PR 248, IP §2](https://github.com/GettysburgResearch/collatz/blob/6f2276043280d001087592199764d5c88476a0fc/research/complexity-20261220/space/IP.md) can select two later instructions separated by an independent literal. The encoder in [wire.py](wire.py) checks every assignment. This also works with an arbitrarily long Barrington computation producing the control and an arbitrarily long second program. Transfer to a positive representative is immediate by adding a multiple of the full modulus. For bit-length parity, use the six-step wrapper in CRITICAL §3; it works with *any* required residue modulo $2^{K_{\rm full}+1}$.

## 2. Words as a difference alphabet

Fix a block length $k$, odd count $s$, $B=2^k$, $M=3^s$. Let $\mathcal C$ consist of the integers
$$
 C=\sum_{j=1}^s 2^{t_j}3^{s-j},\qquad 0\le t_1<\cdots<t_s<k .
$$
The corresponding word acts by $(Mx+C)/B$ on the residue $x\equiv-C/M\bmod B$. This condition ensures all intermediate parities. Indeed a nonintegral intermediate with reduced denominator a positive power of two cannot become integral later, since all numerators multiply by odd numbers before the next division by two. Thus different words have different $C$ modulo $B$.

For a starting difference $e$ and desired ending difference $d$, the necessary and sufficient condition for a common lift with count $s$ on both arms is
$$
               Bd-Me\in\mathcal D:=\mathcal C-\mathcal C.       \tag{2}
$$
Necessity is subtraction. Given $Bd-Me=C_1-C_0$, the first arm's prescribed input residue makes the second legal automatically. A finite path in this difference graph with any list of block types can be realized on one residue, since at each step the unread lift still has odd coefficient. More explicitly, compose the first-arm affine expressions and solve for integrality of the result by one inverse of an odd product modulo the total power of two. Equation (2) gives the second-arm identities. This proof handles signed displacements, large positive lifts and paths whose two arms cross in size.

## 3. Exact covering and induction

These are the finite inputs to (1), checked by [wire.py](wire.py). Entries of the last column are the sizes of the full successive reachable sets from 1.

| $k,s$ | $\#\mathcal C$ | $\#(\mathcal C\bmod M)$ | $\#(\mathcal D\bmod M)$ | span $A=\max\mathcal D$ | reachable sizes |
|---|---:|---:|---:|---:|---|
| 14,9 | 2002 | 1215 | 19683 | 594301 | 24,105,185,277,388,514 |
| 18,12 | 18564 | 11522 | 531441 | 33222735 | 66,407,1009 |

For 14/9 the six-step set contains $[-200,200]$. For 18/12 the three-step set contains $[-400,400]$. A step in this table is a whole block. To reproduce the difference-cover column, mark all $C\bmod M$ on a circle of $M$ bits, take the union of all its rotations by $-C$, and check that every bit is set. For the last column iterate (2), indexing $C_1$ by its required residue modulo $B$. The replay separately iterates each column on an actual integer.

For either type every target has a predecessor, by the difference cover **modulo $M$**, satisfying
$$
 |e|\le(B/M)|d|+A/M.
$$
Write $a=A/(M-B)$. After $j$ backward steps the magnitude is at most $a+(B/M)^j(|d|-a)$. For 18/12, $a<124$ and $M>2B$. Thus $h$ steps bring any $|d|\le2^h$ into $[-400,400]$. Prepend the three-block path. This proves (1). The shorter 14/9 alphabet also works with $4h$ backward steps and six initial blocks since $(M/B)^4>2$ and $a<181$. No probabilistic assumption on residues is used.

## 4. A parallel encoder for arbitrary signed displacement

The preceding induction is sequential. Here is a second construction requiring only nonuniform $\mathrm{TC}^0$ to find the two columns at every step and to build $r,w$ as functions of $d$. This will also allow continuation words that depend on external inputs.

Use three initial 18/12 blocks, then $m$ more of type 18/12, then one terminal 17/11 block. Let $m$ be the smallest even integer at least $\max(2,h)$. Total length is $18(3+m)+17$, count $12(3+m)+11$. Use $B,M,\mathcal D$ for 18/12 and primes for 17/11.

**Two finite local tests.** [bands.cpp](bands.cpp) enumerates differences of complete lists, using an array of absolute differences. The following statements include all indicated integers.

1. For every $-B<u<M$ form the $9\times9$ Boolean matrix
   $$
     E_u(i,j)=[u+Bj-Mi\in\mathcal D],\quad 0\le i,j<9 .
   $$
   At least six rows have at least five ones, and at least six columns have at least five ones.
2. For every $0\le v<M'$ there is a $-64\le q\le64$ with at least four indices $0\le i<9$ satisfying $v-M'(q+i)\in\mathcal D'$.

Write $B'd=M'z+v$, $0\le v<M'$. Choose the first suitable $q$ from test 2, and put $y_m=z+q$. For $j=0,\ldots,m$ put
$$
 y_j=\left\lfloor (B/M)^{m-j}y_m\right\rfloor .
$$
The notation is consistent at $j=m$. We seek a sequence of actual differences $y_j+i_j$, $0\le i_j<9$. The allowed edges from $j-1$ to $j$ are exactly $E_{u_j}$ with $u_j=B y_j-M y_{j-1}$. The floor errors show $-B<u_j<M$. Since $|y_m|\le 2^h+65$, $|y_0|\le 67$. Every choice at date zero is reachable by the three-block table.

Select all **even** dates independently. At an internal even date choose a good column of the preceding matrix that is also a good row of the next. Such an index exists since $6+6>9$. At zero choose any good outgoing row. At $m$ choose a good incoming column satisfying the terminal test, possible since $6+4>9$. Each remaining odd date joins two already chosen indices by intersecting sets of size at least five. Finally test 2 realizes the exact target $d$. This argument uses no sequential path search.

Each floor is a division of polynomial-bit integers, including signed rounding, with length-dependent constants. All index and column-pair selections are constant-size table lookups, taking the first possibility to be definite. If $c_j$ are the chosen first-arm constants, the full numerator constant is
$$
 C_*=\sum_j c_j\prod_{i<j}B_i\prod_{i>j}M_i.
$$
With $B_*=\prod B_i,\ M_*=\prod M_i$, take $r=-C_*/M_*\bmod B_*$, $w=(M_*r+C_*)/B_*$. Thus all required outputs have polynomial-size constant-depth threshold circuits by [standard integer arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9). The constants are large but independent of input length except for the indicated arithmetic and powers. The proof uses the C++ exhaustive checks; the Python program implements the sequential version of §3.

## 5. How far this goes toward circuit value

Take a fixed straight-line Boolean circuit with external literals and $g$ two-input gates in evaluation order. Start with a suffix requesting the output bit (parity at its entrance, precision 1). Eliminate gates in reverse order. A fixed five-state, equal-count program computes the current gate on its two controls and ends in state 0 or 1. The input to the remaining suffix has been specified as an affine expression in available bits. Replace all uses of the gate's output at once by §1, and substitute the backward anchor formula for its short program. Affineness in the remaining bits is preserved even for repeated and negated controls. The total precision satisfies
$$
 h_{\rm new}=19h+O(1)
$$
using §3, since every bit of the old residue is preserved after the writer. This is an actual simulation with fan-out, with **exponential** size in $g$. One can replace each gate by a polynomial-length five-state program, or split a computation into subprograms with one returned bit each. Logarithmically many such returns with polynomial-size programs cost polynomial size under nonuniform reductions. That observation alone gives no hardness beyond known classes.

There is an intrinsic cost to the exact interface. In any $K$-step writer from adjacent inputs with equal odd count $S$, the additive term of each arm lies between $0$ and $(3/2)^S-1$ (remove all halvings at even departures). Hence
$$
 |d|\le 3^S/2^K+(3/2)^S-1<2(3/2)^K.
$$
If both outputs must agree for the next $D$ parities and then differ, triangularity forces $2^D\mid d\ne0$. Thus $K>(D-1)/\log_2(3/2)$. The linear cost for arbitrary payloads is optimal in order, even for the task of hiding just one nonzero output from the next $D$ steps. Serializing nested writes that must each stay hidden over the whole next computation incurs exponential cost. This lower bound does **not** cover representations that interact while data are live, change total counts, or carry an unbounded configuration already at the entrance. A polynomial simulation of unrestricted circuit value remains open.

## Replay

Run in this directory with Python 3.10+ and a C++17 compiler.
~~~sh
python3 -B wire.py
c++ -std=c++17 -O3 -Wall -Wextra -pedantic bands.cpp -o /tmp/collatz-bands
/tmp/collatz-bands
~~~
The checks are exhaustive for the specified finite tables, and illustrative for the end-to-end computations. They do not depend on Stérin's proposed L-hardness theorem or on a convergence conjecture.
