# Four offsets with arbitrary exponents

**Proposed written theorem.** Assume the inputs of [Coefficients](COEFFICIENTS.md), [Torus](TORUS.md), [Mixed](../offsets/MIXED.md), and [Curve4](CURVE4.md).
Outside a finite set of positive odd launches, each fixed launch X admits
a constant \(\eta_X>0\) with the following property. Take at most four
distinct positive dates in I with \(N=\max I\) sufficiently large, an
integer \(k\ge2\) and arbitrary integer coefficients with \(k\nmid B_N\).
Then
\[
   \boxed{\displaystyle
     \sum_{q\text{ prime}:\ k\nmid\sum_{u\in I}B_u v_q(C_u)}
                           \log_2 q\ \ge\ \eta_X N .}           \tag{1}
\]
In particular this holds at every sufficiently late fixed launch on
any orbit with distinct odd states. The finite exceptional set is
ineffective. This argument does not exclude escaping orbits.

By the reductions in Coefficients §1 the only case to consider is
four comparable dates on a path with distinct odd states, with
coefficients all nonzero modulo a prime p. Allow p and these coefficients
to vary. Suppose the total log weight of primes violating the relation
modulo p is \(o(N)\). As in Mixed, choose a sequence generic on a
minimal locus of the orbit coordinates. Group the coordinates according
to whether each pair lies on a curve. If the terminal group is a
singleton, Torus (1) gives primes of total log weight \(\gg N\)
appearing exactly once across the four offsets. Each violates the
relation, a contradiction.

## 1. More than one group, with a terminal curve

Use the parametrizations and notation of Mixed §§1–2. For each
nonsingleton group replace the parity polynomial F there by the
reduced product of monic irreducibles whose weighted order is nonzero
modulo p, as in Coefficients (3). Take a subsequence fixing these
polynomials. The degrees f are positive for groups of size two or
three. Otherwise all primes outside a fixed finite set would have
zero weighted order for that group, contrary to Coefficients (1).
For a singleton use the polynomial \(t-X\) on its own coordinate.

Outside a fixed enlargement of S, a prime meeting the product of any
two of these polynomial values exactly once gives nonzero weighted
order from the two groups. This uses the fixed resultant exclusions
as in Coefficients §1. Thus (3) of Mixed and its consequence for primes
of order one hold unchanged. The case of exactly two groups is
impossible. In the remaining mixed case with one terminal pair and
two singletons, such a prime must be absorbed by the omitted group
or be bad. Hence both inequalities of Mixed (4) still hold, the
upper bound using the curve with the later singleton and the lower
bound using both singletons.

We recall the resulting numbers to address the change of modulus.
With notation local to this paragraph, \(a,b\) are the two degrees
of the terminal pair, \(m,m_N\) their orders at zero, and k the
limiting proportion of parameter height contributed at two, with
\(r=1-k\). Mixed gives \(f=1\), \(r>1/5\), \(k\ge0.63\),
\(m>0.78a\), \(m_N>0.78b\), \(b>a\), and
\[
                0.37(b-a)\ge k(b-m_N)+rm .                     \tag{2}
\]
Except for at most one root, every root of the product of both
labels has multiplicity at least two, since a simple root necessarily
has nonzero weighted order. The last label has at least \(m_N\)
distinct roots by differentiation. Therefore \(2m_N\le a+b+1\),
with no parity condition needed. As in Mixed this implies
\[
         b\le(a+1)/0.56,\qquad
         0.37(b-a)\ge0.315(b-a-1)+0.156a .
\]
Thus \(a\le3,b\le7,m=a\). If \(b-a\) is even then
\(b-m_N\ge(b-a)/2\), whence (2) yields
\(0.055(b-a)>0.2a\), impossible by the displayed upper bound on b.
For odd \(b-a\) the list and contradictions are exactly those of
Mixed §3. This eliminates all mixed groups.

## 2. The remaining curve

When all dates are on one curve, the one-variable argument in
Coefficients §1 forces the weighted orders to vanish modulo p at
all geometric roots. [AllFour](ALLFOUR.md) then gives finitely many
normalized image curves across all launches. On any of these,
the diagonal has finite intersection since the coordinates have
different degrees. The common limiting value \(\xi_X/X>1\) thus lies
in a finite set. [Uniform §4](../offsets/UNIFORM.md) shows there
are only finitely many possible launches. This proves (1) for all moduli.

## Appendix. A shorter argument for odd primes in the generic case

For \(p\ge3\) the generic terminal case also follows from Torus
§§1–2 and abc on just the monomial R of Torus §3. Retain the notation
and equations (2)–(4) there. Call a prime good if the weighted order
vanishes modulo p. Bad primes together have weight zero. All sums
below ignore a bounded charge per bad prime, including when their
orders are large.

Each \(E_i\ge1-2d\) since \(\sum E_i\ge1\). Also
\(L_i\ge1-2d\), using \(b\le a_i+c_j+c_l\) for
\(\{i,j,l\}=\{1,2,3\}\) except for \(b=1,A=0\).
There must be a good prime with \(b=1,A=a_i=1\) for every i
at every sufficiently late term. Outside this configuration
\(c_i\le2\sigma_+\), since at \(b=1,A\ge2\) one has
\(A\le2(A-1)\), and the other cases follow directly from Torus (3).
Yet \(E_i\ge1-2d>2\Delta\). Thus \(B_{n_i}=-B_N\)
for all three i, and \(A\equiv b\pmod p\) at good primes.

In particular \(t_{12}=t_{13}=t_{23}=0\) since \(p\ge3\).
Adding the consecutive gcd bounds in Torus (2) before dropping
the nonpositive term \(-\tau_i\) gives
\[
   2t_0\le L_3-L_1+\tau_3-\tau_1
         \le L_3-L_1+s_3=s_1+u_3-u_1\le\Delta .
\]
Now Torus (5) for R contradicts
\[
       (1-d)(1-2d)\le K_1\le T+G\le 3\Delta/2 .
\]
This variant uses no additional generic pair involving a ratio.
