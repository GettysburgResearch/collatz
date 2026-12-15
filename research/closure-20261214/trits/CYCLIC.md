# Separating cycles and escapes in the one-bit test

**PROPOSED written theorem, source-qualified.** The constant in
[UPPER](UPPER.md) can be bounded from **both** sides by
component densities. In the absence of escapes there is an
exact limit even before averaging and at every sufficiently
late date. In particular the aggregate in UPPER detects the
ordinary density of failures up to absolute constant factors.

Use [ANTIPHASE](ANTIPHASE.md), [ENTRANCE](ENTRANCE.md),
[ONE](ONE.md), [UPPER](UPPER.md) and their analytic inputs,
including [AFFINE (1)][A], [PAIR (1)][P], the [coalescing
grade limit][G] and [RECORD_CONES][E]. The conclusions do
not prove that all orbits are bounded.

## 1. Result

For $C$ a component with a cycle let $p_C$ be its natural
density and $\alpha_C$ the odd fraction on that shortcut
cycle. Let $p_\infty$ be the density of starts with unbounded
orbit. All these densities exist and sum to one by the
ordinary component results used in [WINDOW](WINDOW.md).
Write
$$
 m=\sum_{C\ \mathrm{cyclic}}p_C(2\alpha_C-1),
 \qquad c_\infty=2/\gamma-1,\qquad \gamma=\log_2 3 .
$$
The standard cycle has zero contribution. For every other
cycle $9/35\le2\alpha_C-1<c_\infty$, the first inequality
by [RECORD_CONES §1][E] and the second by multiplying the
affine factors over a period. On an unbounded path the
limiting **lower** signed frequency is at least $c_\infty$.
Indeed it eventually leaves each bounded set since a repeat
would imply periodicity. In the identity
$$
 \log_2(T^t x/x)=-t+\gamma Q_t(x)
        +\sum_{j<t,\ T^jx\ {\rm odd}}\log_2(1+1/(3T^j x))
$$
the final sum is then $o(t)$, and the left side is bounded
below for each fixed x.

For $R_{n,L}$ and $r_*=\sqrt{1-\gamma/2}/2$ as in ONE,
and the finite weighted average $B_N$ in [UPPER (1)](UPPER.md),
$$
 \boxed{\displaystyle
 r_*(1-(m+p_\infty)^2)
   \ \le\ \liminf_N B_N\ \le\ \limsup_N B_N
   \ \le\ r_*(1-(m+c_\infty p_\infty)^2).}                       \tag{1}
$$
In particular, with p the entire failure density,
$$
 \boxed{\displaystyle
 (9p/35)^2\le \liminf_N(1-B_N/r_*)
           \le \limsup_N(1-B_N/r_*)\le p^2 .}                    \tag{2}
$$
The right inequality permits an upper bound on the possible
effect of a small failure set even though $R_{n,L}$ is
measured on pairs of probability tending to zero. The left
inequality is the exclusion direction of UPPER.

If $p_\infty=0$ then for **every** sequence of integers L
with $(L-n/\mu)/\sqrt n\to+\infty$, $\mu=1-\gamma/2$,
$$
 \boxed{\displaystyle
               R_{n,L}\longrightarrow r_*(1-m^2) .}              \tag{3}
$$
This includes arbitrary growth of L. Each unbounded component
would have positive density by [RECORD_CONES (5)][E], so
the premise is equivalent to boundedness of all orbits.
Multiple nonstandard cycles of different periods are allowed.

## 2. Affine pairs for a periodic response

On each cyclic component choose a point z on its cycle
of length d. Use a phase $\theta(x)$ modulo d with
$\theta(z)=0$ and $\theta(Tx)=\theta(x)+1$ there. It is
defined by the time to z, negated modulo d. Set
$$
    F_L(x)=2e_{\theta(x)+L}(z)-1
$$
on that component, with the subscript reduced modulo d,
and set $F_L(x)=0$ on escaping components. $F_L$ records
the parity one would see if the cycle phase were already
attained. We first prove, uniformly over the choice of L,
for y uniform on $[1,2)$, $X=\lfloor2^M y\rfloor$,
$Y=\lfloor2^M3^k y\rfloor$, $k\ge0$, $k/\sqrt M\to v$,
$$
   \mathbb E F_L(X)F_L(Y)
       \longrightarrow m^2+(1-p_\infty-m^2)
                                       \operatorname{erfc}(\sqrt\mu\,v).
                                                                    \tag{4}
$$

### Rational clock phases

For a fixed root of unity $\omega\ne1$, take $|F|\le1$
with $F(Tx)=\omega F(x)$ above a fixed cutoff and ordinary
mean q of $|F|^2$. Then
$$
 \mathbb E F(X)\overline{F(Y)}
                  \longrightarrow q\operatorname{erfc}(\sqrt\mu\,v).
                                                                    \tag{5}
$$
Here are the changes from [ANTIPHASE](ANTIPHASE.md).
Write $\omega=e^{2\pi i\alpha}$ with $0<\alpha<1$
rational. The counting translates W of §2 there obey
$W(t+1)=\overline\omega W(t)$ and $W(t+\gamma)=W(t)$
by iteration with the common factor $\overline\omega$.
They vanish by the incommensurate periods $\gamma$ and
the order of $\omega$. Extend each angular function f by
$f(t+1)=\overline\omega f(t)$, so the new basis is
$\ell\in\mathbb Z-\alpha$. All its frequencies are nonzero.
The stopped sign at date t becomes $\overline\omega^t$,
absorbed by this extension with the remaining constant
$\overline\omega$ because $t=1+\lfloor D+v'+\gamma j\rfloor$
in the notation of the stopped walk there. Each branch
factor in the angular estimates now has modulus one, constant
on the piece. Each local family joined in a common time
still has equal values. The shifted multipliers, endpoint
bounds, weight inversion and tightness of [ANTIPHASE §2](ANTIPHASE.md)
are unchanged with these frequencies.
In its transport proof the factor is $\overline\omega^t$
and each upward log shift of one costs a factor
$\overline\omega$ up to the rounding exceptions. These
combine to give the same extended translation $R^K$ as
there. The product against its conjugate has ordinary period
one. Thus the identical arcsine integral gives (5).

For two such marks $F_i$ with **different** roots
$\omega_i$, now allowing 1 too, we have
$$
                        \mathbb E F_1(X)\overline{F_2(Y)}\to0.    \tag{6}
$$
For completeness use the product as a bounded function
of the log variable w,
$$
        G_M(w)=F_1(\lfloor2^{M+w}\rfloor)\,
                   \overline{F_2(\lfloor2^{M+w}3^k\rfloor)} .
$$
On any compact interval, translation by $\gamma$ changes
it by $o(1)$ in $L^1$. For either input compare
$\lfloor3x\rfloor$ with $\lfloor x\rfloor$, using counted
fusion of $3a+i,a$ for $0\le i\le2$ through
$\lfloor M/4\rfloor$ dates on a proportional octave.
This has vanishing failure probability by [G][G].
The bounded log weight and the fixed finite set of offsets
are harmless. All states remain high by the halving bound.
Similarly translation by one gives the factor
$\overline{\omega_1}\omega_2$ up to $o(1)$ in $L^1$, by
doubling and bounded rounding. Any subsequential weak-star
limit on compact intervals is therefore invariant under
$\gamma$ and the order of that factor, hence is constant
almost everywhere. One may convolve with smooth compactly
supported tests to see this by continuity. The unit shift
relation forces zero. Weak-star compactness on successively
larger compact intervals and the bounded log weight of y
give (6).

### Expansion

Restrict $F_L$ to a finite collection of cyclic components,
zeroing it elsewhere. The discarded squared norm at either
input tends to the discarded cyclic density by ordinary
means. For the restriction use the finite Fourier series
on each cycle and group equal frequencies, obtaining
$\sum_\omega\omega^L F_\omega(x)$ where
$F_\omega(Tx)=\omega F_\omega(x)$ and $|F_\omega|\le1$.
On each retained component $F_1$ is the constant
$2\alpha_C-1$. Every $|F_\omega|^2$ has an ordinary mean
by constancy on components. These means sum to the retained
density by Parseval. The off-diagonal terms of the product
vanish by (6), uniformly in L, and the nontrivial diagonal
terms use (5). For $F_1$ use [AFFINE (1)][A] with its
continuous-octave comparison in §3. Its mean is the retained
part of m. Adding and then letting the retained collection
increase proves (4).

## 3. The time to attain a periodic response

Uniformly for $v$ in a fixed compact set, with
$X_v=\lfloor2^M3^{\lfloor v\sqrt M\rfloor}y\rfloor$,
$$
 \Pr\{2e_L(X_v)-1\ne F_L(X_v),\ X_v\text{ is cyclic}\}=o(1)
                       \quad\text{if}\quad
             (L-M/\mu)/\sqrt M\to+\infty .                         \tag{7}
$$
Here cyclic means in a basin of a cycle. Restrict to
finitely many record sites as in [UPPER §2](UPPER.md).
Their record clocks are $M/\mu+O_{\Pr}(\sqrt M)$, since
each starting octave has log size $M+O(\sqrt M)$. At
each fixed retained cyclic site the additional distance
to the cycle is bounded. This proves (7) by removing
the finite restriction, without assuming a common bound
on cycle lengths.

If $p_\infty=0$, apply [ENTRANCE (1)](ENTRANCE.md) with
$c=1/\mu$, putting the extra $L-\lfloor n/\mu\rfloor$
steps into its terminal test. As in [ONE §4](ONE.md) the
kernel at $s=\lfloor n/2\rfloor$ uses the two continuous
dilates after removing the spacings. They have log sizes
$n-\mu s+O(\sqrt n)$ and remaining time $L-s$, so (7)
applies. Formula (4) now makes the limiting difference
kernel
$$
             (1-m^2)\,D^{(\mu/(1-\mu/2))}
$$
in the notation of [ONE (5)](ONE.md). The calculation
there gives (3).

## 4. Retaining the unbounded part

Keep the notation $S_M(u),D_M$ and the date law in
[UPPER §2](UPPER.md). Take any subsequence with limiting
kernel D. For $T>0$ write $\xi_T=N(0,T/4)$. We claim
$$
 \begin{split}
    (m+c_\infty p_\infty)^2
        &\le 1-2\iint D(u,v)\,d\xi_T(u)d\xi_T(v)\\
        &\le (m+p_\infty)^2+o_{T\to\infty}(1),
 \end{split}                                                       \tag{8}
$$
uniformly over the possible limits. The first inequality
uses (5)–(6) of UPPER with the improved frequency bounds
in §1 here. On a cyclic site the weighted signed average
has limit $2\alpha_C-1$ by periodicity, and on an unbounded
one the lower bound is $c_\infty$ by partial summation.
On a finite list of sites all these estimates hold
simultaneously. The total contributions from the types
of sites converge to the indicated density weights,
since each start and its record site are in the same
component.

For the upper bound, the middle expression is the limit of
$\|\int S_M(u)d\xi_T(u)\|_2^2$ on the joint probability
space of dates and y. By (7) the cyclic part in this
integral can be replaced by $F_{L_M}(X_u)$ with $o(1)$
error in $L^2$ for each fixed T. Define the finite-scale
values at zero floors to be zero if needed in this
decomposition, at a negligible cost. By (4) and bounded
convergence its integrated squared norm tends to
$$
          m^2+(1-p_\infty-m^2)\,I_T,\qquad
 I_T=\iint\operatorname{erfc}(\sqrt\mu\,|u-v|)
                                      \,d\xi_T(u)d\xi_T(v).
$$
Indeed the lower input in each pair has log size
$M+O_{u,v}(\sqrt M)$. The remaining unbounded part is
bounded in absolute value after integration by the integral
of its indicator. By [AFFINE (1)][A] and its continuous
comparison, the latter has limiting squared norm
$p_\infty^2+p_\infty(1-p_\infty)I_T$. Since
$I_T\to0$ by Gaussian scaling, Minkowski and $m\ge0$
give the upper bound in (8).

Finally [UPPER §4](UPPER.md) identifies the mixture of
$V_t(b)$ there with $\iint D\,d\xi_T d\xi_T$ exactly.
The other factors and the flooring change the limiting
bounds on either side by $o_{T\to\infty}(1)$ in (10)
there, uniformly in the extracted kernel. Applying (8)
to both sides in that argument proves (1).

[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md


## 5. A local form involving only the primitive profile

By the exact calibration in
[SYNTHESIS (1),(3)](../global/SYNTHESIS.md), uniformly in all
$L\ge\lfloor n/\mu\rfloor$,
$$
      R_{n,L}=\frac{\sqrt{\pi n}}2\,
             \mathbb E_{2^n\le a<2^{n+1}} |C_L(a)|^2 +o(1).        \tag{9}
$$
Here $C_L(a)$ is the signed dyadic slope increment of the
single function V on the grid $3\cdot2^{L+1}$ of SYNTHESIS.
Indeed take $c=1/\mu$ in ENTRANCE and put the remaining
steps into the terminal sign $(-1)^{T^L x}$ by composition.
Use the sign kernel D along any converging subsequence.
By [ENTRANCE (1)](ENTRANCE.md) the raw adjacent disagreement
times $\sqrt n$ tends to $h\Lambda(D)/4$, because the
squared sign difference is four times disagreement. Divide
by $(2h/\sqrt\pi+o(1))$ for the conditional probability,
using the scaled nonfusion law of ONE. By SYNTHESIS the
scaled second moment of the signed response tends to
$\Lambda(D)/4$, giving (9) by subsequences. The uniform
error in [RESPONSE (1)](RESPONSE.md) permits using either
the finite response or its limiting series here.

Consequently all the bounds (1)–(3) hold with the local
profile statistic on the right of (9) in place of the
conditional probability. The global full-circle energy in
[SYNTHESIS (5)](../global/SYNTHESIS.md) alone cannot
identify these local measurements.

