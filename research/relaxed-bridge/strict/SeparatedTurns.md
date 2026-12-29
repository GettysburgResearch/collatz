# No consecutive edits on a short path to 1

**Explore · PROPOSED, computer-assisted.** This combines the
[separated-slot table](Separated.md) with the
[turn argument](../grid/Turns.md). The checks in this note are
separate from the Lean development.

**Theorem.** Every positive $x$ admits a path to 1 of length
$O((1+\log x)^2)$ in raw operations using slots $U^kD$,
$0\le k\le3$, with no two consecutive digits at least two.
The peak can be bounded by a fixed power of $2+x$. Among classes
modulo $2^B$, the number resisting all such nonempty words
of multiplier at most $c=99999/100000$ through $B$ slots is
$\Theta(B^2)$.

## 1. A signed loop with separated edits

For $a\ge9$, $b\ge11$ and $Q=3^a/2^b\in[2.19,9]$ there is a
separated word from $-1$ to $-1$ with exactly those clocks.

The proof uses Separated with signs as in [Signed](Signed.md).
Take any legal separated prefix from $-1$ with endpoint $s$ and
slope $P=3^i/2^j$. Reserve $h$ terminal divisions. The central
word has endpoints $s,-2^h$ and grid coordinates
$$
       u=-2P/Q-(2s+1),\qquad
       v=2^h\left(-Q(2s+1)/(2P)-1\right).
$$
Apply the table with left flag set if the prefix ends in an
edit, and right flag clear. Both coordinates strictly increase
with $Q$. At a successful $Q$, let $A,C$ denote the upper cell
edges for $u,v$. The same cell works up to the lesser of
$$
             \frac{-2P}{A+2s+1},\qquad
             \frac{2P(1+C/2^h)}{-2s-1},
$$
excluding that endpoint. Ignore the first expression if its
denominator is nonnegative. The rational check advances through
173 intervals starting at $2.19$ and ending strictly beyond 9.
It checks $i\le9$ and $j+h\le11$. The last digit of any such
return word is ordinary, since edits end at 2 modulo 9.

## 2. Changes to the finite turns

Use the notation and positive representative $X$ of Turns, in
particular $m=v_2(X+1)$, $q_b=3^{a_b}/2^b\in(c/3,c]$,
$r=-1/2-L$, and $W=q_b(X-r)\in243\mathbb Z$ at a marker.
The initial marker is $-1$, with $L=.50$. At a departure $W$
is odd. Even inputs and the ordinary short cases in Turns need
no changes.

The time horizon is now **96** slots. The maximum allowed $L$
is 1.40. A finite test either finds a successful multiplier or
returns to a marker in this range at or above the next lower
bound. Let $s=.70$ for $X\equiv31\pmod{64}$ and $s=.65$
otherwise. The lower bounds are
$$
\begin{aligned}
 m\le13 &: \quad .50\ \longrightarrow\ .53\ \longrightarrow\ s
                \ \longrightarrow\ .84\ \longrightarrow\ 1.09,\\
 m\ge14 &: \quad .50\ \longrightarrow\ .65
                \ \longrightarrow\ .84\ \longrightarrow\ 1.09.
\end{aligned}
$$
The first step starts at date $m$. Each later step is tested for
every marker between the specified lower bound and 1.40, at
departure. From any marker in $[1.09,1.40]$ the test proves
success within 96 slots even without a departure. As in Turns,
a change takes at least nine dates, because after $j>0$ steps
the centered displacement $h$ has $2^jh$ an odd multiple of
243 and $|h/q|\le.90$ at return.

Here are the modified tests. All other branching, interval
enclosures and subdivision rules are those of Turns.

* At $2\le m\le13$ enumerate signed words on $-1$ with at most
  $a_m+5$ multiplications. For this finite enumeration, forbid
  an edit after any endpoint congruent to 2 modulo 9. This
  conservative rule ensures separation.
* At $m\ge14$ take the return to $-1$ in §1 at grade one for
  $q_m\ge.73$ and grade two for $q_m\le.73$. The slopes
  $3q_m$ and $9q_m$ on the respective intervals lie in
  $[2.19,9]$, and $a_m+1\ge9$. Lifting to $X$ preserves
  the digits and hence the guard.
* The grid for an available endpoint $3^eW+d$ at slope $3^e q$
  uses the separated table with the external left flag clear.
  Test the right flag clear for membership. If the right flag
  set also works throughout the box, an edit is allowed next.
  Otherwise only an ordinary slot is allowed. This check handles
  all lifts of the unknown target through its residue $d\bmod243$.
* When extending a word, allow an ordinary slot unconditionally
  and allow an edited slot only when permitted by the stored flag.
  The next flag records whether the new slot was edited.
  Ordinary extensions keep the same grade updates and offsets as
  in Turns, and an edited extension adds two grades and maps
  the ordinary offset $d'$ to $9d'+2$.

## 3. Consequences

Apply the step at departures through date $B-192$ for a class
resisting through $B$. A transition to the terminal region is
impossible since it would give success by $B$. Thus there are
at most two freely chosen departure dates. In the first row
the additional initial departure has $m\le13$. Each change has
only boundedly many outcomes for a fixed departure date, and the
final marker agrees with $X$ through at least $B-192$ binary
digits. This gives $O((1+B)^2)$ classes. Signed supplies the
matching lower bound even with all run lengths permitted.

For positive integer $x$ the stationary intervals have length
less than $\log_2(x+2)$ by the divisibility argument in Turns,
using $r\ge-1.9$. Hence a multiplier at most $c$ is attained
in $O(1+\log x)$ slots. Truncate at the **first** such multiplier.
The final slot is necessarily ordinary since every edit has
multiplier at least $9/2$. Consequently the next descent can
use an unrestricted first digit without violating separation.
The record-low estimate of [Thin](../grid/Thin.md) gives a fixed
factor decrease for large $x$. Iterate to a fixed finite range
and use Separated to finish. Each stage uses logarithmically
many operations with bounded factors, proving the stated peak
and length bounds.

## 4. Reproduction

From this directory, first generate and validate the **separated**
binary table as in Separated. Then run

    python3 -B separated_clocks.py /tmp/separated.bin
    c++ -O3 -std=c++17 -Wall -Wextra -pedantic separated_turns.cpp -o /tmp/st
    /tmp/st /tmp/separated.bin

The signed band check and the turn checks both use the same
validated input. The ten residue tests include both the initial
and the full later rectangles.
