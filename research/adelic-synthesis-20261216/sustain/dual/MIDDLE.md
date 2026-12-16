# A power of logarithmic height in each middle frequency band

**PROPOSED, conditional on [Packets](PACKETS.md) and
[Cross](CROSS.md), including the joint trit and clock estimate
and the pair and mixed-clock bounds.** This is the squared
version of the stopped comparison. It uses two independent draws
of the ideal clock, followed by a bound for two pairs with one
shared real source. Treating the *actual* pairs as independent
would be incorrect near equal slopes.

## 1. Frequency estimate

Keep $X=B2^R$ and the bounded Hilbert-valued label and averaging
notation of Packets. For fixed $0<\gamma<1/2$ and
$2^{\gamma R}\le J\le2^{(1-\gamma)R}$ we obtain, for every
$\epsilon>0$,
$$
    \frac1X\int_X^{2X}
        \|(A_J-A_{2J})g(x)\|^2\,dx
                               \ll_{\epsilon,\gamma}R^{-1+\epsilon}.
                                                                    \tag{1}
$$
Consequently the cyclic label $F(i)=f(X+i)$ satisfies
$$
 \boxed{\quad
    \max_{2^{-(1-\gamma)R}\le t\le2^{-\gamma R}}
          \sum_{t\le|\xi|<2t}\|\widehat F(\xi)\|^2
                               \ll_{\epsilon,\gamma} R^{-1+\epsilon}.
             \quad}                                               \tag{2}
$$
The same bound applies to (1) for a fixed-factor change in width
and a translation $O(J)$ of one average. Constants then also
depend on the fixed comparisons. The estimate controls energy,
whereas [Dissociated](DISSOCIATED.md) gives a stronger bound on
one coefficient using a different argument.

## 2. The two-pair estimate with enlarged offsets

Write S for the available log height in the two-pair estimate.
Let y be uniform in $[Y,2Y]$, $Y\ge2^S$.
Use $m\in[1,C\sqrt S\log^2 S]$ an integer,
$\lambda=3^m2^{-h}\in[1/2,2]$, with h a positive integer.
The two pairs start at $\lfloor y\rfloor$ and
$\lfloor\lambda y\rfloor$, each with two **fixed** integer offsets
of absolute value at most $2^{S^\rho}$, $0<\rho<1/16$.
For the event that both pairs fail internal counted merger through
$\lfloor S/4\rfloor$ the following bounds hold for every fixed
$\delta>0$.
$$
 \Pr(\text{both fail})\ll_{\rho,\delta,C}
 \begin{cases}
   S^{-1/2+\rho/2},&m<S^{2\rho},\\
   S^{\rho+\delta}(m S^{-3/2}+m^{-2}S^{-1/2}),
                    &S^{2\rho}\le m\le\sqrt S,\\
   S^{-1+\rho+\delta},&m>\sqrt S .
 \end{cases}                                                       \tag{3}
$$
The first estimate, also valid if the multipliers coincide, is
one application of [Two groups (2)](TWOGROUP.md). Its input
$\log(2+V)$ is $O(S^\rho)$.

Here are details of the changes for the last two estimates.
In [Two groups §2](TWOGROUP.md) the periodic comparison needs
only $Y\ge2^S$ since the period is $2^{h+\lfloor S/4\rfloor+2}$.
The first group uses h initial bits. Conditional on those bits
and the fractional part of y, group two still has a Haar input.
For $m\ge S^{2\rho}$ the two probabilities used for the initial
bound through common time m are now $O(S^{\rho/2}/\sqrt m)$
each. Hence the initial joint cost becomes $O(S^\rho/m)$.
The absolute intercepts at registration are still $\exp(O(m))$.
The marginal binomial laws are unchanged by constant offsets.
Thus the exceptional probabilities, log-intercept bounds,
diameter bounds and conditional stage proofs in Two groups and
Cross hold unchanged. In particular at and after the time
$b=\lfloor\min(m^2,S)/\log^4 S\rfloor$ all intercepts are
polynomial in S except on a set of arbitrarily small inverse
power measure, since $b/m\to\infty$ and the half-moment
recurrence has a fixed contraction factor.

In the proof of [Cross §2](CROSS.md), take the minimum power
of S for m to be $2\rho$, independently of the arbitrarily small
stage losses. The initial joint cost is used once, before the
iterations from $t_0=\lceil m\log^2 S\rceil$ to b. These
iterations therefore give $O(S^{\rho+\delta'}/\min(m^2,S))$
for any fixed $\delta'>0$. For $m\le\sqrt S$ the later
conditional costs of [Cross §3](CROSS.md) are unchanged because
the initial offsets no longer enter them. Multiplication by
$O(S^{\delta'}((b/S)^{3/2}+S^{-1/2}))$ gives (3) after taking
$2\delta'<\delta$. In particular the initial loss is paid once,
including when partners change.

## 3. Summing over the two stopped counts

Use the same stopped walk for both widths in [Packets (2)](PACKETS.md)
with target log width $u=R^{\rho/2}$. Write
$L=\log_2 J-u$, $G_*=2^{-L}$,
$G_q=3^q2^{-\lceil L+q\log_2 3\rceil}$ and let $p_q$ be the
stopped count law. We have $G_*/2<G_q\le G_*$. Restrict q to
$|q-L/d|\le\sqrt R\log^2 R$, $d=2-\log_2 3$.
This costs $O_A(R^{-A})$ for every A, and
$\sup_q p_q\ll_\gamma R^{-1/2}$ by [Dissociated (2)](DISSOCIATED.md).
The pointwise error in replacing either average by its common
clock comparison also has arbitrary inverse power accuracy.

For each count q let
$$
       V_q(x)=A_{G_qJ}g(G_q x)-A_{2G_qJ}g(G_q x).
$$
This is the mean of differences of two labels at
$\lfloor G_q x+w_i\rfloor$, with $w_i$ uniform on their
respective intervals. The same description works with the
modified widths and translations in §1. For each fixed $w_i$
the integer offset relative to $\lfloor G_q x\rfloor$ has
at most two possible values, bounded by $O(2^u)$.
Take the union over those choices, **then** integrate over the
$w_i$. This uses at most four fixed pair tests per count in each
integrand.

For $q'\ge q$, put $m=q'-q$ and $S=\gamma R/2$. Change the
integration variable to $y=G_q x$. Then $Y=G_qX\ge2^S$,
$G_{q'}/G_q=3^m2^{-h}\in[1/2,2]$ and $h\ge1$ when $m>0$.
All offsets meet (3) for large R. Every start exceeds
$B2^{S-O(1)}$. Merger by the deadline therefore forces equal
labels within that pair. The norm of each difference is at most
two, so (3) bounds the normalized integral of
$\|V_q(x)\|\|V_{q'}(x)\|$ up to an absolute factor. No
independence of the two real starts is used.

To square the mean over counts, sample q and $q'$ independently
from their ideal law. The total weight at **any** given absolute
difference m is $O_\gamma(S^{-1/2})$. For $m<S^{2\rho}$ this
gives total cost $O(S^{-1+5\rho/2})$. For the rest up to
$\sqrt S$ use
$$
 S^{-1/2}\sum_{1\le m\le\sqrt S}
             (mS^{-3/2}+m^{-2}S^{-1/2})=O(S^{-1}).
$$
Above $\sqrt S$ use the unit total probability. Taking
$\rho,\delta$ small relative to $\epsilon$ proves (1).
Finally pass to integer averages with endpoint errors
$O(1/J+J/X)$, and use the multiplier of Packets §2 at
$J=\lfloor1/(8t)\rfloor$, shrinking $\gamma$ there to
$\gamma/2$. This proves (2).
