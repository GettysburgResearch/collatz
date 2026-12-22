# One final Rule 110 bit as a choice among linearly many data bits

**PROPOSED, with finite certificates.** The first result concerns Rule 110 alone. The second gives a lower bound for a class of exact streaming implementations in ordinary shortcut Collatz. The two input lengths in the statements serve different purposes.

1. For every sufficiently large $d$, the single bit $F^d$ on a word of length $2d+1$ contains a one-way INDEX problem on $\Omega(d)$ bits. The data go in a prefix, and a suffix depending only on the desired index selects that bit, possibly complemented. In particular a deterministic left-to-right computation of that one bit needs $\Omega(d)$ bits of memory. This holds at a specified cut, without any requirement to output intermediate rows.
2. For the **last** bit of $F^d$ on length $4d+1$, a stationary encoding by offsets depending on the last $2d$ or fewer input bits obeys $kR\ge 2^{\Omega(d)}$ in the model of §6. Here $k$ is the maximum number of ordinary Collatz steps per raw bit and $R$ the number of distinct offsets possible for a fixed logical state. Only one final output at this length is required. The additional $2d$ leading bits leave room for the encoder's history to be initialized. They have no effect on the requested Rule 110 bit.

There is no conclusion for an unrestricted logspace reduction to ordinary Collatz. The linear memory statement in 1 concerns one-pass algorithms and permits an encoding with linearly many auxiliary bits.

## 1. Coordinates and the carrier idea

$F$ takes all consecutive triples of a binary string through Rule 110. The output on $a,b,c$ is bit $4a+2b+c$ of 110, numbering from the least significant bit. Align it at the position of $c$ in the old string. Thus $F^d$ at position $2d$ of a bi-infinite input is exactly the single output on input positions $0,\ldots,2d$.

A soliton crossing can displace a moving object and leave it able to cross another one. The search here was motivated by [Martínez, Adamatzky, Chen and Chua, Fig. 5](https://doi.org/10.25088/ComplexSystems.21.2.117). We need a crossing repeatable in *both* directions of an array. All binary words and identities used below are specified here, with the literature as context only.

A train from the left carries data in the positions of its members. A second train starts on the right. After all crossings each data position has shifted by exactly seven extra places to the left for every member of the second train. The number of these members determines which data bit arrives at the fixed observation point.

## 2. Local certificates

The background is a repetition of $P=\mathtt{11111000100110}$. A list of positioned words has complete copies of $P$ in every gap and on both infinite tails. Let $A=\mathtt{100110}$. A tick means **60** applications of $F$ followed by subtracting 44 from the spatial coordinates. Its output at $z$ depends only on input coordinates $[z-76,z+44]$.

| $i$ | $E_i$ | $g_i$ | $D_i$ |
|---:|---|---:|---:|
| 0 | 111011011101011100110 | 6 | 8 |
| 1 | 100011010011000100110 | 6 | −6 |
| 2 | 111110001001111100110 | 20 | 8 |
| 3 | 111110000101100100110 | 20 | 8 |
| 4 | 111011100110000100110 | 20 | 8 |
| 5 | 111000111011000100110 | 20 | 8 |
| 6 | 111000101111000100110 | 20 | 8 |
| 7 | 1111011 | 20 | −6 |
| 8 | 111110001001111111000 | 6 | 8 |
| 9 | 111110000100011111010 | 6 | 8 |

Subscripts of $E,g,D$ are taken modulo 10. Write $(x,U)$ for word $U$ beginning at $x$. The tick preserves the background, moves a solitary $A$ by 56, and fixes each solitary $E_i$. The following pair identities include the background.

$$
 \begin{aligned}
 (0,A),(g_i,E_i)&\longmapsto(g_i+D_i,E_{i+1}),(49,A),\\
 (0,A),(g_i+56r,E_i)&\longmapsto(56,A),(g_i+56r,E_i)
       &&(r=1,2),\\
 (g_i+D_i,E_{i+1}),(49+56r,A)&\longmapsto
       (g_i+D_i,E_{i+1}),(105+56r,A)
       &&(r=0,1,2).
 \end{aligned}
$$

These are direct finite identities. In **check_final.py**, the function **identity** pads each list with 20 background copies on either side, iterates the literal triple rule, and compares the overlapping interiors. It checks that more than a full period of undisturbed background on each side is included. This suffices on the whole line by the dependency interval and periodicity. In particular the first identity is a swap even when the gap between the two initial words is empty.

## 3. A rectangular array of crossings

Put $S_j=\sum_{a=0}^{j-1}D_a$, $S_0=0$. Index $A$ words from **right to left**, starting at $j=0$. Their starting coordinates are

$$
 x_j=x_0+S_j+g_0-g_j-56 n_j,
 \qquad n_0=0,\qquad n_{j+1}-n_j\ge7.
$$

To the right put $m$ copies of $E_0$, indexed from left to right by $0\le l<m$, at

$$
 y_l=x_0+g_0+56\cdot6+441l.
$$

The consecutive gaps are complete background words by the residue classes in the table. Pair $(j,l)$ crosses at tick $\tau_{jl}=6+n_j+8l$ (ticks start at zero). The predicted positions at the start of tick $z$ are

$$
 X_j=x_j+56z-7L_j,\qquad Y_l=y_l+S_{J_l},
$$

where $L_j=\#\{l:\tau_{jl}<z\}$ and $J_l=\#\{j:\tau_{jl}<z\}$. The corresponding words are $A$ and $E_{J_l}$.

**Induction.** Two successive $A$ words have start distance at least $56p-22-7(p/8+1)>330$ for $p=n_{j+1}-n_j\ge7$. Indeed their numbers of past crossings differ by at most $p/8+1$. Successive $E$ words have distance at least $441-8(8/7+1)>330$. Group neighbors whose starts are at most 165 apart. No group has three members, since two of them would have the same type.

For an opposite pair put $h=\tau_{jl}-z$. Exactly

$$
 Y_l-X_j=g_j+56h+7(L_j-l)+(S_{J_l}-S_j).
$$

If $h\ge0$, then $0\le l-L_j\le h/8$ and $0\le j-J_l\le h/7$. Hence $Y_l-X_j\ge 6+(56-7/8-8/7)h$. A grouped pair requires $h\le2$, so the two corrections in the last display vanish. If $h<0$, put $r=-h-1$. Then $0\le L_j-l-1\le r/8$ and $0\le J_l-j-1\le r/7$. Thus $X_j-Y_l\ge21+(56-7/8-8/7)r$. A grouped pair requires $r\le2$ and its positions relative to $X_j-49-56r$ are exactly those in the third identity of §2. In either direction the claimed updates follow from the finite tests.

To paste the groups, between a final start $x$ of one group and the next start $y>x+165$, cut the output at $x+100$. To the left of the cut the dependency interval ends strictly before $y$. On and to the right it starts strictly after the left word, which has length at most 21. The two single-group calculations agree on the background there, since both are operating on the same periodic gap. This proves the induction and automatically preserves all background phases.

After all $m$ crossings the data words at tick $N$ therefore have positions $x_j+56N-7m$ in the moving frame, or $x_j+100N-7m$ in the original coordinates.

## 4. Input data blocks and the query suffix

Use a block of length $W=15912$ containing twenty $A$ words in background $P$. Its positions from right to left for bit zero are

~~~
15752 15312 14844 14404 11612 8820 6028 5588 5148 4708
4268 3828 3360 2920 2480 2040 1600 1160 720 280
~~~

For bit one change just 8820 to 8764. Thus there are 56 fewer background sites before that $A$ and 56 more after it. Denote the blocks by $U_0,U_1$. The spacing was chosen to serve the geometric test in §7. In the zero block the $n$-increments of §3 are 50 for $j\bmod20\in\{3,4,5\}$ and 8 otherwise, including the seam between blocks. Moving $A$ number 5 changes the two neighboring increments by $+1,-1$. A block advances the schedule by 286 ticks. The checker generates the printed positions from this prescription.

Write $d=60N+3s+t$ with $0\le3s+t<60$ and $0\le t<3$. Let $w=\lfloor N/(4W)\rfloor\ge1$, and put $b=20N+wW$. The $w$ data bits choose independent blocks on $[20N,b)$, using half-open intervals. The prefix before $20N$ is arbitrary. Indeed $F^3$ on seven bits ignores its first bit (64 checks), so the output at $2d$ depends only on the preceding $5(20N+s)+2t$ sites and itself. Its earliest possible influence is $20N+s$.

To query block $j$ counted from the **left**, let $x=20N+jW+8820$, the zero-bit position. Select $u$ from row $t$ of this table by column $(20N+s+2t-x)\bmod 7$.

| $t$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | −7 | −13 | −5 | −4 | −3 | −2 | −8 |
| 1 | −7 | −6 | −5 | −11 | −10 | −2 | −8 |
| 2 | −14 | −13 | −5 | −4 | −10 | −9 | −8 |

Put

$$
                   m=(x-20N-s-2t+u)/7 .
$$

Each entry has the residue of its column. We have $1\le m\le N/28$. The suffix from coordinate $b$ begins with 13 copies of $P$, then $m$ copies of $E_0$ with 30 copies of $P$ between consecutive ones, and continues with $P$ to the end, truncating as needed. Indeed $x_0=b-160$ in §3, so $y_0=b+182$ and $y_{l+1}-y_l=441$. The last carrier lies before $2d$, and every crossing is done by tick $6+286w+8m<N$. These bounds are independent of the input bits.

For an isolated $A$ in background $P$, three generations give the same pattern shifted right five sites, another direct local check. By the spacing in §3, the last $3s+t<60$ generations near the requested $A$ see no other object. At date $60N+3s$, in original coordinates, the queried $A$ is at

$$
          x-56\,\text{bit}_j+100N-7m+5s
                 =2d-u-56\,\text{bit}_j .
$$

For the isolated $A$ starting at zero, after $t$ more generations the values at $u$ and $u+56$ differ for every entry of the indicated row. This is checked on 21 cases. Hence the final output at $2d$ determines the chosen data bit after a possible fixed complement known to the receiver. This verifies the INDEX construction.

In particular any two distinct data strings give different row functions of the suffix. A deterministic message sent by the prefix holder must distinguish $2^w$ possibilities, requiring $w=\Omega(d)$ bits in the worst case. The prefix holder can use any common padding before $20N$. This also proves a memory lower bound at that cut for a one-pass machine. The constant $1/(240W)$ is intended only as an asymptotic bound.

## 5. Two ways of using a one-bit specification

In the remaining sections all physical steps are the ordinary positive shortcut $T(2z)=z$, $T(2z+1)=3z+2$.

First consider an encoder depending on at most $2d$ recent raw bits with the stationary transitions of [History §1](History.md), all the way up to the final symbol. If on inputs of length exactly $2d+1$ the last answer is determined by the offset at length $2d$ and the last bit, it already determines the required future behavior from every warm state. Indeed, define the offset on longer histories by trimming to the last $2d$ bits. The transition remains valid by applying it to a $2d$-bit suffix and one bit. The terminal readout on that same window gives each subsequent output in turn. The bound in History therefore applies. No other readouts have to be physically performed.

The INDEX argument gives a different result. It permits an arbitrary computation on the long remaining suffix, with no continued streaming identities or readout before the requested endpoint.

## 6. A bound requiring the interface only near the cut

Let $b,w,W$ be as in §4. Use one of the following pairs of input length and cut:

* $2d+1$ and $b$,
* $4d+1$ and $b'=2d+b$.

In both cases write $c$ for the cut. In the second case prepend $2d$ unused leading bits to the INDEX inputs. Suppose a function $p$ from $c$-bit strings to integer offsets suffices, together with the remaining suffix, to decide that single final output. Suppose also that it supports the following *local sliding update*. For every $c$-bit string $u$ and extension $v$ of length up to $wW$,

$$
 p(\operatorname{last}_c(uv))=L_v(p(u)),\qquad
 L_a(z)=T^{k_a}(A_a+z)-B_a\quad(a=0,1).
$$

Here $L_v$ applies the letters chronologically, with positive block inputs, $1\le k_a\le k$ and fixed count $q_a$ for each bit $a$, throughout the specified tests. The anchors $A_a,B_a$ are fixed integers. This update is required only to the extent those positions exist in the given length, which they do since $wW\le N/4$. In fact only the endpoint equality for each $v$ and the intermediate positivity and count conditions are needed. A common encoding by the most recent $h\le c$ bits that obeys these slot equations from the cut through the next $wW$ bits suffices.

Let $R$ bound the number of distinct offsets $p(u)$ associated with any one canonical $d$-level state on $c$-bit strings, as defined in [History §1](History.md). The state is computed from its zero initialization, even when $c<2d$. Then

$$
                           kR\ge2^{\Omega(d)}.                       \tag{1}
$$

For the longer input this includes a stationary function of the canonical state and $r$ additional recent bits ($r\le2d$), so that $\log_2 k+r=\Omega(d)$. For length $2d+1$ the early cut $b$ is short. Requiring a sliding update at that early cut is a real extra condition. Canonical states do not automatically reset after $b$ bits.

## 7. Four changes invisible to the first row

Here is why we used a nonuniform spacing inside the data blocks. Ignore the additive correction at odd steps to get affine maps as in [History §3](History.md), with individual slopes $\alpha=3^{q_0}/2^{k_0}$ and $\beta=3^{q_1}/2^{k_1}$. For any two adjacent unequal bits, exchanging them changes the affine output by the commutator of the two letter maps times $\alpha^r\beta^s$, up to sign, where $(r,s)$ are the counts of zeros and ones in the suffix **after** that pair. This follows by composition and does not depend on the earlier prefix.

At each of sites $0,3,19,6$ of $U_0$, numbered by the $A$ list in §4, exchange the two raw bits just **before** that $A$. Each exchange is a separate variant. It changes 011010 to 010110, leaving the first row unchanged on the whole block, including seams, since both length-six words have the same first row and the same two leading and trailing bits. The canonical endpoint from any entering history is unchanged. The four suffix counts in order are

$$
        (69,91),\quad(648,860),\quad(6708,8924),\quad(4239,5645).
$$

Write $\delta$ for the largest absolute change of affine intercept among these four variants. Write $\Delta$ for the affine intercept difference between $U_0$ and $U_1$. Then

$$
                         |\Delta|\le 56\delta.                      \tag{2}
$$

To check this, the data change moves one $A$ past four $P$ words. Move $AP$ to $PA$ by scanning the goal from the left, at each position bringing the first matching bit of the unprocessed part there by adjacent swaps. There are 14 swaps. If $(x,y)$ is the suffix count of a swap **within** the twenty positions, its four possible full suffix counts are

$$
       (x+6i+r,\ y+8i+s),\qquad 0\le i<4,
$$

where $(r,s)$ count the common suffix starting at position $8820+6$ of $U_0$. Every one of these 56 points lies in the convex hull of the four displayed silent counts. This is a short integer check, implemented in **geometry_tests** using the four oriented edges. The smallest cross product is 100. Since $(x,y)\mapsto x\log\alpha+y\log\beta$ is linear, each swap costs at most $\delta$. This proves (2), including when the letter maps commute.

## 8. Using the cover at the fixed cut

We detail the application of [History §§4–7](History.md) to avoid a quantifier change about possible observations.

Let $l=2\lceil\log_2(R+1)\rceil$ and $n=\lfloor w/l\rfloor$. If $n<4$ then $\log(R+1)=\Omega(d)$ for all large $d$. Otherwise a chunk consists of $l$ data blocks. Each block and each variant has 6828 zeros and 9084 ones. Its affine multiplier is $\rho=\alpha^{6828}\beta^{9084}$. Put $M=\rho^l$ and let $K=l(6828k_0+9084k_1)$ be the true chunk clock. There is a fixed polynomial $P_*(k)$ with $\max(1,M)/|1-M|\le P_*(k)$ by the fixed-number estimate of History §3 applied first to $\rho$, then using $l\ge1$.

Partition $\{0,1\}^l$ into at most $R$ classes minimizing the maximum diameter $\eta$ of the sums $\sum_{j=0}^{l-1}x_j\rho^{l-1-j}$. Let $\mathcal U$ be a largest class, of size at least $2^{l/2}$. Use periodic tapes of $n$ chunks, the first consisting of $l$ copies of $U_0$ and each other chunk encoded by any string in $\mathcal U$. There are $|\mathcal U|^{n-1}=2^{\Omega(d)}$ tapes. Here a tape only supplies finite strings by taking windows.

At each phase take the $c$-bit window immediately preceding the chunk start and use its actual offset. These windows contain $w$ complete data blocks at the right because $c\ge wW$. Those last blocks determine the entire aligned period since $nl\le w$. Distinct tapes give distinct offsets at this phase by §4 and the single fixed-length output hypothesis. The sliding update gives the prescribed offset at the next phase. It also gives the corresponding $c$-bit windows after any variant chunk. The $2^l$ strings of choices between $U_0$ and one fixed silent variant in the first chunk all give the same canonical state on the resulting $c$-bit windows. Indeed they all append complete blocks after the same retained prefix, and only first-row-invisible changes occur. Thus there are at most $R$ ending offsets. For a fixed choice of variants these offsets still distinguish the tapes, since §4 continues to work by unchanged first rows.

Let $D_*$ be the maximum offset diameter over phases of a subfamily. Test the actual chunks grouped by data string and the four families of variant chunks at the first phase. If $D_*>0$, for any $Y\ge1$, delete at most

$$
                 (n+4)2^l(K+1)^2(Y+K+2)
$$

tapes by the minimum-multiplier count of History §6, using the ending distinctness just proved for each fixed test. On all remaining paths the aggregate correction is in $[0,E_*]$ with $E_*=MK D_*/(2Y)$. For each choice of silent site, group the first-chunk variants of a surviving tape by identical ending offset. The covering definition gives $\delta\eta\le E_*$. By (2), any two actual chunks occurring at the same phase differ in affine intercept by at most $56 E_*$. The phase of largest diameter $D_*'$ amongst survivors now gives

$$
              |1-M|D_*'\le 57 E_* ,
$$

using an incoming pair when $M<1$ and an outgoing pair when $M>1$. Take $Y=114K P_*(k)$ to halve the diameter. Before deletions, the simultaneous crude bound $E_*=MK2^K/2$ gives $D_*\le57 P_*(k)K2^K/2$ by the same argument. After $O(K+\log(k+2))$ rounds at most one tape remains. Since $2^l\le4(R+1)^2$, the original family size is polynomial in $d,k,R$. This proves (1).

The finite identities have a direct checker, including a separate 12-by-4 train replay through 7,380 generations. The asymptotic induction and the use of the covering argument are written proofs proposed for review. The first step missing for a general obstruction is a replacement for the sliding update or the bound on offset multiplicity. No general complexity separation is inferred.
