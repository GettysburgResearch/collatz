# Descent by subtracting an actual later iterate

**PROPOSED elementary results.** Use the shortcut $T$ and the
chronological input bits of [TEMPLATES](TEMPLATES.md). The
constructions below use one ordinary path. The first uses only
three of its actual values to construct a smaller escaping start.
The second allows variable growth, including arbitrarily long
strings of halvings.

## 1. A rule on consecutive words

Fix $h\ge3,a$ with $\lambda=3^a/2^h>1$. Let $\mathcal C$ consist of
all $C_W$ with
$$
       |W|=h,\qquad p(W)=a,\qquad
       T_W(z)=(3^a z+C_W)/2^h ,
$$
where $p(W)$ is the number of ones and the map is formal.
Suppose the entire parity sequence of a positive integer $x$ splits
into such words $W_0,W_1,\ldots$. Write $c_i=C_{W_i}$ and
$X_i=T^{hi}x$. Take integers $0\le r<s$ satisfying
$$
  0<\mu=1+\lambda^r-\lambda^s<1,\qquad
       c_i+c_{i+r}-c_{i+s}\in\mathcal C\quad(i\ge0).             \tag{1}
$$
Then $x$ escapes and so does the smaller positive start
$$
                             y=x+X_r-X_s.
$$
Their orbits are disjoint. In particular the test excludes a least escaping start or
least counterexample. There is no requirement of long repeated runs.

Indeed $X_i$ increases at least geometrically. Put
$Y_i=X_i+X_{i+r}-X_{i+s}$. Then $Y_i=\mu X_i+O_{h,s}(1)$ and
$$
                2^hY_{i+1}=3^a Y_i+c_i+c_{i+r}-c_{i+s}.
$$
By (1) and endpoint integrality this is an actual shortcut word,
even if we initially allow negative and zero inputs. Since
$Y_i\to+\infty$ and nonpositive integers stay nonpositive, in
fact $Y_0>0$. Strict increase of the $X_i$ gives $Y_0<x$.
Both full orbits escape by bounded block length. A meeting would
force their limiting ratio at equal block boundaries to be
$2^u3^v$ for integers $u,v$, by passing to a subsequence with
the same intervening word. The numerator
$2^{hs}+2^{h(s-r)}3^{ar}-3^{as}$ is odd and prime to three. It
is congruent to $-3^{as}$ modulo eight, hence is five or seven
modulo eight. This precludes the required ratio.

### Examples with choices at every block

* For $h=3,a=2,r=2,s=3$, let each word be any of $110,101,011$,
  subject to $W_{i+3}\in\{W_i,W_{i+2}\}$. The output word is
  the unused one of this pair. Here $\mu=431/512$. On two
  letters $A,B$ one may start in $AAB$ and append either $AAB$
  or $BAAB$ at will. Both continuations return to the same
  final three letters and satisfy the rule.
* For $h=12,a=8,r=0,s=1$ one can choose freely at every date
  between $111101101100$ and $111110110001$. The two numerators
  $7985,8705$ are the inner terms of a four-term arithmetic
  progression in $\mathcal C$. The outer words are $111111001100$
  and $111100111100$. Thus $2c_i-c_{i+1}\in\mathcal C$ in every
  case. Here $\mu=1631/4096$.

More generally one may use an integer polynomial $Q$ instead of
$1+T^r-T^s$ if $0<Q(\lambda)<1$, the transformed digit sums
belong to $\mathcal C$, and the transformed starting value is below
$x$. The same proof applies, with disjointness when $Q(\lambda)$
is not a product of powers of two and three.

## 2. Allowing unbounded runs of both kinds

There is a variable-length version of the idea where one keeps
three possible affine formulas. Consider any infinite path through
this table. Read the input word on each edge. Loops can be repeated
any number of times.

| From | To | Input | Output |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 |
| 5 | 5 | 110 | 110 |
| 5 | 0 | 1100 | 0011 |
| 5 | 1 | 1100 | 0101 |
| 0 | 1 | 000101 | 100100 |
| 0 | 5 | 0001111 | 1101100 |
| 1 | 0 | 11100001 | 01110100 |
| 1 | 5 | 111000001111 | 011111100100 |

Suppose the entire input stream is the parity sequence of a
positive start $x$ that never visits one. Then, writing $u$ for
its initial vertex,
$$
                          y=5(x+u)/8-u
$$
is a smaller positive integer never visiting one. If $x$ escapes,
$y$ does too, on a disjoint orbit. This uses no prescribed net
growth of blocks. For instance the transitions $1\to0\to1$ let
one concatenate the words
$1^{m+3}0^4 1\,0^{n+3}101$ with completely independent
$m,n\ge0$. The two parameters need have no bound or common ratio.

To prove this write $F_u(z)=5(z+u)/8-u$. At a boundary of type
$u=0,1,5$ the next three bits are respectively $000,111,110$,
also when a short loop precedes a change of type. These are the
bits of $-u$, so $F_u(z)$ is integral. Each row $u\to v$ with
input $W$ and output $V$ has equal lengths $l$ and equal weights
$p$ and satisfies
$$
            8 C_V=5 C_W+3u\,3^p-3v\,2^l .
$$
Consequently $T_V F_u=F_v T_W$. Integrality makes the output
words actual. All states on a failing orbit exceed ten by the
direct small check, so all transformed boundary values exceed two.
They are strictly smaller than the respective inputs. Bounded
edge lengths and the ratio $5/8$ prove the escape and disjointness
assertions as before.

[The replay](check_lags.py) checks the table and the examples.
These are deterministic exclusions at a least start. They do not
imply that any of these infinite languages is realized by a positive
integer, or that an arbitrary path passes the tests.
