# A six-unit penalty at the first equal clock

**Proposed elementary result.** In [SEPARATED](../algebra/SEPARATED.md)
the reference odd gaps are ones and twos avoiding consecutive twos.
We extend uniqueness of the shortest inverse clock to a larger
class permitting even **four successive twos**. There is an
arithmetic obstruction at the first equal clock, as well as an exact
test for the first forbidden factors over the two-letter alphabet.
The finite claims below concern every positive realization of the
indicated words. Existence of a single positive integer realizing
an infinite such path remains open.

Use $S(x)=(3x+1)/2^{v_2(3x+1)}$ on odd positive integers. A
positive gap g acts by $x\mapsto(3x+1)/2^g$. Write $w=g_1\cdots g_q$
in forward order and put
$$
 G_i=\sum_{j\le i}g_j,\qquad V_w=\sum_{0\le i<q}2^{G_i}/3^{i+1},
 \qquad C_w=3^q2^{-G_q}.
$$
The output is $y=C_w(x+V_w)$. Legality at a positive odd y is one
congruence on y modulo $3^q$, as in [FRONT](../algebra/FRONT.md).
All integral inversions $y\mapsto(2^g y-1)/3$ have positive odd
output. An alternative word has the same number of gaps, can use
**any** positive gaps, and must be legal at the same y.

## 1. The first tie in a reverse comparison

Suppose $g_i\in\{1,2\}$. Read the two words backwards. Let d
denote the alternative's elapsed clock minus the reference's elapsed
clock in the suffix already read. Write the two current values as
$x,2^d x+D$. Initially $d=D=0$. A new pair of letters $g,h$
in the reference and the alternative gives the exact update
$$
             d'=d+h-g,\qquad 3D'=2^h D+2^{d'}-1 .                 \tag{1}
$$
At the first difference $h-g$ must be even since they are
legal from the same unit, and it must be positive because
$g\le2$. Thus $d'\ge2$ and $D'=(2^{d'}-1)/3>0$. Subsequently
as long as d stays positive, D is a positive odd integer by (1)
and the two odd sites.

For an alternative of no greater total clock, d must return to zero
since a decrease is at most one. At its first return after the
difference, the update necessarily has $d=1,\ g=2,\ h=1$, so
$D'=2D/3$. We claim
$$
                      D'\equiv 2\bmod4,\qquad D'\ge6.             \tag{2}
$$
Indeed D is an odd multiple of three. It cannot equal three.
To reach $(1,3)$ by the preceding step one needs
$2^{h_{\rm prev}}D_{\rm prev}=8$. Since the previous difference
of dates was positive, $h_{\rm prev}\le g_{\rm prev}\le2$ and
$D_{\rm prev}$ was odd, an impossibility. The first difference
itself cannot have landed at $d=1$. This proves (2).

The equal-clock suffix v thus has **two distinct ordinary launches**
at least six apart, with the reference smaller. Their common end and
clock give
$$
           V_v=V_{\rm alt}+D'\ge7-(2/3)^{|v|},                    \tag{3}
$$
by using $G_i\ge i$ on the alternative. In particular this version
of an inverse tie cannot win the secondary clock comparison in
FRONT. A later return to zero in the same backward reading need
not have the bound (2).

## 2. A real test that excludes every tie and every shortening

For any finite word w on $\{1,2\}$ define numbers backwards by
$$
 D_{q}=1,\qquad D_{i-1}=\frac{1+2^{g_i}D_i}{3}
                     \quad (i=q,\ldots,1).                       \tag{4}
$$
These numbers are independent of the D in (1). Equivalently they
are the affine intercept $V$ plus $1/C$ on each suffix.
Suppose that
$$
                              D_i\le7\quad(0\le i\le q).          \tag{5}
$$
**Every nonempty factor is the unique shortest inverse clock at
its trit address.** Indeed (4) preserves $D_i\ge1$, so for any
factor v, $V_v+1/C_v\le7$. The suffix produced at the first
equal clock starts with a two, so $1/C_v>(2/3)^{|v|}$,
contradicting (3). More generally it suffices to require
$V_v+(2/3)^{|v|}<7$ over all suffixes of w. That bound passes
to factors because $V_v+(2/3)^{|v|}$ is nondecreasing under
appending more letters.

For example all words formed by concatenating the blocks
$$
                          1,\quad21,\quad22111
$$
satisfy (5), as does every factor of such a word. Each block acts
backwards on $[1,7]$ into that interval, as do its suffixes.
This includes the words avoiding 22 by appending one extra
1 if needed. It also permits repeated 22 patterns. The recurrence
for block counts has characteristic growth factor strictly above
the golden ratio, since the blocks are prefix-free and
$1/r+1/r^2+1/r^5=1$ has that property. One can include runs of
four twos, for instance by following each such run with six ones.
Indeed four reverse twos take an input $D$ to
$(4/3)^4(D+1)-1$, and six reverse ones take the input 7 to
$1+6(2/3)^6$.

In fact (5) implies the sharp count restriction on every factor v,
$$
                 \#2(v)-\#1(v)\le4,\qquad
                      C_v\ge\tfrac14(9/8)^{|v|/2}.               \tag{6}
$$
Here $\#2$ and $\#1$ count gap letters, not shortcut parities.
In the forward direction the two maps in (4) are
$A(D)=(3D-1)/2$ and $B(D)=(3D-1)/4$. On every matched word with
equal letter counts whose prefixes have at least as many ones as
twos, the final D is no greater than the initial D. Split a
nonempty matched word as $1u2v'$ with u and $v'$ matched.
By induction, monotonicity, and $D\le5$ at a 1,
$$
                          B(A(D))=(9D-5)/8\le D .
$$
In a general word, match a 2 to the last as-yet-unmatched 1 if
one exists. Between consecutive unmatched twos, and up to the
first one, all words are matched. So after j unmatched twos
we have $1\le D\le B^j(7)=8(3/4)^j-1$, forcing $j\le4$.
This proves (6), and the four-twos example gives equality in the
count. In particular an infinite positive realization would
escape exponentially and have its actual grade maximal on every
prefix launched at an odd date. A competing shortcut path with
more odd steps could be trimmed to a strictly shorter word with
the same number of gaps by keeping its last q odd starts.

## 3. Finite boundaries

For the first equal clock, the gap of six in (2) occurs. The
smallest number of letters needed for **any** nonuniqueness on
this alphabet is 14. Strict shortening first occurs at 16.
Here are examples with unrestricted competing words on the right.

| Effect | Reference | Alternative |
|---|---|---|
| Same time, reference launch smaller by 6 | 21211222222221 | 11111122411233 |
| Save one shortcut step | 2121211222222221 | 1111111122411233 |

These minima are finite exhaustion claims. To replay them use
[check_six.py](check_six.py), which starts at each possible first
difference, then uses (1) with $d'\ge0$. If the desired output
is at length N, only differences at most the remaining number of
letters need be retained, since d falls by at most one per letter.
A common terminal suffix can be discarded when seeking the shortest
example. Likewise an earlier strict saving would already give a shorter example by keeping that suffix. In the strict search the *first* negative difference
arises from $d=0,\ g=2,\ h=1$. The alternative predecessor then
equals $(x+(4D-1)/3)/2$ in terms of the new reference source x.
This is integral and odd exactly when $D=1\bmod3$, using
$x=1\bmod8$ at an actual gap 2. This recursion tests all possible
supplied trit classes because until this step both sources
are ordinary on every realization, equivalently every surviving
update has integral D. Direct endpoint congruences are checked on
every reported example. The strict examples agree with the
separate reverse comparison by the authors of SEPARATED.

Finally (5) is sensitive to the constant. The same checker verifies
an explicit equal-clock collision whose reference satisfies
$\max_i D_i<7.001$, and one can prepend 21 on the reference,
11 on the alternative, to turn that tie into a strict shortening
still below 7.001. At the first tie $D=6$ in (1), reading one
more common 1 backwards gives $D=4$, and then the negative
difference test applies. In (4), $B\circ A$ above has its
counterpart in reverse order
$D\mapsto(7+8D)/9$ for the two-letter prefix 21. This example
is a finite obstruction, with no claim that seven is the precise
largest possible universal constant.
