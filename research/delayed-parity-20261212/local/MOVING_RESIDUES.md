# A growing number of binary digits of the spectral frequency

**PROPOSED written theorem.** Let B, T, W be the real and
ternary window, effective log width and squared mass of
[LOCAL_ENERGY](LOCAL_ENERGY.md). Choose u among the odd
rationals in B with probabilities proportional to
$|\phi(u)|^2$. Write $\nu_l$ for the dyadic probability
of [MASS §1](../trace/MASS.md), on odd residues modulo
$2^{l+1}$. For any nonnegative integer l and positive
integer b prime to six with
$$
               b\big(\sqrt{l+1}+\log(2b)\big)=o(\sqrt T),
                                                                  \tag{1}
$$
we have, in total variation,
$$
 \boxed{\displaystyle
 \mathcal L\big([u]_{2^{l+1}},[u]_b\big)
                          =\nu_l\otimes\mathrm{Unif}_b+o(1).}    \tag{2}
$$
In particular $l=o(T)$ suffices at each fixed odd modulus.
The limit uses the **whole vector** of probabilities.
The assertion also holds for the single central grade of
LOCAL_ENERGY §5 under its hypotheses. The same argument
covers the even frequencies with the corresponding
unsigned dyadic law.

The main inputs beyond [CORNER](CORNER.md) are
[PR 233, CROSS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/CROSS.md)
and [FUSION §4](../probe/FUSION.md), with their dependencies.
We first show that at the matching number of steps the
**bounded-seed** density approximates the Fourier projection
of the stationary law in relative second norm. We then use
the effective overlap bounds of CROSS at differences of the
outer grades. This approach avoids any quantitative version
of the conull coding assertion of PR 233.

## 1. A bounded seed and its lifts

Let $V=\mathbb R\times\mathbb Z_3$, $G=V/\Delta\mathbb Z$
and $\mathcal S=V/\Delta(2\mathbb Z)$, with Lebesgue
times ternary Haar on V and Haar probability on the
two compact groups. Apply n fair branches to a uniform
seed in $[0,1)\times\mathbb Z_3$, obtaining densities
$H_n,h_n,f_n$ in V, G and $\mathcal S$, respectively.
Each word contributes the indicator of its image in V
because the Jacobian equals the word probability. Thus
$$
      h_n(x)=\sum_{j\in\mathbb Z}H_n(x+j),\qquad
      f_n(x)=2\sum_{j\in2\mathbb Z}H_n(x+j)
$$
on representatives. Integers in these formulas are
diagonal. By CROSS (3), $h_n\le n+1$ and hence
$f_n\le2(n+1)$. We claim
$$
       \|H_n\|_2^2\sim\|h_n\|_2^2\sim\frac12\|f_n\|_2^2
                                \sim 2\sqrt{n/\pi}.              \tag{3}
$$

Use the coupling in CROSS (3)–(5) with multiplier one
and no translation. To recall the construction, take
a Haar point x in G, and let $[x]$ indicate the lift
with real coordinate in $[0,1)$. For two proposed grades
i,j, write $v=i-j$ and
$$
 X=[3^{-i}2^n x],\qquad Y=[3^{-j}2^n x]=[3^v X].
$$
Brackets after a map to G take that same representative.
Given X, the binary input A for the first word is Haar.
Its low n bits are obtained by reducing
$-3^{-i}(2^n[x]-3^i X)$ modulo $2^n$. The second input is
$B=3^v A+Y-3^v X$ in the binary integers, using the
diagonal rational difference as in CROSS. Existence of
the two words is exactly $Q_n(A)=i,\ Q_n(B)=j$. Put
$$
          L_t=v+Q_t(B)-Q_t(A).
$$
As in CROSS (5), for fixed v the coupling law no longer
depends on the proposed i,j, so summing gives
$$
 \|h_n\|_2^2=\sum_{v\in\mathbb Z}\Pr_v(L_n=0),\qquad
 \|H_n\|_2^2=\sum_{v\in\mathbb Z}
           \Pr_v(L_n=0,\ \mathcal C^n A=\mathcal C^n B),         \tag{4}
$$
where $\mathcal C$ is the shortcut Collatz map.
For the second equality the indicators in the projected
square must give the **same lift** in V. Propagate X,Y
by the respective itineraries to $X_t,Y_t$. The offset
identity CROSS (6) gives
$$
    \mathcal C^t B-3^{L_t}\mathcal C^t A
                         =Y_t-3^{L_t}X_t .
$$
Both readings use the same diagonal rational. At $L_n=0$
its vanishing is the lift condition, proving (4).

By swapping the copies we may take $v\ge0$. Then the
offset $Y-3^vX$ is integral with magnitude at most $3^v$.
The conditional pair has the hypotheses of FUSION (6)
with initial gap v. For $0\le v\le K\sqrt n$ each of the
two probabilities in (4) is
$\operatorname{erfc}(v/\sqrt n)+o(1)$ uniformly at fixed K.
For the first this is the diagonal mass in FUSION (6)
by the binomial normal approximation. For the second,
the proof there bounds the probability of a tie through n
without fusion by date n by $o(1)$. At $v=0$ both are
one. Beyond this range a tie at n costs $O(e^{-cv^2/n})$
by the two marginal binomial tails. Thus each sum in (4)
is asymptotic to
$2\sqrt n\int_0^\infty\operatorname{erfc}(s)\,ds
=2\sqrt{n/\pi}$. The inequalities
$2\|H_n\|_2^2\le\|f_n\|_2^2\le2\|h_n\|_2^2$ finish (3).

## 2. Comparing the bounded seed with the stationary projection

Write $P=\sum_{u\in B}\phi(u)\overline{\chi_u}$ as in
LOCAL_ENERGY. With $\nu=\log2-(\log3)/2$ we have
$$
             \|f_n-P\|_2=o(\sqrt W)
                   \qquad\text{whenever }\ \nu n\sim T.          \tag{5}
$$
Here and throughout $T\to\infty$. To see this fix
$0<\epsilon<1/2$, set
$$
     s=(1-\epsilon)T,\qquad k_0=\lfloor s/(2\nu)\rfloor ,
$$
and apply the real box smoothing at width $e^{-s}$ and
the ternary smoothing at depth $k_0$. The two densities
obtained by smoothing $f_n$ and the stationary law differ
in first norm by $O_\epsilon(e^{-c_\epsilon n})$.
Indeed use the same outer n bits for both and a bounded
seed versus an independent stationary seed. Except on
an event of exponentially small probability, their grade
q satisfies $q\ge k_0$ and
$3^q 2^{-n}\le e^{-s-c_\epsilon n}$. The ternary smoothed
laws conditional on the bits and seeds agree. The real
translation of the box, divided by the width, is bounded
by $e^{-c_\epsilon n}$ times the seed difference in
absolute value. Bound the first norm by twice the square
root of this quantity and use the finite square-root
moment of the stationary seed.

The difference of the two smoothed densities in second
norm is $o(\sqrt W)$. Indeed the finite density has
supremum at most $2(n+1)$ and the stationary density
obeys the tail condition of LOCAL_ENERGY (4) at s, also
after ternary averaging. For the latter statement,
averaging is a positive contraction. Truncate the input
at $A\sqrt s$, then use that the averaged excess must
account for at least half the value wherever the output
exceeds $2A\sqrt s$. Where the stationary smoothed
density is at most $2A\sqrt s$, interpolate the
exponentially small first norm with the supremum bound.
On the rest the positive part of the difference in the
stationary direction is bounded by that density, and
in the reverse direction still use the finite supremum.
Let A grow.

On the inner window $|u|\le e^{(1-2\epsilon)T}$,
$d(u)\le k_0$, the common smoothing multiplier is
uniformly $1+o(1)$. Thus the Fourier coefficients of
$f_n$ and P there differ by $o(\sqrt W)$ in second
norm by Plancherel. That region accounts for a limiting
fraction $\sqrt{1-2\epsilon}$ of the squared norm W
by CORNER (1). Since (3) gives $\|f_n\|_2^2\sim W$,
letting $\epsilon\downarrow0$ proves (5).

## 3. Overlaps with powers of three

For an integer d put
$$
 J_N(d,b)=\frac1b\sum_{\xi\in G[b]}
            \int_G h_N(z)h_N(3^d z+\xi)\,dz ,
$$
where $G[b]$ consists of the b points killed by b.
This is even in d by the automorphism property and the
uniform average. We need the following bounds for $R\ge1$,
$$
 \begin{split}
  R^{-1}\!\!\sum_{0\le N<R}J_N(d,b)&\ll 1+v_2(d)
                                                    &&(d>0),\\
  R^{-1}\!\!\sum_{0\le N<R}
      \left(bJ_N(0,b)-\|h_N\|_2^2\right)&\ll b\log(2b).
 \end{split}                                                       \tag{6}
$$
The second is CROSS (1) on the nonzero b-torsion, or
trivial if $b=1$. We explain the extension of its first
line to multiplier $3^d$, which is outside the stated
prime-to-six range there.

In the construction of (4) replace the second observation
by $3^d x+\xi$. Now
$Y=[3^{d+v}X+\zeta]$ with $\zeta=3^{-j}2^N\xi$ uniform
on $G[b]$ independently of X and A. The same lift
subtraction gives $B=3^{d+v}A+Y-3^{d+v}X$. The offset
is a diagonal rational with odd denominator. Its
reduction uses only the invertibility of two on $G[b]$
and the invertibility of three on G. In particular the
law at fixed v again does not depend on i,j,N. Thus
$J_N(d,b)=\sum_v\Pr_v(L_N=0)$ as in CROSS (5).
The paired binary states have slope $3^{d+L_t}$.
Given the past, the next two bits agree or disagree
according to the offset parity, and on disagreement
the jump of $L_t$ is a fresh fair sign. The expected
number of entries to zero before R, summed over v,
is at most $\lceil R\rceil$ by the embedded simple
walk as in CROSS (7). For a stay of length a after
entry the two binary states must agree modulo $2^a$
by the parity bijection. The first state is fresh
binary Haar and the slope is $3^d$. The conditional
probability is thus at most
$\min(1,2^{v_2(3^d-1)-a})$. Since
$v_2(3^d-1)\ll1+v_2(d)$, summing stays proves (6).

## 4. Fourier energy of the lifts

Let $D=2^l$, $M=2bD$, $N=n-l\ge0$. For $a\bmod M$
write $E_a(f_n)$ for the squared Fourier mass of $f_n$
on frequencies $u\equiv a\bmod M$. Define
$$
   S_q(a)=D^{-1}\sum_{|w|=l,\ Q(w)=q} e(a C_w/(2D)),\qquad
   p_q=D^{-1}\binom lq .
$$
The grade is always in the subscript. By orthogonality
and injectivity of $C_w\bmod D$ within any grade,
$\sum_{a\bmod 2D}|S_q(a)|^2=2p_q$ and the sum on each
parity alone is $p_q$. We prove
$$
 \begin{split}
  \sum_{a\bmod M}
     \left|E_a(f_n)-\frac{\|H_N\|_2^2}{b}
                                \sum_q|S_q(a)|^2\right|
   \ \le\ &2(\|h_N\|_2^2-\|H_N\|_2^2)\\
        &+2\big(bJ_N(0,b)-\|h_N\|_2^2\big)\\
        &+2b\sum_{d\ne0} J_N(d,b)\sum_q\sqrt{p_qp_{q-d}} .
 \end{split}                                                       \tag{7}
$$

Project $x\in\mathcal S$ to $y=bD x\in G$. For each y
the M preimages are spaced by the diagonal $2/M$.
Taking the discrete Fourier transform on this fiber
with uniform weights and then the integrated squared
magnitude of its a-th coefficient gives $E_a(f_n)$.
Indeed $\chi_u(2/M)=e([u]_M/M)$, so this transform
retains precisely the indicated character class when
using the positive sign in the transform. The phase of
the chosen starting point disappears in the square.

For a prescribed y list all labels $(q,z,t)$ with
$0\le q\le l$, $z\in G$, $bz=y$, $t\in\mathbb Z$.
Set
$$
                  X_{q,z,t}=[3^{-q}z]+t,\qquad
                  h_{q,z,t}=H_N(X_{q,z,t}).
$$
The contribution with this label on the fiber is
$2h_{q,z,t}$ at each point
$$
                  x=(3^q X_{q,z,t}+C_w)/D\pmod{2\mathbb Z},
            \qquad |w|=l,\quad Q(w)=q .
$$
This follows by the last l chronological branches of
the experiment. Their Jacobian on V equals their word
probability, and projection to $\mathcal S$ gives the
factor two. Every preimage in the density formula
occurs this way since $3^q X\bmod\mathbb Z$ must be a
b-th root of y. At fixed label the intercepts give
distinct points. Its a-th coefficient is
$$
                  b^{-1}h_{q,z,t} S_q(a)
$$
times a phase common to its words, as the index in
the fiber changes by $b C_w$ relative to intercept zero.
The sum of the diagonal terms in the integrated square
is the main term of (7), since each q has
$$
             \int_G\sum_{z:\,bz=y}\sum_t h_{q,z,t}^2\,dy
                                             =b\|H_N\|_2^2.
$$
Here and below the integration over all b roots of y
is b times Haar integration over z.

For two distinct labels bound the sum of absolute
products over a by
$2b^{-1}\sqrt{p_qp_{q'}}\,h_{q,z,t}h_{q',z',t'}$
by Cauchy–Schwarz. For $q=q',z=z'$ the sum and integral
with $t\ne t'$ give the first term of (7). In the other
cases sum on both t variables, producing
$h_N(3^{-q} z)h_N(3^{-q'}z')$. Write $z'=z+\xi$
with $\xi\in G[b]$ and change coordinates by $3^{-q}$.
The shifted variable $3^{-q'}\xi$ runs through the same
torsion group. With equal grades we omit $\xi=0$,
giving the second term. Distinct grades give the last
term. This proves (7). [Finite checks](check_moving.py)
test the transforms and their diagonal terms.

## 5. Selection of the matching length

By Cauchy–Schwarz and the binomial tail estimate,
$$
                  \sum_q\sqrt{p_qp_{q-d}}\ll
                          e^{-c d^2/(l+1)} .
$$
Indeed one of the two grades is at least $|d|/2$ from
the center. Also $\sum_{1\le d\le L}(1+v_2(d))\ll L$.
Hence by (6) the sum of the last two terms on the right
of (7), averaged over $0\le N<R$, is
$$
                       O\big(b(\sqrt{l+1}+\log(2b))\big).
$$
Put $r=T/\nu$ and $\eta=b(\sqrt{l+1}+\log(2b))/\sqrt r$.
Under (1), $l=o(r)$ and $\eta\to0$. Use $R=2r$.
The range $r\le N+l\le r+\sqrt\eta\,r$ has order
$\sqrt\eta\,r$ eligible N, so we may choose one for which
these nonnegative terms together cost $O(\sqrt{\eta r})$.
For this N the first term in (7) is $o(\sqrt r)$ by
(3) and $N\sim r$. Thus the left side is $o(W)$.

Apply (5) for $n=N+l$. By Plancherel and Cauchy–Schwarz
the sum of absolute differences of squared Fourier
masses in all the classes between $f_n$ and P is $o(W)$.
Also $\|H_N\|_2^2\sim W/2$. On the odd class the sum
$\sum_q|S_q(a)|^2$ is precisely $\nu_l([a]_{2D})$.
The Chinese remainder theorem and the mass asymptotic
$W/2$ for odd u give (2). For a single central grade use
the last second-norm comparison in LOCAL_ENERGY §5.
This result leaves the regime $l\asymp T$ open.
