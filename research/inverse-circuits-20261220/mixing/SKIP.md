# Skipping long excursions with an error smaller than every inverse power

**PROPOSED.** This strengthens the error bound in [Decoder](DECODER.md) at the price of polylogarithmic circuit depth. Two observations matter. An accepted guess can give the wrong state at its *starting* cut, but after a short test it gives the **exact** state. Also, under the survival measure, there are usually very few visits to low score, even if the low band is polylogarithmically wide. This lets us restart the computation from an exact state after each test. We never enumerate an exponentially wide interval of guesses.

## 1. Claim

Use $T(2v)=v,\ T(2v+1)=3v+2$ and the notation of [Decoder](DECODER.md). A single family of polynomial-size, polylogarithmic-depth Boolean circuits returns $(Q_n(X),T^nX)$ exactly with error $O_D(n^{-D})$ for **every fixed D**, for X uniform on $G_n$. The same holds on the minimum-count part and on the n-bit last-step experiment of Decoder §6 with horizon $n-1$. In particular this gives that accuracy for the remaining first-descent decision on a balanced promise. It also applies on any subset occupying at least an inverse polynomial fraction of $G_n$, including $A_n$ with the input cited in [Ancestors](ANCESTORS.md). Here all input bits used by the circuit are the binary digits of X.

There is a deterministic polylogarithmic-workspace implementation with read-only input and streamed output. One can use logspace-uniform circuit generation by forming the integer powers in the circuit. We do not claim a logarithmic-space bound, or correct certification of survival on arbitrary inputs. The error is relative to the exponentially small population in the claim. This note concerns the full binary horizon and needs no small-cell mixing estimates. For earlier work on the ordinary, overwhelmingly descending population see [PR 248, Records][re].

## 2. Algorithm

Use $b=\lceil\log_2(n+2)\rceil$, $L=b^9$, $H=4L$ and $U=H+2L$. For the finite range where the bounds below exceed n one may simply simulate. Maintain the current date i, count $Q_i$ and integer $x_i$, initially $0,0,X$. We intend these to be exact. Set $S_i=\lambda Q_i-i$, $\lambda=\log_2 3$.

1. If $n-i\le L$, simulate to the end and output the answer.
2. If $S_i\le H$, do one exact step and repeat.
3. Otherwise try in parallel all dates $i<j\le n-L$. For a date j take the unique a with $0\le a\le j$ and
$$
                           H-1<\lambda a-j\le H
$$
if there is one. Require $a\ge Q_i$. Put
$$
                      V=3^{a-Q_i}2^{i-j}x_i .
$$
For every integer $v\in[V,V+n]$, run L steps from v and accept if all its relative prefix scores have magnitude at most $2\lceil L^{2/3}\rceil$. Take an accepted trial of **least** j, breaking ties arbitrarily. If its L-step odd count is k, update
$$
                        (i,Q_i,x_i)\gets(j+L,a+k,T^L v).
$$
If no trial accepts, report failure. Repeat with the updated data.

Cap the number of rounds at $10b^{25}$, reporting failure if necessary. This cutoff is fixed, independent of D. As usual the answer may be wrong on the exceptional set.

## 3. Why the update is trustworthy

We first work under the independent parity law with bias $p=1/\lambda$. Only events of probability smaller than every inverse power are discarded, until §4 conditions on positivity. Require that every length-L segment within the n departures has all relative prefix scores at most $L^{2/3}$ in magnitude, by the centered walk tail and a union bound. In the following deterministic argument we also suppose $S_n<H/2$.

Suppose step 3 is reached with correct data. Let $j_*$ be the first date after i with $S_{j_*}\le H$. Then $j_*\le n-L$ since downward steps have size one. Its count satisfies the band test. With true state $t=T^j X$ and true $g=Q_j-a$, for any trial at $j\le j_*$ one has $g\ge0$ and
$$
       0\le t/3^g-V
           =\frac{1}{3}\sum_{u=i}^{j-1}w_u 2^{\lambda a-j-S_u}
           \le n/3 .                                              \tag{1}
$$
This is the whole advantage of starting the skip **above** H. At the actual crossing $g=0$, so the actual state is tried and accepts. At any earlier accepting date, or the actual crossing, every tested integer v satisfies
$$
            t=3^g v+c,\quad |c|\le 2n3^g,\quad c\equiv t\bmod3^g.
$$
The prefix through j determines the residue by $g\le Q_j$. Therefore at most $4n+1$ possible offsets c need be charged at each j, independent of the previous algorithmic choices. These are only a list for the proof.

Compare t and v on their next L steps as in Decoder §4. Write $d_u$ for the exponent gap, initially g. If a trial accepts and the true segment is typical then
$$
                      |d_L-g|\le C L^{2/3}.                        \tag{2}
$$
This time the conclusion must hold even when g is big. We verify it directly.

* At any nonzero gap the number of consecutive agreements is at most $b^2$ except with probability smaller than every inverse power of n. Indeed $|d|\le 2n$ and the valuation cost is $O(\log n)$, so the conditional tail at that length is at most $p^{b^2-O(\log n)}$. Sum over all possible starts of a run.
* The unrestricted queue of jump signs visits zero at most $b^2$ times except at probability $O(\exp(-c_0 b^2))$, by the return bound in Decoder. For $g>b^2$ we may instead exclude **any** visit to zero at cost at most $((1-p)/p)^{b^2}$. For $g\le b^2$ the starting offset has $\log_2(1+|c|)=O(b^2+\log n)$. On the two typical prefixes, at zero gap without an affine meeting, the absolute current offset is a positive integer with logarithm $O(b^2+L^{2/3}+\log n)$ by the formula in Decoder §4. Thus all visits to zero before meeting use $O(b^2(b^2+L^{2/3}+\log n))=o(L)$ dates. The integer statement is used only on actual candidate pairs.
* If there is no affine meeting by L there must therefore be at least $c_1 L/b^2$ jumps. Except at cost $O(L\exp(-c_2 L/b^2))$ the positively biased jump queue has net gain at least $c_3 L/b^2$ at **every** such total through L. This contradicts (2), since $L/b^2=b^7$ and $L^{2/3}=b^6$.

For fixed j, g and the list of c are specified from the prefix through j. All probability bounds use fresh tilted letters after that prefix and concern the existence of an accepted nonmeeting with typical first arm. We can sum over all j and all advertised c, even if the algorithm selected the date using later data. Thus with superpolynomial accuracy every selected trial has an affine meeting **by the end of its test**. This gives the true count and true state at $j+L$. Its true score is at most $H+2\lceil L^{2/3}\rceil\le U$. A skip cannot conceal a visit to score zero or below on this good set: up to j the true score is above $H-1$, and through the test it is above $H-1-L$. The algorithm does not need this last fact for endpoint recovery.

## 4. Charging the rounds

On positive words with the counting law, the events excluded under the tilted law cost only an extra $O(n^{3/2})$ factor, and $S_n\ge H/2$ has superpolynomially small probability by the endpoint weight in Growth §2. We bound the total number of dates at heights in $[0,U]$.

For a centered bounded walk started at any $u\in[0,U]$ and killed on going below zero, (4) of [Growth](GROWTH.md) bounds its expected number of visits to $[0,U]$, including date zero, by
$$
   \sum_{l\ge0}\sum_{v=0}^{\lceil U\rceil}
      C(1+u)(1+v)(1+l)^{-3/2}\le C'(1+U)^3 .
$$
A sharper estimate sufficient for the chosen cap uses the minimum with one **after summing over v**. Sum one through $(1+U)^2$, then $O((1+U)^3(1+l)^{-3/2})$ thereafter. This gives $O((1+U)^2)$ uniformly in u. Markov's inequality and restart at successive visit counts of $\lceil C''(1+U)^2\rceil$ for a large fixed $C''$ give a geometric tail for their number of groups. Indeed the chance of seeing another whole group before killing is at most $1/2$ from any visit. Thus more than $b^{25}$ visits cost $\exp(-\Omega(b^7))$ under the tilted law and remain negligible after the polynomial conditioning loss.

Every one-step round starts at such a visit and every skip round ends at one. Dates strictly increase. There is at most one terminal round, proving the claimed cap. The same polynomial conditioning loss is valid at the minimum count. Finally pass to actual growth by the small-start bound in Growth §2, or use the true top bit as in Decoder §6.

## 5. Complexity

Each round uses a polynomial number of candidates. Compute the powers of three up to the needed exponent, the exact dyadic shifts and ceilings, and compare scores by integer powers. The L steps from a trial take polylogarithmic depth by direct simulation. Select the earliest acceptance in parallel by a tree reduction, keeping the count and all output digits. Inputs, powers and products have $O(n)$ bits on intended paths. To make a total circuit one may reject an invalid count or an intermediate state exceeding $2^{4n+10}$, which never rejects the true path or necessary trials (each shortcut at most doubles, and for $j\le j_*$ use (1)). A larger constant times n bits suffices for all scratch products before checking this cutoff.

Use ordinary binary adders and schoolbook multiplication with a balanced tree of adders, and balanced products of at most n small factors, all of polynomial size and polylogarithmic depth. The wiring (including tests of the finitely ranged counts, dates, dynamic exponents by selection, and padding for the powers of b) is generable with logarithmic-space counters. Unroll the polynomial-in-b round cap. This gives logspace-uniform NC. Depth-first evaluation of a bounded-fan-in version with gate labels on a polylogarithmic stack gives the stated workspace bound without a polynomial time claim for that particular implementation.

**Scope of failure.** The proof uses the tilted distribution to rule out spurious accepted candidates. An individual long-lived trajectory can exhibit atypical local parity comparisons, too many low visits or a high final score. None of these is excluded on every start. A reduction to a rare set may put its entire image in the exceptional fraction.

[re]: https://github.com/GettysburgResearch/collatz/blob/a6fca0b2df6d709db8c99ffba6b8390f9540dd6c/research/complexity-20261220/space/RECORDS.md

## 6. Transfer of the skip guarantee to a short linear extension

For every D and sufficiently small $\delta_D>0$ the same circuit's error is $O_D(n^{-D})$ even **within each** leading cell with $b_0\le\delta_D n$ prescribed bits among $G_n$. This includes surviving n dates on inputs of at most $n-b_0$ bits. The circuit is given a zero-padded ordinary input. This addition uses [Growth (3)](GROWTH.md). For the further restriction to the least-ancestor population use the proportional lower bound and the transfer in [Ancestors](ANCESTORS.md).

To check the error term, bound each discarded event separately by an event readable outside the orientations of a whole fixed interior band. There is no requirement that the same band work for all events. Use Growth (3) with a power larger than $D+5$, and then sum polynomially many errors. The endpoint cutoff only uses the count. For many low visits, replace every hidden pair-intermediate date by the pair start and enlarge the upper bound U by one. The expanded event requires at least half as many visits, preserving the bound in §4. Atypical length-L tests are local. For the nonmeeting exception at a candidate date $j\le 2n/3$, reserve a band between $3n/4$ and $7n/8$: everything needed in the comparison is fixed by the prefix through $j+L$. For $j>2n/3$ instead use a band between $n/4$ and $n/3$. Discard $S_j>n/20$ or fewer than $n/10$ ones between the band end and j at exponentially small cost by the binomial law and the bounded counting weight, even after the leading restriction. On what remains the advertised $0\le g=Q_j-a\le n/20$ is known and the true residue modulo $3^g$ is supplied entirely by that visible final stretch, by the affine formula. Thus the whole list of c and the initial L letters of each comparison are available. In this argument one can use a different fixed pairing interval in Growth (3), which was proved for every interior proportional band. This proves the per-cell claim. Neither the averaging over cells nor knowledge of the algorithm's earlier branch decisions is needed.
