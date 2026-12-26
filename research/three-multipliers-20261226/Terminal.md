# Same integers, different answers in the last few steps

**PROPOSED, 26 December 2026.** Let $T$ be the ordinary shortcut and let $\ell(x)$ be binary length. The construction below is a controlled comparison with $T$. It also gives a reason that transferring hardness by the same launch is difficult.

Fix any rational $0<\alpha<\eta<1$. There is one map $W=T\circ\pi$ on positive integers where $\pi$ swaps disjoint pairs of odd arguments. For $m=\ell(x)$ we have

$$
 \#\{x<2^m: W(x)\ne T(x)\}\le 2^{O(m^\eta)},\qquad
 |W(x)-T(x)|\le 2^{O(m^\eta)},\qquad
 W(x)\equiv T(x)\pmod{3\cdot2^{\lceil m^\alpha\rceil}}.
$$

The step and odd predecessor are computable in uniform $\mathrm{TC}^0$. Each input has the ordinary initial odd-run length. Both the even branch and predecessor counts are unchanged. Starting from **every** $m$-bit integer, at least $\lceil m^\alpha\rceil$ departure parities agree with $T$.

For $n=\ell(X)$, parity at time $n$ and strict descent below $X$ by time $n$ are P-complete under deterministic logspace many-one reductions. More precisely, take any language in P. There are launches $X$ constructed in uniform threshold depth from its inputs such that

| Observation on the same $X$ | Ordinary $T$ | Modified $W$ |
|---|---|---|
| States through $n-O(n^\eta)$ | Identical | Identical |
| Odd count in every subsequent aligned nine-step slot | 3 | 3 |
| Strict drop by the deadline | Always yes | Acceptance |
| Odd at the deadline | Always yes | Acceptance |

The aligned slots end six steps before the deadline. At their boundaries the two trajectories differ by at most $2^{O(n^\eta)}$ in absolute value. The full ordinary trajectory through the deadline on these reduction inputs is computable directly from the source input in uniform $\mathrm{TC}^0$. Section 6 also bounds the fraction of *all* launches whose trajectories differ through that deadline. The construction exploits exceptional inputs.

**Dependencies.** The circuit placement is [Broadcast §2](Broadcast.md), after [Mo Li](https://hexagonmath.org/pdf/2612.06924v1). Use the three nine-step words from [LengthSelector §1](LengthSelector.md). The present proof replaces its forced firing slots and large sustaining addend by an ordinary ascent, then protects the edits with a guard computed by modular arithmetic. All circuit statements use the parallel arithmetic and fixed tableau construction explained in those two notes. This proof is separate from the bounded-correction maps in [AllFour](AllFour.md).

## 1. Timing the ordinary part

At source size $l$ use the fixed tableau and labels of [LengthSelector §4](LengthSelector.md), with fixed Boolean sources for input bits and constants. Include a first, unused true source and a distinct source for every input bit. Add an extra pair of NOTs at the output. This can be done for each language with the **same map** by taking a universal P-complete circuit-value language for the fixed tableau. Encode any other machine's polynomial-time tableau into its input by a projection at each length, as in [PolynomialSupport §1](PolynomialSupport.md). We use $l$ to denote the input length for the fixed tableau itself. The outer construction may pad those inputs to a power of two using a self-delimiting syntax. It can copy each original variable into a prescribed record. Thus we need schedules only for sufficiently large powers of two $l$.

Suppose the label range is at most $(l+2)^r$. Use even spacing $b=4(l+2)^e$, terminal slot $H=64(l+2)^c-1$, last label at $H$, all slots numbered from zero. Choose integers $f,c,e$ with
$$
              f\alpha<e,\qquad e+r<c<f\eta,\qquad f\ge2 .
$$
This is possible for large $f$. The first source is well past slot zero. The vertices are odd, and distinct event locations (vertices and possible pulse destinations) are separated by at least $b$.

Choose $Q$ to be the first multiple of 32 at or above $(l+2)^f$, or that number plus 64. Put
$$
 n=\ell(3^Q)-2+6,\quad P=Q-3H,\quad E=n-6-9H-P,\quad
 \lambda=\frac{3^Q}{2^{n-6}} .
$$
Use the first candidate giving $11/5\le\lambda\le18/5$. One works. The normalized value is in $[2,4)$. Increasing $Q$ by 64 multiplies it by $3^{64}/2^{101}\in(1.35,1.36)$ and halves if necessary. This moves either excluded interval inside the desired one. Both $P$ and $E$ are positive and of order $n$, and $3^Q\equiv1\bmod128$.

Start with $P$ ordinary odd steps followed by $E$ ordinary even steps. If these occur then the entrance into the slots is
$$
               Y_0=\big(3^P(X+1)/2^P-1\big)/2^E.          \tag{1}
$$
When all $H$ slots have three odds each the total multiplicative factor from $X$ through the slots is $\lambda$. A final six-step test remains.

## 2. The edit rule

Write $q=512/27$, $\rho=1/q$, $D$ for the wire delays and $M=2^{9H+7}$. Choose the unique $1\le B<9M$ satisfying
$$
 B\equiv 1-\frac{17}{6}\sum_{d\in D}q^d\pmod M,\qquad B\equiv4\bmod9.
$$
The sum is divisible by two. We have $v_2(B-1)=9\min D-1$ because the least delay occurs once. Put $a=(B-1)/3$, so $a\equiv1\bmod3$ and $8\mid a$.

Let $K=3^P$ and $u=-2^{-E}\bmod K$. An argument $v$ qualifies if
$$
 v\equiv19\bmod24,\qquad n\le\ell(v)\le n+9H+5
$$
and for some $0\le j<H$,
$$
             \operatorname{dist}\left(v,
             \tfrac12\rho^j(u+K\mathbb Z)\right)\le B .       \tag{2}
$$
Swap $v$ with $v+a$. Both are 3 modulo 8, with residues 1 and 2 modulo 3 respectively. Thus these are disjoint pairs. At $v$ the step becomes $(3v+B)/2$. The partner has the opposite correction. All other steps are ordinary. The expanded intervals of lengths $[n,n+9H+6]$ are disjoint at large sizes and the finitely many small schedules can be omitted.

The spacing in (2) is at least $\rho^H K/2=3^Q/2^{9H+1}=2^{n-O(H)}$. There are at most $2^{O(H)}$ qualifying integers per schedule, since even the largest allowed integer is below $2^{n+9H+5}$ and the radius is $2^{O(H)}$. This proves the support bound after summation. The size and congruence bounds follow from $H=O(n^\eta)$ and $9b-2>\lceil(n+9H+6)^\alpha\rceil$ for all large schedules.

To test (2), multiply by $2^{9j+1}$ and compute distance modulo $27^j K$ from $27^j u$. Also test the candidate partner using $v=x-a$. Here $2^{-1}\bmod K=(K+1)/2$. Iterate products in parallel. All candidate schedules and indices can be tested in parallel as in LengthSelector. The inverse on the odd image uses the ordinary odd predecessor followed by the same involution. On edited odds both partners have $v_2(x+1)=2$, which proves run preservation by the usual odd recurrence. The parity agreement follows as in LengthSelector §6 since $W(x)\ge x/2$ for every sufficiently large edited argument. Each step gains at most a constant number of bits, proving membership in P.


## 3. Launch without knowing the answer

Use the scaled coordinate $27Y$. The three ordinary offsets at zero-based odd positions $(1,2,4),(0,3,6),(2,4,6)$ are respectively 46, 97 and 148. Call the words $p_0,p_1,p_2$. A modified first odd in $p_0$ adds $18(B-1)$ to the offset. Initialize slot digits $C_j$ for $0\le j<H$ by

- $-46$ at all vertices except false inputs, which have $-97$,
- $-97$ at ordinary unused locations, including all even slots,
- $-194$ at the paired unused locations of Broadcast §2.

Use zero at the observed output $H$. Let
$$
 Y_*=\frac{1}{27}\sum_{j=0}^{H-1}q^j C_j \bmod M,\quad
 R=2^P(2^E Y_*+1)3^{-P}-1\bmod 2^{n+1}.
$$
Choose $X=R+k2^{n-6}$ of length exactly $n$, with $s=k\bmod128$ in
$$
                  \mathcal S=\{4,36,64,88,106,112,116,120\}.
$$
The 32 admissible consecutive values of $k$ always suffice, by the largest cyclic gap of 32. Negative lifts are allowed. Only $X$ is used as the positive launch.

Since $v_2(X+1)=P$, the first $P$ departures of $T$ are odd. The only $3\bmod8$ state among them is the penultimate one. Its size is at least $(3/2)^{P-2}X$, well above the current schedule. No other schedule intervenes, since the entire ascent has lengths between $n$ and $2n$ for large $l$, and the next schedule has length asymptotic to $2^f n$. Thus these steps are shared by $W$. Substitution proves divisibility by $2^E$ in (1), so the following $E$ steps are even on both paths. At the end,
$$
          Y_0\equiv Y_*+3^P k\,2^{9H}\bmod M,\qquad
          Y_0\equiv u\bmod K .
$$

## 4. Enforcing the edits at the intended times

First follow a reference evolution with a positive edit precisely on the first odd departure in each firing word. We check that the fixed guard implements it.

At a vertex with $z=0,1,2$ incoming true pulses the digit is $-46-51z$, including the fictitious pulse for a false input. At $z=0$ use $p_0$. The offset after cancellation is
$$
            18(B-1)\equiv-51\sum_{d\in D}q^d\pmod M.
$$
It sends a pulse to every delay. At $z=1,2$ use $p_z$ and there is exact cancellation. At ordinary unused slots with zero or one pulse use $p_1,p_2$. For paired slots with zero or two pulses use the latter words shifted right in time by one place. Their offsets double. The collision lemma in Broadcast §2 proves these are all possibilities. Division by $q$ shifts the remaining digit sum by one slot. The invariant is modulo $2^{9(H-j)+7}$ at slot $j$. The chosen branch words are legal because the extra offsets are divisible by 512 and the low nine bits uniquely determine the ordinary departure word. All words end with an even departure.

If $z$ is the incoming count at the last unary vertex, its truth value is $1-z$. Terms beyond $H$ vanish at the final seven-bit precision, giving
$$
             Y_H\equiv 3^Q k-\tfrac{17}{9}z
                    \equiv s-\tfrac{17}{9}z \pmod{128}.       \tag{3}
$$
On the ordinary trajectory the same induction applies with **no pulses sent**. Even a vertex using $p_0$ only cancels its digit. Its corresponding terminal residue is always $s$. This is the lost dependency at the ordinary rule.

For the size bounds, the slot update is
$$
         Y_{j+1}=\rho Y_j+\big(p+18(B-1)f_j\big)/512 ,
$$
with $p\le296$ and $f_j=0$ or 1. Thus $0\le Y_j-\rho^jY_0<B$ for all $j$ by summing a geometric series, also for the ordinary path. In particular the two boundary states differ by less than $B$. From (1) and the definition of $\lambda$,
$$
                   Y_H=\lambda X+O(B+1).
$$
The homogeneous prefix factors of each slot are at least $\rho$ including the endpoint. This follows by checking the three displayed position sets and the two shifts. The homogeneous gain from the launch stays above one after the initial step and is at least $\lambda$ during the slots. All reference additions are nonnegative. Also $Y_0\le (18/5)\rho^{-H}(X+1)$, and within a slot at most three odd steps can increase the size. These bounds place every slot state between $X$ and $2^{n+9H+5}$ for large sizes.

The only $3\bmod8$ argument in any slot is at position 1 of $p_0$, if used. Indeed $3\bmod8$ means the departure pattern odd, odd, even, and the reference rule preserves these low digits. The preceding slot is even-indexed, hence ordinary $p_1$. Its terminal state is $97/512\equiv2\bmod3$. After the first halving in $p_0$ the required argument is $1\bmod3$, so it is $19\bmod24$. At position 1 it is $Y_j/2$, within $B$ of the progression (2) by (1) and the bound on $Y_j$. This proves qualification. No partner can be encountered elsewhere in a slot. The reference evolution is therefore the true $W$ trajectory.

## 5. A common six-step test

For a residue $v\bmod128$ let $d(v)$ be the minimum of $3^{q_i}/2^i$ over $0\le i\le6$, where $q_i$ counts odd departures of $T$ in the first $i$ steps. Write $\delta=17/9\bmod128$. The following values use only six elementary steps per residue.

| $s$ | 4 | 36 | 64 | 88 | 106 | 112 | 116 | 120 |
|---|---|---|---|---|---|---|---|---|
| $d(s)$ | 9/64 | 3/16 | 1/64 | 1/8 | 3/64 | 1/16 | 3/32 | 1/8 |
| $d(s-\delta)$ | 1 | 1 | 27/32 | 1 | 9/16 | 1 | 27/32 | 1 |

In every column $T^6(s)$ is odd and $T^6(s-\delta)$ is even. Low-bit agreement implies the same tests for $W$ started at either residue at the relevant lengths. The six-step additive error is $O(B+1)=o(X)$ even with opposite corrections. Only the current schedule can intervene, since the size is between fixed positive multiples of $X$ in these six steps. Since
$$
              (18/5)(3/16)<1<(11/5)(9/16),
$$
the first residue forces a strict drop and the second prevents every drop. This proves both normalizations in the table at the beginning of the note.

For the ordinary full-trajectory assertion, the prefix is explicit. Each slot word in the absence of broadcasts is known from the initial digit alone. Every prefix of the concatenated word has an affine formula whose powers of three are counts of remaining odd letters. Compute all the counts, products and sums in parallel, with the final six tests a constant extra depth. The launch computation also uses these arithmetic operations and division. This gives the asserted uniform bound on the source inputs.


## 6. What transfers to ordinary trajectories?

For **any** modification with at most $2^{O(m^\eta)}$ edited arguments below $2^m$, $\eta<1$, the number of $n$-bit starts where the first $n$ steps differ as integer states is at most
$$
                \varphi^n 2^{O(n^\eta)},\qquad
                \varphi=(1+\sqrt5)/2.
$$
Indeed a first discrepancy is reached via an ordinary prefix, with every argument below $2^{2n}$. The maximal number of ancestors of a target at exact depth $j$ is at most Fibonacci number $F_{j+2}$. At a two-parent vertex the even parent $2y$ is 1 modulo 3, since $y$ is 2 modulo 3. That parent has only one parent itself. Hence the bound follows by induction from depths zero and one, with a single-parent case even easier. Sum over dates and edit locations. A different argument in [SparsePassage](SparsePassage.md) extends exponentially rare disagreement to longer horizons.

This bound is compatible with encoding all instances of a P-complete problem. For the fixed tableau with the extra true source, different assignments yield different launches, since the first different input digit changes $Y_*$ by a term of valuation exactly nine times its slot. Up to the **first** edit all these launches use the same word. That edit is in the first true source, hence occurs at the same time. An affine map of nonzero slope is injective on this word. Thus the first edited arguments alone are already exponentially numerous in the number of free input bits, even within one input size. This construction cannot attain the polynomial support hypothesis of [PolynomialSupport](PolynomialSupport.md) simply by removing swaps away from its intended paths.

**Check.** Run [check_terminal.py](check_terminal.py) beside check_broadcast.py. It checks the entire six-step test, then twelve pairs of actual trajectories up to 48,644 input bits, including the two-sided swap guard. The pilot sets the lower bound for $Q$ at $60H$ in place of the asymptotically larger padding, and uses checked shorter labels and small circuits. On the last launch the first edit is at date 44,175. The ordinary first drop is at 48,640 and the final parity is one. The modified run stays above the start and ends even. The pilots test local schedules individually, without generating the infinite map or proving asymptotic uniformity.
