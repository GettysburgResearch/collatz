# Searching by the number of minima

**PROPOSED consequence of [Explicit](EXPLICIT.md).** Given $m$,
one can list all nontrivial positive shortcut cycles having at
most $m$ minima, once each up to rotation, in
$$
                     \exp(O(m/\log(2+m)))
$$
deterministic bit operations. The parameter is the numerical
value $m$. This gives an asymptotic bound on the number of
cycles as well. It is not a practical proposal for an exhaustive
search. The known cases with small $m$ are far beyond the reach
of the displayed constants by this method.

## Derivation

Use base-two logs. For a candidate of least period $P$ let
$J=\lfloor\log(P-1)\rfloor$. For any $k\ge2$ take
$$
 L=(100k)^8,\qquad a=(k+2)\lceil\log L\rceil,\qquad
 E_k=2^{104+44k}k^{24}.
$$
Use the nontrivial-cycle bound $\log(x+1)\le 12+15\log P$
for the minimum $x$ as in Explicit §3. Its external input is
[Simons–de Weger, Lemma 12][Rhin]. In particular the estimate
on the initial vertex is independent of the number of runs.
Since $P\le 2^{J+1}$,
$$
         8(12+15\log P)\le216+120J\le2^{10+J/2}.
$$
The last inequality follows from $(\sqrt2)^J\ge1+J/3$.
Thus the ceiling in Explicit (1) is at most $a+11+J/2$ and
$$
             J\le U=2\big(\lceil 2m/k\rceil+E_k+a+11\big).        \tag{1}
$$
This holds for every cycle with at most $m$ minima.

Take for instance $k=\max(2,\lfloor\log(m+2)/100\rfloor)$.
Then $E_k=O((m+2)^{0.44}\log^{24}(m+2))$, so
$U=O(m/\log(2+m))$ as $m$ tends to infinity. In particular with
$B=2^{U+1}$ every candidate has period at most $B$ and minimum
at most $2^{12}B^{15}$.

## Enumeration

For each possible minimum $x$ from 3 to this bound, follow the
shortcut map for at most $B$ steps. Stop at the first return to
$x$, at a smaller state or at the deadline. Only a return with
no smaller state qualifies. Count the cyclic even-to-odd changes
in the first lap, including the wrap, and retain the cycle if
the count is at most $m$. This uses a unique minimum per
primitive cycle. Any return is detected at its least period.
Every iterate has $O(B)$ bits since each step at most doubles
the positive input. Including writing the list, this costs
$O(B^{17})$ bit operations with elementary arithmetic. Even the
output can be streamed by replaying the accepted laps.

[The calculator](bounds.py) returns **exponents only**, so the
size of this estimate is visible without allocating a number of
$B$ bits. No cycle census is claimed.

[Rhin]: https://math.deweger.net/papers/%5B35%5DSidW-3n%2B1-ActaArith%5B2005%5D.pdf
