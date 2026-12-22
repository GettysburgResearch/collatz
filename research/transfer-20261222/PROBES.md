# Five projections for a parity, two more per level for the count

**PROPOSED, elementary.** The map is $T(2a)=a,\ T(2a+1)=3a+2$. Write $Q_t(x)$ for the number of odd departures before t. An oracle call supplies just $F_n(X)=T^n X\bmod2$ on an **ordinary positive n-bit integer**. All calls below can have that same length n. Each input digit of a call is a constant or a copy of one digit of the original x. There is no arithmetic preprocessing, modular division or iterative choice of queries.

* For **any** $0\le t\le n-3$, five calls and one extra input digit suffice to compute $T^t x\bmod2$ on arbitrary positive x. The five answers use one fixed truth table.
* More generally for $3\le l\le n-t$, exactly $2l$ specified calls recover
$$
        Q_t(x)\bmod 2^{l-1},
           \qquad T^t(x\bmod 2^t)\bmod 2^{l+1}.                 \tag{1}
$$
  Here $T(0)=0$ for the auxiliary computation. The input to every actual query is positive. When $2^{l-1}>t$, this gives the **exact** count. In particular one may take $l=O(\log(t+2))$. Postprocessing for (1) is deterministic logspace-uniform $\mathrm{AC}^0$ for such l.
* For any polynomial horizon one parallel batch therefore recovers the full departure word and every prefix count, with only projections before the calls and $\mathrm{AC}^0$ postprocessing. The formula for the full integer states uses standard threshold arithmetic, as in [PR 249, Equivalence §4][E]. The reduction for the departure word at all times works already with five queries per date, plus a common padding allowance of three bits.

The starting idea is the decoder of [Decode](constraints/DECODE.md). The key difference is to probe **different lengths of the residual time**, with the same external deadline. This removes the need for a full period of translations or inversion of an odd slope. It also reduces the number of responses to the information bound for the unrestricted affine parameters in (1). The earlier [six-step wrapper][W] for obtaining a parity uses a single launch with arithmetic preprocessing. Here we study the complexity of the encoding, not just the number of launches. We have no simulation of arbitrary polynomial-size circuits by ordinary Collatz.

## 1. Concrete launches

Put $a=x\bmod 2^t$. At level j choose an integer v of exactly j bits. Ask for $F_n$ at
$$
                  X=2^{n-t-j}(a+2^t v).
$$
The first $n-t-j$ halvings are forced. Then the low t bits control t steps and the high input has slope $3^{Q_t(x)}$. The result is
$$
 B_{j,v}=\left[T^j(z+3^q v)\bmod2\right],
       \qquad z=T^t a,\quad q=Q_t(x).
$$
This only needs the residue of the affine argument modulo $2^{j+1}$. Adding $2^j$ to that argument always flips the bit because the first j departures are unchanged and the accumulated slope is odd.

Use the following probes in increasing level and listed order.

| j | v |
|---|---|
| 1 | 1 |
| 2 | 2, 3 |
| 3 | 4, 5, 6 |
| Each $4\le j\le l$ | $2^{j-1}$ and $2^{j-1}+1$ |

At levels through three these six bits are a permutation of the 64 possibilities $(z\bmod16,q\bmod4)$. Here is the entire table in hex, with the first answer the least significant bit. Rows are z in ascending order from 0, columns q in ascending order within each group of four. [probes.py](probes.py) regenerates it.

~~~text
00 3f 10 2f     05 0a 15 1a     23 08 33 18     34 1f 24 0f
1e 01 0e 11     2b 04 3b 14     35 2e 25 3e     3a 21 2a 31
38 07 28 17     3d 32 2d 22     1b 30 0b 20     0c 27 1c 37
26 39 36 29     13 3c 03 2c     0d 16 1d 06     02 19 12 09
~~~

**Five calls for parity alone.** Omit $(j,v)=(3,5)$. Replacing q by $q+2$ leaves all five remaining bits unchanged, since $3^{q+2}-3^q$ has valuation three and the two remaining level-three multipliers are even. Thus each reduced signature has at least two preimages among the 64 cases. It has at most two by the six-bit bijection. Consequently five bits recover the entire pair $(z\bmod16,q\bmod2)$. This also determines the actual state modulo four using two further input digits. Among these seven available probes through level three, the five indicated are the unique subset of size five determining even just the parity of z for arbitrary abstract parameters, by the exhaustive check in [probes.py](probes.py). There is no claim of optimality outside this family.

At level $j\ge4$ suppose z is known modulo $2^j$ and q modulo $2^{j-2}$. Lifting the former by $b2^j$ and the latter by $c2^{j-2}$, for bits b,c, changes the affine argument by
$$
                    2^j(b+cv)\pmod {2^{j+1}} .
$$
Indeed $3^{2^{j-2}}\equiv1+2^j\bmod2^{j+1}$ by repeated squaring starting from $3^4=81$. Thus relative to the low representatives the two new answers change by b and $b\oplus c$. Both bits are recovered. Induction proves (1), including bijectivity of the $2l$ outputs on the abstract $2^{2l}$ pairs. This last observation does not assert that every such pair is realized for a fixed t.

The bit $T^t x\bmod 2$ is just the recovered bottom bit of z XOR bit t of x. More generally the full state modulo $2^{l+1}$ is $z+3^q\lfloor x/2^t\rfloor$ at that precision. At logarithmic l enumerate the polynomially many possible query-answer strings and use an OR of exact matches for each desired output bit. A logspace generator can enumerate (1) and simulate every probe on $O(l)$ bits to generate these matches. The full state at this small modulus can similarly be tabulated on also reading $l+1$ further input bits. For an entire trajectory use one copy per date with fixed common n large enough. This proves the uniformity asserted above for any logspace-computable polynomially bounded horizon.

## 2. A shorter path to the parity circuit lower bound

One can now remove even the quarter-covering step of [Decode](constraints/DECODE.md). Let
$$
 l=\max(25,\,\lceil\log_2(n+1)\rceil+2),\quad
 t=n-l,\quad m=\lfloor n/4\rfloor,\quad p=t-m,\quad q_0=\lfloor m/2\rfloor .
$$
For any $m\le r<2m$ choose a p-bit residue A with r odd departures, and set $x=A+2^p y$ on $J=m+25$ bits of y, without requiring x itself to be n-bit. Apply §1 to read $Q_t(x)$ and $T^t x\bmod 2^{25}$. Take the difference of the indicators of residues 0 and $2^{24}$, both requiring $Q_t(x)=r+q_0$. The residue used in the last m steps is $z=T^p A+3^r y$. The same calculation as [Decode §3](constraints/DECODE.md) gives
$$
 \left|\widehat G(3^{r+q_0})\right|\gg m^{-1/2}
$$
for this signed observable G of y. The only extra term in the phase is the constant $3^{q_0}T^p A/2^J$, of no effect on the magnitude. The 24 forced even departures in that calculation make the residual phase error small. The choice of r by [Rows](ROWS.md) and the randomized-polynomial contradiction of Decode §4 then apply verbatim. This proves the same lower bounds for the original n-bit parity function, using only $O(\log n)$ projected calls to it.

Run **python3 -B probes.py**. It exhausts the abstract signatures through level 8, then tests 26,624 small instances and 300 larger deterministic sample instances with the actual lifts and common deadline. There is no numerical test for the asymptotic circuit claims here.

[E]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md
[W]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CRITICAL.md
