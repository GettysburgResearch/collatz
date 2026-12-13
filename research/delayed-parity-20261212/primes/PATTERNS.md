# Prescribed Collatz labels in linear configurations of primes

**PROPOSED written theorem.** Every fixed length of arithmetic
progression of primes occurs with **any prescribed string**
of Collatz components in that order, in each sufficiently
large octave. The result is asymptotic and permits a fixed
window of consecutive powers at every prime. For example
one may prescribe independently the component of every
prime and different ones for its square, the square of
its successor, and its cube. This applies also to
three-prime representations of large odd integers.
No conjecture on prime tuples is needed.

Inputs are [NIL](NIL.md), [WINDOWS](WINDOWS.md) including
[COARSE](COARSE.md) and [NEAR_POWERS](NEAR_POWERS.md),
their stated dependencies, and the following external
results, used as written.

* [Green and Tao, *Linear equations in primes*][GT],
  Lemma 4.4, Propositions 6.4 and 7.1 for normal forms,
  the enveloping sieve and the generalized von Neumann
  theorem.
* [Tao and Teräväinen, *Quantitative bounds for Gowers
  uniformity of the Möbius and von Mangoldt functions*][TT],
  Theorems 1.6 and 8.3 for the unlabelled formula and
  the inverse theorem for a pseudorandom majorant.

[GT]: https://arxiv.org/pdf/math/0606088
[TT]: https://arxiv.org/pdf/2107.02158

## 1. Statement

Use the positive shortcut map $T(2u)=u,\ T(2u+1)=3u+2$,
and components under meeting at possibly different dates.
For a prime argument p let E be any fixed event prescribing
components at finitely many of
$$
                            (p+h)^j,\qquad j\ge1
$$
with fixed integer shifts h. Let P be its probability
under WINDOWS. Thus the degrees are independent, the
first-degree labels all coincide with one ordinary draw,
and each higher-degree row uses its coalescing law. In
particular every specification with a single consistent
degree-one label and a single label per distinct higher
entry has positive probability. We may also use finite
colorings as in WINDOWS.

Fix a finite system
$$
           \psi_i(\mathbf x)=\mathbf a_i\cdot\mathbf x+b_i,
                    \qquad i=1,\ldots,t,\qquad
                    \mathbf x\in\mathbb Z^m
$$
with fixed nonzero integer vectors $\mathbf a_i$ pairwise
linearly independent, and $b_i=O(X)$ integers allowed
to vary. Let $\Omega\subset[-X,X]^m$ be any convex
body with $cX\le \psi_i\le CX$ on it for some positive
fixed c,C. Write
$$
  \mathfrak S(\Psi)=\prod_{\ell\ \mathrm{prime}}
     \mathbb E_{\mathbf x\bmod\ell}
          \prod_i\frac{\ell}{\ell-1}
                  \mathbf1_{\ell\nmid\psi_i(\mathbf x)}.
$$
For any fixed events $E_i$ as above of probabilities $P_i$,
the number of integer points in $\Omega$ with all
$\psi_i$ prime and all $E_i(\psi_i)$ satisfied is
$$
       \boxed{\displaystyle
       \frac{\operatorname{vol}(\Omega)}{(\log X)^t}
                   \mathfrak S(\Psi)\prod_i P_i
                   + o(X^m/(\log X)^t).}                          \tag{1}
$$
For systems without a local obstruction and volume
comparable to $X^m$, this gives convergence in total
variation of the actual rows across the prime arguments
to **independent copies of their respective window laws**.
Indeed the local product has uniform positive lower bound
in that case. For large $\ell$, each factor is
$1+O(\ell^{-2})$ uniformly, by counting singles and pairs
of hyperplanes modulo $\ell$. Then truncate the countable
label spaces using their limiting total mass one.

We obtain a stronger replacement bound. Pick one i,
and for every $j\ne i$ allow an arbitrary complex
function $|f_j(p)|\le1$ of its **own** prime, possibly
depending on X. Then over the same prime points,
$$
   \sum_{\mathbf x}
          (\mathbf1_{E_i(\psi_i)}-P_i)
                    \prod_{j\ne i} f_j(\psi_j)
                                  =o(X^m/(\log X)^t)               \tag{2}
$$
uniformly in the functions. The restriction to separate
functions matters, since the other arguments may jointly
determine the chosen prime.

For the progression example use $\psi_i=x+(i-1)y$ on
any fixed positive volume region scaled by X with
$X\le x$, $y\ge c_t X$, $x+(t-1)y\le2X$, enlarging
the ambient box by a fixed factor. The local factors
are positive by $x=1,y=0$ modulo each prime. For a
three-prime sum use $x,y,n-x-y$ on any proportional
interior triangle, with n odd. One can use a fixed
residue on each argument compatible with the equation
by first substituting congruence conditions on the
parameters, subject to local solubility. This proof
does not give the growing histories of [THREE](THREE.md).
The two arguments $x,n-x$ in binary Goldbach have
dependent coefficient rows and are outside (1).

## 2. Orthogonality to nilsequences

Put $\Lambda'(p)=\log p$ at primes and zero elsewhere.
We prove for each fixed compact positive interval I
and each fixed complexity bound, uniformly over
polynomial nilsequences with this bound, that
$$
  \sum_{v\in XI}\Lambda'(v)
       (\mathbf1_{E(v)}-P)F(g(v)\Gamma)=o(X).                       \tag{3}
$$
We use the filtered simply connected nilmanifolds of
[TT, Definition 6.1][TT], with bounded dimension,
degree, complexity, Lipschitz norm and arbitrary
polynomial sequence. The conventions agree with NIL.
By taking real and imaginary parts and adding or
subtracting constants, it suffices to prove
$$
            \sum_v w(v)(\mathbf1_{E(v)}-P)=o(X)
$$
for $w(v)=\mathbf1_{XI}\Lambda'(v)F(g(v)\Gamma)$ with
$1\le F\le C_0$ real. Its ordinary mass is comparable
to X by the prime number theorem. The large-interval
and initial dyadic conditions of COARSE hold by
Brun–Titchmarsh. All **unconditional** tightness, order
and carry inputs of COARSE §2 on the single polynomials
in WINDOWS hold by bounded domination relative to
ordinary primes, using POLYNOMIALS for those. We do
not assume power savings for all the Fourier tests
of this new weight.

### 2.1. The missing times for each degree

On an arbitrary sequence take the subsequences and A
of [NIL §1](NIL.md), with b the largest degree. Use
the correction and subsequence extraction in COARSE
§3 with that A and the monomial columns $v^j$.
This gives the positive corrected law and ordinary law,
uniform bounded cell masses relative to length, and
the small correction cost (6) there. End cells are
discarded as there. The preceding unconditional inputs
hold under both laws by domination. Write $\kappa$
for a fixed late member of its scale sequence,
$\nu=\log 2-\frac12\log 3$.

For each column j remove the times s such that
$$
                          j-\nu s
$$
is within $2\kappa$ of a j-exceptional interval of NIL.
For a degree d arm remove these sets **only for**
$j\le d$, besides the deletions already made in
WINDOWS §1. Thus if, for example, a cubic frequency
is exceptional at a quadratic landing date, the
quadratic arms continue unaffected. All new gaps
for each arm have total duration $O(\kappa)$ and
end a fixed positive distance before that arm's
critical date $d/\nu$, by the separation from zero
in NIL §4. For every degree d the part just before
its landing time $(d-\kappa)/\nu$ still has a fixed
positive duration free of gaps, within its common
coalescing stage, for all sufficiently small $\kappa$.
This includes degree one. The fixed lower bound can
depend on the extracted subsequence.

Take a common subdivision including all the gap
endpoints. As in WINDOWS first stop each last piece
a little before its landing time. On a retained
piece use only the grid columns required for the
degrees continuing on that piece. Thus if its
ordinary WINDOWS interval index is d and the
highest retained degree there is k, use $v^j$
for $d\le j\le k$. Each of these columns avoids
its own exceptional times because degree k continues.
If there are no continuing degrees take no grids.

### 2.2. Conditional joint grids on the retained pieces

We verify COARSE (7) on the resulting separated
short pieces. In the Fourier test for column j let
s be the left endpoint of the **first** piece with
a nonzero coefficient for that column. For any fixed
small $\delta>0$ the resulting nonzero frequency
$\beta_j$ satisfies
$$
            X^{-\nu s-\delta}\le|\beta_j|
                              \le X^{-\nu s+\delta}.              \tag{4}
$$
Here the sum of durations is sufficiently small,
then the Fejér margin is sufficiently small, as in
COARSE §4. The upper bound is the triangle inequality.
For the lower bound in the [CURVES §1](../slopes/CURVES.md)
Subspace Theorem proof, in the scalar case choose
the coordinate replaced at the real place to be
that **first active** one. Before its integer
multiplier its absolute frequency is at least
$X^{-\nu s-\delta/4+o(1)}$ by the small duration.
The product of the integer multiplier bounds over
the tested dates is at most $X^{\delta/4}$ by the
same choice and the subsequent choice of Fejér
margin. A violation of (4) therefore gives a
negative power in the product of linear forms.
The separation at two and minimal subspace argument
are unchanged. In dimension one use the one term
directly. This gives (4), including arbitrarily
small gaps between pieces when the Fejér margin
is chosen after fixing the list.

Retain also the strict margins of COARSE (8) on
the compact time sets. Take $\delta<\kappa$, smaller
if needed there and at the first positive times.
Consequently all nonzero $\beta_j$ avoid the forbidden
scales (1) of NIL and have magnitude less than one.
For $\max_j X^j|\beta_j|\ge X^{A\kappa}$ use NIL (2)
on w and each translate in the sliding mean $Sw$
of COARSE. The translated phase has $|h|$ at most
the length of that sliding mean, precisely the
allowed margin of NIL. The other terms use ordinary
polynomial cancellation by POLYNOMIALS, increasing
A initially if needed. For the smaller range of
the maximum use the direct difference $w-Sw$ and
the bounded-cell-density estimate of COARSE §4,
which use no minor arc result. These power savings
in mean allow the same Fejér argument, shrinking
the total durations and margins again so that all
Fourier tuples fit the savings. This proves the
conditional joint grid statement.

### 2.3. Restoring the gaps and reading the labels

Use the short-piece kernel of WINDOWS §1 on the
retained sublist of arms. On an interval of index d
all higher participating rows still have an odd entry
outside column d and are pairwise nonproportional.
Their one-point increments therefore have independent
normal limits independent of the common d map when
present. If d is absent the same normal assertion
alone suffices. The independence across the whole
finite partition follows by the same inward cuts,
composition and low-degree projection in WINDOWS §2.
One can run the ideal comparison freezing each
degree **separately** where removed. On a short
piece its entering values are independent of the
maps, so the ideal systems for different degrees
remain independent.

We detail why the extra deletions allow the
conditional bin comparison. All displacements during
them are uniformly small in probability as
$\kappa\downarrow0$ by precritical tightness and
the fixed separation noted in §2.1. There are
boundedly many gaps. The outward brackets of
NEAR_POWERS §3 therefore have vanishing expected
limiting width at the start of each final uninterrupted
coalescing segment, after mesh limits at fixed
$\kappa$. Indeed the outward shifts add at most
twice the sum of the chosen displacement tolerances
and transitions preserve expected width. Use the
same brackets for the ideal evaluation between them.
Over the final segment the chance the limiting
brackets are distinct at its end is bounded by
a constant times their entering width by reflection.
The constant stays bounded by the lower duration
bound in §2.1. The short stop before landing is
removed at fixed $\kappa$ by marginal tightness,
as in WINDOWS. This gives the vanishing averaged
conditional total variation error on **every fixed
finite bin grid**, with limiting error independent
of bin width.

Each ideal system runs the independent and then
coalescing stages for durations differing from
their original ones by $O(\kappa)$, so the density
and cluster-stratum comparisons of NEAR_POWERS §4
apply. The common landing, Gaussian profile averaging
and cell-mass bounds there and in COARSE §5 are
unchanged. In particular no density bound on an
individual integer receiving positive weight is
used at landing. We obtain P under both positive
laws in the iterated limit. Subtract the constant
background and use COARSE (6) to prove (3).
The subsequence argument proves the claimed
uniformity.

## 3. Passing to a Gowers norm on a progression

For fixed integer $w_0\ge2$ put
$W=\prod_{\ell\le w_0,\ \ell\ {\rm prime}}\ell$, and take
any unit residue $1\le a\le W$. Define on $1\le n\le M$
$$
   \lambda_a(n)=\frac{\phi(W)}W\Lambda'(Wn+a),\qquad
   u_a(n)=\lambda_a(n)(\mathbf1_{E(Wn+a)}-P).
$$
At the boundedly many possible inputs where an event
uses nonpositive arguments define its indicator as zero.
We use probability-normalized interval Gowers norms,
i.e. the alternating cube average over all integral
cubes contained in $[1,M]$, to the reciprocal number
of vertices.

For each $k\ge2$,
$$
       \lim_{w_0\to\infty}\limsup_{M\to\infty}
                      \max_{a}\|u_a\|_{U^k[M]}=0.                 \tag{5}
$$
First, for any fixed r,
$$
       \lim_{w_0\to\infty}\limsup_{M\to\infty}
                      \max_a\|\lambda_a-1\|_{U^r[M]}=0.           \tag{6}
$$
For clarity this follows from [TT, Theorem 1.6][TT]
with W **fixed** before M grows. Expand the cube of
differences into products on subsets of the vertices.
The linear parts $W(1,\omega)$ for binary vertices
$\omega$ are pairwise independent. The cube domain
is convex of volume comparable to $M^{r+1}$ with
point count asymptotic to that volume. Higher prime
powers have negligible contribution by the trivial
log bound on the other factors. Each factor at a
prime dividing W cancels against the normalization,
and for $\ell>w_0$ the local factor is
$1+O_r(\ell^{-2})$, since even modulo $\ell$ each
pair is independent. Thus every normalized product
has limit $1+O_r(1/w_0)$ and the constant terms
cancel. This proves (6).

For each fixed W, (3) gives orthogonality of $u_a$
to bounded-complexity nilsequences on $[1,M]$.
Indeed first restrict to $\epsilon M\le n\le M$,
substitute $v=Wn+a$, and expand the residue
indicator in additive characters, absorbed by a
circle factor. The nilsequence map at $(v-a)/W$
extends to a polynomial map in integer v on the
same group. For example use the Taylor product
$\prod_i g_i^{\binom ni}$ with $g_i$ in filtration
level i, taking real powers by the exponential map.
Each new exponent is a polynomial of degree at most
i, hence the composition remains polynomial for the
filtration. Translating proportional endpoints by
$O(W)$ is negligible. The small initial portion costs
$O_W(\epsilon)$ in the normalized mean by the prime
number theorem.

Apply [TT, Theorem 8.3][TT] with majorant
$\lambda_a\ge|u_a|$. If a fixed lower bound $\delta>0$
violates (5), for all sufficiently large fixed $w_0$
the hypothesis on $\|\lambda_a-1\|_{U^{2k}[M]}$
holds for large M by (6). The resulting correlation
on any violating sequence has a fixed positive
lower bound and bounded nilsequence complexity
depending on k and $\delta$. This contradicts the
preceding orthogonality for fixed W. For fixed bounds
the two versions of complexity in TT and NIL agree
up to fixed constants by the same Mal'cev coordinate
description. This proves (5).

## 4. Combining the forms

We give the reduction for (2) with logarithmic prime
weights. The common factor $(\log X)^t$ is removed
at the end. Set $s=\max(1,t-1)$ and first put the
system in s-normal form by [GT, Lemma 4.4][GT].
Explicitly one adds boundedly many new integer variables
in $[-X,X]$ and translates the old vector by their
integer linear combination with bounded coefficients.
Impose the original convex constraints on the translated
point. For each i and each other j one can add a
direction killed by $\mathbf a_j$ but not by
$\mathbf a_i$, by pairwise independence. The new
variables for i thus give a set of at most $s+1$
directions whose coefficient product is nonzero at i
alone. For a single form any direction where it is
nonconstant suffices. This is the required normal form.
The count with weights is multiplied by precisely
the number of auxiliary vectors, and the new convex
body stays in a fixed enlargement of the box. Write
$m'$ for the enlarged dimension.

Choose $w_0=w_0(X)\to\infty$ sufficiently slowly by
diagonalization in (5), with $w_0\le(\log\log X)/4$
and $M=\lceil C'X/W\rceil$ for a sufficiently large
fixed $C'$. Then (5) gives $o(1)$ for the norm of
order $s+1$ at this M uniformly over a. This is a
permitted slower choice in [GT, §5][GT]. Explicitly
for each fixed $w_0$ choose an onset where the maximum
norm is within $1/w_0$ above its limsup, and enlarge
these onsets as necessary. Split the enlarged
parameter vector modulo W, writing it as
$W\mathbf y+\mathbf r$. Retain just residues with
all forms coprime to W, since all arguments here
exceed $w_0$. The number of these residue vectors is
$$
    W^{m'}\left(\frac{\phi(W)}W\right)^t
            \prod_{\ell\mid W}\mathbb E_{\mathbf x\bmod\ell}
                     \prod_i\frac{\ell}{\ell-1}
                               \mathbf1_{\ell\nmid\psi_i}
       \ll W^{m'}\left(\frac{\phi(W)}W\right)^t.                   \tag{7}
$$
The local factors are unchanged by the normal form
extension, by translation invariance.

On a retained residue, each form becomes
$W\psi'_j(\mathbf y)+a_j$ with $a_j$ a unit residue
and $\psi'_j$ integral affine with the same linear
part as the enlarged form. The size at scale M is
bounded, normal form persists, the new body is convex
in $[-M,M]^{m'}$, and all $\psi'_j$ are between
$M^{3/5}$ and M for X large. The normalized product
now uses $u_{a_i}$ on the chosen argument and
$\lambda_{a_j}(n) f_j(Wn+a_j)$ on the others, where
here $f_j$ means the external functions of (2).
One may split complex external functions into real
and imaginary parts.

Apply [GT, Propositions 6.4 and 7.1][GT] with their
fixed pseudorandomness parameter and sufficiently large
prime ambient modulus comparable to M as specified
there. More precisely choose the constant for the
ambient interval at least both required constants,
then a prime in that interval by Bertrand's postulate.
The common majorant dominates all these functions
after dividing by a fixed constant and setting them
zero below $M^{3/5}$. This truncation changes the
chosen Gowers norm by $o(1)$, since cubes meeting
the initial segment cost $O_s(M^{-2/5})$ in probability
and values are at most $O(\log X)$. Thus the normalized
sum costs $o(M^{m'})$ uniformly by (5) and the
generalized von Neumann theorem, first with fixed
norm tolerance, then sending it to zero. Restoring
the factor $(W/\phi(W))^t$ and summing via (7) gives
$o(X^{m'})$. Dividing by the auxiliary multiplicity
proves the logarithmic version of (2).

The unlabelled logarithmic sum is
$\operatorname{vol}(\Omega)\mathfrak S(\Psi)+o(X^m)$ by
[TT, Theorem 1.6][TT], since the higher prime powers
contribute $O(X^{m-1/2}(\log X)^{t+1})$ by fixing all
but one parameter. On the prime points every product
of logs equals $(1+O(1/\log X))(\log X)^t$. The
unlabelled bound permits this replacement in (2)
in absolute error. Finally telescope the fixed list
of indicators using (2), obtaining (1).
