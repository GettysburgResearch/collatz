# A prescribed exceptional site inside a whole interval

**PROPOSED.** For the shortcut $T(2n)=n$, $T(2n+1)=3n+2$, we can
force the following **finite orbit geometry unconditionally**.
Given a finite set $S$ of nonzero signed integers and a lower bound $h_0$
on binary precision, some $h\ge h_0$ and $r\bmod 2^h$ with
$2^{h_0}\mid r$ have these properties for $x=2^h n+r$.

* All $x+s$, $s\in S$, arrive at the same site after $h$ steps, with
  the same number of odd departures.
* The center $x$ has strictly fewer odd departures. In fact we can
  require any fixed positive gap.
* These conclusions hold for every $n$ large enough that all starts
  are positive. After centering the chosen residue, the two endpoint
  formulas are distinct unit ternary forms as in
  [the separation input](InvariantArithmetic.md).

In particular, if the positive Collatz conjecture fails, the basin
indicator must have arbitrarily large intervals with one exceptional
site at **any prescribed position**. Its value at the center differs
from all surrounding values. The conclusion is up to simultaneous
complement. It does not specify which one hits 1. It follows from Lu's
[branch separation](https://rstation.ai/problems/collatz/papers/212)
applied on the constructed cylinder. Conversely any such exception
exhibits a failure. The same geometry holds unconditionally for the
observable of ever visiting 5, using Lu's finite-exception version.

Here the offsets are fixed in advance and can be consecutive.
A shattering statement with a freely chosen set of vertices would
not by itself produce this conclusion.

## A two-group control lemma

An arm has the form $3^a n+c$ with $a\ge0$, $c$ integral. Call $a$
its grade. Restrict $n=2u+b$ and advance one step. The new arm has
grade $a+e$, where $e$ is the parity of $3^a b+c$, and intercept
$T(3^a b+c)$. The two choices give complementary parity vectors.

**Claim.** For fixed total size $m$ and required gap $g\ge1$ there
is a finite $G(m,g)$ with the following property. Suppose the arms
are in two nonempty groups $A,B$ and
$$
              D=\min_B a-\max_A a \ge G(m,g).
$$
There is a finite restriction merging each group to one arm, with
the gap staying at least $g$ throughout. No bound on either
within-group grade spread or any intercept is assumed.

First record a bounded cost. If two grades in one group differ by
at most $L$, we can cause a collision in the group while losing at
most $C(m,L)$ from $D$, including along the way. This is the
balancing argument in [Mergers §§2–3](Mergers.md). Briefly,
alternate on every occurrence of the same complementary pair of
parity vectors. Every grade advances by $t/2+O_m(1)$ up to any time
$t$. Writing the new intercept as $3^{a(t)}v_t+u_t$, where $v_t$ is
the fraction of the binary period just chosen, the errors update by
$u'=(3^e u+e)/2$. Every length $l$ has multiplier at most
$O_m((\sqrt3/2)^l)$, so after enough steps every error is bounded
in terms of $m$ alone. The chosen arms now have the form
$X,3^sX+d$ with $s,|d|$ bounded in terms of $m,L$. The ordinary
two-arm merger takes bounded time. The wait to reduce the errors
can depend on the intercepts, while the cost in grade gap does not.
If another collision occurs first, stop there.

For the main step we force **one** collision at a gap cost of at
most $C(m,0)$, regardless of the initial spreads. If there is a
grade tie in a group use the preceding paragraph. Otherwise the
order of the grades stays fixed until the first tie. Put
$$
 F=(\max_A a-\min_A a)+(\max_B a-\min_B a).
$$
The two choices of bit give opposite increments for $F,D$ and
$|\Delta(F+D)|\le1$ since $F+D$ is the total spread. Choose
$\Delta F<0$ if possible, forcing $\Delta D\ge0$. If
$\Delta F=0$, choose $\Delta D\ge0$. Stop at a tie, or as soon as
$D$ has grown by more than $C(m,F_{\rm initial})$. In the latter
case, any pair in a nonsingleton group can now be merged by the
bounded cost argument with $L=F_{\rm initial}$.

To see that this procedure terminates with a suitable resolution
of free choices, otherwise both integer quantities eventually
stay constant. When both increments are zero, start following a
binary continuation that gives the outermost two arms distinct
parities at some future date. Such a continuation exists since
the two affine functions are distinct, and different integer values
cannot have equal parities forever by the parity bijection. Follow
it while both increments stay zero. Different outer parities force
a change of total spread, ending this stretch. A tie also ends
the stretch. Thus infinite stasis is impossible.

Each collision decreases the number of distinct arms. Merge identical
arms before continuing. A starting gap greater than
$g+\sum_{j=3}^m C(j,0)$ suffices. This proves the claim. The argument
uses the complementary-bit steering idea of [Mergers §4](Mergers.md)
with a different objective, keeping a specified partition intact.

## Proof for the exceptional site

Start with the center and the translates $x+s$. Prescribe $x=0\bmod
2^l$. Then the center has grade zero. Every other arm has grade
$Q_l(s)$, the odd count on the **signed** orbit of $s$. These grades
go to infinity, since a nonzero integer cannot reach zero and
cannot halve forever. This is the only use of signed trajectories.
Take $l\ge h_0$ sufficiently large and apply the claim with the center
in $A$ and all other sites in $B$.

For unit ternary intercepts and a requested final gap $g$, use a
larger gap first. Apply an arbitrarily long balanced continuation
to the last two arms and append a residue of 1 modulo 4 in the
remaining free variable. This puts $1/4\le v_t<1/2$, keeps errors
bounded and sends both grades to infinity. Thus each final
intercept is positive and below its slope. Both are ternary units
by occurrence of an odd step and preservation under halving.
The extra loss in gap is bounded by an absolute constant.
All restrictions preserve the initial precision requirement.

## A count from the repository's draft local law

**SOURCE-QUALIFIED.** If one uses the proposed affine-pair estimate
in [PR 251, Local Law §§2–5](https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/LOCAL_LAW.md)
with its external inputs, there is a sharp order as well.
Fix a binary label invariant outside a finite set, of mean $p\in(0,1)$.
On the cylinder above the two endpoint formulas have grades
$a<b$. For $2^k\le n<2^{k+1}$ the probability of differing labels
has proposed asymptotic
$$
 \frac{4\sqrt{(1-\tfrac12\log_2 3)/\pi}\,p(1-p)\,\mathcal H}
      {\sqrt{k}},
 \qquad \mathcal H=\lim_j\mathbb E|b+Q_j(B(n))-a-Q_j(A(n))|.
$$
The expectation uses uniform residues modulo $2^j$. Its limit is at
least $b-a$ by the martingale property. This gives a lower bound of
order $X/\sqrt{\log X}$ exceptional centers in $[X,2X)$
on the scale $X=2^{k+h}$, with at most a bounded endpoint loss.
The upper bound follows from any one nonzero offset by the
fixed-shift estimate. This count requires $S$ nonempty.

## What this leaves open

A finite pattern with different *ultimate* answers gives a
counterexample. Different affine endpoints, arbitrarily large
grade gaps and long-lived differences at finite deadlines all
occur independently of the conjecture. In particular, the construction
alone cannot mark one of its two endpoints as a nonvisitor.
