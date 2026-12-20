# P-completeness with a periodic change to the Collatz odd step

**Research note · 20 December 2026 · Proposed proof, with a Python replay.** The proof concerns a modified process with a counter and a parameter determined by launch length. P-hardness for the ordinary shortcut and eventual descent both remain open here. The claims below have not been formalized or independently reviewed.

## Main claims

In the ordinary shortcut an even positive integer halves, and an odd one goes to $(3x+1)/2$. Let $G(X)$ ask whether a strict drop below the launch occurs in the first $\ell(X)$ steps, where $\ell$ is binary length. [PR 248, Sums](https://github.com/GettysburgResearch/collatz/blob/c7ff367c82e7134f33cbaced8f0ef7409f31dcfd/research/complexity-20261220/extensions/SUMS.md) proposes a deterministic uniform threshold many-one reduction to $G$ from
$$
 {\cal A}(q,C)=
 \left[\exists\ 0\le a_0<\cdots<a_{q-1}:
 C=\sum_{i=0}^{q-1}3^{q-1-i}2^{a_i}\right].
$$
That motivates the following restricted changes. The proofs do not use the proposed reduction as a lemma.

1. Replace the coefficients by an explicit list $w_i(t)$ fixed by a unary size parameter $t$. After a common rescaling, only one coefficient per $r=t+8$ changes, each by the same relative amount $\epsilon_t=2^{-\Omega(t)}$. Even with no bound on the exponents, membership on input $(1^t,C)$ is P-complete under deterministic logspace many-one reductions.
2. For a corresponding first-descent problem the only input is a positive integer $X$ in binary. A fixed algorithm, given its length, selects a period, phase and even integer $d$. Count odd departures, starting at zero. On one residue per period use $(3x+1+d)/2$ instead of the usual odd rule. Even steps are unchanged. With the same deadline $\ell(X)$, this problem is P-complete under the same reductions.

The counter resets on each launch. The second problem allows large $d$ and uses the initial length throughout the run. It is a single specified decision problem, with extra state. There is no advice depending on the input bits. Exponential relative smallness applies to the **rational coefficient changes** in claim 1. It does not bound the ordinary magnitude of $d$ in claim 2.

## 1. A circuit with thirteen fixed delays at each size

Use [Neary and Woods, ICALP 2006, Theorem 1](https://mural.maynoothuniversity.ie/id/eprint/15737/), the logspace P-completeness of Rule 110 prediction. For a unary time $t\ge1$ it suffices to give the $W=2t+1$ initial bits in the backward cone of the desired cell. Copying these, padding with the specified exterior as needed, is a logspace operation. The local update for left, center and right bits $l,c,b$ is
$$
 F(l,c,b)=(c\lor b)\land\neg(l\land c\land b).
$$

Use times $h=0,\ldots,t$ and columns $v=h,\ldots,2t-h$. Give a cell nine types, at slots
$$
 j=P(hW+v)+S_i,\qquad P=162,\qquad
 S=(0,6,23,39,60,91,110,120,132).
$$
At time zero only type 8 is live and holds the initial bit. At subsequent times all nine are live in the indicated columns. In the table plain numbers mean types in the same cell. Letters $l,c,b$ stand for type 8 in the preceding row, in the left, same or right column.

| Type | Inputs | Function |
|---|---|---|
| 0 | $c$ | NOT |
| 1 | $b$ | NOT |
| 2 | 0, 1 | NAND |
| 3 | 0 | NOT |
| 4 | 3, $b$ | NAND |
| 5 | 4 | NOT |
| 6 | $l$, 5 | NAND |
| 7 | 2, 6 | NAND |
| 8 | 7 | NOT |

Types 2, 5 and 6 give $c\lor b$, $cb$ and $\neg(lcb)$ respectively. Type 8 gives $F$. For each of the thirteen edges from type $u$ to type $i$, let $\beta$ be source column minus target column. Use the following set of thirteen delays at **every** slot.
$$
 {\cal D}=\{P(W\mathbf1_{u=8}-\beta)+S_i-S_u\}.
$$
The smallest delay is 10. The largest is $D=P(W+1)-22$. The last live slot is $o=P(tW+t)+132$. Set $g=o+D=324t^2+648t+434$ and use slots $0,\ldots,g-1$. All unused slots are idle.

Two finite facts suffice to check for unwanted signals. Reduce each delay modulo 162. For every source residue $S_a$ and every delay of an edge $u\to i$, the result $S_a+S_i-S_u$ modulo 162 lies in the type set only when $a=u$, in which case it is $S_i$. Among the $9\cdot13$ results no residue occurs more than twice. The accompanying checker enumerates these 117 cases. The residue test identifies the edge, and the full delay puts it in the exact specified column and time. For a live target the shrinking columns ensure the required predecessors exist. Initial outputs have no live predecessors.

Let $k_j$ count delays $\delta$ for which $0\le j-\delta<g$, including predecessors in idle slots. Define bias $b_j$ to be 1 at unary gates, 0 at binary gates and idle slots, and $2(1-x_v)$ at an initial output holding input bit $x_v$. Recursively set
$$
 z_j=b_j+\sum_{\delta\in{\cal D},\ 0\le j-\delta<g} y_{j-\delta},
 \qquad y_j=\mathbf1_{\{j\text{ live},\ z_j\le1\}} .
$$
The finite facts imply $0\le z_j\le2$ even on idle slots. Thus $y_o$ is the prediction. For $j\ge g$ the only possible nonzero incoming signal is from $o$ by delay $D$ to $g$. This follows from $o+D=g$ and the absence of later live slots.

## 2. Six local rows

Write $r=t+8,\ B=r+4,\ V=3^r,\ q=rg,\ K=Bg$. A slot uses $r$ strictly increasing exponents within $[0,B)$. Start with the four positions in the table and append $8,9,\ldots,r+3$. The local sum of the first four positions $p_0,p_1,p_2,p_3$ uses weights $27,9,3,1$.

| Slot | $z$ | First four positions | Four-term sum | $y$ |
|---|---:|---|---:|---:|
| Live | 0 | 0, 1, 4, 5 | 125 | 1 |
| Live | 1 | 1, 3, 4, 5 | 206 | 1 |
| Live | 2 | 0, 2, 5, 7 | 287 | 0 |
| Idle | 0 | 1, 2, 5, 6 | 250 | 0 |
| Idle | 1 | 0, 4, 5, 6 | 331 | 0 |
| Idle | 2 | 2, 4, 5, 6 | 412 | 0 |

Let $f_j=125$ on live slots and $250$ elsewhere. With the appended positions the full local sum is
$$
 \sum_{i=0}^{r-1}3^{r-1-i}2^{p_i}
   =L(f_j)+V z_j,\qquad
 L(f)=3^{r-4}f+256(3^{r-4}-2^{r-4}).
$$
Indeed each increment of $z$ adds $81\cdot 3^{r-4}$. Crucially $2^{p_2}=16(2-y_j)$. Put the row for slot $j$ at absolute positions $Bj+p_i$. These positions define a canonical sequence of $q$ exponents below $K$ for use in the proof. The reduction never computes the sequence.

## 3. The weighted membership problem

Let
$$
 M=V^D,\qquad
 \epsilon=\frac{27}{16}\sum_{\delta\in{\cal D}}(2^B/V)^\delta,\qquad
 \Delta=M\epsilon=27\sum_{\delta\in{\cal D}} V^{D-\delta}2^{B\delta-4}.
$$
Use $w_i=3^{q-1-i}(M+\Delta\mathbf1_{i\bmod r=2})$ for $0\le i<q$. All weights are positive odd integers, since $M$ is odd and $2^{10B-4}\mid\Delta$. After dividing by $M$ the relative change is $\epsilon$ at one term in every $r$. Since $2^B/V=16(2/3)^r<1$ and the smallest delay is 10, the relative change is at most $(351/16)(16(2/3)^r)^{10}$. The change is also small in the 2-adic sense by the divisibility of $\Delta$.

Encode the initial word by the positive integer
$$
 \begin{aligned}
 C&=\sum_{j=0}^{g+D-1} V^{D+g-1-j}2^{Bj} c_j,\\
 c_j&=\begin{cases}
 L(f_j)+V(b_j+2k_j),&0\le j<g,\\
 V(2k_j-\mathbf1_{j=g}),&g\le j<g+D .
 \end{cases}
 \end{aligned}
$$
The only quantities depending on the input bits are initial biases. In particular $C$ does not require the computed $z_j$ or $y_j$.

**Identity.** Evaluating the weighted sum $S_*$ at the canonical positions from §2 gives
$$
                  S_*=C+(1-y_o)M2^K. \tag{1}
$$
To see it, put $H_j=V^{D+g-1-j}2^{Bj}$. A source slot $i$ contributes the ordinary amount $H_i(L(f_i)+Vz_i)$. Its extra third-term contribution for delay $\delta$ is
$$
 H_i\cdot3^{r-3}\cdot 2^{p_2}
 \cdot\frac{27}{16}(2^B/V)^\delta
 =H_{i+\delta} V(2-y_i).
$$
At a target slot $j<g$, $z_j+\sum_\delta (2-y_{j-\delta})=b_j+2k_j$ with the same valid predecessor condition. At $j\ge g$ the only possible signal is the last output to $g$. Thus the difference is $H_gV(1-y_o)$, as claimed. This is an identity of integers. No restriction on carries between slots is required.

**Why no other positions can accept.** At any nonempty remainder of a representing sum its lowest set bit is precisely the next position, because the weight there is odd and every later position is strictly larger. More generally if two $q$-term sums are congruent modulo $2^K$ and all positions in the first are below $K$, their first positions agree. Subtract that term and repeat. This forces agreement on all $q$ positions even if the second sequence has no stated bound. By (1), any representation of $C$ must equal the canonical one, which works exactly when $y_o=1$.

**Complexity.** On a general instance $(1^t,C)$, one may repeatedly subtract the forced term and reject upon a nonpositive premature remainder, incorrect ordering or nonzero final remainder. There are $q=O(t^3)$ terms and all weight lengths are polynomial. This gives membership in P. The reduction requires only indices of polynomial size, powers and sums of polynomial bit length. One may use [Hesse, Allender and Barrington, 2002](https://doi.org/10.1016/S0022-0000(02)00025-9) on uniform threshold circuits for division and iterated multiplication. Such circuits are evaluable bit by bit in logspace by recursive evaluation with gate counters at a constant number of levels. Computing the indices and enumerating the terms also use logarithmic space. This proves claim 1.

## 4. A first-descent consequence on positive integers

For each $t\ge1$ choose the first $a$ in $3B,\ldots,3B+4$ for which
$$
 p=3^{a+q},\qquad k=\ell(p),\qquad
 R=p/2^k\in[7/10,19/20].
$$
Such a choice exists. A ratio in $[1/2,1)$ becomes $3R/2$ below $2/3$ and $3R/4$ otherwise upon incrementing $a$. A ratio above $19/20$ enters the required interval immediately. Below $7/10$ one reaches the interval within two increments by these same rules.

Set $n=k+1,\ s=k-a$. We have $s>K$ since $r\log_2 3-B>1$ for $r\ge9$. Also $k<30000t^3$ by $g\le1500t^2$, $r\le9t$ and $a\le43t$. Consequently $k2^{-a}<1/16$ since $a\ge3t+36$ and $t^3\le2^{3t}$. The selected lengths $n(t)$ strictly increase since $q$ increases by more than one and $a$ can decrease by at most one at each increment of $t$.

At length $n(t)$ use the least nonnegative residue
$$
 d=\Delta M^{-1}\pmod{2^s}.
$$
This is divisible by $2^a$ because $a\le 3B+4<10B-4$ and $s>a$. The length determines $t$ by bounded search. At all other lengths use the usual shortcut. At a selected length, let $i$ denote the count of earlier odd departures since launch. An even value halves. For odd $x$ the new value is
$$
 \frac{3x+1+d\mathbf1_{i\equiv a+2\bmod r}}{2}.
$$
The count increases only on odd steps. The decision asks for strict descent within $n$ steps. On arbitrary inputs the schedule can be computed in polynomial time. At each step the value is bounded above by twice the old value plus $2^n$, so the whole decision is in P.

**Encoding.** With the same $C$ as in §3 set
$$
 \begin{aligned}
 E&=\sum_{\substack{0\le i<a\\i\equiv a+2\bmod r}}
        3^{a-1-i}\frac{d}{2^{a-i}},\\
 z_0'&\equiv-C(M3^q)^{-1}\pmod{2^s},\\
 3^a u&\equiv z_0'+1-E\pmod{2^s},\qquad 1\le u\le2^s,\\
 X&=2^a(2^s+u)-1 .
 \end{aligned}
$$
The endpoint $u=2^s$ represents residue zero. Then $2^k\le X<2^{k+1}$. The terms of $E$ are integers. All modular inverses used are of powers of three. One can raise $(1+2^{2s+1})/3$ to the appropriate power and reduce modulo $2^s$, as that integer represents $3^{-1}$. Thus the same logspace argument applies. No outcome of the circuit enters the construction.

**The first $a+K$ departures.** The first $a$ departures are odd. Indeed after $j<a$ such steps the value plus one is divisible by $2^{a-j}$, by induction using $2^a\mid d$. The resulting value after $a$ steps is
$$
 Z=3^a(2^s+u)-1+E\equiv z_0'\pmod{2^s}.
$$
For the next $K$ steps prescribe odd departures exactly at the canonical exponents $a_i$ of §2, starting the body clock at zero. The prospective numerator after multiplying by $2^K$ is
$$
 N=3^q Z+\sum_{i=0}^{q-1}
 (1+d\mathbf1_{i\bmod r=2})3^{q-1-i}2^{a_i}.
$$
Since $Md\equiv\Delta\bmod2^s$, (1) gives
$$
 MN\equiv-C+S_*\equiv(1-y_o)M2^K\pmod{2^s}.
$$
Hence $2^K\mid N$. This forces the prescribed word to be the actual one. The first wrong branch would produce a half-integer with odd numerator. Each later branch has an odd multiplier and integral addition before division by two, so could never restore integrality. The body output is consequently congruent to $1-y_o$ modulo $2^{s-K}$.

**Strict descent.** At date $j$ the multiplicative part of the ratio to launch is $\lambda_j=3^{Q_j}2^{-j}$, where $Q_j$ counts odd departures. All additive terms are nonnegative. During the initial rise and the entire body the multiplier exceeds one at positive dates. The initial rise gains $a\log_2(3/2)>B$ in log base two, each block gains $r\log_2 3-B>0$, and no partial block can cost more than $B$.

* If $y_o=1$, the next $s-K$ steps all halve, ending at date $k$. Through date $k-1$ in this tail the multiplier is at least $2R>1$. At date $k$ it is $R$. All earlier heights were at least $X\ge2^k$. Each odd addition is at most $2^s$, so the true ratio at date $k$ is at most $R\exp(k2^{-a}/3)<1$. The first drop occurs exactly at $n-1$.
* If $y_o=0$, the very first tail step is odd. At every date in the tail through $n$ the multiplier is at least $3^{a+q+1}2^{-n}=3R/2>1$. There is no drop by the deadline.

This proves claim 2. There are $O(n^{2/3})$ opportunities for a modified departure among $n$ steps, since $n=\Theta(t^3)$ and the period is $t+8$.

## 5. What survives with the ordinary shortcut

There is a short exact ordinary gate. For all integers $m\ge0$ and bits $b,c$,
$$
       \boxed{ T^8(256m+151-b-c)=27m+16+bc. }
$$
For $b+c=0,1,2$ respectively the odd positions are $(0,1,2)$, $(1,2,4)$ and $(0,6,7)$. At $m=0$ the outputs are $16,16,17$. Changing $m$ preserves eight parities and adds $27m$ to the result. Equivalently, read $27m+17$ minus the output to get NAND. This combines two supplied unit displacements. It does not put two independently computed bits at those positions. No priority claim for the identity is intended.

**A limit specific to the delayed table construction.** Suppose ordinary blocks have $B\ge3$ positions and exactly $r$ odd departures, $1\le r\le B$. For a gate receiving total $z=0,1,2$ suppose we try to assign three physical blocks with ordinary constants $h(z)$. Require their constants to be an affine function of $z$ plus delayed contributions, every one of which is a rational with odd denominator multiplied by $2^{B\delta}$ for $\delta\ge2$. This includes direct copies of the cancellation in §3 with ordinary weights and all output signals at least two blocks away. It allows different signed amplitudes per edge with odd denominators.

The integer
$$
          J=h(2)-2h(1)+h(0)
$$
must be divisible by $2^{2B}$, as the affine part cancels. But every ordinary constant lies between $3^r-2^r$ and $2^{B-r}(3^r-2^r)$, by placing all positions first or last. Therefore
$$
 |J|\le2(2^{B-r}-1)(3^r-2^r)
      < 2^{B+1}(3/2)^r < 2^{2B},
$$
using $2(3/4)^B<1$ for $B\ge3$. Thus $J=0$. A genuine delayed NAND term with nonzero total amplitude requires $J\ne0$. The ordinary eight-step example instead has constants $19,46,329$ with $J=256$, exactly one block of delay.

This explains why merely deleting $\Delta$ cannot work and why its small relative size is deceptive. The extra coefficient has access to a much larger integer scale than an ordinary block. The obstruction does not apply to arbitrary reductions, varying odd counts, or overlapping computations. [PR 249, Frontier](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/FRONTIER.md) and [Delay](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/DELAY.md) have further restrictions for specific models.

**Suggested next experiment.** Ask for a construction on ordinary positive launches that stores a growing row of computed bits, updates neighboring triples and preserves enough of the others to repeat the update. The first benchmark is one repeatable row update with polynomial cost and an input encoder that has no access to the intermediate answers. Require a proof for arbitrary row width. A chain of isolated two-input gates with no mechanism to reuse values will miss this benchmark. An ordinary unweighted representation as in §1 of the linked Sums note would also suffice if its construction from the input alone is logspace.

## Replay and limits

Run **python3 -B check_collatz_weighted_sums.py --deep** with Python 3.10 or later and assertions enabled. No external packages are needed. The script uses direct big integers for clarity. Its own space usage is separate from the reduction's logspace implementation.

* The finite layout, local rows and ordinary gate are checked directly.
* The slot simulation is compared with the eight-bit truth table of Rule 110 for all 680 words at times 1 through 4.
* Full weighted decoding and direct integer iteration are compared with Rule 110 on all 8 words at time 1, all 32 at time 2 and two words at time 3. The first two groups give 5 and 17 positive cases respectively. The final two are one negative and one positive. The orbit simulator receives only the positive integer, reconstructing the rule from its length.

These finite tests check the implementation. The general claims depend on the proof above. Even P-completeness of ordinary bounded first descent would concern prediction on varying starts. It would give no eventual-descent theorem on its own.

