# From bounded changes of inverse markers to a quartic count

**Explore · PROPOSED, computer-assisted.** This is an implication
from the coarse hypothesis in §1, together with the verified grid
of [Three](../grid/Three.md) and its [negative version](Signed.md).
The additional grid cover has its own replay in §6.

**Theorem.** Under the coarse hypothesis, only $O((1+A)^4)$ classes
modulo $3^{A+1}$ resist unit-to-unit inverse words with at most $A$
inverse $U$ steps and multiplier at most $c=99999/100000$. Thus the
power in [Inverse](Inverse.md) is sharp.

## 1. Required coarse hypothesis

Use the reverse slots of Inverse. At date $a\ge1$ choose $b_a$ with
$q_a=2^{b_a}/3^a\in(c/2,c]$. Thus $b_a$ increases by one or two
per date and $b_a\le2a$. Use a positive representative $Y$ of the
ternary class. A **wait** is a date interval $[l,d]$ with a fixed
marker $t\in[.05,1.8]$ such that throughout the interval
$$
              W_a=q_a(Y-t)\in64\mathbb Z.
$$
Its length is $d-l$. In particular $t$ is dyadic with denominator
dividing $2^{b_l}$. Before $d$, $W_a$ is divisible by 3. Indeed
$W_{a+1}=2^{b_{a+1}-b_a}W_a/3$ is integral. Also
$2^{6+a-l}\mid W_a$ throughout the wait.

Assume absolute constants $K,D$ such that every class resisting
through $A$ admits at most $K$ successive disjoint waits in
$[1,A]$, with at most $D$ dates outside these waits. Require
$3\nmid W_d$ at the end of every wait except possibly the last.
A bounded number of changes taking bounded time supplies just this
hypothesis. No lower bound on how far a marker changes is needed.

One may replace $Y$ by a larger representative differing by a
multiple of $64\cdot3^{A+1}$. This preserves all these properties
and all word tests through $A$. We take $Y>2$.

## 2. Two prescribed-clock tests

At a date $a$ of a wait let $R=2^j q_a$ and $z=Rt$.
Consider the inverse path from $Y$ to the integer
$$
                        X=x+2^j W_a .
$$
Its prescribed clocks are $a$ inverse $U$ steps and $b_a+j$
doublings. Assume $a\ge16$, $b_a+j\ge20$ and
$2^{20}\mid 2^j W_a$. The following two rows suffice.

| $x$ | $z$ | $R$ | Additional conditions |
|---|---|---|---|
| 1 | $[1.53,1.8]$ | $[.997,1]$ | none |
| 0 | $[.57,1.14]$ | $[.37,4.56]$ | $.25\le t\le1.538$ |

For either row such a path exists. In the second it may end in
**exactly two** consecutive inverse $U$ steps. This leaves room
to append one more.

Here is the check. In forward order, remove a prefix of $n\le14$
slots of slope $P=p/q$, where $p=3^i$ and $q=2^n$. Its endpoint
from $x$ is $s$, computed by the legal integer operations. Its
endpoint from $X$ is $s+P(X-x)$ since $2^{20}\mid X-x$. This
divisibility also ensures legality and the required residue
$s\bmod64$. For $x=0$ require the prefix to start with digit 2.
Reserve $h$ terminal divisions. The central word ends at $2^hY$,
with inverse multiplier $RP/2^h$. Its grid coordinates are
$$
           U=2Pz-(2s+1),\qquad V=\frac{2^h U}{2RP}.
$$
These identities follow on substituting $X-x=R(Y-t)$. The actual
endpoints used for the central word are positive.

The replay uses closed rectangles in $(z,R)$. For each prefix
and $h$, bound $U$ using the endpoints of $z$, then bound $V$
using opposite endpoints of $U$ and $R$. Require every intersected
cell to retain the pair $s\bmod64,2^hY\bmod243$. Take the union
over prefixes and terminal choices. The rectangle passes when the
union contains every unit residue of $Y$ modulo 243. Subdivision
requires both halves to pass. In the second row one can discard
rectangles disjoint from $.25\le z/R\le1.538$. The replay checks
$i\le16,n+h\le20$, so the clocks fit.

## 3. A small dyadic predecessor can be ruled out

Every dyadic unit $w<1/4$ admits a legal inverse continuation of
arbitrarily small multiplier ending at a unit. If one inverse $U$
is available before the first doubling, the same holds for
$w<1/2$. This is a statement about the signed inputs. Actual
paths on a positive integer are obtained by congruence, exactly
as in Inverse.

First, any negative dyadic unit can be doubled to a negative
integer $-N$ coprime to 3. Reverse a path from $-1$ to $-N$
supplied by Signed. Then repeat the inverse slot fixing $-1$,
of multiplier $2/3$. This suffices for every negative dyadic unit.

For positive $w$, choose $k\in\{1,2\}$ so $2^kw\equiv1\pmod3$,
or $k\in\{0,1\}$ in the case with the extra available step. Then
$$
                     v=(2^kw-1)/3<0.
$$
If $v$ is a unit we have reached the previous case. Otherwise
put $h=v_3(v)\ge1$. Instead of taking the indicated step, use
$k+2$ doublings then one inverse $U$, giving $u=1+4v<1$.
Repeat $u\mapsto(4u-1)/3$ exactly $h-1$ times. Each step multiplies
$u-1$ by $4/3$, keeping $u<1$ and lowering $v_3(u-1)$ by one.
Now $(u-1)/3$ is a negative unit. This last step without a doubling
is legal because it follows a single inverse $U$ after doublings.
For $h=1$ it immediately follows the step using $k+2$ doublings.

## 4. Long waits

Here “long” means long enough relative to a bound on the dates
spent outside the long waits. Section 5 specifies the order of
choices, so the constants are independent of $A$.

**Large markers.** Every long wait must have $t<1.538$. Otherwise
choose a date inside the wait, at least 21 dates past the beginning
and strictly before its end, with $q_a\in[.997,c]$. Such dates
have bounded gaps by the irrational rotation $a\log_2 3$ modulo
one. Then $q_at\ge.997\cdot1.538>1.53$. The first row of §2 with
$j=0$ gives $X=1+W_a$, a unit because $3\mid W_a$, at multiplier
$q_a\le c$. This contradicts resistance.

**Initial marker.** The first long wait has $t\ge1/4$. Indeed its
start date is bounded by the number of other dates preceding it,
so $t$ ranges over a fixed finite set of dyadic rationals. It is
a unit since $Y\equiv t\pmod{3^l}$. If $t<1/4$, use §3 to obtain
a path of multiplier below $c$. The congruence
$Y\equiv t\pmod{3^d}$ throughout the end of the wait transfers
it to $Y$ when the wait is sufficiently long.

**Successive markers.** Suppose a long wait with marker
$.25\le t<1.538$ ends at date $d$ and the next long wait has
marker $t'$ and starts at $l'>d$. The difference $l'-d$ is
bounded by the intervening short portions of the history.
At the departure choose the integer $j$ with
$$
                   .57\le z=2^j q_d t<1.14 .
$$
Here $j\ge-1$ and $.37<R=2^j q_d<4.56$. The second row of §2
applies, with $2^jW_d$ divisible by $2^{20}$ after at least
21 dates of waiting. It supplies a unit $X=R(Y-t)$ at multiplier
$R$ with one more consecutive inverse $U$ available.

Compare $X$ to $w=R(t'-t)$. The next wait ends at a date $d'$
with $Y\equiv t'\pmod{3^{d'}}$. Hence
$$
               X\equiv w\pmod {3^{d'-d}} .
$$
Also $w$ is dyadic with denominator dividing $2^{2(l'-d)+1}$.
Indeed $X-w=R(Y-t')=2^{b_d+j-b_{l'}}3^{l'-d}W_{l'}$.
Thus $w$ is a unit in a fixed finite set since $|w|<9$ and
$l'-d$ is bounded. If $w<1/2$, §3 gives a continuation of
multiplier at most $1/5$. A sufficiently long next wait transfers
it to $X$, giving a path from $Y$ with total multiplier at most
$4.56/5<c$. Therefore $w\ge1/2$, which forces
$$
             t'\ge t+1/(2R)>
             t\left(1+\frac{1}{4\cdot.57}\right).
$$

The inequalities now propagate along all long waits. There can
be at most five, because
$$
            \frac14\left(1+\frac{1}{4\cdot.57}\right)^5
            =\frac14\left(\frac{82}{57}\right)^5
            >1.54>1.538 .
$$

## 5. Uniform constants and counting

Take $L_0=1$. Given $L_i$, let $F_i=D+K(L_i+1)+2$.
Choose $L_{i+1}>L_i$ large enough for the large-marker test in
§4 and the following finite list of §3 tests:

* dyadic units $0<t<1/4$ of denominator at most $2^{2F_i}$,
  requiring multiplier at most $1/5$;
* dyadic units $|w|<9$, $w<1/2$ of denominator at most
  $2^{2F_i+1}$, with one extra inverse $U$ available, requiring
  multiplier at most $1/5$.

Take $L_{i+1}$ strictly larger than the numbers of inverse $U$
steps in these chosen continuations. The spare digit ensures the
unit endpoint also transfers. The list is finite and each path
exists, so no effective small upper bound on these constants is
needed. Choose through $L_{K+1}$. For each history some interval
$[L_i,L_{i+1})$ contains no wait length, by pigeonhole. Call waits
of length at least $L_{i+1}$ long. All others have length below
$L_i$. Then $F_i$ bounds the first long start date, each gap
$l'-d$ between long waits, and the number of remaining dates
after the last. This justifies all the uniformity assertions in §4.

For fixed $i$, a history with no long wait has bounded $A$. Otherwise
its first long marker has bounded denominator and magnitude. At
each transition to another long wait, choose the departure date
$d$ in at most $A$ ways. The already known $t$ and $d$ determine
$R$, and the bounded finite set of values $w$ determines all
possibilities for $t'=t+w/R$. There are at most four transitions.
Finally the last long marker agrees with $Y$ modulo at least
$3^{A-F_i}$ when $A>F_i$, leaving at most $3^{F_i+1}$ classes
modulo $3^{A+1}$. Summing over the finitely many $i$ proves the
quartic bound.

## 6. Reproduction

From this directory, after checking the binary table as in
[Three](../grid/Three.md), run

    python3 -B inverse_cover.py /path/to/slots.bin

The two rows use 24 and 1,759 accepted boxes respectively. The
checker uses only integer arithmetic and Python's standard library.
