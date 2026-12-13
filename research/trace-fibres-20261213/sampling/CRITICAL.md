# Exact local spectral law for the nominal trit profile

**PROPOSED written theorem, source-qualified.** We combine
[INVERT](INVERT.md) with [PR 230, ARCSINE (1)][A], including
the inputs there. In the log-frequency variable, the
derivative of the nominal profile has a limiting intensity
at phases of order the reciprocal square root of log
frequency. Its density in that phase variable is **constant**.
This is a local limit for the derivative power measure of a
single periodic function. The arcsine law concerns the
ordinary marks at one physical octave.

## 1. Statement and consequences

Use the bounded invariant mark F, ordinary mean p and
variance V, one-periodic nominal profile $P_F$, and constants
$\gamma,\mu,z_n$ of [RIGID](RIGID.md). For $n\ne0$ set
$$
 m_n=\lfloor\log_2|n|\rfloor,\qquad
 \epsilon_n=n\gamma-\operatorname{nint}(n\gamma),\qquad
 c_n=3^{-z_n}(1-z_n)\widehat P_F(n).
$$
Then for any continuous compactly supported
$\Phi:(0,\infty)\times\mathbb R\to\mathbb C$, extended by zero,
as M tends to infinity through the integers,
$$
 \boxed{\displaystyle
   \sum_{n\ne0}|c_n|^2\,
            \Phi(m_n/M,\sqrt M\,\epsilon_n)
       \ \longrightarrow\
      V\sqrt{\mu/\pi}\int_0^\infty\int_{\mathbb R}
                             \Phi(x,z)\,\frac{dx\,dz}{\sqrt x}.}    \tag{1}
$$
For example for $0<a<b$ and $u<v$ the sum with
$aM\le m_n<bM$ and $u\le\sqrt M\epsilon_n<v$ tends to
$$
                2V\sqrt{\mu/\pi}\,(\sqrt b-\sqrt a)(v-u).         \tag{2}
$$
Use continuous approximation on compact subsets since
the boundary has zero limiting mass. Thus the limit in
**any one** such rectangle, even with $u>0$, determines V.
For the ordinary success mark vanishing of this limit
is equivalent to the full conjecture, by the positivity
argument in RIGID. We do not bound it by zero.

A further consequence for a nonconstant invariant mark is
$$
       \frac1{\log M}
         \sum_{1\le|n|\le 2^M} n^2|\widehat P_F(n)|^2
                            \ \longrightarrow\ +\infty .          \tag{3}
$$
Indeed in (2) take $a=1,b=2$, $u=-L,v=L$, and sum over
disjoint blocks with M running through powers of two.
Divide by the logarithm of the final cutoff in m. For
every fixed L this gives a lower bound proportional to
$VL$ in the lower limit since $|1-z_n|\asymp|n|$.
Then take L arbitrarily large. Compare the upper bound
$O_\epsilon(M^{1/2+\epsilon})$ before division in
[DERIVATIVE](DERIVATIVE.md).

## 2. Unit intervals in the inversion

It suffices first to prove (1) with the x support in a
compact subinterval of $(0,1)$. Use the filter
$Q_M(P_F)$ and sets $\mathcal N_M$ in [INVERT (3)](INVERT.md),
for any fixed allowed $\eta$. With $a_M=2^{1-M}$ and
$N=\lceil 2M/\mu\rceil$, put for $|u|\le1/2$
$$
 K_{M,n}(u)=\widehat\psi(a_M(n+u)) L_N(n+u),\qquad
 G_{M,n}(t)=\int_{-1/2}^{1/2} K_{M,n}(u)e(-ut)\,du .
$$
Extend K by zero outside this interval. Then
$$
 Q_M(P_F)(t)=\sum_{n\in\mathcal N_M}
                    c_n e(-nt)G_{M,n}(t-m_n).                     \tag{4}
$$
Moreover $\|G_{M,n}'\|_2\ll1$ uniformly, by Plancherel,
$|L_N|\le2/|D|$ and [RIGID (5)](RIGID.md).

Let $F_j(v)=F(\lfloor 2^{j+v}\rfloor)-p$ on $0\le v<1$.
Use circle Fourier coefficients, and interpret the second
term below as zero at indices outside $\mathcal N_M$.
We claim
$$
 \sum_{j=1}^{M-1}\sum_{n\in\mathbb Z}
    |\widehat F_j(n)-c_nG_{M,n}(j-m_n)|^2=o(M).                    \tag{5}
$$
In (4) on $t=j+v$ freeze all amplitudes at $v=0$. For a
finite family of differentiable amplitudes $b_n$ the
squared cost of this replacement in the sum over $e(-nv)$
is at most $\sum_n\int_0^1|b_n'(v)|^2\,dv$. Indeed write
each difference as the integral of its derivative up to v,
apply Cauchy–Schwarz in the integration variable, enlarge
that integration to the whole interval after squaring the
sum of derivatives with their phases, then apply Parseval
in v. On summing over j this gives total squared cost
$O(\sum_{n\in\mathcal N_M}|c_n|^2)=o(M)$ by
[DERIVATIVE (1)](DERIVATIVE.md). Now use [INVERT (4)](INVERT.md)
and Parseval on each unit interval to prove (5).

## 3. Shape of the filter

Keep $(x,z)=(m_n/M,\sqrt M\,\epsilon_n)$ in a fixed compact
subset of $(0,1)\times\mathbb R$. Use constants
$$
 \alpha=\frac{\pi^2}{2\mu^2},\qquad
 \beta=\frac{\pi^2}{\mu^3},\qquad u_*=\epsilon_n/(2\mu).
$$
Uniformly in this range,
$$
 \int_{\mathbb R}\left|
 G_{M,n}(t)-\frac{e(-u_*t)}{\mu}
       \exp(-\beta z^2 t/(2M))\,\mathbf1_{0<t<2M}\right|^2dt
                                      =o(M).                     \tag{6}
$$
To check this, rescale the transform by evaluating
$M^{-1}K_{M,n}(u_*+w/M)$ and use the identity for D in
RIGID §2. Uniformly on compact w intervals
$$
 MD(n+u_*+w/M)=\alpha z^2-2\pi i\mu w+o(1).
$$
Also $\widehat\psi(a_M(n+u_*+w/M))\to1$. Thus the rescaled
transform differs by $o(1)$ uniformly there from
$$
        \int_0^{2/\mu}\exp(-\alpha z^2 r)e(\mu wr)\,dr ,
$$
by a Riemann sum. Both transforms are dominated by
$O((1+|w|)^{-1})$, the first by (4) of RIGID and
$|L_N|\le\min(N,2/|D|)$, the second by integration.
The $L^2(dw)$ error tends to zero uniformly, giving (6)
by Plancherel and the indicated scaling.

Take a closed interval $[a,b]\subset(0,1)$ above the
x support, with $a<b$. For the sum over integer j with
$aM\le j\le bM$, (6) implies uniformly that
$$
 \frac1M\sum_j|G_{M,n}(j-m_n)|^2
            =B_{a,b}(x,z)+o(1),\qquad
 B_{a,b}(x,z)=\frac1{\mu^2}\int_a^b e^{-\beta z^2(s-x)}\,ds.       \tag{7}
$$
Indeed the unit intervals in t under consideration lie
strictly inside $(0,2M)$. Replacing $G_{M,n}$ by its
values at the left endpoints costs $O(1)$ in norm by
the derivative bound in §2. Apply (6) and integrate the
squared modulus of its displayed comparison.

## 4. Reading the arcsine law

For a compact subset of $(0,1)\times\mathbb R$ as in §3,
all indices in it are in $\mathcal N_M$ for large M. By (5)
and the positive lower bound in (7), the sum of $|c_n|^2$
over this subset is $O(1)$, since $\|F_j\|_2\le2$. Thus
for any continuous test $\Psi$ supported there,
$$
 \sum_n |c_n|^2 \Psi(x,z) B_{a,b}(x,z)
     =\frac1M\sum_{aM\le j\le bM}
           \sum_{n\ne0}|\widehat F_j(n)|^2\Psi(x,z)+o(1).         \tag{8}
$$
Here use (7) and then (5) by Cauchy–Schwarz.

For $j/M\to s\in[a,b]$, the inner sum on the right tends
by [ARCSINE (1)][A] to the integral of $\Psi(x,z)$ against
$$
             V\,\frac{e^{-\beta z^2(s-x)}}{\sqrt{\pi\mu^3 x}}\,
                      dx\,dz,\qquad 0<x<s .
$$
Indeed in ARCSINE write $X=\log_2|n|/j$,
$Z=\sqrt j\,\epsilon_n$. Then $x=sX+o(1)$ on the support
and $z=Z/\sqrt s+o(1)$ there. The arcsine density transformed
to x is $1/(\pi\sqrt{x(s-x)})$, and the normal density in z
given x is $\sqrt{\pi(s-x)/\mu^3}\exp(-\beta z^2(s-x))$.
This also proves convergence to the corresponding function
of $s=j/M$ uniformly on $[a,b]$, by compactness and
continuity. Taking the Riemann sum in (8) and using
$\Psi=\Phi/B_{a,b}$ proves (1) for the stated x support.

Finally for general compact support choose an integer L
larger than its maximum x value. Apply the result at LM
with test $(x,z)\mapsto\Phi(Lx,z/\sqrt L)$. The measure
$dx\,dz/\sqrt x$ is unchanged under the associated variable
change, proving (1) in full.

[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
