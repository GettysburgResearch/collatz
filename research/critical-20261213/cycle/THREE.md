# Three frequent valuation sizes

**PROPOSED, ineffective.** Use the notation and positive odd
iteration of [DENSITY](DENSITY.md). Uniformly for every integer
$d\ge2$, every sufficiently long path of $p$ distinct states obeys
$$
 \max\bigg(\#\{i:x_i>p^{2.001}\},
            \#\{i:a_i\notin\{1,d\}\}\bigg)>10^{-11}p.             \tag{1}
$$
Indices run from $0$ to $p-1$, including the final outgoing
valuation. The choice of $d$ may depend on the path.

In particular, if at most $10^{-12}p$ states exceed $p^{2.001}$,
then **1 and at least two distinct other sizes in $[2,10^{12}]$**
each occur at least $10^{-24}p$ times. This holds on every late
interval $[p,2p)$ of any escape with $x_i=O(i^\alpha)$,
$\alpha<2.001$. The two sizes may vary across intervals.

Indeed let $s$ be the first index with $x_s\le p^{2.001}$.
By telescoping as in DENSITY and using distinctness,
$$
 \sum_{i=s}^{p-1} a_i\le\gamma(p-s)+O(\log p).
$$
Hence 1 occurs more than $.4p$ times and at most $3\cdot10^{-12}p$
valuations exceed $10^{12}$, including the prefix. Apply (1)
with $d$ a most frequent non-one size in the stated range. The
remaining sizes in the range account for more than $7\cdot10^{-12}p$
dates, giving the claim.

## The case $d=3$

For $d=2$ use DENSITY directly. For $d=3$ retain that proof
with marks at $b\notin\{1,3\}$. Only the moment estimate needs
changing. Write $Y$ for the local reverse sum, with recurrence
$Y=2^{-b}(1+3Y')$. Set
$$
 Z=\tfrac43(Y+1),\qquad
 Z=\tfrac43(1-2^{1-b})+3\cdot2^{-b}Z'.
$$
Use terminal $Y=-1$ in place of 0, since the correction is a
multiple of $3^l$ in the 3-adics. Thus equal pair differences
of the $C_i$ still imply agreement of the corresponding three
$Z$ differences modulo $3^{l-1}$. The new leading digit is
0 at $b=1$ and 1 at $b=3$. A mark can introduce one inverse
factor of 3.

On each pre-minimum stretch use weights $(u,v)=(4,3)$ for
letters 1 and 3, and use $(1,1)$ afterwards. Normalize to
probabilities, with marks fixed. The cost per letter is at most
$$
 h_*+\tfrac12\log_2(u/v)(b-\gamma),\qquad
 h_*=\log_2(u+v)-(1-q)\log_2u-q\log_2v,\qquad q=(\gamma-1)/2.
$$
Now $\lambda=\tfrac12\log_2(4/3)>1/5$ before each minimum.

Split stretches into consecutive 12-blocks. Discard incomplete
blocks, blocks containing marks and blocks immediately followed
by a mark or the end of the piece. For any retained block the
next symbol is unmarked, so its $Z$-tail is 3-adically integral
even if later marks occur. Thus the next 12 trits are determined
by the exposed prefix and current block. Conditional on the
prefixes, agreement imposes two prescribed relative translations
on the three block differences, with unit coefficients on each
copy. By [TWOS §3](TWOS.md), Hölder and Fourier Cauchy bound
the probability by the sum of cubes of the ordinary difference
probabilities of this block law.

Let $T$ be the analogous sum with the unnormalized weights,
so the probability bound is $T/(u+v)^{72}$. The integer test
`python3 check_three.py` enumerates the $2^{12}$ shifted words
and verifies
$$
 \tfrac1{12}\log_2 T-6((1-q)\log_2u+q\log_2v)<3.141
$$
using $\gamma<1.585$. Each discarded full block costs at most
$24\gamma$ bits, since the cube sum of a probability histogram
on $3^{12}$ residues is at least $3^{-24}$. There are at most
$2M_i+O(1)$ such blocks. Dividing by the lower bound on the
six word probabilities therefore gives DENSITY (5) with every
$r_i=3.141$, the saving $-6\lambda F_i$ on every piece and
$77M_i$ in place of $30M_i$. The final count has coefficient
at most $3.141+4\eta+59\cdot6\tau<.4995\cdot4\gamma$ in front
of $l$, as required.

## The cases $d\ge4$

Suppose both counts in (1) are at most $10^{-11}p$. Keep
$H=p^{2.0015}$, $l,\tau$ from DENSITY but use windows of
$m=4l$ steps. The telescoping bound above implies that at most
$.196p$ dates have $a_i=d$, since $d-1\ge3$. Each date belongs
to at most $m$ windows. Thus fewer than $.9p$ windows have
more than $.22m$ letters $d$. At most $10^{-11}p/\tau$ windows
have more than $\tau m$ marks outside $\{1,d\}$. Exclude windows
meeting a value above $H$ as in DENSITY §5, at cost less than
$.01p$ including the short boundary. A positive proportion remain.

In any remaining window the sum of the valuations is at most
$\gamma m+\log_2 H+O(\log m)<4m$. Recording the positions
and values of the marks costs at most $48\tau m$ bits by
$\binom mr\binom{4m}r$ for $r\le\tau m$. Positions of the $d$'s
cost at most $.762m$ bits for large $m$ by binary entropy at
$.22$. These data determine the endpoint modulo $3^m$, hence
exactly since it is at most $H$. There are at most
$2^{(.762+48\tau)m}=o(p)$ such endpoints. This contradicts
distinctness, proving (1).
