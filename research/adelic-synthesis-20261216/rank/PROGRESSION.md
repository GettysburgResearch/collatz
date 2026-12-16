# From low slice rank to a genuine recurrence on an escaping trajectory

**PROPOSED, alternative proof.** The [later quantitative argument](../sustain/audit/GRID.md) already covers the bounded-rank obstruction on a positive-fraction subcube. The reason to retain this proof is the small-shift argument in §2.

The obstruction in [Align](ALIGN.md) persists
on the three-leg tensor itself, even for exponentially growing
prefixes. It does not require a bound on excursions, a limiting
density, or a conjectural analytic estimate. We use exact matches
outside an arbitrary set of vanishing density.

Take N distinct successive positive states of the shortcut map
$2x_{t+1}=3^{u_t}x_t+u_t$, $u_t=x_t\bmod2$, with
$\log x_0=o(N)$ as $N\to\infty$. Put $m=\lfloor bN\rfloor$ for
fixed $0<b<1/2$, and form
$$
        A(i,j,t)=x_{t+i+j},\quad
            0\le i,j<m,\qquad 0\le t\le N-2m .
$$
Then for each fixed r,
$$
    \liminf\ \inf_{\operatorname{slice\ rank}_{\mathbb C} Z\le r}
                   \Pr_{i,j,t}\{Z(i,j,t)\ne A(i,j,t)\}>0 .         \tag{1}
$$
This applies to every fixed escaping launch. The same conclusion
holds for the full tensor of a primitive cycle with diverging
period, by starting at the minimum and restricting to the indicated
positive-volume open table, with the log-height input in Align.

## 1. Progression tests and normalization

Assume the contrary along a sequence, with error fraction
$\epsilon_N\to0$. We may take $r\ge1$. Put
$R=3r$, $D=R^2$, $l=D+R+2$, $n=\lfloor(N-2m)/2\rfloor$.
For every $1\le h\le m/(2l)$ consider two lag lists of length l
and step h, with both starting offsets independently chosen in
$[0,\eta_N N]$, where
$\eta_N=\epsilon_N^{1/4}+N^{-1/4}$. Eventually both lists are valid.
The expected number of dates with even one error on the lag square
is $O_{b,r}(N\epsilon_N/\eta_N^2)=o(N)$. Indeed the indices for
each of its positions are translations of the sampled offsets.
Fix successful offsets and discard the bad dates.

On the retained dates the lag rows indexed by the sum of the two
list positions span at most R dimensions. As in
[All moduli §5](ALL_MODULI.md), the products of the two polynomial
spaces killing the first and second singled-out vectors span at
least $2l-2r-1$ dimensions among lists of length $2l-1$. Contracting
into the remaining leg sends this space to dimension at most r.
Therefore all the date rows together span at most $3r$ dimensions.
Translate the dates by the sum of the offsets and restrict to
$0\le t<2n$, losing only $o(n)$ dates at the ends. We have proved
that for every such h, the array
$$
             (x_{t+jh})_{0\le j\le 2l-2,\ 0\le t<2n}
$$
has rank at most R after erasing $o(n)$ whole date columns,
uniformly in h.

At $h=1$ take a dependence of the first $R+1$ rows. Remove leading
and trailing zero coefficients by shifting the dates by a bounded
amount. We have a recurrence of some order $1\le d\le R$, with
nonzero end coefficients, outside $o(n)$ dates. A single-term
dependence is impossible since the states are positive. Let T
be its invertible companion matrix with
$$
       F_t=(x_t,\ldots,x_{t+d-1})^T,\qquad F_{t+1}=T F_t
$$
on the good dates. Define $Y_t=T^{-t}F_t$ for $0\le t<n$.
Thus every $Y_t$ is nonzero and $Y_{t+1}=Y_t$ outside $o(n)$
dates. This alone would allow many long different constant runs.

For every $h\le m/(2l)$, on all but $o(n)$ dates where the whole
list is in $[0,n)$, the lists of vectors
$$
                      Y_{t+jh},\qquad 0\le j\le D                   \tag{2}
$$
viewed as D+1 functions of t span dimension at most D. Indeed use
the **same** scalar-row relations at $t,t+1,\ldots,t+d-1$, removing
at most d times as many columns, to see that the functions
$F_{t+jh}$ span dimension at most R. The matrices $T^{-jh}$ span
dimension at most d by Cayley–Hamilton. Multiply and finally apply
the common $T^{-t}$. This costs at most $dR\le D$ dimensions.
In particular there is one nonzero coefficient list, independent
of t, for the relation in (2).

## 2. A rigidity lemma for small shifts

Here is the intermediate fact we need. It works for nonzero vectors
of any bounded fixed size over the complex numbers, using exact
equality off sparse sets. Suppose $Y_{t+1}=Y_t$ off $o(n)$ dates,
and for each $h=o(n)$ the functions (2) are dependent after deletion
of $o(n)$ dates, with D fixed. Then for **every** $h=o(n)$,
$$
                   \#\{t:Y_{t+h}\ne Y_t\}=o(n).                   \tag{3}
$$
In this section indices can wrap modulo n, changing only $o(n)$
tests for these steps.

Suppose (3) fails, and pass to a sequence with a fixed positive
fraction of disagreements for one step sequence. Choose a nonprincipal
ultrafilter on this sequence. Use the field K of complex scalar
sequences modulo equality on an ultrafilter-large set. It is
algebraically closed of characteristic zero, since roots of fixed
positive degree can be taken coordinatewise. Work with arrays modulo
disagreement on a fraction of cells tending to zero along the
ultrafilter. These form a vector space over K. For a sequence of
integer steps g with $|g|/n\to0$ along the ultrafilter, translation
$S_g$ is invertible and linear. These steps form an abelian group.
Let V be the span of translates of the class Y. On V, $S_1=I$.
Each $S_g$ satisfies a nonzero polynomial of degree at most D:
normalize the relations in (2) to have one coefficient equal to one
and choose the same position on an ultrafilter-large set.
The relation on Y extends to V by commutativity. Negative steps
use the reversed polynomial. In this use of (2) the deletion bound
is uniform. Equivalently a failure of the small-step hypothesis
along the ultrafilter would give an ordinary offending subsequence.

### 2a. There are at most D joint characters

For any finite list of translations split V into simultaneous primary
spaces by factoring their annihilating polynomials. This does not
require finite dimension, since coprime factors give complementary
projections by Bézout. Suppose k distinct nonzero joint spaces occur.
For each pair choose an operator $S_g$ distinguishing the eigenvalues.
Fix $L>k^2$, let $M=L!$ and add to the list an M-th root translation
for each chosen g. This is possible on V: divide the integer steps
by M with remainders in $[0,M)$, whose bounded translations are
the identity. Choose a nonzero refined primary space inside each
of the k old ones.

For each pair, the ratio of the corresponding root eigenvalues has
M-th power different from one, hence order greater than L or infinite.
Take a product of all the root operators to independent uniform powers
from $0$ through $L-1$. For each pair the coincidence probability
of the product eigenvalues is at most $1/L$ by fixing all other
powers. A choice avoids all coincidences. Commuting primary operators
on each space multiply with the product eigenvalue, since sums of
finitely many commuting nilpotents are nilpotent. The product is itself
a translation of degree at most D in the preceding sense. Hence
$k\le D$.

Choose a finite list maximizing k. Each of its spaces is stable
under every translation and has just one eigenvalue $\lambda_g$ for
each. These eigenvalues form a character by the same nilpotent argument.

### 2b. The characters are trivial

On one such space write
$B_g=\log(\lambda_g^{-1} S_g)$, a finite nilpotent polynomial.
The operators commute, $B_{g+h}=B_g+B_h$, and $B_g^D=0$.
These logarithm identities are ordinary polynomial identities for
commuting unipotents: any finite list generates a nilpotent ideal
in its unital commutative algebra. Polarizing the D-th power gives
$B_{g_1}\cdots B_{g_D}=0$ for every choice, since the D-th power
of every integral linear combination vanishes in characteristic
zero. Thus there is a nonzero common eigenvector z, by applying
a longest nonzero product of the B's to a suitable vector, allowing
the empty product.

Fix any small step sequence h, taking $h\ge0$ by reversal. Represent
z by arrays $z_t$ with positive limiting density of nonzero entries.
For each integer $0\le j\le h$ choose a nonzero scalar $c_j$ making
$z_{t+j}=c_j z_t$ on as many entries as possible. The worst fraction
of exceptions tends to zero along the ultrafilter, since an offending
choice of j at each size is itself a small shift sequence. For all
large sizes in the ultrafilter, comparing these equations on a
nonzero entry outside three exceptional sets gives
$c_{j+k}=c_j c_k$ whenever $j+k\le h$. Moreover $c_1=1$ when
$h\ge1$ since $S_1=I$. Therefore $c_h=1$ and $\lambda_h=1$,
as required.

### 2c. There are no remaining unipotent terms

If any $B_g$ is nonzero, a longest nonzero product, omitting one
factor, gives a vector z with
$$
        (S_j-I)(S_k-I)z=0\quad\text{for all small shifts},\qquad
                         (S_h-I)z\ne0
$$
for some positive small shift h. As before the exceptional fractions
for the first identity tend to zero uniformly in $0\le j,k\le3h$.
For a uniform date t put $f(x)=z_{t+x}-z_t$. For all but a vanishing
fraction of t we have simultaneously:

* $f(x+y)=f(x)+f(y)$ for all but a vanishing fraction of pairs
  $0\le x,y\le 3h$;
* $f(x+1)=f(x)$ and $f(x+h)=f(x)+f(h)$ for all but a vanishing
  fraction of $0\le x\le2h$.

These follow by averaging the identities and using $S_1=I$.
Fix such a t. For every $0\le s\le h$, and independent uniform
$x,y\in[0,2h]$, the increments $f(x+s)-f(x)$ and $f(y+s)-f(y)$
agree with probability $1-o(1)$, uniformly in s. Use the first
test on $(x+s,y)$ and $(x,y+s)$, whose distributions have bounded
density relative to the tested square. Thus the increment has a
majority value $a_s$ of frequency $1-o(1)$, for every s. Comparing
increments starting at x and $x+s$ for $x\in[0,h]$ gives
$a_{s+u}=a_s+a_u$ whenever $s+u\le h$. These identities are exact:
each comparison has at least one common good x. The second test gives
$a_1=0$ and $a_h=f(h)$, whence $f(h)=0$. This contradicts
$(S_h-I)z\ne0$. All translations on V are therefore identity,
contrary to the initial offending sequence. This proves (3).

## 3. Propagation to the whole interval

Given any small fixed $\xi>0$, (3) implies that some fixed $\tau>0$
satisfies, for all sufficiently large n,
$$
       \#\{t:Y_{t+s}\ne Y_t\}\le\xi n
                      \quad(0\le s\le D\tau n).
$$
Otherwise a diagonal sequence of steps contradicts (3). Take
$\tau$ also small enough for §1 and $D\tau<1/4$.

For each $1\le h\le\tau n$, choose the relation from (2) and
let j be its largest nonzero index. Its coefficient sum is zero:
on some valid t all D+1 vectors are equal and nonzero, by the last
display with $D\xi<1/4$ and the $o(n)$ deletion bound. In particular
$j\ge1$. Consequently equality of the first j vectors forces the
next one to have that very value. To avoid endpoint issues, take
$h=\lfloor\tau n\rfloor$ and start at a date with all first D
shifts equal to the original value. Propagate using the relation
at $t,t+h,\ldots$ until approaching the right edge within D steps.
There are at most $2/\tau$ applications, so only $o(n)$ extra
starting dates are lost. The same reasoning works for any step
between $\tau n/2$ and $\tau n$.

Explicitly, for any shift $0\le s<n$, put
$h=\lfloor\tau n\rfloor$ and $s=ah+c$, $0\le c<h$.
Outside at most $(D+1)\xi n+o(n)$ starting dates, all applications
are valid and $Y_{t+s}=Y_{t+ah}=Y_t$ whenever
$t+s<n-Dh$. This uses the small shift estimate at c for the
last comparison. The right margin costs at most $D\tau n$ more
dates. Shrink $\tau$ so $D\tau<\xi$. Thus for each s the number
of disagreements on the valid interval is $O_D(\xi n)+o(n)$,
uniformly. Letting $\xi$ decrease and summing over s shows that
all but $o(n^2)$ pairs of dates agree. One common value V therefore
occurs at $n-o(n)$ dates.

## 4. Return to the ordinary integer

It follows that $x_t$ agrees with the first coordinate of $T^tV$
on all but $o(n)$ dates. This is a two-sided invertible recurrence
of bounded size. By [Align §§2–3](ALIGN.md) the branch product
vanishes identically, the choice of branch can be made periodic
with bounded period, and an invalid division cannot return to the
integers. Agreement at two dates spanning $n-o(n)$ forces repetition
of an actual state because $\log x_0=o(n)$. This contradicts
distinctness, proving (1).

The result is a lower bound, without a cheap tensor construction
from failure. Its passage from exact equality to a true recurrence
depends on the size of a nonzero dyadic denominator, not on a
stability claim for a noisy measurement.
