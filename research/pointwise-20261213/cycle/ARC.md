# A fixed margin above four through 119 million bits

**PROPOSED written theorem with numerical inputs.** In the notation
of [GAP](GAP.md), let $s,X,p$ be the least odd state, greatest odd
state and number of distinct odd states of a positive primitive
cycle. Write $z=\log_2 s$. Then
$$
            65536\le z\le119\,000\,000
           \quad\Longrightarrow\quad X>(4+2^{-25})s.              \tag{1}
$$
The lower range is treated separately in [the overview](../README.md).
Use the two-grade [sorted count](../sorted/README.md) on the ordinary
parts of a record. To keep the exceptional cost small, we register a
short phase interval which can be visited at most once in each record.

## 1. A mesh of actual labels

Suppose $X\le(4+2^{-25})s$. Fold the sorted labels $Y_i$ into
$[4s,8s)$ as in GAP. Put $T=\min(\lfloor z/2\rfloor,50\,000\,000)$.
By the [clock calculation](../energy/README.md#1-the-clock-comparison)
there is a convergent $u/q$ of $\gamma=\log_2 3$ with
$2^{T-32}<q\le2^T$. Take the last one with denominator at most
$2^T$, using the upper bound on the next partial quotient.

Starting at the minimum, the first $q$ phases in chronological
order are within $1/q+q/(2s)$ of the permuted grid
$\{ju/q\}$ modulo one. Indeed each phase step is $\gamma$ plus
a positive correction less than $1/(2s)$ modulo one. Since
$q^2\le s$, no circular phase gap exceeds $4/q$. In the sorted
labels extended by $Y_{i+p}=2Y_i$, this gives
$$
          D_i=Y_{i+1}-Y_i\le D_*:=32s/q
                       \qquad (0\le i<p)                           \tag{2}
$$
by the derivative of $4s2^\theta$ on $[0,1]$, including the gap to
$8s$. In particular $D_*/s<2^{-32000}$ and
$\log_2 D_*<z-T+37\le69\,000\,037$.

For all $1\le d\le44\,000\,000$ and integers $B$ we have
$$
                      |2^B3^{-d}-1|>8\cdot10^{-9}.                \tag{3}
$$
Indeed take $P/Q=85137581/53715833$ in lowest terms.
The rational enclosure of [arithmetic.py](../energy/arithmetic.py)
gives $|Q\gamma-P|<5.01\cdot10^{-9}$. Thus
$$
     |d\gamma-B|\ge(1-44\,000\,000\cdot5.01\cdot10^{-9})/Q
                                   >1.44\cdot10^{-8}.
$$
For $0\le t\le1/10$ we have $1-2^{-t}\ge .6t$ by concavity
and the endpoint values. Larger magnitudes only increase the
minimum possible separation. This proves (3).

## 2. No curvature reversals or ties

Use the normalized triples, center ranks and successor $\sigma$
of GAP. Their normalized gaps are positive integers at most $D_*$.
Consider the interval
$$
          I=[\,4s-4D_*,\ (4+2^{-25})s+4D_*\,].
$$
A center with normalized middle tag one lies in $I$. This holds
also at the end center since $Y_{p-1}/2\ge4s-D_*/2$.
If either outer tag is one then the **middle** label still lies
in $I$. Indeed any such outer label is an ordinary value above
$4s$, or the end label $Y_{p-1}/2$ at the left cut, or one of
the last two labels divided by two at the right cut. These last
two are within $D_*$ of $4s$, by (2).

No normalized middle path can visit $I$ twice at distance
$1\le d\le44\,000\,000$. The same holds for ordinary fundamental
folded labels. Multiplying the successive equations would give
$$
       2^B3^{-d}=\frac{Z_{\rm start}}{Z_{\rm end}}
                         \prod_{j<d}(1+1/(3x_j)),
$$
where $B$ is the sum of the windings, normalized as appropriate,
and each $x_j$ is an ordinary odd state at least $s$. The ratio
deviates from one by at most
$(2^{-25}s+8D_*)/(4s-4D_*)$, and the product is between one and
$1+d/(2s)$. This gives deviation less than $8\cdot10^{-9}$,
contradicting (3).

If a curvature $H$ were negative, GAP gives a transition to zero
and a later transition from zero to positive with both departure
centers of tag one. There is at least one positive curvature by
telescoping. Even without negative curvature, a run of zeros would
have to begin with a positive-to-zero transition. There $3H+E=0$
forces at least one outer tag one, since the only positive
possibilities $H=1,2$ need $E=-3,-6$, respectively. The end of
the run is again a center of tag one. In either case we have
two visits of the normalized middle path to $I$, at distance $d$
equal to the number of intervening zero curvatures, including the
last one. The right gap at that last zero is divisible by $3^{d-1}$
because consecutive zeros force equal tags at departure by GAP.
Hence $1\le d\le1+\log_3 D_*<44\,000\,000$, impossible.

We conclude that all curvatures are strictly positive. Thus
$m=D_{-1}<D_0<\cdots<D_{p-1}=2m$.
Put $M=2m$ and $L=\lceil\log_3(4M)\rceil$. Then
$Mp\le8s$ and $L<44\,000\,000$. Also $p\le m$ by strict
increase and integrality. We have $L\ge64$, since summing the
gaps gives $4s\le Mp\le M^2$.

## 3. Recording the one possible visit

Use [the sorted count §§2–5](../sorted/README.md), with the
unscaled $Y$ here. In that proof its lower-case $m$ denotes
a record length unrelated to the gap $m$ above.
We claim
$$
                         p\le2^{540}L^5 M^{13/18}.                \tag{4}
$$
As there, assume $p\ge M^{13/18}$ and use four adjacent
fundamental ranks on dates $0,\ldots,L$. The first gap still
determines the rank, all gaps are at most $M$, and the unscaled
second differences sum to $D_0\le M$. These are the inputs to
the two size tests and the bound $3p/L$ for discarded starts
per lap. The windings and the partition into blocks are unchanged,
by the rank permutation and the cycle product.

Whenever one of these four labels has tag one, the first label
lies in $[4s,(4+2^{-25})s]$. This interval is a subset of $I$,
so there is at most one date of that kind by §2. Record the date
or its absence, at cost $L+2$. Treat every complete block touching
the date, even just at its terminal arrival, as raw data. At most
two such blocks occur. Together with the at most 44 uncovered
departures in the sorted proof this costs at most $3^{4(44+24)}$
choices, recording all four tags at each raw departure.

On any other complete block all four labels and tags are even
through the last arrival. Dividing them by two on that block
gives exactly the old letters and signed triples. For their
multiplicity $F_w$ take the initial curvature residues **after**
this division. For recovery and propagation across cuts keep
the actual unscaled gaps and curvatures. The error terms in (6)
of the sorted proof on such blocks are twice the recorded errors.
On raw dates the tags specify the errors directly. Thus the
first part still fixes both initial unscaled curvatures modulo
its full winding power of two, which exceeds the size cutoff.
The whole record fixes the initial unscaled gap by the same
argument. On the second part a known unscaled curvature vector
at a nonraw block start determines the scaled residues for $F_w$.

Use zero log score for any absolute block with an offset outside
the fundamental interval or a tag one anywhere through its final
arrival. This is a property of the absolute block, so cancellation
over all starts works exactly as before. In (9) of the sorted proof
one replaces $2^{176}$ by $(L+2)3^{272}$. This proves (4), since
$2^{270-176}(L+2)3^{272}<2^{540}L$.

Finally, (4) and $Mp\le8s$ imply
$$
  \log_2 p\le (13/31)z+(18/31)(543+5\log_2 L)
           < (13/31)z+400<50\,000\,000.
$$
Applying the clock bound at $p$ and the cycle product now gives
$z<32+2\log_2p$, impossible for $z\ge65536$.
[check_arc.py](check_arc.py) reproduces the short numerical
comparisons. The long inputs are the clock and sorted checks
specified above.
