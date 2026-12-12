# Summable local oscillation of the ternary density at the weak second moment

**PROPOSED written theorem.** We use [VARIATION](../harmonic/VARIATION.md)
and [TAIL](../harmonic/TAIL.md), including their input from
[Tao's Proposition 7.3](../harmonic/TAO.md). The critical tail constant
also uses [POLES](../harmonic/POLES.md). Use the shortcut
$T(2u)=u,\ T(2u+1)=3u+2$ on positive integers for the arithmetic
interpretation. The density statements hold throughout
$\mathbb Z_3$ and concern Haar sampling in balls. We do not show
vanishing at arbitrary moving positive addresses.

## 1. Results

Let m be Haar probability on $\mathbb Z_3$, $B_k(y)=y+3^k\mathbb Z_3$,
and $m_B$ normalized Haar on B. For a random variable f on B write
$$
       \|f\|_{w,B}=\sup_{x>0} x\sqrt{m_B\{|f|>x\}} .
$$
This is the weak $L^2$ functional. We also use the norm
$\sup_{E\subset B}\int_E |f|\,dm_B/\sqrt{m_B(E)}$, taking sets
of positive probability. It lies between $\|f\|_{w,B}$ and
$2\|f\|_{w,B}$ by taking level sets and integrating the tail.
Thus we may sum any list of such estimates at cost two.

Use the ternary law of
$\sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)}$ with independent
$\Pr(G_i=g)=2^{-g}$ for $g\ge1$. Write D for its pointwise
density in VARIATION (2), possibly infinite, and $W_k$ for
the mean of D over each $B_k$. Set
$$
            O_k(y)=\|D-W_k(y)\|_{w,B_k(y)}.
$$
For every ternary unit y,
$$
 \boxed{\displaystyle
  \sum_{k=0}^n O_k(y)\asymp W_n(y)\qquad(n\ge0),\qquad
  \sum_{k=0}^\infty O_k(y)\asymp D(y).}                             \tag{1}
$$
In particular, **at every finite point** y of D, including
every ordinary positive integer,
$$
             \lim_k\|D-D(y)\|_{w,B_k(y)}=0.                         \tag{2}
$$
On nonunits this is immediate from $D=0$ there. The conclusions
also hold in the upper direction with $O_k$ replaced by the
local weak norm of $\sup_{j\ge k}|W_j-W_k|$.

Every unit ball $B_k(y)$ nevertheless has **infinite** second
moment. For a chronological word w write $q(w)$ for its number
of ones, $a_w=3^{q(w)}2^{-|w|}$, and $F_w$ for the composition
of $v\mapsto(3^b v+b)/2$ along its bits. Legality at y means
$y\in F_w(\mathbb Z_3)$, a trit class of depth $q(w)$. A gap
is a one followed by any number of zeros. Write $\mathcal G_k(y)$
for all concatenations of k gaps legal at y, with just the
empty word if $k=0$. We have for each fixed k and y
$$
  \boxed{\displaystyle
  \lim_{x\to\infty}x^2 m_{B_k(y)}\{D>x\}
       = c_* \sum_{w\in\mathcal G_k(y)} a_w^2,\qquad
           c_*=\lim_{x\to\infty}x^2m\{D>x\}>0.}                   \tag{3}
$$
Indeed condition on $D>x$ and apply POLES (1) to the cylinder.
The law of the k backwards gaps at bias $3/4$ assigns probability
$3^{-k}a_w^2$ to w. This proves (3) by TAIL (14). The sum
is positive on units by successive inverse gaps leading to
units, for instance using $2^g y\equiv4\bmod9$.

## 2. Reducing to extensions with a strict suffix

Call a word a root if all its prefixes have nonpositive
score $11t-20q$ for length t and grade q. Call it strict if
every nonempty suffix has positive score. Include the empty
word in both classes. Put
$$
 F_j(y)=\sum_{\substack{v\ \rm legal\ root\ at\ y\\q(v)=j}}a_v,
 \qquad S_j(y)=\sum_{l\le j}F_l(y).
$$
Here the subscript j on $F_j$ means grade and a word subscript
on $F_w$ means affine map. Write $I_w=F_w^{-1}$. By VARIATION
(7)–(11) we have on the units $S_j\asymp W_j$ and on all addresses
$$
              D(y)=\sum_{v\ \rm legal\ root\ at\ y}a_v A(I_v y).   \tag{4}
$$
The bounded continuous strict limit A is nonnegative. Its
oscillation on a ball of depth i is $O_N((1+i)^{-N})$
for every N, by uniform rapid convergence of the strict
length-i approximation in VARIATION (5), which is constant
on that ball.

For $i\ge0,\ h\ge1$ define $G_{i,h}(z)$ by restricting $F_{i+h}(z)$
to words whose last i gaps form a strict word. Each nonempty
root starts with one, so these gaps are well defined. Let
$G_i=\sum_{h\ge1}G_{i,h}$. We will show, uniformly over
all depth-i balls B, that
$$
               \boxed{\|G_i\|_{w,B}\ll e^{-c i}}                  \tag{5}
$$
for some absolute $c>0$.

Grant (5) temporarily. In (4) on $B_k(y)$, the portion from
grades $j\le k$ is a fixed list, with oscillation bounded by
$C_N\sum_{j\le k}F_j(y)(1+k-j)^{-N}$ by the bound on A and
the loss of exactly j trits under $I_v$.
For any longer root, take its last k gaps and cut this suffix
at the **first maximum** of the score over its prefixes.
The piece u before the cut is strict and the piece v after
the cut is a root, as in VARIATION §3. Since a nonempty v
starts with one, u consists of $i=k-q(v)$ full gaps. Removing
v from the original word leaves a root of grade greater than
i whose last i gaps form u. Thus the higher-grade sum on the
ball is at most
$$
           \|A\|_\infty\sum_{\substack{v\ \rm legal\ root\ at\ y\\
                 q(v)\le k}} a_v G_{k-q(v)}(I_v z).
$$
The inverse sends normalized Haar to normalized Haar on
$B_{k-q(v)}(I_v y)$. Subtracting the mean of a function costs
at most a constant factor in weak $L^2$. This proves
$$
           O_k(y)\ll_N\sum_{j\le k} F_j(y)(1+k-j)^{-N}.             \tag{6}
$$
Summing (6) with $N>1$ gives the upper half of (1). For the
reverse bound use $|W_{k+1}(y)-W_k(y)|\ll O_k(y)$ by the
relative measure $1/3$ of each child. The initial $W_0=1$
is covered by $O_0>0$ by (3). Taking limits proves (1),
and (2) follows since $W_k(y)\to D(y)$.

The maximal version follows on each ball by the weak $L^2$
maximal inequality. Indeed, for the first crossing set E of
the absolute conditional means of $f=D-W_k$ above x by a
given finite date, summation over the disjoint first-crossing
balls gives $x m_B(E)\le\int_E|f|\,dm_B$. Use the equivalent
norm in §1 and let the date grow.

## 3. The first moment with a strict suffix

In this section fix i and a depth-i ball B. Write $w$ for
a legal strict i-gap word there. Uniformly on B,
$$
       \sum_w a_w\ll1,\qquad
       \sum_w a_w^2\ll e^{-c i}.                                  \tag{7}
$$
Indeed use the strict bound of VARIATION (6) and the fact
that each strict path of length t has slope at most
$(3^{11/20}/2)^t$ for $t\ge1$. The real intercept
$F_w(0)$ is also bounded by an absolute constant since each
odd bit contributes half the slope of the suffix following it.

We first claim
$$
              \int G_{i,h}\,dm_B\ll e^{-c(i+h)}.                   \tag{8}
$$
Split each contributing root into $u w$ where u has h ones
and is a root. Conditional on B, $I_w z$ is Haar, so the
cost per such pair is $a_w2^{-|u|}$. The sum of $2^{-|u|}$
over all roots of grade h is $O(e^{-ch})$ by the binomial
upper tail. This proves (8) for $h\ge i/1000$ by (7).

For $h<i/1000$, the final score of w is at most $9h$ since
$u w$ is a root. For each fixed length t of w this is at most
$0.009t$. Also $i\le t\le2i$. We record why the sum of
weights of strict paths of this length and grade with score
this small is exponentially small. Choose a positive integer
representative of B as the output. As in TAO §4 the inputs
lie in an interval of length $O(1/a_w)$ by the intercept bound,
and are distinct. At $r=\lfloor t/100\rfloor$ the first r
bits have score below the final score by strictness. Thus
their odd count is greater than $0.501r$ for large t. Binary
periods of length $2^r$ and the binomial tail bound their
number by $O(e^{-c t}/a_w+2^r)$. Both terms give exponential
decay after multiplication by $a_w\le(3^{11/20}/2)^t$.
Summing over t gives (8).

## 4. Very high values at one grade

For $x$ sufficiently large we claim the summable tail
$$
          \sum_{h\ge1}m_B\{G_{i,h}>x\}\ll e^{-c i} x^{-2}.           \tag{9}
$$
We give the details of the uniformity in i. For
$x\le\exp(\delta i)$ this follows by (8) and Markov for
sufficiently small fixed $\delta>0$. In the remaining range
$i=O(\log x)$, the terms with $h>M\log x$ are handled by
(8) as well, for a sufficiently large fixed M.

At a fixed remaining h, total length t of $v=u w$ is
$O(\log x)$ by the root condition. For any legal v put
$V_v=F_v(0)/a_v$. At fixed length, grade and output z,
the $V_v$ are spaced by at least one. Indeed lift z to a
positive integer modulo $3^{i+h}$ and invert. The different
legal words give distinct positive integer inputs equal to
the common output divided by $a_v$, minus $V_v$.
This is the spacing argument of [SPECTRUM §2](../harmonic/SPECTRUM.md).
Now
$$
     V_v=V_u+F_w(0)/a_v\le V_u+C/a_v .
$$
Group u by $2^l\le 1+V_u<2^{l+1}$, $l\ge0$.
Since $|u|\ll\log x$ there are $O(1+\log x)$ groups, by
the affine formula. At fixed t and l their contribution
is at most $C'(1+2^l a_v)$ by spacing. Let $c_l>0$ be
proportional to $(l+1)^{-2}$ with sum one. Retain only terms
$$
                         a_v\ge B_l=c_l x/(C''2^l).
$$
The total removed at this h is at most $x/2$ for all large
x. Indeed the constant terms cost $O((1+\log x)^2)$ and
the terms with $2^l a_v$ sum geometrically over t below
the threshold, at cost $O(c_l x/C'')$ per l. Choose $C''$
large first.

For a lower slope cutoff H and $l\ge0$, [TAIL (6)](../harmonic/TAIL.md)
gives
$$
  \sum_{\substack{u\ \rm root\\ a_u\ge H,\ 1+V_u\ge2^l}}
       2^{-|u|}\ll H^{-1}2^{-l(1+\epsilon)} .                     \tag{10}
$$
In fact under independent bits of bias $3/4$ the mass of
u is $2^{-|u|}a_u$. Apply that occupation estimate on
successive unit intervals of log slope beginning at $\log H$,
then use the geometric series. Apply Markov to the retained
terms with threshold $x/2$. Sum over h using (10) at
$H=B_l/a_w$. The result is bounded by
$$
       \frac Cx\sum_l\sum_w a_w\frac{a_w}{B_l}
                    2^{-l(1+\epsilon)}
           \ll x^{-2}\sum_w a_w^2.
$$
Using (7) gives (9). Small positive x are covered by (8).

## 5. Summing over the grades

Use unconditional Haar for the moment. By TAIL (4)–(5),
$$
 \|S_\infty\|_{w,\mathbb Z_3}\ll1,\qquad
        \mathbb E(F_{j+r}\mid\mathcal F_j)\ll e^{-c r}S_j
                                    \quad(r\ge1),
$$
where $\mathcal F_j$ denotes the first j trits. For a number
$x>0$ let $\tau$ be the first grade $j=i+h$ with
$\sum_{1\le l\le h}G_{i,l}>x$. This is a stopping time.
The crossing set E satisfies $m(E)\ll x^{-2}$ because
$G_i\le S_\infty$. For any integer $H\ge1$, by conditioning
on $\tau$ and using the weak estimate,
$$
       \int_E\sum_{j>\tau+H} F_j\,dm
            \ll e^{-cH}\int_E S_\infty\,dm
            \ll e^{-cH}/x .
$$
Take $H=\lceil C(i+1)\rceil$ so $3^i e^{-cH}\ll e^{-i}$.
If $G_i>2x$ then either some $G_{i,h}>x/(2H+2)$, or on E
the tail after $\tau+H$ exceeds $x/2$. Indeed the sum before
the first crossing is at most x. By (9) and the preceding
unconditional estimate, after division by $m(B)=3^{-i}$ for
the second term only, we obtain
$$
             m_B\{G_i>2x\}
                  \ll (H+1)^2 e^{-c' i}x^{-2}+e^{-i}x^{-2}.
$$
This proves (5) and completes the proof.
