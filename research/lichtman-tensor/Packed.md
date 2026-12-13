# One fixed quadratic factor for the three shifted traces

**PROPOSED written corollary.** The tuple in
[Coincidences](Coincidences.md) can be replaced by one whole
binary trace function. Take d to be the first odd multiple of
31 above $C\log_2(3M)$, increasing C if needed to keep
$d\le 2C\log_2(3M)$. This uses the interval of choices in
[Systems](Systems.md). The new test is
$$
           z\longmapsto\operatorname{Tr}_{2^k/2}
             \left(z^{x+1}(\alpha_1+\alpha_2 z+\alpha_3 z^2)\right).
$$
The three coefficients in $\mathbb F_{2^{31}}$ are fixed once
and for all. Equality of these functions implies
equality of the tuples on the same degree k. Here $k=dm$ is odd
and divisible by 31. Work in one algebraic closure.

Choose the coefficients with binary traces one in this small
field so that no nonempty sum of at most two distinct Frobenius
conjugates per indexed coefficient vanishes. To see existence
choose them independently on the trace-one hyperplane. In any
one prescribed sum, hold all except a participating coefficient
fixed. With one occurrence of that coefficient the equation has
at most one solution. With two at distinct indices through 30
it has at most two, since the kernel of the difference of the
two Frobenius maps has order two by primality of 31. The union
bound is less than one since
$$
                (1+31+\tbinom{31}2)^3 \frac{2}{2^{30}}<1 .
$$
Here distinct indices are required even if a choice of coefficient
would make their values coincide.

On nonzero field elements read the reduced polynomial modulo
$Z^{2^k-1}-1$. At an orbit of doubling on exponents of length h,
each contributing label $i=1,2,3$ has starting exponent $x+i$
in that orbit. At a specified residue of the orbit its contribution
to the coefficient is
$$
       \sum_{j=0}^{k/h-1}\alpha_i^{2^{a+jh}}
$$
for some a determined modulo h. If $31\mid h$ this is one
conjugate, since $k/h$ is odd. The no-vanishing property allows
one to recover exactly the contributing labels and their
conjugate indices by comparing any two such sums.

If $31\nmid h$, then $h\mid k/31$. Every label contributing
to any such orbit has exponent divisible by
$$
                        \frac{2^k-1}{2^{k/31}-1}>2 ,
$$
since multiplication by $2^{k/31}$ fixes that exponent
modulo $2^k-1$. Thus across all such orbits at most one of
the three labels contributes. Its contribution at every
residue in its orbit is one by the trace condition and
oddness of $k/(31h)$. Its label is determined by elimination
using the longer orbits. This decodes the individual doubling
orbits and gives the tuple of three trace functions.

Conversely, equality of tuples means equality of the individual
doubling orbits. This alone need not specify the Frobenius
indices of the longer orbits in the packed function. The implication
needed for all upper bounds is from the packed function to the
three traces. Testing equality of coefficients is legitimate
since the reduced polynomial has degree at most $2^k-2$ on
$2^k-1$ nonzero field elements. Both kinds of functions vanish
at zero.

## Explicit coefficients

Take a root u of $X^{31}+X^3+1$ over the binary field. One
working choice is
$$
           \alpha_1=1+u^3,\qquad
           \alpha_2=1+u+u^3,\qquad
           \alpha_3=1+u^7.
$$
Run the [finite certificate](check_packed.py) here with assertions
enabled.

~~~sh
python3 -B check_packed.py
~~~

The polynomial has no linear factors and divides $X^{2^{31}}-X$
by repeated squaring. Hence it is irreducible since 31 is prime.
The script represents elements by the binary coefficients in
the polynomial basis. It checks the three traces and forms
each list of 497 sums of at most two conjugates, including the
empty sum. All 247,009 pairs of values from the first two
lists are tested for cancellation against the third. This
check supplies the three field elements independently of the
counting proof of existence.
