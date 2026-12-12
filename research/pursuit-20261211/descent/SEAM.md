# One exceptional date can break the backward propagation

**PROPOSED, finite obstruction to an extension of
[Parity Rank](PARITY_RANK.md).** Fix any \(N\ge5\). There
are arbitrarily large odd s and four ordinary positive odd
Collatz segments \(x_{t,i}\), \(-N\le t\le N,\ 1\le i\le4\),
all in \([s,4s)\) and all distinct. Give them their common
windings
\[
 b_t=\lfloor(t+1)\gamma\rfloor-\lfloor t\gamma\rfloor,\qquad
                     \gamma=\log_2 3.
\]
The tags \(c_{t,i}\) in
\[
 Z_{t,i}=c_{t,i}x_{t,i},\qquad
          2^{b_t}Z_{t+1,i}=3 Z_{t,i}+c_{t,i}
\]
are 2 or 4 except at one date, where the set of tags is
\(\{1,2,4\}\). At that date the four unwrapped labels
\(Z_{t,i}\) are within \(O_N(1)\) of \(4s\).
Before and after a four-date disturbance all tags agree at each
date and the pair sums \(Z_{t,1}+Z_{t,4}\) and
\(Z_{t,2}+Z_{t,3}\) agree. Yet the equality does **not**
propagate backward through the disturbance.

## The four dates

Use signs \(+,-,-,+\). Write H and F for the signed sums of
labels and tags at a date. The required table, including the dates
adjoining the disturbance, is

| t | \(b_t\) | tags in column order | F | H | \(H_{t+1}\) |
|---:|---:|:---|---:|---:|---:|
| \(-4\) | 2 | \(4,4,4,4\) | 0 | 0 | 0 |
| \(-3\) | 1 | \(4,2,2,4\) | 4 | 0 | 2 |
| \(-2\) | 2 | \(4,4,2,4\) | 2 | 2 | 2 |
| \(-1\) | 2 | \(2,4,4,4\) | \(-2\) | 2 | 1 |
| 0 | 1 | \(1,2,4,2\) | \(-3\) | 1 | 0 |
| 1 | 2 | \(4,4,4,4\) | 0 | 0 | 0 |

All other tags are 4 and all other signed sums are zero.
Every edge has \(2^{b_t}H_{t+1}=3H_t+F_t\).
Also the native exponents
\(a_{t,i}=b_t+\log_2 c_{t+1,i}-\log_2 c_{t,i}\)
are positive. In particular at the exceptional date they
are \(3,2,1,2\) in that order.

## Realization by positive integers

Extend the prescription one date to the left, to \(-N-1\).
Use \(y_i=x_{1,i}\) as free endpoints for this past. Each
column has exactly one admissible residue for \(y_i\) modulo
\(3^{N+2}\), obtained by iterating
\[
                    x_{t,i}=(2^{a_{t,i}} x_{t+1,i}-1)/3 .
\]
Indeed the numerator after k substitutions has leading
coefficient a power of two, and integrality of the earliest
state implies integrality at all intermediate dates by the
nested congruences. Odd \(y_i\) give odd past states.

The four residues satisfy \(y_1-y_2-y_3+y_4=0\) modulo
\(3^{N+2}\). To check this, take any representatives giving
integral past states. Their actual signed sums and the prescribed
H satisfy the same inhomogeneous recursion, so their difference
at time 1 vanishes modulo \(3^{N+2}\) by forward iteration.
Here \(Z_{1,i}=4y_i\), with 4 invertible modulo that modulus.

From date 1 through date N every column has the same prescribed
future exponents \(a_t=b_t\). There is a common odd class
modulo \(2^{1+\sum_{1\le t<N} b_t}\) that realizes this word.
For instance prescribe an odd terminal value modulo two, then
solve \(3x_t=2^{b_t}x_{t+1}-1\) successively modulo the
growing powers of two. Each right hand side is odd and 3 is
invertible. Forward substitution gives the exact valuations.

Combine the two residue prescriptions by the Chinese remainder
theorem. Their common modulus M is the product of those powers
of two and three. The four classes still have signed sum zero
modulo M. Take \(y_1\) arbitrarily large in its class. Choose
fixed increments \(0<h<k\) with \(y_1+h,y_1+k\) in classes
two and three, and put
\[
                  (y_1,y_2,y_3,y_4)
                =(y_1,y_1+h,y_1+k,y_1+h+k).
\]
The last class is automatic. We may make both h and \(k-h\)
as large as desired in terms of N by adding multiples of M.
The actual signed sum is now zero at time 1, so the whole
prescribed table holds by the two directions of the recursion.

Set \(s=x_{0,3}=(2 y_3-1)/3\). Then
\(x_{0,1}=(8y_1-1)/3<4s\) and the other two states at time
zero are \(2s+O_N(1)\). All time-zero labels are
\(4s+O_N(1)\). Forward and backward substitution gives, for
fixed N,
\[
               Z_{t,i}=4s\,2^{\{t\gamma\}}+O_N(1).
\]
For \(t\ne0\) the fractional part is strictly between zero and
one, and \(c_{t,i}\in\{2,4\}\), proving the strict bounds
\(s<x_{t,i}<4s\) for large s. This also ensures positivity.
States at different dates are distinct for large s by the
different limiting angular coordinates. Within a date the
normalized labels are affine functions of the corresponding
\(y_i\) with the same positive slope, and bounded offsets
depending only on the table and N. Choose the gaps between
the \(y_i\) large enough to separate those labels everywhere.
Distinct labels with power-of-two tags on odd states also have
distinct odd parts. The extra initial step ensures even the
first retained states are prime to three.

## Scope

The obstruction holds with just one exceptional date in an
arbitrarily long window, and with the four angles at the
exceptional date as close as desired. It also fits any larger
width bound. It shows why omitting a sparse set of third-tag
dates cannot by itself justify the exact backward implication.

These are four finite segments, with s and the starts allowed
to change with N. They have not been realized as four translates
in a single cycle. There is no bound here on how large a stretch
of this type a single hypothetical cycle could contain.

[Direct63Seam.lean](Direct63Seam.lean) checks the displayed
table's edge identities and positive native exponents, along
with the short power comparisons giving the windings. Run
`lean -DwarningAsError=true Direct63Seam.lean` with Lean 4.36.0.
The printed axiom list is empty. The realization argument for
arbitrary N is written mathematics.
