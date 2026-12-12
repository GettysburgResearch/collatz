# A terminal root with no gain greater than one

**Proposed written lemma for [MEETING](MEETING.md).** Use the
reverse boundary measure \(\mu_-\) from
[BOUNDARY](../avoidance/BOUNDARY.md). This is an infinite measure
on bit words in **reverse** order, with walks of heights
\(-S_j=\alpha j-Q_j\), where \(\alpha=\log_3 2\).
Write \(F_i(z)=(3^i z+i)/2\) on the trits \(\mathbb Z_3\),
and for a reverse word f write
\[
        z(f)=\lim_{t\to\infty} F_{f_1}\circ\cdots\circ F_{f_t}(0).
\]
The limit exists almost everywhere since the number of ones
tends to infinity. At a trit y define
\[
 D(y)=\sup\{3^b2^{-l}:\text{a legal inverse from y
                     has b ones and length l}\}.
\]
The empty word is allowed. Legality means the inverse belongs
to \(\mathbb Z_3\). On positive integers it is equivalent to an
ordinary positive shortcut predecessor. The terminal random
variable B of [PHASE](../avoidance/PHASE.md) is \(D(z(f))\).

We prove
\[
 \boxed{\displaystyle
     \mu_-\{f:D(z(f))=1,\quad z(f)=1\bmod 3\}>0.}               \tag{1}
\]
The infinite constraint on D matters. A fixed finite depth alone
would give no lower bound for a one-step first-meeting probability.
The argument uses the square-gain comparison idea of
[Weaver, paper 178](https://rstation.ai/problems/collatz/papers/178)
with a **fractional** power adapted to the boundary measure.

## 1. A uniform affine estimate

Write \(p=1-\alpha<1/2,\ \kappa=-\log_2 p>1\).
For \(C>1,\ U>0\) let
\[
       \Omega=\{\inf_j(-S_j)>-U,\quad
                            \sum_{j\ge0}3^{S_j}\le C\}.
\]
These sets exhaust almost all words, have finite mass, and some
have positive mass. Indeed on a fixed lower barrier the mass at
time j and reverse height w is
\(O_U((1+|w|)^3(1+j)^{-3/2})\) by BOUNDARY (1) and the
kernel [BALLOT (3)](../path/BALLOT.md). Sum against \(3^{-w}\)
over the unit lattice \(w>-U\), then over j, to see that the
sum defining the second restriction is integrable there.

For **every** unit \(a\in\mathbb Z_3^\times\), \(b_0\in\mathbb Z_3\)
and \(R\ge1\), we claim
\[
  \mu_-\{f\in\Omega:D(a z(f)+b_0)>R\}
                     \ll_{C,U} (1+\log R) R^{-\kappa}.           \tag{2}
\]
In particular B is finite almost everywhere. Write \(A=\log_2 R\).
Stop an alternative inverse on first exceeding gain R, and write
v for its word in reverse order, l for its bit length, b for its
number of ones. Then \(b\ge1\) and
\[
                 A<\lambda b-l\le A+\lambda-1,
                        \qquad \lambda=\log_2 3 .
\]
At most one l is possible for each b. Under independent critical
bits P with probability \(\alpha\) of one, the total probability
of these v for given b, even omitting legality, is
\[
                          O((1+A)(1+b)^{-3/2}).                 \tag{3}
\]
Up to the penultimate date the reflected walk with initial
height \(A/\lambda\) stays nonnegative and ends in a fixed
bounded interval. Raise all heights by one for strictness
and apply BALLOT (3), using \(l\ge b\).

Fix v. Legality of v determines \(z(f)\bmod 3^b\) uniquely,
by the unit condition on a. Look at the actual prefix u of f
through its b-th one, and write H for its length and
\(w=\alpha H-b>-U\). Its real affine intercept is
\[
            \beta_u=\frac12\sum_{j=0}^{H-1}u_{j+1}3^{S_j(u)}
                          \le C/2 .
\]
Its gain \(3^b2^{-H}\) equals \(3^{-w}\). For fixed H, the
possible values of \(3^w\beta_u\) differ by **ordinary integers**
since the intercept differences lie in \(3^b\mathbb Z_3\)
and denominators of the normalized intercepts divide \(3^b\).
Distinct words give distinct intercepts by the binary source
dictionary for the corresponding physical words. Thus there are
\(O_{C,U}(3^w)\) choices for u. Each costs
\(P(u)=p^{H-l} P(v)\) under P, and on the barrier its cylinder
under \(\mu_-\) has at most the extra factor \(O_U((1+|w|)^2)\)
by BOUNDARY (1). But \(H-l=\lambda w+\lambda b-l>\lambda w+A\).
Therefore the sum of these cylinder bounds for all H is
\[
  \ll_{C,U} P(v)p^A
             \sum_{H:\ w>-U}(1+|w|)^2(2p)^{\lambda w}
              \ll_{C,U} P(v)R^{-\kappa}.
\]
Here the spacing of w as H varies is \(\alpha\). Summing (3)
over b gives (2). The exponent exceeds one because the count
of actual words used the **actual** reversed intercept bound C,
with no factor R.

## 2. A critical tail under an alternating prefix

Fix \(\Omega\) of positive mass. Prepend \(m\) copies of \(01\)
in reverse order. The new terminal trit is
\[
                     y=1+(3/4)^m(z(f)-1).
\]
It equals 1 modulo \(3^m\). Every legal inverse using at most m
ones is therefore legal at the ordinary integer 1. Its gain is
at most one, by positivity of the input and nonnegative intercept.

Let \(\mathcal V_m\) be *all* legal reverse prefixes at 1 stopped
immediately at the m-th one. For \(v\in\mathcal V_m\) of length l
let \(G_v=3^m2^{-l}\) and \(x_v\) be the preimage of 1.
The preimage of y is
\[
             y_v=x_v+2^{l-2m}(z(f)-1).
\]
This is an affine chart to which (2) applies. Any longer legal
inverse giving gain greater than one requires
\(D(y_v)>G_v^{-1}\) for some such v. We use the elementary facts
\[
     G_v\le1/x_v,\qquad v\mapsto x_v\ \text{is injective at fixed m}.
                                                                    \tag{4}
\]
Indeed a fixed positive starting integer has only one forward
itinerary. Two different visits to 1 require at least one additional
odd step. Moreover for each fixed x the gain of the corresponding
word tends to zero as m grows, counting an absent word as zero.
After first arrival the standard lap has gain \(3/4\).

By (2) and a union bound, the exceptional mass in \(\Omega\)
is at most a constant times
\[
                 \sum_{v\in\mathcal V_m}
                     G_v^\kappa(1+|\log G_v|)=o(1).
\]
Indeed index the sum by x using (4). For \(1<\kappa'<\kappa\)
the summands are dominated by \(O(x^{-\kappa'})\). Apply
dominated convergence. Take m sufficiently large and fixed.
The reverse boundary measure has the prefix identity
\(\mu_-(wE)=P(w)\mu_-(E)\) for every fixed w. Indeed use
BOUNDARY (1) on a finite lower-barrier restriction and increase
the allowed loss to infinity, as in [CORNERS §1](../kepler/CORNERS.md)
with reversed signs. Thus the surviving tail set after prefixing
has positive mass, proving (1).

## 3. Other atoms and attainment

In fact for **every** positive integer y coprime to 3, the value
D(y) has positive mass even on any specified trit neighborhood
of y. There is a legal inverse stopped at each m-th one. At each
unit choose enough doublings so the next odd inverse is legal
and a unit again, using that 2 generates the units modulo 9.
Take one such word \(v_0\) to prefix f. At positive y one has
\(D(y)\le y\), and the supremum is attained. Indeed for gains
at least one only inputs through y occur, and repeated visits
to y multiply the gain by a fixed number strictly below one.
So all sufficiently deep prefixes have the maximizing word
legal as well. For each alternative v stopped at m ones the new
chart is
\[
           x_v+(G_{v_0}/G_v)(z(f)-x_{v_0}),
\]
with unit slope a power of 2. Apply (2) with \(D(y)/G_v\) as
threshold, using \(G_v\le y/x_v\) and the same injectivity and
pointwise decay as in §2. This proves the assertion.

There is also a direct proof of attainment at almost every terminal
point in this boundary law. Work on \(\Omega\) and impose
\(D(z(f))\le K\) for any fixed \(K>1\). For a legal reverse
word with gain at least one, **all** reverse prefix gains are
at most K. At each fixed b the possible lengths are therefore
\(\lambda b+O_K(1)\). Under P the total mass of these candidates
with the prefix and terminal tests, before legality, is
\(O_K((1+b)^{-3/2})\) by the reflected killed kernel. The
comparison in §1 with \(A=0\), allowing equality of gain with
one, costs only a fixed factor per candidate. Summability in b
shows that almost surely there are only finitely many such
words. Now exhaust by \(\Omega\) and K, using (2). In particular
the distribution of B is concentrated on the countable group
\(3^{\mathbb Z}2^{\mathbb Z}\).

## 4. An explicit atom at every maximizing length

For **every** integer \(r\ge0\) we have
\[
                   \mu_-\{B=(3/2)^r\}>0.                        \tag{5}
\]
To see this take the rational trit
\[
           Y=F_1^r(1)=2(3/2)^r-1,\qquad L=(3/2)^r .
\]
Its maximizing gain is L. Indeed no inverse word of at most r
bits can do better. For any legal r-bit inverse with \(\delta\)
**fewer** than r ones the preimage x is an ordinary integer,
since \(2^rY\) is integral and legality supplies all needed
divisibility by 3. Its gain is \(L3^{-\delta}\) and the forward
intercept is at most \(L-1\), by starting at zero and replacing
all bits by ones. Consequently
\(3^\delta\le x<2\cdot3^\delta\). At \(\delta=0\) we have
\(x=1,\ D(x)=1\). For \(\delta>0\), neither 1 nor 2 can reach
\(x\ge3\), so \(D(x)\le x/3\). Thus even with arbitrarily
many earlier letters the latter words give gain less than
\(2L/3\). This proves \(D(Y)=L\).

Now prefix f in reverse order by \(1^r(01)^m\), giving
\[
                    Y'=Y+L(3/4)^m(z(f)-1).
\]
The legal first r inverses are unchanged since \(Y'\) agrees
with Y through \(m+r\) trits. At any such inverse the new
point is \(x+3^\delta(3/4)^m(z(f)-1)\). Apply the argument of
§2 separately at each of these finitely many positive x,
stopping at \(m+\delta\) further ones. Before this stop all
legalities for that many ones coincide with those at x. At
the stop, of further length l, the slope on \(z(f)\) becomes
\(2^{l-2m}\), a unit. The threshold for a further gain is
\(3^\delta/G_v\) with \(G_v=3^{m+\delta}2^{-l}\), since
\(D(x)\le3^\delta\). The same dominated convergence, with
\(G_v\le x/x_v\), gives vanishing exceptional mass as m grows
at fixed r. Thus a positive measure of prefixed words has no
gain above L, and L itself is always legal. This proves (5).
