# A positive finite carry code in rational base \(3/2\)

This gives an explicit three-state answer to the even-step conversion in
Eliahou and Verger-Gaugry's Question 20 and a criterion for a prescribed
infinite schedule to be the schedule of a positive integer. The output
criterion uses nonnegative ordinary binary-place charges. The unresolved
global step is controlling the indefinitely valid integer words after their
initial prefix disappears.

For an arbitrary finite ternary digit word \(w=a_{L-1}\cdots a_0\), allow
leading zeros and set
\[
                 V(w)=\tfrac12\sum_{i=0}^{L-1}a_i(3/2)^i.
\]
Write \(\mathcal V\) for the values of all finite words. The canonical
representation \(\langle n\rangle\) of a nonnegative integer is found by
\(2n=3\lfloor2n/3\rfloor+(2n\bmod3)\). Every prefix of an integer word
represents an integer. In fact if a prefix has reduced dyadic denominator
\(2^d\), \(d\ge1\), then adjoining *any* digit gives reduced denominator
\(2^{d+1}\), so it cannot return to an integer. Finite representations of
arbitrary members of \(\mathcal V\) are unique up to leading zeros: reducing
\(2V(w)\) modulo 3 in \(\mathbb Z[1/2]\) recovers the last digit, and then
stripping it recovers the preceding value.

## Digit halving and an unconditional finite escape budget

The affine odd letter \(v\mapsto(3v+1)/2\) appends the digit 1. For a
halving, scan digits from least significant to most significant. The starting
state is \(j=0\). On an input \(a\), emit \(b\) and update to \(j'\) according
to the table; each entry is \((b,j')\).

| \(j\backslash a\) | 0 | 1 | 2 |
|---:|:---:|:---:|:---:|
| 0 | \((0,0)\) | \((2,1)\) | \((1,0)\) |
| 1 | \((2,2)\) | \((1,1)\) | \((0,0)\) |
| 2 | \((1,2)\) | \((0,1)\) | \((2,2)\) |

The identity in each entry is
\[
                           a-2j=2b-3j'.                            \tag{1}
\]
If a word \(w\) of length \(L\) is read with starting state \(j\), leaving
state \(J\) and an equal-length output word \(u\), then telescoping (1) gives
\[
                  2V(u)=V(w)-j+(3/2)^L J.                         \tag{2}
\]
In particular, a final state zero gives \(V(u)=(V(w)-j)/2\).
For \(j=0\) success gives the exact half. If the final state is positive,
continuing on implicit leading zeros leads to state 2 forever and never
to zero. No other finite expansion of the desired quotient is possible,
since the congruence in (1) determines each emitted digit. For an even
positive integer \(n\), the half is a nonnegative integer and does have its
canonical expansion; hence this test always succeeds and leading zeros can
be stripped. This is a conversion on the given representation, without
evaluating \(n\) first. The input digit 1 resets every carry state to 1.
[Eliahou–Verger-Gaugry, Propositions 2, 7 and Question 20](https://doi.org/10.5802/crmath.662)
· [Earlier rational-base normalization framework, Akiyama–Frougny–Sakarovitch](https://www.irif.fr/~cf/publications/AFSwords05.pdf).

Now allow either append or a successful halve on *arbitrary finite words*.
For any represented noninteger \(v>0\) write its reduced denominator
as \(2^d,\ d\ge1\), and define
\[
                    W(v)=(2/3)^d(v+1).
\]
Its nonzero leading digit in a normalized word of length \(L\) gives
\(v\ge(3/2)^{L-1}/2\). The denominator divides \(2^L\), so \(W(v)\ge1/3\).
Each affine letter increases \(d\) by exactly one. On an append \(W\)
is unchanged; on a halve its exact multiplier is
\((v+2)/(3(v+1))\le5/9\), since every positive represented value is at
least \(1/2\). As long as the word operations succeed, the number \(h\) of
halvings after this noninteger starting value therefore obeys
\[
               (9/5)^h\le3W(v).                                   \tag{3}
\]
For an integer, using an affine letter of the wrong parity produces a
noninteger immediately. Thus any infinite word path making infinitely many
halvings consists entirely of ordinary integers and uses their true Collatz
letters. Conversely every positive Collatz orbit has infinitely many
halvings: an all-odd suffix from \(m>0\) would require \(2^r\mid m+1\) for
every \(r\). If the paths are stopped on the two canonical words for 1 and
2, relative termination of the halve rule on all positive finite ternary
words is exactly universal convergence. Here relative termination means
that no infinite path uses that rule infinitely often. This is a different
rational-base representation from the mixed-base rewriting system of
[Yolcu–Aaronson–Heule](https://doi.org/10.1007/s10817-022-09658-8).

## Recovering a positive source by finite outgoing carries

Fix an arbitrary infinite schedule with infinitely many halve letters. Run
the following deterministic digit procedure, independent of a source.
Start with an empty suffix \(s\). At every append replace \(s\) by \(s1\).
At the \(i\)-th halve scan \(s\) alone with starting state 0, record its
outgoing state \(j_i\in\{0,1,2\}\), and replace \(s\) with the *equal-length*
output, retaining all leading zeros. The procedure is always defined,
including when the outgoing state is nonzero.

**Theorem.** The schedule is realized by a nonnegative integer if and only if
all but finitely many \(j_i\) vanish. Its unique source is then
\[
                             n=\sum_{i\ge1}2^{i-1}j_i.              \tag{4}
\]
For positivity require this finite sum to be nonzero.

For the forward proof split a whole native word into the descendants of
its original prefix \(P\), followed by the generated suffix \(s\). Appends
touch only \(s\). At the \(i\)-th halve the carry transmitted from \(s\)
to \(P\) is exactly \(j_i\). The complete halving terminates with zero
outgoing state, so the new prefix \(P'\) satisfies
\(2V(P')=V(P)-j_i\) by (2). Both prefixes are nonnegative integers,
since they are prefixes of genuine integer words. With \(p_i=V(P')\),
iteration gives
\[
            n=2^h p_h+\sum_{i=1}^h2^{i-1}j_i,\qquad p_h\ge0.        \tag{5}
\]
The nonnegative terms force \(j_i=0\) once \(2^{i-1}>n\), and \(p_h=0\)
once \(2^h>n\). This proves (4).

Conversely, if the series in (4) is finite define the integer registers
\(p_h=\sum_{i>h}2^{i-h-1}j_i\), so \(p_0=n\) and
\(2p_i=p_{i-1}-j_i\). Start the full process at \(\langle n\rangle\).
After an append its prefix representing the latest register is unchanged.
At a halve the already constructed suffix passes \(j_i\) into the prefix.
Since \((p_{i-1}-j_i)/2=p_i\) is a nonnegative integer, the congruence
algorithm with this starting state yields its finite expansion and returns
zero. Its expansion fits inside the input prefix padded with leading zeros:
\(p_i\le p_{i-1}\), and the length of a canonical integer expansion is
nondecreasing in its value, as follows from the monotone parent
\(n\mapsto\lfloor2n/3\rfloor\). Alternatively an outgoing positive carry
after all input digits would stay positive forever, incompatible with that
finite expansion. Thus every whole operation succeeds. Estimate (3)
excludes a noninteger intermediate value on this infinite path, proving
realization with the true letters and hence uniqueness by (4).

As a direct one-step illustration, if an odd \(n\) has \(r=v_2(n+1)\)
consecutive shortcut odd departures, then after these and the next even
departure its rational-base word is
\[
            \langle(n-1)/2\rangle\,1^{r-1}2 .
\]
The appended \(1^r\) resets the halving carry to 1, and its low output is
\(1^{r-1}2\). In general the earlier digits transmitted to the left boundary
need not be the canonical binary digits: the value 2 in (4) is a genuine
outgoing carry. No recurrence forcing an eventually alternating schedule
from the finite support in (4) has been proved.

[check_rational_base.py](check_rational_base.py) independently encodes general nonnegative dyadics by ternary residue extraction, returning failure when a negative parent is forced. Normal and optimized Python agree on all 3,279 full digit-register checks, 1,489 finite noninteger paths and their quantitative budgets, 57,358 native halving charges, and exact finite reconstruction of 4,096 source integers.
