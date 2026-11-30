# When can a genuine prime product first land with rounded cofactor one?

Let \(T\) be the ordinary shortcut map, \(J_t(q)\) its odd count in
\(t\) raw steps, and
\[
  S_t(q)=q3^{J_t(q)}2^{-t}.
\]
Starting from \(pq\) with \(q\ge2\), call the first time its positive
trajectory goes below \(2p\) a landing. It automatically lands in
\([p,2p)\), since a true step never drops below half the previous
state. Its rounded quotient by \(p\) is one.

**Pointwise equivalence.** For each integer \(q\ge2\), the following
conditions are equivalent under the cited positive escape-loss and
verified-floor inputs.

1. The positive orbit of \(q\) is bounded.
2. Some \(t\) satisfies \(S_t(q)<2\).
3. For some positive integer \(p\), the landing takes place at a finite
   date \(t\) with \(J_t(pq)=J_t(q)\).
4. Infinitely many genuine prime multipliers have such a landing.

The equivalence of conditions 2–4 is elementary and uses no external
Collatz result. If \(q\) escapes, every positive multiplier with a
landing satisfies the strict integer grade separation
\[
                     J_t(q)-J_t(pq)\ge45.                              \tag{1}
\]
A nonstandard periodic orbit, if one exists, satisfies all four
conditions. The equivalence distinguishes boundedness from escape.

**Direct finite certificate of convergence to 1.** Set \(H=2^{71}\).
At any date, the integer inequality
\[
        q(3H+1)^{J_t(q)}\le 2^t H^{J_t(q)+1}                           \tag{2}
\]
certifies that \(q\) has already visited \([1,H]\). In particular,
any grade-matched landing in condition 3 with
\[
                    J_t(q)\le 3H\log(H/2)                              \tag{3}
\]
certifies actual convergence to one. This second implication uses
only the externally verified floor and elementary arithmetic. It
does not require excluding additional cycles. The inequality (3)
bounds odd departures, not the size of \(q\). Neither the equivalence
nor (3) supplies the witness \(t\) to every positive integer.

## Proof of the scalar and finite statements

For every native parity word write
\(T^t x=3^{J_t(x)}2^{-t}x+E_t(x)\), with \(E_t(x)\ge0\). If the
landing has matching grades, its straight contribution divided by
\(p\) is exactly \(S_t(q)\), so \(S_t(q)<2\).
Conversely take the first \(t\) with \(S_t(q)<2\). Starting at
\(S_0=q\ge2\), the crossing step halves the straight contribution,
so \(1\le S_t(q)<2\). Every sufficiently large prime
\(p\equiv1\bmod2^t\) gives the same length-\(t\) parity word from
\(pq\) and \(q\). At every \(i\le t\) its physical height divided by
\(p\) is \(S_i(q)+E_i(q)/p\). Before \(t\) this is at least two,
and at \(t\) it is below two for all sufficiently large such primes.
Dirichlet's theorem supplies infinitely many. This also handles even
\(q\).

On a bounded positive orbit the deterministic orbit is eventually
periodic. A whole lap with length \(s\) and odd count \(a\) has
strict straight multiplier \(3^a/2^s<1\): the physical return
has positive additive intercept because the lap has an odd step.
Hence \(S_t(q)\to0\). On an escaping orbit the exact ratio is
\[
 {S_t(q)\over T^tq}
 =\prod_{i<t:\ T^iq\text{ odd}}
        \left(1+\frac{1}{3T^i q}\right)^{-1}.
\]
The project's previously checked escape bound makes this ratio
greater than \(97/100\), for every prefix of every positive escaping
source. Initial halvings do not affect it. Since every state of an
escaping trajectory exceeds \(H\), one has
\(S_t(q)>(97/100)H\) throughout. At the landing from \(pq\) the
straight contribution \(q3^{J_t(pq)}2^{-t}<2\), proving (1) since
\((97/100)2^{70}>3^{44}\). In particular \(S_t(q)\to\infty\)
on escape. The external numerical floor includes its endpoint by the
known orbit of a power of two. [PR224, rational loss budget and source dependencies](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/JOINT_ESCAPE_AND_CYCLE_LOSS_BUDGET.md) · [Bařina, 2025, published external floor](https://doi.org/10.1007/s11227-025-07337-0)

If all true states through \(t\) exceeded \(H\), multiplication of
the true step gains would give
\[
 H<T^tq\le q2^{-t}(3+1/H)^{J_t(q)},
\]
contradicting (2). At a grade-matched landing \(S_t(q)<2\), and
\((1+1/(3H))^{J_t(q)}\le\exp(J_t(q)/(3H))\le H/2\) under (3),
which implies (2). The proof of (2) works with any independently
certified positive floor.

For example, \(q=3,p=17\) has the first landing at date four, after
two odd departures on both arms. The quotient is one while \(T^4q=2\).
Their raw states alternate in opposite phases forever. Thus a landing
witness can certify ordinary convergence even when synchronous
counted continuation from that exact date is impossible.

## A prescribed terminal clock with prime multipliers

Fix odd \(q\ge3\) and an integer \(N\ge\log_2 q+2\). There are
\(t\in\{N,N+1\}\), an integer \(a\), and infinitely many genuine
prime \(p\) whose first landing is at \(t\) with grade \(a\), such that
\[
 1\le q3^a2^{-t}<2,\qquad
 J_t(q)-J_t(pq)=\lfloor\log_3 S_t(q)\rfloor .                         \tag{4}
\]
One can choose \(p\le\exp(CN)\) for an absolute \(C\).
The size of \(p\) relative to \(q\) is unrestricted below this bound.

Take the least \(a\) such that \(v=q3^a\ge2^N\). Then
\(2^N\le v<3\cdot2^N\). According as \(v<2^{N+1}\) or not,
take \(t=N\) or \(N+1\). We have \(1\le a<t\), since
\(q3^{N-1}\ge2^N\) for \(q\ge3,N\ge2\). Use the word of
\(a\) initial odds followed by \(t-a\) evens. Its straight value runs up
then halves to its unique first crossing below two at date \(t\).
Its source cylinder has an odd residue \(w\bmod2^t\).
Choose \(p\equiv wq^{-1}\bmod2^t\). The native intercept obeys
\(0\le E_i\le(3/2)^i-1\), since the upper recurrence at every
step is \(E'\le(3E+1)/2\). Because \(2-q3^a2^{-t}\ge2^{-t}\),
\(p>3^t\) suffices for the physical landing at the very same
date. The interval of straight values is contained in \([1,3)\);
taking its base-three logarithm gives the floor in (4).

For the size assertion lift the odd residue to a class modulo
\(2^s\) with least positive representative exceeding \(3^t\),
choosing \(s=\lceil\log_2(3^t+2^{t+1})\rceil+1\).
The interval just above \(3^t\) contains a representative modulo
\(2^t\) and lies below \(2^s\). Linnik's theorem now bounds the least
prime of the lifted class by \(O((2^s)^{C_0})\), as required. Dirichlet
supplies infinitely many primes if the quantitative upper is dropped.
[Prime residue-class bound, Xylouris](https://arxiv.org/abs/0906.2749)

## A three-outcome test at the actual landing

Use a uniform odd integer \(q\in(X,2X]\), or a uniform prime in this
octave. Put \(L=\log X\), \(1/2<\theta<1\),
\(h_0=L^\theta\), \(\nu=\log2-\tfrac12\log3\),
\(\mu=1/\nu\), \(\rho_*=\log2/\log3\), and program the preceding
prime multiplier at \(N=\lfloor\mu\log q+h_0\rfloor\).
Pick any one admissible prime of the indicated polynomial size.
Write \(G=J_t(q)-J_t(pq)\). Fix
\[
 \rho_*-\log2/\log(10/3)<\lambda<\rho_*-1/2 .
\]
The following finite test has error probability tending to zero
with respect to the stated sampling law.

| Observation at the physical first landing | Predicted fate of \(q\) |
| --- | --- |
| \(-G>\lambda h_0\) | Reaches one |
| \(G<0\) and \(-G\le\lambda h_0\) | Reaches an additional positive cycle |
| \(G\ge0\) | Escapes |

This classification-error estimate uses the ordinary first-minimum
tightness and its earlier unconditional transfer to a prime cofactor.
It is a statement about the sample's own fate. Identifying the
limiting masses of the prime sample with the ordinary basin masses
uses the separate ordinary-RH prime sampling result. Products with
a prime cofactor are genuine semiprimes; take the multiplier prime
above \(3^t>q\) as in the construction. The selected multiplier is
allowed to depend on \(q\).

Indeed let \(m\) be the global minimum, \(\tau\) its first time, and
\(h=t-\tau\). The cited source bounds give \(m=O_{\Pr}(1)\),
\(\tau=\mu\log q+O_{\Pr}(\sqrt L)\), hence
\(h/h_0\to1\) in probability. The odd-only case follows from ordinary
octave sampling by bounded domination. The finite simple-prefix
reciprocal bound gives absolute \(c>0\) with
\(cm\le S_\tau(q)\le m\). Thus, with probability tending to one,
\[
 G=\left\lfloor\log_3 S_\tau(q)+J_h(m)-h\rho_*\right\rfloor .
\]
On the standard cycle the grade is \(h/2+O(1)\). For a fixed
minimum whose orbit enters an additional cycle of odd fraction \(\rho\),
it is \(\rho h+O_m(1)\), where
\(\log2/\log(10/3)\le\rho<\rho_*\). The lower bound follows from
the description of each positive cycle's multiplicative gains and
its odd phases being at least three. The strict upper bound follows
from the positive additive intercept on a lap. Thus \(G\to-\infty\)
on each such fixed branch, with the stated separation from the
standard slope. Tightness of \(m\) allows truncation to finitely many
minimum labels before passing to the limit. On escape (1) gives
\(G\ge45\) at every actual landing without a probability exception.
This proves the test. [PR225, ordinary and prime first-minimum tightness and postminimum grades](https://github.com/GettysburgResearch/collatz/blob/c23f820a1c2a1b9a6ab109e8bd47c6d3d6f49a0d/research/astra-open-range-20261130/explorer_b/ORDINARY_POSTMINIMUM_GRADE.md) · [Leen, ordinary minimum-time law](https://doi.org/10.5281/zenodo.23269488) · [Finite simple-prefix reciprocal bound](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/arithmetic/CRITICAL_GRADE_TAIL.md)

The observation is implemented at a true prime-product landing, but
its grade is exactly the scalar (4). The programmed multiplier does
not add independent information about the fate of \(q\). A proof
that the two nonstandard observations have vanishing ordinary mass
would establish convergence via positive precursor density. Their
vanishing is open.

## A fixed-interval finite certificate for standard convergence

There is a purely arithmetic fixed-interval version which distinguishes
the standard cycle from every possible other cycle **at a single
successful witness**. For every \(q\ge2\),
\[
 q\text{ reaches }1\quad\Longleftrightarrow\quad
 \exists\text{ prime }p,\quad
 6 J_t(pq)\ge7 J_t(q)
 \quad\text{at its first landing in }[p,2p).                            \tag{5}
\]
The forward implication permits infinitely many primes. The reverse
implication works even for composite positive multipliers, at any
date satisfying \(T^t(pq)<2p\). No numerical verification floor,
RH, or asymptotic Collatz input is used in (5).

Set \(A=J_t(pq), B=J_t(q)\). Raising to sixth powers, the exact
inequalities \(7^6\le 2^6 3^7\) and \(7B\le6A\) give
\(7^B\le2^B3^A\). The physical upper landing and the nonnegative
affine intercept imply \(q3^A<2^{t+1}\). Thus
\(q7^B<2^t2^{B+1}\), the cleared floor certificate (2) at \(H=2\).
A visit to one or two guarantees a visit to one. This complete
direction is locally proved in Lean as
[theorem surplusForcesOne](RoundedCofactor.lean).

Conversely, for a convergent odd \(q\), choose the programmed late
clocks in (4). As \(N\to\infty\),
\(J_t(q)/t\to1/2\) on the standard cycle and
\(J_t(pq)/t\to\log_3 2>7/12\), since \(2^{12}>3^7\).
All sufficiently late programmed clocks supply the surplus. For even
\(q\), remove its initial halvings from both sources and reattach them
before the constructed landing. If its odd part is one, the first
landing from \(pq\) is \(p\) after those halvings and both counts
are zero. The date and size of the first valid donor for an arbitrary
source are uncontrolled. The proof of (5) provides no unconditional
supply of witnesses for all cofactors.

One may alternatively keep equal grade while moving the upper
threshold on the donor trajectory to
\(2p(1+1/(3H))^{-J_i(pq)}\) at date \(i\), for any verified
\(H\ge2\). A crossing occurs on an even step, and its state is at
least half the current threshold. At a grade-matched crossing the
adjusted scalar \(q(3+1/H)^{J_t(q)}2^{-t}\) is below two, which
implies (2). On a standard cofactor this scalar tends to zero;
choose its first crossing of two, copy the word with \(p\equiv1\)
modulo \(2^t\), and take the prime large enough to preserve the
strict crossing despite the nonnegative intercept. This equivalent
form permits the very small per-odd adjustment of the published
verification floor. It has the same unresolved existence condition.
