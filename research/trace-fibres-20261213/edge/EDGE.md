# A square-root continuation on one modular progression

**PROPOSED written theorem, source-qualified.** This gives an ordinary
integer test for the full conjecture, using the behavior at a
specific denominator in the return chart (see §5). Its analytic
input is [PR 229, DENSITY (1)][D], with its stated dependencies.
The exact finite identity is elementary. What remains open is
the upper bound in (2) on this particular progression.

Use $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on positive integers and
positive rationals of odd denominator. Let $Q_t$ count odd
departures in t steps. Take
$$
     N=2m,\qquad h=\lfloor\sqrt m\rfloor,\qquad L=N+h .
$$
Draw a uniformly from $1,\ldots,2^N$ and let x be the representative
in $1,\ldots,2^L$ of
$$
                          x\equiv3^{-m}a\pmod {2^L}.                \tag{1}
$$
Every binary parity prefix of length N occurs **exactly once**.
The final h bits have no new randomness.

**Theorem.** Form the probability
$$
  p_m=\Pr\left(Q_N(x)<m,\quad Q_L(x)\ge m+\tfrac{11}{20}h\right).
$$
Then
$$
  \boxed{\begin{aligned}
    p_m&\to0 &&\text{if all positive integers reach one},\\
    \liminf p_m&>0 &&\text{if even one fails}.
  \end{aligned}}                                                    \tag{2}
$$
In particular proving $p_m=o(1)$ on *any* unbounded subsequence
would prove the conjecture. The first condition can also be imposed
by conditioning, since it has probability tending to $1/2$.
On this event the test asks for a fixed positive fraction of
excess odds on a continuation only $O(\sqrt N)$ long. More
generally for any $h\to\infty$ with $h\le C\sqrt m$ for fixed C
the same dichotomy holds with $p_m$ replaced by
$\sqrt m\,p_m/h$. It is a lower-limit statement and requires
no limiting frequency along a hypothetical escape.

For scale comparison the standard [uniform-integer test of
PR 237][U] uses about $0.208L$ source bits to test one late bit.
Here the sample has $L-O(\sqrt L)$ bits of entropy and the test
uses two grades. An ordinary interval, or a multiplier whose
arithmetic is independent of the grade being tested, changes
the problem.

## 1. First crossing of the specified grade

The entire L-word in (1) is that of $a/3^m$, by the binary
parity bijection. Let t be its m-th odd step, counted starting
with step one. At this step the rational orbit lands on a
positive integer Y. Prior to this step it need not be integral.
For a binary word w of length t let $q(w)$ count ones and set
$$
   T_w(z)=\frac{3^{q(w)} z+C_w}{2^t},\qquad
   V_t(w)=C_w/2^t,
$$
using the affine branches of w in chronological order without
a parity restriction on z. For $1\le u\le h$ set $t=N+u$.
Then for each positive integer y,
$$
 \Pr_a(t\text{ is the crossing},Y=y)
   =2^u\Pr_w\{q(w)=m,\ w_t=1,\ y-2^{-u}\le V_t(w)<y\},            \tag{3}
$$
where w is an unrestricted fair word of length t.

Indeed $a=2^t y-C_w$ is in the sampling interval exactly for
the indicated real interval. Its integrality makes the prescribed
word legal. To see this, applying the odd and even affine formulas
to $a/3^m$ gives a binary integer at the end. A wrong parity
at any step would create a negative 2-adic valuation which could
only decrease afterwards. Thus every such word contributes exactly
one a and conversely. The last one is precisely the condition
that this is the **first** visit to grade m. Subsequent grades
are those of the ordinary integer y. In particular
$$
 p_m=\sum_{u=1}^h\sum_{y\ge1}
 \Pr_a(N+u\text{ is the crossing},Y=y)\,
                 \mathbf1_{\{Q_{h-u}(y)\ge 11h/20\}} .             \tag{4}
$$
No survival or independence assumption on the later integer
orbit is involved.

## 2. A local estimate at one grade

Write $F_e(z)=(3^e z+e)/2$. For independent fair branches acting
on the real line let R have their stationary law, i.e. the
convergent sum with independent bits, first bit outermost.
The exact input from [D][D] is that its density f satisfies
$$
          c(1+x)^{-2}\le f(x)\le C_1(1+x)^{-2}\quad (x>0)
                                                                    \tag{5}
$$
for positive constants. We only need the almost-everywhere
bounds. The lower bound at fixed targets can be nonuniform.
In particular the joint measure of $F_e(R)$ and $e=1$ for
an independent fair bit e has density
$\tfrac13 f((2x-1)/3)$ on $x>1/2$ and zero below.

Uniformly for $1\le u\le C\sqrt m$, the following estimates
hold for all large m:
$$
 \begin{aligned}
 \Pr_a(N+u\text{ is the crossing},Y=y)
                 &\gg_C \frac{1}{\sqrt m(1+y)^2}
                     &&\text{for each fixed integer }y\ge1,\\
 \Pr_a(N+u\text{ is the crossing},Y>J)
                 &\ll_C \frac{1}{\sqrt m(1+J)}
                          +\exp(-c_C\sqrt m)
                     &&\text{for integers }J\ge0.                 \tag{6}
 \end{aligned}
$$
The lower estimate is for fixed y; the onset may depend on y.
The upper estimate concerns the **whole tail**.

Here is a proof retaining the grade. Split off the last
$l=\lceil B\sqrt m\rceil$ letters with B a sufficiently large
constant depending on C. For $t=N+u$ let W be the result of
applying just those l branches to zero. Couple W to the full
$V_t$ and to the stationary output $R'$ on the same final bits
using an independent stationary start for $R'$. The real
square-root moments from zero are bounded uniformly in the
number of bits, as is that of R, since
$\rho=(1+\sqrt3)/(2\sqrt2)<1$. By the product of slopes and
independence from the last l bits,
$$
  \mathbb E\sqrt{|V_t-W|}+\mathbb E\sqrt{|R'-W|}\ll\rho^l .
$$
Take $\xi=2^{-(C+1)\sqrt m}$. By increasing B, the probability
of either discrepancy exceeding $\xi$ is at most
$2^{-(C+3)\sqrt m}$. No conditioning is needed for this discarded
probability, since it is negligible even after multiplication
by $2^u$ in (3).

When the last l bits are fixed with j ones, the needed remaining
grade has binomial mass
$$
              2^{l-t}\binom{t-l}{m-j}\asymp_{B,C}m^{-1/2}.
$$
This holds for **every** j in $[0,l]$ by Stirling, since the
distance from the mean is $O_{B,C}(\sqrt m)$. It permits replacing
the full event in (3) by the final-bit test on W, enlarging or
shrinking each real interval by $\xi$ on each side and paying
the discarded probability. Keep $w_t=1$ in the test.

Compare W in turn to $R'$ with the same last bit, enlarging or
shrinking by another $\xi$. By (5), the sum of the enlarged
interval masses over $y>J$ is $O(2^{-u}/(1+J))$.
For any single y the shrunken interval has mass
$\gg 2^{-u}/(1+y)^2$, including $y=1,u=1$ by using its interior.
These comparisons use $\xi=o(2^{-u})$ uniformly. Multiplying by
the grade factor and by $2^u$ proves (6).

## 3. Detecting every possible failure

If all positive integers reach one, for any fixed J there is a
constant $C_J$ with $Q_s(y)\le s/2+C_J$ for all $s\ge0$ and
$1\le y\le J$. This follows from eventual alternation. Hence
for h sufficiently large none of these y can contribute to
(4). Apply the tail bound in (6), multiply by $\sqrt m/h$,
then send J to infinity.

Conversely, let y be any one failing positive integer. Every
iterate is at least three, because one and two reach one.
Thus $T^s y\le y(10/3)^{Q_s(y)}/2^s$ and
$$
                 Q_s(y)\ge \frac{s\log2-\log y}{\log(10/3)} .
$$
For $1\le u\le h/40$ this forces $Q_{h-u}(y)\ge11h/20$ for
all sufficiently large h, since
$(39/40)\log2/\log(10/3)>11/20$. The lower bound of (6)
at this y on each such date proves (2).

## 4. A shorter random variable at the first cut

There is also a representation using one fair N-word w and one
rounding, without the modular inverse. When $q(w)=m-r<m$,
put
$$
                 z=\frac{\lfloor3^r V_N(w)\rfloor+1}{3^r}.
$$
This is the next higher grid point, including when the argument
is already an integer. In fact $T^N(a/3^m)=V_N(w)+a/(2^N3^r)$,
and $3^r T^N(a/3^m)$ is integral, giving exactly z.
The test is thus $r>0$ and $Q_h(z)\ge r+11h/20$. This shows
where uniformity of the first N parity decisions ceases to
give independent new bits.

## 5. Relation to the return grid

For a **full** binary prefix of length L, the column
$-a/(2^L-3^m)$ gives the same parity decisions as (1), since
$2^L-3^m\equiv-3^m\bmod 2^L$. This is a signed rational
representative in the 2-adic calculation. It is not used as a
positive cycle. The experiment resolves a small range of numerators
at this determinant, which the typical-column statements of
[DOMINANCE](../grid/DOMINANCE.md) do not control. Our open
bound is to show that the parity continuation on exactly this
progression has vanishing probability of the stated excess.

[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[U]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/local/UNWEIGHTED.md

## Reproduction

[Landing.lean](Landing.lean) imports the finite scaling lemma of
[Exchange.lean](../swap/Exchange.lean). It checks positivity, the
affine equation, the integer landing after the specified odd
count, the remaining grade and the short interval containing
the intercept. This is the forward implication of the finite
calculation. It does not certify the limiting probability.

[check_edge.py](check_edge.py) checks the inverse-count identity
and the rounded formula independently for $1\le m\le8$, with
$h=\lfloor\sqrt m\rfloor$ and with $h=4$. The 174,760 tested
inputs gave 41,030 late crossings and 125 threshold hits. The
horizons here are very short and these counts have no asymptotic
interpretation.
