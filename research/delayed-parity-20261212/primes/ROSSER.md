# Passing linear sieve bounds through the component law

**PROPOSED written theorem.** This gives the analytic inputs to
the [Chen application](CHEN.md). It uses the signed extension
in [SPLIT §2](SPLIT.md), the duration and spectral inputs listed
in [TRANSFER](TRANSFER.md), standard prime distribution theorems
listed below, and the short progression estimate in
[LOCAL](LOCAL.md). We give details of the linear sieve comparison.
The support of Rosser's weights is crucial. Compare
[Lichtman §6.1](https://arxiv.org/pdf/2309.08522v1), where those
weights are recalled. We need no distribution theorem past
the classical square root range.

## 1. Statement

Let $X\to\infty$, $L=\log X$. Use n on an interval
$I_X\subset[cX,CX]$ with fixed $0<c<C$. Set
$$
                 v=n,\qquad m=A+\delta n,\qquad \delta\in\{-1,1\}.
$$
Assume $A\ne0$ is even, allowed to vary, and $cX\le m\le CX$
throughout. Our two allowed sources $a_n$ are

* the indicator that v is prime,
* the number of factorizations of v into $j\ge2$ ordered
  prime factors in specified intervals in $[X^{b},CX]$,
  $b>0$ and j fixed, with any fixed order comparisons between
  individual factors. We use $n\in I_X$ in both cases.

All counts and sums hereafter are restricted to $I_X$.
The second source may be used with a different choice of
the variable n, as in the switched application. Write
$M=\sum a_n\ll X/L$ by the prime number theorem on the last
factor followed by the reciprocal prime bound on the others.
Write
$$
 \mathfrak S(A)=2\prod_{p>2}\left(1-\frac1{(p-1)^2}\right)
                         \prod_{p>2,\ p\mid A}\frac{p-1}{p-2}.
$$
Let B be the event that each of finitely many linear arms on n
has a prescribed component, using the hypotheses on signed
arms in [TRANSFER §1](TRANSFER.md#1-a-transfer-test-for-general-sparse-measures).
Write P for the product of the corresponding component densities.
One can use any fixed zero-one marks there.

For $y>0$ let $R_y(m)$ indicate that $m$ has **no** prime
factor below $X^y$. Fix $0<y\le1/4$. Then
$$
 \begin{split}
   \sum a_n\mathbf1_B R_y(m)
      &\ \le \ P M\,\frac{\mathfrak S(A)}{e^\gamma yL}
           F\left(\frac{1}{2y}\right)
                       +o\left(\frac{X\mathfrak S(A)}{L^2}\right),\\
   \sum a_n\mathbf1_B R_y(m)
      &\ \ge \ P M\,\frac{\mathfrak S(A)}{e^\gamma yL}
           f\left(\frac{1}{2y}\right)
                       -o\left(\frac{X\mathfrak S(A)}{L^2}\right).
 \end{split}                                                       \tag{1}
$$
Here $\gamma$ is Euler's constant and F,f are the standard linear
sieve functions defined in §2. If $y<z\le1/4$ we also have
$$
 \begin{split}
   \sum a_n\mathbf1_B R_y(m)
      \sum_{\substack{X^y\le q<X^z\\q\mid m\\q\ \mathrm{prime}}}1
    &\le P M\,\frac{\mathfrak S(A)}{e^\gamma y L}
             \int_y^z F\left(\frac{1/2-t}y\right)\frac{dt}t
                    +o\left(\frac{X\mathfrak S(A)}{L^2}\right).
 \end{split}                                                       \tag{2}
$$
These are one-sided estimates. They make no assertion that
the exact sifted count is asymptotic to an unmarked count
times P.

## 2. The linear sieve comparison after deleting tiny primes

The functions on $s\ge1$ are specified by
$$
  s F(s)=2e^\gamma\ (1\le s\le3),\qquad f(s)=0\ (1\le s\le2),
     \qquad (sF)'=f(s-1),\quad (sf)'=F(s-1)
$$
where each derivative applies beyond the indicated initial
interval. Extend F to $0<s<1$ by the same initial formula.
We record that $F\ge1\ge f$. Indeed $D(s)=s(F(s)-f(s))$
is constant on $[1,2]$ and
$(s-1)D(s)=\int_{s-1}^{s}D(t)dt$ for $s\ge2$ by differentiation.
It stays positive and nonincreasing. Thus f is increasing after
2 and F decreasing after 3, since at a first stationary point
the derivative formulas would contradict $F>f$. Their limits
agree. For completeness $u=(F+f)/(2e^\gamma)$ has
$su=1$ on $[1,2]$ and $(su)'=u(s-1)$ beyond 2. Its Laplace
integral $I(r)=\int_1^\infty e^{-rs}u(s)ds$ satisfies
$-rI'(r)=e^{-r}(1+I(r))$ by integrating by parts. Thus
$\log(1+I(r))=\int_r^\infty e^{-t}dt/t=-\log r-\gamma+o(1)$
as $r\downarrow0$, the last equality from the classical
integral for Euler's constant. So $\lim u=\lim_{r\downarrow0}rI(r)
=e^{-\gamma}$ and the common limit of F,f is one.

Sieve only at primes not dividing A. Put $g(p)=1/(p-1)$
there and extend multiplicatively to squarefree moduli.
Take a level $X^h$ and for now use just the primes in
$[X^\alpha,X^y)$ where $\alpha>0$ is fixed and small.
For squarefree $d=p_1\cdots p_j$ on these primes in
strictly decreasing order, set $\lambda^\pm_d=\mu(d)$
provided that
$$
     p_1\cdots p_{i-1}p_i^3<X^h
       \quad\text{for every odd i for }+,\,
         \text{every even i for }-.                                \tag{3}
$$
All other coefficients vanish. Include $d=1$. For the lower
sign assume $2y\le h$. Put $H^\pm(m)=\sum_{d\mid m}\lambda^\pm_d$.
Then $H^-$, respectively $H^+$, is a lower, respectively
upper bound for avoidance of these primes. Indeed in descending
inclusion-exclusion stop just before adding a first failed
prefix in (3). All terms starting with that prefix sum to
$(-1)^i$ times a nonnegative indicator, by completing
inclusion-exclusion over the smaller remaining primes.

With h ranging in a fixed compact interval of positive values,
$$
  \sum_d\lambda^+_d g(d)\le\frac\alpha y F(h/y)+o(1),\qquad
  \sum_d\lambda^-_d g(d)\ge\frac\alpha y f(h/y)-o(1).              \tag{4}
$$
Here is a direct proof, useful because $\alpha$ stays fixed
as X grows. Write $B^\pm(h,y)$ for the limiting sums. Taking
the largest prime first gives exactly the recursions in the
limit
$$
 \begin{split}
 B^+(h,y)&=1-\int_{\alpha}^{\min(y,h/3)}
                          B^-(h-t,t)\frac{dt}t,\\
 B^-(h,y)&=1-\int_{\alpha}^{y}
                          B^+(h-t,t)\frac{dt}t .
 \end{split}
$$
Integrals with upper endpoint below $\alpha$ are zero.
Each recursion decreases h by at least $\alpha$, so the
expansion has bounded depth. The prime sums with weights
$g(p)$ converge to $dt/t$ on the fixed scale
$t=\log_X p\in[\alpha,1]$ by Mertens' theorem.
The primes dividing A cost $o(1)$ there, uniformly for
$|A|=O(X)$, by counting them. The finitely many iterated
integrals have only linear boundary faces, so approximation
by boxes proves uniform convergence, also for varying h.
At each node where $B^-$ is needed we have $h\ge 2y$ there.

For the functions $(\alpha/y)F(h/y),(\alpha/y)f(h/y)$
the same recursions hold with the leading ones replaced
by $F(h/\alpha),f(h/\alpha)$ respectively. This follows
by integrating the differential equations in y. The two
inequalities $F\ge1\ge f$ now give (4) by induction.

## 3. Why these moduli pass the small-frequency test

In (1) use $h=1/2-\epsilon$ for fixed sufficiently small
$\epsilon>0$. A lower bound at $y=1/4$ is automatic, so
assume $2y<h$ for a lower sieve. In (2) for each q use
$h=1/2-\epsilon-t$, $t=\log_X q\le1/4$. The upper sieve
still makes sense if $h/y<1$. In both cases write
$d$ for a modulus with (3), and let x consist of the
$\log_X p_i$ in decreasing order. The subset-sum gap
$G(x)$ of [SPLIT (1)](SPLIT.md) satisfies
$$
              S(x)+G(x)\le h,\qquad S(x)=\sum x_i .
$$
Indeed each prefix bound
$p_1\cdots p_{i-1}p_i^2\le X^h$
follows either from (3) at i or from (3) at $i-1$
by $p_i\le p_{i-1}$. The remaining case $i=1$ for
the lower sign uses $2y\le h$. These prefix bounds
give the claim by the gap formula in SPLIT.

For (2) append q to the modulus, with log size t.
Since $G(x,t)\le\max(G(x),t-S(x))$, we get
$$
   2S(x,t)+G(x,t)\le
      \max(2h+2t,h+3t)\le 1-\epsilon.
$$
Without q this is immediate as $2h\le1-2\epsilon$.
We also append two arbitrary squarefree factors
$\le X^\beta$ for a fixed $0<\beta<\epsilon/10$,
taking the lcm throughout. By the same gap bound
this increases $2S+G$ by at most $5\beta$.
Thus every resulting modulus passes
[SPLIT (3)](SPLIT.md), and is $\le X^{1/2-\epsilon/2}$.
The same holds if we use just the two small factors and
one extra prime at most $X^\alpha$ with $0<\alpha<\beta$.

## 4. The arithmetic input on progressions

For the above sources we use
$$
 \sum_{\ell\le X^{1/2-\epsilon/2}}\tau(\ell)^k
   \max_{(r,\ell)=1}
   \left|\sum_{n\equiv r\bmod\ell} a_n-\frac M{\phi(\ell)}\right|
                    \ll_{k,B,\epsilon} X L^{-B}                    \tag{5}
$$
for every fixed k,B. The standard external results here are
Bombieri–Vinogradov for primes with the usual interval
maximum, Siegel–Walfisz for primes, and the multiplicative
large sieve. See for example Iwaniec and Kowalski,
*Analytic Number Theory*, Chapters 5, 7, 17.
We spell out the product case.

First take $k=0$. For a prime source this is
Bombieri–Vinogradov, using the prime number theorem
also in the main term. For a product source the
principal character correction for primes dividing the
modulus costs $O(X^{1-b}L^{O(1)})$ in sum over moduli,
since each n has bounded multiplicity and those primes
are $\ge X^b$. For the other characters write
$\ell=rd$ for primitive conductor r. The contribution to
bound is
$$
 \sum_{\ell}\frac1{\phi(\ell)}
      \sum_{\substack{r\mid\ell\\r>1}}\sum_{\chi\bmod r}^{*}
               \left|\sum_n a_n\chi(n)\mathbf1_{(n,d)=1}\right| .
$$
For $r\le L^D$ with D fixed use Siegel–Walfisz on the
first prime conditional on the others. Its interval
accounts for the ordering and product conditions. Deleting
the primes dividing d costs at most $O(L)$ per tuple of
other factors, whose product is $O(X^{1-b})$. Summing the
main bound over those factors by the reciprocal sum gives
arbitrary log savings, absorbing the small conductors and
the reciprocal totient sum.

For $r\asymp R>L^D$ localize the factors dyadically,
with total scale $\asymp X$. Separate the product
interval and ordering inequalities at cost $L^{O(1)}$ in
absolute coefficients. One elementary implementation uses
integer coordinates $\lfloor X^{10}\log p_i\rfloor$
and the finite Fourier series of an interval on a cyclic
group of order $\lceil X^{12}\rceil$. The interval on
products can first be given half-integer endpoints, since
the product is integral. Rounding log coordinates changes
their sum on the original log scale by $O_j(X^{-10})$,
smaller than the endpoint margin. Individual order
comparisons are preserved, also at equality. All coordinates
fit in a nonwrapping portion of the group using signed
representatives. The sum of absolute Fourier coefficients
per inequality is $O(L)$ by geometric summation. These
arguments apply also when $I_X$ is very short.

Group the first factor of scale U against all others,
of product scale V. Both scales are $\gg X^b$,
$UV\asymp X$, and the two coefficient sequences have
squared norms $O(U),O(V)$, since multiplicities are bounded
in terms of j. For each d absorb coprimality to d into
those sequences. Cauchy–Schwarz and the multiplicative
large sieve, with the sum over d using
$1/\phi(rd)\le1/(\phi(r)\phi(d))$, give a bound
$$
             \ll L^{O(1)}
                   \frac{\sqrt{UV(U+R^2)(V+R^2)}}R .
$$
This saves an arbitrarily large log power for D large,
as $R\ll X^{1/2-\epsilon/2}$. This proves (5) unweighted.
Insert the divisor weight by Cauchy–Schwarz, using the
trivial discrepancy bound $O(X/\phi(\ell))$ and
$\sum_{\ell\le X}\tau(\ell)^{2k}/\phi(\ell)\ll L^{O_k(1)}$
by an Euler product.

We will also need [BILINEAR (1)](BILINEAR.md) with the
moduli of §3, AP condition $m\equiv0\bmod\ell$,
$(\ell,A)=1$, and coefficients $a_n$ inside the
progression sum. For primes this follows by SPLIT §1
and partial summation. For products use the same
dyadic decomposition and Fourier separation for the
order comparisons, leaving the interval condition
$ml\in J$ of BILINEAR §4 in place (its m,l are product
variables). This is already the Type II sum of that
section with the smaller scale $\gg X^b$. Choose its
$\tau<b/10$ as well. Its proof uses the lower bound
on this scale only to choose such a small positive
$\tau$ and obtain a power saving in the large gcd case.
Consequently the small-frequency bound applies to
both sources, with subpower losses harmless.

## 5. Introducing the tiny primes without a logarithmic loss

Choose $0<\alpha<\min(y,\beta,b)/10$ using $b=1/2$
for prime sources. For the primes $p<X^\alpha$ with
$p\nmid A$ put
$$
     W(m)=\left(\sum_{\substack{e\mid m\\p\mid e\ \Rightarrow\
                          p<X^\alpha,\ p\nmid A}}
              \mu(e) U\left(\frac{\log e}{\beta L}\right)\right)^2
$$
with U a fixed real smooth function on $[0,\infty)$
supported in $[0,1]$ and $U(0)=1$. W is nonnegative
and equals one if no such prime divides m. Denote by
$\omega_0(m)$ the number of such distinct prime divisors.
The pointwise bounds for the sieve with all primes
$p<X^y,\ p\nmid A$ are
$$
       W H^- - W\omega_0
           \le\mathbf1_{\mathrm{avoids}}
           \le W H^+ .                                            \tag{6}
$$
Here $H^-\le1$ even on the unwanted terms with tiny primes.
For (2) sum the upper bound with the extra conditions
$q\mid m$, $q\nmid A$. On the indicated sources the
primes dividing A may be omitted from all hard avoidance
and q tests at a total cost $O(X^{1-b}L^{O(1)})$, since
$p\mid A,m$ implies $p\mid n$. This includes multiplying
by the bounded number of distinct q in (2) dividing m.

In the independent model where each prime $p\nmid A$
divides with probability $g(p)$, write
$V_0=\prod_{p<X^\alpha,p\nmid A}(1-g(p))$.
Then
$$
  V_0\le\mathbb E W\le V_0+\mathbb E W\omega_0,\qquad
        \mathbb E W\omega_0\ll V_0(\alpha/\beta)^2 .               \tag{7}
$$
To see this extend U smoothly with compact support and
apply Fourier inversion and Cauchy–Schwarz as in
[LOCAL §2](LOCAL.md#2-small-and-large-prime-factors-in-one-interval).
At frequency u the resulting bound on W within the
integral is a product over the selected tiny primes
dividing m of $w_p=\min(4,u^2\log^2p/(\beta L)^2)$.
Its model expectation is at most
$V_0\exp(\sum g(p)w_p/(1-g(p)))$. The sum is at most
$O(1+\log(1+|u|))$ uniformly for $\alpha\le\beta$,
by splitting at $X^{\beta/(1+|u|)}$ and using Chebyshev
and Mertens. Inserting $\omega_0$ costs at most the
same sum, now bounded by $O(u^2\alpha^2/\beta^2)$
using just Chebyshev. Rapid decay of the transform proves
(7).

Consider the signed measures with densities
$$
     \frac{L^2}{\mathfrak S(A)}a_n
         \left\{WH^\pm,\quad W\omega_0,\quad
                      W\sum_{q\mid m}H^+_q(m)\right\}.             \tag{8}
$$
The last expression has the q range and coprimality
above and uses the corresponding h in §3. Here and
below all small parameters are fixed as X grows.
The first and last satisfy [TRANSFER §§1–2](TRANSFER.md), with
absolute mass in the two upper bounds as required in
[SPLIT §2](SPLIT.md). Indeed expansion gives the moduli
of §3 with one unit class at each prime. The coefficients
are bounded by $O(\tau(\ell)^k)$ for some fixed k, apart
from the displayed normalization. Thus §4 gives the
frequency test. It gives the ordinary mean too, by (5),
replacing divisibility of m by the independent model
with total source mass M. The estimates in §4 apply
to all three terms. If necessary cover $[cX,CX]$ by
a bounded number of fixed scaled intervals sufficiently
short that the arms stay positive and comparable to X
on each intersecting $I_X$. This uses the fixed slopes.
Restrict the weights to one such piece at a time,
retaining zero weights outside $I_X$.

We give details of the local bounds. $H^\pm$ are bounded
in terms of $\alpha$ since all their primes are
$\ge X^\alpha$. For $W\omega_0$ we subtract its entire unmarked
total using (7), without applying TRANSFER.
For the other terms it suffices to bound $a_n W(m)$
on each progression of length $Y\ge X^\eta$ with spacing
a power of two, for any fixed $\eta>0$, by
$$
                      \ll_\eta Y\,\mathfrak S(A)/L^2.              \tag{9}
$$
The constant can depend on fixed sieve parameters.
The source is bounded by a constant times avoidance
of primes $<X^b$ in n, decreasing b slightly if needed.
For W use the same integral bound as for (7) and put
$T=1+|u|$. Take $z=X^{c_0/T}$ with $c_0$ small in
terms of $\alpha,\beta,b,\eta$. At odd primes up to z
avoid n zero and, when $p\nmid A$, also m zero with
probability $1-w_p$. Equivalently, for an upper bound
when $p\nmid A$ avoid **both** roots with probability
$1-w_p$, otherwise impose neither. At $p\mid A$ avoid
the single root of n. This gives the small-prime part
of the bound after averaging the choices, or majorizes
it. The roots are distinct for $p\nmid A$.

Apply LOCAL (2) with $k_p=2$ or $1$ roots as just
specified. Its proof is unchanged using
$g(p)=k_p/p$ there and $k_p\le2$. As in LOCAL (4),
the remaining factors $4^{\#\{p>z:p\mid m\}}$
from W are majorized by a sum over odd squarefree
divisors of m up to $X^{\eta/4}$ with all primes $>z$
and coefficients $C_\eta^{\omega(d)}$. We may ignore
the factor 2 as $2\mid A$. Each d imposes just one
class, disjoint in prime support from the sieve.
Averaging the small-prime choices therefore gives an
upper bound for the mean inside the integral
$$
       \ll_\eta T^{O_\eta(1)}
            \prod_{2<p\le z}(1-k_p/p)
       \ll_\eta T^{O_\eta(1)}
                            \mathfrak S(A)/L^2 .
$$
Here $\sum_{p\le z}w_p/p\ll1$ by Chebyshev, the
large-prime divisor sum costs at most a polynomial in
T by Mertens, and the change from two roots to one
at $p\mid A$ gives exactly $(p-1)/(p-2)$ there.
The transform is rapidly decreasing. This proves (9),
including intervals with spacing 1. Truncating a
progression to $I_X$ is harmless by extending or
using a progression of reduced fixed length exponent.
For a section shorter than $X^{\eta/2}$ the crude
$X^{o(1)}$ pointwise bound suffices.

## 6. Combining the estimates

After inserting the arms, the sums of the first and last
weights in (8) equal P times their unmarked totals plus
$o(X)$ by TRANSFER. For the lower-bound loss $W\omega_0$
use just its ordinary mean. By (5) the unnormalized
totals use M times the expectations from §5, with
errors $O(XL^{-B})$ for arbitrary fixed B. The tiny
prime factor in the model is independent of each
$H^\pm$ and of the q terms. A q in (2) contributes
$g(q)$, also independent of $H^+_q$. Apply (4) and
(7) and use
$$
            V_0=(1+o(1))\,
                    \frac{\mathfrak S(A)}{e^\gamma\alpha L} ,
$$
by the Mertens product theorem and the absolutely
convergent twin prime product. Omitting factors
at $p\mid A,\ p\ge X^\alpha$ from the correction
costs $o(1)$ relatively, uniformly in A.

In units of $X\mathfrak S(A)/L^2$, the error from
$W\omega_0$ is $O(\alpha/\beta^2)+o(1)$, and
the relative allowance in $\mathbb E W$ is
$O((\alpha/\beta)^2)$. For a lower bound use also
$f\ge0$. Mertens on $[X^y,X^z)$ turns the q sum
into the integral in (2) with $1/2$ replaced by
$1/2-\epsilon$. Send X to infinity first, then
$\alpha$ to zero, then $\epsilon$ to zero with
$\beta=\epsilon/20$. This proves (1)–(2).
