# Fourier summability, and a pointwise law at every target for small tilts

**Proposed theorem, conditional on the analytical inputs below.**
The variation on [PR 237, CLOCKS][C] is to discard a random
fraction of the digit lists **in the entropy bound on finite
components only**. This allows a power below two on the Fourier
coefficients. One consequence is a pointwise fixed-clock law for
every trit target when $0<p<1/5$. Another is an integrability
estimate above the second moment at the tilt $p=1/3$ of
[ATOMS](ATOMS.md). It leaves the pointwise question there open.

Use probability Haar measure m on $\mathbb Z_3$. Let $\mu_p$ be the
law of the convergent ternary series
$$
       Y=\sum_{i\ge1}3^{i-1}2^{-G_1-\dots-G_i},\qquad
       \Pr(G_i=g)=p(1-p)^{g-1}\quad(g\ge1)
$$
with independent gaps. Write $W_{p,k}(y)=3^k\mu_p(y+3^k\mathbb Z_3)$.
For $1\le u\le2$ use the norm
$\|f\|_{\mathcal F_u}=\|\widehat f\|_{\ell^u}$ over all ternary
characters, with counting measure. Put $u'=u/(u-1)$, infinite at
one. The inverse Hausdorff–Young inequality controls $L^{u'}(m)$
by this norm.

## 1. Conclusions

For a fixed $1\le u\le2$ assume
$$
         \boxed{\quad (1-p)^2+3^{2/u}p^2<1,\qquad 0<p<1 .\quad}    \tag{1}
$$
Then $\mu_p=D_p\,dm$ and for every integer $l\ge0$ and every $A>0$
$$
          \|\partial_p^l(W_{p,k}-D_p)\|_{\mathcal F_u}
                        \ll_{l,A}(1+k)^{-A}.                      \tag{2}
$$
The derivatives are in the displayed norm and the estimates
are uniform on compact subintervals of (1). At $u=2$ this is
already [PR 237, TILTED][T]. At $p=1/3$ we obtain membership in
$L^v(m)$ for
$$
                   1\le v<\frac{2\log3}{2\log3-\log5}.
$$
For $0<p<1/5$ take $u=1$. The density has a continuous version
given by an absolutely convergent Fourier series. It vanishes
on $3\mathbb Z_3$ and is bounded above and **bounded away from
zero** on units. The bounds are uniform on compact subintervals.

Use inverse bits, $x\mapsto 2x$ and $x\mapsto(2x-1)/3$, with the
latter requiring trit integrality. Let $N_n(k,y)$ count the words
legal from y with k odd inversions among n bits. Positive integer
targets give exactly the corresponding ordinary ancestors. For
$p=k/n$ in any compact subinterval of (1) one has
$$
 \frac{3^k N_n(k,\cdot)}{\binom nk}
     =D_p-\frac{p(1-p)}{2(n-1)}\partial_p^2D_p
                                     +O_{\mathcal F_u}(n^{-2}).    \tag{3}
$$
The full expansion and the composition variant of
[PR 237, BRIDGE][B] hold in this norm. In particular (3) at
$u=1$ gives a two-sided estimate of order $3^{-k}\binom nk$
at every unit y with a continuous leading coefficient evaluated
at the actual trits, even when y varies arbitrarily with n.

## 2. The powered-mask lemma

Our inputs are the proof in [CLOCKS][C] and its PR 231 dependencies,
including [PRESSURE][P], [GAPS][G], [CUTS][U], [FINITE][F],
and [CLOCKED][K]. We specify what changes, including the endpoint
in the moment parameter. We have not independently reverified
the entire analytical argument.

Keep the fixed finite clock alphabet, positive iid law $\pi$,
$M=2^L$, nonconstant $Q_t=3^{r_t}$, $0\le r_t\le L$, and positive
mean of $\log(M/Q)$ from CLOCKS. Take digit lists of $d_t$ elements
distinct modulo M, the singleton zero at grade zero. Let $f_t$
be the squared absolute value of the mean Fourier character on
the list and $s_t$ the additional masks of CLOCKS §1, with the
same dyadic test for at least one clock.

Fix $0<\alpha\le1$ and $1\le q<\infty$. In the primitive lift sum
of CLOCKS replace $w_t=f_t s_t$ by $(f_t s_t)^\alpha$. Thus
$$
 Z_n=\sum_{\rm paths}\prod_{i=0}^{n-1}
             (f_{t_i}(x_{i+1})s_{t_i}(x_{i+1}))^\alpha ,
\quad
 Q_{t_i}x_{i+1}=M x_i+a_i,\quad
 x_0=0,\quad -1/2<x_{i+1}\le1/2,
$$
where $a_i\in\mathbb Z$, $a_0\ne0$. The assertion is
$$
   \boxed{\quad \mathbb E_\pi (Q/d^\alpha)^{1/q}<1
           \quad\Longrightarrow\quad
           \mathbb E_{\pi^n} Z_n^{1/q}\ll_A n^{-A}\quad(A>0).\quad} \tag{4}
$$

Here is the precise modification of the finite retained component
estimate. Give the clocks their arbitrary stationary ergodic law
on that component, with one-symbol distribution $\gamma$. We claim
that in (6) of CLOCKS one may replace $\log f$ by $\alpha\log f$
and $\log(Q/d)$ by $\log(Q/d^\alpha)$. The entropy and divergence
terms on the left are unchanged.

To see this, use an auxiliary iid sequence of Bernoulli-$\alpha$
marks, independent of everything. At a date with mark one keep
the list, at a date with mark zero replace the list by the singleton
zero. Keep $M,Q_t$ unchanged. The extended clock process is ergodic
since an iid shift is weakly mixing, also trivially for $\alpha=1$.
Condition as in the entropy chain rule of CLOCKS §4 on the past
and a length-l clock string, and give all the auxiliary marks.
The law of the labels is unchanged. For each marking, the
conditional entropy of the l labels plus their expected sum of
log **retained** masks $f$ is at most the log of the all-lifts
sum at zero for the modified lists. This is precisely the
variational inequality and positive Fourier comparison of
[FINITE §3][F] used in CLOCKS, since these masks are still
squared absolute values. Averaging the left hand side over marks
multiplies only the log-mask term by $\alpha$. If the expected log
is $-\infty$ the desired inequality is immediate. By (7) of
CLOCKS, applied to the extended clock process, the upper limit
of the expected right hand side divided by l is at most
$$
       \big(\mathbb E_\gamma\log Q-
                               \alpha\mathbb E_\gamma\log d\big)_+ .
$$
Indeed the new list has expected log size
$\alpha\mathbb E_\gamma\log d$. The divergence subtracted in
the chain rule is at least $lD(\gamma\Vert\pi)$ as before. This
proves the claimed replacement. No nonnegative Fourier expansion
of $f^\alpha$ has been presumed.

For clarity we give the remaining steps connecting this replacement
to (4). The functional $F_q$ of CLOCKS §2 is now
$$
 H(\mathrm{labels}\mid\mathrm{clocks})+
       \mathbb E\sum_{i<n}\alpha\log(f_{t_i}s_{t_i})(x_{i+1})
                                  -q D_n ,
$$
where $D_n$ is the divergence of the clock marginal from $\pi^n$.
For arbitrary joint laws write B for the expected number of nonzero
labels and K for the sum of causal clock divergences given both
pasts. The chain rule and GAPS (11) with parameter $1/2$ give
$$
            F_q\le C_0(B+\log(n+1))-\tfrac12 K,\qquad D_n\le K .   \tag{5}
$$
Only $q\ge1$ and masks bounded by one are needed here. Thus a
failure of $F_q\le-cB$ when $B\ge C\log(n+1)$ gives the same
contradicting sequence with $K=O(B)$ as in CLOCKS. Its §§2–3
apply unchanged, using continuity of the powered masks and the
nonpositive log terms. In (4)–(5) of that proof the multiplier
$q-1$ can now be zero. The test of strict negativity on the
infinite and marked components still works since $s^\alpha=1$
exactly when $s=1$. On the remaining components the just-proved
replacement leaves the normalized upper bound
$$
 (\mathbb E_\gamma\log(Q/d^\alpha))_+
       -qD(\gamma\Vert\pi)+\alpha\int\log s_{t_0}(x_1).
$$
For positive expectation in the first term the variational bound
is at most $q\log\mathbb E_\pi (Q/d^\alpha)^{1/q}<0$.
Otherwise strictness follows from divergence unless $\gamma=\pi$,
and then from the recurring dyadic test as in CLOCKS. This proves
the same strict loss per jump.

For the summation one need not decrease q at the endpoint.
The strict loss gives $F_q\le-c B+C_1\log(n+1)$ for all laws
by (5) at small B. Take a convex combination with (5), with
small positive weight on (5), to conclude
$$
                F_q\le -c_2(B+D_n)+C_2\log(n+1).
$$
Use the same clock split and variational formula as in
CLOCKS §5. On exceptional clocks $D_n\gg\sqrt n$, and elsewhere
the minimum number of jumps divided by $\log(n+1)$ tends to
infinity by [PRESSURE §6][P]. This proves (4) including $q=1$.
The compactness argument of TILTED §2 gives uniformity for
compact families of positive clock laws satisfying the strict
inequalities. The auxiliary marks have fixed law and are used
only after passage to a finite limiting component.


## 3. Application to the Syracuse laws

Use the block clocks of [TILTED §2][T]. For independent Bernoulli-p
bits in a block of length L, reveal the total r and the count h in
the first two positions. The remaining $N=L-2$ positions give
$d=\binom N{r-h}$ digits, putting the single one of a mixed initial
pair in its second position. The independent swap in that case
gives $s(x)=\cos^2(\pi 2^{L-2}x)$. The other masks s are one.
These lists satisfy the separation hypothesis by the least binary
valuation at a differing position of the odd letters. Their grade
r gives $Q=3^r$.

Take $\alpha=u/2$ and $q=u$ in (4). The clock test becomes
$$
 \begin{aligned}
 \mathbb E_\pi (Q/d^\alpha)^{1/u}
   &=(1-p+3^{1/u}p)^2
       \sum_{j=0}^N\binom Nj^{1/2}(1-p)^{N-j}(3^{1/u}p)^j\\
   &\le (1-p+3^{1/u}p)^2\sqrt{N+1}\,
                       ((1-p)^2+3^{2/u}p^2)^{N/2} .
 \end{aligned}
$$
Choose L large enough that this is strictly below one. Positive
real drift holds since (1) implies $p<1/2$.

Let $g_{\omega,n}$ be the ternary density obtained by composing
the n outer-to-inner random clock blocks with their conditional
digit laws and using independent Haar input at the end. Put
$g_{\omega,0}=1$. We have the exact identity
$$
         \|g_{\omega,n}-g_{\omega,n-1}\|_{\mathcal F_u}^u
                          =Z_n(t_{n-1},\ldots,t_0) .               \tag{6}
$$
As in [PR 231, AC (3)][A], frequencies are characters on the group
of order $\prod_{i<n}Q_i$. The smaller group for $n-1$ gives
identical coefficients for the two terms. Every other character
corresponds to a lift with first label nonzero, using the reversed
clocks. Its Fourier magnitude is the product of the absolute digit
masks and swap factors, giving precisely the powered masks in (6).
This uses the frequency enumeration of FINITE §3, with no
orthogonality required for $u\ne2$.

By reversal of iid clocks and (4),
$$
       \mathbb E\|g_{\omega,n}-g_{\omega,n-1}\|_{\mathcal F_u}
                                     \ll_A (1+n)^{-A} .
$$
Sum and differentiate as in TILTED §2. In detail, each l-th
derivative of a finite clock-string probability is bounded in
absolute value by $O_l((1+n)^l)$ times that probability on a
compact subinterval. The conditional densities themselves do
not vary with p. Thus the expected increments and every fixed
derivative series converge rapidly in this Banach norm. The
limit of the expected densities gives $\mu_p$ by testing finite
cylinders, since the total grade tends to infinity almost surely.
Projection to k trits keeps a subset of the Fourier coefficients
and is contractive. It already fixes the terms through
$\lfloor k/L\rfloor$ blocks, proving (2).

At $u=1$, $D_p$ is continuous and nonnegative. Each gap image
is a unit, so the density vanishes off the units. The first-gap
identity gives pointwise
$$
  D_p(y)=\sum_{g\ge1}3p(1-p)^{g-1}
        \mathbf1_{\{2^g y\equiv1\bmod3\}}
                 D_p((2^g y-1)/3).
$$
Indeed both sides are continuous by uniform convergence and agree
as densities. The integral is one, so the density is positive
on some cylinder. For any unit y, some positive g sends it
into this cylinder by the indicated inverse, since 2 generates
the units modulo every power of three. The latter follows from
$v_3(4^{3^i}-1)=i+1$ by cubing. Thus $D_p$ is strictly positive
on units. Compactness in y and p gives the bounds in §1.

Finally the norm calculation transfers the entire fixed-count
proof of [BRIDGE §§2–4][B]. The only Banach-space inputs there
are the rapidly summable expected increments and derivatives
and boundedness of each of the finitely many extra outer maps.
The latter holds here because a shift by an affine map of trit
grade r pulls back characters by a surjective frequency map with
$3^r$ preimages, so has norm at most $3^{r/u}$ acting on densities.
Conditioning on k ones at $p=k/n$ costs $O(\sqrt n)$ as there.
The rest of that argument uses linearity, the triangle inequality
and the exchangeable count identities. This proves (3) and the
stated extensions.

The integrability gain at $1/3$ applies to Haar norms. In particular
it gives no estimate on the rate of growth or boundedness of
$W_{1/3,k}(-1)$ as k increases. Condition (1) is sufficient.
We do not claim it is optimal for Fourier summability.

[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/TILTED.md
[B]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/BRIDGE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[K]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md
[A]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md

