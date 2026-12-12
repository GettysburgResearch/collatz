# A pointwise upper bound for every nonperiodic target

**PROPOSED written theorem.** Use \(T(2u)=u,\ T(2u+1)=3u+2\)
and the trit rows of [SQUARE](SQUARE.md) on the full grid,
\[
 A_n(k,y)=\sum_{\substack{T^n x=y\\q_n(x)=k}}\frac{U_n(x)}x
          =\frac{3^k N_n(k,y)}{2^n y}.
\]
Here \(q_n\) counts odd departures before date n, \(U_n\) is
the survival product of \(3v/(3v+1)\) over those departures
from v, and \(N_n\) counts the words of grade k ending at
\(y\bmod3^k\). Use zero entries outside the grade range.
For fixed \(y>0\) let
\[
 H_y=\{x:\exists n,\ T^n x=y\},\qquad
 m=\min H_y,\qquad
 h_n(y)=\sum_k A_n(k,y),\quad h(y)=\lim_n h_n(y),\qquad
 d=h(y)+1/y.
\]
Take \(\eta=0.06412\) with the analytic inputs of
[FLOOR](../slopes/FLOOR.md), or any
\(0<\eta<1-H_2(\log_3 2)\) with just [TAO](TAO.md).
Assume throughout that **y is nonperiodic**. In particular
\(y=4\) and all targets eventually reaching 4 are allowed.
We do not assume anything about other components.

## Theorem

Uniformly in y,
\[
 \begin{gathered}
      1/m\ll d\ll m^{-\eta},\qquad
      \sum_{n\ge0}|h_{n+1}(y)-h_n(y)|\ll d,\\
 \boxed{\displaystyle
      \sup_{n,k} A_n(k,y)+
      \sup_n |h_{n+1}(y)-h_n(y)|
       \ll d(md)^{-\eta}\ll m^{-(2\eta-\eta^2)} .}                \tag{1}
 \end{gathered}
\]
For odd y, the bound in the box also holds for
\(\sup_j |W_{j+1}(y)-W_j(y)|/y\) in the geometric-gap rows of
[INCREMENTS](INCREMENTS.md), with the sum over j bounded by
\(O(d)\). The displayed power \(2\eta-\eta^2\) is **greater
than 0.124** for the stated stronger inputs.

For positive integer b put
\[
 E_b(y)=\sum_{n\ge0,\ k\in\mathbb Z}
                  |A_n(k+b,y)-A_n(k,y)|^2.
\]
Then
\[
 \boxed{\displaystyle E_b(y)\ll b d^2\min\{1,b(md)^{-\eta}\},
      \qquad \lim_{b\to\infty} E_b(y)/b=4h(y)^2.}                \tag{2}
\]
The limit here is at fixed y. The sum first runs over **all dates
at one target**, whereas [SQUARE](SQUARE.md) takes all targets
at one date.

In particular if \(md\) is large, reaching half of the stationary
mass \(h(y)\) requires \(\gg (md)^\eta\) dates. At any date where
that much mass is present, \(\gg(md)^\eta\) occupied grades are
required. These statements follow directly from (1) and
\(h_0(y)=1/y\). If an orbit escapes, targets along that orbit
have bounded least ancestor m, and (1) supplies no decay there.
No uniform bound on periodic targets is claimed.

## Proof

The argument gives a stopped version of [FIBRES](FIBRES.md).
Uniqueness of the time to y follows from nonperiodicity.
Denote that time by \(r(x)\) on \(H_y\). Use the labels and weights
\[
   \ell(x)=(-r(x),q_{r(x)}(x)),\qquad
   g(x)=U_{r(x)}(x)/x,\qquad H(x)=1/g(x).
\]
At label \((t,a)\) this corrected height is \(H(t,a)=y2^{-t}3^{-a}\).
All paths under consideration are simple up to y. Thus
\(g(x)\asymp1/x\) by [CURRENT §4](CURRENT.md).

Use \(\beta>11/20\) close to \(\log_3 2\) as in FLOOR.
Let \({\cal R}_y\) consist of those \(z\in H_y\) with
\(q_i(z)\ge\beta i\) at every \(1\le i\le r(z)\), including y.
Cut at the first maximum of \(\beta i-q_i\) through the time
to y. Each \(x\in H_y\) then belongs to one strict cell
ending at some \(z\in{\cal R}_y\), and conversely every such
cell gives the indicated cut by concatenation. We claim
\[
                  \sum_{z\in{\cal R}_y}1/z\asymp d .             \tag{3}
\]

For the upper bound consider first \(z\ne y\). As in
[FIBRES §2](FIBRES.md), every such z is odd, \(u=Tz\) is a
ternary unit, and the integer score \(11i-20q_i\) starting
from u is at most 9 through its time to y. At date n in the row
\(h_n(y)\), use the strict cone to u for this integer score,
followed by the fixed segment to y of length \(r(u)\).
The cone uses \(n-r(u)\) steps, and as n grows its sum of
multipliers is bounded below by an absolute constant by
[TAO §4](TAO.md). After appending the segment and dividing by y,
this contributes \(\gg U_{r(u)}(u)/u\gg 1/z\). For any fixed
finite selection of z these families overlap at most ten times
by the same integer score argument. Take the limit in n and
exhaust the finite selections. The remaining root y costs \(1/y\).
This proves the upper part of (3). Conversely the estimate of
\(h_n(y)\) by \(O(\sum_{z\in{\cal R}_y}1/z)\) follows from
[FLOOR §4](../slopes/FLOOR.md), or the bound below on the total
variation. Since the root sum is \(O(m^{-\eta})\) by FLOOR §4,
the upper estimate on d follows. The minimum m belongs to
\({\cal R}_y\) if it satisfies its full grade test. In general
one can simply use the cone argument at m itself if it is
a unit, and at \(Tm\le 2m\) otherwise if \(m\ne y\).
Only one cone is needed for this lower bound and no score
restriction after its target matters. If \(m=y\), use \(1/y\).
This proves \(d\gg1/m\).

As in [FIBRES (4)](FIBRES.md), assignment of each site up to y
to its subsequent first score maximum through y gives
\[
     1-U_{r(x)}(x)\ll d,\qquad H(x)-C dH(x)\le x\le H(x).
\]
At each fixed label \((t,a)\) of height H at least m we now have
\[
 \#\{z\in{\cal R}_y:\ell(z)=(t,a)\}\ll(dH)^{1-\eta}.               \tag{4}
\]
For clarity, if the common duration \(r=-t\) is at least the
horizon in [FLOOR (3)](../slopes/FLOOR.md) for an interval of
length \(Y=\max(2,\lceil C dH\rceil+1)\), apply that translated
interval estimate. If the duration is shorter, the same initial
grade restriction gives, with \(\gamma=\log2-\beta\log3\),
\[
             0\le H-z
              =\sum_{i<r,\ T^iz\ {\rm odd}}2^i3^{-q_{i+1}(z)}
                          \ll e^{\gamma r}\ll Y^{1/4}
\]
as in FLOOR §4. Thus the integer count still satisfies (4).

Put \(G(t,a)=A_{-t}(a,y)\) for \(t\le0\), zero otherwise, and
let \(P(t,a)=\sum_{\ell(x)=(t,a)}D(x)U_{r(x)}(x)\) with
\(D(x)=(3\mathbf1_{x\equiv2\bmod3}-1)/(2x)\).
With \(W(t,a)=\sum_{z\in{\cal R}_y,\ell(z)=(t,a)}1/z\),
equations (3)–(4) give [FIBRES (6)](FIBRES.md).
Each strict cell still has one label, so FIBRES (7) applies
without change. In particular
\[
    \|P\|_1\ll d,\quad
    \sup_t\sum_a |P(t,a)|+\sup_a\sum_t|P(t,a)|
                         \ll d(md)^{-\eta}.                      \tag{5}
\]
Indeed the 1-norm bound follows first in terms of the root sum
alone, without using the lower part of (3).
Summation of P over the label \(t=-n\) gives exactly
\(h_{n+1}(y)-h_n(y)\) by prepending the first step.
When y is odd, summation over t at fixed \(a=j\) instead gives
\((W_{j+1}(y)-W_j(y))/y\), by extracting the leading halvings
as in [INCREMENTS §§1–2](INCREMENTS.md). Here the \(W_j\)
with a subscript denote the geometric-gap rows.

It remains to propagate the bound to G and prove (2).
Include \(P(1,-1)=1/y\) as one extra entry, denoting the new
array by \(P'\). Prepending a step gives on the whole grid
\[
   G(t,a)=\tfrac12[G(t+1,a)+G(t+1,a-1)]+P'(t+1,a-1).
\]
The extra entry gives exactly the boundary \(G(0,0)=1/y\).
The proof of [FIBRES (9)–(11)](FIBRES.md) now gives
\(\|G\|_\infty\ll d(md)^{-\eta}\) and the upper bound in (2).
The extra entry obeys the same bounds since \(1/y\le1/m\)
and \(md\gg1\).
Finally each entry of \(P'\) generates a shifted binomial packet.
The squared norm of its b-step difference for a unit input
is \(4b\), and the polarized overlap of any two fixed packets
divided by b tends to four by [SQUARE (7)](SQUARE.md).
By (5) truncate the entries and pass to the limit, obtaining
\(\lim E_b(y)/b=4(\sum P')^2\). Telescoping \(h_n(y)\)
gives \(\sum P'=h(y)\). This proves (1) and (2).

The [stopped tree checks](check_fibres.py) include the finite
label and recurrence identities used here.
