# Two rational starts that did not join on the binary tape

**PROPOSED written theorem, source-qualified.** The following is a
conditional law at a rare event of probability comparable to
$1/\sqrt N$. It uses the coalescing grade theorem, two-arm estimates,
rational transition comparison, and ordinary record theorem cited
below. The finite test in (2) remains open. In particular we do not
establish that the two outcomes there always agree in the limit.

## 1. A finite test with no unknown clock or coefficient

Use $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$ on positive rationals of
denominator a power of three. Let $Q_j$ count odd departures through j
steps. Write $o$ for removal of factors of two and $Sx=o(3x+1)$
on odd inputs. For $d\ge1$ set
$$
 N=2d,\qquad 2^N\le a<2^{N+1},\qquad x_1=a/3^d,\quad x_2=x_1+1 ,
$$
sampling a uniformly among the indicated integers. Keep the pair if
$$
 \mathcal E_N=\{(Q_N(x_1),T^Nx_1)\ne(Q_N(x_2),T^Nx_2)\}.
$$
Allow the same number of odd steps on the two arms. Put
$H_i=\mathbf1_{S^{d+N}(o(x_i))=1}$. Let p be the ordinary natural
density reaching 1, and b the stationary success probability
$\pi(\text{reaches 1})$ in [EXTRA][E]. Then
$$
 \boxed{\displaystyle
 \lim_{d\to\infty}\Pr(H_1\ne H_2\mid\mathcal E_N)
     = p(1-p)+b(1-b)+\frac{(p-b)^2}{\sqrt2}.}                       \tag{1}
$$
In particular,
$$
 \boxed{\quad\text{all positive integers reach 1}
   \quad\Longleftrightarrow\quad
  \liminf_{d\to\infty}\Pr(H_1\ne H_2\mid\mathcal E_N)=0 .\quad}       \tag{2}
$$
Indeed b is positive and strictly less than one if any positive
integer fails, by positivity on every odd integer in [EXTRA §1][E].
If the pair has joined by N then $H_1=H_2$ exactly. The two effective
grades are then equal and at most N, so the remaining odd-step test
is the same. In (2) both the rejection condition and the tested
marks are finite computations. A small **unconditioned** frequency
of disagreements is automatic even with failures.

There is also an observable difference from independent samples.
Both conditional marginal probabilities tend to $q=(p+b)/2$.
The disagreement in (1) exceeds $2q(1-q)$ by
$(\sqrt2-1)(p-b)^2/2$. Equivalently, the limiting conditional covariance is
$$
                 -\frac{\sqrt2-1}{4}(p-b)^2 .                     \tag{3}
$$
Proving a nonnegative lower limit in (3) would force $p=b$.
By [CROSSING §7][C] this would exclude a nonempty failing set
whose minimum is sufficiently large. That comparison there has
no effective cutoff. Section 5 describes an obstruction to a
sign argument that ignores the time budget.

## 2. The full law and the inputs

Let $N=2d+s\sqrt{2d}+o(\sqrt d)$ be an integer, s fixed real. Use the
same octave, pair and rejection test. Write
$$
              Z_i=(2Q_N(x_i)-N)/\sqrt N,\qquad
              \lambda=2-\log_2 3 .
$$
Order the arms by increasing grade, breaking ties by index.
Conditional on $\mathcal E_N$, the ordered $(Z_-,Z_+)$ converge
with density
$$
         \sqrt\pi\,(w-z)\phi(z)\phi(w)\mathbf1_{z<w}
                   \quad\text{at }(z,w),                          \tag{4}
$$
where $\phi$ is the standard normal density. The original orientation
is asymptotically fair and independent of these coordinates.

Given the limiting coordinates, draw the two success indicators
**independently**, using this rule for either coordinate u:
$$
       r_s(u)=
        \begin{cases}
           b,&u<-s,\\
           p,&u>-s .
        \end{cases}                                              \tag{5}
$$
This is the joint weak limit with the coordinates, valid for
eventual success and for the displayed finite $H_i$. More generally
use $d+h$ odd steps where $h\to\infty$ and $h/\sqrt N\to c$
in $[0,\infty]$. In (5) set the probability to zero on
$u>-s+\lambda c$. This time budget includes h additional steps after
the **displayed** denominator has cleared, including when it reduced
earlier. The rule for eventual success also holds with p and b
replaced by the ordinary and stationary probabilities of any
finite coloring invariant at every positive integer. In that case
the two draws are of colors.

Here are the written inputs, with their own dependencies.

* [POTENTIAL §§1–2][P] and [CUTS (4)][U] on a common Haar binary input.
  Their pair potential $h(0,1)$ will be denoted by $H_*$ to avoid
  conflict with the time budget.
* [Coalescing grade paths][G] for two slopes that are powers of
  three, up to counted fusion.
* [TRANSITION §§3–5][T] for distinct residual depths. In this
  application **no averaging over d** and no independence assertion
  for neighboring numerator shifts are needed. The two numerators
  here differ by $3^d$, well outside the fixed-shift theorem there.
* The estimates [NOMINAL (3)][M] for a single arm and
  [RECORD_CONES (1)–(3)][R].

## 3. Conditional grades

Let $\tau$ be the first equality of the two pairs of grade and
state. Through N the bits of $a/3^d$ are Haar because $3^d$ is
odd and a runs over a full period. Equality at equal grades is a
prefix event since the unread term cancels. Thus $\mathcal E_N$
is $\{\tau>N\}$, with exact Haar probability. In particular
$$
                \Pr(\tau>N)\sim 2H_*/\sqrt{\pi N},
                 \qquad H_*\ge1 .                                 \tag{6}
$$
Write $D_m=Q_m(x_2)-Q_m(x_1)$ and $V_m=\max_i|2Q_m(x_i)-m|$.
POTENTIAL gives $\mathbb E|D_m|\to H_*$ and $D_m$ has mean zero.
We also have
$$
                 \mathbb E[\mathbf1_{\tau>m}V_m^2]\ll\sqrt m
                 \qquad(m\ge1).                                  \tag{7}
$$
Indeed for either arm the centered increment on $[j,2j]$ or a
truncation of that interval has second moment at most j conditionally
on the first j bits. The squared norm after restriction to $\tau>m$
is at most $j\Pr(\tau>j)\ll\sqrt j$ for intervals ending by m.
Sum the norms on doubled intervals starting at 1 and add the first
step. This bound matters since ordinary marginal tightness alone
would not give tightness on the rare surviving sample.

At $m=\lfloor\epsilon N\rfloor$, $0<\epsilon<1/4$, keep the surviving
prefixes. Discard $V_m>\sqrt N$ at cost $O(\sqrt\epsilon)$ in
probability multiplied by $\sqrt N$, and the same cost in expected
absolute gap, by (7). For fixed $\epsilon$ we may also discard
prefixes with a word intercept larger than $N^{10}$. For a word
intercept I, the part of $T^m x$ independent of x given the
parities, $\sup_m\mathbb E\sqrt I<\infty$ by the one-arm fair
parity recursion with coefficient
$(1+\sqrt3)/(2\sqrt2)<1$. Thus the probability cost is
$O(N^{-5})$ before scaling and the lost gap expectation is $o(1)$.

Condition on one retained prefix and put $D=|D_m|$. In order by
grade the two states on the rest of the tape have the relation
$y'=3^D y+C$ with C an integer of log size $o(N)$ uniformly.
In fact the lower state y is Haar on the fresh bits, the two
intercepts are polynomially bounded, and the initial shift 1
contributes at most $3^{Q_m(x_i)}2^{-m}$ before adjusting for
the grade difference. This factor is exponentially small since
$|2Q_m-m|\le\sqrt N$ and $\epsilon$ is fixed. The integer offset
also follows by evaluating on any ordinary lift of the first
binary prefix. Set
$$
  a_0=(2\min_i Q_m(x_i)-m)/\sqrt N,\qquad
  a_1=a_0+2D/\sqrt N,\qquad v=1-m/N .
$$
For a bounded continuous terminal test on the two coordinates,
restricted to survival through N, the conditional expectation
is given up to $o_\epsilon(1)$ by integration on $z<w$ against
$$
      \phi_v(z-a_0)\phi_v(w-a_1)
            -\phi_v(w-a_0)\phi_v(z-a_1),                         \tag{8}
$$
with the initial lower arm still lower. Here $\phi_v$ is the
centered normal density of variance v. Indeed [G] gives the
coalescing limit, the reflection principle gives (8), and
the total mass off the diagonal in that limit equals the limit
of the nonfusion probabilities by [G, (1)]. Thus no extra near-tie
mass of survivors is missed. This includes $D/\sqrt N\to0$,
and uniformity follows by compactness of the scaled starts.
The qualitative error costs $o_\epsilon(1)$ even after summing
and scaling, by (6) at m.

In $L^1$ on the ordered half-plane, (8) equals
$$
     \frac{2D}{\sqrt N}(w-z)\phi(z)\phi(w)
       +O_{L^1}\left(\frac D{\sqrt N}
                  \left(\epsilon+\frac{V_m}{\sqrt N}\right)\right).
$$
This follows by integrating the derivative in $a_1$ from $a_0$,
then bounding second and mixed variance derivatives of the
Gaussian products on the compact parameter range. After averaging
and scaling, the error is $O(\sqrt\epsilon)$ by (7).
Each orientation contributes expected gap tending to $H_*/2$
before discards since $D_m$ is centered. Send $\epsilon$ to zero
and divide by (6). This proves (4) and its orientation assertion.

## 4. Revealing the terminal colors

Let $M=\sqrt N$, $B=\lfloor KM\rfloor$ with K a large fixed constant
and $t=N-B$. Replace $\mathcal E_N$ by $\{\tau>t\}$ at a vanishing
conditional cost by (6). This event depends only on the first t
bits. Replacing each $Z_i$ by $Z_i'=(2Q_t(x_i)-t)/M$ costs
$o_{\Pr}(1)$ on this conditional law since the remaining B bits
are fresh and the variance of each change is $B/N$. In particular
the ordering is unchanged except on a set of vanishing probability.

Write $a=2^t v+c_0$ with $0\le c_0<2^t$. After the cut, v remains
uniform on $[2^B,2^{B+1})$ even given $c_0$ and survival to t.
Restrict to $|Z_i'|<C$, $|Z_i'+s|>\delta$ and
$|Z_1'-Z_2'|>\delta$, with C large and $\delta>0$ small. The cost
in the limit may be made arbitrarily small by (4).
At this cut put $r_i=d-Q_t(x_i)$ and
$$
        \rho_i=(2r_i-B)/M=-s-Z_i'+o(1).
$$
Both $r_i>0$ and $B-\gamma\max_i r_i\gg_K M$ for K sufficiently
large depending on $C,s$, where $\gamma=\log_2 3$.
The two states are
$$
      \frac{v+C_i}{3^{r_i}},\qquad C_i\in\mathbb Z,\qquad
      0\le C_i/3^{r_i}\le 2 N^{10}.                              \tag{9}
$$
Here the upper bound holds after an additional negligible discard
by the square-root moment used in §3 and (6). Indeed the term from
$c_0$ is at most $3^{-r_i}$, and the initial shift 1 contributes
$3^{Q_t}2^{-t}=o(1)$. Multiplying the states by $3^{r_i}$
gives integers by the shortcut recursion.

We detail why [TRANSITION §§3–5][T] applies to (9). Its conclusion
(4), conditional on the early data in that note's (2)–(3), only
uses the following premises:
the input v is a fresh ordinary octave of length $2^B$,
the physical affine slopes are $3^{-r_i}$ with separated bounded
$\rho_i$ away from zero, the shifts are polynomial on the scale M,
and each numerator modulo $3^{r_i}$ is uniform when v ranges
uniformly over residues modulo $3^{\max r_i}$. The latter assertion
is marginal, by the second norm argument at the end of §5 there.
In (9) the numerator is precisely $v+C_i$, even when the two
residues are coupled by projection. In that proof split v by the
largest modulus. On each row the slopes become distinct powers of
three with exponents separated on scale M, the bounded physical
shifts in (9) are absorbed at its small physical stopping scale,
and the prescribed fractional part is transported at a subsequent
time j and grade g as
$$
     2^{-j}(v+C_i)\bmod 3^{r_i-g}\qquad (g<r_i).
$$
The grade-bin replacement in §4 there uses exactly this transport
within each arm. The averages in §5 then use the ordinary spectrum
for $\rho_i<0$ and the compact angular spectrum for $\rho_i>0$.
In particular the shifts need not be small as *numerators*. The
error vanishes uniformly in these data in the successive limits
$N\to\infty$, $K\to\infty$ at fixed $C,\delta,s$.
Applying it to products of color indicators gives (5) for
eventual marks. Bounded continuous tests of the coordinates can
be inserted first since the $Z_i'$ are already known.

### A finite time allowance

Here are details for replacing eventual success by the prescribed
finite test. On (9) we have used fewer than d odd departures.
The remaining test is exactly $r_i+h$ odd steps after removing
initial factors of two. This remains true at a cut inside an even
run since S includes that removal.

For a single residual depth r put
$$
    A_{r,h}(L)=2^{-L}\sum_{1\le n\le2^L}
         \mathbf1_{S^{r+h}(o(n/3^r))=1}.
$$
We can use $L=B+2$ as an upper cutoff. Indeed all numerators in
(9) lie in $[1,2^{B+2}]$ for large N, and each arm uses distinct
numerators. Any nonnegative error or probability there is bounded
by four times the corresponding complete-grid average.
Write $B_{r,h}(L)$ for $A_{r,h}(L)$ when $L\ge\gamma r$ and
$b_h=\pi(S^h y=1)$ otherwise. Allow $h=\infty$ by taking eventual
success and $b_\infty=b$. By [NOMINAL (3)][M], unrolling through
the r-th fair one at date $L_r$ gives, uniformly in h,
$$
     B_{r,h}(B+2)=
          \mathbb E B_{0,h}(B+2-L_r)+o(1)
                      \qquad(r\to\infty).                         \tag{10}
$$
Indeed the absolute error is bounded by
$$
     C_A\sum_{j=1}^r\sum_{l\ge0}2^{-l}\binom l{r-j}
                   (1+j+|B+2-l|)^{-A}.
$$
Use a summable majorant in $j,B+2-l$ and the vanishing maximum
of the binomial probability at grade $r-j$ for each fixed j.

For ordinary positive integers through $2^x$, all but a proportion
$o(1)$ of those reaching one have odd-step count to one within
$o(x)$ of $x/\lambda$ in the sense of convergence in probability,
as $x\to\infty$. To see this, ignore the starts 1 and 2. For each
successful start take the first maximum of $22j-35Q_j$ before
entering $\{1,2\}$ and denote the state there by y. The number of
possible such y in $[Y,2Y)$ is $O(Y^{1-\eta})$ for some $\eta>0$.
During the next $\lfloor\log_2 Y\rfloor-2$ steps the state stays
above 2 by halving, and the grade fraction is at least $22/35$
over this block by maximality. Use the binary parity bijection and
a binomial tail. Each y contributes at most $O(2^x/y)$ starts by
[RECORD_CONES (3)][R], so these y are tight. For fixed y the same
record theorem shows that outside a set of size $o(2^x)$,
the record time divided by x approaches
$1/(1-\gamma/2)$. Its grade divided by x approaches $1/\lambda$
by the bounded correction in that theorem and the fact that
$\log_2 n/x\to1$ in probability. The remaining odd count from
a fixed successful y is fixed. This proves the assertion.

Since $L_r=2r+O_{\Pr}(\sqrt r)$, the argument $B+2-L_r$
in (10) divided by M converges in probability to $-\rho$ along
every subsequence with $\rho_i\to\rho$ and $r=r_i$.
When $\rho>0$, the finite and eventual tests thus differ on
$o(1)$ of the complete grid by $b_h\to b$. When $\rho<0$ and
$-\rho<\lambda c$, they again differ on $o(1)$ by the ordinary
odd count estimate. When $-\rho>\lambda c$ the finite test
itself is positive on only $o(1)$. These comparisons use
nonnegative differences, hence pass to (9). For finite c,
discard a $\delta$-neighborhood of $Z_i'=-s+\lambda c$ before
applying the comparisons. Its limiting cost tends to zero with
$\delta$. This proves the asserted joint law with the finite
time allowance.

## 5. A negative control for a possible sign argument

For $s=0$, integration of (4) gives probabilities $1/\sqrt2$
for opposite sides of zero and $(1-1/\sqrt2)/2$ for each
same-side choice. For example the integral on $z<0<w$ is
$\sqrt\pi\,\phi(0)$. Substitution of (5) gives (1) and (3).

For $h\to\infty$ with $h=o(\sqrt N)$, the conditional covariance
instead tends to
$$
                   -\frac{\sqrt2-1}{4}b^2<0 .                     \tag{11}
$$
This follows by setting the upper-side success probability to
zero. Thus a claim of positive association valid uniformly for
all diverging finite time budgets fails even if every ordinary
integer succeeds. The calculation identifies the precise change
one would need to exploit in passing from a short post-landing
test to an invariant one.

[P]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/POTENTIAL.md
[U]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md
[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[E]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/EXTRA.md
[T]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/TRANSITION.md
[M]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/NOMINAL.md
[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

