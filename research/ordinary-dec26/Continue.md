# Continuing after an affine change of an unknown ordinary state

**Explore · PROPOSED.** The two batches at the end of
[Exit](Exit.md) can be replaced by **one nonadaptive batch**.
Here is a more general direct ordinary reduction. Use the shortcut
$T(2x)=x$, $T(2x+1)=3x+2$ and
$F(Z)=T^{\ell(Z)}Z\bmod 2$. All times are unary or polynomially
bounded. All oracle preprocessing and postprocessing are in
deterministic logspace.

## 1. Statement

Given a positive launch $x$, run for $j$ steps. Replace the
result by
$$
                    Y=3^a2^b T^j(x)+c                            \tag{1}
$$
and continue under ordinary $T$ for any prescribed time. Here $a,b$
are signed unary exponents, $c$ is any given signed integer or
rational of odd denominator, and the new launch must be a positive
integer. For a fixed constant $K\ge0$ suppose
$$
                       -a\le K,\qquad a+b\le K.                  \tag{2}
$$
There is a polynomial list of **ordinary** launches computed
without any trajectory answers that suffices to read both full
segments. In particular the answer to every bit question on the
second segment reduces to one parallel batch of $F$ queries.
The first segment's count need not be supplied. This works for
every fixed pair of exponents, and allows unbounded exponents
in the directions permitted by (2).

A fixed number of replacements is allowed. Their dates and
parameters may even be selected using earlier answers, provided
each selection is from a logspace-indexed polynomial list fixed
before any answers are seen and the selection computation is
logspace. Each selected change must satisfy the hypotheses.
This restriction on the list applies to $a,b,c$ and the dates,
**not** to the state $T^j(x)$ in (1). That state can have
exponentially many possibilities.

## 2. Recycling a short description of the suffix

Put $A=\max(0,-a)$ and $B=\max(0,a+b)$.
Consider the first $j$ **departures**. Take their shortest
suffix containing at least $A$ ones and $B$ zeros. It can be
empty when both requirements vanish. In a nonempty shortest
suffix, one of the positive requirements holds with equality
by minimality. Specifying the length and the positions of the
rarer letter takes only logarithmic space. Thus there are only
polynomially many possible descriptions. If the suffix does not exist, the
**whole** word has fewer than one of the required counts.
List those words separately. Under each whole-word guess the
state and the new launch are computable directly by the ordinary
affine formula, so include the corresponding continuation when
valid.

For a suffix of length $l$ with $q$ ones and intercept $C$, set
$r=j-l$ and $v=T^r(x)$. Thus
$$
                  2^l T^j(x)=3^q v+C.
$$
For a word whose one positions are $i_1<\cdots<i_q$ from zero,
$C=\sum_h 2^{i_h}3^{q-h}$. Put
$$
                  l'=l-b,\qquad q'=q+a .
$$
The two requirements were chosen precisely so that $0\le q'\le l'$.
Choose any word with these parameters, for instance $q'$ ones
then $l'-q'$ zeros, and let $C'$ be its intercept. Define
$$
             \gamma=(3^a C+2^{l'}c-C')/3^{q'} .
$$
All denominators are odd. For the true suffix
$$
             3^{q'}(v+\gamma)+C'=2^{l'}Y .
$$
Consequently $v+\gamma$ has exactly the chosen first $l'$
departures by the parity-cylinder identity. The unknown $v$
has disappeared from the **adjustment**.

Guess the count $Q$ through date $r$. Include the ordinary launch
$$
               x'=x+2^r3^{-Q}\gamma \pmod {2^D}                 \tag{3}
$$
for each guess, using a positive lift. For a continuation
of $s$ steps use $D=r+l'+s+1$. At the correct count, the first
$r$ departures agree with those of $x$. The states at date $r$
differ by $\gamma$ modulo $2^{D-r}$, by the lift identity.
Thus the next $l'$ departures have the chosen word and the
state at $r+l'$ agrees with $Y$ modulo $2^{s+1}$. Every
continuation parity through date $s$ is now available.
The actual states are reconstructed from the actual $Y$ and
these parities, not from the high digits of the lift.

This argument uses only integer lifts and finite precision.
It resembles the fixed-imbalance argument in
[PR 262, Weighted Displacement §3][weighted], but the cut
is at the **last** needed occurrence of a letter when scanning
backwards. Its role is to keep an arbitrary unknown prefix
while making an affine intervention at the far end.

## 3. Uniformity, composition and the exit rule

The ordinary queries can be asked on starts prime to three by
[UnitLaunch §1](UnitLaunch.md). Formula (3), the affine
intercepts, and all state reconstructions use the usual
[uniform arithmetic][hab] including inversion of odd numbers
modulo powers of two. The suffix descriptions and guessed
counts take logarithmic space. From the returned parities of
$x$ the postprocessor selects the true suffix and count, then
reads the appropriate continuation.

For several changes keep two kinds of information at each level.
One is the actual starting state, recoverable by postprocessing.
The other is an **explicit representative** from the ordinary
list, at an offset $o$ in its trajectory. On the true branch
its state there agrees with the actual one to enough binary
digits. Initially $o=0$ and the two starts are identical.

For a new change apply §2 with $j$ replaced by $o+j$ to the
**entire representative launch**, which is known before any
answers. In particular the search backwards may pass the offset.
This matters if the needed suffix does not exist. The whole-word
guess then specifies the entire trajectory to date $o+j$ of an
explicit start. If the old agreement was to $D_0$ digits, the
new affine image computed on the representative agrees with the
actual new state to at least $D_0-j-\max(0,-b)$ digits. It need
only be a rational with odd denominator on the true branch.
When $b<0$ the required divisibility by $2^{-b}$ follows from
agreement with the actual state to at least $-b$ digits at
the date of the intervention.

In the whole-word case use a positive lift of this computed
residue at offset zero, rejecting guesses with an uncancelled
even denominator. In the suffix case use (3) at the cut in
the representative, with new offset $o+j-b$. The proof of §2
uses only odd denominators for the target of the inserted
word, so it gives the claimed agreement there as well.
Use a lift precision exceeding twice the sum of the largest
possible times and absolute exponents at all levels plus two.
This covers all offsets and losses. Request the full parities
of each representative in advance, including those before its
offset. Thus the postprocessor can select the correct guesses
and recover the actual integer states by the affine formulas.
Each level has polynomial branching and the number of levels
is fixed, so the logspace computations compose.

In [Exit §4](Exit.md) let $3u$ be the launch. At the first
unscaled odd departure, say step $j$ counting steps from one,
the new state is $3T^j(u)-1$ or $3T^j(u)-2$. The scaled
prefix and the first exit test are determined by the ordinary
parities of $u$. Formula (1) has $a=1,b=0$, so only the last
even departure and its subsequent run of ones need be specified.
Explicitly, write the exit as $3T^j(u)-d$ for $d=1,2$.
If $r$ is the last even date among the first $j$ departures,
replace the final $l=j-r$ letters $01^{l-1}$ by $1^l$. Their
intercepts are $2(3^{l-1}-2^{l-1})$ and $3^l-2^l$, so
$\gamma=1-(2+d)(2/3)^l$. The two exit constants, possible
counts and every possible date are listed in advance. This gives **one** deterministic logspace truth-table
reduction of both decisions to ordinary $F$, with no support
hypothesis. It does not provide a many-one compiler.

## 4. Unlimited changes on multiples of three

Here is a broader sufficient condition for the one-batch transfer.
Let a fixed logspace-computable map $U$ preserve halving and have
bounded additive correction. Use the following set of odd arguments:
$$
 \mathcal B=
 \{x:x\text{ odd},\ 3\nmid x,\ U(x)\ne T(x)\}
 \ \cup\
 \{x:x\text{ odd},\ 3\mid x,\ 3\mid U(x),\ U(x)\ne T(x)+1\}.
$$
Either of the following suffices for both binary-length decisions of
$U$ to reduce to ordinary $F$ by a single deterministic logspace
truth-table reduction.

* There are only a constant number of visits to $\mathcal B$
  through the deadline.
* For every $m$ the elements of $\mathcal B$ below $2^m$
  form a list of size polynomial in $m$, enumerable in
  deterministic logspace from unary $m$.

In both cases other corrections can occur without restriction on
the size of their support or on the number of visits. For unit-size
corrections the entire second set in the union is empty.

To verify the first case, store the ordinary state directly when it
is a unit, and the quotient by three otherwise. The word
“stored” refers to the represented mathematical state. Its
bits are retrieved as needed by logspace recomputation. Even steps are then
ordinary steps of the stored state. At any odd step let $z$ be this
stored state and $d=U(x)-T(x)$ the selected correction. If the
original state is $x=3z$, then the new value is
$3T(z)-1+d$. Divide it by three when it stays a multiple of
three. If $x=z$ instead, the new value is $T(z)+d$, again divided
by three when needed. These are ordinary steps followed by a change
of type (1) with $a\in\{-1,0,1\}$ and $b=0$, with constants
from a fixed list. Away from $\mathcal B$ the only nonidentity
change is an exit from the multiples of three. Between visits
there can be at most one such exit since a unit cannot reenter
there without a visit to $\mathcal B$. This is the fixed-number
case of §3. All choices can be identified by scanning the
appropriate ordinary records in logarithmic workspace.

For the second case use the restart idea of
[PR 261, Polynomial Support §2][support]. Omit the changes on
$\mathcal B$ to get a rule to which the first case applies with
zero visits requiring a change. Collect the ordinary query lists
for that rule from the original input and from $U(x)$ for each
listed $x$. These starts are available in advance and bounded
corrections ensure polynomial bit lengths throughout. The
postprocessor follows the current list until a listed argument
occurs, then takes the corresponding restart. It stores only a
list index and clocks and reads individual state bits by
recomputation. In particular the first case can also permit
unbounded visits to a separate polynomial restart list.

For the hard map of [Exit](Exit.md), the second set in the union
is exactly where an effective change to the quotient takes place.
No assumption above about that set on the hard paths is established.

Run [check_continue.py](check_continue.py) for integer-lift
checks of suffix selection, replacement, composed continuations and
the explicit last-even formula.

[weighted]: https://github.com/GettysburgResearch/collatz/blob/f0bcae4e0281b881a22882d7c38528a6263d797c/research/ordinary-p-20261226/WeightedDisplacement.md
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
[support]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/PolynomialSupport.md
