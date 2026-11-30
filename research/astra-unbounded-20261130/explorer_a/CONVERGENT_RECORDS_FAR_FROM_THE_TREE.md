# Long bounded record segments in known convergent sources can have linear tree distance

**SOURCE-QUALIFIED written theorem.** Use the positive shortcut map and the complete language of ordinary parity words ending at 1, including all lengths and the empty word. Write \(D_1(N;x)\) for the Levenshtein distance of the first \(N\) symbols from this language, \(r=\log_3 2\) and \(h=H_2(r)\), with binary entropy in bits.

For every \(\epsilon>0\) and every sufficiently large \(N\), there are at least \(2^{(h-\epsilon)N}\) **distinct, known-convergent** positive integers \(x\) with all of the following properties. Constants allow dependence on \(\epsilon\).

* Their first \(N\) bits have a common grade \(a=rN+O_\epsilon(1)\). For every \(1\le i\le N\), \(x<T^i x\le C_\epsilon x\), and the endpoint exceeds every preceding height.
* \(D_1(N;x)>N/10\). This lower bound occurs while the total uncorrected multiplier \(3^a/2^N\) is bounded above and below independently of \(N\).
* All the sources first reach 1 at the same raw clock \(N+O_\epsilon(N)\) and with the same total odd count. There are \(X_N=\exp(\Theta_\epsilon(N))\) and \(c_\epsilon>0\) for which every source lies in \([(1-e^{-c_\epsilon N})X_N,X_N]\).

These are changing sources and horizons. Every one of their own distances is at most one sufficiently far down its trajectory. The result excludes a uniform \(o(\log x)\) bound at all horizons even on the standard basin. It exhibits a finite no-descent, bounded-excursion record regime in which a source-uniform \(o(N)\) cost is impossible. The \(O_x(\log N)\) criterion for fixed sources stays open.

## Count the comparison arms before choosing the sources

For a binary word \(w\) of length \(N\) and grade \(a\), its uncorrected multiplier is \(g(w)=3^a/2^N\). A substitution changes \(g\) by a factor of at most three in either direction. An insertion or deletion changes it by a factor of at most two. If \(v\) is the ordinary word of a path from \(y\) to 1 and its distance to \(w\) is at most \(s\), positivity gives \(1\ge yg(v)\), so
\[
                         y\le 3^s/g(w).                                \tag{1}
\]
Each \(y\) supplies at most one word at each comparison length \(m\in[N-s,N+s]\).

For each such word, the number of possible \(w\)'s within \(s\) edits is at most
\[
                         (s+1)4^s {N+s\choose s}
\]
when \(s\le N/10\). Indeed an alignment from the known comparison word to \(w\) has at most \(N+s\) columns. Record the positions of edited columns and, at each, a deletion, a binary substitution (the flipped bit is determined), or one of the two inserted bits. This decodes by copying every other consumed bit including the terminal unedited suffix. Only valid encodings count. The binomial factor is increasing in the number of selected columns up to \(s\).

In particular, for every collection of words with \(g(w)\ge1\), the total number covered at \(s=\lfloor N/10\rfloor\) is at most
\[
                 (2s+1)(s+1)12^s {N+s\choose s}
                 \le 2^{(0.843+o(1))N}.                               \tag{2}
\]
The exponent from binary entropy is \((\log_2 12)/10+(11/10)H_2(1/11)<0.843\). Since \(h>0.94\), this is exponentially smaller than the critical-grade family below. The minimization over paths has not been truncated to an assumed depth; the length restriction is forced by distance.

## Many words stay above their start and finish at a record with bounded gain

It is enough to treat sufficiently small fixed \(\epsilon\). Fix a block size \(L\) large enough that either of \({L\choose\lfloor rL\rfloor}\) and \({L\choose\lceil rL\rceil}\) exceeds \(2^{(h-\epsilon/4)L}\). This follows from the usual binomial entropy estimate as \(L\to\infty\). Use \(4L\) ones at the beginning, then \(J=\lfloor(N-8L)/L\rfloor\) blocks of length \(L\), then \(N-4L-JL\) ones (between \(4L\) and \(5L-1\)). In block \(j\) use exactly \(\lfloor rjL\rfloor-\lfloor r(j-1)L\rfloor\) ones in an arbitrary order. The grade of the full word is the same for all choices and differs from \(rN\) by a bounded amount. There are at least \(2^{(h-\epsilon/2)N}\) choices for large \(N\).

Write \(g_i\) for the multiplier of its first \(i\) letters. At block boundaries the multiplier relative to the start of the core is between \(1/3\) and 1. Inside a block the additional factor belongs to \([2^{-L},(3/2)^L]\). With the fixed leading ones, \(g_i\ge1\) for all \(i\), taking \(L\) large. The terminal multiplier strictly exceeds every earlier \(g_i\): the final ones take it above the core maximum \((3/2)^{5L}\), since \((3/2)^{8L}/3>(3/2)^{5L}\). The final run increases strictly. Also \(\max_i g_i\le G_L\), a fixed constant.

For a positive ordinary realization \(z_0=x\), the exact quantity \(z_i/g_i\) starts at \(x\) and increases by \(1/(2g_{i+1})\) on an odd bit, staying fixed on an even bit. The first bit is odd, so \(z_i>x\) for \(1\le i\le N\). The terminal maximum of \(g_i\) gives a strict terminal maximum of \(z_i\). When \(x\ge N\), \(z_i\le G_L(x+N/2)\le(3/2)G_L x\). Delete the words counted in (2). At least \(2^{(h-\epsilon)N}\) remain for all large \(N\).

## Simultaneous physical realization with one first-hit clock

The following construction operates on every length-\(N\) word of the same positive grade \(a\). Use the outside **written** modular inverse routing theorem of Weaver and Wren. At precision \(a\) there is a common number \(B=O(a+1)\) of inverse odd steps with total raw valuation exactly \(2B\), routing **any supplied** positive odd ternary unit to any prescribed unit class modulo \(3^a\) through actual positive odd units. The total is fixed across both the class and the supplied target. [Weaver and Wren, *Hierarchical Syracuse renewal and linear valuation budgets for modular routing*, v2, Theorem 8 and (81)–(83)](https://rstation.ai/problems/collatz/papers/48)

For a prescribed binary word write its formal affine action as \(T_w(z)=g(w)z+\beta_w\). One has \(0\le\beta_w\le(3/2)^a-1\): starting at zero, a formal odd step multiplies one plus the current value by \(3/2\); an even step can only decrease it. Its cleared intercept \(C_w=2^N\beta_w\) is an integer prime to three, since modulo three only the last odd position contributes a power of two. Thus \(z\equiv 2^{-N}C_w\bmod3^a\) is a unit class. For any positive integer in this class there is an actual positive inverse path with word \(w\) reaching \(z\). Full divisibility first ensures that the last inverse odd step is integral (after undoing trailing even steps). Inductively substitute that integer and cancel one factor of three. Even inverse steps double a positive integer, and any integral odd inverse maps a positive integer to a positive odd integer. Hence all branches replay, and the realized source is \((z-\beta_w)/g(w)\).

Choose \(e\equiv4\bmod6\) between \(3(B+a+1)\) and \(3(B+a+1)+6\). Set \(b'=(2^e-1)/3\). It is a positive odd ternary unit, with first visit to 1 after \(e\) shortcut steps and one odd departure. Route from \(b'\) to the class just prescribed, obtaining a positive \(z\) with \(T^{2B}z=b'\), grade \(B\). For its forward routing word \(v\), the same intercept bound gives
\[
 z=(4/3)^B(b'-\beta_v),\qquad 0\le\beta_v\le(3/2)^B-1 .
\]
The required source therefore satisfies
\[
 X_N=\frac{(4/3)^B b'}{g(w)},\qquad
 \frac{x}{X_N}=1-\frac{\beta_v+(3/4)^B\beta_w}{b'}.                   \tag{3}
\]
The quantity \(X_N\) depends only on \(N,a\). In our chosen critical band \(g(w)\) is bounded above and below. Since \(B=O(a+1)\) and \(a=rN+O_L(1)\), the explicit choice of \(e\) makes \(\log X_N=\Theta(N)\) and the last fraction in (3) is \(O(e^{-cN})\). This gives the stated shell (adjust \(c\) for the fixed factor). Distinct words correspond to distinct initial positive integers by determinism. Their common path has \(N+2B+e\) steps and \(a+B+1\) odd departures. None can visit 1 before reaching \(b'>2\), because the forward orbit from 1 consists only of 1 and 2. The explicit last arm first hits 1 at its end.

For any word, without prescribing the shell or first-hit clock, one may route directly from a fixed odd unit \(b\) at precision \(a\), lift the word, and reach \(b\) after an appended \(O(a+1)\) steps. For \(a=0\) use the explicit source \(2^N b\). This is a genuine finite-word upper construction, with varying initial source. General affine extension through ternary routing and transport at a common clock are prior work. The use here is to place an exponential family of bounded critical records outside a specified edit cover, already inside the ordinary tree of 1. [Prior synchronized-cylinder transport, cc8b7fde](https://github.com/GettysburgResearch/collatz/blob/cc8b7fde46dbb875d456a08ec5d61e9ea16898fb/research/synchronized-long-basin-blocks-20261124/README.md) · [Earlier convergent-cylinder construction, 9c33e50d](https://github.com/GettysburgResearch/collatz/blob/9c33e50df6b5f55a4f00921753f3260e1b187f92/research/astra-phase-and-cycle-20261124/README.md)
