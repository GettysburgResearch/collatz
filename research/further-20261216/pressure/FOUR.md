# Four independently prescribed counts near one third

**Proposed written theorem with computer-assisted inputs.**
Take independent uniform length-n parity words $w_i$, the i-th
with $k_i$ ones. Write $\sigma_i=\pm1$ and let
$$
     C=\sum_{i=1}^4\sigma_iD(w_i),\qquad
     D(w)=\sum_{j:w_j=1}2^j3^{\sum_{l>j}w_l}.
$$
In the shortcut normalization $2^n T^n X=3^{k_i}X+D(w_i)$
on the starting residue specified by $w_i$.

There exists a closed interval I containing $1/3$ in its
interior such that for **all** choices of $k_i/n\in I$ we
have, with both signs present,
$$
 \boxed{\displaystyle
    \#\{(w_1,w_2,w_3,w_4): C=h\}
              \asymp_R 2^{-n}\prod_{i=1}^4\binom n{k_i}
               \qquad (h\in\mathbb Z,\ |h|\le R2^n) .}             \tag{1}
$$
This is uniform for n sufficiently large at each fixed $R>0$.
For four plus signs the same holds for
$\delta2^n\le h\le R2^n$ at each fixed $0<\delta<R$, with
constants also depending on $\delta$. Negate for four minus
signs. The upper bound holds without any restriction on h.

The analytic input is [Renewal](RENEWAL.md), including the
integer bounds of [Quartic](../sieve/QUARTIC.md). The local
limit uses [Landings](LANDINGS.md) and [Signed](SIGNED.md).
The short blocks have proofs in [PairDigits.lean](PairDigits.lean)
and [TripleDigits.lean](TripleDigits.lean). The analytic and
asymptotic arguments are on paper.

## 1. Local limit along a subsequence

Use the laws $\eta_p,\mu_p$ of Landings §1, on $\mathbb Z_2$
and $G=\mathbb R\times\mathbb Z_3$, respectively. Work along
any subsequence with
$$
             k_i/n\longrightarrow p_i,\qquad
             3^{k_i}\longrightarrow c_i\in\mathbb Z_2^\times .
$$
Such a further subsequence always exists by compactness.
Let g denote the density of $\sum_i\sigma_i c_i X_i$ for
independent $X_i\sim\eta_{p_i}$, and H the density of
$\sum_i\sigma_i B_i$ for independent $B_i\sim\mu_{p_i}$.
Use Haar probability on compact groups and Lebesgue measure
on the real line. Both densities are continuous, and uniformly
in all integers h along this subsequence
$$
         2^n\Pr(C=h)=g(-h)\,H(h/2^n,h/2^n)+o(1).                  \tag{2}
$$

For the proof first apply Signed §2 at power **four** using
Renewal. More precisely, take I strictly inside an interval
$I_0$ strictly inside the one in Renewal. With
$L(m,b)=\|W_{m,b}\|_4$ for the conditional grid of Landings,
the estimate (3) of Signed holds. Inside $I_0$ divide the
all-orders estimate by a binomial atom $\gg m^{-1/2}$. For
counts outside $I_0$ restrict the corresponding endpoint
Bernoulli law to this count. Its fourth power sum can only
decrease since it counts congruences of **two pairs** with
nonnegative weights. The entropy comparison in that proof
is unchanged. Now the product estimate (5) and the
hypergeometric bound (6) of Landings apply directly. Thus
the change in fourth norm from real shifts beyond the first
J terminal letters is $O(e^{-cJ})$, uniformly on $0\le z\le1$.
This proves the shifted tightness, with the pointwise limit
from Landings §2. In particular the transforms of $\eta_p$,
$\mu_p$ and the projection of $\mu_p$ onto
$S=G/\Delta\mathbb Z$ belong respectively to
$\ell^4(\mathbb Z[1/2]/\mathbb Z)$, $L^4(\widehat G)$
and $\ell^4(\mathbb Z[1/3])$.

For the common inversion grid write
$$
           v=2^n\xi+a\bmod 2^n,\quad
  \xi\in\mathbb Z[1/2]/\mathbb Z,\quad a\in\mathbb Z[1/3] .
$$
Use inversion of odd denominators. Each finite list of these
indices is eventually separated, by reducing first modulo
$2^{n-l}$ for l bounding the dyadic orders. For the i-th
word this corresponds to $(3^{k_i}\xi,a)$ in Landings (2).
Multiplication by the odd unit permutes the characters at
any bounded order, so tightness holds in the common indexing.
At this v the i-th transform $W_{n,k_i}(v+z)$ tends uniformly
in z to
$$
                     F_{p_i}(c_i\xi)\, f_{p_i,z}(a).
$$
Indeed $3^{k_i}\xi$ is eventually constant. Conjugate for
a negative sign. The common phase of the inverse transform is
$$
 e((v+z)h/2^n)=e(\xi h)\,
      e\big((a+z)h/2^n-\{a h/2^n\}_3\big)
$$
by the same calculation as in Landings §5. Hölder on the
four factors bounds the discarded tails uniformly in h.
On the limit side it also proves absolute integrability
of the products on the two dual groups, which gives
continuous densities. Fourier inversion proves (2).

## 2. Binary positivity

Any pair of the signed and scaled binary sources has an
$L^2$ density of norm bounded independently of the two odd
multipliers, by Cauchy–Schwarz on the fourth powers. In each
cylinder modulo $2^l$, fix two l-letter prefixes realizing
that cylinder. They exist by the parity bijection and have
positive probability. After identifying this cylinder with
$\mathbb Z_2$ by translation and division by $2^l$, the
conditional sum given those prefixes is a translate of another
sum of two sources with odd multipliers. This follows by
solving the shortcut identity above for the starting value.
The new multipliers simply acquire the factors $3^{-q_i}$
from the prefix grades.

A probability density of second norm at most M is positive
on a set of measure at least $1/M^2$. Thus the positivity
set of the original pair density fills at least this relative
fraction of **every** cylinder. It is conull, by differentiation
on the binary filtration. Equivalently, approximate any
positive-measure exceptional set by finite unions of cylinders
to relative error less than $1/(2M^2)$. Convolving two such
pair densities gives a strictly positive continuous function
everywhere, proving $g>0$.

## 3. Positivity on the real and ternary product

Reverse all signs if necessary to have two plus signs first.
Let $\sigma$ be the law of the first two series added together
and $\tau$ that of the remaining two with their signs.
Both laws and their projections onto S have square-integrable
densities by §1. As in Signed §3, the law of
$81^L Z+Z'$ with independent $Z\sim\sigma,Z'\sim\tau$ has
continuous density $J_L$ on G. Its projected density converges
uniformly to one, since
$$
    \sum_{a\ne0}
       |\widehat{\pi_*\sigma}(81^L a)|\,
       |\widehat{\pi_*\tau}(a)|\longrightarrow0
          \qquad (a\in\mathbb Z[1/3]).
$$
Here $\pi:G\to S$ denotes the quotient map. This uses
approximation by finitely supported sequences and the fact
that multiplication by three permutes the dual. The projected
density equals the sum of $J_L$ over each fiber, pointwise
by the Tonelli argument in Signed §3. In particular for one
sufficiently large L, every fiber contains a positive point.

The new digit check is that the sum of **two** length-eight
numerators with four ones each covers every class modulo 256.
This is theorem sum_pair of PairDigits. Require $8L$ outer
bits on each of the first two tapes with four ones in each
group of eight, and all zeros on both other tapes. Then
$H((y+d)/256^L)>0$ at each $J_L(y)>0$ for all resulting
diagonal digits d. Indeed the chosen blocks have positive
probability, and their affine image has constant positive
Haar scaling on an open subgroup translate. The inequality
of continuous densities thus holds everywhere on that
translate. The digits cover every residue modulo $256^L$
by induction, adjoining one innermost block with multiplier
$81^{L-1}$ coprime to 256. Given any point x of G, take
a positive y of $J_L$ above $256^L\pi(x)$ and match d
to $256^L x-y$ modulo $256^L$. This gives a positive point
of H above $\pi(x)$. As in Signed, compactness of S and
openness of the projection give such points with a common
bound on the absolute real coordinate.

## 4. Expansion with common grades

Use the identity
$$
       H(y)>0\quad\Longrightarrow\quad H((3^k y+d)/2^n)>0
$$
for every signed digit d of the required pattern with all
four auxiliary blocks of length n and grade k. This follows
as in §3, with all four tails now receiving the same
multiplier. The following rows suffice.

| Signs | Included at $(8,4)$ | Representatives modulo 729 at $(9,6)$ |
| --- | --- | --- |
| $++--$ | $[-1633,1633]$ | one per class in $[-1067,-263]$ |
| $+++-$ | $[-528,658]$ | $[-309,419]$ |
| $++++$ | $[496,1554]$ | $[4704,5432]$ |

For the first row take the mixed triples from
[Triads §2](TRIADS.md) and subtract 65 or 1040, using
symmetry as well. The intervals overlap. At length nine
subtract 665. For the second row add 65 to the mixed triples
at length eight, and subtract 4348 from the positive triples
at length nine. For the third row add 65 and 665 to the
positive triples. The single digits are checked by theorem
single_digits of PairDigits.

Here are the details on the initial intervals. Take $B=256$,
$Q=81$. In the first two rows take center $c=0$ and open
intervals $(-5,5),(-2,2)$ respectively. In the third row
take $c=5$ and interval $(4,15/2)$. If the interval is
$(c-a,c+b)$, after subtracting $c(B-Q)$ from the digits
in the middle column we cover $[-aB,bB]$ in integers.
In all cases $a,b\ge1$. With L blocks subtract $c(B^L-Q^L)$.
The recurrence for the adjusted digits is
$\widetilde d_{L+1}=B\widetilde d_L+Q^L\widetilde d_1$.
It covers $[-aB^{L+1},bB^{L+1}]$ by choosing the last digit
of the same weak sign as the target, in the required class
modulo B with magnitude at most 255, as in Triads §3.
For x with real coordinate in the open interval, choose
a bounded positive lift y over $(B/Q)^L\pi(x)$. The
diagonal integer $B^L x-Q^L y$, after adjustment, lies in
the required range for large L since $Q<B$. This proves
positivity throughout the initial interval for **every**
ternary coordinate.

For the first two rows the real radius increases from R to
$(729R-M)/512$, where $M=1067,419$ respectively. Indeed
choose the outer digit congruent to 512 times the target
ternary coordinate modulo 729 and use the inverse affine
map. The new radius is strictly larger at the respective
initial values since $217\cdot5>1067$ and $217\cdot2>419$.
Thus H is strictly positive everywhere for the mixed signs.

For the third row replace an interval $(s,t)$ by
$((729s+5432)/512,(729t+4704)/512)$. After j iterations,
dividing the endpoints by $(729/512)^j$ gives limiting
endpoints $4+5432/217$ and $15/2+4704/217$, strictly ordered.
As in Triads §4, the irrationality of $\log_2(729/512)$
and the option of starting every tape with zeros, dividing
both coordinates by any power of two, give positivity for
every positive real coordinate and every ternary one.

To finish (1), in any proposed countersequence pass to the
subsequence in §1, with the arguments in (2) also converging
in the indicated compact sets. The limit is finite and
strictly positive, a contradiction. For the unrestricted
upper bound use the uniform grid norms and Hölder directly.

The four words vary independently before the one additive
constraint. Fixing a starting value and asking about its
one future parity sequence removes that freedom.
