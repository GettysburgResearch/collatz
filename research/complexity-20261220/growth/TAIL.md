# A uniform tail and a sharp count with unlimited incoming time

**Proposed result, 20 December 2026.** Use the shortcut map and write $\lambda=\log_2 3$, $p=1/\lambda$, $H=h_2(p)$ and $M_n=2^{Hn}(1+n)^{-3/2}$. Two consequences of choosing the contributing blocks **adaptively** are as follows. The arithmetic input is ineffective.

1. There are absolute $C,c>0$ such that for all integers $n\ge1$ and $s\ge0$,
   $$
      \#\{0<x<2^n:T^i(x)\ge x/2\ (0\le i\le n+s)\}
                         \le C M_n \exp(-c\min(s,n)).             \tag{1}
   $$
2. The number of positive $x<2^n$ staying **strictly** above $x$ through step $n$ at all positive dates and satisfying
   $$
       T^i(x)\ne T^j(m)\qquad
         (0<m<x,\quad 0\le i\le n,\quad 0\le j<\infty)
   $$
   is $\asymp M_n$ as $n\to\infty$. Equivalently a positive proportion, in this cumulative sense, of the strict growth survivors at the bit horizon are the **least positive ancestors** of their endpoints, with ancestors at every depth allowed. A fixed number of top octaves suffices.

There are no free digits beyond the input length in (1). A bound of the form $2^{Hn}\exp(-cs)$ with an extra power of $n$ would not give the second assertion by the proof below. The argument combines [sliding separation](../logspace_audit/SLIDE.md), [conditional XOR](XOR.md), [the critical ballot bounds](../logspace_audit/CRITICAL.md), [the early-arrival theorem](../logspace_audit/SHARP.md) and the [last entrance argument](TRANSITION.md). We give the needed sliding argument explicitly, including the direction of exposure for the two random blocks.

## 1. A deterministic choice available from the right

It suffices to treat $s$ larger than a sufficiently large constant and $s\le n/100$. Smaller $s$ need only the ordinary ballot estimate below. For larger $s$ use monotonicity at $\lfloor n/100\rfloor$ and reduce $c$. Write $D=\lfloor .99s\rfloor$. Fix the total count $q$ in the first $n$ positions with $\lambda q-n\ge -2$. Given an $n$-letter parity word of this count, consider a block of length $D$ ending $f$ positions from the right. Let $a_f$ count the ones in the final $f$ letters. In the representation of $T^n x$ modulo $3^q$, the contribution of this block is
$$
              A_f=\left[2^{-(D+f)}3^{a_f} C(w)\right]_{3^q}
$$
with $C$ the additive numerator from [XOR §1](XOR.md). The reduced representative is taken in $[0,3^q)$.

Call a location good if there are **no** nonzero integers $v,C$ satisfying
$$
  3^{q-a_f}v+C\equiv0\bmod 2^{D+f+s},
     \qquad |v|\le2^{D+f}+1,\qquad |C|\le2^{.995s}.              \tag{2}
$$
This property is known from the right suffix alone when $q$ is fixed. For all sufficiently large $n$ each of the following intervals of possible $f$ contains a good location, uniformly in the word and $s$ in range:
$$
                 [n/6,n/4],\qquad [n/3,5n/12].
$$
In fact the proof only needs $a_0=0$ and increments 0 or 1 in $a_f$.

Suppose every location in one interval is bad and select one pair at each. At adjacent $f,f+1$, write $e=a_{f+1}-a_f$. By (2),
$$
                 2^{D+f+s}\mid v_{f+1}C_f-3^e v_f C_{f+1}.
$$
The absolute value on the right is at most $8\cdot2^{D+f+.995s}$, less than the modulus for large enough $s$. Thus $3^{q-a_f}v_f/C_f$ is the same rational number throughout. Let $l,r$ be the first and last integer in that interval. Put $U=3^{q-a_l}v_l$, $V=C_l$. The 2-adic order of $(U+V)/V$ is at least $D+r+s-.995s$ by the final pair. Use the forms $U,V$ at infinity and 3, and $U+V,V$ at 2 as in XOR. The product of the six absolute values is at most
$$
       (2^{D+l}+1)2^{.995s} 2^{-(D+r+s-.995s)}
                   \le 2^{1+l-r+.99s}\le 2^{-n/20}
$$
for large $n$. The height is at most $2^{4n}$. Also $q-a_l\ge p(n-2)-5n/12$, so $|U/V|$ tends to infinity. The [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) rules this out uniformly. Here the saving is proportional to **n**, even when $s$ grows arbitrarily slowly or is a large fixed number.

On a good block, with its count fixed and $0\le C(w)\le 2^{.995s}$, the map $w\mapsto A_f\bmod 2^s$ is injective. Indeed equal residues give $3^{a_f}2^s d$ for the difference of the two contributions since $3^{a_f}$ divides both. Thus
$$
          2^{D+f+s}d=3^{q-a_f}v+C(w)-C(w'),\qquad
          |2^sd|<3^{q-a_f}.
$$
Distinct words have distinct numerators at fixed count. The bound on the difference precludes $v=0$ and implies the bound on $v$ in (2). This contradicts goodness.

## 2. Cost of a biased next block

Use independent Bernoulli-$p$ symbols temporarily. Scan the first interval of suffix lengths above, in order of **increasing** $f$, until a good location. Take the next block of $D$ still unexposed letters and reveal only its count. Continue right to left until the first good location of the second interval and take its block the same way. Never inspect the interior of a selected block to choose its location. The first block's count suffices for every later test. The windows are disjoint, and even the leftmost block lies strictly to the right of the midpoint for large $n$. For fixed external letters and fixed block counts the two interiors therefore have the independent uniform laws on the respective count classes. Conditioning on the required total $q$ does not alter this statement. It is important that the rule can also be run with provisional $q$ on a word of any actual count.

Call a block regular if every prefix count differs from $p$ times its length by at most $.0005s$. Each newly selected block before its count is exposed is independent Bernoulli-$p$, hence irregularity costs $O(e^{-c_1s})$ by Hoeffding and a union bound. On regular blocks $C(w)\le D2^{D+.001\lambda s}<2^{.995s}$ for sufficiently large $s$, by the suffix formula, and the proportion of ones is in $[.629,.632]$.

Here is a uniform conditional estimate. Fix the external letters and the two counts consistent with $q$. Among independent uniformly chosen words of these counts, the probability that **both** are regular and $T^n x$ has at least $.625s$ odd departures in its next $s$ steps is $O(e^{-c_2s})$. The first $n$ bits of parities identify the unique $0\le x<2^n$, using $T(0)=0$ for this counting convention.

Indeed contributions of all remaining letters are fixed, since all counts between the fixed segments are known. Write $T^n x=A+B+\mathrm{constant}$ as an integer, where $A,B$ are the chosen contributions and a bounded number of wraps by $3^q$ are possible, as in XOR. For one wrap take the uniform law on the qualifying pairs and let $M$ denote their log count in bits. Write $S$ for the log product of the two full binomial class sizes. For nonempty qualifying sets and large $s$, $S\ge 1.87s$ by the entropy estimate on $[.629,.632]$ and Stirling's formula. The two injective maps just proved give zero multiplicity loss in [XOR (6)](XOR.md). Use $t=.15,\ u=\tanh t<.15$ in that elementary inequality. The required sign sum is at least $.25s$. Thus
$$
 \begin{split}
         .25t s
          &\le s\ln\cosh t+(\ln 2)[S-M+u(2s-S)]\\
          &\le .01125s+.694(S-M)+.694\cdot .15\cdot .13s .
 \end{split}
$$
Here $\ln\cosh t\le t^2/2$. Consequently $S-M>.01s$. Summing the bounded number of wraps proves the conditional estimate. The proof uses independence only before restricting the two count classes.

## 3. Recover the full ballot prefactor

Discard $x<2^{n/2}$ at negligible cost in the range $s\le n/100$, reducing $c$ as needed. If $T^i(x)\ge x/2$ through $n+s$, every prefix score $V_i=\lambda Q_i-i$ through that date is at least $-2$ for large $n$, by the multiplicative correction bound $\exp(2(n+s)/(3x))$. For the first $n$ letters of count $q$ put $v=\lambda q-n$. The reciprocal of a word's Bernoulli-$p$ mass is
$$
                 2^{Hn} ((1-p)/p)^{v/\lambda}.
$$
For $v>.003s$, the usual ballot estimate $O((1+\max(v,0))n^{-3/2})$ at fixed $q$, multiplied by this reciprocal and summed over $q$, gives the required exponential tail. The same sum over all $v\ge-2$ proves the bound needed at bounded $s$.

For $-2\le v\le .003s$ survival forces at least $ps-(v+2)/\lambda\ge.625s$ odd departures after $n$ for large enough $s$. Work under the independent Bernoulli law, keeping this particular $q$ as the provisional count. Three costs outside the two selected blocks supply the prefactor.

* The first $\lfloor n/8\rfloor$ letters must stay above score $-2$, at cost $O(n^{-1/2})$.
* Reading the last $\lfloor n/8\rfloor$ letters backwards with negated increments, starting at $v+2$, one must remain nonnegative, at cost $O((v+3)n^{-1/2})$.
* Reserve a further $\lfloor n/8\rfloor$ letters immediately after the first interval of letters. They are untouched by the search. Once all other counts have been exposed their total must take a prescribed value, at cost $O(n^{-1/2})$ by the maximum binomial atom.

The first two estimates are the forward and reverse bounds of [Critical §5](../logspace_audit/CRITICAL.md). To see the multiplication explicitly, first expose the two end intervals, then run the scan revealing counts of the selected blocks. For an irregular block its exponential cost can be charged at selection, before any total constraint, and the reserved count is imposed independently afterward. For regular blocks expose all other letters, first imposing the reserved count using the two block totals. Their interiors are still uniform within their count classes, so the conditional exponential estimate of §2 applies. We have dropped every other prefix restriction. In either case the probability at fixed $q$ is $O((v+3)n^{-3/2}e^{-c_3s})$. Summing with the reciprocal weight proves (1).

## 4. From an exponential tail to unrestricted ancestors

Let $B_n$ be the positive starts below $2^n$ excluding every smaller meeting at $j\le i\le n$. By [Sharp](../logspace_audit/SHARP.md), $|B_n|\gg M_n$ and $T^n$ is injective on $B_n$. The upper bound for all growth survivors follows from (1). Temporarily allow the competitor to run through $3n$, requiring a meeting at the **terminal** target date $n$. This restriction on the target is removed below.

For each $x\in B_n$ with such a smaller partner choose the least launch $m$ reaching $T^n x$ at some $j\le3n$. We must have $j=n+d$ with $1\le d\le2n$. The trajectory of $m$ cannot fall below $m$ through $j$ by minimality. For each fixed $m,d$ there is at most one $x$ by injectivity. By (1), partners with $d>K$ account for at most
$$
              C M_n\sum_{d=K+1}^{2n}e^{-c\min(d,n)}
$$
starts. Choose a sufficiently large absolute $K$ so that for all large $n$ this is less than half the lower bound for $|B_n|$.

Send each remaining $x$ to this $m$ if a partner exists, and to itself otherwise. At most $K+1$ launches go to any one image. Every image $m$ grows weakly through $n$ and has **no smaller ancestor of $T^n(m)$ through $2n$ steps**. Indeed such an ancestor would also reach $T^n x$ after at most $2n+d\le3n$ steps by following the last $d$ steps from $m$, contradicting minimality. The same holds for an unchanged image with $d=0$. There are therefore $\gg M_n$ different images. Drop the negligible number below $2^{.9n}$. The remaining growth is strict by the fixed logarithm bound of [Full clocks §1](FULL_CLOCKS.md) and the multiplicative correction.

An earlier meeting with both clocks at most $n$ advances to a meeting at target date $n$ with competitor clock at most $2n$. Thus these images have injective terminal map. To remove the competitor bound altogether, discard images not falling below half their launch by $2n$, an exponentially small fraction by (1). For any remaining image whose endpoint has a smaller ancestor, take the last value $w$ below the launch on that incoming path. Its time to the endpoint exceeds $2n$, so $w$ has no descent through $2n$. By [last entrance](TRANSITION.md) the first drop of $w$ occurs within $2n$ further steps and specifies, together with a distance in that range, at most one target. Equivalently apply [the Lean counting theorem](../lean/LastEntrance.lean) at $t=n$, $B=2n$ and $K=2n$. Here the finite hypothesis needed for the count is precisely exclusion of earlier arrivals at the terminal date through $2n$ competitor steps. In total at most $O(nM_n e^{-cn})$ images are lost.

Finally, $O(M_l)$ is an upper bound for the number of such launches in octave $l\le n$ by (1) at $s=0$. The geometric sum outside a large fixed number of top octaves is arbitrarily small compared with $M_n$. This proves the second assertion.

## 5. An exhaustive finite check

Run `python3 -B growth/check_unlimited.py` from the packet root. Below $2^{18}$ the following counts include every positive launch. Strict growth requires every positive date through the listed date to be above the launch. The least-ancestor column imposes strict growth and excludes every smaller launch at every incoming time. The last column only asks for height at least half the launch.

| Target date | Strict growth | Also least ancestor | At least half |
|---:|---:|---:|---:|
| 18 | 7,495 | 2,222 | 23,538 |
| 27 | 3,443 | 1,000 | 11,635 |

The script processes launches in increasing order and records each new state's smallest source. It stops extending a trajectory only at a state whose entire future is already recorded. It checks the cycle of 1 directly and would fail on any new cycle encountered. Thus the incoming clock is genuinely unrestricted for this finite launch range. A second enumeration compares the visited sets directly for launches below 256. These counts do not establish the asymptotics or bound their threshold.
