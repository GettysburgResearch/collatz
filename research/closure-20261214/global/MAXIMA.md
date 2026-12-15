# A limiting energy for short and long maxima of the primitive profile

**Proposed written theorem with the indicated inputs.**
A temporal maximum of the primitive profile increments gives
a limit with an explicit gap in case of failure. A different
maximum detects escape without a contribution from cycles.
These are sharp forms of the lower bound argument of
[DILATION](DILATION.md).

Use [PRECRITICAL](../trits/PRECRITICAL.md),
[MEETING](../trits/MEETING.md), [ENTRANCE](../trits/ENTRANCE.md),
[WINDOW](../trits/WINDOW.md), [SYNTHESIS](SYNTHESIS.md)
and [DILATION](DILATION.md), including their research
dependencies. The pair limit below is the version of
MEETING for fixed affine arms. The extension to a maximum
before computing the energy uses the restriction to at most
two distinct labels in DILATION.

## 1. Statement

Use $V,M_i$ and $C_i(a)$ of [SYNTHESIS §1](SYNTHESIS.md), so
$$
  C_i(a)=M_i[2V((a+1/2)/M_i)-V(a/M_i)-V((a+1)/M_i)] .
$$
Let a be uniform among the integers in $[2^n,2^{n+1})$. For
each cyclic component C write $p_C$ for the ordinary density
and $d_C$ for its cycle length in shortcut steps. Write p for
the total density missing 1, $p_\infty$ for the escape density
and $\beta=\sqrt{\mu/\pi}$, $\mu=1-\tfrac12\log_2 3$.
Then
$$
 \boxed{\begin{aligned}
   \lim_n\sqrt n\ \mathbb E_a\max_{5n\le i<10n}|C_i(a)|^2
     &=\lim_n\sqrt n\ \mathbb E_a\limsup_{i\to\infty}|C_i(a)|^2\\
     &=2\beta\left(1-\sum_{C\ \mathrm{cyclic}}p_C^2/d_C\right).
 \end{aligned}}                                                     \tag{1}
$$
This equals $\beta$ if every positive integer reaches one.
Otherwise it exceeds $\beta$ by an amount in
$[\beta p/3,2\beta p]$ by [MEETING (3)](../trits/MEETING.md).
Thus an upper bound $\beta+o(1)$ along any unbounded sequence
for the first statistic would suffice. We do not obtain this
bound.

At earlier dates $L/n\to c$ with $0<c<1/\mu$ and any integers
$b_n\to\infty$,
$$
 \boxed{\displaystyle
       \lim_n\sqrt n\ \mathbb E_a
          \max_{L\le i<L+b_n}|C_i(a)|^2
                           =\frac{2}{\sqrt{\pi c}} .}            \tag{2}
$$
The same limit holds if the maximum is a supremum over all
$i\ge L$. In particular the transition between (2) and (1)
has a contribution specific to the cyclic components.

Finally let $d(a)$ be the distance of the scalar sequence
$(C_i(a))_{i\ge0}$ to the uniform closure of eventually
periodic sequences, with the supremum norm. Equivalently
$$
     d(a)=\tfrac12\lim_{m\to\infty}\lim_{J\to\infty}
           \sup_{\substack{i,j\ge J\\i\equiv j\bmod m!}}
                              |C_i(a)-C_j(a)|.
$$
Indeed in each of the finitely many classes the best
constant is the midpoint of the range. Both limits exist
by nesting, and arbitrary periods divide some factorial.
We obtain
$$
 \boxed{\displaystyle
 \begin{aligned}
  \beta p_\infty(1-p_\infty)
       &\le \liminf_n\sqrt n\,\mathbb E_a d(a)^2\\
       &\le \limsup_n\sqrt n\,\mathbb E_a d(a)^2
                       \le \beta p_\infty(1+p_\infty).
 \end{aligned}}                                                     \tag{3}
$$
In particular the lower limit is zero exactly when every
ordinary orbit is bounded, since the standard component
has positive density and so does any individual escaping
component.

## 2. Pair inputs with arbitrary fixed arms

Consider two fixed integral arms $3^{k_j}w+c_j$ with
$k_j\ge0$, signed integer $c_j$ and w uniform on the
integers of
$$
                     [2^{n-t_0}/b,2^{n+1-t_0}/b),
                   \qquad b=1\text{ or }3 ,
$$
allowing bounded endpoint adjustments and a fixed $t_0$.
Let h be the corresponding two-arm potential on the fresh
binary tape as in [ENTRANCE §1](../trits/ENTRANCE.md).
Use the event $A_l$ of **effective** nonfusion at date l,
comparing the two pairs consisting of state and grade
$k_j+Q_l$ with $Q_l$ the ordinary count through l steps.
Let $B_l$ require different states at that date. Let
$A_\infty,B_\infty$ mean survival at all dates.
For these fixed arms we use the following formulas:
$$
 \begin{aligned}
 \sqrt n\,\Pr(A_L),\quad\sqrt n\,\Pr(B_L)
                 &\to 2h/\sqrt{\pi c} && (L/n\to c<1/\mu,\ c>0),\\
 \sqrt n\,\Pr(A_\infty),\quad\sqrt n\,\Pr(A_{5n-t_0})
                 &\to 2h\beta,\\
 \sqrt n\,\Pr(B_\infty),\quad\sqrt n\,\Pr(B_{5n-t_0})
                 &\to 2h\beta(1-S),\qquad
                      S=\sum_{C\ \mathrm{cyclic}}p_C^2/d_C .
 \end{aligned}                                                       \tag{4}
$$
In the first line, the upcoming parity words of each fixed
length on $A_L$ are asymptotically independent and fair
at the scale of these probabilities. Use the unnormalized
statement with error $o(n^{-1/2})$, also when $h=0$.

We spell out how [PRECRITICAL (1)](../trits/PRECRITICAL.md)
and [MEETING (1)](../trits/MEETING.md) apply with these
changes. In PRECRITICAL §2 take the early cut
$m=\lfloor\eta n\rfloor$. The first m digits of w are
fair up to exponentially small error and the fixed arms
give the same bounds (3) there by [CUTS (6)–(7)][C].
The gap d is now the gap of **effective** grades. Its
expectation tends to h. On every retained prefix the pair
has the same form
$$
    X=3^{g_1}w'+b_1,\quad Y=3^d X+e,\qquad
    |e|\le 2n^{12}3^d,\quad
    g_1=m/2+O(\sqrt n),\quad d=O(\sqrt n).
$$
Here $w'$ has log length $n-m+O(1)$ and its interval has
ratio two up to rounding. This follows by expanding the
initial affine arms as in ENTRANCE §3. In PRECRITICAL §§3–4
the log spacing is unchanged up to $O(1)$ for a fixed
initial exponent on a given binary word, and all cofactor
and cell log lengths change by at most $O(1)$ from the
fixed interval multiplier. The two margins there are linear
in n. Thus the same conditional comparison gives survival
mass $\operatorname{erf}(d/\sqrt{n(c-\eta)})+o(1)$ and
the product word law on this mass, uniformly on each
retained bounded grade range. The last early-cut calculation
there uses only the expected gap and the second moment bound.
This proves the first line of (4).

For the remaining lines, use the two finite label systems
$H_t,H_q$ of MEETING §§3–4. Each system keeps a finite list
of components. On the escaping components retained it measures
time modulo a prime K. On retained cycles the first system
measures time modulo $d_C$ and the second uses the increments
$d_C e-q_C\bmod K$, where e is the odd bit and $q_C$ the cycle
odd count. Choose K greater than the retained periods. The
only phase adjustment is in the second system. Subtract
$d_C k_j$ modulo K from the initial count phase of arm j on
each such C. Indeed with count phase $\theta$,
$$
       \theta(X_j)-d_C k_j=
         \theta(T^l X_j)-d_C(k_j+Q_l(X_j))+q_C l\bmod K .
$$
Thus equality of states and effective grades at the same
date forces equality of adjusted initial phases. The time
labels need no adjustment.

The finite-character calculation of [MEETING §§2–3](../trits/MEETING.md)
now gives for each system with the event H of unequal labels
$$
         \sqrt n\,\Pr(H)\to 2h\beta
                 (1-p_*^2-\sum_{C\ \mathrm{retained}}p_C^2/K_C)
                                                                    \tag{5}
$$
where $p_*$ is the omitted mass, and $K_C$ the number of
phases retained for C. In detail the adjusted initial
character $\zeta^{-k_j}F(X_j)$ has transport factor
$\zeta^{-g_j}$ at the cut, as required for the two given
arms, with a common time phase. On retained prefixes the
progression comparison of MEETING §2 applies as above, now
with middle cut $s=\lfloor n/2\rfloor$. The log height
is $n-\mu s+O(\sqrt n)$, the grade difference uses the
effective exponents, and bounded endpoint errors are
negligible. This gives the same kernel (7) there. The
Brownian calculation of ENTRANCE §3 already permits these
fixed arms and the initial interval multiplier. The zero
characters use the invariant-label comparison, which has
no shift. Thus the pair constants are those of MEETING §3
multiplied by the present h instead of the adjacent-pair
potential, giving (5).

For clarity, $H_q\subset A_\infty$ and $H_t\subset B_\infty$.
The first line of (4) as $c\uparrow1/\mu$ gives the upper
bound on the second line. Use (5) for $H_q$, then let K
grow and exhaust the components for the matching lower
bound. For the last line the lower bound follows in the
same way from $H_t$. For the upper bound use
$$
 \Pr(B_{5n-t_0})\le\Pr(A_{5n-t_0})-\Pr(H_q)+\Pr(H_t)+o(n^{-1/2}).
$$
Indeed a pair in $H_q$ but outside $H_t$ must be on the
same retained cyclic component with equal time phases.
Its two states agree if both have reached the cycle.
The error is bounded as at the end of MEETING §4. On the
surviving s-prefixes the single-arm progressions have log
spacing $\gamma s/2+O(\sqrt n)$, $\gamma=\log_2 3$,
log height $n-\mu s+O(\sqrt n)$, and the remaining time
$5n-t_0-s$ has linear excess over the critical date for
that height. Thus being in a fixed retained cyclic component
and still off-cycle costs $o(1)$ on each retained prefix
by that comparison. The prefix probability is $O(n^{-1/2})$,
with the same grade and residual truncations as ENTRANCE.
Apply (5), let K grow and exhaust the components. This
completes (4).

## 3. The maximum before averaging

Use the finite centered truncations of
[RESPONSE (2)](../trits/RESPONSE.md) as in DILATION §2.
For the finite-time maximum with initial L we use the label
$$
                  G(X)=(g_i(X))_{L\le i<L+b_n}
$$
in the supremum norm, allowing also all $i\ge L$.
For the infinite limsup use the class of $(g_i(X))_{i\ge0}$
in the space of bounded sequences modulo sequences tending
to zero, with its quotient norm. Either label gives exactly
the proposed maximum or limsup as $\|\mathcal B(G,a)\|$
by [SYNTHESIS (3)](SYNTHESIS.md).

The uniform approximation by finite truncations in
$n^{1/4}L^2$ holds in both cases. For the quotient use
[DILATION §2](DILATION.md) directly, since shift is an
invertible isometry there. For the finite-time maximum
use fusion by any fixed positive fraction of n smaller
than both one and the limiting $L/n$. Labels agree on
this fusion, so the same argument applies. Likewise each
fixed truncated family has at most two different label
values outside probability $o(n^{-1/2})$, applying
[CUTS (4)][C] at this earlier fraction as needed.

Conditional on $a\bmod 3$ and any fixed denominator-clearing
prefix of length $t_0$, a given pair of arguments has the
form used in §2 at that date. The remaining time in a
finite-time label begins at $L-t_0$. Use (4) to compute
the scaled expected squared distances of each pair. In
the precritical test the squared distance is four on any
word disagreement, zero otherwise. A fixed initial word
length b gives a fraction $1-2^{-b}$ of the limiting
survival mass. Upper bound by survival, then let b grow.
In the late test with $L=5n$ the two terminal integers
at L are less than $2^{5n}$ for large n. Indeed the
fixed affine arms at $t_0$ are $O(2^n)$ and
$1+T x\le (3/2)(1+x)$, with $1+5\log_2(3/2)<5$.
The next $5n$ bits distinguish any two such distinct
integers by the parity dictionary. For the quotient norm
at infinity, the distance is two precisely on $B_\infty$:
eventual parity agreement implies agreement of states
by the same dictionary.

After multiplying by $\sqrt n$, the resulting expected
squared distances for each pair tend to
$$
             h\cdot\begin{cases}
               8/\sqrt{\pi c} &\text{in (2)},\\
               8\beta(1-S) &\text{in either test of (1)} .
             \end{cases}                                          \tag{6}
$$
Here h is now averaged over the stopping prefixes, exactly
as in [SYNTHESIS §2](SYNTHESIS.md). For the removal of
the date truncation, nonzero distances require nonfusion
before a fixed positive fraction of n. The same bound
$O_{\rm tr}((1+t_0)/\sqrt n)$ up to half that fraction
and the exponential stopping tail apply as in DILATION.

For real coefficients summing to zero and **at most two**
distinct vectors in any normed space, one has the identity
$$
      \left\|\sum_j c_j G_j\right\|^2
         =-\tfrac12\sum_{j,k}c_j c_k\|G_j-G_k\|^2 .              \tag{7}
$$
Group the coefficients of each value to see this. The
exceptional configurations cost $o(n^{-1/2})$ in every
fixed truncation. Thus the limiting coefficient in (6)
multiplies $K_{\rm tr}$ of SYNTHESIS §2, tending to $1/4$
on removing the truncations. This proves (1)–(2).

## 4. The periodic quotient

Use the quotient by the uniform closure of eventually
periodic sequences. Here too the shift induces an invertible
isometry. The norm of the parity label equals zero on
bounded orbits, one on escaping orbits: approximation within
distance strictly less than one by an eventually periodic
sequence would make its signs eventually periodic, which
forces a bounded orbit. Thus the lower bound in (3) follows
directly from [DILATION (4)](DILATION.md).

For the upper bound compare elementary squared distances.
Let $I$ be the escape indicator. In this quotient,
$$
    \|G(X)-G(Y)\|^2
       \le |I(X)-I(Y)|^2
          +4\mathbf1_{\{X,Y\ \mathrm{both\ escape,\ never\ meet}\}}.
$$
For a fixed pair as in §2 the first term has scaled limit
$4h\beta p_\infty(1-p_\infty)$ by the invariant comparison.
The event on the right has scaled upper limit
$2h\beta p_\infty^2$. To see this, distinguish bounded
components by the time system of (5), choosing only
finitely many cyclic components and omitting all escapes.
Its disagreement event is disjoint from this event and
both are contained in $B_\infty$. Subtract (5) from the
last line of (4), then exhaust the cyclic components.

In fact the scaled probability of that event tends to
$2h\beta p_\infty^2$. Consider the system separating **all**
cyclic components with their time phases and keeping a single
label for all escapes. Its disagreement probability has scaled
limit $2h\beta(1-S-p_\infty^2)$. For this assertion the
finite exhaustion error vanishes as follows. For the omitted
cyclic union of mass r, disagreement not recorded in the
finite system needs at least one member of that union and
failure of effective fusion through $s=\lfloor n/2\rfloor$.
On each retained s-prefix a single arm has probability
$r+o(1)$ of this invariant mark by the same one-arm
comparison used at the end of §2. The truncation errors
can be made arbitrarily small on the scaled probabilities,
and then $r\to0$. Hence (5) passes to this countable system
by taking limits. Its disagreement and a nonmeeting pair
of escapes partition $B_\infty$ exactly, since on one
cyclic component equal time phases imply eventual meeting.
Subtract from (4) for the assertion.

For the final comparison assign an auxiliary vector
$\widetilde G(X)$, zero on bounded trajectories and the
unit coordinate vector in $\ell^1$ of its eventual simultaneous
meeting class on escaping trajectories. Use the common date
for this equivalence relation also on rational starts.
The squared distance between two such vectors is exactly the
right side of the preceding inequality. When the current
affine labels assume at most two values after fusion, both
G and $\widetilde G$ are constant on each of those groups.
Thus the norm of the centered sum for G is bounded by that
for $\widetilde G$, by grouping the coefficients first.
This order of comparison avoids multiplying pair inequalities
by coefficients of mixed sign.

For the auxiliary label the pair limits are now
$4h\beta p_\infty(1+p_\infty)$. Apply (7) and pass through
the finite truncations as before. Simultaneous fusion forces
equal auxiliary labels, which suffices for the tail bound.
The multiplier $1/4$ gives the upper bound in (3).

See [check_maxima.py](check_maxima.py) for finite arithmetic
checks of the effective phase sign, the window length and
the two-value comparison.

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md

