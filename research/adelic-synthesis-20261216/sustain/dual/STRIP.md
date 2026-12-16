# How many prescribed displacements can fail the digit test?

**PROPOSED.** The counting estimates here are elementary and
unconditional. Only their application to trajectory statistics
uses [Deterministic](../renewal/DETERMINISTIC.md) and its inputs.
An ample supply of failures of the **test** need not give even
one failure of the predicted meeting law.

## 1. The count at one precision

Write $\alpha=\log_2 3,\ \kappa=1-\alpha/2$, fix $K,\eta>0$
and let $R\to\infty$. Let M and N be positive integers of
order R with $\kappa N\le M$. Use the top octave
$2^M\le D<2^{M+1}$. For $0\le t<N$ and nonnegative integer p
within $K\sqrt R$ of $t/2$, mark the cell $(t,p)$ if
$$
                  \|D3^p/2^t\|\le2^{-\eta\sqrt R},              \tag{1}
$$
using distance to the nearest integer. Write $P(D)$ for the
proportion of marked cells in this strip. For $0<\rho<1$,
$$
 \boxed{\quad
       \log_2\#\{D:P(D)\ge\rho\}
          \ \le\ M-\rho\kappa N+O_{K,\eta}(\sqrt R\log R).
       \quad}                                                   \tag{2}
$$
The implicit constants also allow the fixed comparisons of M
and N with R. Use $\log 0=-\infty$. One may take the union over
all M and N in fixed linear ranges at a cost of $O(\log R)$
in the log count. The same proof works for negative D by symmetry.

Conversely, for $0<\rho<\kappa$,
$$
 \boxed{\quad
        \log_2\#\{D\text{ odd}:P(D)\ge\rho\}
                              \ \ge\ M-\rho N-o(R).
       \quad}                                                   \tag{3}
$$
The bounds have different constants in front of the loss.
The construction for (3) puts the marks at positive fractions
of the full time scale. It does not use a long initial string
of zero bits.

## 2. Selecting disjoint real scales

The total number of cells is $2K\sqrt R\,N+O_K(N+R)$.
By pigeonholing $k=p-\lfloor t/2\rfloor$ among
$2K\sqrt R+O(1)$ possibilities, at least $\rho N-O_K(\sqrt R)$
dates are marked on a single diagonal. Along this diagonal put
$$
      b_t=t-\alpha p=\kappa t-\alpha k+e_t,\qquad
           0\le e_t\le\alpha/2,\qquad L=\lfloor\eta\sqrt R\rfloor .
$$
Discard dates with $b_t<L+2$ or $b_t>M-1$, losing $O_{K,\eta}(\sqrt R)$.
Select the earliest remaining marked date, discard it and the
following $\lceil(L+4)/\kappa\rceil-1$ dates, and continue.
On selected dates the integer intervals
$$
      [\,\lceil b_t-L\rceil,\ \lfloor b_t\rfloor\,)
$$
are disjoint in $[0,M]$. Their lengths sum to at least
$\rho\kappa N-O_{K,\eta}(\sqrt R)$. This follows by dividing
the available number of marks by the maximum dates discarded
at one selection and multiplying by $L-2$.

Descend the dyadic subdivisions of $[2^M,2^{M+1})$.
At a selected upper scale $\lfloor b_t\rfloor$ a parent of
that log length meets at most three of the intervals allowed
by (1). Their centers are spaced by $2^{b_t}$ and their radii
are at most $2^{b_t-L}$. Each meets at most four children of
log length $\lceil b_t-L\rceil$. Thus one loses at least
the selected length minus a constant in the log count.
This charges only disjoint scales. There are $O(\sqrt R)$
choices of k and at most $O_{K,\eta}(\sqrt R)$ selected dates,
each recorded with $O(\log R)$ bits. Taking the union gives (2).
It is important to charge the scales in the ordinary D variable,
where the slope is $\kappa$, even though the digit positions in
(1) move at speed one.

## 3. Odd displacements with deliberately placed marks

Choose $\rho<\rho'<\kappa$. Use $J=\lfloor R^{1/4}\rfloor$,
$W=\lfloor N/J\rfloor$ and $h=\lceil\rho'W\rceil$.
For each $j=1,\ldots,J-1$ impose marks at **all** the cells with
$t_j=jW\le t<t_j+h$. Put
$p_j=\lfloor t_j/2-K\sqrt R\rfloor$ and $b_j=t_j-\alpha p_j$.
The $p_j$ are positive for large R. A sufficient condition is
$$
         |D-2^{b_j+h}u_j|\le 2^{b_j-C\sqrt R},
                  \qquad u_j\in\mathbb Z,                     \tag{4}
$$
where $C>\eta+2\alpha K+4$ is fixed. Indeed the center times
$3^p/2^t$ is an integer since $p\ge p_j$ and $t\le t_j+h$.
The exponent of the error after that multiplication is at most
$-C\sqrt R-\kappa(t-t_j)+2\alpha K\sqrt R+\alpha$.
This proves the markings. Their overall proportion is at least
$\rho'-o(1)$.

The log spacing $b_j+h$ is smaller than $b_{j+1}-C\sqrt R$
by $\gg_{\rho'} W$, and the last spacing has the same margin
below M. The first radius has log $\gg W$. Select intervals (4)
in descending order of j, always keeping complete intervals
inside the preceding one. In a parent of length V there are
at least $V 2^{-b_j-h}/2$ choices for all large R. The final
intervals each have at least a constant times their length
in odd integers. Multiplying these counts gives log count
at least
$$
           M-(J-1)(h+C\sqrt R+O(1))
                   \ge M-\rho'N-o(R).
$$
Let $\rho'$ decrease to $\rho$. A fixed congruence class modulo
any fixed integer in place of odd D gives the same lower bound.

## 4. Consequence for ordinary trajectories

In [Deterministic (A)](../renewal/DETERMINISTIC.md) take a
fixed octave with $M/R$ bounded above and bounded away from zero,
and $N=(\min(M,R)-\epsilon R)/\kappa+O(1)$ for fixed
$\epsilon>0$. If this last expression is not positive of order
R on a subsequence with $N/R\to0$ or with an empty strip, the
total number of cells is already $o(R^{3/2})$. Otherwise round
N to include the required range of dates. The fixed margin
ensures $\kappa N\le M$.

In particular, let the shifts in this octave have any probability
law with maximum atom at most $2^{-M+o(R)}$. For fixed positive
test parameters and any fixed positive proportion, (2) bounds
the probability of exceeding that proportion by $2^{-cR}$
for some $c>0$. A countable choice of rational parameters and
monotonicity give (A) almost surely along integer R by the first
Borel–Cantelli lemma. Independence among the choices is unnecessary.
The same argument applies when the Shannon entropy is $M-o(R)$
to give **convergence in probability** of the marked proportions:
if an event of size at most $2^{M-cR}$ has mass w, the entropy
is at most $1+M-cRw$. Every subsequence has a further subsequence
on which (A) holds almost surely by diagonal extraction.
Thus the conditional meeting and label predictions apply in
probability to those shifts whenever the remaining parameters
meet the assumptions there. This conclusion is for the individual
conditional statistic given D, prior to averaging it over D.

For example, the law of a uniformly selected odd integer in
the octave with any prescribed $o(R)$ other digits fixed has
the maximum-atom property. In contrast, (3) gives positive-rate
families for which the test fails, even among odd D. In that
case the orbit question requires information beyond (1).
