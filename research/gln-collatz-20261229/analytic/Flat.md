# The nominal spectral density is exactly constant

**Explore · PROPOSED · source-qualified.** We evaluate the
universal measure of [Nominal](Nominal.md), using its inputs
and [Spectrum](Spectrum.md). For the main identity we need
no moving-shift estimates from [Dilation](Dilation.md).
The essential property of the stationary density f is its
exact real affine equation. It leaves an oscillation in just
one ternary digit plus a dyadic difference. Fixed-shift
disagreement limits are unchanged after prescribing that digit.

## 1. Formula

With the notation of (N1)–(N2) and unit circle Lebesgue
measure $du$,
$$
  \boxed{\quad \mathcal D=\tfrac12\,du,\qquad
      \lim_{M\to\infty}\frac1{\sqrt M}
        \sum_{1\le |n|<2^M} n^2|\widehat P_F(n)|^2
             =\frac{(\ln 2)^2}{4\pi^2}\,K\,p(1-p).\quad}          \tag{F6}
$$
Thus the **whole** rotation circle has the same intensity
at the nominal samples. The estimate of
[PR 239, Wider (1)][wider] on shrinking arcs at zero is
consistent with (F6). Under the additional inputs of
[Rotation arcs](RotationArcs.md) one also has its moving
local limit (A6) with $g=1/2$, uniformly at all centers.
We only compute the nominal density here. The raw residual
uses a different observation before periodization.

The right side for the success mark still involves the
unknown p. A liminf zero in (F6) would imply ordinary
Collatz. We have no such upper bound.

## 2. A decomposition with a single trit

In §§2–4 work with a Boolean F invariant above a fixed
cutoff, to allow the comparison mark of visits to 5.
Use $F_0(s)=F(\lfloor s\rfloor)$ at large s, and write
$\Delta U(s)=U(s)-U(s/2)$. For clarity use this notation
on the physical line for the signals of Nominal,
$$
 \begin{split}
 A_F(s)&=2\sum_{z>0\ \mathrm{odd}} F(z)f(z-s),\\
 J_F(s)&=\sum_{z>0}F(z)f(z-s),\\
 W_F(s)&=(1+k(s))F_0(s),\\
 L_F(s)&=A_F(s)-\Delta W_F(s),\\
 \mathcal R_F(s)&=L_F(s)-\tfrac12 L_F(s/2)-\tfrac12 L_F(3s/2).
 \end{split}
$$
Here k is the mean-zero periodic function of (N3).
In particular $\mathcal R_F(s)=R'(\log_2 s)$ at large s.
Set
$$
 \chi(z)=3{\bf1}_{z\equiv2\bmod3}-1,\qquad
 Z_F(y)=\sum_{z>0}\chi(z)F(z)[f(z-y)-f(2z-2y)].
$$
Write the suffix 1 on these functions for the constant
mark one. In all identities we work at sufficiently
large arguments and almost everywhere. The real
stationary equation of [PR 229, Density][density] is
$$
         f(t)=f(2t)+\tfrac13 f((2t-1)/3).
$$
All sums converge absolutely by the inverse-square bound.

Put $y=3s/2$. At every term of $A_F(s)$ in its support
we may take one odd step to z and preserve the label.
Its input is $(2z-1)/3$, with $z\equiv2\bmod3$.
The affine equation gives
$$
       A_F(s)=6\sum_{z\equiv2\bmod3} F(z)
                                   [f(z-y)-f(2z-2y)].
$$
The nonoscillatory part of the right hand side uses
$2\sum_z F(z)f(2z-3s)=2J_F(3s)-A_F(3s)$ by the even
step. Therefore
$$
       A_F(s)-A_F(3s)=2Z_F(y)-2\Delta J_F(3s).                   \tag{F7}
$$

At the constant mark $A_1(s)=1+k(s)-k(s/2)$ by (N3)
and $J_1$ is one-periodic of mean one. Hence
$$
 Z_1(y)=\Delta H(y),\qquad
 H(y)=\tfrac12[k(2y/3)-k(2y)]+J_1(2y)-1 .
$$
The expression on the right for H is periodic of period
$3/2$ and has mean zero, using the periodic extension
of $J_1$ from large arguments. We claim
$$
                 H(y)+H(y+1)+H(y+2)=0.                          \tag{F8}
$$
Indeed $Z_1$ has that property by shifting z in its sum
and averaging the trit. If h denotes the sum in (F8),
summing the expression $\Delta H$ gives
$h(y)=h(y/2)$, since $0,1/2,1$ permute $0,1,2$
modulo $3/2$. The two sides agree everywhere up to null
sets by periodicity. Invariance under doubling gives a
constant by Fourier series on that period, and the mean
is zero. This proves (F8).

Now set
$$
 \begin{split}
   Z_F^\circ(y)&=Z_F(y)-\Delta(H F_0)(y),\\
   D_F(s)&=\tfrac12[L_F(s)+L_F(3s)-W_F(s)+W_F(3s)]
                         -J_F(3s)+H(y)F_0(y).
 \end{split}
$$
Both expressions vanish identically at the constant
mark. From (F7) and the identity
$2\mathcal R_F(s)=L_F(s)-L_F(3s)+\Delta[L_F(s)+L_F(3s)]$
we get
$$
                 \mathcal R_F(s)=Z_F^\circ(3s/2)+\Delta D_F(s).
                                                                    \tag{F9}
$$

## 3. The vanishing correlation

Let $s=2^{l+v}$, $0\le v<1$, and take integer $l\to\infty$.
For **every fixed** pair $h\in\mathbb Z,\ q\ge1$,
$$
   \sqrt l\int_0^1 Z_F^\circ(3s/2)\,
                         \mathcal R_F(2^h3^q s)\,dv
                           \longrightarrow 0 .                   \tag{F10}
$$
We give the clock and congruence details. The individual
label terms at the arguments in (F10), and also in
$D_F(s)$, can be treated as follows.

1. All three functions are linear combinations of labels
   with coefficients summing to zero. Their arguments have
   underlying coordinates given by fixed dyadic multiples
   of nonnegative powers of three times s. At a coordinate
   z one uses $F(\lfloor z\rfloor+c)$ for bounded offsets
   or for nonnegative c with coefficient
   $O((1+c)^{-2})$. Equivalently use differences from a
   single base label in each combination, since the
   coefficients sum to zero. By Pair (P) at a fixed
   common chart after initial dyadic divisions, the
   probability of a difference from that base is
   $O((1+\sqrt{\log(2+c)})/\sqrt l)$ with the ratios fixed.
   To see this choose a common base $m+w$,
   $m\in\mathbb Z$, $0\le w<1$, so all coordinates are
   of the form $2^i 3^g(m+w)$ with $i,g\ge0$ fixed.
   For each label run i steps. Its chart has slope
   $3^{g+Q_i}$ on m and integer intercept $O(1+c)$.
   The smaller-grade chart has odd slope and can be
   the reference in Pair (P). Complete periods of
   $\lfloor l/3\rfloor$ low bits suffice as in (N5).
   Thus all three signals have $L^2(dv)$ norms
   $O(l^{-1/4})$ and are uniformly bounded. Truncating
   the difference sums at offset J costs $o_J(1)$
   after the scaling in (F10), using the scaled first
   moment bounds and the summable tails. These estimates
   also apply to $D_F(s)$ paired with any one fixed
   translate of $\mathcal R_F(s)$.

2. For (F10) specifically, choose the common base from
   $y=3s/2=2^a(m+w)$ with a fixed large enough integer
   $a\ge1$ to clear all dyadic denominators. The second
   signal has underlying scales given by
   $2^{h+1}3^{q-1}y$ and fixed positive or negative
   powers of two and nonnegative powers of three
   multiplying that argument. Here $q\ge1$ matters.
   Enlarge a to ensure the coefficient of m in each
   coordinate is an even integer. At fixed w the offsets
   in the affine labels are independent of m, including
   any parity restriction on summation. Every coefficient
   in the **second** signal is independent of m, by
   periodicity of k and the fixed fractional parts.
   In the first signal each coefficient has **zero mean**
   over $m\bmod3$. Indeed the coefficient from
   $\chi(\lfloor y\rfloor+c)$ has this property since
   $2^a$ is a unit modulo three. Those from H at y
   and $y/2$ do also by (F8), since the increments
   $2^a,2^{a-1}$ permute the three integer shifts
   modulo the period. Subtracting a base label in each
   term preserves these coefficient properties on
   truncation.

3. At fixed residue $r\bmod3$ each scaled squared
   disagreement limit for any two of the finitely
   many labels is independent of r. After the initial
   divisions the charts are $3^{g_i}m+d_i$, with
   fixed exponents and intercepts. Put $m=3b+r$.
   In (S2) the slopes now have grades $g_i+1$ and the
   intercepts are $3^{g_i}r+d_i$. Both increases in
   initial grades cancel in their difference. On the
   binary experiment $3X+r$ is Haar for every r, so
   the limiting tape mean is unchanged. The log-weighted
   version of (S2) follows exactly as in Spectrum §2.
   Its conditional normalization is the same at all
   residues. More explicitly at each fixed w the Jacobian
   $1/((m+w)\ln 2)$ can be replaced by $1/(m\ln 2)$
   and after $m=3b+r$ by $1/(3b\ln2)$ at negligible
   cost in total. All breakpoints determining the
   integer offsets are finite in number at fixed J.
   One may integrate the bounded coefficient functions
   in w on those pieces. The partial end cells cost
   $O_{h,q,a}(\sqrt l\,2^{-l})$.

Finally the product of the two zero-sum label combinations
is minus one half the sum over cross pairs of the products
of their coefficients times the squared label disagreements.
By points 2–3 its scaled limit is zero on averaging the
three residues. Removing the cutoff J proves (F10).
The same argument through fixed charts, without requiring
the zero trit mean, proves the existence of
$$
       d_h=\lim_{l\to\infty}\sqrt l
             \int_0^1 D_F(s)\mathcal R_F(2^h3^q s)\,dv          \tag{F11}
$$
for each fixed $h,q$. For this last calculation take the
base from s itself, clearing all dyadic denominators
and splitting at trit residues if needed.

## 4. Removing the dyadic difference

Use the mark of visiting 5 so $V>0$. Let b be the array
of Nominal §4. From (S7) for this array, (F9)–(F11) give
$$
                   KV b(h,q)=d_h-d_{h+1}.
$$
In the second term change the reference octave from l to
$l-1$ before applying (F11). By (S8) the two one-sided
limits of $d_h$ as h tends to either infinity exist.
They are both zero. Indeed for any fixed interval I of N
consecutive integers,
$$
                        \left|\sum_{h\in I}d_h\right|\ll\sqrt N.
$$
To see this use Cauchy–Schwarz in (F11). The first factor
has norm $O(l^{-1/4})$ by point 1 of §3. The sum of the
second factors has squared norm in limsup after scaling
by $\sqrt l$ bounded by
$KV\sum_{h,h'\in I}|b(h'-h,0)|=O(N)$ by (S7)–(S8).
The constants are independent of I since the octave
limit is taken first. Average over longer intervals on
each side to prove both zero limits.

Thus $\sum_h b(h,q)=0$ for every $q\ge1$, and also for
negative q by symmetry. By Nominal §4 these are the
nonconstant Fourier coefficients of $\mathcal D$, so
it is a constant multiple of Lebesgue measure.

For completeness this multiple is $1/2$ even without the
extra estimates of Dilation. Use the smooth test $f_N$
of Spectrum §5 with width $\delta$. At fixed q Taylor
expand it in h at $-\gamma q$. The constant term in the
sum against b contributes only $\sum_h b(h,0)$. The
first moments $\sum_h h b(h,q)$ need not be estimated
individually here. Indeed
$b_q(t)=\sum_h b(h,q)e(ht)$ is positive definite in q
for every t by Spectrum §3. Since $b_q(0)=0$ for every
$q\ne0$, we give a separate bound on the summed linear
terms below.

Put $\alpha_q(t)=e(\gamma qt)b_q(t)$. These coefficients
are still positive definite in q and hence are the
Fourier coefficients of a finite positive circle measure
$\nu_t$. By (S8) their first two derivatives are bounded
uniformly in q, since those derivatives weight b by
powers of $h+\gamma q$. We just showed
$\nu_0=\mathcal D$ is a constant times Lebesgue measure.
For every fixed smooth compactly supported function w,
$$
             \left|\sum_q w(q/N)\alpha'_q(0)\right|
                                    \ll_w\sqrt N.                \tag{F12}
$$
Indeed $W_N(u)=\sum_q w(q/N)e(qu)$ is bounded by
$C_w N/(1+N^2\|u\|^2)$ by two summations by parts.
A positive majorant is
$V_N(u)=C'_w N\sum_{j\in\mathbb Z}(1+N^2(u+j)^2)^{-1}$,
with integral $O_w(1)$ and absolute Fourier sum $O_w(N)$.
For the latter bound use the integral bound for each
coefficient and two integrations by parts at $|q|>N$,
since the second derivative has integral norm $O_w(N^2)$.
The absolute Fourier sum of $W_N$ is also $O_w(N)$.
The nonnegative functions of t given by integrating
$V_N\pm\Re W_N$ and $V_N\pm\Im W_N$ against $\nu_t$
therefore have value $O_w(1)$ at zero and second
derivative $O_w(N)$. Their first derivatives at zero
are $O_w(\sqrt N)$ by Taylor at $t=\pm1/\sqrt N$.
Subtract and combine to obtain (F12).

In the Taylor expansion of $f_N$ above, the linear
terms sum to
$$
  \frac1{2\pi i\delta N}\sum_q
         \chi_0'\left((2-\gamma)q/(\delta N)\right)
                \psi(q/N)\alpha'_q(0),
$$
where $\chi_0$ is the smooth cutoff called $\chi$ in
Spectrum §5. This is $o_\delta(1)$ by (F12). The quadratic
remainder sums to $O_\delta(1/N)$ by (S8).
Consequently $\sum_h b(h,0)$ is the limit of the full
test sum. By (S13) this is $1/2+O(\delta)$ for every
small fixed $\delta$, proving (F6).

[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[wider]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/WIDER.md

## 5. A finite deadline version of the physical test

For the success indicator one can test the same constant
without evaluating any infinite-time label or nominal
profile. This uses the finite deadline comparison in
[PR 251, Local law §6][local]. The resulting criterion
has successive limits. Local law itself already gives a
simpler finite criterion using one displacement. The
following records how to transfer its deadline estimate
to our stationary interpolation, where the displacements
include **different slopes**.

At integer l use the computable mark
$$
      F_l(x)=\frac1l\sum_{t=5l}^{6l-1}
                   {\bf1}_{x\text{ hits }1\text{ by }t}.
$$
At $s=2^{l+v}$ define $\mathcal R_{l,J}(s)$ as in
[Dilation (D8)](Dilation.md) for the nominal residual,
with $x=s/2$, labels $F_l$ and offsets restricted to
$-1\le c\le J$. The coefficients are those for an
exactly invariant mark. Use this same rule at $2^h s$
with **unchanged** l. Then
$$
 \lim_{H\to\infty}\lim_{J\to\infty}\lim_{l\to\infty}
 \sqrt l\sum_{|h|\le H}\int_0^1
       \mathcal R_{l,J}(s)\mathcal R_{l,J}(2^h s)\,dv
                          =\tfrac12 Kp(1-p).                    \tag{F13}
$$
The word finite applies to the trajectory tests. As
before the real coefficients use the stationary density,
and (F13) provides no certified error for a quadrature.

To see this, set $D_l=F_l-F$ for the true success mark F.
For m uniform on any interval of size comparable to
$2^l$ and at distance comparable to $2^l$ from zero,
at every fixed displacement c,
$$
          \mathbb E|D_l(m+c)-D_l(m)|^2=o(l^{-1/2}).
$$
Indeed for a single deadline the absolute difference of
the two label errors is precisely the indicator that the
disagreement status changes, because an actual miss of
the target cannot be reported as a hit. Use the probability
estimate in Local law §6, covering the interval by a
bounded number of whole octaves. Its bound is uniform
for these deadlines by the sequence criterion. Average
over deadlines and use convexity. The same upper bound
applies after restriction to either parity or a fixed
residue modulo three, by positivity and bounded density
loss.

Moreover $|D_l(x)-D_l(Tx)|\le1/l$ by telescoping the
deadlines. Hence the same squared estimate holds for
$D_l(3m+c)-D_l(m)$ by using successively
$$
            3m+c,\quad 3m+2,\quad 2m+1,\quad 2m,\quad m .
$$
The first and third links are fixed displacements, and
the others are one T step in one direction. This proves
the replacement in (D8) at every fixed J and h, with
norm cost $o(l^{-1/4})$. The true truncated expressions
have norm $O_{J,h}(l^{-1/4})$ by Pair (P), so products
are admissible. Their scaled limits exist by the same
fixed-chart argument as (F11). Sending J to infinity
removes the tails by the inverse-square bound and
(N5) with the grade-one version in Dilation §2.
Finally apply (S7) and $\sum_h b(h,0)=1/2$ proved above.
This proves (F13).

[local]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md
