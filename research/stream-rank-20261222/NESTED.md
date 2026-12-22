# From random suffixes to a single fixed instance

**PROPOSED.** This gives the uniformity argument for the two-record method. It uses the [two-record estimate, §5](historywork/PROBES.md) in the companion proof and the local [NAND compiler](historywork/COMPILER.md). The new point is that the short initial samples and the much longer continuation samples must be chosen at different scales. All error probabilities can refer to the construction of an entire circuit, simultaneously for all of its data inputs.

Write $T(2v)=v,\ T(2v+1)=3v+2$, and $Q_j$ for the number of odd departures at dates $0,\ldots,j-1$. The targets are

$$
 F(X)=T^{\ell(X)}(X)\bmod 2,\qquad
 G(X)=[\exists j\in[1,\ell(X)]:T^j(X)<X]
$$

on ordinary positive integers with $\ell$ their binary length.

## Statement

Fix polynomially many launches on polynomially many bits and polynomially bounded horizons. A fixed Boolean fan-in-two logarithmic-depth circuit may use any bits of the trajectories through those horizons, including the raw inputs. The desired answer is one bit. The circuit and the indexing of input bits and horizons are either fixed nonuniformly, or supplied by a logspace-uniform family.

Under the dependencies above, there is a polynomial-size **many-one** reduction to either target. With constants fixed it is nonuniform $\mathrm{TC}^0$. In the uniform setting, a deterministic logspace transducer with a **two-way read-only polynomial string of random bits** generates the constants and produces the single instance. With probability at least $1-n^{-c}$ over the string it is correct on **every** data assignment of size $n$, for any fixed $c$. Equivalently one can first sample a description of the reduction with this workspace, then evaluate the resulting fixed map on data. The construction also gives logspace-uniform randomized $\mathrm{NC}^2$ by the standard logspace simulation. No one-way random tape or deterministic logspace generation is asserted.

The fixed data map before the deadline wrapper is particularly simple. It is an affine form in the input bits modulo a fixed power of two. Indeed the wrapper for $G$ also admits this description followed by adjoining fixed bits and a fixed translation. For $F$ the last step uses a constant number of choices of representative. In particular this includes each direction between $F$ and $G$. This closure result alone does not supply a P-hard source.

## 1. Exact interface needed from the probability argument

Fix $t\ge1$ and allow all $0\le z<2^t$. Think of $z$ as the low $t$ bits of the launch. Write $W=2^t U$. The first $t$ departures of $W+z$ depend only on $z$. For later dates use records

$$
    T^j(W+z)=3^aW/2^j+d=\lfloor 3^aW/2^j\rfloor+h,\qquad a=Q_j(W+z).
$$

Here $d\ge0$, $h=\lceil d\rceil$ is integral, and both $a,h$ are unchanged by adding any multiple of $2^j$ to $W$. The unseen high part has odd slope $3^a$. All statements about finite prefixes may use arbitrarily large positive lifts.

Use $b=Ct$ for a sufficiently large absolute integer $C$. The short initial segment consists of $b-t$ independent fair bits of $U$. By [RESET §2][R] the sum of $\sqrt d$ over distinct records at $b$ has expectation $O(t)$. Briefly, at date $t$ the sum is at most $2^{O(t)}$. At common count the offsets have spacing at least one. Consequently the number of records is at most $\epsilon\sum\sqrt d+O_\epsilon(j+1)$. The expected next sum is at most $(1+\sqrt3)/(2\sqrt2)$ times the old sum plus the number of records. Choose $\epsilon$ small and iterate.

For a fixed short prefix take the entire **superset**

$$
  {\cal S}=\{(a,h):0\le a\le b,\quad 0\le h\le B\}.
$$

Each is interpreted at date $b$ by the floor convention. Any $h>B$ among true records has probability at most $O(t/\sqrt B)$ by Markov's inequality. For artificial records the real offset can be slightly negative. They still have odd slopes and any pair with counts $a,a+g$ satisfies $Y=3^g X+D$ with $D$ an ordinary integer, $\log(2+|D|)=O(b+\log(B+2))$.

Here is precisely the **two-record estimate** used. For a fixed such superset, continue by $H$ fresh fair bits. Let $A_i$ be the terminal total count of record $i$ (including its initial $a_i$). Declare the sample usable when at most two distinct pairs of terminal count and state remain. For a fixed reference $*$ set

$$
             V_i=(A_i-A_*)\,1_{\rm usable}.
$$

For fixed accuracy $\delta>0$ one may take $H$ polynomial in $b+B$ such that, uniformly in the short prefix and all $i$,

$$
             |\mathbb E V_i-(a_i-a_*)|\le\delta.                 \tag{1}
$$

Indeed $\mathbb E(A_i-A_*)=a_i-a_*$ by the fair marginal at every step. The required bound is the expected **range of counts on discarded samples**, not just the probability of discard. This is the estimate (12) of the companion proof, applied with scale at least $\max(2,b,B)$. If its exceptional event is larger than having three or more terminal records, its range bound still suffices. The estimate is applied to the polynomial superset itself and is conditional on the entire short prefix.

## 2. Nested sampling resolves the cutoff problem

Put $N\ge 2$ polynomial in the input length bounding all horizons, all launch lengths and the number of requested tables. Increase $N$ by a fixed factor when needed. Use $\delta=1/32$. For each $t$ sample $m$ independent short prefixes as above, with $m$ a sufficiently large constant times $(N+c+2)^4$. For any fixed $z$, $Q_b(W+z)-Q_t(z)$ has mean $(b-t)/2$ and range of length at most $b$. Hoeffding's inequality and a union bound over at most $N2^N$ pairs of tables and inputs give, except with probability below $N^{-c}/4$,

$$
 \left|\frac1m\sum_{r=1}^m Q_b(W_r+z)-\frac{b-t}{2}-Q_t(z)\right|\le\delta       \tag{2}
$$

simultaneously. This statement uses neither the cutoff nor conditioning. Next take $B$ polynomially large so that $Nm\,O(N/\sqrt B)<N^{-c}/4$. With this additional error budget every short prefix covers **all** of its true records.

Freeze those prefixes. Choose $H$ for (1) only now. For each frozen prefix independently generate $J$ continuations each of $H$ fair bits. Set

$$
       \widehat a_i=a_*+\frac1J\sum_{\nu=1}^J V_{i,\nu}.
$$

All $|V_i|\le b+H$. A polynomial $J$ suffices by Hoeffding and a union bound over at most $Nm(b+1)(B+1)$ records (use the maximum $b$). With conditional probability at least $1-N^{-c}/4$, for every record and every prefix the empirical means differ from their expectations by at most $\delta$. The bound is uniform for every possible list of frozen prefixes. For the actual record $i_r(z)$ of a launch at the short boundary we obtain

$$
  Q_t(z)=\operatorname{round}\left(\frac1m\sum_r\widehat a_{i_r(z)}-\frac{b-t}2\right),       \tag{3}
$$

since the error is at most $3\delta$. No access to the unknown record index is necessary. On a discarded sample or a sample with a single terminal count the contribution is zero. Otherwise a Boolean label of one of the two terminal records, multiplied by one fixed signed integer, gives $V_i$ exactly.

This order of choices matters. With independent fresh short prefixes inside each of the $J$ samples, the union bound for lost records would itself involve $J$, which grows with $H$ and hence with $B$. Here it involves only $m$. There is no test in the transducer for whether any true record escaped the superset.

## 3. Equalizing the two counts in small space

For a sample with two different counts, order them so $Y=3^g X+D$, $g>0$, for all unread common high bits. Append **new** independent fair bits until the counts tie, with the following exception. On seeing $(g,D)=(1,1)$, force the next lower-arm parities $0,1,1,0,1$ in order and stop. The successive pairs are

$$
  (2,2),\ (2,-1),\ (1,-2),\ (1,-1),\ (0,-1).
$$

To check this, the higher parity $f$ and lower parity $e$ obey $f\equiv e+D\pmod2$. Update by

$$
       g'=g+f-e,\quad D'=(3^fD+f-3^{g'}e)/2 .
$$

Every prescribed lower parity fixes a unique fresh bit. At a first tie with merger one would necessarily have had $g=1,e=1,f=0,D=1$. Hence in all cases of stopping we get two **distinct** endpoints and a common count. The preassigned labels survive this extra segment.

Before the exception this is exactly the walk to first count tie of [PROBES §3](historywork/PROBES.md), also in [PAIR][P]. Its tail through $s$ bits is $O(g/\sqrt s)$ from any conditional starting point. Truncate after a polynomial $s$ large enough for the union of all these failures to have probability below $N^{-c}/8$, allowing a further five forced steps. The number of samples and their initial gaps are already polynomially bounded before choosing $s$.

The generator does not store exponentially large offsets. Track $j,a,h$ in the floor representation, using binary arithmetic on demand as in [RECORDS][D]. For the next step compute

$$
 e=(\lfloor 3^aW/2^j\rfloor+h)\bmod 2,\qquad
 h'=\frac{3^e(\lfloor 3^a W/2^j\rfloor+h)+e}{2}
             -\lfloor 3^{a+e}W/2^{j+1}\rfloor .
$$

The reference $W$ is the shared prefix filled out with the sampled or forced bits and zeros beyond. It is sufficient to read through the next fresh bit. For the exception test the entire integer equality $Y=3X+1$ at $g=1$ can be checked bit by bit. All products, floors, differences and comparisons use the uniform iterated-arithmetic results of [Hesse, Allender and Barrington][H]. Forcing at most five bits requires a constant-length replacement plus its position.

Impose a polynomial storage cap on $|h|$. Its failure probability can be made less than $N^{-c}/8$ for the whole computation. In fact for **each** initial record on a fair continuation, with $d$ as above,

$$
 d'=(3^e d+e)/2,\qquad
 \mathbb E(\sqrt{|d'|}\mid\text{past})
        \le\frac{1+\sqrt3}{2\sqrt2}\sqrt{|d|}+1.
$$

Start with $|d|\le B+1$, apply Markov and union bound over all simulated records, samples and dates. For the tie procedure imagine the full independent continuation for each sample even beyond stopping. The actually used path is a prefix followed by at most five forced steps, which increase the bound by at most a constant factor plus a constant. This cap is applied **after** choosing all sample sizes. On any detected failure use a dummy output. Thus the algorithm is a total polynomial-time logspace transducer for every choice of its random string.

To enumerate the two records, simulate each initial member of the superset separately, retaining the first terminal pair and the first distinct second one. Testing a third distinct pair uses the same counters. Once the two are known, follow their common suffix in parallel. Reuse the same read-only random bits on every rescan. Very large endpoints passed to the next stage can be accessed by bit index. In equality checks at common count it suffices to compare $h$. To ensure positivity when making a leaf choose a sufficiently large fixed common high lift, for example by putting a one immediately beyond the used prefix. Offsets at the terminal date then give positive candidates. The extra lift has no effect on their difference.

## 4. Compilation without evaluating a hard trajectory

A retained sample is now a leaf with a known clock $k$, a known count $q$, two known candidates $y_0,y_1$ and launch

$$
                   x(z)=z+2^t u
$$

for fixed $u$. The actual label is unknown. On the simultaneous good event the promise holds for every $z$. Another $2^k v$ added to this launch changes both candidates by $3^qv$. Use the signed two-point normalization of [COMPILER §2](historywork/COMPILER.md), specifically the small-space option after the first tie. Its dummy label only serves to invoke an adjacent triple computation. This yields a clean adjacent bit, in either chosen orientation. Both candidates and all clocks are independent of the data. Constant contributions may be hardwired. An ordinary literal can equally be a clean clock-zero row with anchor $1$ and input $1-x_i$, using the finite-lift interpretation of [COMPILER §1](historywork/COMPILER.md).

Use (3) at every desired date, including $Q_0=0$ directly. Consecutive differences give the departure parities. The affine formula
$$
  2^j T^j(x)=3^{Q_j}x+
      \sum_{i<j}2^i (Q_{i+1}-Q_i)3^{Q_j-Q_{i+1}}
$$
then gives every trajectory bit. Inactive summands can set their exponent to zero. The decoding arithmetic, signed sums, rounding with a fixed rule on ties and comparisons have uniform $\mathrm{TC}^0$ circuits by [HAB][H]. Invalid intermediate counts on a bad string may be clipped to their legal ranges. Bounded fan-in logarithmic-depth circuits implement these operations by replacing each threshold with a logarithmic-depth addition and comparison. A constant number of such layers followed by the given logarithmic-depth circuit still has logarithmic depth. Unfold it to a polynomial tree by reading the bits of a root-to-node path, using the logspace indexing of the gates. Repeated references reuse precisely the same sample constants. For a horizon exceeding the input length the missing bits of $z$ are zeros.

Apply the NAND compiler [COMPILER §§3–6](historywork/COMPILER.md) to this formula, or alternatively [FOLD §§1–3][F]. For clarity on uniformity, the leaves use the listed candidates as references, not the values of the actual paths. Every schedule, normalization, gate and padding decision is a function solely of the fixed formula and sampled constants. The nonuniform map therefore has, before final wrapping, the form
$$
                 A(x)=a_0+\sum_i a_i x_i\pmod {2^L}
$$
for fixed coefficients. This follows by substituting the displayed $x(z)$ into the backward affine sum of COMPILER §1. Its denominators are powers of three, units modulo $2^L$. The sum includes a fixed terminal anchor. All constants can be recomputed by a logspace machine with random-string access using the tree scheduling and bounded-correction argument there. Composition of a fixed number of logspace stages just simulates bit queries afresh. This does not recursively store a workspace per tree level.

For $F$ use the six-step wrapper there, which chooses a representative of $A$ in a specified interval prime to three. For $G$ use the even-odd prefix, the odd run and the final halving test of that note. In its notation, $y=2(2A-1)/3\bmod M$ and $v=M+(3^{-r}(y+1)\bmod M)$, so $X=2^rv-1$. The launch is positive and has the prescribed length. Both wrappers cost uniform $\mathrm{TC}^0$ with their numerical parameters supplied, and the transducer can generate these parameters in logspace. All costs are polynomial, with no attempt to make the exponents practical.

The union of the four failure budgets plus the cap budget is at most $N^{-c}$ (two quarters in §2 before freezing, one quarter after, two eighths in §3). Fixing one good string at each length proves the nonuniform assertion. The agreement is simultaneous over all data. It need not hold simultaneously over all possible unprovided postprocessing circuits.

## What remains open

This particular argument uses no four-label normalization or three-label routing table. The first outstanding uniformity issue is deterministic generation of suitable short prefixes and continuation families, or another construction avoiding them. Standard logspace access to a reusable random string does not solve that problem. The closure theorem compiles a fixed nonadaptive list of trajectory calls with a logarithmic-depth postprocessor. Applying the polynomial-size construction anew at every level of a polynomial-depth circuit gives no polynomial bound. Thus P-hardness of either decision problem remains open.

[R]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/RESET.md
[P]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[D]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/space/RECORDS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md
[H]: https://doi.org/10.1016/S0022-0000(02)00025-9
