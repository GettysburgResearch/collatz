# Sampling at a fixed stride

**Explore · PROPOSED corollary of the argument of
[PrimePositions E7](../PrimePositions.md).** On a positive ordinary
escape $X_n=T^n(x)$, fix integers $r\ge1$, $s\ge0$. The series
$$
                    G_k(t)=\sum_{n\ge0}X_{rn+s}^k\,t^n/n!,
                                   \qquad k\ge1 ,
$$
are jointly differentially independent over $K_{\mathbb C}$ of
PrimePositions. The stride and offset are shared by all the series
in this assertion. It includes only state powers.

Here are the changes to the proof. Use the finite alphabet of
length-$r$ binary words with affine updates
$$
                       S_w(Z)=(3^{q(w)}Z+b_w)/2^r
$$
obtained by following their shortcut branches, where $q(w)$
counts ones. All updates are invertible over the rationals and
have different affine maps. Indeed a word gives exactly one
initial residue modulo $2^r$ permitting integral states up to
its end. Solve $3^{q(w)}Z+b_w\equiv0\bmod 2^r$. This makes
the final state integral at 2, hence also every intermediate
state, because once negative the valuation strictly decreases.
Distinct words cannot use the same class since at most one bit
keeps a given state integral at 2.

The bounded alphabet and affine updates give the same expression
for all later states in terms of one state and the prescribed
letters. Thus [Recognition](../Recognition.md) and PrimePositions
§§1–3 apply with $n$ counting blocks. In particular the aligned
outputs on a common window are polynomials in the initial state
and the date offset with the same degree bounds.

In PrimePositions §4, let $P(U,Z)$ be the polynomial in the last
participating state, of positive degree in $Z$. If two last
letters $w,w'$ have different slopes, then
$P(U,S_w(Z))-P(U,S_{w'}(Z))$ has nonzero top coefficient in
$Z$ since the slopes are positive. If the slopes coincide, the
translations differ and the coefficient one degree below the
top is nonzero. Earlier terms do not change. Thus at most one
last letter allows an identity, as needed in
[Shadows](Shadows.md). Its proof works unchanged over this
alphabet. The unmarked transitions are deterministic, transport
numerator and denominator sizes are still at most exponential,
and the multiplier of $d$ letters is $3^k/2^{rd}\ne1$. In an
exact chain at most one letter can maintain integrality at 2,
and a negative valuation decreases by $r$ per letter.

Consequently PrimePositions §§5–6 still apply. In the periodic
recurrences there use the new multipliers. The resulting bounded
number of bounded-period pieces on block dates $[A,2A)$ expands
into boundedly many bounded-period pieces of bits on
$[rA+s,2rA+s)$. Extending by $s$ singleton letters covers
$[rA+s,2(rA+s))$, contradicting [Octave O](../Octave.md).

We did not include arbitrary functions of the block as extra
observations. With equal slopes a separate block label could
cancel the constant difference in a linear state polynomial,
so the last-letter test would require new justification.
