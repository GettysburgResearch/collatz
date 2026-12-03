# Smaller smooth cofactors at the bounded rank-three 590 control

Suppose the bounded bad-cycle branch has a least canonical reverse disagreement of upper first-hit rank three. The surviving gap-six case supplies an actual bad Mersenne number \(M_j=N-1\), where \(N=2^j\), \(j=11\bmod162\), and \(j\ge11\). Let \(u\) be the least cofactor after removal of all twos and threes among all bad positive integers. Let \(h\) be the least exponent such that \(3^h u\) is bad, and write \(r=\nu_3(s-1)\) for the run into the least bad integer \(s\). The following simultaneous hypotheses are impossible.

| Ternary condition on \(N\) | Excluded least-core exponents |
|---|---|
| \(N\equiv590\pmod{3^{143}}\) | \(h\le2\) |
| \(N\equiv590\pmod{3^{261}}\) | additionally \(h=3\) when \(r=3\) |
| \(N\equiv590\pmod{3^{1197}}\) | all \(h\le5\), and \(h=6\) when \(r=3\) |

Each row covers a single infinite arithmetic progression of ordinary exponents within \(j=11\bmod162\). These are entire but thin neighborhoods of the particular ternary control. The last two rows use literal trajectories ending at 589. The first uses a positive trajectory that joins the actual Mersenne source after its first five steps.

## Floors and earlier obstruction

The bounded rank-three floor gives \(r\in\{3,4,5\}\), \(81z=128N-271\), and \(s\ge1+(3/4)^r(z-1)\). In particular \(s\ge3N/8-1/32\), hence \(s\ge3N/8\) since \(N\) is divisible by eight. At \(r=3\) the stronger lower bound is \(s\ge 2N/3-5/6\). The least bad multiple of three on the bounded branch is \(2s+1\). For \(h\ge1\), therefore,
\[
             u\ge\frac{2s+1}{3^h}.
\]
At \(h=0\), \(u\) itself is bad and \(u\ge s\). Every positive integer of core below \(u\) reaches one. [Rank-three floor](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-unconventional-20261126/renormalization/BOUNDED_RANK_THREE.md) · [Bounded least bad multiple](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/ordinary/EVEN_MINIMUM.md)

For the fixed-word classification at ternary coordinate 590, all raw coefficients up to \(128/81\) from all the marked later Mersenne starts give just eight possible forms. That obstruction persists on conditional Haar mass greater than 0.705 in each ball about 590 of depth at least 385. The following witnesses can have much larger raw coefficients. Their high power of three leaves a small cofactor at the positive end of an actual merger. In particular the deepest row applies throughout a ball on which the earlier raw obstruction holds on the stated positive conditional mass. Haar measure here describes the earlier ternary controls. Only integer exponents produce the ordinary Mersenne numbers in this theorem. [Fixed-word barrier](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-unconventional-20261126/renormalization/FINITE_COVER_BARRIER.md) · [All later starts and the conditional mass bound](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/ordinary/LATER_STARTS.md)

## The three physical witnesses

For the shortcut map \(T(2b)=b\), \(T(2b+1)=3b+2\), any two integer inputs differing by \(2^t d\) have identical first \(t\) parities. Their outputs differ by \(3^p d\), with \(p\) odd inputs among those \(t\) steps. This also holds when the pilot input is negative.

In the first row, take the positive integers
\[
 A=47+\frac{2^{223}(N-590)}{3^{143}},\qquad X=3^{28} A.
\]
The positive pilot \(47\cdot3^{28}\) reaches \(2^{12}590-552\) after 211 clocks with 115 odds. The input shift is \(2^{211}[2^{12}(N-590)/3^{115}]\), hence \(T^{211}X=2^{12}N-552\). The next 17 steps follow the signed pilot
\[
 -552,-276,-138,-69,-103,-154,-77,-115,-172,-86,-43,-64,-32,-16,-8,-4,-2,-1
\]
with five odd inputs since \(2^{17}\mid 2^{12}N\). Consequently
\[
                 T^{228}X=3^5N/2^5-1=T^5(M_j).
\]
The strict inequalities \(47/590<2^{223}/3^{143}<1/12\) imply \(A<N/12\). For \(h\le2\), the floors give \(u>N/12\). Thus \(X\) has core at most \(A<u\), while its displayed merger makes it bad.

For the other rows, direct positive replay gives
\[
 T^{409}(23\cdot3^{44})=589\quad(217\text{ odd inputs}),\qquad
 T^{1888}(3^{266})=589\quad(931\text{ odd inputs}).
\]
For each pilot \(c\cdot3^v\) with raw time \(t\) and odd count \(p\), set
\[
 A=c+\frac{2^t(N-590)}{3^{p+v}},\qquad X=3^v A .
\]
On the indicated ternary class the positive integer \(X\) reaches \(N-1\) at date \(t\). Also \(A/N\) is a weighted average of \(c/590\) and \(2^t/3^{p+v}\), because \(N>590\). For the 409-step row both quantities are below \(1/25\). At \(r=3,h=3\), the floor gives \(u\ge(4N-2)/81>N/25\). For the 1888-step row both are below \(1/580\). For \(1\le h\le5\) we have \(u> N/324\). If \(r=3,h=6\), then \(u\ge(4N-2)/2187>N/580\) since \(N\ge2048\). Both rows therefore also produce a positive bad number with core smaller than \(u\).

Finally \(2^{11}\equiv590\bmod3^5\), and \(2^{162}\) generates the subgroup congruent to one modulo \(3^5\) at each higher depth, since \(\nu_3(2^{162}-1)=5\). For every displayed depth \(K\), the canonical exponents in the row are consequently one class \(j=11+162m\) with \(m\) taken modulo \(3^{K-5}\). The replay uses incremental ternary lifting to verify these classes and also runs all three ordinary collisions on finite positive integers with the requisite binary and ternary coordinates. The signed intermediate is used only to derive the positive first merger. [Exact replay](check_smooth_590.py)
