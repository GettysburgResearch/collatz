# Avoiding many generators, with the power allowed to change at each hit

**PROPOSED written theorem.** Use [FIBRES](FIBRES.md) with all
its hypotheses and inputs. Thus $2^{a_i}x_{i+1}=3x_i+1$ on N
positive odd states all at least s, with $a_i\ge1$, $N\ge s^\epsilon$
and $H=\log_2 s$. In particular for $f(U)=U$ one may test
$x_i\le s^{2-\tau}$ for any fixed $0<\tau<1$. The positive
quantities tested are $n_i=|f(x_i)|$ on the indicated dates.
All constants below can depend on the fixed parameters of
FIBRES. Write $\mathbb Q_+$ for the positive rationals under
multiplication.

There are $\eta,\xi>0$ with the following property. Fix any
$B\le H^{1+\eta}$, positive rationals $g_1,\ldots,g_B,b$ and
$G=\langle g_1,\ldots,g_B\rangle$. They can be chosen after
seeing the trajectory. For a fixed constant C require only
$$
      \max_{\ell\ {\rm prime}}|v_\ell(y)|\le 2^{H^C}
                \quad(y=b,g_1,\ldots,g_B).                        \tag{1}
$$
There is no bound on the number or sizes of primes involved.
Then
$$
  \boxed{\displaystyle
     \#\{i\text{ tested}:n_i\in bG\,\mathbb Q_+^{\,k}
                      \text{ for some integer }k\ge2\}
                             \ll Ns^{-\xi}.}                      \tag{2}
$$
The exponent k in (2) can vary from one date to another.
For a single fixed k, (1) can be omitted, uniformly in k.
Section 3 shows why a hypothesis on the generators matters
for the union.

**Independent groups.** One consequence is that from any set
of more than $C_0Ns^{-\xi}$ tested dates one can select
$\lfloor H^{1+\eta}/2\rfloor$ values generating a free direct
summand in the prime valuation lattice, even after discarding
any prescribed $\lfloor H^{1+\eta}/2\rfloor$ primes. Here $C_0$
is a sufficiently large constant and $\eta,\xi$ can be decreased.
For example take a primitive cycle of minimum s. This works
on any such subset of the dates below $4s$, without an upper
spread condition on the remaining dates, by the cycle deduction
in FIBRES. Equivalently, for the selected $z_j$ and discarded
primes S,
$$
   \prod_j z_j^{e_j}\in \langle S\rangle\mathbb Q_+^{\,k}
      \quad\Longleftrightarrow\quad
         e_j=0\bmod k\ \text{for every }j,\qquad k\ge2.            \tag{3}
$$
No such independence is inferred for *every* list of dates.

## 1. Projection to few primes

Use valuation vectors $v(y)=(v_\ell(y))_\ell$ on the finite
union of primes occurring in the data and in the positive
tested values. Put $a=v(b)$ and let M have columns $v(g_j)$.
Each $v=v(n_i)$ is nonnegative with entries at most $C_1H$
since $n_i\le s^{C_1}$ in FIBRES. Zeros of f do not contribute.

Take any set of at most B coordinates. There are few possible
projections of v, even *before* taking residues. Their entries
are the powers in a divisor of $n_i$ supported on these primes.
As in FIBRES §3, the number of such divisors is at most
$$
        s^{C_1\sigma}\exp(O_\sigma(H^{(1+\eta)(1-\sigma)})).
$$
Choose $\sigma>0$ so small that $C_1\sigma<\xi_0/4$, for
$\xi_0$ from FIBRES (1), and then $\eta>0$ with
$(1+\eta)(1-\sigma)<1$. Thus the count is $O(s^{\xi_0/3})$.

For prescribed $p\mid k$ prime, a hit requires
$v\bmod p$ to lie in $a+\operatorname{im} M\bmod p$.
Projection to at most B pivot rows is injective there.
Hence at most $O(s^{\xi_0/3})$ classes modulo rational pth
powers arise. By FIBRES (1) this costs $O(Ns^{-2\xi_0/3})$
dates. This argument has no dependence on the entries of a
or M.

## 2. One coordinate test for all large primes

Choose rows I and columns J giving a nonzero minor of order
$r=\operatorname{rank}_{\mathbb Q} M$, and write
$D=\det M_{I,J}$. Allow the empty minor with determinant one.
By (1), $\log_2(2+|D|)$ is bounded by a power of H. Thus there
are only polynomially many primes in H dividing D, or at most
$C_1 H$. Charge them separately by §1.

For every remaining prime the pivot rows I work simultaneously.
Fix an **integer** projection $y=v_I$ in the short list from §1.
The full vector is prescribed modulo p by the same rational vector
$$
          w=a+M_{\cdot,J}M_{I,J}^{-1}(y-a_I)                     \tag{4}
$$
for every remaining p. In fact the selected columns span
modulo p since larger minors vanish identically. When $r=0$
take $w=a$. Every entry of $D w$ is integral with bit size
bounded by a fixed power of H, by the adjugate formula and (1).

If every coordinate of w is an integer from zero to
$\lfloor C_1H\rfloor$, there is at most one possible v
for **all** these primes combined, since the interval is
shorter than p. Otherwise choose one coordinate j violating
this condition. Every remaining prime that can occur divides
one of the **nonzero** integers
$$
                 D w_j-D t,\qquad 0\le t\le\lfloor C_1 H\rfloor .
$$
The number of such primes is bounded by a power of H, by the
bit size bound. For each the entire v is fixed if it exists.
This does not cost a factor for the number of rows.

Thus only $s^{\xi_0/3+o(1)}$ positive integers can occur in
the remaining cases. Each one can be charged to its square
class by FIBRES (1). This proves (2) with, for instance,
$\xi<\min(\epsilon/2,\xi_0/2)$. To obtain (3), include S in G,
take $b=1$ and adjoin the selected integers one at a time,
always avoiding the union (2). The constants do not depend
on previous choices. The positive tested integers automatically
meet (1), for instance with $C=2$. Choose $C_0$ to cover
both the bound (2) and the zeros. This ensures linear
independence of the retained valuation columns outside S
over **every** prime field. The integer matrix then has all
its Smith invariant factors equal to one, giving the direct
summand and (3).

## 3. A limitation and a packing consequence

Without (1), one generator can cover every positive tested
integer if the exponent may change. Give each distinct n
a different prime $p_n$. On every prime coordinate of the
finite union of supports prescribe the nonnegative exponent
of g congruent to $v_\ell(n)\bmod p_n$ for all n by the
Chinese remainder theorem. Then $n\in g\mathbb Q_+^{\,p_n}$
for every n. The projection argument for a fixed modulus
does not by itself control this construction.

Conversely one can pack the tested dates into disjoint groups
as in (3), leaving $O(Ns^{-\xi})$ exceptions, simply by
repeating the selection on the unused dates. For any fixed
integer $m\ge2$ and at least $N s^{-\xi/4}$ tested dates one
can instead choose $\lfloor s^{\xi/(4m)}\rfloor$ values such
that **every** sublist of size at most m satisfies (3).
At each stage apply (2) to S together with each sublist of
at most $m-1$ previously chosen values. The union costs
$O_m(Ns^{-3\xi/4})$, and independence follows inductively
over each prime. These selections, like (2), require a long
path and enough dates in the test range. They do not show
that a hypothetical escape must return to this range.
