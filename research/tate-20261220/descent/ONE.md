# One first-descent query verifies a list of exact endpoints

**PROPOSED written theorem.** For $T(2a)=a,\ T(2a+1)=3a+2$ let
$Q_t(x)$ count odd departures through $t$ steps, and define
$$
 G(X)=[\,\exists\,1\le j\le\ell(X): T^jX<X\,],
$$
where $\ell$ is binary length. All query inputs are ordinary
positive integers in binary.

Given any finite list of $(x_i,t_i,q_i,y_i)$ with positive
$x_i,y_i$ in binary and times $t_i$ in unary, there is a
**deterministic logspace many-one reduction** producing one
positive $X$ such that
$$
 G(X)=1\quad\Longleftrightarrow\quad
 \forall i,\quad (Q_{t_i}(x_i),T^{t_i}x_i)=(q_i,y_i).
$$
The arithmetic encoding also works in uniform constant-depth
polynomial-size threshold circuits with the usual explicit
lengths and padding conventions. The list may be a singleton.
**No odd counts need be supplied when $t_i\le\ell(x_i)$.**
Indeed $T^j x\ge x/2^j$. The product of the corrections
to the multiplier is at most
$\exp((2^t-1)/(3x))\le \exp(2/3)<2$ in this range, whether
or not there are repetitions. So the correct count must satisfy
$
                 3^q x\le2^t y<2\cdot3^q x .
$
Try all counts in parallel. At most one qualifies. If none
does, the endpoint is false.

[PR 248, Records][records] verifies an endpoint and count with
a conjunction of queries, using perturbations to expose false
positives. The extra step here is to serialize many checks.
A successful check consumes its precise number of odd steps
and resets. A failed check spends more than the **entire**
odd budget inside its own allotted interval.

## 1. A representation problem

For $p\ge1$ call a positive integer $C$ valid at $p$ when
$$
           C=\sum_{j=1}^p 2^{a_j}3^{p-j},
               \qquad 0\le a_1<\cdots<a_p .                    \tag{1}
$$
In particular $3\nmid C$. Interpret the shortcut on rationals
with odd denominator by reduction modulo 2. The number
$-C/3^p$ reaches zero precisely for valid $C$ if $3\nmid C$.
Indeed (1) prescribes the odd positions and gives zero just
after the last. Every prescribed position is legal, either by
the affine expression modulo successive powers of two or by
removing the first term after $a_1$ halvings. Conversely, zero
requires at least $p$ odd steps to cancel the denominator,
and after $p$ odds the state is an integer. No nonzero signed
integer can reach zero, since $3z+1=0$ has no integer solution.
The trajectory identity then gives (1). The positions are unique
and the last is at most $\lfloor\log_2 C\rfloor$.

For each requested endpoint compute
$$
                C=2^t y-3^q x .
$$
Reject out-of-range counts. At $q=0$ test $C=0$ directly. For
$q>0$ reject $C\le0$ or $3\mid C$. The endpoint and count are
correct exactly when (1) holds at $p=q$ with $a_q<t$. Indeed
the identity for $t$ steps proves necessity. For sufficiency
$x\equiv-C/3^q\bmod 2^t$ gives the same first $t$ parities and
the affine value is $y$.

Make the following list of unrestricted tests, $h=\ell(C)$.
$$
         (C,q),\qquad (3C+2^a,q+1)\quad (t\le a<h).             \tag{2}
$$
When correct, these extra tests just append one more odd
position. If the first test passes but $a_q\ge t$, take
$a=a_q$. After the earlier $q-1$ odd positions and all
halvings up to date $a$, the tested rational is $-4/9$.
Its next three states are $-2/9,-1/9,1/3$ and it cannot hit
zero. This proves the exact conjunction. All test integers
are prime to three. The perturbation is the last-odd test
from Records written directly in the representation (1).

## 2. Packing the tests

Combine all lists, writing their entries $(C_i,p_i)$ for
$0\le i<m$. Let $P=\sum_i p_i$, $s_i=\sum_{j<i}p_j$ and put
$$
 B=3+2P+\max_i \ell(C_i),\qquad
 K=(P+2)(B+2)+B+2P+10 .
$$
Form the single rational
$$
              W=-\sum_{i<m}2^{iK} C_i/3^{s_i+p_i}.             \tag{3}
$$
A change by $2^k H$ with $H$ of odd denominator preserves
the first $k$ parities and changes the endpoint by
$3^{Q_k}H$. Thus on success of test zero, after $K$ steps
the remaining expression is exactly (3) with the first term
removed and the indices and cumulative counts restarted at
zero. Indeed the first term alone has reached zero with
exactly $p_0$ odd departures. Induct on the successful tests.
If all pass, $W$ reaches zero by $mK$ using $P$ odds.

If one test fails, consider the first such test. Its first
$K$ parities are those of $-C_i/3^{p_i}$. While $r>0$ factors
of three remain in the denominator the numerator $z$ updates
by $z/2$ or $(z+3^{r-1})/2$. It stays nonzero with
$|z|<2^B$, starting with $z=-C_i$. There cannot be $B$
consecutive halvings. Thus within $p_i(B+1)$ steps the state
has become a nonzero signed integer of magnitude below $2^B$.
Over the remaining $l>B+2P$ steps of this test, if $u$ are
odd, its final magnitude is at most $2^{B+2u-l}$, because
each odd step increases magnitude by at most a factor two.
It is at least one. Hence $u>P$. In particular the total
odd count exceeds $P$ by date $mK$ regardless of later terms.

This also gives a direct many-one reduction from the conjunction
of any number of valid-representation questions to a **single**
question (1). Use $C'=-3^P W$ at $p=P$. It is positive and
prime to three by the last summand. On failure, more than $P$
odds preclude a zero by §1. Without guards, short tests could
borrow from the odd budgets of later tests.

## 3. One ordinary positive input

Here is the final readout including the bit-length endpoint.
Take $r_0=4(mK+P+10)$ and select $r\in[r_0,r_0+4]$ such that
$$
 J=\ell(3^{r+P}),\qquad 7/10\le b=3^{r+P}/2^J\le19/20 .
$$
Such a choice exists as in Records. The normalized ratio
advances by $3/2$ below $2/3$ and $3/4$ otherwise. From below
$2/3$ the next ratio is at least $3/4$, and a ratio above
$19/20$ moves straight into the interval. Put $L=J-r>mK+2$.
Choose
$$
  1\le U\le2^L,\qquad 3^r U\equiv W+1\pmod{2^L},\qquad
                       X=2^r(U+2^L)-1 .
$$
This input has exactly $J+1$ bits. Its first $r$ departures
are odd, and the next $L$ match $W$.

If all tests pass the multiplier by date $J$ is $b$. Without
descent, the ratio to the launch would be at most
$b\exp(J/(3X))<1$ by multiplying the additive corrections
at values at least $X\ge 2^J$. Hence there is strict descent.
If a test fails, through date $r+mK$ the initial ascent and
$(3/2)^r 2^{-mK}>1$ guarantee no drop. From there through
date $J+1$ the multiplier is at least $3b/2>1$ by the odd
count. Thus even the uncontrolled last step cannot cause a
drop. Direct rejections use $X=1$ and an empty conjunction
uses $X=2$.

## 4. Complexity and what this does not encode

All sizes are polynomial. For example $P$ sums at most a
linear number of tests per original entry, with counts at
most $t+1$. Powers, comparisons, iterated sums and products
and residues use [uniform threshold arithmetic][hab].
For odd $v$ use $\sum_{j<L}(1-v)^j$ modulo $2^L$ as its
inverse. All indices and possible lengths can be enumerated
in parallel, selecting the actual lengths and bits. Equivalently
a logspace output machine evaluates each of these bits with
logarithmic-size counters. Invalid inputs and direct tests are
handled before the encoding.

The decision problem $G$ itself is in P by $n$ steps on at
most $2n+1$ bits, costing $O(n^2)$ bit operations. The reduction
above verifies supplied endpoints and counts. It does not find
the internal values of an arbitrary circuit from its inputs.
Serializing tests whose successful outcomes are known permits
a reset between checks. It does not supply a conditional write
of an unknown successful output for later use. No P-hardness
claim is made.

[records]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/oracle/RECORDS.md
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
