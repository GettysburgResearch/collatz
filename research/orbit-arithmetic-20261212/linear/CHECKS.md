# Exact finite controls and common translations

These results use the signed shortcut $T(x)=(3^e x+e)/2$ with
$e=x\bmod2$. For $x=a/3^p$ use $e=a\bmod2$, valid also if
the representation has redundant powers of three. All times
count raw shortcut steps.

**Lean-checked, PROPOSED for review.** The files import only Std
and each other. The central unconditional theorem is
[`TernaryLanding.finite`](Finite.lean).

Fix **any** nonnegative integer K and finite list L of signed
integers. There is an integer $J>K$ such that **for every**
$P\ge\max(512,64J)$ there is a clock $s\le 2P$ with the
following property. For every integer $1\le n\le 2^K$ and
every rational $-1\le u\le 1$ one can choose an integer q
such that
$$
  3\nmid q,\qquad \nu_2(q)=K,\qquad
       0<q/3^P-u<2^{-\lceil P/4\rceil}.
$$
For every $x\in L$, the start $x+q/3^P$ has the first K
parities of x, is at the same point as the translated zero
at time J, and first visits n at time s. In particular L can
be the whole interval $[0,2^K]\cap\mathbb Z$. Only q may
depend on n or u. The Lean formulation uses $u=U/V$ for
arbitrary integers $U,V$ with $V>0$, and clears denominators
in the accuracy bound.

No bound $J=O(K)$ for this growing list is formalized.
[LINEAR](LINEAR.md) supplies this extra uniformity by a written
argument, using the prefix of [TRANSLATIONS §1](TRANSLATIONS.md).
The written statement there allows real centers in the smaller
range $[-1/2,1/2]$. The quantitative
slack in the precision estimate below also permits a direct
extension from rational centers to real centers in that range.

## Proof chain

* [Pair](Pair.lean) proves that relative moves at gap g and
  intercept d lift to an actual binary cylinder, with affine
  states and odd counts attached. [Drive](Drive.lean) forces
  equal grades within $3g+\operatorname{reserve}(g)\le4g$
  steps. A reduction by one grade shrinks $|d|+3^g$ by at
  least a factor $3/4$. Its recursive reserve is
  $\sum_{i\ge1}\lfloor g/2^i\rfloor$.
* [Fuse](Fuse.lean) pays for the equal-grade reductions and
  proves `AffinePair.pair_bound`. The pair $x,3^g x+d$ fuses
  on a cylinder in at most
  $4g+3+5(1+\lfloor\log_2(|d|+3^g)\rfloor)$ bits, even when
  $x=3^a z+b$ with a common free argument z. This formalizes
  the pair part of LINEAR. [Finite](Finite.lean) uses this
  bound repeatedly to synchronize any finite list, preserving
  the order K of the chosen residue.
* [Landing](Landing.lean) verifies inverse words, their affine
  correction sum and their first-hit property. A state $(a,p)$
  denotes $a/3^p$, and `Hits` tests $a=3^p n$. [Shift](Shift.lean)
  verifies the exact common translation formula and the
  denominator condition at the last one.
* [Greedy](Greedy.lean) chooses the full correction word at
  specified length M and weight $t+1$. The auxiliary counter
  records how many further ones must precede another extra
  zero. The proof uses only integer inequalities.
* [Clock](Clock.lean) and [Translate](Translate.lean) verify
  the quantitative error. Given the common grade Q, put
  $t+1=P-Q$ and choose
  $M=1+\lfloor\log_2(2^{J+1}3^{t+1})\rfloor$. This variant
  uses $s=J+M$ and $h=J+K+3$. For a greedy prefix length j,
  $4j\le4h+5t+3$. The key inequality is
  $2^{\lceil P/4\rceil}6\cdot 2^{J+j}\le3^P$.
  Indeed the proof replaces 6 by 8, and uses $2^{25}\le3^{16}$.
  Thus the same arithmetic gives an error strictly below
  $\tfrac34\,2^{-\lceil P/4\rceil}$ before taking limits.
  A rational center slightly above a desired real center then
  gives the stated real estimate. The extension to arbitrary
  real centers is a written corollary.
* [Eight](Eight.lean) checks the concrete 20-bit residue
  $614408$ of order three, with common state $3845$ and
  grade eight for starts $x+614408$, $0\le x\le8$. The
  translation theorem for this list has $K=3$, $J=20$,
  and applies for every $P\ge1280$.

## Reproduction

With Lean 4.36.0 on PATH run these commands from this directory.

```sh
set -e
out=$(mktemp -d)
for f in Pair Drive Fuse Landing Shift Greedy Clock Translate Finite Eight
do
  LEAN_PATH="$out" lean -DwarningAsError=true -o "$out/$f.olean" "$f.lean"
done
python -B check_linear.py
```

The printed axiom lists for the checked theorems contain only
`propext`, `Classical.choice`, `Quot.sound`. The standard-library
Python replay [check_linear.py](check_linear.py) uses a fixed bit
source for small rectangles $0\le a\le H$, $|b|\le 2^H$, followed
by direct signed shortcut checks on three completions. It also
tests the explicit 20-bit residue above with four target/center
choices and all eight positive starts. The observed clocks on
this replay are as follows.

```text
H=3 arms=68 bits=646 grade=345
H=5 arms=390 bits=1470 grade=753
H=8 arms=4617 bits=1025 grade=522
K=3 J=20 P=1280 s=2058 input-target pairs=32
K=3 J=20 P=1287 s=2069 input-target pairs=32
```

These examples certify finite paths. The Python search has a hard
budget and can fail on other instances. No asymptotic assertion
uses its outputs. Neither the multi-arm time estimate in LINEAR
nor the inverse arithmetic imported by [ORDINARY](ORDINARY.md)
is formalized here. For ordinary convergence the missing inference
is still to the particular unshifted argument with zero high tail.
