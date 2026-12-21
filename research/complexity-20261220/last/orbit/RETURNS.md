# Faster error growth for fixed machines

**PROPOSED.** Use the machines in [Phase §1](PHASE.md) and notation of [Escape §§2–4](../../strike/ESCAPE.md). For every fixed positive integer $K\ge sk$, the number of errors on any escaping prefix of length N is
$$
             \gg_K \log N\cdot(\log^{(2)} N)^{1/(10^8 K)}
$$
for sufficiently large N depending on K and the launch. This proof uses the quantitative arithmetic argument of Escape. It gives a faster rate than Phase (1) at fixed size. The gain is that only $8K$ multiplicative generators are needed even when the number of machine errors grows.

## A local obstruction

Fix an integer A sufficiently large depending on K, and set
$$
 r=A^{30},\quad M=r^{1000K},\quad G=M^{10000},\qquad P_*=2^{M^{1000}}.
$$
Consider $n\ge G$, $L=An-\lceil An/4\rceil$, and a word of L shortcut parities from y with
$$
             \log y\le n+2+\lceil An/4\rceil,\qquad
             T^i y\ge 2^n\quad(0\le i\le L).
$$
Suppose a machine makes at most A errors on that word. We construct the data of Escape (5) with $B=2$, our r and at most $8K$ generators. Then fewer than $P_*$ such samples with successive n ratios at least G can exist.

For clarity on this last implication, use exactly Escape §§3–4, retaining the degree cutoffs $r^8,r^{16}$ and replacing the bound on the number of monomials by
$$
              (1+r^{16})^{8K}< M/r.
$$
This suffices for the grid dimension. The proof of Escape (9) still works since $(1-r^{-3})^{-r^8}>(1+r^{16})^{8K}$. The number of patterns is still at most $2^{M^{100}}$ by the same elementary count, with at most $r^8$ terms and at most r amplitudes. The height, grouping, product and rank arguments require only these bounds, the conditions of Escape (5), and $M$ exceeding the fixed polynomial bounds there. The original exponential-in-r formula for M is no longer required.

## The ideal input

By Phase §2 we can erase the A mistaken dates and at most k exceptional intervals of constant active count. Indeed $2^n\ge P(An)$ for n in this range. Each exceptional interval consists of inactive symbols apart from a possible final active symbol. Retain those erased parts as singleton letters and constant runs, splitting at their boundaries. The remaining $O_K(A)$ clean runs have true labels matching the ideal rotation on active counts. Within a clean run, split off any terminal inactive symbols as a constant run. Each remaining active-count label now produces at most s output bits, ending in an active bit. Otherwise a machine state before the terminal active output would repeat at this label and force inactivity forever. Thus on these runs we have a deterministic transducer from consecutive labels of the ideal rotation, producing between one and s bits per input. The runs use disjoint intervals of active counts, since each of their last inputs triggers an active bit.

Let q be the largest convergent denominator of the ideal rotation number modulo one at most $n/A^4$, and Q the next denominator. We consider two cases.

### Case 1. $q\ge n/A^{20}$

Write p for the preceding denominator, and $\delta=\|p\alpha\|$, $\epsilon=\|q\alpha\|$. Reverse the circle if necessary so the q-step displacement is $+\epsilon$ and the p-step displacement is $-\delta$. The first return to $J=[0,\delta)$ takes q or $q+p$ steps, according as $u+\epsilon<\delta$ or not for $u\in J$. Indeed every smaller positive time than q has displacement of norm at least $\delta$ by best approximation. In the second case no intervening time $q+j$, $0<j<p$, works since $\|j\alpha\|\ge\delta+\epsilon$ by best approximation at the denominator before p and the continued-fraction recurrence. At $q+p$ the new point is $u+\epsilon-\delta$. Every orbit hits J in both directions by density, hence successive hits have spacing at most $2q$ everywhere.

The entire list of labels on a return word takes at most $8k$ possible values as a word. To see this, split J at the one return-time cut and all translates of label endpoints by $-i\alpha$ for $0\le i<2q$. In each of the two q-blocks of indices each endpoint contributes at most one point in J by spacing at least $\delta$. Counting singletons separately, including the left edge of J, gives at most $2(2k+2)\le8k$ possibilities. With starting state, the resulting output words form a dictionary of at most $8sk$ types of lengths between q and $2sq$. At the ends of each clean run there are at most two partial words of lengths at most $2sq$. The total number of full-word occurrences is at most $An/q\le A^{21}$.

### Case 2. $q<n/A^{20}$

The ideal labels on the whole interval of active counts differ from their q-shift at most $O(k(1+An/Q))=O_K(A^5)$ times. Indeed a difference requires the earlier point within $1/Q$ of a cut. In each block of Q positions there are $O(1)$ such points per cut by comparison with the Q-grid. Splitting the clean input runs just before the later position of every mismatch produces $O_K(A^5)$ pieces of q-periodic input. On any such piece the transducer output consists of a transient of length $O_K(q)$ and a periodic segment of period $O_K(q)$. If the input has fewer than s full q-blocks the whole output can be transient. Otherwise among the first $s+1$ states at q-block boundaries two agree, so the repeated input and determinism give the assertion including any final partial block.

## The arithmetic data

In both cases there are $O_K(A^5)$ pieces outside the full dictionary runs, counting each short arbitrary word or each periodic segment as one piece. Every short length and every period is $O_K(q)$. In Case 1 the sharper piece count is $O_K(A)$ and the only periodic segments needed are constant runs. The dictionary is empty in Case 2.

Use the inverse-offset expansion of Escape §2 with $m(i)=2^i3^{-Q_i}$, where $Q_i$ counts odds before date i. A short word U starting at i contributes $m(i)g_U$. A periodic segment contributes the two endpoint terms of Escape §2, using the rational fixed points of its initial and terminal period phases. A final incomplete period is allowed, by rotating the fixed point as in Escape. Let D be the product of all their odd denominators, so $\log D=O_K(A^5q)$ in Case 2 and $O_K(A)$ in Case 1. Multiply all terms by D, and put $Y_0=Dy$. The short and periodic contributions each use a separate amplitude containing the entire scaled term, including its prefix multiplier. Omit zeros.

For a run of consecutive full dictionary words starting at i use a **separate copy per run** of each required amplitude
$$
                            D m(i)g_U.
$$
At each occurrence the remaining factor is a monomial in the dictionary multipliers $m_U=2^{|U|}3^{-Q_{|U|}(U)}$, of degree at most $A^{21}$. Thus there are at most $8K$ generators. The prefix multiplier absorbed into the amplitude costs nothing in c because it is a unit. The number of amplitudes is $O_K(A^5)$, or $O_K(A)$ in Case 1. The number of terms is $O_K(A^{21})$.

All these amplitudes are S-integers. The bounds in Escape §2 give heights $O_K(An)$ including the prefix multipliers. In Case 1 the sum of the costs apart from $Y_0$ is $O_K(A(q+A))=o(n)$ as A grows. In Case 2 it is $O_K(A^{10}q)=o(n)$, including the repeated payment for D. Also $\log D=o(n)$. Every actual correction term is smaller in absolute value than $2^{-n/4}|Y_0|$ since $m(i)\le 2y\,2^{-n}$ by the high trajectory, and each individual unscaled offset or phase point has log height $O_K(q)$. With the signs of the inverse expansion subtracted,
$$
 W=D m(L)T^L y\ne0,\qquad
 w=L+v_2(T^L y)-v_2(y)\le rn,\qquad
 w-\sum c(Y_b)\ge L-\log y-o(n)>n/4 .
$$
All inequalities required by Escape (5) follow.

## Summing

The separated-sample obstruction bounds the number of possible dyadic exponents j with $n=2^j$ by $(2+\lceil\log G\rceil)(1+P_*)\le 2^{A^{4\cdot10^7 K}}$, including the small n. Take $A=\lfloor(\log^{(2)} N)^{1/(10^8 K)}\rfloor$, so this is $o(\log N)$. As in Phase §4, if the maximum bit length is at most $\sqrt N$ use Phase (2). Otherwise take the same upward crossings at the same separated exponents. The later portion starting $\lceil An/4\rceil$ steps after each crossing is precisely a segment satisfying our size and floor hypotheses. Outside the exceptional exponents it must incur more than A errors. The disjointness argument of Phase §4 completes the proof.

