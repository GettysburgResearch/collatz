# Repeated switches, infinite controls and the cost of a positive launch

**PROPOSED.** This extends [PHYSICAL](PHYSICAL.md) to a fixed width with unbounded execution time. We use $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. Infinite control streams give genuine 2-adic inputs. We prove that **none of them is an ordinary integer**, independently of the Collatz conjecture. For periodic gate schedules, rational 2-adic inputs in this construction correspond exactly to eventually periodic controls.

## 1. Keeping the compiler state finite

Fix $m\ge2$ and take $w$ sufficiently large with $w\ge2m$, with **no bound on the number of gates**. Retain the scales of PHYSICAL, including $D=U^{11}$ and $F=U^{14}$. At each gate boundary keep just the following data.

1. Positions $p_i$ of the slots, with $p_i$ half-integers of common fractional part and $\|(p_i-iD)_i\|_2\le U$. Write $d_i=p_i-p_0$.
2. Integer offsets $c_i$ with $c_0=0$. The records are now
$$
                     X_i=3^{d_i}Z+c_i .
$$
3. The requirement that some $B_i\in[0,P]$ give $c_i=B_i-3^{d_i} B_0$, where $P=2^{2L}+2F^2$ as in PHYSICAL.

The initial records have $p_i=iD$ and $c_i=0$. These boundary data range over a finite set, since $d_i=O(wD)$ and $|c_i|\le(1+3^{d_i})P$. A feasible vector of $B_i$ can be recovered canonically at every gate. Choose the left endpoint of the intersection of $[0,P]$ with the intervals $[-c_i3^{-d_i},(P-c_i)3^{-d_i}]$ for $B_0$, then use the displayed relation. All arithmetic here has polynomial bit size in $w$.

Apply the one-gate construction of PHYSICAL to this normalized list, counting initial exponents $d_i$ and adding $p_0$ to the centered positions throughout the gate. The input to that gate is the variable $Z$. The slot relations used in the exact pair calculations remain valid. At any later time in one history, if the exponential gap is $r\ge0$, the offset difference after canceling the shared input is both dyadic and in $\mathbb Z[1/3]$. For dyadicity, the initial offsets are integers and the branches have denominator two. For the other inclusion, evaluate the two actual records at zero continuation. Moreover the initial values have the form $3^{d_i}(Z-B_0)+B_i$. Following the selected $B_i$ by the additive recurrence therefore computes precisely the offset difference as in (4) of PHYSICAL. These $B_i$ need only witness the stated bounds, even if they differ from the actual accumulated additive terms of earlier gates.

At the end of the gate each setting $\epsilon$ gives an input substitution $Z=r^\epsilon+2^k H$ and output forms $b_i+3^{a_i}H$ in slot order, independent of $\epsilon$. The requested swap or identity is the corresponding permutation $\pi$ from old slots to new ones. Here
$$
      k=F+O(U^{12}),\qquad
      p_i'=p_0+a_i-k/2,\qquad
      |p_i'-iD|\le U.
$$
Use $Z'=b_0+3^{a_0}H$ as the next variable. Then $d_i'=a_i-a_0$, $c_i'=b_i-3^{d_i'}b_0$ and the propagated additive terms witness the next boundary requirement. They can be forgotten. The normalization makes the exponents used *within* any gate uniformly polynomial in $w$ as required for steering. This is why no bound on total time is needed.

In particular one gate has the inverse affine form
$$
 Z=\alpha^\epsilon+2^k3^{-a_0}Z',\qquad
 \alpha^\epsilon=r^\epsilon-2^k3^{-a_0}b_0\in\mathbb Z[1/3].            \tag{1}
$$
The two $\alpha^\epsilon$ are distinct modulo $2^k$ because $r^1-r^0$ is a signed $2^t3^{-a}$ with $t<k$. Only the encoded inputs are promised to meet one of the two residue conditions. Along slot $i$ the odd count at this gate is exactly
$$
                  k/2+p'_{\pi(i)}-p_i.                                \tag{2}
$$
In particular $a_0=k/2+p_0'-p_0$. All choices in the gate can be fixed deterministically using [DERANDOMIZATION](DERANDOMIZATION.md) or simply by selecting one successful construction per state and gate type. The next compiler state depends on the neighboring pair and the old state alone. The swap bit changes the permutation of occupants and the packed constant in (1).

## 2. Infinite control sequences

Fix any infinite schedule of neighboring pairs. For each sequence of swap bits, compose (1) successively. After $g$ gates the image of $\mathbb Z_2$ is a residue class of modulus $2^{K_g}$, $K_g$ the sum of those gate lengths. The classes are nested and $K_g\to\infty$, so the input $Z_0\in\mathbb Z_2$ is unique. Different sequences give different inputs, by the distinct residue classes at the first differing gate. The same holds starting at any reachable compiler state.

Assume now that the neighboring-pair schedule is eventually periodic. The compiler states and hence the templates in (1) are eventually periodic independently of the swap bits. If the bits are eventually periodic too, the inverse affine maps are eventually periodic. Their repeating product has slope divisible by a positive power of two. Solving the affine fixed-point equation and composing the finite prefix gives a rational 2-adic $Z_0$.

Conversely, if $Z_0$ is rational of odd denominator $q$, all values in the physical records have denominators dividing $q$. Indeed the initial records are $3^{iD}Z_0$ and applying $T$ to a rational with denominator $q$ preserves that denominator bound by parity. All these values are bounded in the usual real norm at gate boundaries. Equation (2) bounds each odd count by $0.6 k$ for large $w$, so the real multiplier is at most $(3^{0.6}/2)^k<1$. The additive contributions are bounded by a fixed constant for this width because the gate lengths are uniformly bounded. Thus $Z$ at the successive gates ranges over a finite set. From the compiler state, the schedule phase and $Z$, the control bit is uniquely read modulo $2^k$ by (1), and then (1) determines $Z'$. A deterministic transition on these finite data is eventually periodic. This proves the equivalence on this coding family alone. No general rational periodicity assertion is needed.

## 3. Excluding ordinary integers

For any schedule and bit sequence, cumulative odd counts over whole gates differ from half the elapsed time by $O(wD)$ by (2), since the position errors telescope along every occupant. Partial gates cost $O(F)$. Hence on **every** physical interval of length $l$, each arm has $l/2+O(F)$ odd departures.

Suppose $Z_0$ is a positive ordinary integer. Then all $3^{iD} Z_0$ are positive integers. Until an arm enters $\{1,2\}$ it has values at least three, so each odd step multiplies by at most $(3+1/3)/2$. If an arm stayed outside the pair indefinitely, its height at time $t$ would be at most
$$
   3^{iD} Z_0\,2^{-t}(10/3)^{t/2+O(F)}\longrightarrow0,
$$
impossible. Eventually every arm would be in $\{1,2\}$. At every programmable seven-step switch the two selected inputs must have residues $74,75$ or $75,76$ modulo 128, which is then impossible.

For negative integer $Z_0$ the negative half-line is invariant and odd steps multiply magnitude by at most $3/2$. The same argument forces magnitude to tend to zero without reaching it. Zero cannot supply even the first switch. Thus **the infinite code contains no ordinary integers of either sign**. This uses the program's own schedule of count changes and active switches. A different simulation mechanism could behave differently.

## 4. A quantitative finite obstruction

For any positive ordinary seed $x$ in the first $g$ gate cylinders of this compiler, write $K=K_g$. Uniformly in $g$,
$$
 \log_2 x\ \ge\
 \left(1-\tfrac12\log_2 3\right)K-O(F+\log(2+K)).                        \tag{3}
$$
This estimate constrains the time a single finite seed can sustain the scheduled computation. It concerns this encoding, with no ascent or readout padding.

Indeed, choose one initial occupant $3^{iD}x$ active at the last switch. Just before that switch, at $t=K-O(F)$, its value is outside $\{1,2\}$. So are all preceding values of this arm. If there has been no repetition through $t$, set $s=t$. Otherwise let $s$ be the first entry into the eventual cycle, of period $a$, with $s+a\le t$. On each complete lap the count of odd departures is at least $a/\log_2(10/3)$ by the product of multipliers. This density strictly exceeds $1/2$. Since the full segment of $\lfloor(t-s)/a\rfloor$ laps has discrepancy only $O(F)$, its length is $O(F)$. It accounts for at least half of $t-s$, so $s=K-O(F)$ also in this case.

The values $y_j$ for $0\le j<s$ are distinct positive integers. With $u$ odd departures there,
$$
 1\le y_s=3^{iD}x\,2^{-s}3^u
       \prod_{\substack{j<s\\ y_j\ {\rm odd}}}
            \left(1+\frac1{3y_j}\right).
$$
The logarithm of the product is $O(\log(2+s))$ by the harmonic sum. Substitute $u=s/2+O(F)$ and $iD=O(F)$ to prove (3). The repeat case makes this argument independent of whether nontrivial positive cycles exist.

For a different outcome when the additive constant of the integer map may vary, see [cyclic compilers](CYCLIC.md).
