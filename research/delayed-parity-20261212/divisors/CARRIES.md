# Prime quotients above every prescribed block of low trits

**PROPOSED written theorem.** Fix C, take large t and
$|j-t/2|\le C\sqrt{t\log t}$. Put
$R=2^t3^{-j}$, $\pi_t(j)=2^{-t}\binom tj$.
On binary words $w_0,\ldots,w_{t-1}$ with j ones, write
$q_i=\sum_{a<i}w_a$ and
$$
            D(w)=\sum_{i<t} w_i 2^i3^{j-q_{i+1}}.
$$
Use words for which **every nonempty suffix** has proportion
of ones less than $11/20$.

Choose **any** integer $1\le b<3^j$ with $3\nmid b$.
Retain the words with $D(w)=b\bmod 3^j$. This fixes the low
j ternary digits of the additive term. Read the remaining
integer, adding one for convenience,
$$
             u(w)=\left\lceil\frac{D(w)}{3^j}\right\rceil,\qquad
                 D(w)=3^j(u(w)-1)+b .
$$
Let $\mathcal U_b$ be the resulting set of positive integers.
Its members are distinct across the retained words.
Uniformly over **all** b as above,
$$
  \begin{split}
   |\mathcal U_b|&\asymp_C R\pi_t(j),\\
   \#\{u\in\mathcal U_b:u\text{ prime}\}
       &=\frac{|\mathcal U_b|}{\log R}
                    \big(1+O_{C,\epsilon}(t^{-1/8+\epsilon})\big).
  \end{split}                                                      \tag{1}
$$
The same prime estimate holds for $u-1$ instead of u.
Moreover for $\gg_C |\mathcal U_b|/t^{50}$ integers u
the following hold together.

* There are at least two primes in $[u,u+246]$.
* Every integer within $\exp(c\sqrt{t/\log t})$ of u
  belongs to $\mathcal U_b$. All the corresponding words
  agree on their final $t-l$ symbols with
  $l=\lceil L/\log L\rceil$, where $L=\log_2 R+O(1)$ is
  fixed below.

Here $c>0$ depends only on C. One can use $[u-1,u-1+246]$
instead. In either case the primes can be taken consecutive
among all primes. For the original integer $D(w)$ this
gives long progressions of step $3^j$ on every allowed
residue. Primality in (1) is on the **quotient**. There
is no assertion of primality of $D(w)$ itself or of a
specified gap such as two.

For uniform u on $\mathcal U_b$, the conclusions of
[ERASE](ERASE.md), [LOCATION](LOCATION.md) and
[SIGNS](SIGNS.md) also hold on u using the uniform
comparison on $[1,2^L]$. In particular the random cofactor
obtained by deleting its largest prime, with value zero
on exhaustion, agrees in total variation up to
$O_{C,\epsilon}(t^{-1/8+\epsilon})$ with the ordinary law
on that interval. These arithmetic assertions use the
quoted notes with their dependencies. The gap assertion
uses [EVERY](EVERY.md), including its prime sieve,
[SHARP](../primes/SHARP.md) and its finite certificate.
We explain why a reflected dynamical interval that can
be much farther out than the arithmetic interval is allowed.

## 1. The reflection

Write $T(2v)=v$, $T(2v+1)=3v+2$. The suffix bound implies
$$
          0<D(w)/2^t\le C_0=\tfrac12
                    \sum_{a\ge0}(3^{11/20}/2)^a .
$$
Indeed every odd step contributes $1/2$ times the
multiplier of its following suffix. Choose
$$
          L=\lceil\log_2((C_0+2)R)\rceil,\quad N=2^L .
$$
Choose an integer $y\in[3^j,2\cdot3^j)$ with
$2^t y=b\bmod 3^j$, and put $h=\lceil R y\rceil$.
Then $h>N$ for large t and $3\nmid y$. Each retained
word gives
$$
      x=\frac{2^t y-D(w)}{3^j}=h-u(w),\qquad
      x\in I=[h-N,h),\qquad  T^t x=y.                             \tag{2}
$$
The claimed path follows from the parity bijection.
The initial class modulo $2^t$ for w has residue
$-3^{-j}D(w)$, by expanding $2^t T^t x=3^j x+D(w)$
and using the unique class for each word. Thus the
integer in (2) realizes w and is positive by its size.
Conversely these x are exactly the strict inverse cell
$E_{t,j}(y)$ of [CELLS](CELLS.md), since all nonempty
suffixes have the stated bound exactly on this cell.
This proves distinctness.

The cell has size $\asymp_C R\pi_t(j)$ by
[JETS (2)](../renewal/JETS.md) and
[TAO §4](../harmonic/TAO.md), as in [HITS](HITS.md).
These inputs are uniform in the **actual** positive
target y prime to three. They require no upper bound
on y. In particular the small probability of the original
trit prescription on all words has disappeared. In I we
have mass at least $L^{-D_0}$ for a fixed $D_0=D_0(C)$.

Drop the strict checks through
$J_*=\lfloor(L-40\sqrt L\log_2 L)/(1-(\log_2 3)/2)\rfloor$.
The remaining event is determined by
$(Q_{J_*}(x),T^{J_*}x)$ and the discarded checks change
the set by $O_A(Nt^{-A})$ for every A. Indeed
$t-J_*\asymp\sqrt t\log t$ here and a discarded failure
requires a grade deviation $\gg_C\sqrt t\log t$.
The argument of CELLS uses the grade estimate of
[INTERVAL (3)](../trace/INTERVAL.md), uniform in the
location of I. No first-visit restriction is required.
For this large target the strict paths are already
first visits as in HITS.

## 2. Using the arithmetic estimates on the reversed interval

We specify the change to EVERY. The same argument works
for any test there on an arbitrary, possibly very high,
interval of positive starts, with the arithmetic weights
taken at $u=h-x$ in $[1,N]$. Divide the **arithmetic**
interval into power-of-two pieces as in EVERY §3.
On each retained piece of length $N'=2^{L'}$, the values
of u are comparable to $N'$. The corresponding starts
are consecutive positive integers, with order reversed.
All discarded-piece estimates of that section concern
only cardinalities and the size of u. Also
$J_*(L')\le J_*(L)$ for the retained pieces. We verify
the three uses of the dynamical input before applying
the comparison to a piece.

1. [SPARSE](SPARSE.md) holds on the actual interval of
   starts. Reflection preserves the magnitudes of its
   Fourier coefficients up to reversing the frequency
   index. One can thus project the terminal test as a
   function of u with the identical relative error and
   list size.
2. The estimate [MAJORANT (5)](MAJORANT.md) on early
   binary events is used with weights $V(h-x+v)$.
   Construct V on the scale of **u**, as in (1)–(2)
   there. Each residue on u becomes a single residue
   on x with unchanged modulus. Apply [PREFIX (3)](PREFIX.md)
   on the interval of x, which has no location condition.
   Its absolute error sum and the bounds on $H_l$ are
   unchanged. Thus MAJORANT (5)–(6) hold here, including
   the fourth-power version. The restriction on the
   size of x in PREFIX (2) is irrelevant, since only
   its (3) and §2 are used.
3. Translating u by v corresponds to translating x by
   $-v$. In the smoothing proof of EVERY §1 the same
   pair of fusion failure tests therefore occurs, with
   their signs exchanged. The family of neighbors in
   EVERY §2 is symmetric, so its bound applies on the
   same binary classes as well.

All purely arithmetic estimates in EVERY take place in
u, including the cluster inequalities, the short-interval
and middle-frequency calculations and the mean-square
bound on the averaged majorant. This proves the asserted
prime and gap estimates for u on the relaxed event.
For $u-1$ omit $u=1$ and split $[1,N-1]$ in the
$u-1$ coordinate into $[2^a,2^{a+1})$ for $a<L$.
This has the same discarded length and endpoint bounds
as EVERY §3. For the prime count the retained lengths
have log $\log R+O_C(\log t)$ by that section.
All claims pass to the exact set by the negligible
error in §1. For neighborhoods one only has to discard
the exceptional centers. The retained starts and their
neighbors fuse in state and count by date l, so every
later strict check is the same. Earlier checks hold
automatically since the final score
$11t/20-j=t/20+O_C(\sqrt{t\log t})$ dominates $11l/20$.
Agreement of the remaining parity symbols follows as well.

For ERASE and LOCATION use the full interval $[1,N]$
on u. The only dynamical steps there are SPARSE and
the relative prefix bound for the two fusion failures,
so points 1 and 3 above and [PREFIX §2](PREFIX.md)
give exactly their proofs. SIGNS follows by the stated
data processing there. This proves all assertions.

## Checks

Run `python3 -B check_carries.py` here. The script
enumerates the words at small clocks, constructs the
larger target for each label, and checks (2), the suffix
rule, the quotient and its invariance under lifting the
target. Empty cells at finite lengths are allowed.
The prime asymptotics are written proposals.
