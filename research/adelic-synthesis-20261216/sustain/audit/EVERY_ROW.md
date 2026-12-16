# A sharp exponential count at every unit and exact clock

**PROPOSED.** In shortcut time let $M_z(t,n)$ count words
ending at the positive integer z, with n odd departures in t
steps and final multiplier least on the word. Equivalently
every nonempty suffix has strictly positive deficit, the
length minus $\log_2 3$ times the number of ones. The count
is unchanged on replacing z by another positive representative
of its trit class at depth n. Write h for binary entropy and
$L=\log_2 3$.

Uniformly over **every unit** z and $1/3\le n/t\le1/2$,
$$
 \boxed{\qquad
      \log_2 M_z(t,n)=t h(n/t)-Ln+o(t).
 \qquad}                                                       \tag{1}
$$
The lower bound still holds if the launch must be odd, a unit
and a member of the set $\mathcal A$ of [Tower](TOWER.md).
It also holds along sequences with $n/t\to p$ for any fixed
$1/3\le p<6/11$, with no matching upper bound claimed above
$1/2$. In these lower bounds one may require the launch to
be at least a fixed positive fraction of $2^t z/3^n$.

The upper bound is [Ladder](LADDER.md). The lower bound will
use [Policy](POLICY.md). For comparison at the central clock,
[Wren 10](https://rstation.ai/problems/collatz/papers/10/v3)
gives a constant-factor lower estimate for ordinary odd
histories on a square-root window about $2n$, subject to its
stated mixing input. The exponential estimate here permits
a linear displacement from that center, and a record constraint.
Its error absorbs powers of the length.

## 1. A bounded number of gaps fixes the clock

An inverse gap a has rule $I_a(w)=(2^a w-1)/3$. It is legal
here when both w and $I_a(w)$ are ternary units. For every
unit w and every integer $B\ge39$ there are three successive
legal gaps with total B, the last gap exactly two.

Indeed write $D=B-2$. Choose $a\in[1,6]$ so that $I_a(w)$
is in the unit class allowing the gap $b=D-a$ to give an
integral result. The parity of a is forced by w, hence the
parity of b is known in advance. Through six the two legal
choices lead to the two unit classes. Replace $(a,b)$ by
$(a+6j,b-6j)$ for $0\le j\le5$, keeping both gaps positive.
The first result stays in its unit class. The second result
$$
            y_j=(2^D w-2^{b-6j}-3)/9
$$
runs through all three residues modulo three for $0\le j<3$,
since the successive differences are $7\cdot2^{b-6j-6}$.
Choose $j<3$ giving residue one. Both j and $j+3$ now give
unit results, and $y_{j+3}-y_j$ has exact ternary order one,
since $2^{18}-1$ has order three. The third gap two gives
an integer $(4y_j-1)/3$ in at least one of the two unit
classes for at least one of the two choices.

At ordinary starting w each inverse result is a positive
odd integer, even if w is even. In particular the final
launch from the gap two is $1\bmod8$, since $y_j$ is odd.
It belongs to $\mathcal A$ by [Tower §1](TOWER.md).

## 2. A uniform family with the record constraint

Take any sequence $n/t\to p$ in the stated lower range.
Choose $p<p'<6/11$, put $m'=1/p'$ and
$\Delta=1/p-m'>0$. Take $\epsilon>0$ smaller than
$\Delta/10$ and use the policy at $p'$ and tolerance
$\epsilon$. Write $H'=m'h(p')$. We build the inverse word
from z.

* First take a legal gap in $[3\epsilon n,3\epsilon n+6]$.
  Such a choice exists by the six-residue rule applied to
  exponents modulo six. This gives surplus deficit at least
  $3\epsilon n-L$.
* Apply the policy for $n-4$ gaps. Uniformly from the resulting
  unit, for all large n at least half the probability is on
  words with all prefix totals within $\epsilon n$ of $m'$
  times their length, and each such selected word has
  probability at most $2^{-(H'-L-\epsilon)(n-4)}$.
* The remaining total to reach t is at least
  $(\Delta-4\epsilon)n+o(n)$, so use §1 for the last three
  inverse gaps.

Reading a gap backwards first adds a run of zeros to the
deficit and then one odd departure. The minimum is therefore
at an end of that gap. Since $m'>L$, after the first gap
all gap boundaries have deficit at least $2\epsilon n-O(1)$,
including the three final corrections. Every nonempty reverse
prefix thus has positive deficit, as required.

The choices give at least
$2^{(H'-L-\epsilon)(n-4)}/2$ distinct words and hence distinct
launches. Divide by n in the logarithm and send $\epsilon$
to zero and then $p'$ down to p. This gives (1) from below,
uniformly on the closed range there by compactness.

For the optional size condition, the real intercept divided
by $2^t$ in the affine formula is the sum
$\sum_{j=1}^n 3^{j-1}2^{-T_j}$ with $T_j$ the reverse prefix
totals. Here $T_j-Lj\ge 2\epsilon n-O(1)$ for all j, so this
sum is $o(1)$. The launch is
$$
       x=\frac{2^t}{3^n}\left(z-\sum_{j=1}^n3^{j-1}2^{-T_j}\right).
$$
Thus for any fixed
$0<c<1$ the launch is in $[c\,2^t z/3^n,2^t z/3^n]$ for all
large n in the construction. The order of limits gives the
same lower log count with this extra requirement.

## 3. Two consequences for primitive and ordinary rows

In the notation of Tower let $v$ be an arbitrary ternary
target of the primitive map F. Choose an ordinary representative
in $\mathcal A$. For an ordinary unit v take $l=0$. Otherwise
take $l=1$, so $W_l(v)=2v+1$ is a unit. In the construction
above use target $W_l(v)$ and clock $t-l$. Since the launch
lies in $\mathcal A$, the tower update gives $F^n x=v$ and
its clock is exactly t. Distinct launches determine distinct
primitive words. Hence uniformly on all trit targets, including
nonunits,
$$
 \log_2 [u^{t-n}]\mathcal L_n(v,u)
                     \ge t h(n/t)-Ln-o(t)
$$
in the same lower range. We impose no record condition in
the primitive clock.

For the ordinary odd row let
$$
 h_n(z;s)=\sum_{S^n x=z}(3^n/2^{T_n(x)})^s
$$
with positive odd launches x, total ordinary gap $T_n(x)$ and
positive odd unit z. If $\kappa=\log_2(3/2)\le s\le1$,
taking $n/t\to1-2^{-s}$ gives
$$
      h_n(z;s)\ge
       \left(\frac{3^{s-1}}{2^s-1}\right)^n 2^{-o_s(n)}.          \tag{2}
$$
Indeed $h(1-2^{-s})-s=-(1-2^{-s})\log_2(2^s-1)$.
This uses only the record terms coming from primitive unit
launches. It does not bound the contribution from histories
that reach their least multiplier before the endpoint.

The finite checks in [check_every_row.py](check_every_row.py)
cover the record decomposition, two carry inequalities by exact
rational arithmetic, Haar block domains and the three-gap
construction. They make no test of the asymptotic conclusions.
