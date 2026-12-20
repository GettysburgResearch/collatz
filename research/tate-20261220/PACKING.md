# Clock shells from fixed inverse blocks

**PROPOSED, computer-assisted.** The new lower bound below requires a finite integer calculation. It has no analytic mixing hypothesis. The separate refinement at the end uses the explicitly indicated estimate of [PR #246, D15][shell]. This is our version of a packing question inspired by the December 19 papers. We use no arithmetic geometry theorem here.

On positive odds let $Sx=(3x+1)/2^{a(x)}$ with $a(x)=v_2(3x+1)$, and $A_d(x)=\sum_{i<d}a(S^i x)$. Write
$$
 N_m(X)=\#\{x>0\text{ odd}:\ \exists d\ge0,\ S^d x=S^d X,\ A_d(x)=A_d(X)+m\}.
$$
Use binary logarithms, $\gamma=\log 3$. For **every** positive odd $X$ and every sufficiently large integer $m$ we obtain at one common date $d=O(m)$
$$
             \boxed{\,N_m(X)\gg 2^{23m/40}.\,}                    \tag{1}
$$
All selected $x$ are units at three. For escaping $X$ this improves the all-$m$ lower bound $(4/3)^m/\sqrt m$ in [D15 (3)][shell]. The conclusion compares *different* launches. No divergence is asserted. Even $X=1$ is allowed.

## 1. A finite calculation over all lifts

From a target $y$, a gap $g\ge1$ takes the inverse step $y\mapsto(2^g y-1)/3$ if integral. Require every target and the final predecessor to be a unit at three. For a positive odd target every integral step produces a positive odd predecessor, and its forward gap is exactly $g$. For the residue calculation admit all integral targets, without a positivity or parity restriction. Let $W_{b,e}(y)$ count words of $b$ such steps with sum $b+e$. Put it equal to zero for a nonunit or $e<0$, with $W_{0,e}(y)=\mathbf1_{e=0}$ on units. For $b\ge1$ and unit $y$,
$$
 W_{b,e}(y)=W_{b,e-1}(2y)+
             \mathbf1_{y\equiv2\bmod3} W_{b-1,e}((2y-1)/3).        \tag{2}
$$
Split off one halving if the first gap exceeds one. This accounts for the use of even targets in the intermediate calculation.

For $K=12$, store lower bounds $V_{b,e}(y)$ for
$2^{50}(2/3)^e W_{b,e}(y)$ valid for **every** lift of $y\bmod n$, $n=3^K$. Use the exact boundary rows. In (2) take the floor of two thirds of the first stored term, and for the second use the minimum of the three entries over $(2y-1)/3\bmod(n/3)$. Cap each result at $2^{60}$. This is valid by induction on $e$ and then $b$. Unsigned 64-bit arithmetic suffices since the doubled value is at most $2^{61}$, and the sum before capping is less than $2^{61}$. Multiples of three stay zero. Define
$$
 c_e=\left\lfloor {3^e\min_{3\nmid y}V_{240,e}(y)\over 2^{50+e}}\right\rfloor,\qquad
 P(t)=\sum_{e=400}^{620}c_e t^e .
$$
The claim used is
$$
  P(r)>1.027,\quad r=67128625/10^8,\quad 2^{23}r^{40}<1.          \tag{3}
$$
Reproduce from this directory with [capacity.cpp](capacity.cpp) and [capacity.py](capacity.py).

~~~sh
c++ -O3 -std=c++17 capacity.cpp -o /tmp/capacity
/tmp/capacity 12 | python3 -B capacity.py 12
~~~

The second program also checks the inequality against direct word enumeration on small instances and tests the two-gap bridge below. The outputs for $K=12,10$ respectively give $\lfloor 10^6 P(r)\rfloor=1027841,1480795$ at their indicated arguments. The main recurrence takes about 1.03 GB of array storage. A lighter run with both arguments 10 gives $P(67361678/10^8)>1.480$ with its own coefficients, proving exponent $57/100$ instead.

Fix $J=512$. There are at least $[t^E]P(t)^J$ inverse words from **any** unit target with $B=240J$ gaps of sum $T=B+E$. Concatenations are unique because block boundaries have fixed numbers of gaps. Since $1.027^J>620J+1$, for some $400J\le E\le620J$ the coefficient $M$ satisfies
$$
                     M r^E>1,\qquad M>2^{23 E/40}.
$$
Use these same $B,E,M$ everywhere, choosing exactly $M$ words per target. The uniformity in (2) is important. A large weighted count with a *target-dependent* maximizing exponent would not suffice.

A ceiling for this method is $\log(3/2)=0.5849625\ldots$ per excess gap. For fixed $b,e$, averaging over unit targets modulo $3^{b+1}$ gives mean $\binom{b+e-1}{b-1}3^{-b}$ for $b\ge1$. Each gap word admits exactly two such residues, the images of the two unit exit classes modulo three under its forward affine map. The mean generating function is $[3(1-t)]^{-b}$, equal to one at $t=2/3$. Thus uniform coefficients or their products cannot exceed this rate. This is no upper bound for $N_m$.

## 2. Adjusting the clock with two gaps

For any unit target $y$ and integer $t\ge13$, use two gaps of sum $t$ ending at a unit. The parity $p$ of the first gap is forced by $(-1)^p y=1\bmod3$. Choose $1\le g\le6$ with
$$
                     2^g y=1+3(-1)^{t-p}\pmod9.
$$
This exists since two has order six modulo nine, and $g\equiv p\bmod2$. The intermediate unit now permits the second gap $t-g$. The alternative $g+6$ also works for integrality. The two final predecessors differ up to sign by $2^{t-g-6}(2^6-1)/9$, a unit. Choose one with unit exit. Fix such a rule once and for all.

For $j\ge0$ set
$$
           m_j=jT+13-A_{jB+2}(X).
$$
Then $m_{j+1}-m_j\le E$ and $m_j\le j E+11$. Also $A_d(X)\le2d+\log X$ by multiplying $2^{a(x)}Sx\le4x$. Thus $m_j\ge j(E-B)+9-\log X\to\infty$. Take $j$ **one before** the first index reaching $m>m_0$. We have $1\le m-m_j\le E$, $j=O_X(m)$ and $jE\ge m-E-11$.

Set $d=jB+2$, $y=S^d X$ (always a unit). From $y$ use $j$ successive blocks, then the two-gap rule with $t=13+m-m_j$. Every word has total $jT+t=A_d(X)+m$. Deterministic forward recovery gives $M^j$ distinct starts. This proves (1). The constants and the threshold from this proof are large.

## 3. Simultaneous real and binary packing

Put $w=T-B\gamma>0$. For the same finite family take
$$
 Z=y-3^d2^{-(jT+t)}x=\sum_{i=1}^d 3^{i-1}2^{-(g_1+\dots+g_i)}
$$
in outward order. Any remaining tail beginning at a block boundary, renormalized to start there, lies in $[0,C]$ for an absolute constant depending only on the block parameters. A single block has bounded intercept and each subsequent one is multiplied by $2^{-w}$, with the final two gaps bounded as well. For $p,q\ge0$, $p+q\le j$, any interval $I$ of length $2^{-pw}$ and any residue $v$,
$$
 \frac{\#\{x:Z\in I,\ x=v\bmod 2^{t+qT}\}}{M^j}
                 \ \le\ (C+2) M^{-p-q}.                         \tag{4}
$$
Indeed distinct first $p$ blocks lead to distinct integers $u$ and truncated intercepts $y-2^{-pw}u$, so at most $C+2$ prefixes can meet the real requirement. For each prefix the next $j-p-q$ blocks have $M^{j-p-q}$ options. The final $q$ blocks and padding are forced by the residue. The first $t+qT$ shortcut parity bits are determined by this residue, and the known total length and number of odd departures determine those gaps including the final one. This separates the two ends of a path without assuming independence.

## 4. A strict conditional improvement using central clocks

**SOURCE-QUALIFIED.** Assume the uniform estimate immediately following [D15 (8)][shell], with its transfer inputs, and the height comparison and lag identities [D15 (5)][shell]. For an escaping component put $L_j=\min_{k(x)\ge j}x$, using the lag $k(x)$ of [D16][lag]. Set $\lambda=\liminf_j(\log L_j)/j$ **in bits**, $a=2-\gamma$. Then
$$
 \limsup_m \frac{\log N_m(X)}m
          \ \ge\ \frac{a}{a+\lambda}+c\lambda^2                  \tag{5}
$$
for some absolute $c>0$. The improvement over [D16 (3)][lag] is strict when $\lambda>0$.

Here are details to avoid a logarithmic loss. For large $h$ and every integer $u\in[2h+\sqrt h,2h+2\sqrt h]$, the source gives at least $c_0\,2^u3^{-h}/\sqrt h$ words of length $h$ and total $u$ from each unit target. A nonunit **exit** can be made a unit by adding two to its last gap, which replaces exit $v$ by $4v+1$. Append the two-gap rule with total 15 or 13 to finish at total $u+15$. Multiplicity is at most two since original last gaps can be recovered given the correction flag. For $b=h+2$ the resulting number at clock $T=u+15$ is at least $c_1 2^{T-b\gamma}/\sqrt h$.

Concatenate $l$ of these blocks. The sum of lower counts weighted by $2^{-(T-b\gamma)}$ per block is at least $c_2>0$ independent of $h$, with integer rounding absorbed. Pigeonhole the summed clocks of $l$ blocks, of which there are at most $1+2l\sqrt h$. For sufficiently large finite $l=l(h)$ this gives a uniform block of length $B=lb$, clock $T'$ and multiplicity $M'$ with
$$
 v=T'/B-\gamma\in[a+1/(2\sqrt h),a+3/\sqrt h],\qquad
 \log M'/B\ge v-C_1/h.
$$

Choose $j\to\infty$ attaining the liminf and a state attaining $L_j$, of lag $k\ge j$. Then $\log L_j/k\to\lambda$ since $L_k\le L_j$. Take one successor if a unit is needed. This preserves the limit by the lower bound from the new lag and the upper bound $Sx\le 2x$. Denote these unit states by $y$ and their lags by $k$. Pull each back $k$ odd steps with $\lfloor(k-2)/B\rfloor$ blocks and a remainder of length between $2$ and $B+1$. The remainder can have common clock, using two-gap bridges, and for odd remainder one extra gap in $[1,6]$ to a unit **before** the bridges. If that gap varies, adjust the last bridge to keep the same total, for example using total $20$ per pair plus $6$ for the extra gap. Each start has lag zero. By the height identity $D(x)=2^m D(X)$ with the same integer $m$ for all starts, and $m/k\to v+\lambda$. Hence the limsup is at least $(v-C_1/h)/(v+\lambda)$.

Finally $0\le\lambda\le1$ by the reference orbit. Subtracting $a/(a+\lambda)$ gives a numerator $\lambda(v-a)-(a+\lambda)C_1/h$ over $(v+\lambda)(a+\lambda)$. For $\lambda>0$ choose $h=\lceil C_2/\lambda^2\rceil$ with $C_2$ sufficiently large. For zero send $h\to\infty$. This proves (5). The step from this multiplicity to an exclusion of a component is OPEN.

[shell]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/dependence/SHELLS.md
[lag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/dependence/LAGTAILS.md
