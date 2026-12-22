# From two record outcomes to a single ordinary trajectory

**PROPOSED, with finite checks.** Let $T(x)=(3^e x+e)/2$ for $e=x\bmod 2$, let $Q_k$ count odd departures in $k$ steps, and let $\ell$ be ordinary binary length. Consider
$$
 F(X)=T^{\ell(X)}(X)\bmod 2,\qquad
 G(X)=[\exists j,\ 1\le j\le\ell(X),\ T^j(X)<X].
$$

## Result

Take a polynomial-size fixed list of positive binary launches, each of fixed polynomial bit length and with a fixed polynomial horizon. Their bits are data and can overlap. A bounded-fanin logarithmic-depth Boolean circuit can inspect any bits of any of the trajectories through the specified horizons and any original data bits. Its single output bit reduces to **one** $F$ instance and to **one** $G$ instance by nonuniform $\mathrm{TC}^0$ many-one reductions. In particular $F$ and $G$ reduce to one another in this sense. Each launch may also be supplied by a nonuniform $\mathrm{TC}^0$ preprocessing circuit, by composition. These are complexity statements with large polynomial exponents.

[PROBES](PROBES.md) supplies the probability argument removing a short-list restriction on the original queries. We detail the finite compilation here using the append idea and deadline wrappers of [PR 254, FOLD][F], the difference alphabet of [PR 249, WIRE][W], and a small alternative NAND table. The local calculations including the complete table checks are in [replay.py](replay.py). The proof needs no general three- or four-point interpolation theorem. The reduction here uses fixed advice. Uniform generation of a good sample family is a separate issue.

## 1. Exact meaning of a program

We can construct a launch in $\mathbb Z[1/3]$. Parity there is reduction modulo two and a branch stays in the ring. At every finite precision $h$ such numbers have ordinary representatives modulo $2^h$. For any $k$,
$$
 Q_k(x+2^k V)=Q_k(x),\qquad T^k(x+2^k V)=T^k(x)+3^{Q_k(x)}V.
$$
This follows by induction since the two arms agree in parity for the required steps. Thus imposing $k+h$ low bits of a launch on a positive integer realizes all $k$ prescribed branches and the low $h$ bits of the endpoint. Negative intermediate anchors in the construction cause no problem.

A clean program for a bit $a$ has fixed clock $k$, fixed count $q$, launch $A$ affine in the data bits over this ring, and fixed anchor $B$ with
$$ T^k(A)=B-a,\qquad Q_k(A)=q. $$
For example a literal has clock and count zero, anchor $1$, and launch $1-a$. To replace $B$ by any $Z$, add $2^k3^{-q}(Z-B)$ to $A$. This includes a $Z$ depending affinely on other data. In general a row $(k,q,x,y)$ acts on some family of input offsets about $x$, sending them to a specified family about $y$ with common count $q$. The references need not themselves be a branch pair. To concatenate rows choose the desired output reference of one to equal the input reference of the next. For ordered rows write $v_j=2^{k_j}3^{-q_j}$. The launch at prescribed final reference $Z$ equals
$$
 \sum_j (x_j-v_j y_j)\prod_{i<j}v_i+Z\prod_j v_j. \tag{1}
$$
Here the offset list is passed between rows, without adjustment based on which branch occurs. The identity also permits a hidden offset which is a multiple of $2^{k_j}$ to pass through a row, scaled by $3^{q_j}/2^{k_j}$. All denominators in (1) are powers of three.

## 2. Two records with possibly different counts

By PROBES each nonconstant input label can start with a word $z+W$ of $f$ bits and one of two known records $(a_i,y_i)$. The labels determine which endpoint should be the reference and which should end one lower. A common high lift $H$ gives the two states $y_i+3^{a_i}H$. Order them by count so that their relation is $Y=3^g X+D$, $g\ge0$, $D$ an integer. The parity $u$ of $X$ can be chosen freely by the next bit. The parity $v$ of $Y$ satisfies $v\equiv u+D\bmod2$. For $g'=g+v-u\ge0$ the update is
$$
       D'=(3^vD+v-3^{g'}u)/2. \tag{2}
$$
The chosen bits are determined from the **two listed possibilities** and are added as fixed digits above the $f$ original ones. They never require knowing the active record.

While $g>0$ the following rules reach a count tie with distinct endpoints.

* For nonzero even $D$ take both even and halve $D$. For $D=0$ take both odd, producing $(1-3^g)/2\ne0$ at the same gap.
* For odd $D$ take $u=1$, decreasing the gap by one and giving $(D-3^{g-1})/2$. The unique possible collision is from $(g,D)=(1,1)$.
* At that exception use lower parities $0,1,1,0,1$. The successive pairs $(g,D)$ are $(2,2),(2,-1),(1,-2),(1,-1),(0,-1)$.

The magnitude before the terminal detour remains bounded by $\max(|D_{\rm initial}|,3^{g_{\rm initial}})$, so each gap decrease costs at most a constant plus the bit length of this bound. All lengths are polynomial.

At a tie, temporarily orient by size to positive displacement $d$. If even, take both even. If odd, take the smaller state even. This gives gap one and displacement $(3d+1)/2$. Halve even displacements until odd and return to the tie by the preceding rule. If the exception is reached we get signed displacement $-1$ in this orientation. Otherwise the new positive displacement is at most $(3d-1)/4$. Thus we reach magnitude one in polynomially many steps. If the reference for label zero is now the smaller, apply this odd rule to $d=1$ to reverse the sign. The result has endpoint $B-a$ with the desired labeling and a fixed total count. All digits added were independent of $z$, so the launch is still affine. This proves normalization for the nonuniform result.

### A small-space option after a tie

If a first tie with distinct endpoints is already supplied by a logspace procedure, its displacement can instead be normalized in logspace with two-label rows from the same finite table as §4. Use the offsets $0,d-1,d$, where the middle one is a dummy and $s=1$. Since $d\ne0$, the third offset cannot equal the first. The triple then goes to $0,0,1$, giving the desired pair displacement $+1$. Assign the initial reference to label one and $d$ to label zero, then shift the terminal anchor up one. This gives $B-a$. The same option works for a constant by just using a literal.

## 3. Moving an adjacent bit past a right child

Let $a,b$ be clean bits, with $k,q$ the clock and count of the program for $b$. We want a NAND program whose clock is the clock of $a$ plus $O(k+1)$. First convert the displacement $-1$ of $a$ to $n_0 2^k$, where
$$
 16\le n_0\le31,\qquad n_0 3^q=5+16j.
$$
This picks a unique integer $n_0$ with $j\ge1$. Section 1 then permits running the full child $b$ with input offset $n_0 2^k a$, giving output offset
$$ n_0 3^q a-b $$
about its terminal anchor. This identity holds even for correlated $a,b$. In particular neither computing the launch of $b$ nor simulating any of its internal steps during compilation requires the value of $a$.

Here are all needed details of the displacement operation from [WIRE §§2–3][W]. Set $B_0=2^{14}, M_0=3^9$ and form
$$ \mathcal C=\left\{\sum_{i=1}^{9}2^{t_i}3^{9-i}:0\le t_1<\cdots<t_9<14\right\}. $$
Such a parity word sends $x$ to $(M_0x+C)/B_0$ when $M_0x+C\equiv0\bmod B_0$. The terminal congruence forces every prescribed branch. At a first wrong parity the word's formal value would have a power of two left in its reduced denominator forever. Thus converting displacement $e$ to $d$ with common count nine is possible exactly when
$$ B_0d-M_0e=C_1-C_0,\qquad C_0,C_1\in\mathcal C. \tag{3} $$
Choose the input reference using $C_0$, and (3) supplies legality for the other arm.

The 2002 constants have span $594301<200(M_0-B_0)$ and their differences cover all $M_0$ residues modulo $M_0$. The sets reachable in exactly one through six blocks from $-1$ have sizes $24,105,185,277,388,514$ and the last contains $[-200,200]$. These are exhaustive finite checks in the function `wire_tables`. Select $C_1-C_0\equiv B_0d\bmod M_0$ from a fixed table and move backwards by (3). Then
$$ |e|\le (B_0/M_0)|d|+594301/M_0. $$
The fixed point of this affine bound is strictly below $181$ and $(M_0/B_0)^4>2$, so $4h$ backwards blocks suffice for any $|d|\le2^h$. Finish with the six initial blocks. The total cost for $d=n_0 2^k$ is $O(k+1)$.

## 4. A NAND row from a triple with two adjacent offsets

Translate the right child's output anchor to $13$. The four starts and outputs for four ordinary steps are as follows. All counts are two.

| $ab$ | Start | Output |
|---|---:|---:|
| $00$ | $13$ | $8$ |
| $01$ | $12$ | $8$ |
| $10$ | $18+16j$ | $11+9j$ |
| $11$ | $17+16j$ | $10+9j$ |

We now have offsets $(0,D,D-1)$ for the three classes $(00\text{ or }01),10,11$, with $D=3+9j$. The next claim sends them to $(0,0,1)$. Increasing the final anchor by one makes the endpoint $B-\operatorname{NAND}(a,b)$.

**Adjacent triple claim.** For every $s\in\{-1,1\}$ and every integer $D$ with $D+s\ne0$, there is a common-count path from $(0,D,D+s)$ to $(0,0,1)$ of length $O(1+\log(1+|D|))$. A row with length $l$ and input reference $x$ tests the three integers $x,x+D,x+D+s$ by ordinary iteration. Require equal counts $p$ and new offsets $(0,D',D'+s')$, $|s'|=1$, about $T^l(x)$. We use exactly these finite tests, reproduced by `adjacent_tables`.

* For each $0\le D<512$ and each sign $s$ there is a row of $1\le l\le9$ and $0\le x<2^l$ with
$$
 27/512\le \mu=3^p/2^l\le27/64,\qquad |D'-\mu D|\le4 .
$$
All 1024 choices have such a row. Since $2^l\mid512$, the same row works for every $D$ in the class modulo $512$, changing $D'$ by the corresponding multiple of $512\mu$ and leaving $s'$ unchanged.
* For the 400 pairs with $|D|\le100$ and $D+s\ne0$, start with $(0,1)$ solved and add each pair with a row to any previously solved pair. Use $1\le l\le11$ and $0\le x<2^l$. The cumulative sizes are $1,29,398,400$.

While $|D|>100$, the first table gives $|D'|\ge27|D|/512-4>1$ and $|D'|\le27|D|/64+4<|D|/2$. Thus no accidental collapse of the last label into the first occurs. The second table finishes in at most three rows. This proves the claim. Its use here costs $O(1+q)$ since $D=O(3^q)$.
## 5. From observations to a clean program

For each desired launch $x$ and $j$ up to its horizon use PROBES with $s=j$ and $z=x\bmod 2^j$ for $Q_j(x)=Q_j(z)$, with $Q_0=0$. Positions past the input length are supplied as zeros. The list of constants can be chosen in advance. Each Boolean label entering its decoder is a clean bit by §2. Write $e_i=Q_{i+1}-Q_i$. The trajectory values follow from
$$
  2^j T^j(x)=3^{Q_j}x+\sum_{i<j}2^i e_i3^{Q_j-Q_{i+1}}. \tag{4}
$$
The powers in (4) can be looked up in fixed tables of polynomial size, since every exponent is polynomially bounded. Multiplication by the launch uses one shifted summand per input bit selected by that bit. Carry-save addition as in PROBES reduces polynomially many polynomial-width summands to two in logarithmic depth. For the last addition, each carry bit is the disjunction over its possible generating positions of a generate bit and an interval of propagate bits, hence computable in bounded-fanin logarithmic depth. This also gives comparisons. The same depth bound applies to the aggregate of all requested bits and the prescribed final Boolean circuit. A computation of $G(x)$ in this format compares to $x$ at all dates up to $\ell(x)$ and takes the disjunction. If leading zeros are allowed in a data format, select the correct length by inspecting the raw bits.

Convert the bounded-fanin circuit to a NAND formula. Constant-size substitution per gate and unfolding all root-to-leaf paths cost polynomial size at logarithmic depth. Each NAND uses the construction in §§3–4. If both child clocks are at most $U$, the new one is at most $C(U+1)$ with $C$ absolute. The resulting clock and count are polynomial. All reference sizes are polynomial in bits. For instance, probe endpoints have length $O(f)$, the normalizing bits and rows have polynomial length, and wire and triple rows may use bounded input references. In (1) each coefficient is a sum of polynomially many terms with a common denominator dividing $3^{\sum_j q_j}$, and numerator bit length polynomial even after clearing denominators. This yields a clean program for the requested bit. The fixed launch reduced modulo any polynomial number of bits has nonuniform $\mathrm{TC}^0$ circuits by iterated integer addition, with the coefficients already reduced modulo that precision. One can take the fixed launch to be affine in the **raw** data bits whenever these bits directly specify the original launches.

### Scheduling when the leaf descriptions are available in logspace

For completeness the NAND part has logspace row generation given the formula, clocks, and post-tie leaf descriptions with logspace bit access. This observation does not provide the initial families or a deterministic logspace first-tie algorithm. It can be used with a separate construction providing those inputs.

For the reverse wire table, after $i$ backward steps the actual displacement differs from $(B_0/M_0)^i d$ by less than $181$ by the same summation as in §3. Keep the signed correction to its floor, using a counter for $i$. This permits each next table lookup, the updated correction, and retrieval of the rows in forward order by recomputation. For the forward triple table, after accumulated length $l$ and count $p$ the displacement differs from $3^p D/2^l$ by at most $4/(1-27/64)$ during geometric shrinkage. Keep its correction to the floor and its sign parameter $s$ in the same manner. Both small terminal paths are constant tables. Floors, powers, products, signed sums, quotients and modular residues of polynomial bit length have logspace bit access by [Hesse, Allender and Barrington][H]. For an inverse of $3^q\bmod 2^h$ one may for example sum $\sum_{i=0}^{h-1}(1-3^q)^i\bmod2^h$. The final error is divisible by $2^h$.

To avoid storing a workspace per tree level, use a full NAND tree when convenient, or a full tree with NAND and dummy gates projecting to one child. For a projection one can omit the other child and its whole row list. Compute the common maximum clock $U\ge1$ before each level's padding. At the leaves this takes a scan. At later levels both children already have identical clock and count, so the two possible unpadded costs depend only on that pair. Use the larger bound regardless of which operations actually appear. Pad every result to clock and count $(24U,11U)$. With deficits $l,p$ in clock and count, append $l-2p$ copies of the $(5,2)$ loop and $5p-2l$ copies of the $(2,1)$ loop. Both multiplicities are nonnegative for $0\le q\le k\le U$. The loop starts $4,3$ go in five steps to $2,1$ and the starts $2,1$ go in two steps to $2,1$. Common counts are respectively two and one. Each loop preserves the adjacent offset so the references can be freely changed between loops.

Level parameters can therefore be recomputed from the bottom with a constant number of counters. A path to a formula node takes logarithmic space. Emit each internal node in the order left subtree, wire, right subtree, triple computation, padding, with projected subtrees skipped as appropriate. No nested call stack of numerical parameters is needed. A reference shift at the last NAND row is fixed by §4. Formula (1) uses a single list of these rows, whose prefix clock and count sums are accessible by rescanning. Each stage of a fixed number of logspace transductions can be queried by bit index from the next. This is the only scheduling uniformity needed once the leaf data are provided.

## 6. Exact ordinary deadlines

We give the two final wrappers from [FOLD §3][F] to specify the target without a change of clock. Let $k\ge1$ and $q$ be the final program clock and count, padding a zero clock if needed. Denote its answer by $c$.

### Parity

Use terminal anchor zero, so the desired parity is $c$. Let $U=2^k$ and take the program launch modulo $2U$. Pick a representative $x$ in $[9U/2,9U)$ prime to three. At least two consecutive representatives fit, and they differ by $2U$, a unit modulo three. Write $x=9v+h$. For $h=1,2,4,5,7,8$ choose $r=4,8,24,34,49,48$ respectively. This is [Stérin's six-step padding][S], checked by iterating each $r$ with count two. It gives $T^6(64v+r)=9v+h$. Because $U/2\le v<U$, the integer $X=64v+r$ has length $k+6$. Hence $F(X)=c$.

### Descent

Use terminal anchor one. Put $m=k+2$, $s=q+1$, $p=8m$ and $M=2^{m+p}$. Obtain the program launch $a$ modulo $2^{k+p}$ and take
$$ y=2(2a-1)/3\bmod M. $$
This prescribes two prefix departures even then odd, landing at $a\bmod 2^{k+p}$. Let $r$ be the least nonnegative integer with
$$ R=3^{r+s}/2^{r+m+p}\ge1/2 . $$
At zero the ratio is below $1/2$, each increment multiplies it by $3/2$, and $(3/2)^2>2$. Hence $1/2\le R<3/4$ and $r\le2(m+p)$. Take $v$ in $[M,2M)$ congruent to $3^{-r}(y+1)\bmod M$. It is odd, so $X=2^r v-1$ has length $N=r+m+p+1$.

The first $r$ steps are odd, giving $3^r v-1$. The next $m$ steps perform the two-step prefix and the program with exactly $s$ odds. No earlier drop can occur, since the odd run increases, and even $m$ consecutive halvings after it would leave multiplier $(3/2)^r 2^{-m}=2^pR/3^s>1$. At the end of the body the low $p$ bits are $1-c$ and the height exceeds $2^p RX$.

If $c=1$, the next $p$ steps halve. The multiplier lower bound excludes a drop before $N-1$. The total additive contribution in $N-1$ steps is at most $(3/2)^{N-1}-1$ by bounding every multiplier by $3/2$ and every added term by $1/2$. Since $X\ge2^{N-1}$,
$$ X/2<T^{N-1}(X)<\big(R+(3/4)^{N-1}\big)X<4X/5. $$
If $c=0$, the last $p$ programmed departures follow $1,2,1,2,\ldots$ in parity. The successive multiplier minima are at the ends of complete odd-even pairs, with pair multiplier $3/4$. Even after allowing one final halving the height lower bound is $3^{4m}X/4>X$, which also bounds the preceding minima in this segment from below. Thus there is no descent through date $N$. This proves $G(X)=c$.

Both constructions after obtaining the launch residue are nonuniform $\mathrm{TC}^0$ arithmetic with fixed parameters. They also permit logspace implementation given the row schedule. All trajectories tested are ordinary trajectories from a single supplied positive integer.

## Evidence and boundary

Run `python3 -B replay.py` in this directory. The two table checks are exhaustive. The code also exercises signed two-record normalization at small gaps, checks the loops and wrapper rows, and joins two example probes on all 32 assignments with both deadline tests. These examples illustrate the composition. The asymptotic sampling claim rests on the proof in PROBES.

This argument does not bound the size of iterating the compiler through polynomially many levels of adaptive computations. No P-hardness conclusion follows from formula closure alone.

[F]: https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md
[W]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md
[H]: https://doi.org/10.1016/S0022-0000(02)00025-9
[S]: https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf
