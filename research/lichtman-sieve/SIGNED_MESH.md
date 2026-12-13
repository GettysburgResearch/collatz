# A finite signed test at a change of denominator

**PROPOSED written theorem, conditional on the indicated mesh theorem.**
The test uses only negative input numerators and a finite run on
positive odd endpoints. It detects any failure on positive integers,
including a cycle. It does not prove the necessary sign.

We use the shortcut map $T(2v)=v$, $T(2v+1)=3v+2$, and
$S(y)=\operatorname{oddpart}(3y+1)$ on odd integers of either sign.
Set $\operatorname{oddpart}(0)=0$ and $S(0)=0$.
On a nonzero signed integer, oddpart divides out the largest power
of two without changing sign.

## 1. The test

For odd p of either sign and $r\ge0$, start with p and perform
$$
          p\longmapsto\operatorname{oddpart}(p+3^{j-1})
                    \qquad(j=r,r-1,\ldots,1).
$$
Zero is absorbing. Denote the result by $A_r(p)$. We are iterating
the odd map on $p/3^r$ using the **assigned** denominator until it
clears. All subsequent steps are ordinary integer steps.

For a positive odd integer y put $g(y)=v_2(3y+1)$ and
$$
 B_N(y)=\left[\,\frac4N\sum_{i=0}^{N-1}
                     (2-\min(3,g(S^i y)))\,\right]_0^1 ,
 \qquad [v]_0^1=\max(0,\min(1,v)).
$$
Set $B_N=0$ on nonpositive arguments. These are bounded finite
tests. Define for a fixed positive integer h
$$
\begin{aligned}
 c_h(p)&=\sum_{j=0}^h(-1)^{h-j}{h\choose j}
                            3^j\mathbf1_{3^j\mid p},\\
 X&=2^{2r+a\sqrt{2r}},\quad N=r^{h+1},\quad U=u_1+\cdots+u_h,\\
 D_{h,r}(a)&=\int_{[0,1]^h}\frac{2}{2^U X}
       \sum_{\substack{0<p\le2^U X\\p\ {\rm odd}}}
                c_h(p)\, B_N(A_r(-p))\,du_1\cdots du_h .
\end{aligned}
$$
The smoothing is in the upper cutoff only. For example at $h=1$
the integral gives each odd p through $2X$ the explicit weight
$$
 \frac2{\log 2}\left(\frac1{\max(p,X)}-\frac1{2X}\right)
                         (3\mathbf1_{3\mid p}-1).
$$
At $a=0$ this gives a rational sum times $1/\log 2$.

Write $\phi,\Phi$ for the standard normal density and distribution
function and $\kappa=2-\log_2 3$. The probability $\pi$ on the
positive odd integers is specified below. If E is the set of positive
odd integers that never reach one, then for every fixed real a
$$
 \boxed{\displaystyle
    (2r)^{h/2} D_{h,r}(a)\ \longrightarrow\
          -\kappa^h \phi^{(h-1)}(a)\,\pi(E).}                 \tag{1}
$$
In particular $\limsup_r\sqrt{r}\,D_{1,r}(0)\ge0$ is equivalent
to positive Collatz. The derivative at any order here comes from
the same signed difference, including the exact residue classes.
Before applying the sieve, for any $N=N(r)\to\infty$ we also have
$$
 \boxed{\displaystyle
   \frac2X\sum_{\substack{0<p\le X\\p\ {\rm odd}}} B_N(A_r(-p))
          \ \longrightarrow\ \Phi(-a)\,\pi(E).}             \tag{2}
$$

**Input.** The only prior Collatz result assumed for (1) and (2)
is the following fixed-interval statement from
[PR 229, Meshes (3)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Meshes.md)
and [Density (1)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
including their external inputs. See also
[PR 233, Real trace (3)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/REAL_TRACE.md)
for another conditional derivation. These are unreviewed written
arguments. For any fixed bounded interval $I\subset(0,\infty)$ of
positive length, we assume
$$
 \frac{2}{3^m|I|}\sum_{\substack{q>0\ {\rm odd}\\q/3^m\in I}}
               \delta_{A_m(q)}
        \ \longrightarrow\ \pi
               \qquad\text{in sum norm as }m\to\infty .       \tag{M}
$$
Here $\pi(y)=2f(y)>0$ with f the specified real density of
$\sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)}$ for independent
$G_i$ of probabilities $2^{-g}$ at positive integers g. We need
no rate, no growing intervals and no version of (M) on the negative
half-line. Uniformity for intervals of length $\ge b>0$ contained in
$(0,C]$ follows by approximation by finitely many intervals with
endpoints on a fine fixed grid. An endpoint displacement $\epsilon$
costs $O((\epsilon+3^{-m})/b)$ by direct counting.

**Method.** Compare two calculations of the same input sum, as in
[Lichtman, §§1–2](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
Here a trit divisibility filter is also a difference of denominator
depths. The filter kills every lower-order term in a smoothing
calculation. We use no comparison of Frobenius eigenvalues. The
assigned-denominator arithmetic is from the papers above. For a
different sieve in the Fourier index see
[PR 237, Split](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/kernel/SPLIT.md).

## 2. Two exact calculations

On any positive odd y,
$$
 B_N(y)\to\mathbf1_E(y),\qquad
 |B_N(S^j y)-B_N(y)|\le8j/N .                                 \tag{3}
$$
The second estimate is the change in a bounded moving average.
Reaching one gives eventual gaps two. On a path outside one
every odd state is at least three, so
$$
  1\le S^Ny\le y(10/3)^N\,2^{-\sum_{i<N}g(S^i y)}.
$$
Since $\log_2(10/3)<7/4$, the expression before clipping in $B_N$
is eventually above one. The moving-average estimate holds on the
nonpositive axis as well because S preserves it.

Whenever $3^j\mid p$, $0\le j\le r$, we have
$$
             A_r(p)=S^j A_{r-j}(p/3^j).                       \tag{4}
$$
Indeed the common factor $3^j$ survives removal of powers of two
through the first $r-j$ steps. The remaining steps on a numerator
$3^j y$ give exactly the j integer odd steps, including absorption
at zero. For a test $|b|\le1$ put
$$
     H_l(Y;b)=\frac2Y\sum_{0<p\le Y,\ p\ {\rm odd}} b(A_l(-p)).
$$
We have $|H_l|\le2$ at every positive real Y. By (3) and (4)
the integrand of $D_{h,r}$ differs from
$$
       \sum_{j=0}^h(-1)^{h-j}{h\choose j}
                     H_{r-j}(2^U X/3^j;B_N)                    \tag{5}
$$
by $O_h(1/N)$. This holds pointwise in U. In particular the error is
$o(r^{-h/2})$. No assertion of independence of the numerator trits
is being used.

We calculate H a second way. Read a string of i positive gaps
$g_1,\ldots,g_i$ in chronological order, $i\le l$, and put
$$
 s_i=\sum_{j=1}^i g_j,\quad w_i=3^i2^{-s_i}Y/3^l,\qquad
 R_0=0,\quad R_i=(3R_{i-1}+1)/2^{g_i}.
$$
In an ideal experiment take the gaps independent with
$\Pr(G_j=g)=2^{-g}$, writing $S_i$ for their sum in this
experiment. We always write $S^j y$ with a superscript for
ordinary odd iterates. A specified string has probability
$2^{-s_i}$. Its exact numerator images q under the first i
assigned steps are all the signed odd integers in
$$
              q/3^{l-i}\ \in\
                    [R_i-w_i,R_i).                             \tag{6}
$$
Indeed reversing gap g at depth j recovers the unique previous
numerator $2^g q-3^{j-1}$, odd, with the prescribed valuation.
No zero is reached on these finite prefixes. The real affine
formula proves the interval and its endpoint convention.
Consequently the actual mass for an individual string, with the
normalization $2/Y$, differs from $2^{-s_i}$ by $O(1/Y)$.
This is valid at variable i on any prefix-free collection.
Exceptional inputs, including early zeros, can be charged by
subtracting the retained mass from $1+O(1/Y)$.

The following estimates for the ideal experiment will be used.
With $\gamma=\log_2 3$,
$$
 \mathbb E\sqrt{R_i}\ll 1,\qquad
 \Pr(|S_i-2i|>t)\ll\exp(-c\min(t^2/i,t)).                     \tag{7}
$$
The square root subadditivity estimate uses the contraction
$\sqrt{3}\sum_{g\ge1}2^{-3g/2}<1$, and the second inequality
follows by the exponential moment of a geometric gap near zero.

## 3. Two ends of the transition

For tests $|b|\le1$ vanishing on nonpositive arguments,
uniformly over b we have, as $m\to\infty$,
$$
 \begin{array}{ll}
  H_m(Y;b)=o(1) & \log_2Y\ge 2m+m^{.98},\\
  H_m(Y;b)=\pi(b)+o(1) &
            \gamma m\le\log_2Y\le 2m-m^{.98}.                 \tag{8}
 \end{array}
$$
For the high range take all m gaps and retain
$|S_m-2m|\le m^{.98}/2$ and $R_m\le2^{m^{.98}/4}$. Their ideal
mass tends to one by (7). The interval in (6) has length
$\ge2^{m^{.98}/2}$ and the actual relative rounding error on
each string tends to zero uniformly. Its positive part has
negligible relative length. Thus all the remaining mass costs
$o(1)$.

For the low range let $K>3$ be fixed. On the infinite ideal
experiment put
$$
 Z_i=S_i-\gamma i,\quad L=\log_2(Y/3^m),\quad
 \tau=\inf\{i: Z_i\ge L+K\}.
$$
The drift is $\kappa>0$ and $w_i=2^{L-Z_i}$. In particular
$\tau<\infty$ almost surely. For $i=m-\lfloor m^{.9}\rfloor$
we have $\mathbb E Z_i\ge L+K+\tfrac12m^{.98}$ eventually.
Thus $\tau\le i$ except with probability $o(1)$ by (7).

We give details on the location of the stopped interval.
For any interval of length one the expected number of visits
by the unrestricted walk $Z_j$ is bounded absolutely. Condition
on the first visit and sum the probabilities that future partial
sums lie in $[-1,1]$ using (7). Hence
$$
  \mathbb E\sum_{j<\tau}2^{Z_j-L-K}\ll1,\qquad
  \mathbb E R_\tau\ll1,                                       \tag{9}
$$
by the identity $R_i=\frac13\sum_{j<i}w_i/w_j$.
For a prescribed j before the stop, the probability of crossing
on the next gap is at most $C2^{Z_j-L-K}$. Landing more than
M above the threshold has the additional factor $O(2^{-M})$.
Consequently $\Pr(w_\tau<2^{-K-M})\ll2^{-M}$.
The probability of crossing from $w_j>1/3$ is $O(2^{-K})$,
by restricting the first sum of (9) to $Z_j<L+\log_2 3$
and using the same unit-interval bound. Off that event
$$
       R_\tau-w_\tau
         =2^{-G_\tau}(1+3R_{\tau-1}-3w_{\tau-1})\ge0 .
$$
We may omit the point zero in (6) as q is odd.

Thus with probability as close to one as desired by choosing
K, M and C large, then m large, the stop occurs with
$m-\tau\ge\lfloor m^{.9}\rfloor$, and the interval (6) lies
in $(0,C]$ up to its left endpoint and has length at least
$2^{-K-M}$. These good prefixes are prefix-free. Each corresponding
numerator interval has length at least $2^{-K-M}3^{m-\tau}$.
Its relative rounding error tends uniformly to zero. Applying
(M) with $m-\tau$ remaining steps gives $\pi(b)+o(1)$ uniformly
as its normalized average. The omitted labels have total mass
bounded by the omitted ideal probability plus $o(1)$, by (6).
Letting the exceptional probability decrease to zero proves (8).
This argument uses the fixed-interval theorem only after the
actual transition to positive values.

## 4. A long prefix leaves a shorter unknown test

For $0\le j\le h$ set
$$
 m=\lfloor r^{.505}\rfloor,\qquad n=r-h-m,\qquad
 F_m(v)=H_m(2^v;b).
$$
Fix a, and allow t in any fixed bounded interval. For every A,
uniformly in $|b|\le1$,
$$
 H_{r-j}(X2^t;b)
     =\mathbb E F_m(\log_2 X+t-S_{n+h-j})+O_{A,h,a}(r^{-A}).
                                                                    \tag{10}
$$
Here and below a bound uniform in bounded t can also depend on
the bound for t. Apply (6) with $i=n+h-j$. Restrict to
$$
             |S_i-2i|\le m/10,\qquad R_i\le2^{m/10}.
$$
The omitted ideal mass decays faster than every power of $1/r$
since $m^2/r\gg r^{.01}$. The numerator interval has length
$Y'=X2^{t-S_i}\ge2^{1.8m}$ eventually. Translating it from its
actual location to $[-Y',0)$ changes an average by
$O((1+3^m R_i)/Y')$, exponentially small in m. Its mass
relative to the ideal string weight is $1+O(1/Y')$. The
subtraction argument after (6) now controls all missing labels.
This proves (10).

The threshold region in (8) has width $O(m^{.98})=o(\sqrt r)$.
For $j=0$ in (10), the central limit theorem for $S_{r-m}$
therefore gives (2), since $\pi(B_N)\to\pi(E)$ by (3) and
bounded convergence. Indeed the low side corresponds to a
geometric sum **above** its mean by at least
$a\sqrt{2r}+m^{.98}$. The far tail where the argument of $F_m$
is below $\gamma m$ has negligible probability by (7).

## 5. Differentiating without differencing the unknown errors

Write $p_s=\Pr(S_n=s)$, extended by zero to all integers.
Let $\Delta p_s=p_{s+1}-p_s$. For fixed $h\ge1$ we use
$$
 \begin{aligned}
 \|\Delta^h p\|_1&\ll_h n^{-h/2},\\
 (2n)^{(h+1)/2}\Delta^h p_s
    &=\phi^{(h)}((s-2n)/\sqrt{2n})+o(1)
                       \quad\text{uniformly in }s .            \tag{11}
 \end{aligned}
$$
For completeness, the second formula holds also for $h=0$.
The characteristic function of a gap is $e^{it}/(2-e^{it})$.
After centering at two it is $1-t^2+O(|t|^3)$ near zero, and
on $[-\pi,\pi]$ its modulus is at most $e^{-ct^2}$.
In Fourier inversion the difference multiplier is
$(e^{-it}-1)^h$. Setting $u=t\sqrt{2n}$ leaves the Gaussian
inversion for the h-th derivative by dominated convergence
with an integrable majorant $C_h(1+|u|^h)e^{-c'u^2}$.
The error in the kernel norm gives uniformity in s. For the
first bound, $p_s=2^{-s}{s-1\choose n-1}$ for $s\ge n$
is unimodal, so its first difference has sum norm twice its
maximum. Split n into h nearly equal parts, take one first
difference on each convolution factor and multiply their
norm bounds.

Let $J F(v)=\int_0^1 F(v+u)\,du$, $\ell=\log_2 X$, and
$$
             P(v)=\mathbb E(J^h F_m)(\ell+v-S_n).
$$
The function has h-th derivative almost everywhere given by
$$
             P^{(h)}(v)=\sum_s(\Delta^h p_s)F_m(\ell+v-s).
                                                                    \tag{12}
$$
This follows by repeating $(JF)'(v)=F(v+1)-F(v)$, moving
each difference onto the lattice law by shifting its index.
Lower derivatives through $h-1$ are locally absolutely continuous.
Use the displayed right side as representative in integrations.
It is $O_h(r^{-h/2})$ at every v. Uniformly for v in bounded
intervals, and for the test $b=B_N$,
$$
       (2r)^{h/2}P^{(h)}(v)\longrightarrow
                    -\pi(E)\phi^{(h-1)}(a).                     \tag{13}
$$
To see this, replace $F_m(\ell+v-s)$ by
$\pi(B_N)\mathbf1_{s>\ell+v-2m}$. Outside the threshold and
the lower tail of the argument, (8) gives an $o(1)$ error
against the scaled sum norm in (11). The threshold costs
$O_h((1+m^{.98})/\sqrt r)$ by the second bound. The tail
$\ell+v-s<\gamma m$ costs less than any inverse power by (7)
applied to s and its bounded translates. The remaining sum
telescopes to
$$
 -\pi(B_N)\Delta^{h-1}p_{\lfloor\ell+v-2m\rfloor+1}.
$$
Use (11) and $n/r\to1$. This is why no rate for (M) is needed
even for a high-order sieve.

Finally let $\mathcal A P(v)=P(v-\gamma)$ and
$\mathcal B P(v)=\mathbb E P(v-G)$ for a fresh geometric gap.
By (5) and (10) the smoothed sum equals
$(\mathcal A-\mathcal B)^h P(0)+o(r^{-h/2})$. For independent
gaps this is the expectation of the oriented integral
$$
   \int_{-G_1}^{-\gamma}\cdots\int_{-G_h}^{-\gamma}
            P^{(h)}(v_1+\cdots+v_h)\,dv_h\cdots dv_1 .
$$
The scaled absolute value is bounded by
$C_h\prod_i|G_i-\gamma|$, integrable by independence.
Equation (13) and $\mathbb E(G-\gamma)=\kappa$ now give (1).

**Open.** The signed lower bound in §1 has not been proved.
The denominator difference smooths the ordinary endpoint law
without discarding its contribution. Any cancellation argument
must retain the term of order $r^{-1/2}$, or prove that its
coefficient is zero.

