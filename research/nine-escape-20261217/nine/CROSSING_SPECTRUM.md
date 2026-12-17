# Critical crossings on ternary Haar space and on the positive integers

**PROPOSED written results.** Consider the first strict expansion
kernel of [Minima](MINIMA.md). The Haar-space arguments below use
only the inverse-word arithmetic and elementary probability. The
results for atoms also use the ordinary path estimates in Minima.

For the usual weight, the kernel has spectral radius **less than
one** on every Haar $L^p$ with $1\le p<2$. At $p=2$ the essential
spectral radius equals one, including after arbitrary unit complex
phase twists on the branches. The whole circle of radius one
consists of approximate eigenvalues there. On the other hand,
a finite nonzero **positive-integer atomic** eigenmeasure at one
exists exactly when a positive trajectory escapes. This atomic
assertion concerns the pointwise kernel. A measure charging a
Haar null set is not a functional on Haar $L^p$ classes.

## 1. The operator

Let $\tau=\log_2 3$, and let $\mathcal W$ consist of the finite
words $w$ of positive integer gaps $g_i$ with length $d>0$ and
partial totals $S_j=g_1+\cdots+g_j$ such that
$$
                 S_i\ge\tau i\quad(1\le i<d),\qquad S_d<\tau d .
$$
Write
$$
 A=A_w=3^d2^{-S_d},\qquad B=B_w=\sum_{j\le d}3^{j-1}2^{-S_j},
 \qquad F_w z=A_w z+B_w .
$$
Then $1<A_w\le3/2$. On $\mathbb Z_3$ the image of $F_w$ is the
cylinder $U_w$ of address $B_w$ modulo $3^d$. Its Haar probability
is $3^{-d}$ and Haar measure scales by this factor under $F_w$.
For real $s$ and a choice of $|u(w)|=1$ let
$$
   L_{s,u} f(y)=
      \sum_{w\in\mathcal W:\,y\in U_w} u(w) A_w^s f(F_w^{-1}y),
                  \qquad L=L_{1,1}.                              \tag{1}
$$
At positive odd integers each inverse is the ordinary starting
point of the word read in reverse, a smaller positive odd integer.
Indeed every inverse step $v\mapsto (2^g v-1)/3$ is integral by
the congruences and preserves odd positivity. The real formula
$x=(y-B_w)/A_w$ gives $x<y$.

Define for all real $v$
$$
                      q_v=\sum_{w\in\mathcal W}3^{-d} A_w^v .
$$
The sum is finite, with an exponentially small tail in the length.
At $v=1$ its summands are the probabilities $2^{-S_d}$ for gaps
of law $2^{-g}$. Ending at length $d$ requires $S_d<\tau d$
and has exponentially small probability by negative exponential
moments since the mean is two. Also $q_1<1$. Start with one
sufficiently large gap and sum the exponential bounds for all
later downward crossings, using a small $r>0$ with
$\mathbb E\exp(r(\tau-G_1))<1$. This leaves positive probability
of no crossing. At $v=2$ the summands are $3^d4^{-S_d}$, the
word probabilities for independent gaps of law $3\cdot 4^{-g}$.
Their mean is $4/3<\tau$, so the first crossing occurs almost
surely. Thus
$$
                       q_0<q_1<q_2=1 .
$$
The bounded range $1<A_w\le3/2$ gives the claimed tails at
all parameters and strict monotonicity.

## 2. Exact norm growth on Haar space

For $1\le p<\infty$ put $r=q_{ps}^{1/p}$. With norms on
$L^p(\mathbb Z_3)$ and essential norm given by distance to
the compact operators,
$$
 \boxed{\displaystyle
      r^m\le \|L_{s,u}^m\|_{\rm ess}\le \|L_{s,u}^m\|
            \ll_{p,s} (1+m)^{3(1-1/p)} r^m .}                  \tag{2}
$$
In particular the ordinary and essential spectral radii both
equal $r$, by the spectral radius formula, also in the quotient
by the compact operators. There is no strict loss at $ps=2$.

The branch words of the $m$th power are the concatenations of
$m$ first-crossing words. Their splitting is unique, by greedily
taking the first crossing from each new origin. The affine maps
compose by gap concatenation, so $A$ is the product of block
multipliers. At any prefix before the end the running multiplier
is strictly smaller than the final $A$. Thus for total length
$d$ the full intercept lies in $[0,dA/3]$. At a fixed total
$S_d=t$, distinct words have distinct integer numerators
$2^t B_w$. Cancel common terms starting from the least binary
place, using the fact that the coefficient of each occupied
place is odd. If two words give the same address modulo $3^d$,
their intercepts therefore differ by at least $A$. Hence at
each $y$ there are at most $1+d/3$ terms at that total, and
$O(d^2)$ terms over all totals since $t<\tau d$.

For concatenations of total length $d$ let
$$
         a_{m,d}=\sum_{\rm words} A^{ps}3^{-d},\qquad
                        \sum_d a_{m,d}=r^{pm}.
$$
By the overlap bound, the operator summed at this one length
has norm at most
$$
                    C_p d^{2(1-1/p)} a_{m,d}^{1/p}.
$$
Indeed raise to power $p$ pointwise by Hölder, then use Haar
scaling separately for each word. The normalized $a_{m,d}/r^{pm}$
give the law of a sum of $m$ independent lengths with a fixed
exponential moment. For $d\le C m$, sum the norm bound by
Hölder at cost $O_{p,s}(m^{3(1-1/p)}r^m)$. For $d>Cm$ the
normalized coefficients are $O(e^{-cd})$ by the exponential
moment on taking $C$ large. This proves the upper bound in (2).
It also justifies the word expansions by norm convergence,
first for one step and then by products or absolute domination.

Here is a lower bound that also works in the presence of the
phases. Truncate to a finite list of words in the $m$th power.
The affine maps on the list are distinct. Their slopes determine
$d,t$ and the numerators then identify the words. Choose a
point in $\mathbb Z_3$ where all their images differ, possible
since every pair excludes at most one point. A sufficiently
small cylinder $V$ about it has disjoint images. On every
function supported in $V$, the truncated operator has norm
ratio exactly
$$
                    \left(\sum_{\rm list} A^{ps}3^{-d}\right)^{1/p}.
$$
This lower bound persists for its essential norm. Multiply a
normalized indicator of $V$ by the characters
$e((y\bmod3^k)/3^k)$ as $k\to\infty$, with $e(t)=\exp(2\pi i t)$.
These functions are weakly null even at $p=1$, by approximation
of integrable test functions by locally constant functions in
$L^1$. Every compact operator takes this sequence to zero in
norm. Finally let the truncation grow using the norm convergence
already proved. This gives (2).

## 3. The spectral circle and the exceptional set

Every point of $|\lambda|=r$ is an approximate eigenvalue.
To see this, first keep a finite nonempty list of one-step
words, writing $T$ for the resulting operator and $r_0$ for
the truncated value of $r$. For any fixed $M$ use the cylinder
construction of §2 on **all** concatenations through $M$
steps, including the empty word. The maps remain distinct by
unique splitting. For a unit vector $f$ on this cylinder,
$T^j f$ for $0\le j\le M$ have disjoint supports and norms
$r_0^j$. For $|\lambda_0|=r_0$ set
$$
                   g=\sum_{j=0}^{M-1}\lambda_0^{-j}T^j f .
$$
Its norm equals $M^{1/p}$. Cancellation leaves just the two
end terms in $(T-\lambda_0)g$, of combined norm
$2^{1/p}r_0$. Let $M$ and the truncation size grow, taking
$\lambda_0$ in the direction of $\lambda$. This proves the
assertion.

There are **no** nonzero eigenvalues on these Haar spaces.
For each $m$, the range of the $m$th power is supported on
the union $E_m$ of the cylinders of $m$-fold concatenations.
The Haar measure of that union is at most $q_0^m$, so a
nonzero-eigenvalue eigenfunction would be supported on a null
set. This conclusion is compatible with the approximate
eigenvectors just constructed.

In fact $\bigcap_m E_m$ has zero Hausdorff measure at exponent
$H=h_2(\rho)$ with $\rho=1/\tau$, using the $3$-adic metric.
For one crossing word,
$$
  3^{-Hd}=\rho^d(1-\rho)^{(\tau-1)d}
               <\rho^d(1-\rho)^{S_d-d}.
$$
The right sides are probabilities of disjoint first crossings
for a geometric law of success parameter $\rho$. Thus
$\sum_{w\in\mathcal W}3^{-Hd}<1$. The cylinder covers for
$m$ concatenations have $H$-cost at most the $m$th power of
this sum and diameter at most $3^{-m}$. For comparison, the
unrestricted ternary law and its critical moment at two are
studied in [Weaver][weaver]. Equation (2) concerns the
first-crossing operator itself.

## 4. All positive-integer atomic eigenmeasures

This section uses the pointwise action dual to (1). Precisely,
for a finite complex measure $\mu$ on the positive odd integers
require
$$
    \sum_{y\ {\rm odd}}|\mu(y)|
                \sum_{w:\, y\in U_w} A_w^s <\infty .             \tag{3}
$$
Write $L_{s,u}^*\mu$ for the measure satisfying
$\int f\,dL_{s,u}^*\mu=\int L_{s,u} f\,d\mu$ for bounded test
functions. We use this bilinear convention for complex measures.

Use the escaping components $C$, corrected heights $\xi(x)$,
critical records $\mathcal R_C$ and successor $\psi$ of
[Minima](MINIMA.md). The record rays in a fixed component all
merge, since the ordinary paths merge and are thereafter the
same sequence of odd states. Every escaping path has infinitely
many records by taking the minimum on each successive tail.
Fix one reference record per component. On $\mathcal R_C$
take integer labels $k(x)$ with $k(\psi x)=k(x)+1$, zero at
the reference. These exist by using the relative number of
record steps to a common state. Also take phases $|v(x)|=1$
with
$$
                v(x)=u(w_x)v(\psi x)
$$
where $w_x$ is the inverse word from $\psi x$ to $x$. Set
$v=1$ at the reference and propagate along the merged paths.
No ambiguity occurs since the records increase strictly.

For every $\lambda\ne0$ all solutions of
$L_{s,u}^*\mu=\lambda\mu$ under (3) are exactly
$$
     \boxed{\displaystyle
     \mu(x)=c_C\,\lambda^{k(x)}v(x)\xi(x)^{-s}
                  \quad(x\in\mathcal R_C),}                      \tag{4}
$$
zero off the record sets. The complex coefficients $c_C$ may
be chosen arbitrarily subject to finiteness of total variation
in (4). If $s>0.9408$ and $|\lambda|=1$ each single-component
choice is finite by [Minima §1](MINIMA.md), since
$\xi(x)\ge x$ and there are $O(X^{0.9408})$ records in
$[X,2X)$.

Indeed, from any atom with nonzero mass there must be some
larger atom with nonzero mass giving a transition to it. This
uses (3) and the eigenvalue equation, and allows iteration to
an infinite increasing path. Each edge is a genuine forward
odd segment, hence the orbit escapes since its states include
an unbounded subsequence. Along the edge from $x$ to $y$ the
corrected height increases strictly. Every intervening odd
state has corrected height greater than that at $y$ by the
proper-prefix inequalities of the inverse word. Concatenate
the infinitely many edges. This proves that $x$ is a critical
record and $y=\psi x$. In particular among atoms in the support
only this one successor is possible. The equation reduces to
$$
    \lambda\mu(x)=u(w_x)\left(\frac{\xi(\psi x)}{\xi(x)}\right)^s
                                                          \mu(\psi x).
$$
All predecessors of a critical record under (1) are again
critical records, by Minima §4. Thus the displayed equation
holds on each whole record set, allowing zero coefficients,
and merging proves (4). Conversely a finite variation choice
in (4) satisfies (3), since the left side of (3) now equals
$|\lambda|\sum_x|\mu(x)|$ by that same single-successor
identity. This proves the characterization.

In particular for $s=1,u=1,\lambda=1$ the nonnegative solutions
are sums of the measures
$\sum_{x\in\mathcal R_C}\xi(x)^{-1}\delta_x$ with nonnegative
coefficients. A nonzero one exists if and only if there is
escape. Even when the Haar-space spectral radius is strictly
less than one, excluding the pointwise atomic solutions still
requires a separate argument.

## 5. A uniform bound on the atomic tails in cylinders

For any $k\ge0$, any one class $b\bmod3^k$, and $D\ge1$,
$$
      \sum_C\sum_{\substack{x\in\mathcal R_C,\ x\equiv b\ (3^k)\\
                                      x\ge D3^k}}
                 \frac1{\xi(x)} \ll 3^{-k}D^{H-1}.               \tag{5}
$$
This estimate uses only the elementary parity bijection.
On the octave $2^j3^k\le x<2^{j+1}3^k$ with this class,
write $x=b+3^k t$. The $2^j$ consecutive choices of $t$ run
through all starting residues modulo $2^j$. Every record has
at least $\lfloor\rho j\rfloor$ ones in its first $j$ bits.
Thus $O(2^{Hj})$ choices qualify by the binomial entropy
bound. Divide by $2^j3^k$ and sum the octaves.

For example, with the coefficients in (4) bounded by one at
$s=1$, $|\lambda|=1$, the rescaled mass $3^k\mu(b\bmod3^k)$
is its contribution from the least positive representative
plus $O(1)$, interpreting the representative's contribution
as zero if it is absent. The estimate permits an arbitrarily
large spike from that representative. It does not rule out
such eigenmeasures.

[check_crossing_spectrum.py](check_crossing_spectrum.py) checks
first-crossing sums, unique cutting, finite disjoint-image tests
and the support and overlap bounds. Infinite-time and operator
norm statements are written proofs.

[weaver]: https://rstation.ai/problems/collatz/papers/146/v1
