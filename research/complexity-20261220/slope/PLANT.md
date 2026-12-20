# One binary residue, a 149-step cycle and every parity permutation

**PROPOSED finite construction.** We change the map. The cycle here has a deliberately altered arrow. It gives no counterexample for the positive shortcut $T(2v)=v$, $T(2v+1)=3v+2$. The [transfer argument](TRANSFER.md) concerns ordinary positive integers for the changed rule. We use $\gamma=\log_2 3$, $\mu=1-\gamma/2$.

## 1. What is preserved

For every sufficiently large integer $r$ we construct **two** fixed deterministic alternatives to T. Write $B=2^r$. Both use a single odd class $x\equiv b\pmod B$ of input density $1/B$. On the complement both equal T. Write the rules as
$$
              U(x)=T(x+\Delta(x)).
$$
On the changed class the rules are as follows.

* $U_+$ adds a fixed positive odd multiple $kB$ to x before applying T. Every odd step exceeds $3x/2$. Exactly k vertices lose their odd predecessor. The integer k is bounded absolutely and equals **one** for infinitely many r.
* $U_0$ replaces x by its bitwise exclusive-or with a fixed mask. This preserves the number of even and odd predecessors of **every** vertex. On part of the class the odd increment relative to T is negative.

Both maps preserve $1\leftrightarrow2$. With absolute constants $c,C>0$ and a fixed integer $d$, for all large r we have

1. $\Delta$ is periodic modulo $2^{r+d}$, $|\Delta|\le CB$, and $\Delta=0$ for $x<cB$. Also $U(x)\ge c x$ for every positive x.
2. Every binary parity table of length j, for **all j**, is a bijection from residues modulo $2^j$ to words. Through $j=r$ the entire table equals T's. In fact $U^i(x)\equiv T^i(x)\pmod {2^{r-i}}$ for $0\le i\le r$.
3. There is an explicit positive cycle $C_*$ with $P=149$ departures and $q=94$ odd departures. Its least and greatest elements have order $B$. Its normalized slope is
$$
       h_* = \frac{1-\gamma q/P}{\mu}
                  =0.00043741279\ldots\ \in (0,1/1600).
$$
For **every** cycle C other than $1,2$, the slope $c_C=(1-\gamma q_C/P_C)/\mu$ is below $1/1600$. For $U_+$ it is strictly positive. For $U_0$ the shortfall formula uses $\max(0,c_C)$.

[Three](../coupled/THREE.md) preserved the entire bit-length descent oracle and all indegrees under a finite change. Here we preserve the parity bijections at unbounded depth and obtain uniform estimates for the critical clock. We make no claim of equality of the descent oracles. [Rigidity](../coupled/RIGIDITY.md) limits that possibility.

## 2. An ordinary witness

Set $J=2^P-3^q$ and
$$
 a_0=2566213599890079247100182380850570814903146367393050461.
$$
Applying **T** for P steps to $a_0$ gives $b_0=a_0-2^{174}$. The chronological word w is
~~~
10011000111111100000111111100111001101110111111010111101110101001111111111100110010111101111011110010100000101111001101101011101110100111100100011001
~~~
It starts and ends in 1, has q ones and is primitive since $\gcd(q,P)=1$. Write D for its nonnegative integer intercept in $2^P T^P x=3^q x+D$. The [checker](check_plant.py) tests this whole word, the equality with $b_0$, the sign of J, the slope bound and $J\nmid D$. The search that led to the witness used candidates near $2^{P+174}/J$, with small positive offsets accounting for $D/J$. Verification uses only the displayed integer.

For arbitrary $r\ge174$ take the unique odd $1\le k<2J$ with
$$
                   2^{P+r} k+D\equiv0\pmod J.
$$
The odd choices cover all residues since J is odd. For $r=174$ we have $k=1$, and this repeats along an unbounded progression by periodicity of powers of two modulo J. Put
$$
  a=\frac{2^{P+r}k+D}{J},\qquad
  b=a-kB=\frac{3^q k B+D}{J}.                                      \tag{1}
$$
Then $a\equiv a_0\pmod{2^P}$, giving exactly w and $T^P a=b$. Also $a\equiv b\pmod B$. Since $3$ is prime to J and $J\nmid k$, the fractional part of $3^q k/J$ lies between $1/J$ and $1-1/J$. For large r the least positive representative $s$ of $b\bmod B$ satisfies $s\ge B/(2J)$. We have $a<2^{P+2}B$. In the special family $k=1$ the representative even satisfies $B/6<s<B/5$ for all $r\ge174$ under consideration, by (1) and the bounds in the checker.

For $U_0$ use mask $a\mathbin{\mathrm{xor}} b$. This changes only bits from r through $r+P+1$. The low r bits are unchanged and bit r flips. Thus the class permutes by an involution. For $U_+$ the translation of that class misses only $s,s+B,\ldots,s+(k-1)B$ as arguments to T. This proves the indegree statements and item 1 with $d=P+2$. The positive lower growth bound follows by $x+\Delta(x)\ge s$ on the changed class and $|\Delta|\le CB$, using $x+\Delta(x)\ge x/2$ above $2CB$.

The argument change $x\mapsto x+\Delta(x)$ preserves the two-order of every difference. Within the class this follows by a common translation or bit mask, and across the class boundary it follows from agreement modulo B. Thus each iteration on two inputs of the same parity reduces their two-order of difference by exactly one. This proves the parity bijections. Every rule change is a multiple of $B/2$ at the output, giving the congruence in item 2 by induction.

## 3. Every cycle stays within the required upper slope range

If $B$ is sufficiently large, w repeats in the first $P+r$ departures of T at a. Indeed $T^P a=b\equiv a\pmod B$. No $T^i a$ for $0<i<P$ lies in the changed class, since its next P letters would have to agree with w, contradicting primitivity. Thus for both rules
$$
                 b\longmapsto T a\longmapsto T^2 a
                      \longmapsto\cdots\longmapsto T^{P-1}a
                      \longmapsto b
$$
is a cycle of exact period P. Its vertices are comparable to B by (1) and the bounded number of steps. The predecessor of b on this cycle is odd, so $2b$ is off the cycle.

We verify the slope control on *other* cycles, allowing even those with a repeated visit to the changed class. A nontrivial cycle stays above 4096 for all sufficiently large r. The finitely many T paths up to 4096 reach one by exhaustion and both U rules agree along those full paths. Write the log correction of a step as
$$
        e(x)=\log_2\frac{2 U(x)}{3^{x\bmod 2} x}.
$$
It is bounded above by an absolute constant at changed steps and by $1/8192$ at every unchanged step of the cycle, since $\log 2>2/3$. Summing around the cycle gives $\mu P_C c_C$.

Suppose the next visit to the changed class after one of its members x is at distance $L\le r-P$. The first r parities from each visit are the same prefix of the periodic word $www\cdots$. Its overlap of at least P forces $P\mid L$. Moreover the first P steps land **in the class**. If $L>P$, the parities from time P up to $r-1$ come from the first visit, and those from r through $r+P-1$ come from the second. They form the same r-letter word, forcing a visit by the parity bijection. Thus $L=P$.

A succession of m such short returns has total correction
$$
             m(P-\gamma q)+\log_2(x_{\rm end}/x_{\rm start})
                       \le m(P-\gamma q)+C_1.
$$
In fact each short return with no intervening change obeys $x'\le 3^q2^{-P}x+C_2B$ by the common word. The multiplier is less than one and $x_{\rm start}\ge B/(2J)$, proving the bound uniformly in m and r. If all returns are short the normalized slope is exactly $h_*$. Otherwise the number of runs of short returns is at most the number of long returns. Each long gap of length L contributes at most $L/8192+C_3$, and $L>r-P$. Consequently
$$
       c_C\le\max\left\{h_*,\ \frac1\mu
                   \left(\frac1{8192}+\frac{C_1+C_3}{r-P}\right)
                    \right\}<\frac1{1600}
$$
for all sufficiently large r. Cycles avoiding the class satisfy the same bound. For $U_+$ at least one odd step occurs and all odd corrections are strictly positive.

The witness at $r=174$ verifies a planted cycle and a single missing predecessor for $U_+$. The estimate for **all** other cycles and the uniform density bounds in [Transfer](TRANSFER.md) are large-r statements.
