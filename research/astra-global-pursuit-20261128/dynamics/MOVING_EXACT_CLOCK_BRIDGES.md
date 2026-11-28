# Moving ordinary exact-clock rows: an anchored bridge and a signed-cylinder obstruction

Use the notation and fixed-root result in [ORDINARY_EXACT_CLOCK_BRIDGES.md](ORDINARY_EXACT_CLOCK_BRIDGES.md). The two assertions below treat different sequences of positive integer targets.

## Actual moving targets on an escaping component

Suppose \(a_i=U^ia_0\) is an escaping forward odd orbit and \(E_i\) its native total clock. Write \(P=\xi\) for its corrected height. At \(a_j\), sample a source uniformly in the **single** row of odd depth \(j+N\) and raw total \(E_j+s_N\), where \((s_N-2N)/\sqrt{2N}\to z\). Let \(S_k^{(j)}\) be its outward clock. As \(j,N\to\infty\) at arbitrary relative speeds,
\[
 \max_{0\le k\le j}|S_k^{(j)}-(E_j-E_{j-k})|=O_{\mathbb P}(1),\qquad
 \left(\frac{S_{j+\lfloor Nt\rfloor}^{(j)}-E_j-2\lfloor Nt\rfloor}{\sqrt{2N}}\right)_{0\le t\le1}
             \Rightarrow (B_t-tB_1+tz)_{0\le t\le1}.                   \tag{1}
\]
Again interpolate linearly. The initial deterministic backwards trunk is retained, with no assertion of Brownian increments along that part.

Choose component coordinates with \(P(a_0)=P_0\) and grade zero. Every source in the displayed row has the single corrected height \(p=P_0 2^{s_N}3^{-N}\) and grade \(-N\). [PR 195, LOCAL_HEIGHT_LAW](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/LOCAL_HEIGHT_LAW.md) gives the entire cell count \(p[H_Cg_N(s_N)+o_C(N^{-1/2})]\). This is an upper bound for the row at every \(j\). For each fixed \(b<j\) the sources copying the entire native trunk backwards from \(a_j\) to \(a_b\) form exactly the row \((N+b,s_N+E_b)\) at \(a_b\). Its count by the fixed-root law is
\[
       p\left[\frac{h(a_b)}{P(a_b)} g_N(s_N)+o_{a_b}(N^{-1/2})\right].
\]
Indeed its nominal height is \(p a_b/P(a_b)\), and fixed shifts in both geometric-kernel parameters change the central leading asymptotic only by \(1+o(1)\). As \(b\to\infty\), \(h(a_b)/P(a_b)\to H_C>0\) by the [grade concentration](GRADE_ENTRANCE_PROFILE.md) and its pinned prior inputs. Hence the specified copying probability can be made arbitrarily close to one by first fixing \(b\) large and then taking \(N,j\) large. This also ensures the original row is nonempty.

On the copying event the remaining path is uniform in the stated exact row at the fixed \(a_b\). Its first \(b\) gaps have tight total: fixed cylinder probabilities converge to the canonical ones by the fixed-root local limit, with total limiting probability one. This gives the first claim of (1), since only those final \(b\) of the trunk positions can differ. The fixed-root bridge from \(a_b\) now has the same limit \(z\) at its normalized endpoint. Deleting its first \(b\) gaps, shifting the deterministic clock by \(E_b\), and rescaling \(N+b\) to \(N\) preserves (1) by that bridge's tightness and continuous limit. Send the copying failure to zero.

## Unconditional positive rows that begin with a linear string of ones

There are absolute \(c,c'>0\) such that for every sufficiently large \(N\), every positive odd \(y\equiv-1\pmod{3^N}\), and the exact central row \((N,2N)\) at \(y\), uniform genuine source counting gives
\[
   \Pr(e_1=\cdots=e_{\lfloor cN\rfloor}=1)
                              \ge 1-e^{-c'N}.                         \tag{2}
\]
In particular \(y=2\cdot3^N-1\) gives ordinary central rows whose initial macroscopic outward segment follows the all-one word. Root-uniform central bridges at odd depth of order \(\log y\) would contradict (2). It does not address depth much larger than \(\log y\).

We first record a consequence of [Weaver 12/v1, Lemma 13, equation (39)](https://rstation.ai/problems/collatz/papers/12). For all large \(L\), every ternary unit \(v\) has total gain at least \(c_0/\sqrt L\) from all length-\(L\) words of each specified total \(d=2L+\lfloor\sqrt L\rfloor+O(1)\), with an absolute constant for bounded offsets. Indeed one inverse gap \(e_0\) bounded by a fixed constant depending only on the selected cylinder puts \(v\) into that cylinder, since \(2\) generates the units modulo each power of three. From the new root use (39) at depth \(L-1\) and total \(d-e_0\), which is within \(2\sqrt{L-1}\) of its mean. Multiply by the bounded initial gain and use the central negative-binomial lower. Only legality of a cylinder is needed, so this works at signed rational and abstract ternary units. A variant with a unit final state and actual total in \(\{d,d+2\}\) costs at most a factor four: when the last parent \(x\) is a nonunit, increase its final gap by two, giving \(4x+1\), a unit. For each designated input total this repair is injective, because the repaired and untouched totals differ. The original gain is multiplied by \(1/4\) on repaired words.

At the signed root \(-1\), a gap of one gives another \(-1\) and gain \(3/2\). The departure of gap five reaches \(-11\), a ternary unit. Put \(b=\lfloor\sqrt L\rfloor\), take \(m=\lfloor (N-4)/(L+b)\rfloor\) and \(r=N-4-m(L+b)\). Fix \(L\) large once and take \(N\) large enough that \(r\le m\). Set \(b_i=b+1\) in the first \(r\) of the \(m\) blocks and \(b_i=b\) elsewhere. Start with \(h=3+\sum_i b_i\) all-one gaps, then gap five, followed by \(m\) blocks of length \(L\). The total depth is \(h+1+mL=N\). Plan block totals \(2L+b_i\). In each block request its planned total minus the current excess over the previously planned cumulative total. The excess is always zero or two by the repair just proved; through the first \(m-1\) blocks use that repair to guarantee a unit outgoing state. At the final block use the exact requested total without repair. Thus the overall total is exactly \(h+5+2mL+\sum b_i=2N\). The conditional lower on each block is uniform in the actual incoming unit and designated total. Fixed block boundaries and their actual words determine the carried excess, so paths are counted once. The central row's gain is at least
\[
     (3/2)^h(3/32)\,(c_1/\sqrt L)^m \ \ge\ \exp(c_2 N)
\]
for some absolute \(c_2>0\), by choosing \(L\) so large that \(b\log(3/2)+\log(c_1/\sqrt L)>0\).

On the other hand, after exactly \(l\) initial all-one laps, every path departing the signed root has a first-hit remainder there, since the signed forward map is deterministic and \(-1\) is fixed. The uniform-in-depth signed first-hit gain bound at this fixed odd-denominator target is in [PR 221, rational envelope classification, Section 3](https://github.com/GettysburgResearch/collatz/blob/96b55be5efe90dfdae0892a2e49de6b287ae8b8b/research/astra-nine-hour-resolution-20261128/analysis/RATIONAL_ENVELOPE_CLASSIFICATION.md). Thus all words with \(l\le cN\) initial laps have total gain at most \(C\sum_{l\le cN}(3/2)^l\), even before restricting the total clock. Choose \(c>0\) such that \(c\log(3/2)<c_2\). Their proportion of the signed central row is exponentially small. A length-\(N\) word's legality depends only on its root modulo \(3^N\). At each positive odd target in the stated class, its legal words give distinct positive odd sources within the exact row, with the same common gain \(3^N2^{-2N}\). This transfers the complete conditional comparison and proves (2).
