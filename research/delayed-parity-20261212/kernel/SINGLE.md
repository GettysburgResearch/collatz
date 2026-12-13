# The energy on one sharp octave

**PROPOSED written theorem.** For the primitive Fourier
profile with any grade phase $\theta$ as in
[WINDOWS](WINDOWS.md), uniformly in $\theta$,
$$
     \boxed{\displaystyle
       \sum_{c\in\mathcal H_m}|B_\theta^*(c)|^2
                                 \sim\frac1{\sqrt{\pi m}}.}        \tag{1}
$$
In particular this holds for $G_c$ at $\theta=0$, and for
$\sum_r|B_{-r}(c)|^2$ in place of each squared modulus by
integration in $\theta$. This removes the growing window
in WINDOWS (1) for the unconditioned octave energy.

We use [OCTAVES](OCTAVES.md), the cumulative estimate
in [SHARP](SHARP.md) and the **full** unfused comparison
in [FUSION (1)](../probe/FUSION.md), with their inputs.
The main issue with passing from smooth to sharp cutoffs
is possible concentration near the dyadic endpoints.
An exact recursion for the limiting spectrum of a
translation difference excludes atoms there.

Throughout put
$$
   V_j(x)=e^{i\theta Q_j(x)}E_j(x),\qquad
   H_j(u)=\sum_{x\ {\rm odd}}V_j(x) f(x-2^ju),\qquad
   Y_j(u)=V_j(\lfloor2^j u\rfloor).
$$
Fourier coefficients use the circle of period two with
normalized measure. Write $H(t)=\sum_{x\ {\rm odd}} f(x-2t)$
and use the bounded mean-zero function $\Theta$ in
[MISMATCH (2)](MISMATCH.md), so $H(t)=1/2+\Theta(2t)-\Theta(t)$.
All estimates below are uniform in $\theta$.

## 1. Smooth tests and the common coefficient of survival

Fix a nonnegative smooth even function $\phi$ supported on
$1/4\le |x|\le4$. Use the form
$$
    [P,Q]_m=\sum_{(c,6)=1}
                 \phi(c/2^m)\widehat P(c)\overline{\widehat Q(c)} .
$$
It is useful to take dates $A=m+a$, $B=m+b$ with
$|a|,|b|\le R\le m^{1/8}$. We claim there are numbers
$L_{ab},C_{ab}$ independent of m, R and the grade phase
such that for some $\sigma>0$ and fixed D,
$$
  [H_A,H_B]_m=L_{ab}+m^{-1/2}C_{ab}
                      +O_\phi((1+R)^D m^{-1/2-\sigma}).           \tag{2}
$$
Here $L_{ab}$ is the same form on $H(2^{A-1}u)$ and
$H(2^{B-1}u)$ **without** the odd frequency restriction,
retaining only $3\nmid c$. In particular it vanishes
at $a=b\ge3$.

To prove (2) use $a\le b$ by conjugation and put $k=b-a$.
Both $H_A,H_B$ are anti-periodic on shift one, so one
may remove the odd restriction. Write
$\phi(x)=\int\kappa(v)e(-xv/2)\,dv$ with $\kappa$
rapidly decreasing. The form is the integral against
$\kappa(v)$ of correlations at second-argument shifts
$$
       2^{-m}v+2\varepsilon/3,\qquad
   \varepsilon=0,1,-1,\qquad
   \eta_0=2/3,\quad \eta_1=\eta_{-1}=-1/3
$$
with coefficients $\eta_\varepsilon$. Indeed these shifts
delete the multiples of three.

Integrate the first density in the variable $t=x-2^Au$.
The first label X is uniform over odd residues modulo
$2^{A+1}$, with factor $1/2$ in front of the integral
against $f(t)\,dt$. Put $h=y-2^k x-2^{B+1}\varepsilon/3$
for the second odd label y. Thus
$$
  h\in 1-2^k+2\mathbb Z-2^{B+1}\varepsilon/3 .
$$
The two shifted progressions at $\varepsilon=\pm1$ are
the two translates by $\pm2/3$ in some order. Their
weights agree, so the weighted list of progressions is
independent of m. For each h the other density factor is
$f(2^kt+h-2^b v)$ and the correlation is
$$
        \mathbb E_X V_A(X)\overline{V_B(2^kX+h)}.                 \tag{3}
$$
Here reduce the argument of the second sign in
$\mathbb Z[1/3]$ modulo $2^{B+1}$. Indeed it differs
from the original label by a multiple of $2^{B+1}$
in that ring. These changes of variables are justified
by bounded periodizations of f and integrability of
$\kappa$.

Read one step on X and $k+1$ steps on the second arm.
Both start odd, hence the second denominator clears
immediately. Its first $k+1$ parity bits depend only
on h and k since X is odd. If their grade is $1+l$,
the two resulting states are
$$
         X'=(3X+1)/2,\qquad 3^l X'+p
$$
with integral p by the affine formula, $0\le l\le k$.
The remaining $A-1$ steps have a common binary Haar
input $X'$ and the second grade has l added. For fixed
h and k this pair is independent of m. Its parameters
in FUSION satisfy
$$
     L\ll 1+k^2+\log(2+|h|),\qquad
     \mathfrak h\ll 1+k+\sqrt{\log(2+|h|)},
$$
where $\mathfrak h$ denotes the displacement capacity.
For the first use the elementary affine bound
$|p|\le C^{k+1}(1+|h|)$. For the second run $O(L)$
steps for bounded offset moment, use the martingale
second moment bound with bounded increments through
those steps and the future tie bound of FUSION §1.

At fusion the product in (3) is one. On survival
the comparison of FUSION (1) with one subsequent bit
gives zero in its main term, since the two signs there
are independent fair signs even with the grade weights.
The survival probability is given by FUSION (2).
Thus (3) equals
$$
        1-\frac{2\mathfrak h}{\sqrt{\pi m}}+
                      O((1+R)^D m^{-1/2-\sigma})                  \tag{4}
$$
for $|h|\le 2^{4R+4}m^6$, decreasing $\sigma>0$ as
needed for logarithms and for replacing $A-1$ by m.
Here $L\ll m^{1/4}+\log m$, within the required range.
An identical pair uses capacity zero and gives one
directly.

Both displayed terms in (4) may be integrated and summed
without a cutoff. To see the error explicitly, the
weighted sum in h of the absolute density factor times
$1+\mathfrak h$ is
$O(1+R+\sqrt{\log(2+|t|+|v|)})$, by the inverse-square
envelope and translation of the lattice origin. Thus
$|t|+|v|>m^4$ costs $O((1+R)m^{-3})$ upon integration.
On the remaining range the omitted h have size much
larger than $2^kt-2^bv$ in absolute value, so their
tails are negligible by the same envelope. This proves
(2), with $C_{ab}$ the indicated integrated capacity
times $-2/\sqrt\pi$. Taking the constant term in (4)
replaces both marks by one, giving the description of
$L_{ab}$.

## 2. Existence of a smooth limit

Let $P_R=\sum_{a=-R}^R H_{m+a}$, using only $R<m$.
Write
$$
       E_m(\phi)=\sum_{(c,6)=1}\phi(c/2^m)|B_\theta^*(c)|^2 .
$$
By OCTAVES (2)–(4), for every K,
$E_m(\phi)=[P_R,P_R]_m+O_{\phi,K}(R^{-K})$.
The bounds there apply to a bounded number of adjacent
octaves, with the low-date terms $U_s$ negligible.
On summing (2) the total constant term is also
$O_{\phi,K}(R^{-K})$. Indeed the unmarked sum is
$$
         (2R+1)/2+\Theta(2^{m+R}u)-\Theta(2^{m-R-1}u).
$$
The upper function has no frequency in the support
for large R. The lower one has the asserted quadratic
tail by SHARP (5) at order zero and the translation
test on each octave. Thus putting $C_R=\sum_{|a|,|b|\le R} C_{ab}$,
$$
  \sqrt m\,E_m(\phi)
     =C_R+O_{\phi,K}\big(\sqrt m\,R^{-K}
                             +(1+R)^{D+2}m^{-\sigma}\big).
$$
Choose a large fixed integer P with $P>8$ and
$P\sigma>D+6$. Compare R and $R+1$ at $m=(R+1)^P$
with $K>P+4$. Then $C_{R+1}-C_R=O_\phi(R^{-2})$.
Consequently $C_R$ converges, and taking
$R=\lfloor m^{1/P}\rfloor$ proves convergence of
$\sqrt m\,E_m(\phi)$ to a finite phase-independent limit.

We record also the upper-date bound for the sharp band
$2^{m-1}\le |c|\le 3\cdot2^m$, $(c,6)=1$. Denote its
coefficient norm by $\|\cdot\|_{(m)}$. For $a\ge4$,
$$
       \|H_{m+a}\|_{(m)}
                 \ll_K m^{-1/4}(1+a)^{-K}.                        \tag{5}
$$
Take $\phi$ at least one on the indicated scaled band.
The diagonal of (2) at $a=b$ has zero constant.
For any desired decay power, evaluate it at $m=a^P$
with P as large as needed for the remainder. OCTAVES (2)
with a sufficiently high power on input shows
$C_{aa}\ll_K(1+a)^{-2K}$. For $m\ge a^P$, (2) now
gives the same bound after multiplying by $\sqrt m$.
For smaller m, OCTAVES (2) alone suffices since
$\sqrt m\le a^{P/2}$. This proves (5).

## 3. Dyadic atoms of the finite sign spectrum

For $j\ge1$ put $P_j=2^{j+1}$ and form the measures
on $\mathbb R/\mathbb Z$
$$
    \nu_j=\sqrt j\sum_{h\bmod P_j}
          |\widehat V_j(h)|^2\,\delta_{h/P_j},\qquad
    \rho_j=|1-e(t)|^2\nu_j .
$$
Use normalized finite coefficients on the period $P_j$.
We claim $\rho_j$ converges weakly to a finite measure
$\rho$ with **no atom at any dyadic rational**, including
zero. Convergence holds for every varying choice of
$\theta$, with the same limit.

Indeed, for every fixed integer k the integrals
$\int |1-e(kt)|^2 d\nu_j$ tend to $4\mathfrak h_k/\sqrt\pi$
where $\mathfrak h_k$ is the displacement capacity at
translation k. This is the same fusion argument as (4)
for the pair $x,x+k$, by finite Parseval. We also have
$$
   \int |1-e(kt)|^2 d\nu_j\ll \sqrt{1+\log(2+|k|)}                 \tag{6}
$$
for all j and k, by GLOBAL §1 on translation differences,
using the trivial bound for $j\ll1+\log(2+|k|)$.
The measures are even for the ordinary signs. For
general phases use also that the imaginary part of
$\int e(kt)d\nu_j$ tends to zero by the same fusion
comparison, since the fused product and the independent
main term are real. Taking second differences in k
therefore gives limits of all Fourier coefficients of
$\rho_j$, with bounded total mass. This proves the
asserted convergence, by trigonometric approximation.

At zero a possible atom of $\rho$ contributes its
mass times $k^2$ to the integral of
$|1+e(t)+\cdots+e((k-1)t)|^2$. By (6) it vanishes.
Off zero the measures $\nu_j$ converge vaguely to
$\nu=|1-e(t)|^{-2}\rho$. Averaging (6) over
$1\le k\le 2^{l+3}$ gives
$$
            \nu(\{\|t\|\ge2^{-l}\})\ll\sqrt{1+l}
$$
by the geometric sum, where $\|t\|$ is distance to zero.
The bound on the limit also follows by applying (6)
directly to the continuous quotients against $\rho$.

Compute this same limit using $\theta=0$.
For pushforwards $D_r$ by multiplication by r,
$$
           2D_2\nu_j=\sqrt{j/(j-1)}(\nu_{j-1}+D_3\nu_{j-1})
                                  \quad (j\ge2).
$$
This follows on Fourier coefficients by splitting the
autocorrelation at shift $2k$ into even and odd starts.
The images have shifts k and $3k$ respectively and each
reference image is uniform. Passing to test functions
supported off zero gives $2D_2\nu=\nu+D_3\nu$ there.
If $a_l$ denotes the total $\nu$ mass of points of exact
denominator $2^l$, $l\ge1$, then $2a_{l+1}\ge2a_l$
since tripling permutes the set at level l. But
$\sum_{i=1}^l a_i\ll\sqrt{1+l}$ by the preceding bound.
All these masses vanish, proving the claim.

## 4. Removing the oscillation at each lower date

For $j\ge1$ set
$$
  J_j(u)=H_j(u)-Y_j(u)\Theta(2^ju)
                             +Y_{j-1}(u)\Theta(2^{j-1}u).
$$
In the cell $2^ju=x+t$ with integral x and $0\le t<1$,
$$
 \begin{split}
 J_j(u)={}&\tfrac12 V_j(x)+
     \sum_{\substack{s\ge1\\ x+s\ {\rm odd}}}
               f(s-t)\,[V_j(x+s)-V_j(x)]\\
     &+\mathbf1_{x\ {\rm odd}}\Theta((1+t)/2)
                                     [V_j(x-1)-V_j(x)] .         \tag{7}
 \end{split}
$$
Use the doubling identity and
$V_{j-1}(\lfloor x/2\rfloor)=V_j(2\lfloor x/2\rfloor)$.
For every K and $1\le j<m$ we have
$$
       \|J_j\|_{(m)}
                   \ll_K j^{-1/4}(1+m-j)^{-K}.                    \tag{8}
$$
For a detailed check, translate u by a small constant
times $2^{-m}$ so the difference multiplier is bounded
below on the enlarged band. This changes t by
$\delta\asymp2^{j-m}$. For the first term only cell
crossings matter, at quadratic norm
$O(\sqrt\delta\,j^{-1/4})$ by (6). For each difference
term its quadratic norm in x alone is bounded by
$O(j^{-1/4}(1+\log(2+|s|))^{1/4})$ by (6), still valid
on restriction to a parity class. Cell crossings cost
$O(\sqrt\delta\,j^{-1/4})$ after summing by the supremum
envelopes. Within a cell use the quadratic translation
bound SHARP (5) for $\Theta$. For f the change in
quadratic norm on $0<t<1-\delta$ is bounded both by
$O(s^{-2})$ and by every inverse power of $1+m-j$
using GRIDS (4) and boundedness. Taking the first
bound to power $3/4$ and the second to power $1/4$
gives summability even with the logarithmic factor.
This proves (8).

By (5), (8) and OCTAVES (3)–(4), for any fixed $R\ge4$
and large m, the negative profile on the enlarged band
is approximated by
$$
        \sum_{j=m-R}^{m+R} J_j(u)
                         +Y_{m+R}(u)\Theta(2^{m+R}u)              \tag{9}
$$
with error in band norm at most
$O_K(m^{-1/4}R^{-K})+o(m^{-1/4})$.
Indeed telescope the corrections through $m+R$.
The initial $Y_0\Theta(u)$ is negligible by the same
translation test with a fixed step function, and in
summing (8) one can first discard $j\le m/2$ using
a sufficiently large exponent.

## 5. Passing the endpoints

For fixed R, each term of (9) has negligible normalized
energy at the shrinking boundaries, in the sense that
the limsup as $m\to\infty$ of $\sqrt m$ times the
energy on
$$
        \left|\,|c|/2^m-b\,\right|<\eta,\qquad b=1,2
$$
tends to zero as $\eta\downarrow0$. We can include
all integer frequencies for this upper bound.

To see this, a function on the cells $2^ju=x+t$
of the form $M(x)g(t)$ has coefficient at c equal to
$$
      \widehat M(c\bmod P_j)
                    \int_0^1g(t)e(-ct/P_j)\,dt.
$$
For fixed $j-m$ the frequencies in question visit each
residue a bounded number of times and approach finitely
many dyadic points in the coordinate $c/P_j\bmod1$.
In (7) each difference term has $M$ a translate
difference of $V_j$ times a parity indicator. This
indicator adds only a possible shift by $1/2$ to its
spectrum. The scaled squared masses of the differences
converge to $|1-e(st)|^2|1-e(t)|^{-2}\rho$ with the
continuous value at zero, hence have no atoms at any
of those dyadic points by §3. The tails in s may be
removed uniformly by (6) and the inverse-square bound.

For the first term of (7), at nonzero dyadic points
use the assertion about $\nu$ directly. If $c/P_j$
approaches a nonzero integer in the real coordinate,
the integral with $g=1$ vanishes there to first order.
Thus its weighted energy is bounded by a constant
times $\rho_j$ near zero, which also has a vanishing
limit on shrinking neighborhoods. The real coordinate
cannot approach zero since $j-m$ is fixed and $b>0$.
For the last term of (9) the coordinate approaches
$\pm b/2^{R+1}$, nonintegral, so $\nu$ suffices.
This proves the assertion for (9) by weak convergence
against continuous majorants of small closed neighborhoods.

Now take R arbitrarily large using the error of (9).
The actual profile has vanishing normalized boundary
mass in the same successive limits, uniformly in the
phase. Sandwich the sharp band by smooth even tests
in §2 agreeing off those neighborhoods. Hence the
normalized sharp mass has a phase-independent limit.
Its value is $1/\sqrt\pi$ by summation in m and
the cumulative estimate SHARP (3). This proves (1).

## 6. The grade law on one octave

There is also a version of WINDOWS (2) at a **single m**.
With either definition of $A_m(z)$ there and
$Y=(N+S R)/\sqrt2$ the independent Gaussian and signed
Rayleigh combination in that note, uniformly on compact
real $\xi$ ranges and in $\theta$,
$$
    \boxed{\displaystyle
      \sqrt{\pi m}\,A_m(\xi/\sqrt m)
                          \longrightarrow \mathbb E e^{i\xi Y}.}   \tag{10}
$$
It suffices to use the first definition and integrate in
$\theta$ for the other. In particular conditionally on
the primitive octave in the second law,
$(2r-m)/\sqrt m$ converges in distribution to Y.

Here are the changes for the first definition. For a smooth
test in §1 use the first phase $\theta+z$ and second phase
$\theta-z$, with $z=\xi/\sqrt m$. Multiply the correlation
by $e^{-imz}$. At $a\le b$, subtract from the product in
(3), including that last phase, the reference
$e^{iz(2Q_A(X)-m)}$. This is the exact product at fusion,
since both final grades and signs agree. Its **unrestricted**
mean is
$$
   e^{iz(a+1)}(\cos z)^{A-1}
     = e^{-\xi^2/2}
         \left(1+\frac{i\xi(a+1)}{\sqrt m}\right)
                      +O_\xi((1+R)^2/m),
$$
by the odd first input. The original product restricted
to survival again has vanishing main term in FUSION (1)
since the signs are independent there. For the subtracted
reference on survival use the two kernels
$K_{A-1}^\pm$ of FUSION (1), with first count i and
$Q_A(X)=1+i$. The reference integrals under these kernels
times $\sqrt m$ equal, up to $O_\xi((1+R)m^{-c})$
for an absolute $c>0$,
$$
        2\,\mathbb E\big[(\pm(Z_2-Z_1))_+\,e^{i\xi Z_1}\big]
$$
for two independent standard normals. Indeed under the
product of two independent binomial laws at length A,
write $Z'_1=(2i-A)/\sqrt A$ and $Z'_2=(2j-A)/\sqrt A$.
The positive kernel times $\sqrt m$ inserts the weight
$2\sqrt{m/A}(Z'_2-Z'_1)_+$, and the negative one the
reverse difference. The exponential has argument
$\xi((2+a)/\sqrt m+\sqrt{A/m}\, Z'_1)$.
Use Stirling with polynomial logarithmic losses on
$|Z'_i|\le\log m$, Gaussian bounds outside and ordinary
Riemann approximation on the truncated square. The
integrand on that square has at most polynomial
logarithmic Lipschitz constant for bounded $\xi$.
This gives the claimed power error.

Weight these integrals by the two orientation capacities
of the pair and subtract. We thus have (2) with
$e^{-\xi^2/2} L_{ab}$ as leading term and a new
$m^{-1/2}$ coefficient independent of m and $\theta$,
continuous in $\xi$. For $b<a$ use conjugation after
changing the sign of $\xi$. All error estimates remain
uniform for bounded $\xi$, allowing smaller $\sigma$
and larger D. The argument in §2 therefore proves
existence of a continuous limiting transform for the
smooth test. Passage to the sharp band is uniform on
compact sets by Cauchy–Schwarz and the boundary estimates
of §5 at the two phases separately. The sharp limit
is continuous as a uniform limit there.

To identify it apply WINDOWS (2) on $M<m\le M+\lfloor
M^{1/2}\rfloor$ with $z=\xi/\sqrt M$. Over this range
$z\sqrt m\to\xi$ uniformly, so the common continuous
limit just proved must be $g_\xi(1)$ after the
normalization of (10). This proves (10).

In particular for the **finite frequency** law of
[LOCAL](LOCAL.md), fix $d\ge n^\delta$ and an individual
octave $j\to\infty$ with $|j-(n-2d)|=O(\sqrt d)$.
Then
$$
  \boxed{\displaystyle
    \Pr(D=d,\ m=j)
                     \sim \frac{\pi_{n-j}(d)^2}{\sqrt{\pi j}}.}   \tag{11}
$$
In the grade-retaining law conditional on that event,
$(2r-j)/\sqrt j$ tends to Y. Indeed apply LOCAL (4)
at $l=j$ with (1) and (10). The leading probability
has order $1/(d\sqrt j)$, and the errors in LOCAL (4)
are smaller by choosing $\epsilon$ small and B large
in terms of $\delta$.

## 7. Sampling the two integer coordinates without the profile

For either experiment of NORMAL §1, (1) and SHARP imply
the full lattice approximation
$$
   \boxed{\displaystyle
    \sum_{j=0}^n\sum_{d\ge0}
       \left|\Pr(m=j,D=d)-u_j\pi_{n-j}(d)^2\right|=o(1),
                     \qquad u_j=4^{-j}\binom{2j}j .}              \tag{12}
$$
In fact the model after summation over c at fixed j
uses the octave energy in place of $u_j$. Its difference
is $o(u_j)$ as $j\to\infty$, uniformly in the phase.
Now $\sum_d\pi_{n-j}(d)^2=u_{n-j}$ and
$\sum_{j=0}^n u_j u_{n-j}=1$, with each fixed j contributing
$o(1)$. This proves (12). Thus the following exact
probability law gives vanishing total variation error
on the two integer coordinates.

1. Draw j with the discrete arcsine probabilities
   $u_j u_{n-j}$.
2. Given j draw d with probabilities
   $\binom{n-j}d^2/\binom{2(n-j)}{n-j}$.

This removes the stationary character constants for these
two observations only. It does not give the individual
Fourier phases or control the signed interval sum.
