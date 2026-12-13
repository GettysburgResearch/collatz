# The critical real law is equivalent to Lebesgue measure above one

**PROPOSED written theorem.** We give the ladder descriptions
used in [INFORMATION](INFORMATION.md) and a converse to the
absolute continuity in [DENSITY](DENSITY.md). The path
construction is the reversed ascending ladder construction
for a random walk conditioned to stay positive. We derive it
for the particular law here.

Use $s_j=\gamma Q_j-j$ as in [LEVELS](LEVELS.md),
$\mathbb P$ for the unconditioned iid Bernoulli law of
parameter $p=1/\gamma$, $h(s)=V^-(s/\gamma)$, and $P_z$ for
the Doob walk from height z with this function. In this file
$P_0$ is the infinite law previously called $P_\infty$.
Use the correction R from DENSITY measured **relative to
the start**, even when the height is z. On a finite word w
write $\Delta(w)$ for the total height change, $R(w)$ for
the finite correction, and put
$$
          F_w(v)=R(w)+2^{-\Delta(w)}v .
$$
This composes in reading order, with the first word outermost.

## 1. Two decompositions

First, under $P_z$ the probability of never going below z
is $1/h(z)$, and the relative path given this event has
law $P_0$. Indeed for survival above z to date n the weight
relative to $P_0$ is
$$
                    h(z+s_n)/(h(z)h(s_n)).
$$
Here $s_n$ is the displacement. By the ladder interpretation
in LEVELS §1 and the bounded descending record overshoot,
$h(s)=s/\mathbb E H_-+O(1)$, where $H_-$ is the first
strict downward record depth in height units. To see this,
stop the sum of successive iid depths when it first exceeds
s. Its expected length is h(s), and its expected total is
between s and $s+1$. The displayed ratio is bounded at fixed
z and tends to $1/h(z)$ since the conditioned height tends
to infinity. Test any initial cylinder and use dominated
convergence. This proves the claim.

The unique minimum over all nonnegative dates under $P_z$
therefore gives the following exact experiment.
* Select any finite word v ending at a strict downward
  record of depth $D=-\Delta(v)\le z$, including the empty
  word at depth zero. Its probability is $\mathbb P(v)/h(z)$.
* Append an independent $P_0$ path.

Indeed the endpoint factor h cancels the probability of never
going below it. In particular the real law $f_z$ of the
relative correction has the density
$$
        f_z(u)=\sum_v\frac{\mathbb P(v)}{h(z)}
                   2^{-D} f(2^{-D}(u-R(v))),                     \tag{1}
$$
where f is the density from DENSITY. The finite part satisfies
$0\le R(v)\le |v|2^D$ and the real correction is finite a.s.

Second, under $P_0$ the minimum taken over **strictly positive**
dates ends a word w of positive height with every nonempty
proper prefix having strictly greater height than the endpoint.
Its probability is exactly $\mathbb P(w)$, and the remaining
relative path has independent law $P_0$, by the same cancellation.
Reversing w gives a word that first crosses strictly above zero
at its last date. Thus the $P_0$ tape consists of independent
reversed first ascending ladder words. The corresponding
ascending heights are in $(0,\gamma-1]$. Coupling to an iid
walk $Z_j$ with these original (unreversed) successive ladder
words gives, simultaneously at every n,
$$
      0\le \inf_{j\ge n}s_j-\max_{0\le j\le n} Z_j
                                             \le\gamma-1.          \tag{2}
$$
At a ladder boundary the two quantities agree. Strictly
inside a word, the future minimum is the end height, while
the running maximum of the original walk is the start height.
Reversal does not alter any boundary date.

## 2. Positivity at almost every point

The mixture by w shows that any set on which f is positive
up to null sets has the same property after applying $F_w$.
The one-bit word 1 supplies $F_1(v)=(1+2v)/3$ with fixed
point one. There are also words w with fixed points
$R(w)/(1-2^{-\Delta(w)})$ arbitrarily large. Indeed take
bits with cumulative counts $\lceil pj\rceil$ and end at a
new strictly positive record low of $\lceil pj\rceil-pj$.
These lows tend to zero by irrationality, the word qualifies
for the second decomposition and $R(w)\ge1/3$.

For any sufficiently large such fixed point b, the interval
$[1,b]$ has a positive Lebesgue measure subset E where f is
positive, since f is a probability density. The two images
of the interval under $F_1,F_w$ cover it. Both contractions
have ratio at least $2/3$, fixing the left and right endpoints
respectively. Each point is in arbitrarily short nested images
by these two maps. In every image the set where f is positive
has relative length at least $|E|/(b-1)$. The Lebesgue
differentiation theorem rules out a positive measure complement
in $[1,b]$. Increase b to infinity. Thus f is positive almost
everywhere on $[1,\infty)$. By (1) and its empty word the same
holds for every $f_z$. The supports start at one by earliest
possible occurrence of the ones.

In particular for any fixed passing prefix w, the law of R
conditional on w is equivalent to Lebesgue measure on
$[F_w(1),\infty)$. All such prefix assertions hold at once
outside one null set of real values. Positive probability on
open intervals does not specify a density value at a chosen
rational point.
