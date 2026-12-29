# Finding the low-peak word

**Explore · PROPOSED.** This is the algorithmic counterpart of
[Balance](Balance.md). The low-peak option in [route.py](route.py)
has the same asymptotic length guarantee as the direct decoder of
[Routes](Routes.md). It also achieves the peak bound of Balance in
deterministic polynomial bit complexity. Neither the actual
exponent of that running time nor the edit count is optimized.

## Usage

With the verified table of [Three](Three.md), run

~~~sh
python3 -B route.py /path/to/slots.bin 27 67 --balanced | python3 -B check_route.py 27 67
python3 -B check_balanced.py
python3 -B check_many.py /path/to/slots.bin --balanced
~~~

The option changes just the decoder of selected grid words.
[balanced.py](balanced.py) is itself independent of that table.
The plain decoder can be much faster and uses less memory.
The peak guarantee in Balance applies when using the option.

## Recurrence

Use the coordinate $Z=2x+1$, in which a slot of digit $k$ has
$2Z'=3^k Z+1$. Fix counts $a,b$ and integral endpoints $x,y$,
possibly negative. Write
$$
       d_0=2^b(2y+1)-3^a(2x+1)=C+2^b .
$$
After $j$ slots let $i$ be the number of multiplications **left**,
and set
$$
      d_j=2^{b-j}(2y+1)-3^i Z_j .
$$
A transition by digit $k$ subtracts $k$ from $i$ and gives
$d_{j+1}=(d_j-3^{i-k})/2$. Require integral nonnegative offsets.
They must be odd until the final zero. The goal is $j=b,i=d_b=0$.
If these conditions hold then the affine endpoint is correct.
Every intermediate division is exact since a nonintegral dyadic
can never recover integrality. Conversely a word with the prescribed
clocks gives precisely such a path by reading the recursion backwards.

For a chosen exponent $h\ge0$, bound every prefix multiplier by
$M=2^h$. At depth $j$ the new condition is
$$
              3^{a-i}\le2^{h+j}.
$$
Compute the smallest such remaining count $i_j$ at each depth.
If $i_b>0$ the cap is impossible. Setting $m_b=0$ and
$m_j=2m_{j+1}+3^{i_{j+1}}$, we must have $d_j\ge m_j$.
The search tries legal counts in descending order, respecting
the clock, parity and minimum conditions and caching failures.
The number of slots remaining must suffice for all remaining
multiplications at three per slot.

## Size of the search

For fixed $j,i$ all offsets agree modulo $3^i$. Indeed
$2^j d_j$ differs from $d_0$ by a sum of multiples of $3^i$.
Also
$$
       0\le d_j/3^i\le d_0/(2^j3^i)\le M d_0/3^a .
$$
Thus one can identify $d_j$ exactly by its low bits at this
$j,i$. Use $w$ bits where $2^w>M d_0/3^a$. A difference
divisible by both $3^i$ and $2^w$ would otherwise exceed
the entire range. The failure cache uses $i$ and these low
bits together. These bounds give $O((a+1)(b+1)(1+M d_0/3^a))$
states, each using polynomially many bits. The search is acyclic
and each state has at most four children. Even linear scans for
cache membership would suffice for polynomial time.

On every retained grid instance $d_0/3^a=u+1/Q$ is bounded above
and away from zero. Start at a power of two of order
$1+b3^a/d_0+Q$, capping it at a power of two above $3^a$.
Double the cap on failure. By (1) of Balance some cap of size
$O((1+b)^{80})$ suffices, since $u\ge1/32$. Hence the first
successful cap also satisfies this bound. The proof does not need
a numerical threshold for the rotation argument and it makes
no prediction of comparable efficiency on infeasible, arbitrary
nongrid instances.

Applying this search at every call of the grid decoder gives
the claimed complexity by Routes. The final peak follows from
the bounded translations and bounded outer pieces in Balance.
The signed loop, if present, is built with the same clocks and
the same reserved prefix and suffix. All other legality and
stopping checks in the constructor remain in force.

## Checks

[check_balanced.py](check_balanced.py) composes all 5,461 digit
lists through length six directly, finding the best cap exponent
for each pair of clocks and offset. It compares 21,462 decisions
of the capped search against this dictionary, including near misses.
The run passed.

On the final pair of [check_many.py](check_many.py), the signed
lower-bound families at depth 1024, the independent raw verifier
gave the following. These are individual witnesses.

| Decoder | Slots | Raw operations | Edits | Peak bits |
|---|---:|---:|---:|---:|
| Direct | 16,130 | 26,687 | 2,420 | 1,914 |
| Balanced | 16,130 | 26,687 | 2,390 | 1,639 |

The input pair uses 1,021 and 1,625 bits. The unchanged lengths here
do not assert that switching decoders always preserves total length.
For instance the constructor truncates at successful forward records,
which can change when a different word is used.
