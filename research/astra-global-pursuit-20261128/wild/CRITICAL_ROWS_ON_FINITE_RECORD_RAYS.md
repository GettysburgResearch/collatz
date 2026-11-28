# Global critical first-upward rows concentrate on finitely many escape record rays

Write \(M_H(y)\) for the largest true first-upward common-date,
common-grade row at the positive integer \(y\), with arbitrary
\(H>1\), and put \(X=y/H\). For every \(\epsilon>0\) there is a
finite set of ordinary positive odd seeds on escaping components
such that, for all sufficiently large \(X\),
\[
 M_H(y)>\epsilon X/\sqrt{\log X}
 \quad\Longrightarrow\quad
 y\text{ is a strict future homogeneous-gain record of one seed}.    \tag{1}
\]
All eventual-cycle targets give \(o(X/\sqrt{\log X})\) uniformly
over their entire union, allowing infinitely many hypothetical
positive cycles. The finite set in (1) can be empty. Homogeneous
record sets from any two seeds in the same escaping component have
the same tail: after their finite merger both see the same ordering
of all later corrected heights, and their finite initial maxima are
eventually exceeded.

Conversely, on every fixed escaping component and for every bounded
nonempty open barrier interval \(I\subset(1,\infty)\), all high strict
records have \(\sup_{H\in I}M_H(y)\gg_{C,I} y/\sqrt{\log y}\)
by [the targetwise lower bound](EVERY_RECORD_UPPER_FIBRES.md).
Consequently for any such \(I\), absence of all positive escape is
equivalent to
\[
       \lim_{y\to\infty}\sup_{H\in I}
                        \frac{\sqrt{\log y}}y M_H(y)=0.              \tag{2}
\]
The equivalence permits further positive cycles. It classifies possible
large rows using actual positive targets and arbitrarily long clocks.

## The simultaneous first-hit forcing over every periodic basin

Choose the least odd cycle vertex \(a\) of each periodic component
as its anchor. These anchors form a power-sparse set \(\mathcal A\).
For \(a\in[Y,2Y]\) no later physical state falls below \(a\): even
intermediate states before the next odd state are higher than that
next odd state. At \(k=\lfloor\log_2Y\rfloor\) the affine intercept
is at most \((3/2)^k\), hence \(3^{Q_k}2^{-k}\ge1-o(1)\).
Counting the length-\(k\) parity residues by the binomial entropy
bound gives \(O(Y^\sigma)\) such \(a\) for a fixed
\(H_2(\log_32)<\sigma<1\). In particular \(\sum_{a\in\mathcal A}1/a\)
converges with a power-saving height tail.

For an odd source \(u\) in this basin let \(n,s\) be the odd count
and total raw clock of its *first hit* at \(a\), including time zero,
and \(p=a2^s3^{-n}\). Set \(m_{a,n}(s)\) to its row count divided by
\(p\), and \(m_{a,n,r}\) for the restriction \(u=r\bmod3\).
All such pre-anchor paths are simple, so \(u\le p\le C_*u\) by
uniform packing. For \(\psi_r={\bf1}_{r\bmod3}-1/3\), put
\(b^r_{a,n,s}=m_{a,n,r}(s)-m_{a,n}(s)/3\). Then
\[
  \sum_{a,n,s,r}|b^r_{a,n,s}|<\infty,\qquad
  \sum_{p\ge L}\sum_r |b^r_{a,n,s}|\ll_B(1+\log L)^{-B}            \tag{3}
\]
for each \(B>0\), where the latter sum runs over all anchor cells.

Here is the simultaneous physical transfer. For \(u\) in an interval
of an octave \([V,2V]\) expose \(j=\lfloor c\log_2 V\rfloor\) odd
steps with sufficiently small fixed \(c>0\). The true signed
joint measure on \((E_j(u),U^ju)\) with source weight
\(\psi_r(u)f_j(u)/u\) has total variation \(O_B((\log V)^{-B})\),
by [PR 195, MARKED_FIBRES (3), pin 3fa7ef4a](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/MARKED_FIBRES.md).
This is stated for all \(1\le j\le(\log_2V)/32\).
From a marked endpoint deterministically continue to its first
subsequent anchor in the same periodic basin, or kill it if it
escapes. Multiply by the remaining correction factors, at most one,
and record anchor, total depth, and total clock. This map contracts
the joint sum norm. Its only errors against true original first hits
come from sources whose original anchor was reached before date \(j\).

Those early sources cost \(O(V^{-c'})\) in reciprocal measure for
some \(c'>0\), uniformly over the union of anchors. The event
\(E_j>4j\) has this bound from the geometric tail and the native
binary period through \(4j+1\). In the complementary event any one
of the anchors reached up to \(j\) has height at most
\((2V+1)(3/2)^{4j}\), since no single raw step exceeds this factor
on height plus one. There are at most
\(O(V^{\sigma(1+4c\log_2(3/2))})\) such candidate anchors.
At most \(2^{4j+1}\) raw words of all allowed lengths can enter
any given one, and each physical word and endpoint recover at
most one source. Taking \(c\le1/32\) so small that
\(\sigma(1+4c\log_2(3/2))+4c<1\) proves the claimed saving.
The comparison incurs at most two weights \(1/u\) per early source.
Sum the signed bounds across the source octaves above \(L/C_*\)
at a larger initial logarithmic power. A first-hit cell with \(p\ge L\)
receives sources only from this range, proving (3).

First-hit rows obey
\[
 m_{a,n+1}(s)=\sum_{e\ge1}3\,2^{-e}m_{a,n,r_e}(s-e)
      - {\bf1}_{(n+1,s)=(L_a,S_a)}\,\lambda_a/a,                   \tag{4}
\]
where \(r_e=2^{-e}\bmod3\), \(L_a,S_a\) are its cycle's odd length
and raw sum, and \(\lambda_a=3^{L_a}2^{-S_a}<1\). Indeed every
eligible \(z\) has the unique odd predecessor \((2^ez-1)/3\);
the only forbidden new source is the anchor itself completing
one return. The initial row is \(m_{a,0}(0)=1/a\).
Replacing each residue mark in (4) by one third leaves the
convolution by the original geometric law \(g_1(e)=2^{-e}\).

Let \(c_{a,n,s}\) contain the initial mass, the displayed reset,
and these shifted signed residue errors. Over all anchors and cells,
\[
 \sum |c_{a,n,s}|<\infty,\qquad
 \sum_{p\ge L}|c_{a,n,s}|\ll_B(1+\log L)^{-B}.                     \tag{5}
\]
For the residue errors this follows from (3). A shift with output
height \(p\ge L\) and input height \(p'=3p2^{-e}<\sqrt L\)
has \(2^e>3\sqrt L\), which costs \(O(L^{-1/2})\) after summing
the geometric weights. The initial and reset weights are at most
\(1/a\) each, and the reset height \(a/\lambda_a\le C_*a\) by
packing a full cycle counted once. Anchor sparsity gives their tail.

Iteration of (4) is convolution of each forcing site with \(g_j\)
after its indicated lag \(j\). For a nominal displacement from \(p'\)
to \(p\) that kernel has \(s'-j\log_23=\log_2(p/p')\), so
\[
   \sup_{s',j:\ s'-j\log_23\ge d}g_j(s')\ll(1+d)^{-1/2},
                      \qquad d\ge1.                                 \tag{6}
\]
This is [PR 195, LOCAL_HEIGHT_LAW (6)](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/LOCAL_HEIGHT_LAW.md),
or follows by the maximum atom for \(j\gg d\) and geometric tails
otherwise. Contributions from \(p'<\sqrt p\) use (6). From
\(p'\ge\sqrt p\) use (5) and the bound one. Removing finitely many
anchors makes their complement's entire forcing norm arbitrarily
small. Thus, outside finitely many anchor basins, every sufficiently
large first-hit cell satisfies \(m_{a,n}(s)\le
\epsilon'/\sqrt{\log p}\) for any prescribed \(\epsilon'>0\).
There is also an absolute unrestricted \(O((1+\log p)^{-1/2})\)
bound over all periodic anchor rows with \(p\ge1\).

A first-upward raw row through \(y\), after splitting the initial
power \(2^b\), belongs to one anchor first-hit odd row if \(y\)
is off its cycle. If \(y\) is on its cycle, there are at most two
rows: the anchor can be encountered first either before or after
the designated \(y\) on that simple segment and its continuation.
The added or subtracted clock and odd grade are the fixed directed
phase displacement on the cycle, allowing zero at \(y=a\).
Every first-hit nominal height is \(\asymp 2^{-b}X\) by packing.
The dyadic summation in [the fixed-tree upper](FIXED_TREE_ALL_CLOCK_UPPER.md)
then gives \(O(\epsilon' X/\sqrt{\log X})\) outside finitely many
basins (truncate large \(b\) first using the absolute row bound).
Inside each of the finitely many remaining basins the same
fixed-tree theorem gives \(o(X/\sqrt{\log X})\), with their cycle
points bounded. This proves the uniform periodic-source assertion.

## Escaping cells and the fixed-ray reduction

For escaping components use the existing global signed-forcing
estimate [PR 195, LOCAL_HEIGHT_LAW (4)–(6)](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/LOCAL_HEIGHT_LAW.md).
It has the same absolute summability and rapid high-height tail
across all components for the genuine corrected-height rows.
The argument following (6) therefore leaves only finitely many
escaping components with potentially critical row size.
As before all odd starts of a common raw first-up row at fixed
initial dyadic order occupy a single corrected-height cell.

Fix one remaining component \(C\) and a late fixed odd point \(r\)
on a forward spine. Write the corrected height of an odd source
cell \((v,l)\) as \(P=P_0 3^v2^l\), and express
\(P(r)=P_0 3^{v_r}2^{l_r}\). PR 195 gives for the full cell count
divided by \(P\) the uniform local law
\(H_Cg_{-v}(l)+o_C((\log P)^{-1/2})\). For its subpopulation
which ever reaches \(r\), the exact fixed-root layer has
\(n=v_r-v,\ s=l-l_r\) and nominal height \(rP/P(r)\).
The [fixed-root local law (1)](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md)
gives its count divided by \(P\) as
\[
     \frac{h(r)}{P(r)}\,g_{-v}(l)+o_{r,C}((\log P)^{-1/2}).
\]
Here the fixed changes of grade and clock are harmless at that
scale by the shifted-kernel estimate (7) of LOCAL_HEIGHT_LAW.
Kernels with negative lag are zero; if this concerns only one of
the fixed shifts, the others have bounded lag and large clock,
hence exponentially small weight. The canonical spine charge
\(h(r)/P(r)\) tends to \(H_C\) as \(r\) advances on the actual
forward orbit, by the [two-sided grade profile](../dynamics/GRADE_ENTRANCE_PROFILE.md)
and its cited PR 193/195 sources.
Subtract the two counts and use (6). For a sufficiently late fixed
\(r\), the population missing \(r\), in *every* large corrected
cell, is at most \(\epsilon'P/\sqrt{\log P}\).

Choose one such \(r\) per remaining component. If a first-upward
arrival at \(y\) from a source visiting \(r\) occurs before it
visits \(r\), then \(y\) is a predecessor of \(r\), handled by (1)
of FIXED_TREE_ALL_CLOCK_UPPER. Otherwise \(y\) is encountered on
the forward path of \(r\), and a first-upward crossing requires a
strict record relative to \(r\): all earlier gains there are strictly
smaller, by their common multiplicative factor from the source.
The finitely many sites \(r\) themselves are bounded. Sources
missing the chosen \(r\) have the uniform cell bound just proved.
Sum the initial dyadic orders using the absolute escaping row
upper and then reduce \(\epsilon'\) as necessary. This proves (1).

[Finite arithmetic control](check_critical_record_rows.py) checks 312
anchor first-hit recurrences at four actual roots and 4,656 genuine
raw first-upward arrivals against the dyadic/anchor clock split.
The control passes with both normal and optimized Python.
