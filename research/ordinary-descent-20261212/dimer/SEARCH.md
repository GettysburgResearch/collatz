# An exact search for the two-branch problem

**Computational result.** Every positive \(Q<2^{190}\) eventually leaves the domain of
\[
         H(4b)=3b\quad (U),\qquad H(8b+7)=9b+8\quad (V).
\]
We give source and a transcript for a finite computation on unsigned integers. The arithmetic and algorithm have a written proof below. The execution is outside Lean. This result does not verify unrestricted Collatz below this bound.

The target is [Yolcu, Aaronson and Heule, Conjecture 4.14, p. 32](https://d-nb.info/1304874818/34#page=32). A shortcut trajectory avoiding 1 and residues 5 and 7 modulo 8 enters an odd state \(6Q+1\). On this section the allowed moves are precisely \(U\) with valuation 2 or \(V\) with valuations 1,2. For example the three shortcut steps of \(V\) read
\[
    48b+43\to72b+65\to108b+98\to54b+49 .
\]
An infinite positive H path gives a shortcut trajectory that avoids 1, 5 mod 8 and 7 mod 8. Conversely an infinite such trajectory from x gives a positive infinite H path from some \(Q\le x\). [TwoBranch.lean](TwoBranch.lean) proves the two directions for sets of states closed under the relevant steps, the entrance bound, and injectivity of H. One can use the set of states on an infinite path, or iterate the unique successor in a nonempty such set. The result also rules out a nonconvergent shortcut trajectory avoiding 5 and 7 modulo 8 from every \(x<2^{190}\).

## First loss of slope

For a prefix write \(i=2\#U+3\#V,\ j=\#U+2\#V,\ s=3^j2^{-i}\).
Suppose all proper prefix slopes are at least one. The image y of x satisfies
\[
                        2^i y\le 3^j(x+i).
\]
Indeed U does not change the image divided by slope. V increases it by \(1/(9s_{\rm old})\le1/9\). If the slope has just fallen below one at \(i\le400\), the image is strictly less than x for \(x\ge 2^{16}\). The maximum, over these i and exponents with \(3^j<2^i\), of
\[
                      \left\lfloor i2^i/(2^i-3^j)\right\rfloor
\]
is 61137. For each i only the largest such j is needed. [join.py](join.py) checks the maximum and tests every smaller positive input through \(2^{16}-1\) directly. Hence a least nonterminating input below \(2^K\) would follow only prefixes with slope at least one throughout our search. A drop would give a strictly smaller nonterminating positive input.

## Encoding the two halves

An admissible finite word labels exactly the starts and ends
\[
                     r+2^i t\longmapsto d+3^j t,\qquad t\ge0,
                 \quad 0\le r<2^i,\quad 0\le d<3^j .
\]
Start with \(r=d=i=j=0\). To append a letter, put \(a=3^j\). For U choose \(0\le z<4\) with \(d+az=0\bmod 4\), and for V choose \(0\le z<8\) with \(d+az=7\bmod 8\). The choice is unique since a is odd and its own inverse modulo 8. Substitute \(t=z+4t'\) or \(z+8t'\), replace r by \(r+2^iz\), and d by \(H(d+az)\). The bounds on r and d follow immediately from \(d<a\). This constructs every extension and leaves no other parameter values.

Split after the first prefix for which either \(i\ge K\) or \(18\#U+5\#V\ge c\). The constants only choose a partition. [join.py](join.py) counts these prefixes by \((i,j)\) via the two outgoing edges, rejecting any slope drop. For each nonempty group [join.c](join.c) generates the same words and checks the count. Its extra pruning uses \(\#U=2i-3j,\ \#V=2j-i\), which cannot decrease. Within the group only d is needed. If \(i\ge K\) the only possible t is zero. We check termination from every d in this case. All retained nonempty prefixes start with V so d is positive.

Otherwise let \(R=K-i\), so \(0\le t<2^R\). Write q for the number of table bits, by default the ceiling of the binary logarithm of the group size, capped at 30. Continue from the middle integer \(y=d+at\) by all suffixes until their binary length k first reaches \(R+q\). Keep only paths with global slope at least one through every step. The **suffix alone** has the same encoding
\[
                    u+2^k v\mapsto e+3^\ell v.
\]
Thus for the two halves to match we must have
\[
                    t=(a^{-1}u-a^{-1}d)\bmod 2^k < 2^R .
\]
The table stores d in the bucket given by bits \([R,R+q)\) of \(a^{-1}d\). For a suffix inspect the bucket for \(a^{-1}u\) and its cyclic predecessor. These exhaust all matches since adding t can carry at most one into the bucket. When \(q=0\) inspect the sole bucket once. Test the full k-bit condition even when the last letter overshoots. From each exact match compute \(y=d+at\), check \(y\bmod 2^k=u\), and directly iterate from \(e+3^\ell\lfloor y/2^k\rfloor\) until exit. A width or length limit aborts the job. We never assume termination on hitting a large state. The table can include starts outside a desired subinterval, which only adds obligations.

## Integer and replay details

The driver ranges over \(16\le K\le204\), \(R+q\le116\). In the split case \(i+k\le K+q+2\le236\). The unsplit case needs \(i\le K+2\). The ternary exponent never exceeds two thirds of the binary length. In particular all comparisons in the table of powers are within its dimensions, and \(3^{199}<2^{320}\). For the suffix \(k\le118,\ \ell\le78\). Before extension \(k\le115\), so even \(8\cdot3^{76}<2^{128}\). The low-bit arithmetic calculating z, the inverse and t is intentionally modular. The inverse starts correct modulo 2 and seven Newton updates double the precision to 128 bits. For exact ordinates, \(d+at<a2^{K-i}\), and the joined terminal ordinate is below \(3^{j+\ell}2^{K-i}\). In fact, \(k\ge K-i\) implies \(y/2^k<a\), so the terminal ordinate is below \(3^{j+\ell}\le3^{157}\), and \(y<2^{217}\). Direct steps guard four spare bits. The program rejects a group that cannot use 32-bit list indices. Every match is tested, with no probabilistic fingerprint. Summary counters do not control coverage.

Compile with a C23 Clang supporting unsigned 320-bit integers and a GCC linker, then run from here with assertions enabled in Python.

~~~sh
sh build.sh
python -B join.py 136 254 > run136.txt
python -B join.py 160 295 > run160.txt
python -B join.py 180 315 > run180.txt
diff j136.txt run136.txt
diff j160.txt run160.txt
diff j180.txt run180.txt
sh par.sh
python -B join.py 190 316 > run190.txt
diff j190.txt run190.txt
~~~

[The four-worker build](par.sh) was used for the 190-bit search. The suffix tree is partitioned by the first prefix to consume at least 25 bits or reach the required suffix length, whichever happens first. Each task is assigned once by atomic fetch and increment. Workers use the same immutable table and thread-local counters. Summation and maxima after the joins give deterministic output. This build reproduced the serial transcripts byte for byte at 136 and 160 bits.

Alternatively, the following **only check the counts and transcript structure** plus the small-input and dilation checks. They do not replay the joins.

~~~sh
python -B join.py 136 254 --read j136.txt
python -B join.py 160 295 --read j160.txt
python -B join.py 180 315 --read j180.txt
python -B join.py 190 316 --read j190.txt
~~~

Rows list K, split threshold, i, j, q, prefix count, suffix count, bucket probes that inspected a stored item, direct calls, total additional steps, longest such tail, and largest exit. The final line gives the dilation maximum, totals of columns six through ten, and greatest additional length. At K = 160 the computation tested 131,501,742 prefixes and 290,740,938 suffixes in groups, making 120,587,096 direct calls. The longest additional tail had 23 steps. At K = 180 the corresponding counts were 476,896,167 prefixes, 10,402,636,241 suffixes, 4,180,256,245 direct calls and a longest additional tail of 21 steps. At K = 190 they were 511,986,191 prefixes, 78,872,304,610 suffixes, 31,832,142,107 direct calls and a longest additional tail of 23 steps. See the resulting [cycle bounds](LENGTHS.md).

## Separate elementary search

[hscan.c](hscan.c) implements a second test, without the slope cutoff or the join. It retains both r and d. When \(3^j<2^i\) and \(d<r\) it has strict descent for the entire progression. At \(i\ge K\) it tests the one possible start r if positive and in range, continuing until exit or descent. Induction on the least failure again proves coverage. With \(K\le165\), the 192-bit width suffices since \(3^j\le 3^{2(K+2)/3}\) and the construction needs at most four extra bits. Direct steps again have a width guard. Run e.g. `./hscan 102`. The small search shares the branch formulas but uses a different stopping argument.

[Code.lean](Code.lean) checks the progression description for every finite word, uniqueness and the terminal bound at inputs below the binary modulus, the normalized slope estimate, and descent under the explicit gap condition. The 400-index calculation, index grouping, modular bucket algorithm and search execution are outside that proof.

### Overlap of the two searches

At K = 136 the elementary DFS and the join both completed. The DFS assigns each first crossing of 36 bits to one of three workers in cyclic order, counting the shared part of the tree only once in [aggregate.py](aggregate.py). The three logs contain 130 such tasks in total. Together they give 196,506,808,942 symbolic nodes, 36,025,947,973 symbolic drops and 85,510,016,836 concrete tests. Three tests had 69 letters before descent or exit. The first of those starts is 10683124087733552803506737569890403876863. The aggregation script checks the internal node recursion, totals, and the trajectory of that witness.

~~~sh
mkdir -p run
for worker in 0 1 2
do
    ./hscan 136 36 "$worker" 3 > "run/scan136-$worker.txt"
    diff "scan136-$worker.txt" "run/scan136-$worker.txt"
done
python -B aggregate.py run
~~~

The saved transcripts can be checked without repeating the DFS by running the aggregation script without arguments in this directory. That lighter check does not test all the progressions.
