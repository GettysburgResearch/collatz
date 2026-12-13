# A first 00 or 010 in the physical shortcut parities

**PROPOSED, with a finite computation.** The two increasing rules of
[the three-fifths section](../ladder/GRAPH.md) are
\[
      A(2v)=3v,\qquad B(8v+7)=9v+8 .
\]
Write \(L(u)\) for the sum of the costs 1 for A and 3 for B before
leaving the domain, or infinity if this never happens. The computation
gives an exact maximum.

| K | \(\max_{1\le u\le 2^K} L(u)\) | One maximizing u | Transcript |
| --- | --- | --- | --- |
| 67 | 149 | 112280107909113686471 | [growth67.txt](growth67.txt) |
| 80 | 174 | 260480571520609270144063 | [growth80.txt](growth80.txt) |
| 86 | 196 | 29254970568851687660263687 | [growth86.txt](growth86.txt) |

For each row with maximum L **every positive** \(x<2^{K+2}\)
has 00 or 010 **starting** at some shortcut date at most \(L+4\),
with the initial date zero. At K equal to 80 this gives date 178,
sharpened to the **exact maximum 177** by the tie check below.
At \(x=2083844572164874161152502\), the first mark is 010 beginning
at date 177. One even step brings it to the 80-bit row's example on
the section, which takes 84 moves A and 30 moves B before failure.
At K equal to 86 the tie check gives an **exact maximum of 199**
for \(x<2^{88}\), attained with the first mark 00 at
\(x=234039764550813501282109494\).
These results bound a single run of increasing edges.
They leave open arbitrary starts and infinitely many alternating
increases and decreases. The map here differs from the map
\(4v\mapsto3v,\ 8v+7\mapsto9v+8\) of
[PR 231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/dimer/SEARCH.md).
The search adapts that note's prefix and suffix join to this expanding
case, with no slope test. The old cutoff cannot simply be transferred.

## 1. Physical meaning

Use \(T(2v)=v,\ T(2v+1)=3v+2\). At \(x=4u-1\) the first two
departures are odd. For u even, one step brings us to
\(4A(u)-1\). For \(u=8v+7\) we have
\[
      32v+27\to48v+41\to72v+62\to36v+31=4B(u)-1.
\]
In either case no marked word begins during the edge. At failure,
\(u\equiv1,3,5\bmod8\). The third departure is at \(9u-1\),
an even number followed by at most one odd departure before an even one.
Thus the **first** mark from \(4u-1\) begins at \(L(u)+2\).
Conversely, if any mark occurs, this increasing path is finite.

For arbitrary positive x, unless a mark begins at date zero or one,
two consecutive odds start within two dates, hence at some \(4u-1\).
The possible u are \((x+1)/4, (x+2)/8, (3x+5)/16\), according to
the first two parities 11, 01, 10. In particular \(u\le 2^K\)
when \(x<2^{K+2}\). [Growth.lean](Growth.lean) checks the exact
location, both directions of the infinite-path equivalence on the
section, the entrance and the transfer of a finite cutoff.

### All maximizers at K equal to 80

A repeat of the C join with one worker logged **every** exit at
cost at least 174 in [ties80.txt](ties80.txt). The maximum length
before the direct tail is only 108, including the possible overshoot,
so every maximizer must reach the tail. The short lookup may now
skip a case only at length strictly less than 174. Both exits
can be inverted uniquely through the full length, since an A output
is zero modulo 3 and a B output is 8 modulo 9. This gives exactly
\[
      u=260480571520609270144063,\qquad
      u=847434199170829174735420.
\]
Both are 1 modulo 3. To attain date 178 would require two initial
steps and \(L(u)=174\). The two-step entrance requires
\(3x+5=16u\), hence \(u=2\bmod 3\). This rules it out. The
one-step entrance from \(8u-2\) for the smaller u gives 177.

For the repeat, [check_ties.py](check_ties.py) inserts exactly the
extra pruning condition and an exit print into the C source.
From this directory the commands are

~~~sh
python3 -B check_ties.py --source > /tmp/ties.c
clang -std=c23 -O3 -Wall -Wextra -Werror -isystem "$(gcc -print-file-name=include)" -c /tmp/ties.c -o /tmp/ties.o
gcc -pthread /tmp/ties.o -o /tmp/ties
/tmp/ties 80 51 0 1 > /tmp/run80.txt 2> /tmp/ties80.txt
cmp /tmp/run80.txt growth80.txt
cmp /tmp/ties80.txt ties80.txt
python3 -B check_ties.py
~~~

The last command by itself checks the recorded maxima and the
witness. Completeness relies on the full C join. This is a second
execution of the same algorithm with modified output and pruning.

### The 86-bit row

The full two-thread join counted 174,899,601,358 suffix
addresses and 73,920,779,479 positive joins. The only group
whose recorded maximum reaches 196 is \((p,q)=(51,40)\).
Here we repeated just that entire group, logging every exit of
cost at least 196 in [ties86.txt](ties86.txt). In this group
the cost through the join is at most \(51+61+2=114\).
The short-tail lookup can skip at most 13 more units of cost.
It therefore cannot prune a maximizer, even with the original
nonstrict comparison.

The repeat gives the single maximizing u in the table.
The two-step entrance is again impossible because that u is
1 modulo 3. The value
\(x=234039764550813501282109494=8u-2<2^{88}\) gives
a one-step entrance, then 79 moves A and 39 moves B.
The **first** mark is 00 beginning at date **199**.
Thus 199 is the exact maximum first date below \(2^{88}\).

[check_ties86.py](check_ties86.py) selects every maximal group
from the full transcript. It inserts the group filter and exit
logging into the C join and replaces the final full-run count
assertion by a check of the maximum. The commands below use Bash.
The displayed row comparison retains the original two-worker order.

~~~sh
python3 -B check_ties86.py --source > /tmp/ties86.c
clang -std=c23 -O3 -Wall -Wextra -Werror -isystem "$(gcc -print-file-name=include)" -c /tmp/ties86.c -o /tmp/ties86.o
gcc -pthread /tmp/ties86.o -o /tmp/ties86
/tmp/ties86 86 51 0 2 > /tmp/repeat86.txt 2> /tmp/ties86.txt
python3 -B check_ties86.py --rows | diff - <(sed '1d;$d' /tmp/repeat86.txt)
cmp /tmp/ties86.txt ties86.txt
python3 -B check_ties86.py
~~~

The last command checks the recorded exits and the witness.
Completeness uses the full join and the restricted repeat.

### Second complete run with a different split

We repeated the whole search with P reduced from 51 to 50,
the extra parameter changed from 0 to −1, strict inequality
in short-tail pruning, and exit logging in **all** groups.
The [second transcript](growth86_alt.txt) covers 51 groups.
It has 133,008,271,124 suffix addresses and 125,223,737,667
positive joins, with a maximum cost through the join of 112.
There is [one logged exit](ties86_alt.txt). Its value, the
inverted start and the maximum all agree with the original run.
This changes the division of work and the search counts. The
two runs share the join algorithm and its implementation, so
an error common to both is still possible.

[check_repeat86.py](check_repeat86.py) compares the records and
generates the C source for the second run. Its ordinary check
reads the archived transcripts and reconstructs the maxima.
To repeat the computation, run from this directory

~~~sh
python3 -B check_repeat86.py --source > /tmp/repeatall86.c
clang -std=c23 -O3 -Wall -Wextra -Werror -isystem "$(gcc -print-file-name=include)" -c /tmp/repeatall86.c -o /tmp/repeatall86.o
gcc -pthread /tmp/repeatall86.o -o /tmp/repeatall86
/tmp/repeatall86 86 50 -1 2 > /tmp/alt86.txt 2> /tmp/altties86.txt
cmp /tmp/alt86.txt growth86_alt.txt
cmp /tmp/altties86.txt ties86_alt.txt
python3 -B check_repeat86.py
~~~

## 2. A pair of sparse sets

Here is a separate consequence with **no finite input**. Let \(I_K\)
be the positive integers below \(2^K\) having a forward path of
binary cost at least K. Let \(J_K\) be those in the same range with a
past path of ternary cost at least \(\lceil K/\log_2 3\rceil\).
A has ternary cost 1 and B has ternary cost 2. For **any** function F
defined on integer pairs, the total number of values
\[
           F(x,y),\quad x\in I_K,\quad y\in J_K
\]
is \(O(2^{2555K/2581})\), with \(2555/2581<0.99\).
For example fewer than a vanishing fraction of the integral
translations up to \(2^K\) can link the two sets. On an infinite
positive path, every sufficiently late state belongs to both sets
at its own binary length. Indeed after binary and ternary costs p,q
the state is at most \((u_0+1)3^q/2^p\) by the carry estimate below.
The sets can also be used for two late states in a common height range.

To see the bound, count prefixes at first crossing of K. They are
counted by \(N(K)=N(K-1)+N(K-3)\), with \(N(k)=1\) for
\(k\le0\). Each admits at most one start in the interval by (1)
below. For past words use the first crossing in reverse order,
giving \(M(l)=M(l-1)+M(l-2)\) and at most one endpoint per word.
The growth factors are at most \(14656/10000\) and \(16181/10000\),
respectively, by substitution. Raising these rational bounds to
powers 29 and 89 gives less than \(2^{16}\) and \(3^{39}\),
respectively, so the exponent is \(16/29+39/89\). The exact
exponents sum to about 0.989481. This product estimate gives no
exclusion at a specified translation, especially at zero.

## 3. Arithmetic coverage

The word W with binary and ternary costs p and q acts by
\(2^p y=3^q x+C_W\), with \(0\le C_W\le3^q-2^p\).
An integral pair satisfying this equation follows all the branches.
For instance at an initial B the equation implies
\(8\mid3^{q-2}(9x+1)\), giving the required residue. Every word has
one progression of nonnegative pairs
\[
             r+2^p t \longmapsto d+3^q t,\qquad
    0\le r<2^p,\quad0\le d<3^q,\quad t\ge0 .                 \tag{1}
\]
For existence choose r to solve the equation modulo \(2^p\).
All the assertions in this paragraph, including existence, are in
[GrowthCode.lean](GrowthCode.lean).

For the empty word start with \(r=d=0\) and \(a=3^q=1\).
To append A, choose \(z=d\bmod2\). The next pair of representatives
is \(r+2^p z, 3(d+az)/2\). To append B choose
\(z=-a(d+1)\bmod8\), using \(a^2\equiv1\bmod8\). The new pair is
\(r+2^p z,9(d+1+az)/8-1\). These follow by substituting
\(t=z+2t'\) or \(t=z+8t'\) in (1).

We search starts \(0\le x<2^K\) in the **u coordinate**. At the
omitted endpoint \(2^K\), K moves A reach \(3^K\), which is
1 or 3 modulo 8 and fails. We split after the first crossing of
binary cost P. Group by p and q. For p equal to P there is no final
letter condition. For P+1 and P+2 a final B is necessary and sufficient.
The group stores the values d alone. Put \(R=K-p\), so \(0\le t<2^R\).

Continue from the middle \(y=d+at\) through every suffix whose
binary cost k first reaches the target \(k_0\ge R\) for this group.
Write its progression as \(u+2^k j\mapsto e+3^l j\).
The exact test to join them is
\[
        t=a^{-1}(u-d)\bmod2^k < 2^R.
\]
On success the terminal value is \(e+3^l\lfloor y/2^k\rfloor\).
For \(b\le k_0-R\), store d by bits \([R,R+b)\) of \(a^{-1}d\).
For each suffix inspect that bucket for \(a^{-1}u\) and its
cyclic predecessor, just once if there is only one bucket. Adding
t can carry at most one into these bits. Every probe still tests
the entire residue through bit \(k-1\).
`GrowthCode.join`, `probe` and `bucket` check the progression join,
inverse change and the two-bucket implication.

Every positive joined endpoint is followed to failure. Zero occurs
only for the all-A word at zero and is discarded. Any path that fails
before reaching a join has cost below the maximum of \(p+k_0+2\)
over all groups. The recorded winner exceeds that maximum, so the
length comparison includes paths that did not reach the join.

## 4. Machine details and replay

[growth.c](growth.c) uses two passes over each prefix group to
create contiguous buckets. When running two threads on a large suffix
tree, the first handles AA and the second handles AB and B, the latter
with respective initial progressions \((10,17,4,3)\) and
\((7,8,3,2)\) in order \((r,d,p,q)\). The table is read-only during
these passes through suffixes and counters are private until the join.
Probes are batched to prefetch the table. A low 16-bit lookup resolves
failure while the next step begins at cost below 14. Each A or B needs
only the next one or three bits since the affine numerator is odd.
Longer tails and possible new winners are followed in full.
The program recovers the winning root from its endpoint using the
disjoint images 0 modulo 3 and 8 modulo 9, then follows it forward
again.

For the recorded runs \(K\le90,\ p\le53,\ k\le63\).
Prefix powers and images are below \(3^{54}<2^{86}\). Suffix powers
and images are below \(3^{64}<2^{102}\). Intermediate computations
of representatives in 128 bits therefore fit. Also
\(y<3^q2^{K-p}\le 3^p2^{90-p}<2^{122}\), and
\(y/2^k<3^q\). Thus the joined endpoint is below
\(3^{q+l}\le3^{116}<2^{184}\). The 256-bit direct loop checks
four spare bits before multiplying. Low-word arithmetic for z,
the inverse, probes and the 16-bit test is deliberately unsigned
modular arithmetic. Binomials through row 55 and the suffix counts
through cost 69 fit in 64 bits. A prefix group is guarded at
45 million entries for 32-bit indices. Summary counts never govern
branching.

Rows list p, q, b, target, prefix count, suffix count, positive
matches, zero matches, sum of additional costs, maximum additional
cost, largest total joined cost, its starting u and its terminal
u. The total line starts with the bound \(\max(p+k_0+2)\) and
aggregates the final nine fields. With Clang 23 and GCC on Linux,
from this directory run

~~~sh
clang -std=c23 -O3 -Wall -Wextra -Werror -isystem "$(gcc -print-file-name=include)" -c growth.c -o /tmp/growth.o
gcc -pthread /tmp/growth.o -o /tmp/growth
/tmp/growth 67 46 0 2 | diff - growth67.txt
/tmp/growth 80 51 0 2 | diff - growth80.txt
/tmp/growth 86 51 0 2 | diff - growth86.txt
python -B check_growth.py /tmp/growth
lean -DwarningAsError=true Growth.lean
lean -DwarningAsError=true GrowthCode.lean
~~~

[check_growth.py](check_growth.py) independently checks the group
and suffix counts, arithmetic of the summaries, every group winner,
its first mark and the extra endpoint. With the executable argument
it also compares three splits with direct searches at 16, 18 and
20 bits. It does not reconstruct the large match counts. Regenerate
the C transcript to repeat that part. The search and this Python
check are outside the Lean proofs.
