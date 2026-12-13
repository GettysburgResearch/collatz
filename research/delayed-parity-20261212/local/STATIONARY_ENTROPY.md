# Information in a stationary frequency

**PROPOSED written theorem.** Use the window B and
$T=\min(m,2\nu k)$ of [LOCAL_ENERGY](LOCAL_ENERGY.md),
including either singly infinite cutoff. Fix either
parity class of $u\in B$. Let p be the law there
proportional to $|\phi(u)|^2$ and put
$I(u)=-\log_2 p(u)$ on its support. Then as $T\to\infty$
$$
 \boxed{\displaystyle
      \mathsf H(p)\asymp\sqrt T,\qquad
      \|I\|_{L^s(p)}\ll_s\sqrt T
                         \quad\text{for every fixed }s\ge1 .}    \tag{1}
$$
In the finite region $\max(m,k)\le C T$ the second
bound is $O_C(s^2\sqrt T)$ for all real $s\ge1$.
The least size of a frequency list carrying at least
$1-\epsilon$ of p is $2^{\Theta_\epsilon(\sqrt T)}$
at every sufficiently small fixed $\epsilon>0$.
All these results hold also for the single central
grade distribution of LOCAL_ENERGY §5, with constants
allowed to depend on its centrality and width bounds.

We use [ENTROPY](../trace/ENTROPY.md),
[LISTS](../renewal/LISTS.md),
[MOVING_RESIDUES](MOVING_RESIDUES.md) and the inputs
cited below. The upper estimate comes from the exact
outer word expansion. The lower estimate uses
the list obstruction for a growing dyadic projection.

## 1. Finite information bounds

For $h\bmod 2^{j+1}$ of parity i let
$$
       M^i_{j,q}(h)=\mathbb E_{x\bmod 2^{j+1}}
           1_{Q_j(x)=q}(-1)^{i\mathcal C^j x}e(-hx/2^{j+1}),
$$
where $\mathcal C$ is the shortcut Collatz map. Write
$\omega_j^i(h,q)=|M^i_{j,q}(h)|^2$ and
$\rho_j^i(h)=\sum_q\omega_j^i(h,q)$. Define
$$
 \begin{split}
       S_{j,q}(a)&=2^{-j}\sum_{|w|=j,\ Q(w)=q}e(aC_w/2^{j+1}),\\
       \nu_j^i(a)&=\sum_q|S_{j,q}(a)|^2 \qquad (a\equiv i\bmod2).
 \end{split}
$$
Thus $\nu_j^1=\nu_j$ of MASS. These are probabilities,
as $S_{j,q}(a)=M^i_{j,q}(3^q a)$ by the affine formula and
the coefficients $M^i$ vanish on the opposite parity.
In either class we have
$$
 \begin{split}
      \|-\log_2\omega_j^i\|_{L^s(\omega_j^i)}
                          &\ll s^2\sqrt{1+j} \qquad (s\ge1),\\
      \min_{A:\nu_j^i(A)\ge1-\epsilon_0}|A|
                          &\ge 2^{c_0\sqrt j}
                                \qquad(j\text{ large})           \tag{2}
 \end{split}
$$
for some $\epsilon_0,c_0>0$.

For the first line apply LISTS (1) at initial depth
zero to $\rho_j^i$. Adjoining q adds an information
variable with tail at $\log_2(j+1)+v$ bounded by
$2^{-v}$ for $v\ge0$ by counting the possible grades
conditionally on h. The second line is the list result
there. We spell out why those inputs apply to $i=0$
as well. Use the phase-averaged law $\rho_j^0$, replacing
the terminal sign by one. Projection in ENTROPY (5)
is unchanged, using the odd input substitution $3x+2$
and shifting grade by one. In LISTS (2) the Fourier
energy of the translated difference on each projected
class is still bounded by the sum from prefixes that
have not fused, by the identical substitution on the
remaining steps. This also proves the bound ENTROPY (4)
from survival alone. Thus the full moment proof of
LISTS §§2–5 applies, with the initial residue zero.
For the entropy lower bound of ENTROPY §4 one needs
the fixed-translation limit in (3) there. Now the
phase-averaged autocorrelation at c is just the
probability that the grades of $X,X+c$ agree. The
probability of unequal grades equals survival to j
up to $o(j^{-1/2})$ at fixed c, because the comparison
law for the two grades on survival in
[FUSION (1)](../probe/FUSION.md) has no diagonal mass.
Hence the limit is the same. ENTROPY §4 and the last
list argument of LISTS therefore apply to $\rho_j^0$
and to $\nu_j^0$ by the multipliers $3^q$. This uses
no entropy lower bound for a fixed choice of phases
on the pure count observable.

## 2. Finite frequency boxes

Suppose first $\max(m,k)\le C T$, and choose an integer
$j\asymp_C T$ with $2^{j+1}>2e^m 3^k$. Reduction modulo
$2^{j+1}$ is injective on B by clearing the largest
denominator. For $u\in B$ write $a=[u]_{2^{j+1}}$.
The first j outer bits in the stationary law give
$$
       \phi(u)=\sum_q S_{j,q}(a)\,b_q(u),\qquad
       b_q(u)=\mathbb E\chi_u(3^q2^{-j}X),\quad |b_q(u)|\le1,      \tag{3}
$$
where X is an independent unprojected stationary pair.
The intercept factor is the diagonal character identity
of APERTURE (4). For a finite central grade Q at length n
under LOCAL_ENERGY §5 the same expansion holds with
$|b_q(u)|\ll1$. Indeed $j=o(n)$, and the factor is the
character average for the remaining bits times
$\pi_{n-j}(Q-q)/\pi_n(Q)$, with $\pi$ the fair binomial.
Use zero when the remaining grade is impossible or the
ternary depth exceeds Q. All such estimates are uniform
in the stated range.

Set $w_q=1+(q-j/2)^2/(1+j)$. By Cauchy–Schwarz,
$\sum_q w_q^{-1}\ll\sqrt j$, and the total squared mass
on this parity is asymptotic to $2\sqrt{T/(\pi\nu)}$.
Consequently
$$
      p(u)\ll_C R(a),\qquad
      R(a)=\sum_q w_q\,\omega_j^i(3^q a,q).                      \tag{4}
$$
The measure R has mass $O(1)$ since q has its binomial
law under $\omega_j^i$. Also
$$
    \left\|\left(\log_2\frac1R\right)_+\right\|_{L^s(R)}
                             \ll s^2\sqrt{1+j}.
$$
Indeed each term in R dominates the corresponding
unweighted probability. Bound the moment by the moment
of $-\log_2\omega_j^i$ with the weight $w_q$ and use
Cauchy–Schwarz, (2) at $2s$ and the bounded binomial
fourth moment after centering and dividing by $\sqrt{1+j}$.
By injectivity, the p-mass on
$p(u)<2^{-v}R(a)$ is $O(2^{-v})$. Thus
$\|(\log_2(R(a)/p(u)))_+\|_{L^s(p)}\ll s$.
Together these prove the claimed upper bound for I.

Exactly the same proof bounds the $L^s$ norm of I
on the portion $\max(\log^+|u|,d(u))\le C T$ inside
any larger B using its original normalization.
For u zero take $\log^+|u|=0$.

## 3. Removing one or both auxiliary bounds on the box

We give tail estimates for the omitted points. With
$M\ge C_1(1+T)$ for a sufficiently large constant and
any fixed A, we have
$$
     p\{\max(\log^+|u|,d(u))>M\}\ll_A M^{-A}.                      \tag{5}
$$
In the central-grade version take $C_1$ large enough
that $M\ge m$, possible since $k\gg m$ there.

For the stationary case with $T=2\nu k$, use the proof
of [CORNER §3](CORNER.md) and
[PR 229, OCTAVE (6)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/OCTAVE.md).
In the length-j sum there take real shifts at most
$e^{-M}$. For $j\le M/(2\log2)$ the relative shift in
the real seed is at most $e^{-M/2}$, so the first-norm
translation modulus is $O_A(M^{-A})$ for every A.
The larger j cost $O(e^{-cM})$ in second norm by
$j\ge4k$ and the geometric waiting-time tail there.
Interpolation and summation as in CORNER give
$\|G_k-\mathcal T_k g^{e^{-M}}\|_2\ll_A M^{-A}k^{1/4}$.
The difference multiplier is bounded below on
$|u|>e^M$, giving (5) in this case.

For the other stationary case and for the finite grade,
we need only the trit tail. Use the real smoothing
$\delta=e^{-m}$ of [APERTURE §§3–4](APERTURE.md), with
$J=\lfloor M/4\rfloor$ there. In the finite case we
may assume $M<Q$, so $J\le n/4$. Take M integral
without loss of generality. The retained suffix of
length j and grade q can be restricted to
$$
         J\le j\le M/2,\qquad |q-j/2|\le M^{3/4}
$$
at cost $O(e^{-c\sqrt M})$ in second norm by
APERTURE (7)–(12), including (12) for the stationary
case. In the finite case $n-j\gg n$ and the remaining grade $Q-q$
is within $O(n^{3/4})$ of its center.

Under a trit translation of depth M the suffix legality
is unchanged, and the inverse prefix arguments move
by elements of $3^{M-q}\mathbb Z_3$. Uniformly on
intervals, the normalized prefix measures
$\Lambda_z$ or $B_{n-j,Q-q}(z,\cdot)/\pi_n(Q)$ then
change by $O_A(M^{-A})$. For $\Lambda_z$ this follows
from CORNER §1. For the finite case use
[JETS (1)](../renewal/JETS.md) with exponent
$\epsilon=1/8$. All fixed difference coefficients
$\Delta^a\pi_{n-j}(Q-q)/\pi_n(Q)$ are bounded by the
central maximum estimate. Each $c_a(z,I)$ of JETS has
the same arbitrary power modulus in the depth as
$\Lambda_z$. Indeed approximate its defining derivative
by the row of length $M-q$. This is periodic to that
depth. The difference of successive normalized series
in JETS at length t is the grade generating polynomial
of JETS (3) times $\lambda(w)^{-t-1}$, with
$\lambda(w)=(1+w)/2$. Taking a fixed derivative at
one costs only a fixed power of t, so the tail still
has every inverse power bound.

The spacing and interpolation argument of CORNER (6)
now gives $O_A(M^{-A}\sqrt{p_{j,q}})$ in second norm
for the change on each list, where $p_{j,q}$ is the
fair list probability of APERTURE (8). Sum by (10)
there. Since multiplying by an additional $M^{1/4}$
still leaves every inverse power bound, the same
holds after ternary averaging at depth M. Plancherel
gives (5), using that the real box multiplier is bounded
below on $|u|\le e^m$.

To conclude the upper part of (1), divide the region
outside the box of §2 into unit shells for the maximum
in (5), taking C there sufficiently large. A shell
through integer M contains at most $e^{C_2 M}$ points
by clearing the common denominator $3^M$. Its mass
is $O_A(M^{-A})$. If its mass is positive, the
conditional information on the shell has $s$-th
norm at most $C_3(M+s)$ by counting and an exponential
tail. To get the unconditional information add the
negative log of the shell mass. Since
$x|\log x|^s\ll_s\sqrt x$ for $0<x\le1$, summing
the $s$-th moments over these shells gives $O_s(1)$
by taking A sufficiently large. This proves the upper
estimate also on infinite windows.

## 4. A list obstruction on the stationary side

For each $\eta>0$ there exists $\alpha>0$ such that,
for large T, projection to
$2^{l+1}$ with $l=\lfloor\alpha T\rfloor$ gives a law
within total variation $\eta$ of $\nu_l^i$.
Indeed MOVING_RESIDUES (2) and its even version hold
for every $l=o(T)$. If the assertion failed for some
$\eta$, choosing $\alpha$ decreasing to zero and T
increasing sufficiently fast along a violating sequence
would contradict that result. This also applies to
each of the stated central-grade families.

Take $\eta=\epsilon_0/2$ in (2)'s notation here.
Any list carrying $1-\epsilon_0/2$ of p projects to
a list carrying at least $1-\epsilon_0$ of $\nu_l^i$.
It therefore has size at least $2^{c\sqrt T}$. The
small-error upper bound follows from Markov applied
to I. The same argument implies the entropy lower
bound, since a list of size at most
$2^{2\mathsf H(p)/\epsilon_0}$ carries $1-\epsilon_0/2$.
These entropy and list estimates concern squared
coefficients. They do not give the signs of their
sum at a specified point of the quotient.
