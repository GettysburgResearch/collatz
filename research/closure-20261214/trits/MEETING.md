# Exact probability of ever meeting after the binary tape ends

**PROPOSED written theorem, source-qualified.** Start the
ordinary shortcut at adjacent positive integers. A surviving
pair at the end of the binary tape has a universal probability
of never meeting with equal odd counts. If we ask only for
the same physical state at the same time the probability
instead detects all failures, with a gap **linear** in their
ordinary density. The infinite-time proportions can both be
read at the single finite date $5n$ in the limit.

We use [PRECRITICAL](PRECRITICAL.md),
[ANTIPHASE](ANTIPHASE.md), [CYCLIC](CYCLIC.md),
[ENTRANCE](ENTRANCE.md), [AFFINE][A], [PAIR][P] and
their dependencies. The mixed clock calculation also uses
the odd-step twist of [TWIST §3][T].
We have no upper bound matching the success value for
physical nonmeeting.

## 1. Statement and finite criterion

Use $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Let a be a uniform
integer on $[2^n,2^{n+1})$. With $T(2x)=x$, $T(2x+1)=3x+2$
and $Q_j$ the odd count before date j, put
$$
 \begin{aligned}
       A_j&=\{(Q_j(a),T^j a)\ne(Q_j(a+1),T^j(a+1))\},\\
       B_j&=\{T^j a\ne T^j(a+1)\},\\
       A_\infty&=\bigcap_{j\ge0} A_j,\qquad
       B_\infty=\bigcap_{j\ge0} B_j .
 \end{aligned}
$$
Thus $B_j\subseteq A_j$, and the two sequences of events
are decreasing. A meeting here always uses the **same**
date on both arms. For each cyclic component C let $p_C$
be its ordinary density and $d_C$ its period in shortcut
steps, including the even steps. Let p be the ordinary
failure density.

For every sequence of integers $L\ge n$ with
$(L-n/\mu)/\sqrt n\to+\infty$ we have
$$
 \boxed{\begin{aligned}
    \Pr(A_L\mid A_n),\ \Pr(A_\infty\mid A_n)
                 &\longrightarrow\sqrt\mu ,\\
    \Pr(B_L\mid A_n),\ \Pr(B_\infty\mid A_n)
                 &\longrightarrow\sqrt\mu\left(
                            1-\sum_{C\ \mathrm{cyclic}}
                                  \frac{p_C^2}{d_C}\right).
 \end{aligned}}                                                    \tag{1}
$$
For the first line it even suffices that
$\liminf_n L/n\ge1/\mu$. In particular
$$
 \boxed{\displaystyle
        \text{all positive starts reach one}
     \quad\Longleftrightarrow\quad
           \liminf_n\Pr\{T^{5n}a\ne T^{5n}(a+1)\mid A_n\}
                                    \le \sqrt\mu/2 .}             \tag{2}
$$
The limit exists, and without assuming convergence the
excess above $\sqrt\mu/2$ lies in
$$
             \left[\frac{\sqrt\mu}{6}p,\ \sqrt\mu\,p\right].       \tag{3}
$$
Indeed the standard component has period two and density
$1-p$. There is no other cycle of period at most two.
A cycle must include an odd state, and if the period is
two, two odd steps increase, while an odd and an even step
return only the odd state 1. Thus every other cycle has
$d_C\ge3$ and the additional sum of $p_C^2/d_C$ is at
most $p^2/3$. Use $p-p^2/2-p^2/3\ge p/6$ and the positivity
of p in the presence of even one failure by
[RECORD_CONES (5)][E]. The same criterion can be written
without measuring $A_n$, by conditioning instead on $A_{5n}$
and replacing the right side by $1/2$.

## 2. Two rational phases

Let $\omega,\zeta$ be fixed roots of unity, not both one.
Take a mark $|F|\le1$ with $|F|^2$ of ordinary mean q and
$$
                    F(Tx)=\omega\,\zeta^{x\bmod2} F(x)            \tag{4}
$$
on all positive integers. We will use the following two
comparisons. First, for uniform real y in $[1,2)$,
$X=\lfloor2^M y\rfloor,\ Y=\lfloor2^M3^k y\rfloor$ with
$M\to\infty$ real, $k\ge0$ integral and $k/\sqrt M\to z$,
$$
          \mathbb E F(X)\overline{\zeta^{-k}F(Y)}
                      \longrightarrow q\operatorname{erfc}(\sqrt\mu\,z).
                                                                    \tag{5}
$$
Second, on the adjacent integer pair of §1, with h the
two-arm potential of [PRECRITICAL](PRECRITICAL.md),
$$
          \sqrt n\,\mathbb E|F(a)-F(a+1)|^2
                               \longrightarrow4h q\sqrt{\mu/\pi}. \tag{6}
$$
When both roots of unity are one, (6) holds with ordinary
variance in place of q if F has an ordinary mean, by
[CUTS (3)][C] for the indicators we use in this case.

### The full interval

We detail how (5) follows from the clock proofs to account
for the exponent k in the comparison. Write
$\omega=e^{2\pi i\alpha},\ \zeta=e^{2\pi i\beta}$ with
rational $\alpha,\beta$. The counting translates W of
[ANTIPHASE §2](ANTIPHASE.md) obey
$$
         W(v)=\tfrac12\omega^{-1}W(v-1)
               +\tfrac12(\omega\zeta)^{-1}W(v-1+\gamma).
$$
Indeed removal of the trit class now retains the odd count
and state jointly as in [TWIST §2][T], since the original
mark is $\omega^{-j}\zeta^{-Q_j}$ times the later mark.
Iterating and comparing adjacent binomial weights gives
$W(v+\gamma)=\zeta W(v)$ and then $W(v+1)=\omega^{-1}W(v)$.
These imply W is zero. The orders of the phases give
incommensurable periods and then a nontrivial multiplier
rules out a nonzero constant. Thus the fixed angular
coefficients vanish in the limit.

Extend angular functions by $f(v+1)=\omega^{-1}f(v)$ as
in [CYCLIC §2](CYCLIC.md), on frequencies
$\ell\in\mathbb Z-\alpha$. Use the unitary
$\mathcal R f(v)=\zeta^{-1}f(v+\gamma)$.
Its multiplier has phase $\ell\gamma-\beta$ modulo one.
In the stopped band formula of [ANTIPHASE §2](ANTIPHASE.md)
the factor at elapsed time t and grade j is
$\omega^{-t}\zeta^{-j}$, which gives precisely the stated
extension and $\mathcal R^j$ with the remaining constant
$\omega^{-1}$. Local **counted** joins on one family at
a common time preserve the marks, since both counts are
equal. Hence the angular bounds there survive as in
[TWIST §3][T]. The branch and temporal factors have modulus
one. All band comparisons, the two endpoint estimates
and the weight inversion of ANTIPHASE apply with this
operator. If $\alpha$ is integral, the zero frequency is
omitted in the bands and its squared norm tends to zero
by the ordinary mean just proved. No frequency has
$\ell\gamma-\beta\in\mathbb Z$ by rationality of the
phases and their nontriviality. In particular, with the
angular function $F_M$ of ANTIPHASE one obtains
$$
            \langle F_M,\mathcal R^K F_M\rangle
                       \to q\,\operatorname{erfc}(\mu^{3/2}|z'|)
                                  \quad(K/\sqrt M\to z').
$$

For transport in [ANTIPHASE §3](ANTIPHASE.md) use the same
$t,j,j_0,K=k+j_0$ as there. At the mixed-family join,
the actual state after t steps from Y has initial grade
higher by $j-j_0$ than the representative at grade $j_0$.
Thus its mark is $\zeta^{j-j_0}$ times the representative
mark by (4), since it uses that many fewer odd departures
to the common endpoint. Multiplying by
$\zeta^{-k}\omega^{-t}\zeta^{-j}$ leaves
$\omega^{-t}\zeta^{-K}$. Returning the log coordinate to
the unit interval uses $\omega^{-1}$ per upward unit
shift as in CYCLIC. Consequently it is
$\zeta^{-k}F_{M+\gamma k}$ that is approximated by
$\mathcal R^K F_M$. The product of one angular function
and the conjugate of the other is ordinarily periodic,
with the two fixed factors of $\mathcal R$ cancelling
under simultaneous translation. The weighted integration
argument of ANTIPHASE proves (5).


### From the full interval to the adjacent pair

We need (5) also in the setting of [AFFINE (1)][A].
Here the lower state X has spacing a power of three,
with arbitrary residue and log spacing bounded by a fixed
multiple of the log cofactor length. The upper state is
$3^k X+e$ with $|e|\le3^k2^{o(M)}$ and the cofactor
variable uniform on an octave, where M is the log of the
product of spacing and cofactor length. In (5) the means
of $|F|^2$ transfer by the single-arm comparison since
that mark is invariant.

For the pair, apply [AFFINE §§1–2][A] with the grading
of its two arms starting at $0,k$. The spacing comparison
there still holds for the product of the marks, including
the factor in (5). Indeed on arm i of starting grade
$d_i$, after j steps we can replace
$\zeta^{-d_i}F(X_i)$ by
$$
                  \omega^{-j}\zeta^{-g_i}F(T^j X_i),
          \qquad g_i=d_i+Q_j(X_i).
$$
On the grade bin of lower edge $k_i$ this has $g_i=k_i+u$
and state in the family $3^u w_i+b'$ of that proof.
Counted fusion with the representative of grade $k_i$
makes the displayed expression exactly
$\omega^{-j}\zeta^{-k_i}F(w_i)$. Thus the replacement by
a bounded cell test is valid with the same errors. On the
resulting full interval remove e and use real dilates with
rounding as in [AFFINE §3][A]. These use counted joins
of two equal-grade inputs, which preserve (4). This proves
the progression comparison with the same leading term.

Now expose $s=\lfloor n/2\rfloor$ binary places of a, with
grades $g_i$ on the two arms. Their marks coincide on
fusion. Otherwise the states have precisely the progression
form above, with $k=|g_1-g_2|$ and normalized offset
polynomially bounded outside the residual discard of
[ENTRANCE §3](ENTRANCE.md). As there truncate to bounded
$(g_i-s/2)/\sqrt n$, and then restore the tails using (6)
of ENTRANCE. With $u_i=(g_i-s/2)/\sqrt n$ the conditional
squared difference on these retained prefixes is
$$
       2q\operatorname{erf}
         \left(\sqrt{\frac{\mu}{1-\mu/2}}\,|u_1-u_2|\right)+o(1)
                                                                    \tag{7}
$$
by (5), uniformly by subsequences, since the lower log size
is $n-\mu s+O(\sqrt n)$. The common $\omega^{-s}$ cancels,
and the remaining relative factor is exactly $\zeta^{-k}$
on the higher arm. The Brownian calculation of
[ENTRANCE §3](ENTRANCE.md) now applies to (7) as its kernel
at s. The derivative in [ONE (5)](ONE.md) gives
$4q\sqrt{\mu/\pi}$ for this kernel at duration $1/2$.
This proves (6).

## 3. Reading a finite quotient on the initial pair

Choose a finite list of components, cyclic or escaping.
Partition each retained C into $K_C$ classes by an integer
phase $\theta_C(x)$ modulo $K_C$, with
$$
            \theta_C(Tx)-\theta_C(x)
                    =b_C+a_C(x\bmod2)\pmod{K_C},\qquad
                  \gcd(a_C,b_C,K_C)=1.                            \tag{8}
$$
Keep both the component name and phase. All omitted components
get the single label $*$, of density $p_*$.
For the two label values let H be the event that they differ.
Then
$$
 \boxed{\displaystyle
     \Pr(H\mid A_n)\longrightarrow
               \sqrt\mu\left(1-p_*^2-\sum_C p_C^2/K_C\right).}    \tag{9}
$$
Indeed a common endpoint with equal counts implies equal
labels by adding (8), so $H\subseteq A_\infty$. On a
retained C, use the $K_C$ characters
$$
       F_{C,j}(x)=\mathbf1_C(x)
                         \exp(2\pi i j\theta_C(x)/K_C).
$$
The phase is only evaluated on C. The indicator of unequal
labels is half the sum of the squared differences of all
the label indicators, including $*$. Parseval on the
finite class set replaces the sum from C by $1/K_C$ times
the sum of squared differences of the characters. The
zero character uses $p_C(1-p_C)$ in (6), each nontrivial
character uses $p_C$ by (8), and $*$ uses
$p_*(1-p_*)$. Adding, multiplying by one half and dividing
by $\sqrt n\Pr(A_n)\to2h/\sqrt\pi$ gives (9).

## 4. Comparing the time and count phases

On each retained cyclic C let $q_C$ be the odd count on
the cycle of length $d_C$. Choose a prime K larger than
all retained periods. Use two different label systems of §3.

* The **time** phase on C increases by 1 at every step,
  taken modulo $d_C$.
* The **count** phase on C increases by
  $d_C(x\bmod2)-q_C$ at a departure from x, taken
  modulo K.

The sums of the increments around the cycle vanish modulo
their respective moduli, so both phases exist by choosing
a value at one cycle point and pulling back. The second
satisfies (8) because $0<d_C<K$. On a retained escaping
component use the **same** phase in both systems, increasing
by one modulo K. This exists by assigning successive
integers on one escaping ray and pulling back at first
intersection. It has no periodic consistency condition.
On omitted components both systems have the single label $*$.
Write $H_t,H_q$ for the respective disagreement events.

By (9) for $H_q$,
$$
     \liminf_n\Pr(A_\infty\mid A_n)\ge\sqrt\mu ,
$$
on first taking K arbitrarily large at each fixed list and
then exhausting the components. Conversely
$A_\infty\subseteq A_{\lfloor cn\rfloor}$ for every
$1<c<1/\mu$. By [PRECRITICAL (1)](PRECRITICAL.md) the
latter has conditional probability tending to $1/\sqrt c$.
This also bounds $A_L$ if $\liminf L/n\ge1/\mu$. Taking
$c\uparrow1/\mu$ proves the first line of (1).

Now $H_t\subseteq B_\infty$. Thus (9) for $H_t$, with
the same order of limits, gives the lower bound in the
second line of (1). For the other direction use
$$
             H_q\setminus H_t\ \subseteq\
                            A_\infty\setminus B_\infty .
$$
In fact such a pair lies on the same **retained cyclic**
component and has equal time phases there. Once both
are on the cycle they are at identical sites. On an
escaping component the two systems agree. More generally
for finite L the same argument gives
$$
      \Pr(B_L\mid A_n)\le
          \Pr(A_L\mid A_n)-\Pr(H_q\mid A_n)+\Pr(H_t\mid A_n)+o(1)
                                                                    \tag{10}
$$
provided $(L-n/\mu)/\sqrt n\to+\infty$. For the error it
suffices that pairs in $A_n$ with a member on a retained
cyclic component still off its cycle at L have conditional
probability tending to zero.

To see this expose only the first $s=\lfloor n/2\rfloor$
bits, keeping $A_s$ as a necessary condition. It costs
$O(n^{-1/2})$ and the same bounded-grade and residual
truncation of §2 applies. On each retained prefix use
[PAIR (1)][P] on each individual progression, comparing
the full terminal state after $L-s$ steps. The log spacing
is $\gamma s/2+O(\sqrt n)$ and the date exceeds this divided
by $\mu$ by a linear margin. Membership of a retained
component and being off the cycle are terminal-state tests.
On the full octave of log size $n-\mu s+O(\sqrt n)$ the
probability tends to zero by [CYCLIC (7)](CYCLIC.md) and
its record-clock proof. Uniformity on bounded grade ranges
follows by taking sequences. Multiply by the prefix cost
and restore the tails, which proves the required error.

Use (9) twice in (10) and the first line of (1).
The resulting upper limit is at most
$$
         \sqrt\mu\left(1-\sum_{C\ \mathrm{retained\ cyclic}}
                                  p_C^2(1/d_C-1/K)\right).
$$
Let K grow and exhaust the cyclic components. This proves
the remaining upper bound, completing (1)–(3).

[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[T]: https://github.com/GettysburgResearch/collatz/blob/804b0170ac090082ec214586bd2674dacc4f116f/research/trace-fibres-20261213/sampling/TWIST.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

