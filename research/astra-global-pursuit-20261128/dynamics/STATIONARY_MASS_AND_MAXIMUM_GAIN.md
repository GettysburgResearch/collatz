# Comparing a finite inverse mass with the largest single gain

On an odd target \(y\) let \(W_m(y)\) be the sum of the gains \(A_w=3^m2^{-S(w)}\) of its legal inverse words of exactly \(m\) odd steps. Let \(B_m(y)\ge1\) be the maximum among the gains through at most \(m\) odd steps, and \(G(y)=\sup_m B_m(y)\). The first two functions depend only on \(y\bmod3^m\). For an ordinary odd target every legal word is a genuine positive inverse word. Allowing initial even divisions in an incoming shortcut word preserves the maximum. Write \(h(y)=\lim_m W_m(y)\) and let \(\alpha>0\) be any uniform lower bound for \(h\) on the positive odd ternary units. Its existence and the harmonicity of \(h\) are the published inputs used in [FINITE_ATOM_FLOOR.md](FINITE_ATOM_FLOOR.md). The constants below use this normalization.

## From a finite ternary cylinder to whole ordinary inverse trees

Fix a ternary unit cylinder \(c\bmod3^m\), \(m\ge1\), and denote its values of \(W_m,B_m\) by \(W,B\). In every sufficiently large octave a limiting lower proportion at least \(3/4\) of its positive odd completions satisfies
\[
 h(y)\ge\frac\alpha5 W,\qquad
 G(y)\le 2\max\{B,\sqrt{BW}\}.                                      \tag{1}
\]
The first inequality in fact holds at every positive completion. Expand the positive harmonic identity to depth \(m\). For a terminal source divisible by three, increase its last inverse exponent by two. The replacement source \(4x+1\) is a unit and its word's gain is one fourth as large. This injection proves that at least \(W/5\) belongs to unit terminal sources.

For the second assertion write \(S_2=\sum_{w:\, |w|_{\rm odd}=m} A_w^2\le BW\). Conditional on the chosen ternary cylinder, the endpoint after any such prescribed inverse word is ternary Haar. All prefixes through \(m\) odd steps have gain at most \(B\). The Haar bound \(\pi(G>u)\le u^{-2}\) and a countable union bound give
\[
   \pi(G>L\mid c\bmod3^m)\le S_2/L^2,\qquad L\ge B .
\]
One may use \(2\max(B,\sqrt{S_2})\) in (1). To transfer to ordinary completions, truncate the gain search at raw time \(J=\lfloor(3/5)\log_2Y\rfloor\) on \([Y,2Y)\). The truncated test is periodic modulo \(3^J=o(Y)\), also along the specified odd progression for fixed \(m\). A later positive arrival with gain exceeding \(L\ge1\) comes from a source at most \(2Y\). The all-clock image estimate bounds the number of its possible targets in the octave by \(O((1+J)(Y2^{-J/40}+2^J))=o(Y)\). This is negligible relative to the fixed cylinder. This step lets \(Y\) tend to infinity after fixing \(m\).
[Weaver 178/v1, Haar maximal gain](https://rstation.ai/problems/collatz/papers/178/v1)
· [All-clock ordinary target estimate, source commit bdc5bad4](../arithmetic/ALL_CLOCK_ADJACENT_TARGETS.md)
· [earlier signed-cylinder application](POSITIVE_GAIN_CALIBRATION.md).

Consequently boundedness of \(W_m/B_m\) over **all** finite unit cylinders and depths is equivalent to boundedness of \(h/G\) over the positive odd units. A finite bound passes to each positive integer by the scalar limit. Conversely, if \(h\le C\alpha G\) everywhere on those integers, (1) gives
\[
       W/B\le\max\{10C,100 C^2\}.                                    \tag{2}
\]
This includes the complete inverse tree of each integer and does not assume a quantitative rate for the scalar limit.

## A certified large ordinary ratio

Take \(\theta=\log_2 3\), \(S_i=\lceil i\theta\rceil\), and prescribe the successive inverse gaps \(e_i=S_i-S_{i-1}\). This determines a unit cylinder through its \(m\)-th gap. The reference gain \(A_i=3^i2^{-S_i}\) lies in \((1/2,1]\) for every prefix. On every positive odd completion, harmonicity and the disjoint side branches give
\[
                    h(y)\ge (5\alpha/63)\sum_{i=1}^m A_i
                              \ \ge 5\alpha m/126.                    \tag{3}
\]
Indeed, at inverse step \(i\), follow the original first \(i-1\) gaps and use any \(e_i+2r,\ r\ge1\), that gives a unit. The possible children advance by \(x\mapsto4x+1\), cycling modulo three. The sum of \(4^{-r}\) over the unit children is at least \(1/3-16/63=5/63\). Branches chosen at different first departures are disjoint as word cylinders, including when the ordinary target is periodic.

Theorem 5 of rStation Paper 139 proves that every critical balanced word of at most \(M=114{,}186{,}137{,}064\) gaps is division-minimal. Every reversal of a prefix of our gap sequence is balanced, since each block of \(i\) letters has sum differing from \(i\theta\) by strictly less than one. Compare the ordinary reference source and any rival at exactly \(i\le m\) gaps ending at the same completion. Its total is at least \(S_i\). Thus \(B=1\) for \(1\le m\le M\). The finite reach \(M\) is that of the cited externally checked theorem, whose large computation is not replayed here.
[Paper 139/v1, Definition 2 and Theorem 5](https://rstation.ai/problems/collatz/papers/139/v1).

For these cylinders \(S_2\le(m+4)/3\). Fix the total \(s\) of an inverse word and its gain \(A=3^m2^{-s}\le1\). All its partial gains are at most one, so its real intercept \(\beta=\frac13\sum_{i=1}^m A_i(w)\) lies in \([0,m/3]\). At a common positive odd completion its source \(x=(y-\beta)/A\) runs over distinct odd integers in an interval of length at most \(m/(3A)\). A source has just one word of this depth. The number at this total is at most \(1+m/(6A)\). Summing \(A^2+mA/6\) over \(s\ge\lceil m\theta\rceil\) proves the bound by two geometric series.

Hence for every \(m\le M\) a limiting lower proportion \(3/4\) of positive odd completions of the chosen cylinder has
\[
   G(y)\le 2\sqrt{(m+4)/3},\qquad
   \frac{h(y)}{\alpha G(y)}\ge\frac{5m}{252}\sqrt{\frac3{m+4}}.       \tag{4}
\]
At the external cap \(M\) the last number exceeds \(11{,}000\). The value \(h(y)/y\) is not bounded below by (4).

There is also an all-length consequence that does not assume critical division-minimality. If \(h\le C\alpha G\) on all positive odd units, then \(B_m\ge c_C m\) on the critical mechanical cylinder for every \(m\ge1\). Indeed (2) bounds \(W/B\), so (1) gives positive completions with \(G(y)\le C' B\); use (3). Thus a universal comparison of this kind would require a competitor at some depth \(i\le m\) saving at least \(\log_2 m-O_C(1)\) divisions against the prescribed prefix, since its reference gain is at most one. In particular, if the all-length critical minimality conjecture in Paper 139 holds, \(h/G\) is unbounded on actual positive odd units. Neither conjectural premise is used in the finite statement (4).

For comparison, on any positive cycle phase \(y\), the sibling forcing inequality gives \(h(y)/y\ge5\alpha/21\). If \(n_0\) is the least *ordinary source in its whole component*, then every incoming gain is at most \(y/n_0\), by positivity of the affine intercept. This would require \(h(y)/(\alpha G(y))\ge5n_0/21\). The finite calibration does not control linear-height spikes and does not exclude an additional cycle.
