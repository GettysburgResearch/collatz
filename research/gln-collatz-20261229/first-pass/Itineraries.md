# Prescribed gaps on a single primitive rational cycle

**Proposed theorem.** Fix a finite nonempty alphabet
\(\mathcal H\subset\mathbb Z\setminus\{0\}\). Take \(n\) large enough
depending only on that alphabet and any integer \(k\) with
\[
                  0<\delta=n-k\log_2 3\le1.
\]
For **any** \(m\ge1\) and any \(h_0,\ldots,h_m\) in the alphabet
with \(h_m=-h_0\), there are at least
\(\exp(c_{\mathcal H}mn)\) distinct primitive positive rational
shortcut cycles, counted up to rotation, with all these properties.

* The least period is \(2mn\). Each successive block of \(n\)
  shortcuts from the indicated origin has \(k\) odd departures.
* For the states \(x_j\) in chronological order,
  \[
                   x_{mn+in}-x_{in}=h_i\qquad(0\le i\le m).
  \]
* Every reduced denominator is **exactly**
  \(D=2^{mn}-3^{mk}\). In the full determinant \(2^{2mn}-3^{2mk}\)
  the canceled factor is exactly \(2^{mn}+3^{mk}\).
* All states are \(\asymp_{\mathcal H} n/\delta\), uniformly even
  when \(m\) grows with \(n\).

The two arms are parts of one deterministic orbit. For example,
fix a sufficiently large \(n\) and take the corresponding \(k\)
whenever allowed. We can prescribe the relative order of the
two arms at arbitrarily many block boundaries while confining
the entire orbit to a bounded real interval independent of the
number of prescribed signs. The denominators grow with that
number. This construction gives no ordinary integer counterexample.

## 1. Transport between any two symbols

Write \(A=2^n,\ B=3^k\). We require a pair of parity words \(u,v\)
such that a starting difference \(h\) becomes \(j\), both grades
being \(k\). In affine expressions this means
\[
                       N(v)-N(u)=Aj-Bh .
\]
At each end of the block reserve a buffer of fixed common length
\(l\), weight \(b\), with \(0<l-b\log_2 3<1\). Take \(l\)
large enough for [Pairs §6](Pairs.md) for the finite list of
transitions \(h\mapsto1\) and \(1\mapsto j\). Such choices exist
by taking \(l=\lceil b\log_2 3\rceil\). Fix the corresponding
pairs once. In the middle we want gap 1 to return to 1.

For the middle the following rows are enough. The two inputs
\(z,z+1\) go in the indicated number of shortcuts to the two
outputs \(y,y+1\), with both odd counts equal to the listed
weight. A minus sign interchanges their order. Each row is an
ordinary integer calculation, replayed in [arms.py](arms.py).

| Row | Length | Weight | \(z\) | \(y\) | Sign |
|---|---:|---:|---:|---:|:---:|
| I | 7 | 3 | 75 or 89 | 16 or 19 | + |
| I | 7 | 3 | 74 or 88 | 16 or 19 | − |
| J | 12 | 8 | 126 | 205 | − |
| K | 9 | 4 | 117 | 19 | − |

The J row is the reversing cell of
[PR 226](https://github.com/GettysburgResearch/collatz/pull/226).
For the two successive alternatives within either I row the
sorted lower intercept numerator increases by exactly 6, since
\(2^7(19-16)-3^3(89-75)=6\). The same increment applies to
either labeled arm regardless of its current orientation.

Write \(s=n-2l,\ t=k-2b\). Choose \(r\) between 0 and 19
congruent to \(7t-3s\bmod20\). Use \(r\) copies of K. The
numbers of I and J are
\[
            (8s-12t-24r)/20,\qquad (7t-3s-r)/20.
\]
These are integers by the congruence, and both are
\(\gg n\) since \(3/7<1/\log_2 3<8/12\).
Order the I and J rows with bounded prefix discrepancy by
balancing the two log ratios as in Pairs §4. The \(r\) extra
rows cost only a bounded amount. Alternatively use a mechanical
word with their fixed counts. Since both row frequencies stay
positive, the mechanical order gives bounded gaps between I
positions and bounded log discrepancy, including at the ends.
Use this order. Set every I sign to plus except for at most one
minus to make the total number of reversals even. For every I
independently use either alternative in its chosen row.

Both arms have bounded discrepancy throughout a block, with a
bound depending only on the finite alphabet. This includes the
two fixed buffers.

## 2. Closing the two arms

Concatenate all the first words in order, giving \(U\), and all
the second words in order, giving \(V\). Set \(P=2^{mn}\),
\(Q=3^{mk}\). Then
\[
             N(V)-N(U)=-(P+Q)h_0,\quad
             x=\frac{N(U)-P h_0}{P-Q}.
\]
The two affine arms take \(x,x+h_0\) to \(x+h_0,x\) and have
the desired gaps by construction. Equivalently
\(x=N(UV)/(P^2-Q^2)>0\), and \(x+h_0=N(VU)/(P^2-Q^2)>0\).
Their denominators are odd. Inverting from the endpoints as in
[Five §1](Five.md) shows that every parity is legal.

At each block boundary the update has the form
\(y\mapsto2^{-\delta}y+\tau\), where \(\tau\asymp_{\mathcal H} n\).
Indeed the \(k\) odd translations each contribute \(1/2\) times
a suffix slope bounded above and below on this block. Summing
the geometric series backwards around the repeated closed list
gives the height estimate at the boundaries. Partial block slopes
are bounded above and below, and the internal translations sum
to \(O_{\mathcal H}(n)\). Thus the estimate holds everywhere.

## 3. Exact denominator, then least period

Vary the I choices independently. For
\(C=N(U)-Ph_0\) the increments are precisely \(6\cdot2^u3^v\)
with \(u\) the number of steps before the row and \(v\) the weight
after the row. They are units at every divisor of \(D=P-Q\).
The gaps between choices are bounded in shortcut steps, including
across buffers, with strictly increasing prefix length and
strictly decreasing suffix weight. Consequently the small-modulus
argument and the truncated sieve of [Five §6](Five.md) apply with
\(mn\) in place of \(L\). For clarity, for a large prime \(p\mid D\)
take a consecutive window of \(\lfloor(\log_2 p)/100\rfloor\)
shortcut dates and vary only I rows wholly inside. There are
\(\gg_{\mathcal H}\log p\) such rows for large enough \(p\).
Distinct choices give distinct words of common weight, hence distinct
interval numerators smaller than \(3^{\lfloor(\log_2 p)/100\rfloor}<p\).
Thus at most one choice hits the required residue after the outside
choices are fixed. All constants are independent of \(m\).
The sieve gives probability
\(\varphi(D)/D+O_{\mathcal H}(\exp(-c\sqrt{mn}))\) of gcd one.
This leaves exponentially many ordered choices with denominator \(D\).

The least period divides \(2mn\). If the repetition number is
even then the two arms begin at the same state, impossible.
If it is odd \(r\ge3\), it divides \(mn\) and \(mk\).
Put \(a=2^{mn/r}\), \(b=3^{mk/r}\), so \(a>b\ge1\).
The shorter period determinant is \(a^2-b^2\), strictly smaller
than \(D=a^r-b^r\). The reduced denominator must divide that
shorter determinant, a contradiction. Finally a single cycle
accounts for at most \(2mn\) choices of starting point. This
proves the count.
