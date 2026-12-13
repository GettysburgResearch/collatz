# A common tail measure for the signed eigenfunctions

**PROPOSED written theorem.** Use [GRAM](GRAM.md),
[WEAK](WEAK.md), [GREEN](GREEN.md) and
[AFFINE](AFFINE.md), with all their stated inputs.
Let m be ternary Haar probability. The measure $\mu$ is
the trit law of bias $3/4$ and
$d=2(\log3-\tfrac43\log2)$ as in GREEN.

## 1. Statements

Take $|\zeta|=1$ and $f\in E_l$, $l\ge1$, one trit
difference layer. Put
$$
 c_f=\langle f,A f\rangle=\lim_n\|K^n f\|_2^2,\qquad
 X=\sum_{j\ge0}\zeta^j K^j f,\qquad
 H_\zeta(f)=\sum_{j\ge0}\zeta^j A K^j f .
$$
Both sums of absolute values are in weak $L^2$ by WEAK.

**Theorem.** There is a finite measure $\Lambda$ independent
of f, l and $\zeta$, singular to Haar, with
$\Lambda\ge\mu$ and $\Lambda(\mathbb Z_3)>1$, such that
as $x\to\infty$ and $j\to\infty$ respectively,
$$
 \boxed{\begin{aligned}
     x^2\mathbf1_{|H_\zeta(f)|>x}\,dm
                  &\ \longrightarrow\ d^{-1} c_f\,\Lambda,\\
                |A K^j f|^2\,dm
                  &\ \longrightarrow\ c_f\,\Lambda .
 \end{aligned}}                                                   \tag{1}
$$
These are weak limits of finite measures, so they include
the total masses and the effects of restriction to arbitrary
fixed trit cells. The same statements hold with $X,K^j f$
in place of $H_\zeta(f),A K^j f$ and $\mu$ in place of
$\Lambda$. In particular the centered Poisson solution H
of GRAM (1) satisfies
$$
          \lim_{x\to\infty}x^2m\{H>x\}
                         =\kappa\Lambda(\mathbb Z_3)/d>0.         \tag{2}
$$
The negative tail is rapidly small by WEAK. Section 4
specifies $\Lambda$ by summing contributions of affine
maps. Its restriction away from a $\mu$-full set can
affect the constant in (2).

## 2. Before applying the Gram operator

Recall $L u=\sum_g a_g^2\mathbf1_{B_g}u(F_g^{-1}\cdot)$, and
$R=\sum L^j$. Since $X=f+\zeta K X$,
$$
             \psi=|X|^2-L|X|^2\in L^1.
$$
Indeed the absolute difference is bounded by the integrable
G of [WEAK §2](WEAK.md). The same bound holds with X on
the left replaced by the series through j and the X inside
L on the right replaced by the series through $j-1$.
Integration and orthogonality of the distinct trit layers
give integral $\|K^j f\|_2^2$ for this finite difference.
Thus $\int\psi=c_f$ by dominated convergence. Since
$|X|^2\le R G$, we have $L^n|X|^2\to0$ almost everywhere,
and $|X|^2=R\psi$. The absolute tail formula of GREEN gives
$$
                     x^2 m\{|X|>x\}\longrightarrow c_f/d .       \tag{3}
$$
In fact $R\psi\ge0$, so its two directional limits there
give $\delta(\psi)=\int\psi$.

For the location in (3) use
$|X|^2=L^k|X|^2+\sum_{i<k}L^i\psi$ for fixed k.
The last sum is integrable. Distinct k-gap contributions
to $L^k|X|^2$ cannot both be large except on an event of
probability $o(1/x^2)$ at thresholds $\epsilon x^2$ for
fixed $\epsilon>0$. Indeed the corresponding images of
$\mu$ are mutually singular by recovery of the successive
gaps in GREEN §3. Its estimate (4) applies to $R G$ and
shows asymptotic separation as in (5) there. An omitted
tail of the countable k-gap sum is small in weak $L^1$
by the weak sum inequality there, since the coefficients
$a_w^2$ have summable t-th powers for every fixed $t>0$.
For a finite sum of these contributions the tail constants
therefore add. To see this, outside the simultaneous large
events all terms except possibly one are below $\epsilon x^2$.
Compare the threshold for the largest term with
$(1\pm C\epsilon)x^2$, then send $\epsilon$ to zero.
This also applies on any union of k-trit cells, where each
word is either legal throughout its own cell or absent.
The contribution of each word to the constant has factor
$3^{-k}a_w^2$, proving
$$
                   x^2 \mathbf1_{|X|>x}\,dm
                               \longrightarrow (c_f/d)\mu .     \tag{4}
$$

For the second assertion before applying A, expand
$$
     |K^j f|^2=L|K^{j-1}f|^2+\psi_j .
$$
The 1-norm of $\psi_j$ decays rapidly by MIXED (5), since
it is bounded in absolute value by the distinct-branch sum
for $|K^{j-1} f|$. Thus for $0\le k\le j/2$,
$$
         \||K^j f|^2-L^k |K^{j-k}f|^2\|_1
                                     \ll_{f,N}(1+j)^{-N}.       \tag{5}
$$
The second term on k trits is $\|K^{j-k} f\|_2^2\mu$.
This proves the corresponding weak convergence.

## 3. Overlaps of finitely many affine copies

Take a positive finite combination T of composition
operators $X\mapsto X(2^e z+h)$, with integer e and dyadic
rational h. We show that the two limiting measures for
$T X$ and $T K^j f$ have the same form as in (1), with
a positive measure $\Lambda_T$ independent of $f,l,\zeta$.
This assertion includes X and the sequence $K^j f$ at the
same time. In particular every off-diagonal contribution
to $\Lambda_T$ is nonnegative.

### Common grade and integral translations

Index the affine maps by i, with data $e_i,h_i$. Choose m'
large enough that $M_i=m'-e_i\ge0$ and $2^{M_i}h_i$ is
integral, and fix a common grade $k>\max_i M_i$.
Use the raw-bit operators
$$
      E U(z)=\tfrac12 U(2z),\qquad
      C U(z)=\tfrac32\mathbf1_{z=2\bmod3}\,U((2z-1)/3).
$$
Then $K=\sum_{s\ge0} E^s C$ and
$$
     X= E X+\zeta C X+ f-E f,\qquad
     K^j f= E K^j f+C K^{j-1} f\quad(j\ge1).                    \tag{6}
$$
Apply the respective identity for $M_i$ bits at each
argument. If the raw word has grade q, use the gap
recurrence for another $k-q$ gaps. For X the finitely
many initial forcing terms and the sum of subsequent
forcing terms at bounded grade give a bounded error, since
$K^a$ is bounded on $L^\infty$ for fixed a. For $K^j f$
take $j\ge k$ and there is no error.

On each depth-k cylinder $z=z_0+3^k y$ the resulting
nonzero summands have the forms
$$
          c\,\zeta^k X(2^b y+n),\qquad
                        c\, K^{j-k} f(2^b y+n),                  \tag{7}
$$
respectively, with the **same** positive coefficient c,
$b\ge0$ integral and n an ordinary integer. Indeed if the
additional gaps use t bits, the affine inverse has numerator
$2^{M_i+t}(2^{e_i}z+h_i)$ minus an integer, and denominator
$3^k$. Its integrality on the cell gives the assertion
with $b=m'+t$ by choosing $m'\ge0$ and an ordinary
representative $z_0$. The coefficient is the original
weight in T times $3^k2^{-M_i-t}$. We may first use finite
sublists, then take limits. At fixed k the coefficients
are summable on each cell. The discarded sums are small
in weak $L^2$ for X and uniformly small in $L^2$ for
$K^{j-k} f$ by (5) of GRAM. A common factor $\zeta^k$
can be dropped when taking absolute values.

### Different centers

Group terms in (7) by $n/2^b$. Between different groups
the arguments, ordered from smaller to larger b, are
related by $z'\mapsto2^a z'+h$ with $a\ge0$ and h a
nonzero integer. Thus the limiting measures of their
individual large values are mutually singular by
[AFFINE](AFFINE.md) and (4). The same applies to the
individual squared limits in (5).

Consequently there is no cross contribution between these
groups. For the large values separate two singular measures
up to arbitrarily small mass by a union of finitely many
trit cells, then use (4) at any fixed fraction of the
threshold. Thus two terms cannot be simultaneously large
except at probability $o(x^{-2})$. Compare absolute values
with and without the remaining small terms as in §2.
For the squared limits use the same partition and
Cauchy–Schwarz on the two parts to show that each absolute
mixed integral tends to zero.

### One center

Within a group all arguments have the form $2^i z'$ with
nonnegative integer i and a fixed affine isometry giving
$z'$ in terms of y. Write $\nu_i$ for the image of $\mu$
by the inverse of $y\mapsto 2^i z'$. For the finite list of
coefficients $c_i$ at these arguments, combining equal
arguments, the contribution to the common measure
in local Haar coordinates is
$$
               \sum_{i,j} c_i c_j 2^{-|i-j|}\nu_{\max(i,j)} .    \tag{8}
$$
We prove the formula. Put $Y_i=X(2^i z')$ and use
$Y_i=\tfrac12 Y_{i+1}+Z_i+O_f(1)$ with
$Z_i=\zeta(C X)(2^i z')$. For $a<b$ the products
$|Z_a Z_b|$ and $|Z_a Y_b|$ are integrable. Indeed
$|X|\le Z_0^*$ where $Z_0^*=\sum_{n\ge0}|K^n f|$
is the first sum in WEAK. In the product with $Y_b$
also use $|X|\le|f|+K Z_0^*$. The mixed terms after a
unit change of variables are bounded, up to fixed factors,
by the products of distinct gaps in $K Z_0^*$.
Their integrals are finite by [WEAK (4)](WEAK.md).
The geometric weight for any additional gap after the
$b-a$ initial zeros is incorporated by the fixed scaling
factor $2^{b-a}$.

Expand all $Y_i$ through the last index by (6). The
terms with different Z indices or the last Y have negligible
simultaneous high values by the integrability just proved.
They therefore contribute additively to tails after each
coefficient is squared. Each $Z_i$ has normalized limiting
tail measure $\nu_i-\tfrac14\nu_{i+1}$, in units of $c_f/d$,
by comparing $Y_i$ and $Y_{i+1}$. For precision this subtraction
uses upper and lower threshold shifts $1\pm\epsilon$ at the
other two terms and the negligible simultaneous events, then
lets $\epsilon$ decrease to zero. If $c_f=0$ all the limits
are zero with the same formula. Telescoping the contributions
common to $Y_i,Y_j$ gives (8).

For the squared limit use the second identity of (6)
instead, with no bounded error, and with $C K^{a-1}f$
for the C term of $K^a f$. The mixed products above
now tend to zero in 1-norm by MIXED (5) with the two
distinct gaps. Indeed the factors at consecutive scales
all use the same exponent a, and expanding $K^a f$ once
suffices for the mixed product with the last Y. This
proves (8) also for the squared limit in units of $c_f$.

Transport (8) to the original cell and multiply by $3^{-k}$,
then sum over cells and groups. This defines $\Lambda_T$.
The formula is independent of the choices by the limiting
identities, taking for instance $f=\Delta_0,\ \zeta=1$
with $c_f>0$. The passage from finite sublists is justified
by the norm bounds after (7), using the usual
$1\pm\epsilon$ threshold comparison and then taking the
discarded weak norm to zero. By (8) the measure increases
when more terms with positive coefficients are included.
## 4. Summing the Gram contributions

Take T increasing through finite partial lists of the
identity and the affine terms of $B_r$ for $r\ge0$, as
in [WEAK §3](WEAK.md). For each fixed r these have
summable nonnegative weights and act by affine isometries
with dyadic translations. For X we have
$$
                  H_\zeta(f)=X+\sum_{r\ge0} B_r X
$$
with rapidly small weak $L^2$ remainders in r by WEAK.
For the other limit we claim
$$
            \sup_j\|B_r K^j f\|_2\ll_{f,N}(1+r)^{-N}.            \tag{9}
$$
In fact use $E=\{W_{\lfloor r/2\rfloor}\le b,\ QW_r\le b\}$
as in WEAK §2 with $b=(1+r)^M$ for a large fixed M.
On the complement the pointwise majorant
$P^r Q(\mathbf1_{E^c} K^r |K^j f|)$ is an affine mixture
of total weight $O(b^{-\epsilon'})$ acting on $|K^j f|$,
as proved there. The 2-norm of the latter is uniformly
bounded. On E use
$$
      \|P^r Q(\mathbf1_E K^{r+j}f)\|_2^2
                     \ll b\int_E |K^{r+j}f|^2\,dm.
$$
This follows from Cauchy–Schwarz for the positive kernel
and $QW_r\le b$ on E. Bound the last integral by enlarging
E to the test on $W_{\lfloor r/2\rfloor}$ alone and use
(5) with $k=\lfloor r/2\rfloor$. The error decays faster
than any power of r, while the enlarged event has
exponentially small $\mu$-mass by the tilted slope estimate
of WEAK §2. Thus (9) follows by choosing M first, then
the exponent in (5).

For $K^j f$ the finite affine approximants therefore
converge to $A K^j f$ in 2-norm uniformly in j when first
truncating r and then including sufficiently many terms
for each of the retained r's. For X the analogous
approximation is in weak $L^2$. Choose nested finite lists
in this order with errors tending to zero. Their measures
$\Lambda_T$ increase and have bounded masses by (9)
with $f=\Delta_0$. The increasing limit $\Lambda$ gives
both limits (1) by the norm approximations as in §3.
Including the identity already gives $\mu$. Every further
diagonal term of positive weight adds a measure of
positive mass by (4). Thus $\Lambda(\mathbb Z_3)>1$.

In fact $\Lambda-\mu$ is singular to $\mu$. Every map
in $B_r$ has the form $U=F_v^{-1}F_w$ for two different
words of $r+1$ gaps with the same image cylinder, by
expanding the distinct gaps of Q. Orient U or its inverse
so its multiplier is $2^a,\ a\ge0$. Its translation is
then an ordinary integer, by clearing the bit powers and
using equality of the trit residues. This integer is nonzero.
If both intercepts were equal then their total clocks
would agree since the cleared numerators are odd. At
fixed clock the increasing binary exponents of the numerator
terms recover the word by successive valuations. This
would give the same word, impossible. Thus
$(U^{-1})_*\mu\perp\mu$ by AFFINE.
For any finite list, each cross measure in (8) is dominated
up to a constant by the two corresponding diagonal measures.
Indeed it arises only in a group of powers of two, where
the successive measures satisfy
$\nu_i\ge\tfrac14\nu_{i+1}$ by §3. Each aggregate diagonal
measure is the corresponding multiple of $(U^{-1})_*\mu$.
Consequently the cross terms with the identity vanish
and all the others are supported on a fixed countable union
of $\mu$-null sets. The same applies to Haar-null sets
for the full measure $\Lambda$, since $\mu$ is singular
by [POLES §3](../harmonic/POLES.md).
This finishes the proof of (1)–(2).

One consequence of (9) and (1) is the asymptotic identity
$$
            \lim_j \|A K^j f\|_2^2
                          =\Lambda(\mathbb Z_3)\langle f,A f\rangle .
$$
All input trit layers use the same multiplier. For
finite linear combinations of the constructed functions
with a common $\zeta$, collect the terms at and above the
last starting layer. Indeed at a later layer $l+j$ the
coefficient is always $\zeta^j A K^j f'$ for a single
$f'\in E_l$ by linearity and the level shifts in GRAM.
The earlier layers are bounded, so (1) still gives the
large-value limits after this identification.

These Haar results give no vanishing estimate along a
prescribed positive integer trajectory.
