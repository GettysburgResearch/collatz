# Compiling a single reduction with common launch trits

**PROPOSED.** This upgrades [LOG](LOG.md) from a list of oracle queries to a single query, keeping the logarithmic strip. The key ingredient is an intermediate *communication lower bound used to build a reduction*. It gives two legal instruction lists with different permutations but the same short description of their effects on the launch. The internal communication problem is not a lower bound for a contiguous bit cut of the final launch.

**Claim.** With exactly the promises of LOG §1, distinguishing the one-dip and no-dip cases is $\mathrm{NC}^1$-hard under nonuniform $\mathrm{TC}^0$ many-one reductions. The resulting inputs have all clock discrepancies through $n$ bounded by $C_\delta\log n$, simultaneous exclusion of all smaller ancestors through $\lfloor(1-\delta)n\rfloor$, and both first descents finite. As a decision on promised inputs, it has a uniform deterministic logspace algorithm by [the bounded-window simulator](../space/RECORDS.md). That upper bound need not recognize the ancestor promise. We make no claim of logspace hardness or of a uniform procedure for finding the advice.

## 1. A collision of different output permutations

Let $M\le 2^n$, $J\ge 1$, $B\ge2$ integers. Give a word of instructions a contribution equal to the sum of its individual instruction contributions modulo $M$. The contribution of each instruction is any fixed function of its position and of the chosen permutation. Write $z$ for the least nonnegative residue of the sum and record
$$
                 \left(z\bmod 3^J,\ \lfloor B z/M\rfloor\right).    \tag{1}
$$

Consider a controlled program on two $d$-bit strings $x,y$ that applies the identity for zero inner product modulo two, and $D=(0\ 1)(2\ 3)$ for one. Use [IP §2](../space/IP.md) with four instructions per coordinate, namely $g^x,f^y,g^{-x},f^{-y}$ for $g=(0\ 1\ 2)$ and $f=(0\ 2)(1\ 3)$. Apply permutations left to right in time. Every instruction depends on one party. The product is $D^{\sum x_i y_i}$.

Suppose $\log B=O(\log n)$ and
$$
                      d=\lceil 20(J+\log_2^3(n+2))\rceil .
$$
For sufficiently large $n$ there are two such programs of the **same length** with different products and identical (1).

Indeed let $a,b$ be the separate contribution sums of the parties reduced to $[0,M)$. With public randomness they can determine (1) with error below $1/3$ and
$$
                 \lceil J\log_2 3\rceil+O(\log B+\log^2 n)
$$
communicated bits. Send $a\bmod3^J$ and $\lfloor Ba/M\rfloor$. The recipient needs two comparisons to determine whether $a+b\ge M$ and whether $(Ba\bmod M)+(Bb\bmod M)\ge M$. The first corrects the residue. The second adds the carry to the two local bucket indices, whose resulting sum is taken modulo $B$. Each comparison of $O(n)$-bit integers uses binary search for the first differing bit with $O(\log n)$ prefix equality tests. For a prefix test exchange $O(\log n)$ public random binary inner products of the two prefixes, with fresh coins each time. Equal prefixes give equal answers, and unequal prefixes agree on all tests with probability $n^{-\Omega(1)}$ with arbitrarily large exponent. Exchanging test outcomes and the final differing bits and taking a union bound suffices.

If (1) determined the product on this family, this would compute inner product by a public-coin protocol of cost below $d/2-O(1)$, contradicting the elementary Hadamard rectangle bound of [IP §4](../space/IP.md). Thus the two programs exist. Calling their contributions $z_0,z_1$, we have
$$
               3^J\mid z_1-z_0,\qquad |z_1-z_0|<M/B.                \tag{2}
$$
A constant contribution can be included in either share. No assumption on how rapidly the per-position weights change is needed.

## 2. Use the collision in every controlled part of the circuit

Let $N$ be the source length, $J=N^2+1$, and take $n$ a sufficiently large fixed polynomial in $N$. Thus $J\gg\log^3 n$ for large $N$. Use LOG with $b=\lceil A\log_2 n\rceil$ and $K=\lfloor b/(2\lambda)\rfloor$. In particular $J>K$ for large $N$. The reduction may be chosen independently at each length as usual for nonuniform reductions. Short input lengths can be covered by fixed finite advice.

Begin with the $\mathrm{NC}^1$ permutation program of DIP §5. Write each controlled choice as a fixed even instruction followed by a conditional even permutation. Every even permutation on five symbols is a bounded product of conjugates of $D$ by even permutations. Indeed each 3-cycle is a product of two double transpositions, using the unused pair of symbols for their common transposition. Every double transposition is conjugate to $D$ by an even relabeling, since an odd relabeling can be corrected by the transposition $(0\ 1)$ commuting with $D$. A product of 3-cycles generates every even permutation. Thus the program can be expressed with fixed instructions and conditional $D$ instructions. Use the same format for the restoring program **after** the dip. Only the abstract permutation needs to be inverted, so its physical implementation can be chosen afresh.

Replace each conditional $D$ by the $4d$ instructions of §1, reserving the positions before choosing the concrete lists. Compile each even instruction by six letters of DIP §2. The physical length and number of odd departures of each position are fixed independently of the choices, including the adjustable return schedule. The total length $m$ is at most $10^{-6}\delta n$ for $n$ a sufficiently large polynomial, since $d=O(N^2+\log^3 n)$. These length choices and total odd counts determine the common initial adjustment of DIP §2 using the chosen common prefix count.

For the interval length $M=2^{n-b}3^K$ of DIP §3, the launch has the form
$$
         X=H_I+\left[c+\sum_{j=1}^s z_j\right]_M,                 \tag{3}
$$
where $H_I$ is the interval start and brackets denote least residues. Each $z_j$ is the contribution of a reserved controlled part, and $s\le n$ counts such parts, restoring instructions included. To verify that the weights can be chosen **before** the tuple, unroll the affine encoder of DIP §5. At any row, the coefficient of its additive term is the product of the earlier factors $2^k3^{-s'}$ where $k,s'$ are the lengths and counts of those rows. The preceding prefix enters this coefficient only through $2^r3^{-q}$, fixed for all prefixes of the chosen count. Reduce modulo $2^{n-b}$, then use the additive embedding into $\mathbb Z/M$ that keeps the binary residue and sets the residue modulo $3^K$ to zero. All fixed instructions, prefix and tail constants, trit constraint and interval adjustment belong to $c$. The unrolling is valid with the varying row moduli because each preceding factor supplies the corresponding powers of two. In particular each $z_j$ is a sum of contributions of the separate instruction positions as required by §1, independent of all tuple choices.

Let $n^{-C}$ be the lower bound on the good trit fraction from LOG §2, increasing $C$ to a positive integer if necessary. Set $B=n^{C+4}$ and take $A$ sufficiently large that $3^K\ge n^{C+4}$ and the bounds of LOG apply. The constant $C$ is independent of $A$. Use §1 separately at every reserved part to choose a pair satisfying (2), taking the list with product $D$ when its literal is true and the identity list otherwise. Each compiled row remains selected by a single literal or constant. This costs only polynomial advice. The two instantiations of a part may differ in many positions.

## 3. One tuple for every source input

Fix a reference source input of this length, for instance all zeros. Choose a tuple uniformly from the candidates of LOG §3. Discard the tuple if the reference launch lies within $nM/B$ of either endpoint of its interval. The loss tends to zero. In detail, with prefix, tail and interval fixed, varying the launch trits over **all** $3^K$ choices gives the evenly spaced binary lifts in the interval with spacing $2^{n-b}$. At least $n^{-C}3^K$ of them use good trits. The discarded fraction among the good ones is at most
$$
                    n^C(2n/B+2/3^K)=o(1).
$$
For any remaining tuple the signed changes in (2) sum to an ordinary integer of magnitude less than $nM/B$. Thus no wrap occurs in (3) relative to the reference, and **all the launches are congruent modulo $3^J$**. They all meet the restricted preference test through count $q+K$ by construction.

For delays $b/3<u\le J$, the exceptional *lists of residue classes* in LOG (5) can be used identically for all launches. To be explicit, list every $e$ with $-1\le\lambda e-u\le1$, all binary launch residues for the partner's first $u$ departures with count at least $pu-2$, and all integers $c'$ satisfying
$$
       |c'|\le 20n2^u,\qquad c'\equiv -3^e W\pmod {2^u}.
$$
Here $W\bmod 2^u$ is the partner residue being listed. Include the class $2^uX\equiv c'\pmod{3^e}$. The estimates of LOG §3 show this covers every actual last-entrance partner in the delay range for large $n$, and the cardinality in (5) still holds. We have $e\le J$ for large $J$. By LOG §4, the fraction of tuples for which the reference launch hits *any* listed class is $o(1)$. Excluding these tuples excludes every such partner for **every** source input. This argument uses the bound on whole listed classes, not a transfer of actual mergers from one orbit to another.

For $J<u\le\lfloor\delta n/200\rfloor$ the bound after (5) and LOG §4b is $n^{O(1)}2^{-.009u}$ for each source input and delay, since $J>300b$ eventually. The sum over all $2^N$ source inputs tends to zero. The longer delays and the first visit below $X/2$ cost exponentially little in $n$ by LOG §5, again permitting that union. The shorter delays $u\le b/3$ are impossible by the restricted preference test. Thus one tuple works on every input of length $N$. Using (3) and the threshold arithmetic in DIP §5 gives the asserted single reduction.

## 4. Boundaries

The input-specific contribution lists are selected by *literal*, using tables fixed for the whole source length. The existence argument uses randomized communication only to prove that suitable pairs of tables exist. The resulting advice and reduction are deterministic. The theorem neither certifies the advice efficiently nor proves the full Collatz conjecture. The query lower bound comes separately from LOG. In particular a linear lower bound on a general-purpose sequential computation cannot be inferred by applying the collision lemma to its own output.

**Finite check.** Run `python3 -B critical/check_shared.py` from the packet root. At dimension two, with three buckets and modulus 27 for the listed trits, the 14,957-step physical inner-product programs selected by $(00,00)$ and $(01,01)$ have opposite products and the same bucket and trits. The script tests all 16 pairs by direct iteration using launch contributions formed by addition. These are small scales for the collision only. No ancestor condition or common tuple is tested by this computation.
