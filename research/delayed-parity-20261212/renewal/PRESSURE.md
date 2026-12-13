# A sharp exponential rate on both sides of the fair slope

**PROPOSED written theorem, conditional on the indicated PR 230
entropy and inverse-count inputs.** This note concerns strict
record counts. It gives a relative estimate on the exponential
scale, even for a fixed positive displacement of the slope above
$1/2$. In particular the target may vary arbitrarily with the
date. This does not give such estimates for unrestricted visits.

Use base-two logarithms and entropy throughout. For $0<p<1$ put
$$
 \begin{gathered}
   \gamma=\log_2 3,\quad
   H(p)=-p\log_2 p-(1-p)\log_2(1-p),\quad G(p)=H(p)-\gamma p,\\
   U_p=-\log_2(1-p),\qquad V_p=\log_2((1-p)/(3p)),\\
   J_p(b)=U_p+b V_p.
 \end{gathered}
$$
Thus $J_p$ is the tangent to G at p.
Take $T(2x)=x,\ T(2x+1)=3x+2$ and write $q_i$ for the
odd count in i steps. For $1/2<\beta<1/\gamma$ let
$$
   A_z(t,k)=\{x\ge1:T^tx=z,\ q_t(x)=k,\
                 \beta i-q_i(x)<\beta t-k\text{ for }0\le i<t\}.
$$

## 1. Claims and dependencies

Set $E_\beta=(1-\gamma\beta)H(\beta)$.
For each fixed $0<p<1$ such that $J_p(\beta)>E_\beta$ we have
$$
       \# A_z(t,k)\le 2^{tJ_p(k/t)+o(t)}                            \tag{1}
$$
uniformly over all positive targets z and $0\le k\le t$.
In particular, on compact subsets of
$$
        0<p<\beta,\qquad J_p(\beta)>E_\beta,                       \tag{2}
$$
the **two-sided** result, uniformly in every $z\ge1$ prime to
three and integer k with $k/t$ in the indicated range, is
$$
 \boxed{\displaystyle
   \# A_z(t,k)=2^{tG(k/t)+o(t)},\qquad
   \frac{\# A_z(t,k)}{2^t3^{-k}}=2^{-t(1-H(k/t))+o(t)}.}            \tag{3}
$$
One can take $\beta=.565$ and all $0<p\le.50349$, locally
uniformly. Indeed at $.50349$ the two sides of the strict
inequality in (2) are respectively above $.103222$ and
below $.103219$. The left side decreases in p for
$p<\beta$. One can also take $\beta=.55$ and $0<p\le.50332$.
See the [rational checks](check_pressure.py).

Moreover, fix any binary word w of length r and $\epsilon>0$.
Under the uniform law on any cell in (3) the probability
is $\le 2^{-c t}$, for all sufficiently large t, that on
**some** contiguous segment of the t parities of length at
least $\epsilon t$ the frequency of w differs by more than
$\epsilon$ from
$$
                   (k/t)^{|w|_1}(1-k/t)^{r-|w|_1}.                \tag{4}
$$
Count overlapping copies contained in the segment, dividing
by the number of available starting positions. The constants
may also depend on the fixed compact subset and $\beta$.
This includes a linear-deviation bound for each macroscopic
prefix or suffix at a prescribed grade.

Here are the external inputs. We treat the linked research
results as hypotheses.

* The upper bound and the rigidity of families near equality use
  [PR 230, ERGODIC (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/surplus/ERGODIC.md),
  including its fixed-block p-adic dimension input. The proof
  adapts [LADDER §§1–3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/LADDER.md).
  The new term is the entropy cost $E_\beta$ for long intervals
  without an earlier record. It leaves room to use a tangent
  with $p>1/2$.
* The lower bound uses
  [PR 230, SUPPLIED (4)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md)
  with its prescribed-total block hypothesis
  [RIGIDITY](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/RIGIDITY.md)
  and its supplied-state input. The upper argument does not
  use this supply.

## 2. Long intervals before a first record

Write the forward parity word of length t with k ones as
an initial run of a zeros, then k gaps $g_i\ge1$, each a
one followed by $g_i-1$ zeros. Thus $a+\sum_i g_i=t$.
The ordered word and the terminal z determine the start
if it exists. Each gap of length g takes its odd start X
to $(3X+1)/2^g$. The last gap need not end at an odd state.

Partition the gap sequence from the left. Take the first
length l with $\beta(g_1+\cdots+g_l)-l>0$, cut there,
and repeat on the rest. This exhausts the gaps, since
every nonempty suffix has positive score. Consider one
piece of l gaps with total length s. Write $S_i$ for
the partial sums within this piece. We have
$$
        S_i\le i/\beta\quad(i<l),\qquad
        s\ge s_0=\lfloor l/\beta\rfloor+1 .
$$
For a given terminal, l and s, the number of possibilities
for this piece is at most
$$
                           C_\beta 2^{E_\beta s_0}.               \tag{5}
$$

Indeed remove the final $s-s_0$ zeros. The remaining piece
ends at the given terminal multiplied by $2^{s-s_0}$.
Every proper prefix of its $s_0$ physical steps has
$q_i\ge\beta i$, since the score increases along each
zero run up to the next odd state, and after the last odd
step $i\le s_0-1$ gives $l\ge\beta i$. Thus it ends at a
strict record. The possible starts lie in an interval of
length $O_\beta(R)$ where $R=2^{s_0}3^{-l}$, by summing
the odd affine shifts over suffixes as in
[INTERVALS (2)](INTERVALS.md). Put $m=\lfloor\log_2 R\rfloor$.
Then $m<s_0$ and $m=(1-\gamma\beta)s_0+O(1)$.
On each period of $2^m$ consecutive integers there are
at most $2^{m H(\beta)}$ with $q_m\ge\beta m$, by the
binary parity bijection and the binomial bound. The
enclosing interval is covered by boundedly many periods.
Each possible start gives at most one word, proving (5).

For $J_p(\beta)>E_\beta$, because $U_p>0$ and
$l=\beta s_0+O(1)$ there is a constant $c>0$ such that
$$
           E_\beta s_0\le U_p s+V_p l-cs+O(1).                    \tag{6}
$$
The linear saving in the total **physical length** s will
also control possible large gaps at the ends of pieces.

## 3. Local limits on the other pieces

Take any sequence of nonempty families $\mathcal F$
inside these strict cells as $t\to\infty$, with all
parameters but $\beta,p$ permitted to vary. Use a uniform
word from each family. Its entropy is $\log_2|\mathcal F|$.
Pass to subsequences so $k/t\to b$, the expected initial
run divided by t tends to $a_0$, and for each fixed s
the expected fraction of physical time in pieces of
length s has a limit. Use a threshold $L_t\to\infty$
slowly enough that the expected time fraction in pieces
of length $\le L_t$ tends to the sum $\lambda$ of those
fixed-s limits. This is possible by diagonal selection.
Call these pieces retained. Pass again so the expected
number of retained gaps divided by t tends to $\kappa$.
We have $0\le\kappa\le\lambda$, with $\kappa>0$ if
$\lambda>0$ since then some fixed length has positive
limiting fraction.

Encode a and all intervals of nonretained pieces both
in gap positions and in physical positions, recording
endpoints. This costs $o(t)$ bits since there are at
most $t/L_t$ such intervals, with ordered endpoints in
$[0,t]$. For instance the number of nondecreasing lists
of $o(t)$ endpoints is $2^{o(t)}$ by the binomial bound.
Use the conditional entropy chain rule in **reverse**
order, so the terminal of each piece is known from
the gaps already read. At each nonretained piece we
pay at most the log of (5), using (6). In total, divided
by t, the upper cost from these pieces has limsup at most
$$
      (U_p-c)(1-a_0-\lambda)+V_p(b-\kappa).                       \tag{7}
$$

We give details of the remaining entropy estimate. If
$\lambda=0$, the retained gaps cost $o(t)$ by counting
compositions and averaging. Indeed J specified slots
for positive integers with sum at most t allow at most
$\binom{t+J}{J}$ choices, and the expected J is $o(t)$.
Otherwise sample a retained gap position by averaging
its occurrence indicator over words and positions, then
normalizing by the expected number of retained gaps.
In the two-sided view mark each such position with the
piece's physical length, gap length and index within
the piece. Use a dummy outside the retained stretches.
The chance of meeting any dummy in a fixed neighborhood
tends to zero by the bound $O(1+t/L_t)$ on the number
of stretches. The expected time fraction in retained
pieces with length above a fixed K has limsup tending
to zero with K, by the choice of $L_t$. Thus the marks
are tight and the gap sizes uniformly integrable.
Take a further subsequence to obtain a stationary marked
limit on gaps. Stationarity follows by shifting the
averages, with the same negligible boundary cost.
Its mean gap is $\lambda/\kappa$.

Almost every ergodic component of this marked law
has mean gap $u\ge1/\beta$. In fact the finite markings
still give complete pieces of s steps in l gaps, with
$s/l>1/\beta$. Send the value of each gap equally to
all l positions in its piece. Each position receives
$s/l$. In a stationary component the mean sent equals
the mean received by summing over relative offsets,
proving the assertion.

The retained contribution in the conditional chain rule,
divided by t, has limsup at most
$$
                  \kappa\int(h_\xi-\gamma)_+\,d\Pi(\xi),          \tag{8}
$$
where $\Pi$ decomposes the limiting marked law and $h_\xi$
is the entropy rate of the gap projection in the component.
For a proof use consecutive groups of m retained gaps,
with m fixed. Choose a common offset in gap positions
modulo m and keep complete groups entirely inside retained
stretches. Leftovers cost $o(t)$ by the same composition
bound since there are $O(m(1+t/L_t))$ such slots. One can
encode their joint list together with the interval endpoints
before reading the other gaps.

At each complete group the known terminal fixes the
residue
$$
       f_m(g_1,\ldots,g_m)
          =\sum_{i=1}^m3^{i-1}2^{-(g_m+\cdots+g_{m+1-i})}
                         \pmod{3^m}.
$$
This follows by composing the gap maps and inverting
two modulo the indicated power of three. Hence the
group's conditional entropy is bounded by its entropy
given just $f_m$. Average over all m offsets and mix
the window laws by concavity of conditional entropy.
Each fully retained m-window occurs once over the
offsets. The number of these windows in expectation
is $\kappa t+o(t)$. The mixed law converges to
the m-gap marginal of the limit, because the
windows crossing an omitted interval or an end are
negligible. For fixed m its entropies converge too.
The coordinate means are uniformly bounded, so a
tail above K has vanishing entropy uniformly, by
comparison there with weights proportional to $j^{-2}$
and $\sup_{j>K}(\log j)/j\to0$. The image under $f_m$
is finite. We obtain the upper bound
$\kappa H(G_1,\ldots,G_m\mid f_m)/m$ in the limit.
Apply ERGODIC (2) to the reversed stationary gap
projection and let m tend to infinity. Each projected
ergodic component is ergodic, and reversal preserves its
entropy rate. This gives (8).

## 4. Upper bound and rigidity

For a stationary positive-integer gap law of mean u
and entropy rate h, comparison with the geometric
probabilities $p(1-p)^{j-1}$ gives
$$
       h-\gamma\le U_p u+V_p .
$$
Equality requires iid geometric gaps. Indeed equality
in the one-letter entropy comparison forces that marginal,
and equality of the entropy rate with the marginal
entropy forces independence. For $u\ge1/\beta$ the
right side is strictly positive since
$U_p/\beta+V_p=J_p(\beta)/\beta>0$. Thus the bound
also holds for $(h-\gamma)_+$, with the same equality rule.
By (8) the retained cost is at most
$U_p\lambda+V_p\kappa$. Combining with (7),
$$
       \limsup\frac1t\log_2|\mathcal F|
         \le J_p(b)-U_p a_0-c(1-a_0-\lambda).                     \tag{9}
$$
Since this applies on every extracted subsequence with
the indicated limits, (1) follows.

If the exponential rate tends to $J_p(b)$, necessarily
$a_0=0$, $\lambda=1$ and the limiting gap law is
iid geometric of parameter p, by equality in (8) and the
last comparison. Then $\kappa=b=p$. The local physical
parity law at a uniformly sampled date tends to iid
Bernoulli of parameter p. To justify this last step,
each retained gap g represents the word $10^{g-1}$.
Average a fixed physical cylinder over starts in that word
and the following gaps, summing over its g possible
offsets. The factor is $\kappa$, and this average passes
to the limit by uniform integrability of g. End effects
and nonretained starts have vanishing mass. For iid geometric
gaps the stationary concatenation is Bernoulli. For example
the waiting time from a physical position to the next one,
allowing zero, has probabilities
$p\,\Pr(g>j)=p(1-p)^j$ at $j\ge0$ by this summation,
and subsequent gaps are independent geometric.

Now suppose cells in the range (2) have exponential
size as in (3), proved below. If (4) fails with probability
$2^{-o(t)}$ on some sequence, fix one witnessing interval
and one direction of the deviation by pigeonholing over
$O(t^2)$ choices. Pass to $k/t\to p$ in the compact set.
The violating family has rate tending to $G(p)=J_p(p)$.
By the preceding argument its local law at a uniform
physical position tends to the iid Bernoulli law.
The interval has positive limiting length fraction
along a further subsequence. Its own local limit and
that of its complement, when the latter has positive
fraction, are stationary by averaging away from the
bounded number of ends. Their mixture is the Bernoulli
law, which is ergodic. Thus the interval limit must itself
be Bernoulli, contradicting the fixed deviation. This
proves the exponential probability bound.

## 5. Lower bound at every unit

For $p\in(0,\beta)$ satisfying (2), $G(p)>0$. Indeed
$J_p(\beta)$ decreases on $0<p<\beta$, and if the
positive interior zero of G is at or below $\beta$,
its tangent there is nonpositive at $\beta$. Therefore
the reciprocal slopes $1/p$ on a compact set as in (2)
are in the open range of SUPPLIED (4).

Fix a desired arbitrarily small error in exponential rate,
and a slightly enlarged compact slope range. From SUPPLIED
we obtain a constant C such that at each unit terminal
there are at least $2^{sG(k/s)-\epsilon s}$ distinct
inverse words of k gaps of total s, with partial sums
$S_i$ in **inverse order** satisfying
$|S_i-is/k|\le C$ on this enlarged range. This is its
estimate in bits per physical step. Its terminal is
a ternary unit. If the ordinary terminal z is even, the
same conclusion applies directly to its unit in
$\mathbb Z_3^\times$. Each legal inverse gap of positive
integer length e acts by $(2^e z-1)/3$ and produces a
positive odd integer whenever the indicated unit condition
holds. The intermediate inverse steps are doublings.

First take $B>C+1$ inverse even steps from z, then apply
this supply at $2^Bz$ with $s=t-B$. For large t these
slopes are in the enlarged range. At each inverse odd
step the accumulated strict score is at least
$\beta(B-C)+i(\beta s/k-1)>0$, and the intermediate
doublings only increase the score. Thus the resulting
t-step segments are strict. Distinct gap words give
distinct starts by determinism of their forward paths.
The lower bound in (3) follows on taking $\epsilon$
arbitrarily small. The upper bound follows from (1)
by taking subsequences where $k/t$ tends to p and
using that tangent. This completes the argument.
## 6. An equivalent tilted estimate

For p as in (2), weighting each inverse choice by its
Bernoulli(p) probability times three per odd step gives
$$
     \sum_k \#A_z(t,k) (1-p)^{t-k}(3p)^k=2^{o(t)}                  \tag{10}
$$
uniformly over unit z. The upper bound follows by (1), and
the lower one by (3) at a nearest integer to $pt$. After
normalization all the macroscopic segment estimates (4)
hold with parameter p, including across grades. Indeed
(9) and its equality rule show that any sequence contributing
$2^{-o(t)}$ of the tilted mass at one grade must have
$k/t\to p$. There are only $t+1$ possible grades. This
also proves exponential concentration of $k/t$ about p.

Compare [PR 230, ROOTS](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/ROOTS.md)
for a pressure dichotomy at a fixed root. That argument
handles general inverse trajectories in gap time with a
separate case for trajectories having small net growth.
Here the record condition forces an explicit growth margin
on every inverse prefix. It permits the elementary splitting
at each first record used above. In particular (10) does
not control the pressure of those other trajectories.
