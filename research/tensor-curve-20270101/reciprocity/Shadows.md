# Bounded periodic pieces from simultaneous congruences

**Explore · PROPOSED written proof.** This is a local lemma for
the ordinary shortcut $X_n=T^n(x)$, $x$ a positive integer,
$e_n=X_n\bmod 2$, with
$$
 X_{n+1}=B_{e_n}(X_n),\qquad B_0(Z)=Z/2,\quad B_1(Z)=(3Z+1)/2 .
$$
Logs here are natural.

## 1. Statement

Fix $m\ge1$ and for each length-$m$ binary word $w$ a fixed
finite list of polynomials $Q_{w,a}(U,Z)$ over a number field.
A word is silent if every polynomial on its list is identically
zero. Assume each length-$(m-1)$ prefix has at most one silent
extension.

There are constants $c>0$, $C<\infty$, $N_0$ depending only on
these data with the following property. Let $I$ be an interval of
consecutive dates in $[N/10,N]$, $N\ge N_0$. Suppose for all
$n\in I$, writing $w_n=e_n\cdots e_{n+m-1}$, we have
$$
                       Q_{w_n,a}(n,X_n)\equiv0                    \tag{1}
$$
for all $a$ at a chosen place above each of $W$ distinct rational
primes $\ge N/10$. Use the same places throughout $I$. If
$W\ge C$ and $|I|\le cW\log N$, the letters $e_n$ on $I$ split
into at most $C$ consecutive pieces of periods at most $C$.
Clear fixed denominators in advance.

Mark a date if its word is not silent. In each unmarked run
the prefix of length $m-1$ determines the next letter. The words
advance deterministically on finitely many states, so the run
has a bounded initial segment followed by periodic letters of
bounded period. For $m=1$ use the empty prefix as sole state.
Thus only marked dates remain to be analyzed.

## 2. A single algebraic trajectory

At each marked date select one nonzero polynomial of its word.
Starting at $n_0=\min I$, use the prescribed letters to write
$X_n=S_n(X_{n_0})$. The affine map $S_n$ has denominator
$2^{n-n_0}$ and numerator coefficients of size $\exp(O(|I|))$.
Substitute $Z\mapsto S_n(Z)$ at $U=n$ in the chosen polynomial
and clear denominators. The resulting $f_n(Z)$ have bounded
degree and integral coefficients in the fixed field, every
conjugate bounded by $\exp(O(|I|+\log N))$. They are nonzero
for large $N$ as only finitely many evaluations of any original
nonzero polynomial in $U$ can give the zero polynomial in $Z$.

If there are marked dates, these $f_n$ have a common algebraic
root. Otherwise choose a basis from them for their span over the
field. There are at most $D+1$ basis elements for a fixed degree
bound $D\ge1$. Their gcd is one, so 1 is in the span of their
monomial multiples with multiplier degrees at most $(D+1)D$,
by iterating the two-polynomial extended Euclidean algorithm.
Clear a nonzero maximal minor of this coefficient matrix in
solving for 1. An integral polynomial combination thus equals
the nonzero minor. Its field norm has log magnitude
$O(|I|+\log N)$. But by (1) that minor vanishes at each chosen
place by evaluation at $X_{n_0}$, so its norm is divisible by
the product of all $W$ primes. This is impossible for sufficiently
small $c$ and sufficiently large $C$.

Fix a common algebraic root $z$ and set $z_n=S_n(z)$. These
auxiliary states follow the prescribed letters, without a parity
test on the states themselves. At each marked state its selected
polynomial vanishes at its actual integer date. We cannot
yet assume identities in a date parameter.

## 3. The gaps between marked dates

Factor the original nonzero polynomials over
$\overline{\mathbb Q}[U,Z]$. Ignore factors in $U$ alone for
large dates. At each marked date choose a label $F$ from the
irreducible factors with $F(n,z_n)=0$. For consecutive marked
dates $n,n+r$ with labels $F,G$, write $S(Z)=AZ+B$ for their
affine transport. Call the transition exact if
$$
              F(U,Z)\mid G(U+r,S(Z))                              \tag{2}
$$
over $\overline{\mathbb Q}(U)[Z]$.

Only boundedly many transitions can be inexact. Indeed the word
between the dates, including the first marked letter, has a
bounded prefix, whole copies of a fixed block and a bounded suffix,
from a finite list of choices by §1. Bounded lengths can be
treated separately. Centering at the affine fixed point of the
block gives
$$
 S(Z)=b+a\lambda^h(Z-c_0),\qquad r=r_0+hd,\qquad
 \lambda=3^k/2^d\ne1,                                             \tag{3}
$$
with $h\ge0$ and a finite choice of parameters $a\ne0,b,c_0,r_0,d,k$.
Here $d\ge1$ is block length and $k$ its odd count.

If $z_n=c_0$ then $z_{n+r}=b$. For sufficiently large dates
this forces $F(U,c_0)=G(U,b)=0$ identically since the list is
finite. Both labels are then linear constant-root factors and
(2) holds. Otherwise in a fixed complex embedding
$$
              |z_n-c_0|\asymp N^\alpha,\qquad
              |z_{n+r}-b|\asymp N^\beta
$$
for exponents in a fixed finite set. Indeed expand $F(U,Z+c_0)$
in powers of $Z$. Each nonzero coefficient at $U=n$ has size
comparable to $N$ raised to its degree in $U$. At a nonzero root
the largest term must be comparable to one of the others, giving
the asserted power. Apply the same argument to $G$. Thus
$$
                  h\log\lambda=(\beta-\alpha)\log N+O(1).
$$
There are only boundedly many possibilities for $h$ **on this
entire interval**, even though they may depend on $N$.

For each of the boundedly many $F,G,r,S$ failing (2),
$\operatorname{Res}_Z(F(U,Z),G(U+r,S(Z)))$ is nonzero by
irreducibility and has uniformly bounded degree in $U$. It must
vanish at $U=n$, giving only boundedly many such dates in total.

## 4. Exact chains

The inexact transitions split the marks into boundedly many
chains. Within each chain the irreducible labels are transported
into each other by invertible affine changes. Thus (2) also holds
between any two dates in the chain using the entire transport.

Suppose a label $F$ repeats at distance $r>0$. For this transport
$A=3^k/2^r\ne1$. Make $F$ monic in $Z$ over
$\overline{\mathbb Q}(U)$ and center $Z$ at the fixed point of
the transport. The resulting monic degree-$d'$ polynomial $H$
satisfies
$$
                   H(U+r,A Z)=A^{d'}H(U,Z).
$$
If its constant term were a nonzero rational function $h(U)$,
then $h(U+r)/h(U)=A^{d'}$, impossible since the left side tends
to 1 at infinity. Thus by irreducibility $H=Z$. The repeated
label has a constant root and so does every label in its chain.

A chain without a repeated label has boundedly many marks.
Otherwise its marked states lie in a fixed finite set of
algebraic constants. Fix a valuation above 2 with $v(2)=1$.
Once a state has negative valuation, both branches decrease it
by exactly one. From the first such state in the chain to its
last marked date there are only boundedly many steps by the
minimum of zero and the valuations in the fixed set. During the
preceding integral portion at most one branch stays integral
at each step because $B_1 Z-3B_0 Z=1/2$. If a marked state
repeats within this portion, the itinerary from its first
occurrence repeats until the last integral state. Its least
period is bounded by the maximum of the finite return times
for periodic states of the fixed set under this deterministic
partial map. Before the first repeated marked state only
boundedly many marks occur. Treat an exit letter separately.
Using §1 on unmarked gaps, this gives boundedly many
bounded-period pieces within each chain. Gaps between chains and
the initial and final unmarked runs obey the same rule. Increase
$C$ accordingly.

This lemma assumes the simultaneous congruences on the indicated
interval. It does not itself propagate them.

## 5. Finite checks

Run `python -B check_shadows.py` here with SymPy. The
[script](check_shadows.py) tests the centered transport on 3,060
powers of words and checks 186 exact or inexact polynomial
transports by resultants. It also clears eight coefficient
matrices for lists of polynomials with a common root in every
proper sublist but no common root in the full list. These checks
cover finite algebra, without testing the asymptotic thresholds.
