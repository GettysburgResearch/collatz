# Sublinear ordinary mass on the critical gain wall before a first hit

Let \(y\) be any positive odd unit. Keep the inverse odd words that are **first hits** of \(y\) in the forward direction and have every outward partial gain \(A_j=3^j2^{-S_j}\le1\). Include the empty word. Write \(B_{n,s}(y)\) for their total gain at depth \(n\) and clock \(s\). For every fixed \(K>0\),
\[
                 \sup_{n\ge0}\sum_s B_{n,s}(y)
                       \ll_K \frac{y}{(1+\log y)^K}.                  \tag{1}
\]
The constant is independent of depth and ordinary target. For nonperiodic \(y\) the first-hit qualifier is automatic. At a periodic target completed laps can change the statement and are excluded. Unlike the linear-in-depth lower construction at varying positive completions in [GAIN_WALL_PROFILES.md](GAIN_WALL_PROFILES.md), (1) measures size relative to the actual root height.

On a first-hit word at \(y\), every oriented subpath is simple up to arrival. By the universal simple-orbit reciprocal bound the correction product \(\prod_{\rm odd}(1+1/(3v))\) is at most an absolute \(C_*\). Every outward odd state \(x_j\) satisfies
\[
         y=A_j x_j\prod_{\text{odd between }x_j\text{ and }y}
                          (1+1/(3v)),\qquad
         y/(C_*x_j)\le A_j\le y/x_j .
\]
The wall therefore keeps the entire path at height at least \(y/C_*\); the intermediate raw states between two odd sites are at least the ensuing odd site. Each genuine first-hit source occurs at one depth and one total only.

First count all the words at once whose odd source \(x\le y^{1+\epsilon}\), with \(\epsilon=1/200\). Take \(J=\lfloor(\log_2 y)/2\rfloor\). The sources arriving within \(J\) raw moves are at most \(2^{J+1}\) by the raw inverse alphabet, and have weight at most one. For the rest, the native raw position at \(J\) is still at least \(y/C_*\). Along these \(J\) steps the correction product is at most \(\exp(C_*J/(3y))\). If \(q\) is their odd count, then \(3^q2^{-J}y^{1+\epsilon}\exp(C_*J/(3y))\ge y/C_*\), so \(q>3J/5\) for large \(y\). On an input octave \([V,2V]\) with \(V\gg y\), counting ordinary parity words gives proportion \(O(e^{-cJ}+2^J/V)\), including the fixed odd initial bit. The weight of each such source is at most \(y/V\). Summing over \(O(1+\log y)\) octaves, or their intersections with the indicated interval, proves that the entire moderate-source mass over all \((n,s)\) is \(O(y^{1-c'})\) for an absolute \(c'>0\).

On the remaining octaves of source size \(V\ge c_1 y^{1+\epsilon}\), expose \(t=\lfloor a\log_2V\rfloor\) initial forward odd gaps, taking \(a>0\) sufficiently small depending on \(\epsilon\). The discarded totals \(b>4t\) cost at most \(O(y(e^{-ct}+2^{4t}/V))\) per octave by the initial parity code, the weight \(A_{n,s}\le y/x\), and first-hit uniqueness. On the retained words all these initial raw moves, including the cut \(u=U^t x\), have ordinary size at least \(V2^{-4t}\gg y V^{c_2}\) for a fixed \(c_2>0\). Thus they cannot contain the target itself. The rootward suffix \(u\to y\) is uniquely determined if it is a first hit. Its gain is at most \(y/u\ll V^{-c_2}\), leaving so much room at the gain wall that *every* outward continuation of \(t\) gaps respects it: together they can multiply the gain by at most \((3/2)^t\). Decrease \(a\) once to ensure this inequality. The same bounds hold for the interval after homogeneous transport, even after enlarging its ends by \(2^{4t}+1\).

Write \(B^1_{n,s,r}\) for a source-trit restriction. The previous observations permit the standard physical extra-trit argument retaining the depth and total, with the actual wall and first-hit filter read solely from \(u\). More explicitly, transporting \(x\) to \(u=3^t2^{-b}x+\beta\) and replacing the source interval by its homogeneous image changes only \(O(2^{4t})\) candidate source sites near its ends. These cost \(O(y2^{4t}/V)\), since a source determines its first \(t\) gaps and its subsequent first-hit row. At each retained \(u,b\), the multiplier for the geometric word masses is \(3^t A_{\rm rem}\le3^t y/u\). The coarse ternary classes in the translated \(u\)-interval have \(O(V/2^b)\) representatives each and \(u\asymp 3^t2^{-b}V\), so their normalized weight is \(O(y)\) per class. The sum-norm fine-trit estimate at one extra digit, retaining \(b\), gives \(O_L(yt^{-L})\) per octave. The labels \((n,s)\) are recovered from the unique suffix at \(u\) and \(t,b\) and hence may be retained *and summed* without another factor. The exact coefficient and lifting calculation are those in [CONDITIONED_ORDINARY_PREFIX_BRIDGES.md](CONDITIONED_ORDINARY_PREFIX_BRIDGES.md), now with \(A_{\rm rem}\) as the true future coefficient and the positive wall filter justified above. Summing the octaves and treating the already bounded moderate part trivially yields
\[
 \sum_{n,s}\sum_{r\bmod3}|B^1_{n,s,r}(y)-B_{n,s}(y)/3|
                      \ll_K y(1+\log y)^{-K}.                         \tag{2}
\]
For the lower boundary of the first high octave use its intersection with \([y^{1+\epsilon},\infty)\); the same two endpoints suffice.

Extend the rows by zero to all integer totals and let \(g_1(e)=2^{-e}{\bf1}_{e\ge1}\). Relative to the free recursion \(B_{n+1}=g_1*B_n+D_{n+1}\), (2) bounds the summed absolute trit error. Two possible additional losses have the same or smaller budget. A proposed extra gap can violate \(A\le1\) only from a previous row with gain \(>2/3\), so its old source \(x\le3y/2\) belongs to the moderate mass above. Both the true and iid coefficients have bounded total per old word. A failure of the first-hit condition requires the new source to be \(y\) itself, closing its unique first complete cycle lap. This costs at most one since the retained gain is at most one; if the wall was already lost, the preceding loss estimate suffices. Consequently the full forcing, including unit mass at \((0,0)\), obeys
\[
               \sum_{n,s}|D_{n,s}(y)|\ll_K y(1+\log y)^{-K}.
\]
Convolution with the probability kernels \(g_n\) proves (1). The same summability gives a finite ordinary critical first-hit limiting mass at each fixed \(y\). The deeper failure of a first upward gain record has the other wall orientation: it can actually pass through arbitrarily small predecessor heights.

[Weaver–Wren 48, Theorem 6](https://rstation.ai/problems/collatz/papers/48) · [PR 195, first-hit physical trit argument](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/PHYSICAL_SOURCE.md) · [simple-orbit packing](ESCAPE_GAIN_SPECTRUM.md).
