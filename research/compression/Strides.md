# Halving on sparse progressions, including after a fixed prefix

**PROPOSED.** The source and halving estimates of
[Compression](Compression.md) extend to the progression
$$
                       x=u+D z,\qquad 0\le z<m,
$$
where $u\ge0$ is any integer, $D$ is odd, $D\le m^C$ for a fixed
$C$, and all prime divisors of $D$ belong to a fixed finite set.
The bound is in terms of the **number of launches** $m$, uniform
in $u,D$ with the stated restrictions. No corresponding assertion
about common-clock image cardinality on such a progression is
needed or claimed.

Thus at most $O_C(m^{.94})$ launches satisfy (1) of Compression
or, among positive ones, fail to fall strictly below half their
own value by $\lfloor8k/5\rfloor$ steps, $k=\lceil\log_2 m\rceil$.
The constant also depends on the prime set. In particular $D=3^Q$
for any $0\le Q\le C' k$ works. This includes **conditional**
halving after any prescribed initial parity word of length $O(k)$
followed by $k$ free input bits. Indeed the launches with the
specified prefix of length $l$ in an aligned interval of $2^{k+l}$
integers are one progression of step $2^l$. After $l$ steps the
values are one progression of step $3^{J_l}$. Halving here is
relative to the state at date $l$.

## Changes in the argument

The first $k$ letters still distinguish the inputs since $D$ is
odd. Put $q=J_k$ and observe instead
$$
 f_D(N)=\left[ [2^{-k}(N+3^q u)]_{3^qD}\right]_{2^t}.
$$
The quotient of the actual middle state $T^k x$ by $3^qD$ now
has integer part in an interval of length $O(k+1)$ since
$x/(D2^k)$ varies by at most one. Thus the upper bound from
future parities is unchanged. The two translation costs in
[Replacement](Replacement.md) are unchanged as well, because there
is still one inner cyclic wrap. All likelihood calculations apply
word for word.

For [Observation](Observation.md), take the difference $J$ of
distinct inner residues at modulus $3^qD$. Again the original
lists are recovered from the full residues already modulo $3^q$
after removing the known constant term. We now have $|J|<3^qD$.
Keep all inactive forms and add the terminal coordinate
$$
          Z_*=J-\sum_{i\in I}\Delta_i\in 2^{-k}3^q D\mathbb Z.
$$
It is nonzero by the same real size bound since $|J|\ge2^t$.
The divisibility follows by multiplying by $2^k$ and taking
the difference of the two congruences at the enlarged modulus.
Assign this coordinate the degenerate interval $[q,q]$, last at
two and first at three. In fact $K$ is already inactive, so
$Z_*=Z_K$ and it is enough to prioritize this last inactive form
at three. Its valuation there gives the extra saving
$v_3(D)\log_2 3$. At every other allowed odd prime take any basis
starting with the terminal form. All coordinates are integral there
and the terminal one gives the saving $v_p(D)\log_2 p$.
The total extra saving is exactly what is needed to absorb
$\log_2 D$ in the real bound on $J$. The set of places is fixed.
Cleared heights are at most $2^{O_C(k)}$ and the Subspace Theorem
applies with a fixed positive exponent as before. This proves
the required observation property. The rest of §§3–4 and the
halving argument of §5 in Compression need no change.

The same proof allows an additional odd factor of size $m^{o(1)}$
with arbitrary prime divisors. Drop those extra places and absorb
the $o(k)$ cost in the strict observation margin.
