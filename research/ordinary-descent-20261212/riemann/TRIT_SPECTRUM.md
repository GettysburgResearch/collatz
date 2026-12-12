# Local dimension and the infinite trace of the Syracuse law

**PROPOSED written theorem.** We use the trit coordinate Z,
cylinder densities \(\rho_j\), affine words and extended pointwise
trace H of [TERNARY_TRACE.md](TERNARY_TRACE.md). Metric dimension
here refers to the usual \(3\)-adic metric, with depth-j cylinders
of diameter \(3^{-j}\). Set
\[
       p_*=\log_3 2,\quad
       h(p)=-p\log_2 p-(1-p)\log_2(1-p),\qquad
       f(\delta)=\delta h(p_*/\delta)
               \quad (p_*\le\delta\le1).
\]
Use the continuous endpoint convention for h. At a unit a put
\[
        d_-(a)=\liminf_{j\to\infty}
             \frac{-\log\Pr\{Z\in a+3^j\mathbb Z_3\}}{j\log3},
\]
and write \(d(a)\) when the full limit exists.

The following identities include the exceptional sets of trit
points, with no almost-everywhere restriction.
\[
\begin{split}
 \dim_H\{a:H(a)=\infty\}&= h(p_*)=0.9499555\ldots ,\\
 \dim_H\{a:H(a)=\infty,\ d(a)=\delta\}&= f(\delta)
                                     \quad(p_*\le\delta\le1),\\
 \dim_H\{a:d_-(a)\le\delta\}&=f(\delta)
                                     \quad(p_*\le\delta<1).
\end{split}                                                        \tag{1}
\]
In particular at dimension one both the finite and infinite
traces occur. The finite unit trace set has full Haar measure in
the units and dimension one. Every unit satisfies
\(p_*\le d_-(a)\le\limsup_j(-\log\Pr\{Z\in a+3^j\mathbb Z_3\})/
(j\log3)\le1\). The same dimensions hold inside any fixed
nonempty unit cylinder by the prefix construction below, or by
prefixing deterministic legal words into that cylinder.

We use the usual Hausdorff covering criterion and its elementary
measure lower bound. For related average properties of the same
law see [Leen, ternary Syracuse laws](https://rstation.ai/problems/collatz/papers/9)
and [Valbuena, cylinder energy](https://github.com/x1xhlol/collatz-two-coordinate-obstruction#syracuse-integrability-and-cylinder-energy).
The infinite-trace upper bound below uses the strict-cone theorem
for slopes arbitrarily close to \(p_*\) from below. The exponential
growth bounds rely primarily on the finite affine geometry.

## 1. A maximum over legal prefixes

For a unit a let
\[
 M_j(a)=\max\{A_w:w\ {\rm legal\ at}\ a,\ \#1(w)\le j\}.
\]
Include the empty word. Final zeros can be dropped, and words with
\(2^{|w|}>3^j\) cannot improve the maximum. The useful elementary
estimate is
\[
        c M_j(a)\le \rho_j(a)\le C(1+j)^2 M_j(a).                    \tag{2}
\]
For the lower bound take a maximizing nonempty word without final
zeros and remove its final 1. The shorter word v has weight
\((2/3)M_j(a)\) and residual state \(a_v\) a unit, since it
admits the next 1. The uniform atom lower bound in §1 of the
trace note shows that all the continuations to the j-th 1
contribute at least \(c A_v\). Use the same lower bound directly
if the empty word maximizes.

For the upper bound consider words stopped at the j-th 1 with
fixed length t. Their intercepts lie in \([0,j M_j(a)/2]\).
For legal words at the same point, with these t and j, different
intercepts are separated by at least \(A=3^j/2^t\). Indeed
\(2^t\beta\) is an ordinary integer and the difference of the
two numerators is divisible by \(3^j\). Equal intercepts cannot
occur for different words of the given length and grade. For
example, at a positive representative of their common cylinder
their inverse sources would agree, contradicting the unique
forward itinerary. Thus the total weight at length t is at most
\(A+j M_j(a)/2\) whenever a word occurs. Sum over \(t\le C_0 j\).
For larger lengths use the unconditional fair waiting-time bound
\(3^j\Pr(G_1+\cdots+G_j>C_0 j)=O(e^{-cj})\), choosing \(C_0\)
large via an exponential moment of G. This gives (2).

Since \(M_j\le(3/2)^j\), the asserted range of possible dimensions
follows. Moreover on any unit
\[
 d_-(a)=1-\limsup_j\frac{\log M_j(a)}{j\log3}.                        \tag{3}
\]

## 2. Upper bounds

Suppose \(d_-(a)\le\delta<1\). For every \(\delta'\) with
\(\delta<\delta'<1\), (3) supplies infinitely many j admitting
a legal prefix with d ones and
\[
      A_w>3^{(1-\delta')j}\ge3^{(1-\delta')d}.
\]
The d tend to infinity and \(|w|<\delta' d/p_*\).
Each such word determines one cylinder of depth d. The number of
words is at most
\[
   \sum_{t\le \delta' d/p_*}\binom td
        \le C(d+1)\,3^{d f(\delta')}.                              \tag{4}
\]
Indeed use monotonicity in t, followed by the binary entropy
bound; \(t h(d/t)\) is increasing in t for \(t\ge d\).
The limsup cover and \(\delta'\downarrow\delta\) give the last
upper bound of (1).

For infinite H, allow an arbitrary rational slope \(p\) in
\([22/35,p_*)\), writing \(p=m/n\). In the first two sections of
the trace note replace \(22t-35j\) by \(mt-nj\). The strict
input still has bounded row and column masses. To check this
directly, its inverse cells have \(A_w<e^{-\gamma_p t}\),
\(\gamma_p=\log2-p\log3>0\), and intercepts bounded in terms
of p. Choose a positive integer representative for the target
larger than twice the intercept bound, agreeing with all the
needed trits. Every source is in an interval of length
\(O_p(1/A_w)\), at least half the representative divided by
\(A_w\). The small-score estimate uses an initial length
\(r=\lfloor\epsilon t\rfloor\) with
\(0<\epsilon\log2<\gamma_p/4\). For \(0<mt-nj\le\epsilon' t\)
each such source has odd count \(>(mr-\epsilon' t)/n>.55r\)
for \(\epsilon'\) sufficiently small. This gives the exponential
unsigned bound exactly as in §2 of the record note. For larger
scores, use the true pair at
\(\lfloor\epsilon't/(2m)\rfloor\) as there. These estimates
prove (3) of the trace note for this slope, hence uniform
boundedness of the strict column masses.

The last-minimum cut (8) in the trace note now shows that an
unbounded sequence of cylinder densities requires legal
last-minimum words of unbounded grades d with \(|w|\le d/p\).
The bound (4) applies with \(\delta'=p_*/p>1\), using the same
expression \(\delta'h(p_*/\delta')\). Let \(p\uparrow p_*\)
to obtain \(h(p_*)\). This covers even infinite traces with
subexponential growth.

## 3. A family of sharp lower bounds

Fix \(p_*<\delta\le1\). Use successive blocks indexed by
integers \(i\ge i_0\) with
\[
           d_i=i,\qquad t_i=\lfloor\delta i/p_*\rfloor-1 .
\]
Choose \(i_0\) so \(t_i\ge d_i\). The weight
\(A_i=3^{d_i}2^{-t_i}\) satisfies
\[
                   2\cdot3^{(1-\delta)d_i}
             \le A_i<4\cdot3^{(1-\delta)d_i}.                      \tag{5}
\]
Among the \(\binom{t_i}{d_i}\) words with those counts at least
a fraction \(1/t_i\) have **all** prefix multipliers at most
\(A_i\). To see this, reverse the word and rotate its log
increments to start after a minimum partial sum. All partial sums
in this rotation are nonnegative since the total is positive.
Reversing back, each suffix product is at least one. The good
word is a rotation of the original, so at most \(t_i\) words
can be charged to it. In particular such a word ends in 1.

Its intercept lies between 0 and \(d_i A_i/2\). The spacing
argument of §1 now shows that at most \(1+d_i/2\) of these words
give the same trit cylinder. Retain one per distinct cylinder.
The number \(N_i\) retained satisfies
\[
 \log_3 N_i\ge
  \log_3\binom{t_i}{d_i}-O(\log i)=d_i f(\delta)+o(d_i),            \tag{6}
\]
using the elementary factorial asymptotic. Each finite
concatenation of retained blocks gives a trit cylinder. The
children are disjoint because \(F_w\) carries trit cylinders
to trit cylinders with depth increased by \(\#1(w)\).

Use the probability measure obtained by choosing uniformly and
independently at every block. At level k the depth is
\(D_k=\sum_{i=i_0}^k d_i\), and the mass of each selected
cylinder is \(1/\prod_{i=i_0}^k N_i\). Since
\(d_{k+1}=o(D_k)\), at every intermediate depth j the measure
of any cylinder is at most
\(3^{-j(f(\delta)-o(1))}\), uniformly as j tends to infinity.
Thus no set of dimension strictly less than \(f(\delta)\)
has positive measure for this construction.

Every resulting point satisfies \(\rho_{D_k}\ge\prod_{i=i_0}^k A_i\)
by the selected prefix alone, with legality at every full block.
In particular the trace is infinite even at \(\delta=1\), by
(5) and pointwise convergence. Monotonicity of \(M_j\) and (2)
show at all intermediate depths that the **upper** local dimension
is at most \(\delta\). By §2 each set
\(\{d_-\le \delta-1/n\}\) has strictly smaller dimension than
\(f(\delta)\), or is empty, since f is strictly increasing.
Removing the countable union leaves a full-measure subset for the
construction, of dimension at least \(f(\delta)\), with
\(d(a)=\delta\). This proves the lower bounds simultaneously.

At \(\delta=p_*\) the all-one code has \(a=-1\) and
\(M_j=(3/2)^j\), proving the zero-dimensional endpoint is
nonempty. To localize the constructions inside any unit cylinder,
fix a finite word whose image trit cylinder lies inside the given
one. Such words exist by successive legal inverse steps with
bounded gaps, keeping trit units. Prefix that word to each
construction. It adds a bounded depth and a fixed positive
weight. The lower dimension estimate and the growth lower bounds
therefore persist, and the same exclusion of smaller dimensions
applies. At the endpoint use the prefixed all-one code.

## Arithmetic scope

By §5 of the trace note no positive integer is in the infinite
set, despite its dimension. An upper bound on the size of the
exceptional set cannot by itself control how closely positive
integers can approach its high-density cylinders. Formula (2)
describes the exponential rate without resolving that arithmetic
question.
