# How much rank is needed to predict a Collatz label from the factors?

**PROPOSED written theorem, source-qualified.** The input here
consists of ordinary integers, including the case of two primes
of comparable sizes. The observations include a finite test on
the ordinary product itself. The result is a lower bound against
**all** matrices of low rank, with no bound on individual entries,
singular vectors or condition numbers. This differs from the
trit multiplication table in [RANK](RANK.md).

The main written inputs are [PR 237, ALL_PRODUCTS][A],
[COARSE][C] and [MERGERS §3][M] with their hypotheses and
dependencies. In particular we use the prospective grade maps,
the signed and mixed joining estimates, and the ordinary spectral
estimate cited there. See §3 for the precise extension required.
We use the positive map $T(2x)=x$, $T(2x+1)=3x+2$. Write
$\log$ for natural logs and $e(t)=\exp(2\pi i t)$.

## 1. The matrix result

Let $X=P Q$ grow with $P,Q\ge X^\Delta$ for a fixed $\Delta>0$.
Take as row indices either all integers or all primes in $[P,2P)$.
Choose either option independently for the columns in $[Q,2Q)$.
Use uniform probability on these two index sets of sizes m and n,
independently. Use the Hilbert norm
$\|B\|_2=\|B\|_F/\sqrt{mn}$, and singular values of $B/\sqrt{mn}$
in decreasing order denoted by $s_i(B)$.

Let $f$ be a fixed Boolean mark on the positive integers, invariant
under T above some fixed cutoff, of natural mean p. For instance
take the indicator of ever hitting a fixed positive integer.
Put $M(u,v)=f(uv)$. We claim that for every sequence $R=X^{o(1)}$
of positive integers,
$$
       \boxed{\quad \sum_{i\le R}s_i(M-p)^2=o(1),\qquad
             \inf_{\operatorname{rank}B\le R}\|M-B\|_2^2
                             =p(1-p)+o(1).\quad}                    \tag{1}
$$
Here $M-p$ subtracts the constant from every entry. Equivalently,
for **every** $\delta^2<p(1-p)$, error at most $\delta$ costs
rank $\ge X^c$ for some $c>0$ and all large X. This follows by
subsequence contradiction. The exponents are ineffective.

For a completely finite version put $\nu=\log2-\frac12\log3$ and
take
$$
        M(u,v)=1_{\{ T^j(uv)=1\text{ for some }0\le j\le
                                      \lceil8\log X\rceil\}}.      \tag{2}
$$
Then (1) holds with $p=d_1$, the ordinary natural density of
reaching 1. In particular if even one positive start fails,
a vanishing error forces power-sized rank. We use the positivity
and existence inputs of [PR 237, APPLICATIONS §1][D], so
$0<d_1<1$ in that case. If all starts reach 1, the all-ones
matrix has vanishing error. See [BINARY](BINARY.md) for lower
bounds allowing simultaneous norm and divisibility errors.
**Open:** we do not have a subpower-rank approximation at
vanishing error for (2).

More generally at
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 \ell=\log X/\nu,\quad t=\left\lfloor
                  \ell+z\,\gamma\sqrt\ell/(2\mu)\right\rfloor
$$
with z fixed, replace the time cutoff in (2) by t. Then (1)
holds with $p=d_1\Phi(z)$, with $\Phi$ the standard Gaussian
distribution function. This yields nontrivial rank even under
universal convergence.

## 2. Why rectangles do not suffice

By the [PR 237 product theorem][A], $M-p$ for an eventual
mark has vanishing mean against any product of two bounded
scalar tests. This controls one singular value by truncation.
It need not give (1), which asks that **every subpower list**
of singular directions capture negligible total energy.
An arbitrary $o(1)$ error per direction would be insufficient.

Let B have complex rank $X^{o(1)}$ and $\|B\|_2\le1$. We prove
$$
               \mathbb E B(u,v)(M(u,v)-p)=o(1).                   \tag{3}
$$
By duality for Hilbert–Schmidt rank truncation, this is exactly
the first assertion of (1). Explicitly, project the centered
matrix onto its first R left singular directions and pair with
its conjugate divided by its norm. The second assertion follows
by centering any approximant (increasing its rank by at most
one), the Boolean mean from (3) with $B=1$, and comparison
with the constant p.

For $x=uv\in XI$ with $I=[1,4]$, write
$$
         w(x)=X\Pr(uv=x),\qquad b(x)=X\mathbb E[B(u,v)1_{uv=x}] .
$$
Extend by zero. We use $X^{-1}\sum$ for norms of densities.
Then $\sum |b|^2/(Xw)\le1$, with $0/0=0$. We will need the
arithmetic test of COARSE (2), degree one, **in mean over
cells**. Fix $A=10$. For every sufficiently small fixed
$\kappa>0$, every fixed $\epsilon>0$ and any disjoint intervals
J of lengths $H=X^{1-\kappa+o(1)}$ in an interval of length
$O(X)$, one has, for some $c>0$,
$$
   X^{-1}\sum_J\left|\sum_{x\in J} b(x)e(\beta x)\right|
              \ll X^{-c}
       \quad\big(X^{-1+A\kappa}\le|\beta|\le X^{-\epsilon}\big).   \tag{4}
$$
The estimate is uniform for common translations of this family,
including after averaging over translations by convexity.
This statement does not require a bound on the mass of $|b|$
in **each** cell.

First suppose $B=g(u)h(v)$ with the individual probability
2-norms at most one. Truncate each factor at $X^\alpha$ by
discarding larger entries. The cost in (4) is $O(X^{-\alpha})$
by Cauchy–Schwarz or the first absolute tail moment. On the
truncated factors use [ALL_PRODUCTS, proof of hypothesis 3][A]
with two variables, degree one and bounded factors after division
by $X^\alpha$. It saves a fixed power on each interval against
H, uniform in the bounded factors, and $A=10$ suffices. In brief,
localize to boxes with sides $P X^{-2\kappa},Q X^{-2\kappa}$.
Two applications of Cauchy–Schwarz remove the factors. A failure
of power saving on a box forces $\|q\beta\|\le X^{-1+4\kappa+o(1)}$
for some $q=X^{o(1)}$ by the cited polynomial estimate, which
is impossible. Primality restrictions are absorbed in the bounded
factors at logarithmic cost in normalization. Taking $\alpha$
small compared to the fixed power saving proves (4) for a
single pair. With the probability normalization the sum of
the singular values of B is at most $\sqrt{\operatorname{rank}B}$.
Thus summing those estimates preserves a power saving. This
is the only step where we need low rank.


## 3. A signed extension of the grade transfer

Here are the required details of this extension. In particular
we do not apply a theorem about positive laws to signed weights.
Use the dyadic cells of [COARSE §3][C]. Put $L=\log X$,
$\kappa=\kappa_j=\kappa_*(A+4)^{-j}$ with $\kappa_*$ sufficiently
small in terms of $\Delta$. Up to rounding down to powers of two
the two lengths are
$$
              H=X^{1-\kappa}\exp(-\sqrt L),\qquad
              F=X^{1-(A+2)\kappa}.
$$
Use projections $E_H,E_F$ by averaging on aligned lattice cells
of these lengths. Let S average the first
$D=\lfloor X^{1-(A+1)\kappa}\rfloor$ nonnegative translates.
We may use the whole integer line with zero extensions.
Discard cells touching either endpoint of $XI$ in the trajectory
argument. Their mass for the densities used below is negligible.

### Domination and coarse scales

The positive w satisfies the three hypotheses of COARSE by
ALL_PRODUCTS, with the first (interval upper bound) also for
all scales down to $F_1$ by our choice of $\kappa_*$. Thus
$E_H w,E_F w,Sw\ll 1$, uniformly. Put
$$
              W=C_0+w-Sw+E_H w,\qquad d=b-Sb
$$
on complete H-cells in $XI$, with fixed $C_0$ so large that
$1+w\le W\le C+w$. Its mass on any complete H-cell is
comparable to H in counting measure. Then
$$
           X^{-1}\sum |d|^2/W\ll1,\qquad
           \|Sb\|_2+\|E_H b\|_2+\|E_F b\|_2\ll1 .                 \tag{5}
$$
For example $|Sb|^2\le(Sw)S(|b|^2/w)$. The endpoint cells
cost $O(\sqrt{H/X})$ in signed mass by the same estimates.

Pass to a subsequence along which every
$\|E_{F_j}b-E_{H_j}b\|_2$ has a limit. The projections use
disjoint ranges of the nested dyadic partitions for each fixed
finite list and large X. Their squared differences sum to
$O(1)$ by the bound on $\|E_{F_1}b\|_2$. Consequently
$$
          \lim_{j\to\infty}\limsup_X\|Sb-E_H b\|_1=0 .            \tag{6}
$$
Indeed $S(b-E_F b)$ costs $O(F/D)$ in 1-norm by retaining
the two incomplete cells and summing absolute masses over all
starting points. Similarly $SE_H b-E_H b$ costs $O(D/H)$.
Use 2-norm contraction for the intermediate difference and
bounded total support length in units of X. No pointwise bound
on the corrected signed density is being used.

### Zero signed expectations on short collections of maps

For each **fixed** j use probability proportional to W as
reference, and use signed measure $d(x)/X$ (complex if needed).
Use also the unweighted reference on the same cells. Under
the positive references use [COARSE §§2,4–5][C], degree one
with $P_1(x)=x$. Its proof for W at this fixed j, before the
limit in j in that paper, gives the following inputs.

* The centered grade path $Z(s)=(Q_{\lfloor sL\rfloor}(x)-
  \lfloor sL\rfloor/2)/\sqrt L$ is tight through dates a little
  beyond $s_0=(1-\kappa)/\nu$, with polynomial affine residuals
  there. On compact subintervals of $(0,s_0)$ one has the
  prospective order and residual comparisons of COARSE (4).
* The grid variables of COARSE (7) on finitely many separated
  pieces in such a compact set, with sufficiently small total
  duration, have asymptotically uniform product law in mean
  over H-cells. The associated short grade maps converge to
  the monotone maps described in COARSE §5. In particular the
  construction and independence under subdivisions there work
  under the unconditional W reference.
* Under either positive reference the conditional law of
  $Z(s_0)$ given the H-cell tends in mean to $N(0,s_0/4)$.

We need a **zero** version of the last assertion under d.
First the signed cell sums have total absolute mass
$O(\sqrt{D/H})$ after normalization. The union of all boundary
strips of length D has w-mass $O(D/H)$, hence $|b|$-mass
$O(\sqrt{D/H})$ by Cauchy–Schwarz.

Consider the joint grids on a short collection of pieces.
For any Fourier tuple used in COARSE §4 the phase is linear
up to a constant. At $X|\beta|\ge X^{A\kappa}$, (4) applies
to both b and its translate average. At $X|\beta|<X^{A\kappa}$
the signed difference $b-Sb$ gives
$$
 X^{-1}\sum_J\left|\sum_{x\in J}d(x)e(\beta x)\right|
                 \ll |\beta|D+\sqrt{D/H},
$$
including at frequency zero. The right side saves a power.
The upper bound $|\beta|\le X^{-\epsilon}$ for some fixed
$\epsilon>0$ on the nonzero tuples is COARSE (8) after
reducing the total duration. As there, the saving exponent
can be fixed on the compact time set before reducing the
total duration again and taking the auxiliary Fejér margin
small for the chosen finite list. Thus the sum over tested
tuples still saves a power. In the smoothing argument the
absolute signed mass of an exceptional boundary event is
at most a constant times the square root of its W-probability
by (5), including on adjoining independent kernel noise.
The positive grid comparison with the same extra margin
bounds that probability by $o(1)$, as in COARSE §4.
Consequently the signed measures on the **whole joint grid**
have sum norms adding to $o(1)$ over cells. Cell-dependent
bounded tests of these grids cost $o(1)$.


### Extending to the full grade

Multiply the signed measure by **any** scalars of modulus at
most one chosen separately on the H-cells. This preserves (5)
and the short-grid conclusion. In a subsequential joint limit
of the positive grade maps and centered path as in COARSE §5,
the new signed measure on these variables has an $L^2$ density
of bounded norm relative to the positive limiting probability.
Indeed Cauchy–Schwarz gives that bound on every bounded
continuous test, hence on the whole $L^2$ space by density.
One can take weakly convergent signed subsequences since absolute
masses are tight by (5). Take only the countable rational map
evaluations and endpoints used in the positive construction.
Inward deletions of adjacent intervals and approximation at
continuity points are valid for the signed limit as well,
by the same domination. The signed expectation of any bounded
test of submaps with sufficiently short total duration is zero,
by the preceding grid result.

For clarity, in [PR 230, FLOW §1][F] take a fixed list of
disjoint short pieces and bounded Lipschitz tests of their
maps on deterministic inputs. Subdivide each into l parts.
The orthogonal approximation through degree $l^{3/4}$ there
costs $o(1)$ in **positive** $L^2$ on each piece. Under the
positive limit the pieces themselves are independent by the
cited result. Hence the product of the approximations still
approximates the product in $L^2$, by telescoping and
multiplication of the 2-norms. It costs $o(1)$ in signed
expectation. Each expanded term has total duration
$O(l^{-1/4})$, and so has zero signed expectation for large l.
Let l increase. This gives the zero signed law of the whole
finite list of maps, hence also of their composites.
The order brackets, initial short-time deletion and tightness
at $s_0$ used in COARSE §5 transfer from the positive law
by (5). We obtain for every fixed bounded continuous test h,
or any fixed bin with normal-null boundary,
$$
       \frac1X\sum_{J\text{ cell}}
                 \left|\sum_{x\in J}d(x) h(Z(s_0))\right|=o(1).
                                                                    \tag{7}
$$
Here choose the cell scalars to realize the absolute values.
The same holds for the centered normalized landing grade
below, by the in-probability comparison there. This is a
zero signed limit and makes no independence assertion about
the literal binary digits conditional on B.

## 4. The output mark

Let $a=\lfloor\kappa L/\log2\rfloor$. Stop the linear
part $3^{Q_i}2^{-i}x$ on first going below $2^a$. Denote
the grade by q and the date by i. By COARSE §5, with
$q_*=(L-a\log2)/(2\nu)$, with probability tending to one
under both references the actual path stays above any fixed
height cutoff up to this stop, and
$$
    \frac{q-q_*}{\sqrt L}=\frac{\log2}{\nu}Z(s_0)+o_{\Pr}(1),
  \qquad i=\lfloor\log_2 x+\gamma q-a\rfloor+1 .
$$
Use bins of the left variable of fixed small width h on a
fixed bounded window. The representative of a bin and H-cell
is
$$
             y=\left\lfloor 2^{a-1+\{\log_2 x_0+\gamma q_0\}}
                       \right\rfloor ,
$$
with one fixed cell member $x_0$ and bin grade $q_0$.
The cutoff assertion concerns states visited before this stop,
which remain large. For eventual f the binned replacement
by $f(y)$ has error tending to zero in probability as X grows,
then h decreases and the window expands. This is exactly
the first population estimate in COARSE §5. In particular its
bad-cell probability per bin $O(h/\sqrt\kappa)+o(1)$ is
paid with the corresponding normal bin probability before
summing. The same replacement works in absolute signed mass
by (5). Thus (7) removes the d contribution, using the
arbitrary bin-dependent cell tests.

For the finite hits use the stronger joining event in
[MERGERS §3][M] (one arm), in the application of that same
estimate. Here is the dependence on the source measure.
The family of all candidates in one cell and bin including
the polynomially bounded carries is precisely the one in
COARSE §5, part 1. The mixed comparison there joins the
candidates at a common absolute date, with the original
crossing times added, while still above 1. Equivalently use
the aligned construction and time bound in MERGERS (4).
The cost is measured on whole H-cells with the ordinary
population, so domination by $O(H/X)$ per cell and the
conditional normal comparison under W and the uniform
reference give the same replacement. For fixed $q_0$
the law of the representative under either cell population
is bounded by a constant times uniform on the octave
$[2^{a-1},2^a)$: the inverse intervals have length
$O(X2^{-a})$ with bounded multiplicity, and
$H=o(X2^{-a})$. On hits its additional time to one is
$a/\mu+O_{\Pr}(\sqrt a)$ by the fixed-target input in
MERGERS §3. The probability statement here is an absolute
tail bound on hits. It transfers to the selected bin
representatives by the ideal bin probabilities. Thus on
hits, outside these errors, total time is
$$
              \ell+\gamma(q-q_*)+
                     O_{\Pr}(\sqrt{\kappa L})+O(h\sqrt L+1).
$$
Indeed the representative's crossing time is
$\log_2 x_0+\gamma q_0-a+O(1)$. The equality of the
absolute hitting times follows from the aligned join, with
no extra dependence on the chosen member of the cell.
For (2), $8>1/\nu$ so the finite and eventual tests agree
up to $o(1)$ in the successive limits. At central cutoff
z replace the mark by eventual hit of the representative
times the bin test
$$
                  q-q_*\le z\sqrt\ell/(2\mu).
$$
The extra error tends to zero as $\kappa\downarrow0$
after the previous limits, since the normalized grade
has a bounded normal density and the normalized time
uncertainty is tight at scale $\sqrt\kappa$. Again (7)
removes d, and all probability errors transfer with their
square roots.

It remains to handle $E_H b$ by (6). Under ordinary uniform
input we use the same bin computation conditional on H-cells.
For an eventual mark its conditional mean tends to p in
mean square in the successive limits by COARSE §5, part 2:
the rounded Gaussian average of the rotations of the octave
profile concentrates on p, with the squared error passed
to whole cells. For the central cutoff use instead that
average restricted to the displayed grade half-line.
Its total mass tends to $\Phi(z)$ as $\kappa\downarrow0$,
since the unrestricted grade variance before rounding is
$(1-\kappa)\ell/(4\mu^2)$. The same spectral step applies:
the truncated weights have total variation $O(1/\sqrt L)$
including the jump, so their Fourier multiplier at rotation
angle $\omega$ modulo one is
$O(\min(1,1/(\sqrt L\|\omega\|)))$. Split at
$1/(K\sqrt a)$ and use [PR 230, SPECTRUM (1)][S] on the
inner nonconstant modes. The limiting squared error is
$O(1/K+K^2\kappa)$ for fixed K, and the ordinary octave
mean tends to $d_1$. First send $\kappa$ to zero and then
K to infinity. The bounded variation cost for passing
to the cells is still $O(2^a H/X)$. Thus (5) and
Cauchy–Schwarz remove $E_H b$ against the centered mark
in all three cases. Combining with (6) and (7) proves
(3) on the chosen subsequence. The argument applies
on a further subsequence of every subsequence.

[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/ALL_PRODUCTS.md
[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/MERGERS.md
[D]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/APPLICATIONS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
