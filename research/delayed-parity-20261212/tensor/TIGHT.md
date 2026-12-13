# Fixed-width parity tubes up to the inverse entropy threshold

**PROPOSED written theorem.** Use the entropy hypothesis of
[INPUTS §1](INPUTS.md) for the upper bounds and
[PR 230, SUPPLIED (4)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md)
with its research hypotheses for the uniform lower bounds.
The argument extends [TUBES](TUBES.md) to a wider slope
range in an **iterated limit**. For every finite tube
width there is a quantitative loss. We also prove that
the local Bernoulli law is necessary to recover the full
exponent as the width increases.

## 1. Exact grades at fixed terminals

Use the positive shortcut $T(x)=(3^b x+b)/2$,
$b=x\bmod2$. Let $q_j$ count its odd departures.
Set $\gamma=\log_2 3$, $G(v)=H_2(v)-\gamma v$
using binary entropy, and let $\theta_*$ be the
positive root of G, about $.60909$. Thus
$\theta_*<1/\gamma$. Take any measurable profile p
with
$$
       0<a\le p(t)\le b<\theta_* \qquad(0\le t\le1).
$$
Put
$$
 Q(t)=\int_0^t p,\quad k=\lfloor nQ(1)\rfloor,\quad
                      I=\int_0^1 G(p(t))\,dt .
$$
For each positive integer z prime to three let
$M_{n,z}(C)$ count positive starts with
$$
   T^n x=z,\quad q_n(x)=k,\qquad
     |q_j(x)-nQ(j/n)|\le C\quad(0\le j\le n).
$$
For $z=1$ one may optionally require **first hit**
at n. In that case all starts are at most $2^{n-\gamma k}$
as in TUBES. Use $\log_2 0=-\infty$. For fixed $C\ge1$
we claim the strict loss
$$
     \limsup_{n\to\infty}\ \sup_z\,\frac{\log_2 M_{n,z}(C)}n
                      \le I-\frac{c(a,b)}{(1+C)^2}              \tag{1}
$$
with $c(a,b)>0$. The upper bound also holds omitting
the exact grade. On increasing the width we have
$$
 \boxed{\displaystyle
  \lim_{C\to\infty}\liminf_{n\to\infty}
                  \inf_z\,\frac{\log_2 M_{n,z}(C)}n
  =\lim_{C\to\infty}\limsup_{n\to\infty}
                  \sup_z\,\frac{\log_2 M_{n,z}(C)}n=I .}          \tag{2}
$$
Thus there exist sufficiently slowly diverging tube
widths giving this rate. We do not deduce (2) along
arbitrary diverging sublinear widths in the enlarged
slope range.

For any fixed nonempty binary pattern w of length d
with j ones and any $\epsilon>0$, consider paths
having **some** subinterval $[r,t]\subseteq[0,1]$
where the count of overlapping occurrences entirely
inside the steps between $\lfloor rn\rfloor$ and
$\lfloor tn\rfloor$ differs from
$$
         n\int_r^t p(v)^j(1-p(v))^{d-j}\,dv                     \tag{3}
$$
by at least $\epsilon n$. For the count of those
paths the right side of (1) can be replaced by
$I-c'(a,b,w,\epsilon)$ for some $c'>0$ **independent
of C**, still taking the limit in n first.

## 2. A gap at a specified fraction of the clock

Use any sequence of nonempty families in the upper
bound, choosing a uniform word in each. We can fix
the actual final grade k to be within C of $nQ(1)$
if it was left free, losing $o(n)$ bits in the log
count. Each length-n parity word and terminal z
determine at most one start. Read the word as
initial zeros followed by k gaps, each a one and
then all following zeros before the next one or
the end. Write their lengths in forward order as
$g_1,\ldots,g_k$. The sum and n give the initial
zeros. Thus the Shannon entropy of the gaps equals
the log count.

Let $t_i$ be the date of the start of gap $i+1$ for
$0\le i<k$, with $t_k=n$. The grade then equals i.
Set $P=Q(1)$, let $B:[0,P]\to[0,1]$ be the inverse of
Q and $D=B'$ almost everywhere. We have
$$
  D(u)=1/p(B(u))\quad\text{almost everywhere},\qquad
     |t_i-nB(i/n)|\le C/a.                                      \tag{4}
$$
For a possible $i/n>P$ extend B constantly there.
This follows from the lower slope bound a, which
also makes B Lipschitz. In particular every gap and
the initial run are bounded by $(2C+1)/a$.

Choose a uniform gap index $i+1$ and mark it with a
uniform point $u\in[i/n,(i+1)/n]$. View the gap word
around that index using cyclic extension. Along a
subsequence its joint law with u has a limit
$$
                           P^{-1}\,du\,\nu_u
                          \quad(0<u<P).
$$
Here $\nu_u$ is a law on doubly infinite gap words
with first displayed gap denoted $g_1$. This follows
by compactness at fixed C and disintegration. Almost
every $\nu_u$ is stationary because shifting the gap
index by one moves its mark only $1/n$, except for
a boundary fraction tending to zero.

For every fixed positive integer m, almost surely
under this limiting law,
$$
             |g_1+\cdots+g_m-mD(u)|\le 2C/a .                    \tag{5}
$$
Indeed away from the vanishing boundary region the
sum differs by at most $2C/a$ from
$n(B((i+m)/n)-B(i/n))$. The latter converges to
$mD(u)$ in mean over the marked index. For continuous
D this is immediate. Approximating D in $L^1$ by a
continuous function gives the general case, since the
averaging windows have overlap at most m. For passage
to the joint limit one can likewise approximate $D(u)$
in the positive part of the excess in (5) by continuous
functions, using the uniform bound on the mark density.
These arguments hold simultaneously for all m in the
limit. In particular almost every ergodic component of
$\nu_u$ has mean **exactly** $D(u)$ by the ergodic
theorem. Fixing the width before taking this limit
prevents a mixture of distinct component slopes.

## 3. Conditional entropy at the marked gaps

For a finite sequence $W_m$ of m gaps let $Y_m$
be its trit output as in [INPUTS §1](INPUTS.md),
reading the gaps in **reverse** order. The terminal
of the m gaps determines $Y_m$ by reduction modulo
$3^m$. This is the composition of the odd gap maps
$X\mapsto(3X+1)/2^g$.

For fixed m use disjoint groups of m gaps, encoding
from last to first with z known. At each group its
terminal follows from the later gaps, so the chain
rule bounds the cost by $H(W_m\mid Y_m)$ at that
group. Average over all m offsets, dropping partial
groups at the ends for $O_{C,m}(1)$ bits. Each full
window occurs once over the offsets. Group the
windows into any fixed finite interval partition
of their marks. This can include fractional weights
from the uniform mark within a cell of length $1/n$.
By concavity of conditional entropy the sum of
costs in each part is bounded using its mixed
window law. Boundary windows from the cyclic
extension have vanishing proportion.

Pass to the marked limit, dividing by n. All window
alphabets are finite at fixed m and C. Refining
the partition gives the bound
$$
       \limsup\frac1n\log_2\#\{\text{family}\}
                  \le \frac1m\int_0^P
                        H_{\nu_u}(W_m\mid Y_m)\,du .             \tag{6}
$$
Here and in this extraction the limsup is along
the chosen subsequence. One can start with a
subsequence attaining the desired limsup. For the
refinement use differentiation of the finitely many
window probabilities and bounded convergence.

Let m tend to infinity using [INPUTS (1)](INPUTS.md)
on the reversed stationary laws. Reversal preserves
component entropies. If $\Pi_u$ is the ergodic
decomposition and $h_\xi$ the entropy rate of
component $\xi$, the right bound becomes
$$
              \int_0^P\int (h_\xi-\gamma)_+
                                      \,d\Pi_u(\xi)\,du .         \tag{7}
$$
The integrals may equivalently be taken by decomposing
the joint stationary law with u held fixed under shifts,
since u is invariant. By the geometric entropy bound
at mean $D(u)$,
$$
            h_\xi\le h_*(u)=D(u)H_2(1/D(u)).
$$
Here $h_*(u)-\gamma$ is uniformly positive by
$b<\theta_*$ and $a>0$. Integrating this difference
gives I by the change of variables $u=Q(t)$.

## 4. Quantitative loss for finite width

At fixed u compare the m-gap marginal of a component
to m independent geometric gaps with parameter
$v=1/D(u)\in[a,b]$. Write $\mathcal D_m$ for the
relative entropy in bits in that order. Because the
means match,
$$
  \mathcal D_m=mh_*(u)-H_\xi(W_m)\le m(h_*(u)-h_\xi).
$$
The independent geometric sum puts at most
$C_{a,b}/\sqrt m$ probability on any individual
integer. Indeed the squared modulus of the
characteristic function at angle t is
$$
               \frac{v^2}{v^2+2(1-v)(1-\cos t)} .
$$
On $[-\pi,\pi]$ this is bounded by $\exp(-c t^2)$
for some uniform $c>0$. Fourier inversion gives
the estimate.

Take $m=\lceil K(1+C)^2\rceil$ with K sufficiently
large in terms of a,b. The interval in (5) has
probability at most $1/2$ for the independent
geometric sum. Since (5) holds with certainty in
almost every component, $\mathcal D_m\ge1$ by
the log-sum inequality. Thus $h_*(u)-h_\xi\ge1/m$.
Since $h_*(u)-\gamma$ is bounded below by a positive
constant, (7) saves at least $c(a,b)/(1+C)^2$
after integration. This proves (1).

## 5. Uniform pattern deficit

Write
$$
       \delta_\xi=h_*(u)-\gamma-(h_\xi-\gamma)_+
                 =\min\{h_*(u)-h_\xi,\ h_*(u)-\gamma\}.
$$
For a sequence of d forward gaps define $F_w$ to
be the number of occurrences beginning in the first
gap in their concatenation. It is determined by
these gaps and is at most $g_1$. At the independent
geometric law of parameter $v=1/D(u)$,
$$
                   \mathbb E F_w
                       = D(u)v^j(1-v)^{d-j}.                     \tag{8}
$$
Indeed the stationary concatenation, weighting a
gap by its length and then choosing a uniform
letter within it, is Bernoulli. This follows by the
memoryless property or [PRESSURE §4](../renewal/PRESSURE.md).

For any desired accuracy $\rho>0$, there exists
$\delta>0$ depending only on $a,b,d,\rho$ such that
if $\delta_\xi\le\delta$, the expectation of $F_w$
in that component differs from (8) by at most $\rho$.
Take $\delta$ smaller than the lower bound on
$h_*-\gamma$. The relative entropy bound in §4
at $m=d$ gives total variation $O(\sqrt{d\delta})$
from the product law by Pinsker. To remove the
unbounded factor $g_1$, compare $\min(F_w,K)$ first.
The cost of removing truncation is at most
$\mathbb E(g_1-K)_+$. This is
$D(u)-\mathbb E\min(g_1,K)$, differing from the
geometric value by at most K times the total
variation. The geometric tail tends to zero
uniformly. Choose K and then $\delta$. On the
remaining components the absolute difference is
at most $2/a$.

Now fix the two witnessing integer dates and sign
for a family violating (3), losing $O(\log n)$
bits. The endpoints can be rounded with $O(1)$
change in (3). Pass to limits r,t of the rescaled
dates. The expected physical count divided by n
converges to
$$
              \int_{Q(r)}^{Q(t)}\mathbb E_{\nu_u} F_w\,du .
$$
Indeed the tube and fixed gap bound make the end
effects negligible, and $F_w$ is a bounded cylinder
function at each fixed C. Formula (8) would give
exactly the prescribed integral after rescaling.
Consequently the difference of the last integral
from its geometric counterpart is at least
$\epsilon$. Taking $\rho<\epsilon/2$ requires
positive measure bounded below independently of C
on components with $\delta_\xi>\delta$. By (7)
this proves the claimed uniform pattern deficit.

## 6. Attainment as C increases

Fix an arbitrarily small positive error in the rate.
Take a large fixed m. Partition n dates into blocks
of lengths between m and $2m$, prescribing the floor
of $nQ(t)$ at each block endpoint $nt$. Each block
of length l has a grade j with fraction in a fixed
compact subinterval of $(0,\theta_*)$, using
$a>0$ and $b<\theta_*$. At every positive terminal
prime to three the supply in SUPPLIED (4) gives at
least
$$
                         2^{lG(j/l)-o(l)}
$$
inverse gap words of j gaps of total l, with unit
starts. This is its exponent in bits per physical
step. Even integer terminals prime to three are
allowed, since inverse gaps $(2^e z-1)/3$ are
positive odd integers whenever legal, and legality
includes the resulting unit. The error per step
is uniformly small for large enough m.

Apply this successively backwards. The starts are
distinct by forward determinism. The total log count
is at least $nI$ less the requested small rate error
times n, by concavity of G on block averages and
the $O(1/m)$ rounding of each fraction. Every
intermediate date has error at most $1+2m$ in the
tube condition. For a first hit at n take the first
$n-2$ steps, ending at four and still requiring grade
k, as in TUBES §6. The last prescribed count changes
by at most two and the adjustment is harmless.
Taking C sufficiently large proves (2).
