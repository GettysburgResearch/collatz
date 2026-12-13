# A sharp window bound for polynomial values with moving coefficients

**Proposed conditional theorem.** Use
[OpenAI, effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L223-L282)
on fixed total spaces, now for points of bounded degree. This is an
unverified external preprint assumption. We use the discriminant term
but no effectivity. The ordinary affine-map estimate in
[DIFFERENCES §1](DIFFERENCES.md#1-the-affine-maps-on-one-interval-avoid-algebraic-curves)
uses classical finite Diophantine type. All logs are binary.

Take any positive odd trajectory
$2^{a_j}y_{j+1}=3y_j+1$ and $H=\log_2 s$ for $s\to\infty$.
For an integer polynomial $f(U)=a\prod_{i=1}^d(U-\alpha_i)$ set
$$
               M_s(f)=|a|\prod_i\max(s,|\alpha_i|).
$$
In particular $M_s(f)\ge s^d$, and $|f(y)|\le5^d M_s(f)$ on
$[s,4s)$. Write R for the product of distinct prime divisors of
the absolute value, with $R(0)=0$.

**Theorem.** Suppose $\|t\log_2 3\|\gg_\mu t^{1-\mu}$ for every
positive integer t. Fix $d\ge1$, $K>0$ and $\delta>0$.
Uniformly in every primitive squarefree integral polynomial f
of degree d with coefficients at most $s^K$ in absolute value,
in each interval of $\lfloor H\rfloor$ consecutive dates we have
$$
 \boxed{\displaystyle
 \#\{j:s\le y_j<4s,\quad R(f(y_j))\le M_s(f)s^{-\delta}\}
         \ll_{d,K,\delta,\mu} H^{1-1/\mu}.}                       \tag{1}
$$
The polynomial can change with the interval, trajectory and scale.
It is fixed over the selected dates. Neither the relative sizes
of its roots nor the path between tested dates are restricted.
In particular even the fixed-target test $R(y_j-z)$ allows z
of polynomial size. This changes the strength of the input
compared with the rational-point case in DIFFERENCES.

**Examples and sharpness.** This applies to $y_j^d-z$ for any
nonzero integer $|z|\le s^K$. It also applies to $f(U)=U^d-z^d$
for nonzero z in the test range, taking $K>d$. For fixed d
the latter family attains the limsup exponent $1-1/\mu_*$
at $\delta=1/10$, where $\mu_*$ is the actual irrationality
exponent. Indeed take $z=y_0$ in
[DIFFERENCES §4](DIFFERENCES.md#4-why-there-really-is-a-loss-at-one-target).
Each exhibited difference $y_j-z$ has a divisor $2^{\lfloor H/8\rfloor}$
and hence the same holds for $y_j^d-z^d$. Its radical is at most
$O_d(s^d 2^{-H/8})$. There are $H^{1-1/\mu_*+o(1)}$ such dates
and the square count attains exponent $2-1/\mu_*$ by the same
construction. These lower bounds are independent of the preprint.
They explain why the fixed-polynomial case in
[INTERSECTIONS §4](INTERSECTIONS.md#4-what-survives-for-prime-powers)
admits a stronger conclusion than one should expect uniformly.

## 1. A fixed number of simultaneous cuts

Suppose (1) fails, taking a sequence on which the exceptional
count divided by $H^{1-1/\mu}$ tends to infinity. As in
[DIFFERENCES §2](DIFFERENCES.md#2-small-parameters-and-many-distinct-lines)
retain a subinterval of length $o(H)$ on which the same ratio
tends to infinity. Work from the first retained hit $Y=y_0$,
writing $y_j=l_jY+w_j$. At all retained dates $l_j,w_j$
are rational of logarithmic height $o(H)$. By DIFFERENCES (4)
the available pairs $(l_j,w_j)$ escape any bounded-degree
algebraic exclusion, even with varying coefficients.

Factor f into primitive irreducible integral factors $f_i$ of
degrees $e_i$. We may pass to a subsequence with their number
and degrees fixed. Each has coefficients bounded by $s^{O_{d,K}(1)}$
by the elementary factor-height bound. For each i choose one
root $\alpha_i$ of $f_i$, reusing the symbol for this shorter
list, and put $E_i=\mathbb Q(\alpha_i)$. The field can vary
through the sequence, with degree $e_i$. In absolute projective
height units we have
$$
       e_i h(\alpha_i:Y:1)=\log M_s(f_i)+O_d(1),\qquad
       \log|\operatorname{Disc} E_i|\ll_{d,K} H .                  \tag{2}
$$
Indeed the archimedean part after multiplication by $e_i$ is
the sum over conjugates of $\log\max(Y,|\alpha|)$, changing
by at most $2e_i$ on replacing Y by s. At finite places Y is
integral and the contribution is exactly the log absolute
leading coefficient by primitivity and multiplicativity of
the nonarchimedean Gauss norm. The discriminant bound follows
from the monic minimal polynomial of the integral element
$a_i'\alpha_i$ where $a_i'$ is the leading coefficient of $f_i$,
as in [NORMS §1](NORMS.md#1-freeze-the-relative-clock).

Fix m, to be chosen sufficiently large in terms of $d,K,\delta$
alone. We need the **same m dates for all factors**. For each i
use the field of sequences of elements of the varying $E_i$
modulo the same nonprincipal ultrafilter. In this field the
subfield $k_i$ of elements of absolute height $o(H)$ is relatively
algebraically closed. In fact any algebraic root of a fixed-degree
polynomial with small coefficients has small height by the standard
root bound at each place, summed with absolute normalization.
Y is transcendental over $k_i$.

As in DIFFERENCES §2, over $k_i$ take the plane if
$\alpha_i,Y$ are independent, or the geometrically integral
plane curve of their relation otherwise. For each i use
coordinates $(X,Y)$ with the first coordinate evaluated at
$\alpha_i$. Choose m dates among the hits so that the lines
$$
                          X=l_jY+w_j
$$
satisfy the general-position or simple-intersection conditions
of that section on **each** of these planes or curves. At any
one selection stage the forbidden parameter sets have bounded
degree along the ultrafilter for every i. Their finite union
still cannot exhaust the hits, by (4) of DIFFERENCES. This
argument permits different defining fields. On each member of
the sequence all exclusions are algebraic over $\mathbb Q$,
and the affine-map bound is uniform over complex coefficients.
In particular all selected $f(y_j)$ are nonzero along the
ultrafilter.

## 2. The discriminant and the contact count

For each factor use the model argument of
[DIFFERENCES §3](DIFFERENCES.md#3-apply-the-rational-point-inequality-on-a-fixed-total-space),
with its chosen $k_i$ in place of k. The small base field is
generated over $\mathbb Q$ by the line parameters and any
coefficients of the plane-curve relation. They **all lie in
$E_i$ on the sequence**, even though the lines are rational
and the curve need not be. The total space is an integral variety over
$\mathbb Q$ and the sequence gives algebraic points whose
residue fields are exactly $E_i$, since X recovers the root.
This checks the bounded-degree hypothesis of Theorem A.
Coordinates of the base have height $o(H)$ and an ample
height on the total space is $O(H)$ for the fixed model.
The generic-fiber lower bound is unchanged.

Writing $N_i$ for the truncated contact normalized by $e_i$,
the theorem and (2) therefore give
$$
          (m-3)\log M_s(f_i)
                \le e_i N_i +\log|\operatorname{Disc} E_i|+o(H).
                                                                    \tag{3}
$$
Here m stays fixed while the tolerance is taken arbitrarily
small. In particular the $o(H)$ can depend on m. The
discriminant bound in (2) does **not** depend on m.

We claim the sum of the contact terms satisfies
$$
       \sum_i e_i N_i
              \le \sum_{j\ {\rm chosen}}\log R(f(y_j))
                           +O_{d,K}(H)+o(H),                        \tag{4}
$$
where again the implied constant in $O_{d,K}(H)$ is independent
of m. First remove fixed model primes and primes where small
base parameters leave the good affine open or the chosen
denominators fail. Their total log cost is $o(H)$ for each i,
by the same height argument as in DIFFERENCES §3, now summing
with residue-field degrees. Explicitly, evaluate a fixed
homogeneous equation for the bad complement, nonzero at the
generic point, on the base coordinates. The sum over places
of the log losses against the local max norm raised to its
degree is bounded by that degree times the base height plus
a constant, by the product formula. Each reduction into the
bad complement costs at least the log norm of its prime ideal
outside fixed model primes.

Also exclude the rational primes dividing a leading coefficient,
a discriminant of the indicated monic polynomials of $a_i'\alpha_i$,
or a pairwise resultant of the primitive $f_i$. Their total
logarithmic size is $O_{d,K}(H)$ by determinant bounds.
At any one of them the total contact is at most $d\log\ell$
for rational prime $\ell$, **regardless of the number of lines**,
by truncation and the residue-degree sum. This is why these
exclusions cost only $O_{d,K}(H)$.

At any other rational prime $\ell$, the plane point has affine
reduction. Contact requires $\alpha_i\equiv y_j$ at some
prime above $\ell$ for some selected j. For this j at most one
factor is possible by the resultants. In that factor at most one
prime ideal is possible and its residue degree is one, since
$a_i'\alpha_i$ generates the full order locally and its residue
is prescribed in the prime field. This is the same calculation
as in NORMS (6). Thus for a fixed j the prime contributes at
most $\log\ell$ and only when $\ell\mid f(y_j)$. Summing over
the dates gives (4).

Finally sum (3) over i and use $M_s(f)=\prod_i M_s(f_i)$. Equations (2)–(4)
give
$$
   (m-3)\log M_s(f)
          \le m(\log M_s(f)-\delta H)+C_{d,K}H+o(H).
$$
But $\log M_s(f)\le(K+d)H+O_d(1)$ by the ordinary Mahler
measure bound at radius s. Choosing
$m\delta>3(K+d)+C_{d,K}+1$ is a contradiction.

The argument requires primitivity and squarefreeness. A large
fixed content or a repeated factor can itself account for
exceptional multiplicities at every date. The theorem concerns
a finite window, and gives no descent criterion on its own.
