# Every central pair of signed clocks has the same transition law

**PROPOSED written theorem conditional on an escaping component.**
Use the [profile notation](Pointwise63Profile.md). In particular
\(T(2j)=j,\ T(2j+1)=3j+2\), B is one escaping component with
an origin z, and \(t(x),q(x)\) are signed time and odd count to z,
defined by differences at any meeting. Both decrease on moving
forward, the second only on odd departures. Put
\[
 a=\ln2,\quad d=\ln3,\quad c=a-d/2,\quad
 v_x=\ln(x/H_x),\quad \kappa=\ln H_z,\quad
 \ln x=\kappa+at(x)-dq(x)+v_x,\qquad
 b_t(q)=2^{-t}\binom tq .
\]
The marks \(v_x\) are in a fixed compact interval V. All measure
norms below are dual to \(\|f\|_\infty+\operatorname{Lip}(f)\) on V.
Write \(\lambda=h_B\nu_B\), the limiting natural subprobability
of the marks over B.

For \(y\in B\), let \(C_y=\{x:T^i x=y\text{ for some }i\ge0\}\).
Define its natural subprobability on the same mark by
\[
         \lambda_y=\lim_{X\to\infty}
                    \frac1X\sum_{x\le X,\,x\in C_y}\delta_{v_x}
                  \qquad\text{weakly}.
\]
The limit exists. For each integer r the measures
\(\{\lambda_y:t(y)=r\}\) sum to \(\lambda\).
These are the masses at time grade r, including the marks of their
incoming paths.

Fix \(C>0\) and let t tend to infinity through positive integers.
Every estimate below holds **uniformly** over
\(|q-t/2|\le C\sqrt t\). Write \(B_{t,q}\) for the set of starts
in that signed cell. For every fixed integer R,
\[
 \boxed{\displaystyle
 \sup_{\substack{n\ge0\\t-n\le R}}\ 
 \sum_{y:\ t(y)=t-n}
 \left\|\frac1{c b_t(q)}
             \sum_{\substack{x\in B_{t,q}\\ T^nx=y}}
                          \frac{\delta_{v_x}}x-\lambda_y\right\|_*
                     \ \longrightarrow0 .}                          \tag{1}
\]
In particular at the clock \(n=t\) the **entire distribution of
ordinary states** remains, and all later times in (1) can be selected
arbitrarily. For \(n-t\to+\infty\) its mass concentrates at the single
actual state \(T^{n-t}z\), of limiting unnormalized mass \(h_B\).

On the other side of the transition, for each fixed function g of
a residue modulo \(2^l\), of absolute value at most one and mean
\(\bar g\) on the residues,
\[
 \boxed{\displaystyle
 \frac1{c b_t(q)}\sum_{x\in B_{t,q}}
          \frac{g(T^n x)\delta_{v_x}}x
            \ \longrightarrow\ \bar g\lambda
       \qquad\text{whenever } n\ge0,\quad t-n\to+\infty .}            \tag{2}
\]
The convergence is in the same dual norm. Thus all fixed parity
blocks are fair on this side. In fact the expression in (2)
differs from
\[
                      \sum_{y:\ t(y)=t-n} g(y)\lambda_y              \tag{3}
\]
by \(o(1)\) **uniformly over every \(n\ge0\)**.
These statements include the cell mass
\(\sum_{x\in B_{t,q}}1/x\sim c h_B b_t(q)\).
For ordinary uniform counts on the cell one multiplies the
mark measures by \(e^v\), then divides by the resulting total
mass. This follows from (5) of the profile, since \(H_x\) is
constant on a cell.

### Scope and prior work

The [fixed-root clock bridges](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_EXACT_CLOCK_BRIDGES.md)
already use the earlier fixed-root local limit. The
[stopped ordinary clock rows](https://github.com/GettysburgResearch/collatz/blob/eaa4ecb79f44e35d3258530e13f746b5cce1d2f6/research/astra-nine-hour-resolution-20261128/arithmetic/STOPPED_ORDINARY_CLOCK_ROWS.md)
compare individual first-arrival cells, including moving targets.
The [moving-target visiting law](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_c/UNIFORM_HIGH_TARGET_VISITING_CLOCKS.md)
carries an escaping component's ordinary mass in a Gaussian window.
That pursuit also derived a [mean parity test over a fixed diffusive interval](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_c/MEAN_PARITY_IN_A_FIXED_DIFFUSIVE_WINDOW.md).
Here we condition on both exact signed grades of the whole component,
retain the correction and give the state distribution at a fixed
grade and every later date. This does not exclude such a component.

## 1. A local kernel bound

As in the profile write \(S_{i,j}\) for translation of grid entries
by \((i,j)\), \(P=(S_{1,0}+S_{1,1})/2\) and \(K(t,q)=b_t(q)\),
zero off \(0\le q\le t\). Define the log-height of a cell by
\(s(i,j)=\kappa+ai-dj\).
The summability estimates (6) and (7) of the profile include
\[
        \sum_{s(i,j)>L} D(i,j)\ll_A (1+L)^{-A}
                                  \qquad(L\ge0),                    \tag{4}
\]
where D is any of the summed absolute error bounds there, including
the supremum over m. Indeed a discrepancy at \((i,j)\) uses a
source or landing whose ordinary log size differs from \(s(i,j)\)
by a bounded amount by (5) of that note, with fixed shifts allowed.
The proof gives arbitrary inverse powers on each octave.

For any nonnegative summable D with (4),
\[
       \frac{\sum_{i,j}b_{t-i}(q-j)D(i,j)}{b_t(q)}
                        \longrightarrow \sum_{i,j}D(i,j).           \tag{5}
\]
For each fixed shift the kernel ratio tends to one by the local
binomial approximation. For \(i\le(1-\delta)t\) it is bounded
in terms of C and \(\delta>0\), since \(b_t(q)\gg_C t^{-1/2}\).
For larger i a nonzero term requires \(0\le q-j\le t-i\), hence
\[
        s(i,j)=s(t,q)-a(t-i)+d(q-j)
                       \ge ct-O_C(\sqrt t)-a\delta t .
\]
Take \(\delta<c/(2a)\). These indices have exponentially large
ordinary height, so (4) makes their total negligible even with the
crude ratio bound \(O_C(\sqrt t)\). This proves (5) and gives
uniform control of the sum outside any growing finite truncation
of the source grid. The same proof applies to measure-valued errors
bounded in norm by D. In particular the profile's exact identity
\(M=K*E\), with \(\sum E=c\lambda\), yields
\[
                    \frac{M_{t,q}}{c b_t(q)}\longrightarrow\lambda .
                                                                         \tag{6}
\]

## 2. Restricting to a cone, with a uniform bound on its defect

Restrict M to \(C_y\) and call the result \(M[y]\). The error
\(E[y]=M[y]-P M[y]\) obeys the same summability and (4), uniformly
in the choice of y. In the inverse-branch computation one restricts
the landing to \(C_y\) and adds one term
\(\delta_{v_y}/y\) at the grade of y. This accounts for the
single source y in the cone whose image is outside. To see the
octave estimate directly, in the short-prefix argument of
[the profile, §2](Pointwise63Profile.md#2-signed-clocks-on-all-of-b)
discard the starts that reach y in the first
\(\lfloor b/1000\rfloor\) steps on octave b. Each time i admits
at most \(2^i\) starts by the affine parity equation. This is
an exponentially small harmonic cost independently of y. On
the rest, cone membership is known from the landing, so the
bounded transfer test applies. More precisely, replace membership
everywhere by membership of the landing, absorbing the exceptional
starts at their trivial cost. The added term at y has norm at
most \(1/y\), which also gives the required uniform tail.

As for M, \(M[y]=K*E[y]\) and \(\mathcal D_y=\sum E[y]\) is
positive by the row-sum limit. The proof of
[the profile, (11)](Pointwise63Profile.md#5-reading-off-the-continuous-variables)
now applies verbatim to \(M[y]\), since it only needs the same
summability and the kernel. It gives existence of \(\lambda_y\)
and \(\mathcal D_y=c\lambda_y\). In particular (5) implies
\[
               \frac{M[y]_{t,q}}{c b_t(q)}\longrightarrow\lambda_y
                          \qquad\text{for every fixed y}.             \tag{7}
\]

Let \(z_j=T^j z\). The cones \(C_{z_j}\) increase to B.
We have \(\lambda_{z_j}\to\lambda\) in the dual norm.
Indeed the octave discrepancies before summing over the grid
are uniformly summable **after summing their absolute cell norms
within each octave**. At each fixed input octave, membership
eventually agrees with B everywhere. The added term at \(z_j\)
tends to zero since \(z_j\to\infty\). Thus the discrepancy sums
converge by finite truncation. This supplies the required tightness
without assuming that natural density is countably additive on
arbitrary sets.

The cone decomposition gives the exact identity
\(\lambda_y=\sum_{Tx=y}\lambda_x\), since the omitted singleton y
has zero density. For fixed r the cones of distinct y of grade r
are disjoint, since a path can be at that time grade only once.
Their finite sums of measures are bounded by \(\lambda\). For any
\(j\ge\max(0,-r)\), iterating the cone identity \(r+j\) steps at
\(z_j\) shows that one such finite sum equals \(\lambda_{z_j}\).
This proves \(\sum_{t(y)=r}\lambda_y=\lambda\), with convergence
also in total mass.

## 3. Passing through the clock and to all future dates

At \(n=t-R\) and \(t(y)=R\), a start in \(B_{t,q}\) reaches y
at that time exactly when it is in \(C_y\). Thus the individual
terms of (1) tend to zero by (7). Their sum tends to zero as
well. Keep finitely many y whose limiting measures exhaust all
but a prescribed small mass. Equation (6) controls the total
mass, and (7) controls the retained finite sum. The dual norm
of each omitted positive measure is bounded by its mass.
This proves (1) at that date. At every subsequent step the
state labels on both sides are pushed forward by T, keeping
the source correction unchanged. Summing over predecessor
labels contracts the sum of norms. This proves the asserted
uniformity. At grade \(-j\) the entry \(z_j\) alone has mass
tending to \(h_B\) as \(j\to\infty\), proving concentration.

For (2) let \(t-n\to+\infty\). In the
[exact expansion (10)](Pointwise63Profile.md#4-the-grid-estimate)
the source-error sum only involves source cells \((i,j)\)
with \(i>t-n\). Their contribution divided by \(b_t(q)\)
vanishes by the uniform truncation bound following (5).
For the initial term \(P^n M^{g,0}\), split by initial words
as in (7) of the profile. Each error \(P^n F^w\) is restricted
to the single source row \(i=t-n\), again negligible by (5).
The remaining terms are fixed translates of \(K_{\ge n}*E\).
Every fixed source cell in each shifted convolution eventually
passes the lower time cutoff since \(t-n\to\infty\), and the
kernel ratio tends to one. Applying (5) after each fixed shift
therefore yields \(c\bar g\lambda\) after division by \(b_t(q)\).
This proves (2), including the case of bounded n.

Finally \(\sum_{t(y)=r}g(y)\lambda_y\to\bar g\lambda\) as
\(r\to+\infty\). For any sequence \(r_i\to\infty\), use (1)
for each fixed \(R=r_i\) to choose \(t_i\ge i+r_i\) large enough
that the error is at most \(1/i\) at \(n=t_i-r_i\),
\(q=\lfloor t_i/2\rfloor\). Equation (2) on these chosen cells
gives the claim. Now combine (1) and (2) by subsequences to get
the uniform approximation by (3).

This is a written corollary of the profile and its transfer inputs.
No independent formal proof of the limits is claimed.
